import 'dart:collection';

import 'package:background_downloader/background_downloader.dart' as bgd;
import 'package:get_it/get_it.dart';
import 'package:path/path.dart' as p;

import '../auth/repositories/user_repository.dart';
import '../data/models/aggregated_item.dart';
import '../data/models/download_quality.dart';
import '../data/utils/video_range_label.dart';
import '../preference/user_preferences.dart';
import 'audio_track_logic.dart';
import 'media_source_summary.dart';
import 'platform_detection.dart';

/// Whether download actions may be offered on this device at all.
///
/// Android TV keeps them hidden until the user switches the Download button
/// on, in the Details screen's Action Buttons or with Enable Offline Downloads
/// under Storage. Both write the synced TV button list, so every TV the user
/// signs in on agrees. Every other platform that supports downloads offers
/// them unconditionally. Existing downloads and the management screens are
/// never affected by this gate.
bool showsTvDownloadActions(UserPreferences prefs) =>
    !PlatformDetection.isTV ||
    (prefs.tvDownloadListDecides &&
        !_hiddenTvButtons(prefs).contains('download'));

/// Switches the TV Download button, and with it [showsTvDownloadActions].
Future<void> setTvDownloadActionsShown(UserPreferences prefs, bool shown) {
  final ids = _hiddenTvButtons(prefs)..remove('download');
  if (!shown) ids.add('download');
  return prefs.set(UserPreferences.hiddenDetailButtonsTv, ids.join(','));
}

List<String> _hiddenTvButtons(UserPreferences prefs) => prefs
    .get(UserPreferences.hiddenDetailButtonsTv)
    .split(',')
    .where((id) => id.isNotEmpty)
    .toList();

/// Whether the signed in user may start a download here.
///
/// Every entry point that offers a download has to ask this, because the
/// server can forbid downloading outright and a screen that skips the check
/// hands out a button the rest of the app would refuse.
bool userCanDownload() {
  final user = GetIt.instance<UserRepository>().currentUser;
  return PlatformDetection.supportsOfflineDownloads &&
      showsTvDownloadActions(GetIt.instance<UserPreferences>()) &&
      (user?.canDownload ?? false);
}

/// The base directory, directory and filename a download task needs to write
/// [savePath].
///
/// On Windows, Task.split strips the drive and pairs what is left with the root
/// base directory, which resolves to an empty string there, so the task writes
/// relative to the working directory instead of the drive the user picked. The
/// package wants the drive kept in the directory when the base is root.
Future<(bgd.BaseDirectory, String, String)> splitDownloadPath(
  String savePath,
) async {
  if (PlatformDetection.isWindows) {
    return (
      bgd.BaseDirectory.root,
      p.windows.normalize(p.windows.dirname(savePath)),
      p.windows.basename(savePath),
    );
  }
  return bgd.Task.split(filePath: savePath);
}

/// A download ETA as a short "1h 04m" or "4m 30s" style figure, coarse on
/// purpose since a transcode's pace drifts.
String formatEta(int seconds) {
  if (seconds >= 3600) {
    final hours = seconds ~/ 3600;
    final minutes = (seconds % 3600) ~/ 60;
    return '${hours}h ${minutes.toString().padLeft(2, '0')}m';
  }
  if (seconds >= 60) {
    return '${seconds ~/ 60}m ${(seconds % 60).toString().padLeft(2, '0')}s';
  }
  return '${seconds}s';
}

/// Bytes a partly transferred file still needs on disk, or null when its
/// size was never known.
int? remainingTransferBytes({
  required int expectedFileSize,
  required double progress,
}) {
  if (expectedFileSize <= 0) return null;
  final done = (expectedFileSize * progress.clamp(0.0, 1.0)).round();
  return expectedFileSize - done;
}

String formatBytes(int bytes) {
  if (bytes < 1024) return '$bytes B';
  if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
  if (bytes < 1024 * 1024 * 1024) {
    return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
  }
  return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(1)} GB';
}

int sourceSizeBytes(AggregatedItem item) {
  final sources = item.mediaSources;
  if (sources.isEmpty) return 0;
  return sources.first['Size'] as int? ?? 0;
}

/// [item] with the media source [mediaSourceId] moved to the front, so every
/// download step that reads the first source follows the picked version.
/// The top level MediaStreams describe the item's own file, which on Emby
/// isn't always the first source, so they're replaced with the picked
/// source's streams. A single source or an unknown id leaves [item] as is.
AggregatedItem withPreferredMediaSource(
  AggregatedItem item,
  String? mediaSourceId,
) {
  final sources = item.mediaSources;
  if (mediaSourceId == null || sources.length < 2) return item;
  final index = sources.indexWhere(
    (source) => source['Id']?.toString() == mediaSourceId,
  );
  if (index < 0) return item;
  final picked = sources[index];
  final pickedTicks = (picked['RunTimeTicks'] as num?)?.toInt();
  return AggregatedItem(
    id: item.id,
    serverId: item.serverId,
    rawData: {
      ...item.rawData,
      'MediaSources': [
        picked,
        ...sources.take(index),
        ...sources.skip(index + 1),
      ],
      if (picked['MediaStreams'] is List)
        'MediaStreams': picked['MediaStreams'],
      if (pickedTicks != null && pickedTicks > 0) 'RunTimeTicks': pickedTicks,
    },
  );
}

/// The item id that serves the first media source of a multi-version [item].
/// Jellyfin's /Items/{id}/Download and /File ignore MediaSourceId and serve
/// a version only by its own item id, which is the source's Id there. On
/// Emby it's the source's ItemId.
String mediaSourceItemId(AggregatedItem item) {
  final sources = item.mediaSources;
  if (sources.length < 2) return item.id;
  final source = sources.first;
  return (source['ItemId'] ?? source['Id'])?.toString() ?? item.id;
}

/// One selectable file-version group across a batch of items (a season,
/// series or collection) when at least one item has multiple media sources.
class BatchDownloadVersionOption {
  const BatchDownloadVersionOption({
    required this.key,
    required this.label,
    required this.sourceIdByItemId,
  });

  /// Stable grouping key for this version option.
  final String key;

  /// Human-readable label shown in the picker, e.g. "1080p • HEVC • MKV".
  final String label;

  /// Matching `MediaSource['Id']` for each multi-version item in the batch
  /// that offers this version.
  final Map<String, String> sourceIdByItemId;

  /// Number of multi-version items in the batch that carry this version.
  int get matchedItemCount => sourceIdByItemId.length;

  /// Returns [items] with each matched item's preferred `MediaSource` moved
  /// to the front via [withPreferredMediaSource]. Items without a match
  /// (such as single-version items in a mixed batch) keep their default.
  List<AggregatedItem> apply(List<AggregatedItem> items) => [
    for (final item in items)
      withPreferredMediaSource(item, sourceIdByItemId[item.id]),
  ];
}

/// Groups the media sources of [items] into distinct selectable versions for a
/// batch download (a season, series or collection). Returns an empty list when
/// no item in [items] carries more than one `MediaSource`, or when fewer than
/// two version groups exist.
List<BatchDownloadVersionOption> batchDownloadVersionOptions(
  List<AggregatedItem> items, {
  String Function(int number)? fallbackVersionLabel,
}) {
  final multiItems = [
    for (final item in items)
      if (item.mediaSources.length > 1) item,
  ];
  if (multiItems.isEmpty) return const [];

  final versionFallback = fallbackVersionLabel ?? ((n) => 'Version $n');

  // Count how many distinct multi-version items carry each cleaned version tag
  // so shared edition names (e.g. "Uncut", "Director's Cut") are kept while
  // per-episode filenames are ignored when media traits already differ.
  final tagItemCounts = <String, int>{};
  for (final item in multiItems) {
    final seenOnItem = <String>{};
    for (final source in item.mediaSources) {
      final tag = _cleanedSourceVersionTag(item, source);
      if (tag != null && seenOnItem.add(tag.toLowerCase())) {
        final lower = tag.toLowerCase();
        tagItemCounts[lower] = (tagItemCounts[lower] ?? 0) + 1;
      }
    }
  }

  final singleMultiItemHasDistinctTags =
      multiItems.length == 1 &&
      (() {
        final tags = {
          for (final s in multiItems.single.mediaSources)
            if (_cleanedSourceVersionTag(multiItems.single, s) case final t?)
              t.toLowerCase(),
        };
        return tags.length > 1;
      })();

  final labelsByKey = <(String, int), String>{};
  final matchesByKey = <(String, int), Map<String, String>>{};

  for (final item in multiItems) {
    final sources = item.mediaSources;
    final traitsPerSource = [for (final s in sources) _sourceTraitTokens(s)];

    final seenKeysOnItem = <String, int>{};
    for (var i = 0; i < sources.length; i++) {
      final source = sources[i];
      final sourceId = source['Id']?.toString();
      if (sourceId == null || sourceId.isEmpty) continue;

      final traits = traitsPerSource[i];
      final tag = _cleanedSourceVersionTag(item, source);
      final tagLower = tag?.toLowerCase();

      final isSharedTag =
          tagLower != null &&
          ((tagItemCounts[tagLower] ?? 0) >= 2 ||
              singleMultiItemHasDistinctTags);
      final tagRedundantWithTraits =
          tagLower != null &&
          traits.any((token) => token.toLowerCase() == tagLower);

      // Item-specific names (such as per-episode filenames) are excluded even
      // when two sources on an episode share technical traits, so episodes
      // group into occurrence slots rather than splitting into one option per
      // episode.
      final includeTag = tag != null && !tagRedundantWithTraits && isSharedTag;

      final parts = <String>[if (includeTag) tag, ...traits];
      String baseKey;
      String label;
      if (parts.isEmpty) {
        final slot = i + 1;
        baseKey = 'slot:$slot';
        label = versionFallback(slot);
      } else {
        baseKey = parts.join('|').toLowerCase();
        label = parts.join(' • ');
      }

      final occurrence = (seenKeysOnItem[baseKey] ?? 0) + 1;
      seenKeysOnItem[baseKey] = occurrence;
      final groupKey = (baseKey, occurrence);
      final finalLabel =
          occurrence == 1 || parts.isEmpty ? label : '$label ($occurrence)';

      labelsByKey.putIfAbsent(groupKey, () => finalLabel);
      matchesByKey.putIfAbsent(groupKey, () => <String, String>{})[item.id] =
          sourceId;
    }
  }

  if (labelsByKey.length < 2) return const [];
  return [
    for (final entry in labelsByKey.entries)
      BatchDownloadVersionOption(
        key: entry.key.$2 == 1
            ? entry.key.$1
            : '${entry.key.$1}#${entry.key.$2}',
        label: entry.value,
        sourceIdByItemId: Map.unmodifiable(matchesByKey[entry.key]!),
      ),
  ];
}

String? _cleanedSourceVersionTag(
  AggregatedItem item,
  Map<String, dynamic> source,
) {
  var raw = (source['Name'] as String?)?.trim();
  if (raw == null || raw.isEmpty) return null;
  final itemName = item.name.trim();
  if (itemName.isNotEmpty) {
    final prefix = '$itemName - ';
    if (raw.length > prefix.length &&
        raw.substring(0, prefix.length).toLowerCase() == prefix.toLowerCase()) {
      raw = raw.substring(prefix.length).trim();
    }
    if (raw.toLowerCase() == itemName.toLowerCase()) return null;
  }
  return raw.isEmpty ? null : raw;
}

List<String> _sourceTraitTokens(Map<String, dynamic> source) {
  Map<String, dynamic>? video;
  for (final stream in mediaSourceStreams(source)) {
    if (stream['Type'] == 'Video') {
      video = stream;
      break;
    }
  }
  final resolution = video == null ? null : _videoStreamResolutionLabel(video);
  final range = video == null
      ? null
      : switch (videoRangeLabel(video)) {
          'SDR' => null,
          final r => r,
        };
  final codec = (video?['Codec'] as String?)?.trim().toUpperCase();
  final container = (source['Container'] as String?)?.trim().toUpperCase();
  return [
    ?resolution,
    ?range,
    if (codec != null && codec.isNotEmpty) codec,
    if (container != null && container.isNotEmpty) container,
  ];
}

String? _videoStreamResolutionLabel(Map<String, dynamic> video) {
  int? asInt(Object? v) => switch (v) {
    final int n => n,
    final num n => n.toInt(),
    final String s => int.tryParse(s),
    _ => null,
  };
  final width = asInt(video['Width']);
  final height = asInt(video['Height']);
  if (width == null || height == null) return null;
  final suffix = video['IsInterlaced'] == true ? 'i' : 'p';
  if (width >= 7600 || height >= 4300) return '8K';
  if (width >= 3800 || height >= 2000) return '4K';
  if (width >= 2500 || height >= 1400) return '1440$suffix';
  if (width >= 1800 || height >= 1000) return '1080$suffix';
  if (width >= 1200 || height >= 700) return '720$suffix';
  if (width >= 600 || height >= 400) return '480$suffix';
  return 'SD';
}

/// The one audio track a transcoded download of [item] keeps. [picked] wins
/// when the first source has it, otherwise the audio language settings
/// choose the way they do for playback.
int? transcodeAudioStreamIndex(
  AggregatedItem item,
  int? picked,
  UserPreferences prefs,
) {
  final sourceStreams = item.mediaSources.firstOrNull?['MediaStreams'];
  return computeEffectiveAudioIndex(
    audioStreams: sourceStreams is List
        ? sourceStreams
              .whereType<Map>()
              .map((stream) => stream.cast<String, dynamic>())
              .toList()
        : item.mediaStreams,
    preferredAudioLanguage: prefs.get(UserPreferences.defaultAudioLanguage),
    fallbackAudioLanguage: prefs.get(UserPreferences.fallbackAudioLanguage),
    preferDefaultAudioTrack: prefs.get(UserPreferences.preferDefaultAudioTrack),
    preferAudioDescription: prefs.get(UserPreferences.preferAudioDescription),
    originalLanguage: item.originalLanguage,
    explicitAudioIndex: picked,
  );
}

Duration? runtimeForEstimate(AggregatedItem item) {
  final runtime = item.runtime;
  if (runtime != null && runtime.inMilliseconds > 0) {
    return runtime;
  }

  if (item.mediaSources.isEmpty) {
    return null;
  }

  final runTimeTicks = item.mediaSources.first['RunTimeTicks'] as int?;
  if (runTimeTicks == null || runTimeTicks <= 0) {
    return null;
  }

  return Duration(microseconds: runTimeTicks ~/ 10);
}

int? estimateTranscodedSizeBytes(AggregatedItem item, DownloadQuality quality) {
  if (!quality.isTranscoded) {
    return null;
  }

  final runtime = runtimeForEstimate(item);
  final totalBitRate = quality.totalBitRate;
  if (runtime == null || totalBitRate == null || totalBitRate <= 0) {
    return null;
  }

  return ((runtime.inMilliseconds * totalBitRate / 8000) * 1.03).round();
}

int estimateDownloadSizeBytes(AggregatedItem item, DownloadQuality quality) {
  if (!quality.isTranscoded) {
    return sourceSizeBytes(item);
  }

  return estimateTranscodedSizeBytes(item, quality) ?? sourceSizeBytes(item);
}

/// Rolling transfer-rate estimate for one download. Feeds the remaining-time
/// row for original-quality transfers, where the server has no ETA to offer.
///
/// Samples are kept for the last [window] so a stalled or bursty connection
/// changes the estimate within seconds rather than being averaged away by the
/// whole transfer so far.
class TransferRateTracker {
  TransferRateTracker({
    this.window = const Duration(seconds: 15),
    this.minSampleGap = const Duration(milliseconds: 500),
  });

  final Duration window;
  final Duration minSampleGap;
  final ListQueue<(DateTime, int)> _samples = ListQueue();

  /// Records that [bytes] have been received in total as of [now].
  void add(int bytes, DateTime now) {
    if (_samples.isNotEmpty) {
      final last = _samples.last;
      if (now.difference(last.$1) < minSampleGap) return;
      // A retry restarts the byte count; forget the old run.
      if (bytes < last.$2) _samples.clear();
    }
    _samples.add((now, bytes));
    while (_samples.length > 1 && now.difference(_samples.first.$1) > window) {
      _samples.removeFirst();
    }
  }

  /// When the most recent sample arrived, or null before the first one.
  DateTime? get lastSampleAt => _samples.isEmpty ? null : _samples.last.$1;

  /// Average rate over the retained window, or null until at least one
  /// second of samples exists or while nothing is arriving.
  int? get bytesPerSecond {
    if (_samples.length < 2) return null;
    final first = _samples.first;
    final last = _samples.last;
    final elapsedMs = last.$1.difference(first.$1).inMilliseconds;
    if (elapsedMs < 1000) return null;
    final rate = (last.$2 - first.$2) * 1000 / elapsedMs;
    return rate > 0 ? rate.round() : null;
  }

  /// Seconds left to reach [total] at the current rate, or null when the
  /// rate is unknown or the transfer is already complete.
  int? etaSeconds(int received, int total) {
    final rate = bytesPerSecond;
    if (rate == null || total <= received) return null;
    return ((total - received) / rate).ceil();
  }
}
