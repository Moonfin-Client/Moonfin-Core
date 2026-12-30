class AggregatedLibrary {
  final String id;
  final String name;
  final String collectionType;
  final String serverId;
  final double? primaryImageAspectRatio;
  final Map<String, dynamic>? imageTags;
  final List<String>? backdropImageTags;

  /// The library a merged library borrows its artwork from, since it has
  /// none of its own.
  final String? imageItemId;

  const AggregatedLibrary({
    required this.id,
    required this.name,
    required this.collectionType,
    required this.serverId,
    this.primaryImageAspectRatio,
    this.imageTags,
    this.backdropImageTags,
    this.imageItemId,
  });
}

/// Whether a reload brought back the same libraries, so nothing has to redraw.
bool sameLibraries(List<AggregatedLibrary> a, List<AggregatedLibrary> b) {
  if (a.length != b.length) return false;
  for (var i = 0; i < a.length; i++) {
    if (a[i].id != b[i].id ||
        a[i].serverId != b[i].serverId ||
        a[i].name != b[i].name ||
        a[i].collectionType != b[i].collectionType) {
      return false;
    }
  }
  return true;
}
