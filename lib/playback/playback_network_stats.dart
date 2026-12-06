/// One reading of a player's network and buffer state, for the playback stats
/// overlay. Rates rather than raw counters, so engines that only report rates,
/// like mpv's cache speed, can fill it too. Fields an engine can't report stay
/// null and the overlay leaves their rows out.
class PlaybackNetworkStats {
  const PlaybackNetworkStats({
    required this.bufferAhead,
    this.activityBitsPerSecond,
    this.bufferCeiling,
    this.bufferedBytes,
    this.targetBufferBytes,
    this.rebuffers,
    this.diskBufferedBytes,
    this.diskBufferCapacity,
    this.diskBufferAhead,
  });

  /// How much is buffered past the play position.
  final Duration bufferAhead;

  /// Data received from the network over the last second.
  final int? activityBitsPerSecond;

  /// The most the engine buffers ahead for this source.
  final Duration? bufferCeiling;

  /// Memory the buffer holds now, and the most it may hold.
  final int? bufferedBytes;
  final int? targetBufferBytes;

  /// Times playback stalled to buffer this item, seeks left out.
  final int? rebuffers;

  /// Bytes a disk buffer holds past the engine's loading position, and the
  /// disk buffer's size. Null without one. The memory buffer ends where the
  /// engine is loading, so these bytes come after [bufferedBytes]: the two add
  /// up to everything stored ahead of the play position. It keeps downloading
  /// while paused, which is why it's shown.
  final int? diskBufferedBytes;
  final int? diskBufferCapacity;

  /// [diskBufferedBytes] as play time, from the source's average bitrate. Comes
  /// after [bufferAhead] in the same way.
  final Duration? diskBufferAhead;
}

/// A player engine that can fill the playback stats overlay.
abstract interface class PlaybackNetworkStatsSource {
  /// The latest reading, or null before the engine has one.
  PlaybackNetworkStats? get networkStats;
}
