import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:intl/intl.dart';
import 'package:playback_core/playback_core.dart';

import '../../../../data/models/aggregated_item.dart';
import '../../../../data/repositories/tmdb_repository.dart';
import '../../../../data/viewmodels/item_detail_view_model.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../preference/detail_section_layout.dart';
import '../../../../preference/user_preferences.dart';
import '../../../../util/detail_playback_info.dart';
import '../../../../util/detail_track_highlight.dart';
import '../../../../util/direct_play_reasons_formatter.dart';
import '../../../../util/media_source_summary.dart';
import '../../../../util/playback_time_label.dart';
import '../../../widgets/seerr/seerr_item_chips.dart';
import '../../../widgets/seerr/seerr_item_status.dart';
import '../../../widgets/seerr/seerr_stats_card.dart';
import '../../../widgets/seerr/seerr_streaming_row.dart';
import '../item_detail_screen.dart';
import 'marquee_layout.dart';
import 'marquee_media_line.dart';
import 'marquee_theme.dart';

/// The Details tab: the file and its streams, the studios and whether this
/// device plays the file as it is, what Seerr knows, then the reviews.
class MarqueeDetailsTab extends StatelessWidget {
  final AggregatedItem item;
  final ItemDetailViewModel vm;
  final UserPreferences prefs;
  final String? selectedMediaSourceId;
  final DetailSectionVisibility sections;
  final MarqueeMetrics metrics;

  /// Focus for the Seerr chips, the one stop in this tab. Null with no chips.
  final FocusNode chipsNode;
  final VoidCallback onUp;
  final VoidCallback onDown;

  /// Only the file, its streams and the Direct Play check: an episode's
  /// details under its season.
  final bool fileOnly;

  const MarqueeDetailsTab({
    super.key,
    required this.item,
    required this.vm,
    required this.prefs,
    required this.selectedMediaSourceId,
    required this.sections,
    required this.metrics,
    required this.chipsNode,
    required this.onUp,
    required this.onDown,
    this.fileOnly = false,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final m = metrics;
    final source = sections.shows(DetailSection.mediaInfo)
        ? selectedMediaSourceForItem(item, selectedMediaSourceId)
        : null;
    final studios = !fileOnly && sections.shows(DetailSection.studios)
        ? [
            for (final s in item.studios)
              if ((s['Name'] as String?)?.isNotEmpty ?? false)
                s['Name'] as String,
          ]
        : const <String>[];
    final state = fileOnly ? null : seerrItemTabState(vm);
    final pieces = SeerrDetailPieces.resolve(state, sections, l10n);
    final reviews = !fileOnly && sections.shows(DetailSection.reviews)
        ? vm.reviews
        : const [];

    final groups = <Widget>[];
    if (source != null) {
      final columns = _streamColumns(source, l10n);
      if (columns.isNotEmpty) {
        groups.add(
          m.isPhone
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 16,
                  children: columns,
                )
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [for (final c in columns) Expanded(child: c)],
                ),
        );
      }
    }
    if (studios.isNotEmpty || source != null) {
      groups.add(
        Wrap(
          spacing: 24 * m.scale,
          runSpacing: 14,
          crossAxisAlignment: WrapCrossAlignment.end,
          children: [
            if (studios.isNotEmpty)
              _Group(
                label: l10n.studios,
                metrics: m,
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final name in studios) _Chip(text: name, metrics: m),
                  ],
                ),
              ),
            if (source != null)
              _DirectPlayChip(
                item: item,
                source: source,
                vm: vm,
                prefs: prefs,
                metrics: m,
              ),
          ],
        ),
      );
    }
    if (state != null && (pieces.chips || pieces.stats || pieces.streaming)) {
      groups.add(
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 14,
          children: [
            if (pieces.chips)
              SeerrItemChips(
                state: state,
                firstFocusNode: chipsNode,
                onNavigateUp: onUp,
                onNavigateDown: onDown,
              ),
            if (pieces.stats) SeerrStatsCard(state: state),
            if (pieces.streaming)
              SeerrStreamingRow(providers: state.streamingProviders),
          ],
        ),
      );
    }
    if (reviews.isNotEmpty) {
      groups.add(
        _Group(
          label: l10n.reviews,
          metrics: m,
          child: m.isPhone
              ? Column(
                  spacing: 10,
                  children: [
                    for (final r in reviews.take(3))
                      _ReviewCard(review: r, metrics: m),
                  ],
                )
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 20 * m.scale,
                  children: [
                    for (final r in reviews.take(3))
                      Expanded(
                        child: _ReviewCard(review: r, metrics: m),
                      ),
                  ],
                ),
        ),
      );
    }

    return Padding(
      padding: EdgeInsets.only(right: m.side),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: (m.isTv ? 18 : 28) * m.scale,
        children: groups,
      ),
    );
  }

  /// File, Video, Audio and Subtitles, each a label over its lines.
  List<Widget> _streamColumns(
    Map<String, dynamic> source,
    AppLocalizations l10n,
  ) {
    final m = metrics;
    final streams = mediaSourceStreams(source);
    String title(Map<String, dynamic> s) =>
        (s['DisplayTitle'] as String?)?.replaceAll(' - ', ' · ') ??
        (s['Codec']?.toString().toUpperCase() ?? l10n.unknown);

    final container = source['Container']?.toString().toUpperCase();
    final size = formatMediaSourceSize((source['Size'] as num?)?.toInt() ?? 0);
    final ticks = (source['RunTimeTicks'] as num?)?.toInt();
    final bitrate = source['Bitrate'] as num?;
    final file = [
      [?container, ?size].join(' · '),
      [
        if (ticks != null && ticks > 0)
          formatRuntimeShort(Duration(microseconds: ticks ~/ 10)),
        if (bitrate != null) '${(bitrate / 1000000).toStringAsFixed(1)} Mbps',
      ].join(' · '),
    ].where((line) => line.isNotEmpty).toList();

    final video = streams.where((s) => s['Type'] == 'Video').firstOrNull;
    final videoLines = video == null
        ? const <String>[]
        : () {
            final codec = video['Codec']?.toString().toUpperCase();
            final profile = video['Profile']?.toString();
            final range = marqueeVideoRange(video);
            final fps = double.tryParse(
              (video['RealFrameRate'] ?? video['AverageFrameRate'] ?? '')
                  .toString(),
            );
            return [
              [
                [?codec, ?profile].join(' '),
                ?range,
              ].where((p) => p.isNotEmpty).join(' · '),
              [
                if (video['Width'] != null && video['Height'] != null)
                  '${video['Width']}×${video['Height']}',
                if (fps != null) l10n.framerateFps(fps.toStringAsFixed(3)),
              ].join(' · '),
            ].where((line) => line.isNotEmpty).toList();
          }();

    final audio = [
      for (final s in streams)
        if (s['Type'] == 'Audio') title(s),
    ];
    final subtitles = [
      for (final s in streams)
        if (s['Type'] == 'Subtitle') title(s),
    ];
    return [
      if (file.isNotEmpty) _lines(l10n.playbackInfoFile, file, m),
      if (videoLines.isNotEmpty) _lines(l10n.video, videoLines, m),
      if (audio.isNotEmpty) _lines(l10n.audio, audio, m),
      if (subtitles.isNotEmpty) _lines(l10n.subtitles, subtitles, m),
    ];
  }

  Widget _lines(String label, List<String> lines, MarqueeMetrics m) {
    const max = 4;
    final shown = lines.take(max).toList();
    final more = lines.length - shown.length;
    return _Group(
      label: label,
      metrics: m,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 3,
        children: [
          for (final line in shown)
            Text(
              line,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: m.infoFont,
                fontWeight: FontWeight.w600,
                color: MarqueeTheme.text,
              ),
            ),
          if (more > 0)
            Text(
              '+$more',
              style: TextStyle(fontSize: m.infoFont, color: MarqueeTheme.faint),
            ),
        ],
      ),
    );
  }
}

/// A small spaced-out label over its content.
class _Group extends StatelessWidget {
  final String label;
  final MarqueeMetrics metrics;
  final Widget child;

  const _Group({
    required this.label,
    required this.metrics,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label.toUpperCase(),
          style: TextStyle(
            fontSize: metrics.kickerFont,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.6,
            color: MarqueeTheme.faint,
          ),
        ),
        SizedBox(height: 8 * metrics.scale),
        child,
      ],
    );
  }
}

class _Chip extends StatelessWidget {
  final String text;
  final MarqueeMetrics metrics;
  final Color? color;
  final Color? textColor;
  final IconData? icon;

  const _Chip({
    required this.text,
    required this.metrics,
    this.color,
    this.textColor,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final m = metrics;
    final ink = textColor ?? MarqueeTheme.text;
    // A long text (a Direct Play reason on a phone) wraps inside the chip
    // rather than running past the screen.
    return Container(
      constraints: BoxConstraints(minHeight: (m.isTv ? 26.0 : 30.0) * m.scale),
      padding: EdgeInsets.symmetric(horizontal: 14 * m.scale, vertical: 5),
      decoration: BoxDecoration(
        color: color ?? MarqueeTheme.bar,
        borderRadius: MarqueeTheme.circular(15 * m.scale),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 6,
        children: [
          if (icon != null) Icon(icon, size: m.infoFont + 2, color: ink),
          Flexible(
            child: Text(
              text,
              style: TextStyle(
                fontSize: m.infoFont,
                fontWeight: FontWeight.w600,
                color: ink,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Whether this device plays the file as it is, asked of the server once
/// per file.
class _DirectPlayChip extends StatefulWidget {
  final AggregatedItem item;
  final Map<String, dynamic> source;
  final ItemDetailViewModel vm;
  final UserPreferences prefs;
  final MarqueeMetrics metrics;

  const _DirectPlayChip({
    required this.item,
    required this.source,
    required this.vm,
    required this.prefs,
    required this.metrics,
  });

  @override
  State<_DirectPlayChip> createState() => _DirectPlayChipState();
}

class _DirectPlayChipState extends State<_DirectPlayChip> {
  // Null while asking, and stays null when the question fails: a failed
  // check shows nothing rather than a guess.
  ({bool direct, String? reason})? _verdict;

  /// Bumped per question, so a late answer about the last file is dropped.
  int _asked = 0;

  @override
  void initState() {
    super.initState();
    _check();
  }

  @override
  void didUpdateWidget(_DirectPlayChip oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Another episode or version: the last answer stays up until the new
    // one comes, so the chip doesn't blink out between episodes.
    if (oldWidget.item.id != widget.item.id ||
        oldWidget.source['Id'] != widget.source['Id']) {
      _check();
    }
  }

  Future<void> _check() async {
    final asked = ++_asked;
    try {
      final streams = mediaSourceStreams(widget.source);
      final audio = [
        for (final s in streams)
          if (s['Type'] == 'Audio') s,
      ];
      final subtitles = [
        for (final s in streams)
          if (s['Type'] == 'Subtitle') s,
      ];
      final audioIndex =
          widget.vm.selectedAudioIndex ??
          highlightedAudioIndex(
            audioStreams: audio,
            seriesId: widget.item.seriesId,
            originalLanguage: widget.item.originalLanguage,
          );
      final subtitleIndex =
          widget.vm.selectedSubtitleIndex ??
          highlightedSubtitleIndex(
            subtitleStreams: subtitles,
            audioStreams: audio,
            seriesId: widget.item.seriesId,
            activeAudioIndex: audioIndex,
          );
      final info = await fetchDetailPlaybackInfo(
        itemId: widget.item.id,
        mediaSourceId: widget.source['Id']?.toString(),
        audioStreamIndex: audioIndex,
        subtitleStreamIndex: subtitleIndex,
        hasOtherVersions: widget.item.mediaSources.length > 1,
      );
      if (!mounted || asked != _asked) return;
      if (info.mediaSources.isEmpty) {
        setState(() => _verdict = null);
        return;
      }
      final l10n = AppLocalizations.of(context);
      final result = info.mediaSources.first;
      final mediaStreams = result.mediaStreams.isNotEmpty
          ? result.mediaStreams
          : streams;
      final dv = checkClientDolbyVisionTranscodeReason(
        mediaStreams,
        widget.prefs,
      );
      final direct = result.supportsDirectPlay && dv == null;
      String? reason;
      if (!direct) {
        final profile = GetIt.instance.isRegistered<PlaybackManager>()
            ? GetIt.instance<PlaybackManager>().backend?.getDeviceProfile()
            : null;
        reason = buildDirectPlayReasonItems(
          serverReasons: result.transcodingReasons,
          mediaSource: {
            'Container': result.container ?? widget.source['Container'],
            'Bitrate': result.bitrate ?? widget.source['Bitrate'],
            'MediaStreams': mediaStreams,
          },
          deviceProfile: profile,
          prefs: widget.prefs,
          l10n: l10n,
          selectedAudioIndex: audioIndex,
          selectedSubtitleIndex: subtitleIndex,
          maxStreamingBitrate: (profile?['MaxStreamingBitrate'] as num?)
              ?.toInt(),
        ).firstOrNull?.description;
      }
      setState(() => _verdict = (direct: direct, reason: reason));
    } catch (_) {
      // Nothing to show.
      if (mounted && asked == _asked) setState(() => _verdict = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    final verdict = _verdict;
    if (verdict == null) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    final ok = verdict.direct;
    final color = ok ? MarqueeTheme.statusAvailable : MarqueeTheme.statusError;
    final text = ok
        ? l10n.marqueeDirectPlayYes
        : [l10n.marqueeDirectPlayNo, ?verdict.reason].join(' · ');
    return _Chip(
      text: text,
      metrics: widget.metrics,
      icon: ok ? Icons.check : Icons.sync_alt,
      color: color.withValues(alpha: 0.18),
      textColor: Color.lerp(color, Colors.white, 0.35),
    );
  }
}

class _ReviewCard extends StatelessWidget {
  final TmdbReview review;
  final MarqueeMetrics metrics;

  const _ReviewCard({required this.review, required this.metrics});

  @override
  Widget build(BuildContext context) {
    final m = metrics;
    final date = review.createdAt;
    final rating = review.rating;
    final meta = [
      if (rating != null)
        '★ ${AppLocalizations.of(context).personalRatingOutOfTen(rating.toStringAsFixed(0))}',
      if (date != null)
        DateFormat.yMMM(Localizations.localeOf(context).toString())
            .format(date.toLocal()),
    ].join(' · ');
    return Container(
      padding: EdgeInsets.all(16 * m.scale),
      decoration: BoxDecoration(
        color: MarqueeTheme.bar,
        borderRadius: MarqueeTheme.circular(10 * m.scale),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        spacing: 4,
        children: [
          Text(
            review.author,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: m.infoFont + 2,
              fontWeight: FontWeight.w700,
              color: MarqueeTheme.text,
            ),
          ),
          if (meta.isNotEmpty)
            Text(
              meta,
              style: TextStyle(
                fontSize: m.infoFont - 1,
                color: MarqueeTheme.faint,
              ),
            ),
          const SizedBox(height: 4),
          Text(
            review.content,
            maxLines: m.isTv ? 2 : 3,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: m.infoFont,
              height: 1.4,
              color: MarqueeTheme.muted,
            ),
          ),
        ],
      ),
    );
  }
}
