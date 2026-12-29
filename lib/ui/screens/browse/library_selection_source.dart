import '../../../data/models/aggregated_item.dart';
import '../../../data/viewmodels/library_browse_view_model.dart';
import '../../../preference/preference_constants.dart';
import 'library_selection.dart';

/// Whether [vm] lists anything that can be selected. A list without items yet
/// counts unless its type already rules it out.
bool holdsSelectableItems(LibraryBrowseViewModel vm) {
  final types = vm.includeItemTypes;
  if (types != null && !types.any(selectableTypes.contains)) return false;
  if (vm.isMusicBrowse || vm.isPlaylistBrowse || vm.isBookLibrary) return false;
  final items = vm.items;
  return items.isEmpty || items.any(isSelectableItem);
}

/// The cards of a library, for a [LibrarySelection].
class LibrarySelectionSource extends SelectionSource {
  LibrarySelectionSource(this.vm, this._shownCards);

  final LibraryBrowseViewModel vm;
  final List<AggregatedItem> Function() _shownCards;

  @override
  List<AggregatedItem> get shownCards => _shownCards();

  @override
  bool get ready => vm.state == LibraryBrowseState.ready;

  @override
  bool get hasMore => vm.hasMore;

  @override
  bool get loadingMore => vm.loadingMore;

  @override
  int get loadedCount => vm.loadedCount;

  @override
  Future<void> loadRest() => vm.ensureAllItemsLoaded();

  @override
  Object? get shownBy =>
      (vm.searchQuery, vm.groupBy, _groupTab, vm.scrollDirection);

  /// The group whose cards show, when the page shows one group at a time.
  String? get _groupTab {
    if (!vm.isGrouping ||
        vm.scrollDirection == LibraryScrollDirection.horizontal) {
      return null;
    }
    final groups = vm.groupedCategories.keys;
    final picked = vm.selectedCategoryTab;
    return groups.contains(picked) ? picked : groups.firstOrNull;
  }

  /// With no tab picked the page shows the first group, which a later page can
  /// push down the list. Picking it keeps the selected cards on screen.
  @override
  void onStart() {
    final tab = _groupTab;
    if (tab != null) vm.setSelectedCategoryTab(tab);
  }

  @override
  Future<void> syncMarked() => vm.syncUserDataIfStale();

  @override
  bool get reloadsAfterMark => vm.playedFilter != PlayedStatusFilter.all;

  @override
  Future<void> reload() => vm.refresh();
}
