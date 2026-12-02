import 'package:playback_core/playback_core.dart';

import '../data/models/aggregated_item.dart';

/// Classify the explicitly selected source, never membership of its children.
/// Display identity/name and account metadata are not needed for visibility.
QueueSource? queueSourceFor(AggregatedItem? parent) =>
    parent != null && parent.type == 'Playlist' && parent.id.isNotEmpty
        ? const QueueSource.playlist()
        : null;
