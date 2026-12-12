import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart' hide RepeatMode;
import 'package:get_it/get_it.dart';
import 'package:moonfin_design/moonfin_design.dart';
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

/// The playing queue, to see what's coming, jump to any item and change its
/// shuffle and repeat. It never edits the entries themselves.
class VideoQueuePanel extends StatefulWidget {
  const VideoQueuePanel({
    super.key,
    required this.queue,
    required this.onSelect,
    this.canNavigate,
    this.navigationChanges,
    this.onShuffle,
    this.onRepeat,
  });

  final QueueService queue;
  final Future<void> Function(int index) onSelect;

  /// False while the queue isn't this device's to move, so it can only be
  /// looked at. Rechecked on every press.
  final bool Function()? canNavigate;
  final Listenable? navigationChanges;

  /// Toggle shuffle or step repeat (off, all, one). Each returns whether the
  /// change was made; without one its button isn't shown.
  final bool Function()? onShuffle;
  final bool Function()? onRepeat;

  @override
  State<VideoQueuePanel> createState() => _VideoQueuePanelState();
}

class _VideoQueuePanelState extends State<VideoQueuePanel> {
  final _rowFocus = <int, FocusNode>{};
  late final int _initialIndex;
  late final ScrollController _scroll;
  StreamSubscription<void>? _queueChanges;
  bool _busy = false;
  Object? _failedOccurrence;

  @override
  void initState() {
    super.initState();
    _initialIndex = widget.queue.currentIndex;
    _scroll = ScrollController(
      initialScrollOffset: math.max(0, _initialIndex) * playerMediaRowExtent,
    );
    _queueChanges = widget.queue.queueChangedStream.listen((_) {
      final failed = _failedOccurrence;
      if (mounted &&
          failed != null &&
          widget.queue.indexOfOccurrence(failed) < 0) {
        setState(() => _failedOccurrence = null);
      }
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

  /// [expected] is the row's occurrence, not the media item (which may repeat).
  Future<void> _select(int index, Object? expected) async {
    if (_busy ||
        !_canNavigate ||
        expected == null ||
        !identical(widget.queue.occurrenceIdentityAt(index), expected) ||
        (index == widget.queue.currentIndex &&
            !identical(_failedOccurrence, expected))) {
      return;
    }
    setState(() {
      _busy = true;
      _failedOccurrence = null;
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
      if (mounted && widget.queue.indexOfOccurrence(expected) >= 0) {
        setState(() => _failedOccurrence = expected);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _step(int delta) {
    final items = widget.queue.items;
    if (items.isEmpty) return;
    final index = (widget.queue.currentIndex + delta) % items.length;
    unawaited(_select(index, widget.queue.occurrenceIdentityAt(index)));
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

  /// A shuffle/repeat toggle whose state does not depend on a shade alone: the
  /// focus highlight tints a whole button, so an active mode also gets the
  /// accent colour and a bar under the symbol, while off stays a dim outline.
  /// Repeat one keeps the "1" glyph. Only the plain outline glyphs are used:
  /// Material's filled "_on" variants drew as solid squares on a Fire TV.
  Widget _modeButton({
    required Key key,
    required IconData icon,
    required String tooltip,
    required bool selected,
    required VoidCallback? onPressed,
  }) {
    final accent = AppColorScheme.accent;
    return Stack(
      alignment: Alignment.center,
      children: [
        IconButton(
          key: key,
          style: IconButton.styleFrom(
            backgroundColor: selected ? Colors.white30 : Colors.white10,
            foregroundColor: Colors.white,
            disabledForegroundColor: Colors.white38,
            minimumSize: const Size(48, 48),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          tooltip: tooltip,
          isSelected: selected,
          icon: Icon(
            icon,
            color: onPressed == null
                ? null
                : (selected ? accent : Colors.white60),
          ),
          onPressed: onPressed,
        ),
        if (selected)
          Positioned(
            bottom: 5,
            child: IgnorePointer(
              child: Container(
                key: ValueKey('${(key as ValueKey<String>).value}-active'),
                width: 18,
                height: 3,
                decoration: BoxDecoration(
                  color: accent,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
          ),
      ],
    );
  }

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
        final canChangeMode =
            canNavigate && queue.currentOccurrenceIdentity != null;
        final failure = _failedOccurrence;
        final failedIndex = failure == null
            ? -1
            : queue.indexOfOccurrence(failure);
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
                    (failedIndex >= 0 ? 24 : 0) +
                    // The mode buttons wrap under the counter on a phone.
                    (constraints.maxWidth < 360 &&
                            (widget.onShuffle != null ||
                                widget.onRepeat != null)
                        ? 56
                        : 0) +
                    (_busy ? 2 : 0),
              ),
              child: Material(
                type: MaterialType.transparency,
                textStyle: DefaultTextStyle.of(context).style
                    .copyWith(color: Colors.white),
                child: Column(
                  children: [
                    if (failedIndex >= 0)
                      Semantics(
                        liveRegion: true,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(l10n.error),
                            Text(' · ${failedIndex + 1} / ${items.length}'),
                          ],
                        ),
                      ),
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
                          // Wraps to a second line on a narrow phone.
                          Expanded(
                            child: Wrap(
                              alignment: WrapAlignment.end,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              spacing: 8,
                              runSpacing: 8,
                              children: [
                                if (widget.onShuffle case final onShuffle?)
                                  _modeButton(
                                    key: const ValueKey('queue-shuffle'),
                                    icon: Icons.shuffle,
                                    tooltip: queue.isShuffled
                                        ? l10n.shuffle
                                        : '${l10n.shuffle}: ${l10n.off}',
                                    selected: queue.isShuffled,
                                    onPressed: canChangeMode && items.length > 1
                                        ? () {
                                            if (_canNavigate &&
                                                queue.currentOccurrenceIdentity !=
                                                    null) {
                                              onShuffle();
                                            }
                                          }
                                        : null,
                                  ),
                                if (widget.onRepeat case final onRepeat?)
                                  _modeButton(
                                    key: const ValueKey('queue-repeat'),
                                    icon:
                                        queue.repeatMode == RepeatMode.repeatOne
                                        ? Icons.repeat_one
                                        : Icons.repeat,
                                    tooltip: switch (queue.repeatMode) {
                                      RepeatMode.none => l10n.queueRepeatOff,
                                      RepeatMode.repeatAll =>
                                        l10n.queueRepeatAll,
                                      RepeatMode.repeatOne =>
                                        l10n.queueRepeatOne,
                                    },
                                    selected:
                                        queue.repeatMode != RepeatMode.none,
                                    onPressed: canChangeMode
                                        ? () {
                                            if (_canNavigate &&
                                                queue.currentOccurrenceIdentity !=
                                                    null) {
                                              onRepeat();
                                            }
                                          }
                                        : null,
                                  ),
                                _stepButton(
                                  Icons.skip_previous,
                                  l10n.playerPreviousQueueItem,
                                  canNavigate && queue.hasPrevious
                                      ? () => _step(-1)
                                      : null,
                                ),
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
                                final occurrence = queue.occurrenceIdentityAt(
                                  index,
                                );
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
                                      ? () => unawaited(
                                          _select(index, occurrence),
                                        )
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
