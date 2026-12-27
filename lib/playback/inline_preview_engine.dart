// Inline previews (media bar trailers and home row previews) always use the
// media_kit / mpv path. Media3 as an embedded preview surface has device
// specific playback problems, and mpv plays the same trailers reliably.
bool usesMedia3ForInlinePreview() => false;

/// Where a card's clip starts in a file of [runtime]: the resume point, or
/// three minutes in, or the top of anything shorter than 15 minutes.
Duration previewClipStart({Duration? resume, Duration? runtime}) {
  final length = runtime ?? Duration.zero;
  final known = length > Duration.zero;
  if (resume != null &&
      resume > Duration.zero &&
      (!known || resume < length)) {
    return resume;
  }
  return known && length < const Duration(minutes: 15)
      ? Duration.zero
      : const Duration(minutes: 3);
}
