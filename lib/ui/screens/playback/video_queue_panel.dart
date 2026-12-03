import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:playback_core/playback_core.dart';

import '../../../data/models/aggregated_item.dart';
import '../../../l10n/app_localizations.dart';
import 'player_media_row.dart';
import 'queue_artwork.dart';

/// A view of the live playback queue, not a second queue or playlist editor.
class VideoQueuePanel extends StatefulWidget {
  const VideoQueuePanel({
    super.key,
    required this.queue,
    required this.onSelect,
    required this.onNext,
    required this.onPrevious,
    this.canNavigate,
    this.onError,
    this.navigationChanges,
    this.imageUrlForItem,
    this.showOverview = true,
  });
  final QueueService queue;
  final String? Function(dynamic)? imageUrlForItem;
  final bool showOverview;
  final Listenable? navigationChanges;
  final bool Function()? canNavigate;
  final Future<bool> Function(int) onSelect;
  final Future<bool> Function() onNext;
  final Future<bool> Function() onPrevious;
  /// Already sanitized action/type context, never raw exception text or URLs.
  final void Function(String message)? onError;

  @override
  State<VideoQueuePanel> createState() => _VideoQueuePanelState();
}

class _VideoQueuePanelState extends State<VideoQueuePanel> {
  static const _rowExtent = 130.0;
  final _rowFocus = <int, FocusNode>{};
  late final int _initialIndex;
  late final ScrollController _scroll;
  StreamSubscription<void>? _queueChanges;
  int? _failedRevision;
  int? _failedIndex;
  bool get _failedCurrent => _failed &&
      _failedRevision == widget.queue.revision &&
      _failedIndex == widget.queue.currentIndex;
  @override
  void initState() {
    super.initState();
    _initialIndex = widget.queue.currentIndex;
    _queueChanges = widget.queue.queueChangedStream.listen((_) {
      if (mounted && _failed) setState(() => _failed = false);
    });
    _scroll = ScrollController(
      initialScrollOffset: _initialIndex < 0 ? 0 : _initialIndex * _rowExtent,
    );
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
  bool _busy = false;
  bool _failed = false;
  Future<void> _select(int index, dynamic expected) async {
    final items = widget.queue.items;
    if (_busy ||
        !_canNavigate ||
        (index == widget.queue.currentIndex && !_failedCurrent) ||
        index >= items.length ||
        !identical(items[index], expected)) {
      return;
    }
    await _perform(() => widget.onSelect(index));
  }

  Future<void> _perform(Future<bool> Function() action, {String actionName = 'select'}) async {
    if (_busy || !_canNavigate) return;
    final revision = widget.queue.revision;
    setState(() {
      _busy = true;
      _failed = false;
    });
    try {
      final accepted = await action();
      if (!accepted) return;
    } catch (error) {
      try {
        widget.onError?.call('Queue $actionName failed (${error.runtimeType})');
      } catch (_) {
        // Diagnostic failures cannot escape a handled playback failure.
      }
      if (mounted && revision == widget.queue.revision) {
        setState(() {
          _failed = true;
          _failedRevision = revision;
          _failedIndex = widget.queue.currentIndex;
        });
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  String? _imageUrl(dynamic raw) {
    try {
      return widget.imageUrlForItem?.call(raw);
    } catch (_) {
      // A missing/offline server must not prevent inspecting the queue.
      return null;
    }
  }

  String _metadata(AppLocalizations l10n, AggregatedItem item) {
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

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: Listenable.merge([widget.navigationChanges]),
    builder: (context, _) => StreamBuilder<void>(
      stream: widget.queue.queueChangedStream,
      builder: (context, _) {
        final items = widget.queue.items;
        final l10n = AppLocalizations.of(context);
        return LayoutBuilder(
          builder: (context, constraints) => Align(
            alignment: Alignment.topCenter,
            heightFactor: 1,
            child: SizedBox(
              width: double.infinity,
              height: math.min(
                constraints.maxHeight,
                64 +
                    math.max(1, items.length) * _rowExtent +
                    (_failed ? 24 : 0) +
                    (_busy ? 2 : 0),
              ),
              child: Material(
                type: MaterialType.transparency,
                textStyle: DefaultTextStyle.of(context).style
                    .copyWith(color: Colors.white),
                child: Column(
                  children: [
                    if (_failed)
                      Semantics(liveRegion: true, child: Text(l10n.error)),
                    if (_busy) const LinearProgressIndicator(minHeight: 2),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
                      child: Row(
                        children: [
                          Semantics(
                            label: l10n.playerQueue,
                            child: Text(
                              items.isEmpty
                                  ? '0 / 0'
                                  : '${widget.queue.currentIndex + 1} / ${items.length}',
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          const Spacer(),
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
                            tooltip: l10n.playerPreviousQueueItem,
                            icon: const Icon(Icons.skip_previous),
                            onPressed: _canNavigate && widget.queue.hasPrevious
                                ? () => _perform(widget.onPrevious, actionName: 'previous')
                                : null,
                          ),
                          const SizedBox(width: 8),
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
                            tooltip: l10n.playerNextQueueItem,
                            icon: const Icon(Icons.skip_next),
                            onPressed: _canNavigate && widget.queue.hasNext
                                ? () => _perform(widget.onNext, actionName: 'next')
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
                              itemExtent: _rowExtent,
                              itemCount: items.length,
                              itemBuilder: (context, index) {
                                final raw = items[index];
                                final item = raw is AggregatedItem
                                    ? raw
                                    : AggregatedItem(
                                        id: raw is Map<String, dynamic>
                                            ? raw['Id']?.toString() ?? ''
                                            : '',
                                        serverId: '',
                                        rawData: raw is Map<String, dynamic>
                                            ? raw
                                            : const {},
                                      );
                                return PlayerMediaRow(
                                  focusableWhenDisabled: true,
                                  key: ValueKey('queue-item-$index'),
                                  item: item,
                                  imageUrl: _imageUrl(raw),
                        cacheManager: queueArtworkCacheManager,
                                  title: item.name.isNotEmpty
                                      ? item.name
                                      : l10n.syncPlayQueueItemFallback(
                                          index + 1,
                                        ),
                                  contextLabel: _metadata(l10n, item),
                                  isPlaying: index == widget.queue.currentIndex,
                                  showPlayingIndicator: true,
                                  showMarkers: false,
                                  showOverview: widget.showOverview,
                                  thumbnailWidth: (constraints.maxWidth * 0.25)
                                      .clamp(80.0, 160.0),
                                  focusNode: _rowFocus.putIfAbsent(
                                    index,
                                    () => FocusNode(
                                      debugLabel: 'Queue occurrence $index',
                                    ),
                                  ),
                                  autofocus: index == _initialIndex,
                                  onSelect: !_canNavigate
                                      ? null
                                      : () => _select(index, raw),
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
