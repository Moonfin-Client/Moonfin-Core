import 'package:flutter/material.dart';

import '../../../data/viewmodels/seerr_media_detail_view_model.dart';
import 'seerr_item_chips.dart';
import 'seerr_item_status.dart';
import 'seerr_stats_card.dart';
import 'seerr_streaming_row.dart';

/// The parts of what Seerr knows about a title that the library doesn't.
enum SeerrFactsPart {
  /// The genre and keyword chips.
  tags,

  /// Status, release dates, budget, revenue and the like.
  facts,

  streaming,
}

const _allParts = {
  SeerrFactsPart.tags,
  SeerrFactsPart.facts,
  SeerrFactsPart.streaming,
};

/// Seerr's tags, facts and streaming services for a title, stacked in that
/// order with [spacing] between them. [parts] picks which ones to draw, so a
/// layout tree block can hold just one. Each style places it its own way.
class SeerrFacts extends StatelessWidget {
  const SeerrFacts({
    super.key,
    required this.state,
    required this.pieces,
    this.parts = _allParts,
    this.spacing = 14,
    this.tagsFocusNode,
    this.onNavigateUp,
    this.onNavigateDown,
  });

  final SeerrMediaDetailState state;

  /// Which parts the viewer's settings and Seerr's answer leave.
  final SeerrDetailPieces pieces;
  final Set<SeerrFactsPart> parts;
  final double spacing;

  /// Where D-pad focus enters the tags, the only part that takes it.
  final FocusNode? tagsFocusNode;
  final VoidCallback? onNavigateUp;
  final VoidCallback? onNavigateDown;

  /// The parts of [parts] that have something to show.
  static Set<SeerrFactsPart> shown(
    SeerrDetailPieces pieces, [
    Set<SeerrFactsPart> parts = _allParts,
  ]) => {
    for (final part in parts)
      if (switch (part) {
        SeerrFactsPart.tags => pieces.chips,
        SeerrFactsPart.facts => pieces.stats,
        SeerrFactsPart.streaming => pieces.streaming,
      })
        part,
  };

  @override
  Widget build(BuildContext context) {
    final show = shown(pieces, parts);
    if (show.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      spacing: spacing,
      children: [
        if (show.contains(SeerrFactsPart.tags))
          SeerrItemChips(
            state: state,
            firstFocusNode: tagsFocusNode,
            onNavigateUp: onNavigateUp,
            onNavigateDown: onNavigateDown,
          ),
        if (show.contains(SeerrFactsPart.facts)) SeerrStatsCard(state: state),
        if (show.contains(SeerrFactsPart.streaming))
          SeerrStreamingRow(providers: state.streamingProviders),
      ],
    );
  }
}
