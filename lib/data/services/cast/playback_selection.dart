import 'dart:math' as math;

import 'package:playback_core/playback_core.dart';

import '../../models/aggregated_item.dart';

/// What a cast plays: the item and every pick the viewer made for it.
///
/// Each field is required, so a caller states the version, tracks and start
/// it hands over instead of leaving one out unnoticed. A caller with no picks
/// to offer says so with [PlaybackSelection.serverDefaults].
class PlaybackSelection {
  const PlaybackSelection({
    required this.item,
    required this.startPositionTicks,
    required this.mediaSourceId,
    required this.pinMediaSource,
    required this.audioStreamIndex,
    required this.subtitleStreamIndex,
    this.queueItems,
  });

  /// The item from [startPositionTicks], in the version and tracks the
  /// server picks.
  const PlaybackSelection.serverDefaults({
    required this.item,
    required this.startPositionTicks,
  }) : queueItems = null,
       mediaSourceId = null,
       pinMediaSource = false,
       audioStreamIndex = null,
       subtitleStreamIndex = null;

  /// The [item] on [manager]'s screen as it plays there, with the rest of the
  /// queue. A version the viewer didn't pick isn't pinned, so the server can
  /// still fall back from one the receiver can't play.
  factory PlaybackSelection.playing(
    PlaybackManager manager,
    AggregatedItem item,
  ) {
    final queue = manager.queueService;
    final queueItems = queue.items
        .skip(math.max(0, queue.currentIndex))
        .whereType<AggregatedItem>()
        .toList(growable: false);
    return PlaybackSelection(
      item: item,
      queueItems: queueItems.length > 1 ? queueItems : null,
      startPositionTicks: manager.state.position.inMicroseconds * 10,
      mediaSourceId:
          manager.currentResolution?.mediaSourceId ??
          manager.pendingMediaSourceId,
      pinMediaSource: manager.pendingMediaSourcePinned,
      audioStreamIndex: manager.audioStreamIndex,
      subtitleStreamIndex: manager.subtitleStreamIndex,
    );
  }

  final AggregatedItem item;
  final List<AggregatedItem>? queueItems;
  final int? startPositionTicks;
  final String? mediaSourceId;

  /// The viewer picked [mediaSourceId], so a server that may swap versions
  /// (Silo) plays that one.
  final bool pinMediaSource;

  final int? audioStreamIndex;

  /// -1 is subtitles off.
  final int? subtitleStreamIndex;

  /// Whether a receiver with no track selection of its own needs the server
  /// to apply the picks, which takes a transcode. Subtitles off needs none,
  /// but its -1 still goes to the server, where it keeps a transcode from
  /// burning in the default subtitle.
  bool get hasTrackPick =>
      audioStreamIndex != null || (subtitleStreamIndex ?? -1) >= 0;

  Duration get startPosition =>
      Duration(microseconds: (startPositionTicks ?? 0) ~/ 10);

  @override
  String toString() =>
      'item=${item.id} source=$mediaSourceId pinned=$pinMediaSource '
      'audio=$audioStreamIndex subtitle=$subtitleStreamIndex '
      'start=$startPositionTicks';
}
