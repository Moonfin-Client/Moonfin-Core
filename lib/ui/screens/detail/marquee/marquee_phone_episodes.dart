import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

import '../../../../data/models/aggregated_item.dart';
import '../../../../data/viewmodels/item_detail_view_model.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../util/platform_detection.dart';
import '../../../../preference/user_preferences.dart';
import '../../../../util/playback_time_label.dart';
import '../../../widgets/live_tv/recorded_by.dart';
import '../../../widgets/offline_aware_image.dart';
import '../../../widgets/overlay_sheet.dart';
import '../../../widgets/rating_display.dart';
import 'marquee_info_line.dart';
import 'marquee_layout.dart';
import 'marquee_rows.dart';
import 'marquee_series.dart';
import 'marquee_skeleton.dart';
import 'marquee_theme.dart';
import 'marquee_ticket.dart';
import '../../../../util/episode_labels.dart';

/// A season's episodes as a list, for the phone: the still plays the
/// episode, the rest of the row opens its sheet. A phone has no focus, so
/// nothing here picks an episode and the page's hero never changes.
class MarqueeEpisodeList extends StatelessWidget {
  final List<AggregatedItem> episodes;
  final String? Function(AggregatedItem episode) imageUrlOf;
  final String? Function(AggregatedItem episode) overviewOf;
  final ValueChanged<AggregatedItem> onPlay;
  final ValueChanged<AggregatedItem> onOpen;

  const MarqueeEpisodeList({
    super.key,
    required this.episodes,
    required this.imageUrlOf,
    required this.overviewOf,
    required this.onPlay,
    required this.onOpen,
  });

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    mainAxisSize: MainAxisSize.min,
    spacing: 20,
    children: [
      for (final episode in episodes)
        _EpisodeTile(
          key: ValueKey(episode.id),
          episode: episode,
          imageUrl: imageUrlOf(episode),
          overview: overviewOf(episode),
          onPlay: () => onPlay(episode),
          onOpen: () => onOpen(episode),
        ),
    ],
  );
}

/// "E4 · Name", or "E4-5 · Name" for a multi-episode file.
String marqueeEpisodeTitle(AggregatedItem episode, AppLocalizations l10n) => [
  ?episode.shortEpisodeLabel(l10n),
  episode.name,
].join(' · ');

class _EpisodeTile extends StatelessWidget {
  final AggregatedItem episode;
  final String? imageUrl;
  final String? overview;
  final VoidCallback onPlay;
  final VoidCallback onOpen;

  const _EpisodeTile({
    super.key,
    required this.episode,
    required this.imageUrl,
    required this.overview,
    required this.onPlay,
    required this.onOpen,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final prefs = GetIt.instance<UserPreferences>();
    final runtime = episode.runtime;
    final hasRuntime = runtime != null && runtime > Duration.zero;
    // Part way through, it ends when what is left does.
    final ends = hasRuntime
        ? formatPlaybackEndsAt(
            context,
            position: episode.isPlayed
                ? Duration.zero
                : episode.playbackPosition ?? Duration.zero,
            duration: runtime,
            use24Hour: prefs.get(UserPreferences.use24HourClock),
          )
        : '';
    final time = [
      if (hasRuntime) formatRuntimeShort(runtime),
      if (ends.isNotEmpty) ends,
    ].join(' · ');
    final progress = ((episode.playedPercentage ?? 0) / 100).clamp(0.0, 1.0);
    final overview = this.overview;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _Pressable(
          label: '${l10n.play} ${episode.name}',
          radius: 10,
          onPressed: onPlay,
          child: ClipRRect(
            borderRadius: MarqueeTheme.circular(10),
            child: SizedBox(
              width: 136,
              height: 76.5,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  if (imageUrl case final url?)
                    OfflineAwareImage(imageUrl: url, fit: BoxFit.cover)
                  else
                    ColoredBox(color: MarqueeTheme.placeholder),
                  Center(
                    child: Icon(
                      Icons.play_circle_fill_rounded,
                      size: 32,
                      color: Colors.white.withValues(alpha: 0.92),
                    ),
                  ),
                  if (episode.isPlayed)
                    Positioned(
                      top: 6,
                      right: 6,
                      child: Icon(
                        Icons.check_circle_rounded,
                        size: 18,
                        color: MarqueeTheme.accent,
                      ),
                    ),
                  Positioned(
                    top: 4,
                    left: 4,
                    // Small enough to stay above the play icon.
                    child: RecordedByBadge(item: episode, cardWidth: 90),
                  ),
                  if (progress > 0 && !episode.isPlayed)
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 0,
                      child: LinearProgressIndicator(
                        value: progress,
                        minHeight: 3,
                        backgroundColor: Colors.white.withValues(alpha: 0.18),
                        color: MarqueeTheme.accent,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: _Pressable(
            radius: 8,
            onPressed: onOpen,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  marqueeEpisodeTitle(episode, AppLocalizations.of(context)),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: MarqueeTheme.text,
                  ),
                ),
                if (time.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(
                    time,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 13, color: MarqueeTheme.faint),
                  ),
                ],
                if (overview != null) ...[
                  const SizedBox(height: 6),
                  Text(
                    overview,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 13,
                      height: 1.38,
                      color: MarqueeTheme.muted,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// A tap target a keyboard reaches too: Enter or Select presses it, and
/// focus shows as an outline, except on a touch screen. A narrow browser
/// window gets the phone's list and a keyboard.
class _Pressable extends StatefulWidget {
  final VoidCallback onPressed;
  final String? label;
  final double radius;
  final Widget child;

  const _Pressable({
    required this.onPressed,
    required this.radius,
    required this.child,
    this.label,
  });

  @override
  State<_Pressable> createState() => _PressableState();
}

class _PressableState extends State<_Pressable> {
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    final radius = MarqueeTheme.circular(widget.radius);
    return Semantics(
      button: true,
      label: widget.label,
      child: InkWell(
        onTap: widget.onPressed,
        onFocusChange: (focused) => setState(() => _focused = focused),
        mouseCursor: SystemMouseCursors.click,
        borderRadius: radius,
        splashFactory: NoSplash.splashFactory,
        highlightColor: Colors.transparent,
        hoverColor: Colors.transparent,
        focusColor: Colors.transparent,
        child: Container(
          foregroundDecoration: _focused && !PlatformDetection.useMobileUi
              ? BoxDecoration(
                  borderRadius: radius,
                  border: Border.all(color: MarqueeTheme.focusRing, width: 2),
                )
              : null,
          child: widget.child,
        ),
      ),
    );
  }
}

/// Opens a sheet from the bottom over the page: an episode, or the list of
/// seasons.
Future<void> showMarqueeSheet(
  BuildContext context, {
  required WidgetBuilder builder,
}) => showFocusRestoringModalBottomSheet<void>(
  context: context,
  isScrollControlled: true,
  useSafeArea: true,
  showDragHandle: true,
  backgroundColor: MarqueeTheme.background,
  constraints: BoxConstraints(
    maxHeight: MediaQuery.sizeOf(context).height * 0.9,
  ),
  builder: builder,
);

/// An episode on the phone, in a sheet: its number and name, the info line,
/// ratings, the whole synopsis, its own strip and media line, then Episode
/// details. The list's copy stands in until the episode's own is in.
class MarqueeEpisodeSheet extends StatelessWidget {
  final AggregatedItem episode;
  final ItemDetailViewModel vm;
  final MarqueeMetrics metrics;
  final String? Function(AggregatedItem item) overviewOf;

  /// Built by the page, which owns the strip, the media line and the
  /// details block. The strip only once the episode is in.
  final Widget Function(AggregatedItem item) strip;
  final Widget Function(AggregatedItem item) mediaLine;
  final Widget? Function(AggregatedItem item) details;

  /// Asks for the episode again after its load failed.
  final VoidCallback onRetry;

  const MarqueeEpisodeSheet({
    super.key,
    required this.episode,
    required this.vm,
    required this.metrics,
    required this.onRetry,
    required this.overviewOf,
    required this.strip,
    required this.mediaLine,
    required this.details,
  });

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: vm,
    builder: (context, _) {
      final m = metrics;
      final ready = MarqueeItemModels.isReady(vm);
      final item = ready ? vm.item! : episode;
      final stub = marqueeStub(item, AppLocalizations.of(context));
      final overview = overviewOf(item);
      final ratings = RatingsRow.forDetailScreen(
        item: item,
        extraRatings: vm.ratings,
        ratingPages: vm.ratingPages,
        prefs: GetIt.instance<UserPreferences>(),
        centered: true,
      );
      final details = ready ? this.details(item) : null;
      return SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(m.side, 0, m.side, m.side + 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (stub != null)
              Text(
                stub,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: m.infoFont,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.2,
                  color: MarqueeTheme.faint,
                ),
              ),
            SizedBox(height: m.gap * 0.4),
            Text(
              item.name,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: m.titleFont,
                fontWeight: FontWeight.w700,
                color: MarqueeTheme.text,
              ),
            ),
            SizedBox(height: m.gap),
            MarqueeInfoLine(item: item, vm: vm, metrics: m),
            RecordedByDetailLine(item: item, textAlign: TextAlign.center),
            if (ratings != null) ...[
              SizedBox(height: m.gap * 0.6),
              Center(child: ratings),
            ],
            if (overview != null) ...[
              SizedBox(height: m.gap),
              Text(
                overview,
                textAlign: TextAlign.justify,
                style: TextStyle(
                  fontSize: m.infoFont + 1,
                  height: 1.45,
                  color: MarqueeTheme.muted,
                ),
              ),
            ],
            SizedBox(height: m.gap * 1.4),
            // The strip keeps its room while the episode loads. A failed
            // load says so and offers Retry in its place.
            if (ready)
              strip(item)
            else if (vm.state == ItemDetailState.error)
              Column(
                mainAxisSize: MainAxisSize.min,
                spacing: m.gap,
                children: [
                  Text(
                    AppLocalizations.of(context).failedToLoad,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: m.infoFont + 1,
                      color: MarqueeTheme.muted,
                    ),
                  ),
                  Center(
                    child: MarqueeRetryButton(metrics: m, onRetry: onRetry),
                  ),
                ],
              )
            else
              SizedBox(height: m.stripHeight),
            SizedBox(height: m.gap * 0.8),
            if (ready) Center(child: mediaLine(item)),
            if (details != null) ...[SizedBox(height: m.gap * 2), details],
          ],
        ),
      );
    },
  );
}

/// Every season of a show, for the phone's season picker: poster, name,
/// episode count and how much is watched. The current one is lit and
/// scrolled into view.
class MarqueeSeasonSheet extends StatefulWidget {
  final List<AggregatedItem> seasons;
  final String? currentId;
  final String? Function(AggregatedItem season) posterOf;
  final ValueChanged<AggregatedItem> onPick;
  final MarqueeMetrics metrics;

  const MarqueeSeasonSheet({
    super.key,
    required this.seasons,
    required this.currentId,
    required this.posterOf,
    required this.onPick,
    required this.metrics,
  });

  @override
  State<MarqueeSeasonSheet> createState() => _MarqueeSeasonSheetState();
}

class _MarqueeSeasonSheetState extends State<MarqueeSeasonSheet> {
  static const _rowExtent = 85.0;

  late final _scroll = ScrollController(
    // The current season one row down from the top.
    initialScrollOffset:
        (widget.seasons.indexWhere((s) => s.id == widget.currentId) - 1)
            .clamp(0, widget.seasons.length) *
        _rowExtent,
  );

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final m = widget.metrics;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: m.side),
          child: MarqueeRowTitle(
            title: l10n.seasons,
            count: widget.seasons.length,
            metrics: m,
          ),
        ),
        const SizedBox(height: 8),
        Flexible(
          child: ListView.builder(
            controller: _scroll,
            shrinkWrap: true,
            itemExtent: _rowExtent,
            padding: EdgeInsets.fromLTRB(m.side - 8, 0, m.side - 8, 16),
            itemCount: widget.seasons.length,
            itemBuilder: (context, i) => _seasonRow(widget.seasons[i], l10n),
          ),
        ),
      ],
    );
  }

  Widget _seasonRow(AggregatedItem season, AppLocalizations l10n) {
    final current = season.id == widget.currentId;
    final poster = widget.posterOf(season);
    final count = season.childCount;
    final unplayed = season.unplayedItemCount ?? 0;
    return Semantics(
      button: true,
      selected: current,
      child: InkWell(
        onTap: () => widget.onPick(season),
        borderRadius: MarqueeTheme.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: current ? MarqueeTheme.pillFocusFill : null,
            borderRadius: MarqueeTheme.circular(12),
          ),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: MarqueeTheme.circular(6),
                child: SizedBox(
                  width: 50,
                  height: 75,
                  child: poster == null
                      ? ColoredBox(color: MarqueeTheme.placeholder)
                      : OfflineAwareImage(imageUrl: poster, fit: BoxFit.cover),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      season.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: current ? FontWeight.w700 : FontWeight.w600,
                        color: MarqueeTheme.text,
                      ),
                    ),
                    if (count != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        l10n.episodeCount(count),
                        style: TextStyle(
                          fontSize: 13,
                          color: MarqueeTheme.faint,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              if (season.isPlayed)
                Icon(
                  Icons.check_circle_rounded,
                  size: 20,
                  color: MarqueeTheme.accent,
                )
              else if (unplayed > 0)
                Container(
                  constraints: const BoxConstraints(minWidth: 24),
                  height: 24,
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: MarqueeTheme.accent,
                    borderRadius: MarqueeTheme.circular(12),
                  ),
                  child: Text(
                    '$unplayed',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: MarqueeTheme.onAccent,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
