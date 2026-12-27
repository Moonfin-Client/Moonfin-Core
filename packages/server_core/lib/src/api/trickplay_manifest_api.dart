/// Optional extra for an `ItemsApi` whose server can be asked for one item's
/// seek previews when a player wants them (Silo's `/watch/{id}/trickplay`,
/// Jellyfin's `Trickplay` field).
///
/// A queued item often comes without its `Trickplay` field: Silo never sends
/// it, and Jellyfin's list queries leave it out. With this interface
/// (`itemsApi is TrickplayManifestApi`) the player asks for that field for
/// the file it plays and merges the answer into the item, then reads it with
/// `TrickplayInfo.fromItemData`.
abstract interface class TrickplayManifestApi {
  /// The `Trickplay` field for file [mediaSourceId] of [itemId], in
  /// Jellyfin's shape (`{<file id>: {"<width>": {Width, Height, TileWidth,
  /// TileHeight, ThumbnailCount, Interval}}}`), or null when the file has no
  /// previews. The sheets are then served by the server's
  /// `ImageApi.getTrickplayTileImageUrl`.
  Future<Map<String, dynamic>?> getTrickplayManifest(
    String itemId, {
    required String mediaSourceId,
  });
}
