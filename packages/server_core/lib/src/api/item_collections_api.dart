/// Optional extra for an `ItemsApi` whose server can list the collections
/// that contain an item in one request. Without it, the app finds them by
/// reading every collection's members.
abstract interface class ItemCollectionsApi {
  /// The collections that list [itemId] as a member, as `BoxSet` items, or
  /// null when the server has no such endpoint and the caller should scan.
  Future<List<Map<String, dynamic>>?> getItemCollections(
    String itemId, {
    String? fields,
  });
}
