import '../../models/aggregated_item.dart';

/// What a cast plays: the item and every pick the viewer made for it.
///
/// Each field is required, so a caller states the version, tracks and start
/// it hands over instead of leaving one out unnoticed. A caller with no
/// versions or tracks to offer (audio, audiobooks) says so with
/// [PlaybackSelection.serverDefaults].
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
    this.queueItems,
  }) : mediaSourceId = null,
       pinMediaSource = false,
       audioStreamIndex = null,
       subtitleStreamIndex = null;

  final AggregatedItem item;
  final List<AggregatedItem>? queueItems;

  /// Where on the item's own timeline playback starts; null or 0 is the
  /// start.
  final int? startPositionTicks;

  final String? mediaSourceId;

  /// The viewer picked [mediaSourceId], so a server that may swap versions
  /// (Silo) plays that one.
  final bool pinMediaSource;

  final int? audioStreamIndex;

  /// -1 is subtitles off.
  final int? subtitleStreamIndex;

  /// Subtitles off arrives as -1, which is the absence of a pick rather than
  /// a pick. The -1 itself still goes to the server, where it keeps a
  /// transcode from burning in the subtitle the server would default to.
  bool get hasSubtitlePick =>
      subtitleStreamIndex != null && subtitleStreamIndex! >= 0;

  /// Whether a receiver with no track selection of its own needs the server
  /// to apply the picks (a transcode).
  bool get hasTrackPick => audioStreamIndex != null || hasSubtitlePick;

  /// The same picks from [ticks].
  PlaybackSelection withStart(int? ticks) => PlaybackSelection(
    item: item,
    queueItems: queueItems,
    startPositionTicks: ticks,
    mediaSourceId: mediaSourceId,
    pinMediaSource: pinMediaSource,
    audioStreamIndex: audioStreamIndex,
    subtitleStreamIndex: subtitleStreamIndex,
  );

  Duration get startPosition =>
      Duration(microseconds: (startPositionTicks ?? 0) ~/ 10);

  @override
  String toString() =>
      'item=${item.id} source=$mediaSourceId pinned=$pinMediaSource '
      'audio=$audioStreamIndex subtitle=$subtitleStreamIndex '
      'start=$startPositionTicks';
}
