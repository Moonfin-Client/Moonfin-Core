import 'package:server_core/server_core.dart';

import '../viewmodels/recordings_view_model.dart';

/// One card in a finished-recordings row: a recording, or a show.
sealed class RecordingEntry {
  const RecordingEntry();
}

class SingleRecording extends RecordingEntry {
  final RecordingItem item;

  const SingleRecording(this.item);
}

class RecordingGroup extends RecordingEntry {
  /// As the server spells it, for navigation.
  final String seriesId;
  final String name;

  /// Newest first, always two or more.
  final List<RecordingItem> items;

  /// False when some recordings weren't loaded, so the count may be short.
  final bool complete;

  const RecordingGroup({
    required this.seriesId,
    required this.name,
    required this.items,
    this.complete = true,
  });

  /// The show's wide artwork, else the newest recording's own image that
  /// exists, else the show's poster.
  String? imageUrl(ImageApi imageApi) {
    for (final item in items) {
      if (_isShow(item.parentThumbItemId)) {
        return imageApi.getThumbImageUrl(
          seriesId,
          maxWidth: 400,
          tag: item.parentThumbImageTag,
        );
      }
    }
    for (final item in items) {
      final tags = item.rawData['ParentBackdropImageTags'];
      if (tags is List &&
          tags.isNotEmpty &&
          _isShow(item.rawData['ParentBackdropItemId']?.toString())) {
        return imageApi.getBackdropImageUrl(
          seriesId,
          maxWidth: 400,
          tag: '${tags.first}',
        );
      }
    }
    for (final item in items) {
      final url = item.ownImageUrl(imageApi);
      if (url != null) return url;
    }
    for (final item in items) {
      final tag = item.rawData['SeriesPrimaryImageTag']?.toString();
      if (tag != null && tag.isNotEmpty) {
        return imageApi.getPrimaryImageUrl(seriesId, maxHeight: 300, tag: tag);
      }
    }
    return null;
  }

  bool _isShow(String? id) =>
      id != null && _normalizeId(id) == _normalizeId(seriesId);
}

String _normalizeId(String id) => id.replaceAll('-', '').toLowerCase();

/// Expects [items] newest first. Keeps each show at its newest recording's
/// place. [complete] says whether [items] is everything there is.
List<RecordingEntry> groupRecordings(
  List<RecordingItem> items, {
  bool complete = true,
}) {
  final seen = <String>{};
  // Each slot holds one card's recordings, in first-seen order.
  final slots = <List<RecordingItem>>[];
  final shows = <String, List<RecordingItem>>{};
  for (final item in items) {
    if (item.id.isNotEmpty && !seen.add(item.id)) continue;
    final key = _normalizeId(item.seriesId ?? '');
    if (key.isEmpty) {
      slots.add([item]);
      continue;
    }
    final show = shows[key];
    if (show != null) {
      show.add(item);
    } else {
      slots.add(shows[key] = [item]);
    }
  }

  return [
    for (final slot in slots)
      if (slot.length == 1)
        SingleRecording(slot.first)
      else
        RecordingGroup(
          seriesId: slot.first.seriesId!,
          name: slot
              .map((i) => i.seriesName)
              .firstWhere(
                (n) => n != null && n.isNotEmpty,
                orElse: () => slot.first.name,
              )!,
          items: slot,
          complete: complete,
        ),
  ];
}
