import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:playback_core/playback_core.dart';

import '../../../data/models/aggregated_item.dart';
import '../../../data/services/log_service.dart';
import '../../../l10n/app_localizations.dart';
import '../../../preference/user_preferences.dart';
import '../../../util/overview_text.dart';
import '../../widgets/nav_styles/nav_art.dart';
import 'player_media_row.dart';

/// A queue entry as an item, whether it was queued as one or as raw data.
AggregatedItem queueItem(dynamic raw) => raw is AggregatedItem
    ? raw
    : AggregatedItem(
        id: raw is Map ? raw['Id']?.toString() ?? '' : '',
        serverId: '',
        rawData: raw is Map<String, dynamic> ? raw : const {},
      );

/// The line over a queue entry's title: the show and episode, or the kind,
/// year and rating.
String queueItemLine(AppLocalizations l10n, AggregatedItem item) {
  final episode = item.type == 'Episode';
  return [
    if (episode && item.seriesName?.isNotEmpty == true) item.seriesName!,
    if (episode && item.parentIndexNumber != null && item.indexNumber != null)
      l10n.seasonEpisodeLabel(item.parentIndexNumber!, item.indexNumber!)
    else if (episode && item.indexNumber != null)
      l10n.episodeNumber(item.indexNumber!)
    else if (item.type == 'Movie')
      l10n.movie,
    if (!episode && item.productionYear != null) '${item.productionYear}',
    if (item.officialRating?.isNotEmpty == true) item.officialRating!,
  ].join(' · ');
}

/// The playing queue, to see what's coming and jump to any item. It never
/// changes the queue itself.
class VideoQueuePanel extends StatefulWidget {
  const VideoQueuePanel({
    super.key,
    required this.queue,
    required this.onSelect,
    this.canNavigate,
    this.navigationChanges,
  });

  final QueueService queue;
  final Future<void> Function(int index) onSelect;

  /// False while the queue isn't this device's to move, so it can only be
  /// looked at. Rechecked on every press.
  final bool Function()? canNavigate;
  final Listenable? navigationChanges;

  @override
  State<VideoQueuePanel> createState() => _VideoQueuePanelState();
}

class _VideoQueuePanelState extends State<VideoQueuePanel> {
  final _rowFocus = <int, FocusNode>{};
  late final int _initialIndex;
  late final ScrollController _scroll;
  StreamSubscription<void>? _queueChanges;
  bool _busy = false;
  int? _failedIndex;

  @override
  void initState() {
    super.initState();
    _initialIndex = widget.queue.currentIndex;
    _scroll = ScrollController(
      initialScrollOffset: math.max(0, _initialIndex) * playerMediaRowExtent,
    );
    // Whatever failed belonged to the queue as it was.
    _queueChanges = widget.queue.queueChangedStream.listen((_) {
      if (mounted && _failedIndex != null) setState(() => _failedIndex = null);
    });
  }

  @override
  void dispose() {
    _queueChanges?.cancel();
    _scroll.dispose();
    for (final node in _rowFocus.values) {
      node.dispose();
    }
    super.dispose();
  }

  bool get _canNavigate => widget.canNavigate?.call() ?? true;

  /// [expected] is the item the press was for, so a queue that changed under
  /// it doesn't start a different one.
  Future<void> _select(int index, dynamic expected) async {
    final items = widget.queue.items;
    if (_busy ||
        !_canNavigate ||
        index < 0 ||
        index >= items.length ||
        !identical(items[index], expected) ||
        (index == widget.queue.currentIndex && _failedIndex != index)) {
      return;
    }
    setState(() {
      _busy = true;
      _failedIndex = null;
    });
    try {
      await widget.onSelect(index);
    } catch (error) {
      // The type only, since a playback error can carry a stream URL and its
      // token.
      if (GetIt.instance.isRegistered<LogService>()) {
        GetIt.instance<LogService>().log(
          LogCategory.playback,
          'Playback queue item failed to start (${error.runtimeType})',
          level: LogLevel.error,
        );
      }
      if (mounted) setState(() => _failedIndex = index);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _step(int delta) {
    final items = widget.queue.items;
    if (items.isEmpty) return;
    final index = (widget.queue.currentIndex + delta) % items.length;
    unawaited(_select(index, items[index]));
    // A phone may only fit one row, so the item now starting is scrolled to.
    if (_busy && _scroll.hasClients) {
      unawaited(
        _scroll.animateTo(
          math.min(
            index * playerMediaRowExtent,
            _scroll.position.maxScrollExtent,
          ),
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
        ),
      );
    }
  }

  Widget _stepButton(IconData icon, String tooltip, VoidCallback? onPressed) =>
      IconButton(
        style: IconButton.styleFrom(
          backgroundColor: Colors.white10,
          foregroundColor: Colors.white,
          disabledForegroundColor: Colors.white38,
          minimumSize: const Size(48, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        tooltip: tooltip,
        icon: Icon(icon),
        onPressed: onPressed,
      );

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: Listenable.merge([widget.navigationChanges]),
    builder: (context, _) => StreamBuilder<void>(
      stream: widget.queue.queueChangedStream,
      builder: (context, _) {
        final l10n = AppLocalizations.of(context);
        final prefs = GetIt.instance<UserPreferences>();
        final queue = widget.queue;
        final items = queue.items;
        final canNavigate = _canNavigate && !_busy;
        return LayoutBuilder(
          // Aligned so a short queue keeps its own height in a tall dialog.
          builder: (context, constraints) => Align(
            alignment: Alignment.topCenter,
            heightFactor: 1,
            child: SizedBox(
              width: double.infinity,
              height: math.min(
                constraints.maxHeight,
                64 +
                    math.max(1, items.length) * playerMediaRowExtent +
                    (_failedIndex != null ? 24 : 0) +
                    (_busy ? 2 : 0),
              ),
              child: Material(
                type: MaterialType.transparency,
                textStyle: DefaultTextStyle.of(context).style
                    .copyWith(color: Colors.white),
                child: Column(
                  children: [
                    if (_failedIndex != null)
                      Semantics(liveRegion: true, child: Text(l10n.error)),
                    if (_busy) const LinearProgressIndicator(minHeight: 2),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
                      child: Row(
                        children: [
                          Text(
                            items.isEmpty
                                ? '0 / 0'
                                : '${queue.currentIndex + 1} / ${items.length}',
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const Spacer(),
                          _stepButton(
                            Icons.skip_previous,
                            l10n.playerPreviousQueueItem,
                            canNavigate && queue.hasPrevious
                                ? () => _step(-1)
                                : null,
                          ),
                          const SizedBox(width: 8),
                          _stepButton(
                            Icons.skip_next,
                            l10n.playerNextQueueItem,
                            canNavigate && queue.hasNext
                                ? () => _step(1)
                                : null,
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: items.isEmpty
                          ? Center(child: Text(l10n.queueIsEmpty))
                          : ListView.builder(
                              controller: _scroll,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                              ),
                              itemExtent: playerMediaRowExtent,
                              itemCount: items.length,
                              itemBuilder: (context, index) {
                                final raw = items[index];
                                final item = queueItem(raw);
                                return PlayerMediaRow(
                                  key: ValueKey('queue-item-$index'),
                                  item: item,
                                  imageUrl: navWideArtUrl(item, maxWidth: 360),
                                  isPlaying: index == queue.currentIndex,
                                  showOverview: !hidesMediaDescription(
                                    itemType: item.type,
                                    prefs: prefs,
                                  ),
                                  contextLabel: queueItemLine(l10n, item),
                                  focusNode: _rowFocus.putIfAbsent(
                                    index,
                                    () => FocusNode(
                                      debugLabel: 'Queue item $index',
                                    ),
                                  ),
                                  autofocus: index == _initialIndex,
                                  onSelect: canNavigate
                                      ? () => unawaited(_select(index, raw))
                                      : null,
                                );
                              },
                            ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    ),
  );
}
