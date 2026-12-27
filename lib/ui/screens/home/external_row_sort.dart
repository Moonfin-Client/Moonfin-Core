import '../../../data/models/aggregated_item.dart';
import '../../../preference/preference_constants.dart';

/// [items] in the order an external row's sort settings ask for. Ties go to
/// the name, since a release date is often only a year and Dart's sort
/// isn't stable.
List<AggregatedItem> applyExternalRowSort(
  List<AggregatedItem> items,
  ExternalRowSortBy sortBy,
  SortDirection sortOrder,
) {
  if (sortBy == ExternalRowSortBy.none || items.isEmpty) return items;
  final sorted = List<AggregatedItem>.from(items);
  if (sortBy == ExternalRowSortBy.shuffle) {
    sorted.shuffle();
    return sorted;
  }
  sorted.sort((a, b) {
    final cmp = switch (sortBy) {
      ExternalRowSortBy.name =>
        a.name.toLowerCase().compareTo(b.name.toLowerCase()),
      ExternalRowSortBy.releaseDate =>
        (a.productionYear ?? 0).compareTo(b.productionYear ?? 0),
      ExternalRowSortBy.rating =>
        (a.communityRating ?? 0.0).compareTo(b.communityRating ?? 0.0),
      ExternalRowSortBy.popularity =>
        ((a.rawData['Popularity'] as num?)?.toDouble() ?? 0.0).compareTo(
          (b.rawData['Popularity'] as num?)?.toDouble() ?? 0.0,
        ),
      ExternalRowSortBy.none || ExternalRowSortBy.shuffle => 0,
    };
    if (cmp == 0) {
      return a.name.toLowerCase().compareTo(b.name.toLowerCase());
    }
    return sortOrder == SortDirection.ascending ? cmp : -cmp;
  });
  return sorted;
}
