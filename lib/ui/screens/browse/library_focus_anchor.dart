import '../../../data/models/aggregated_item.dart';

/// A grid position that survives sorting and filtering. Item IDs are scoped
/// to a server in merged libraries.
class LibraryFocusAnchor {
  LibraryFocusAnchor(AggregatedItem item, this.index, {this.scrollOffset})
    : _serverId = item.serverId,
      _itemId = item.id;

  final String _serverId;
  final String _itemId;
  final int index;

  /// A fallback while a lazy grid's geometry or focused card is rebuilding.
  final double? scrollOffset;

  int? resolve(List<AggregatedItem> items) {
    if (items.isEmpty) return null;
    final match = items.indexWhere(
      (item) => item.serverId == _serverId && item.id == _itemId,
    );
    return match >= 0 ? match : index.clamp(0, items.length - 1);
  }
}
