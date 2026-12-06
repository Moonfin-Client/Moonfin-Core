import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../data/viewmodels/seerr_media_detail_view_model.dart';
import '../../../l10n/app_localizations.dart';
import '../status_pill.dart';
import 'seerr_status_dot.dart';

/// One quality track worth showing a status for, and the label that
/// disambiguates it.
typedef SeerrStatusTrack = (SeerrQualityStatus track, String? label);

/// The tracks to show for a title. HD alone unless the 4K track has something
/// of its own to say, which is the usual case on servers without a 4K backend.
List<SeerrStatusTrack> seerrStatusTracks(
  SeerrMediaDetailState state,
  AppLocalizations l10n,
) {
  final uhd = state.uhd;
  if (!uhd.hasAnyState) return [(state.hd, null)];
  return [(state.hd, 'HD'), (uhd, l10n.uhd4k)];
}

String seerrStatusLabel(SeerrQualityStatus q, AppLocalizations l10n) {
  if (q.isFullyAvailable) return l10n.seerrAvailableStatus;
  if (q.isPartiallyAvailable) return l10n.partiallyAvailable;
  if (q.isProcessing) return l10n.seerrRequestedStatus;
  if (q.isPending) return l10n.pendingStatus;
  if (q.isBlacklisted) return l10n.blocklistedStatus;
  if (q.isDeleted) return l10n.deletedStatus;
  if (q.hasExistingRequest) return l10n.seerrRequestedStatus;
  return l10n.notRequestedStatus;
}

/// The label for a bare status number, such as a recommended title carries.
String seerrMediaStatusLabel(int? status, AppLocalizations l10n) =>
    switch (status) {
      SeerrMediaStatus.available => l10n.seerrAvailableStatus,
      SeerrMediaStatus.partiallyAvailable => l10n.partiallyAvailable,
      SeerrMediaStatus.processing => l10n.seerrRequestedStatus,
      SeerrMediaStatus.pending => l10n.pendingStatus,
      SeerrMediaStatus.blocklisted => l10n.blocklistedStatus,
      SeerrMediaStatus.deleted => l10n.deletedStatus,
      _ => l10n.notRequestedStatus,
    };

/// Whether a track is worth a badge beside a library item's metadata.
///
/// A title already on screen in your library doesn't need to be told it is
/// available, so plain HD availability stays silent. Everything else speaks up:
/// something pending, something downloading, seasons missing, or a request that
/// went wrong.
///
/// The 4K track speaks whenever it has any state at all, because owning the HD
/// copy says nothing about the 4K one.
bool seerrStatusIsNoteworthy(SeerrQualityStatus q) {
  if (q.is4k) return q.hasAnyState;
  if (q.isFullyAvailable) return false;
  return q.hasAnyState;
}

/// Every quality track worth showing for a title, laid out together.
class SeerrStatusPills extends StatelessWidget {
  final SeerrMediaDetailState state;

  /// The text size of the line the pills sit in.
  final double fontSize;

  /// Drop the tracks that say nothing a library item doesn't already show.
  /// Renders nothing at all when that leaves none.
  final bool onlyNoteworthy;

  const SeerrStatusPills({
    super.key,
    required this.state,
    this.fontSize = StatusPill.size,
    this.onlyNoteworthy = false,
  });

  @override
  Widget build(BuildContext context) {
    var tracks = seerrStatusTracks(state, AppLocalizations.of(context));
    if (onlyNoteworthy) {
      tracks = tracks.where((t) => seerrStatusIsNoteworthy(t.$1)).toList();
      if (tracks.isEmpty) return const SizedBox.shrink();
    }
    if (tracks.length == 1) {
      return SeerrStatusPill(
        track: tracks.first.$1,
        qualityLabel: tracks.first.$2,
        fontSize: fontSize,
      );
    }
    return Wrap(
      spacing: 8,
      runSpacing: 6,
      children: [
        for (final (q, prefix) in tracks)
          SeerrStatusPill(track: q, qualityLabel: prefix, fontSize: fontSize),
      ],
    );
  }
}

/// The colour of a track's pill: its media status's, grey when Seerr knows
/// nothing of it yet ("Not requested").
Color seerrPillColor(SeerrQualityStatus track) {
  final status = seerrEffectiveStatus(track);
  return status == SeerrMediaStatus.unknown
      ? AppColors.seerrNotRequested
      : seerrStatusColor(status);
}

/// A track's media status, where an open request with no media status of its
/// own still reads as requested, matching what [seerrStatusLabel] says.
int seerrEffectiveStatus(SeerrQualityStatus track) {
  if (track.status > SeerrMediaStatus.unknown) return track.status;
  return track.hasExistingRequest
      ? SeerrMediaStatus.processing
      : SeerrMediaStatus.unknown;
}

/// The Seerr status of one quality track, as a [StatusPill].
class SeerrStatusPill extends StatelessWidget {
  final SeerrQualityStatus track;

  /// Prefixed onto the label, so two tracks read as "HD Available" and
  /// "4K Requested" rather than twice the same word.
  final String? qualityLabel;

  /// The text size of the line the pill sits in.
  final double fontSize;

  const SeerrStatusPill({
    super.key,
    required this.track,
    this.fontSize = StatusPill.size,
    this.qualityLabel,
  });

  @override
  Widget build(BuildContext context) {
    final label = seerrStatusLabel(track, AppLocalizations.of(context));
    return StatusPill(
      label: qualityLabel == null ? label : '$qualityLabel · $label',
      color: seerrPillColor(track),
      fontSize: fontSize,
    );
  }
}
