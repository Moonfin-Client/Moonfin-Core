import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../../../data/models/aggregated_item.dart';
import '../../../data/repositories/copy_mutations.dart';
import '../../../data/utils/bounded_concurrency.dart';
import '../../../data/utils/merged_copies.dart';
import '../../../data/viewmodels/library_browse_view_model.dart';
import '../../../preference/preference_constants.dart';
import '../../widgets/merged_copy_picker.dart';

const _selectableTypes = {'Movie', 'Series', 'BoxSet'};

/// Whether [item] can be selected in a library. Everything else keeps its
/// usual tap and menu.
bool isSelectableItem(AggregatedItem item) =>
    _selectableTypes.contains(item.type);

/// Whether [vm] lists anything that can be selected. A list without items yet
/// counts unless its type already rules it out.
bool holdsSelectableItems(LibraryBrowseViewModel vm) {
  final types = vm.includeItemTypes;
  if (types != null && !types.any(_selectableTypes.contains)) return false;
  if (vm.isMusicBrowse || vm.isPlaylistBrowse || vm.isBookLibrary) return false;
  final items = vm.items;
  return items.isEmpty || items.any(isSelectableItem);
}

/// Whether the key that selects along with a click is down: Ctrl, or Cmd on
/// Apple keyboards, where Ctrl makes a click a right click.
bool get selectionModifierPressed =>
    defaultTargetPlatform == TargetPlatform.macOS ||
        defaultTargetPlatform == TargetPlatform.iOS
    ? HardwareKeyboard.instance.isMetaPressed
    : HardwareKeyboard.instance.isControlPressed;

/// What a run of [LibrarySelection.markAll] couldn't change: how many items,
/// and which servers of merged titles refused.
typedef MarkFailures = ({int count, Set<String> serverIds});

/// Which cards of a library are selected, and the watched state changes made
/// to all of them at once.
class LibrarySelection extends ChangeNotifier {
  LibrarySelection({required this.vm, required this.shownCards});

  final LibraryBrowseViewModel vm;

  /// Every card the page shows or would show once scrolled to, in order. A
  /// title in two groups that show together is in it twice.
  final List<AggregatedItem> Function() shownCards;

  static const _concurrency = 4;

  /// Ids can be the same on two servers, so the server is part of the key.
  static String keyOf(AggregatedItem item) => '${item.serverId}|${item.id}';

  final _selected = <String>{};

  /// Whether the page is in selection mode, which it can be with nothing
  /// selected.
  bool get active => _active;
  bool _active = false;

  /// Bumped by [start], so a run left behind doesn't end a later mode.
  int _modeRun = 0;

  int get count => _selected.length;

  bool contains(AggregatedItem item) => _selected.contains(keyOf(item));

  /// The selected items as the page now shows them, in its order.
  List<AggregatedItem> get items {
    final left = {..._selected};
    return [
      for (final item in shownCards())
        if (left.remove(keyOf(item))) item,
    ];
  }

  /// Where Shift+click starts: the card toggled last, by its place and its key
  /// so that a card in two groups counts from the one that was clicked.
  (int, String)? _lastToggled;

  /// Set while Select All loads the rest of the list.
  bool get loadingAll => _loadingAll;
  bool _loadingAll = false;
  int _loadRun = 0;

  /// How far a run of [markAll] is, or null when there is none.
  ({int done, int total})? get progress => _progress;
  ({int done, int total})? _progress;
  bool _canceled = false;

  bool get busy => _loadingAll || _progress != null;

  /// Items that no longer match the played filter stay up while failed ones
  /// are selected, since a reload would drop the selection with them.
  bool _reloadOnStop = false;
  bool _disposed = false;

  /// Turns selection mode on, with the card at [index] selected if given.
  void start([int? index]) {
    if (_active) return;
    _active = true;
    _modeRun++;
    _pinGroupTab();
    _shown = _shownState();
    _listReady = vm.state == LibraryBrowseState.ready;
    if (index != null) {
      toggle(index);
    } else {
      _notify();
    }
  }

  /// Back, Esc and the X: cancels a run that is still sending requests, and
  /// otherwise leaves selection mode.
  void close() {
    if (_progress != null && !_canceled) {
      _canceled = true;
      _notify();
    } else {
      stop();
    }
  }

  void stop() {
    if (!_active) return;
    _active = false;
    _clear();
    final reload = _reloadOnStop;
    _reloadOnStop = false;
    _notify();
    if (reload && !_disposed) unawaited(vm.refresh());
  }

  void toggle(int index) {
    final item = _selectableAt(index);
    if (item == null || busy) return;
    final key = keyOf(item);
    if (!_selected.remove(key)) _selected.add(key);
    _lastToggled = (index, key);
    _notify();
  }

  /// Selects every card from the one toggled last up to [index], or toggles
  /// just that one when there is none.
  void selectThrough(int index) {
    final item = _selectableAt(index);
    if (item == null || busy) return;
    final cards = shownCards();
    final from = _placeOfLastToggled(cards);
    if (from == null) return toggle(index);
    for (
      var i = from < index ? from : index;
      i <= (from < index ? index : from);
      i++
    ) {
      if (isSelectableItem(cards[i])) _selected.add(keyOf(cards[i]));
    }
    _lastToggled = (index, keyOf(item));
    _notify();
  }

  /// Selects everything the filters, the search and the group tab leave, once
  /// the rest of the list is loaded. False when part of it couldn't load.
  Future<bool> selectAll() async {
    if (!_active || busy || vm.state != LibraryBrowseState.ready) return true;
    final run = ++_loadRun;
    bool stillWanted() => !_disposed && _loadingAll && run == _loadRun;
    _loadingAll = true;
    _notify();

    var complete = true;
    while (vm.hasMore) {
      // A page already on its way would end the walk before it starts.
      while (vm.loadingMore) {
        await Future<void>.delayed(const Duration(milliseconds: 30));
        if (!stillWanted()) return true;
      }
      if (!vm.hasMore) break;
      final before = vm.loadedCount;
      await vm.ensureAllItemsLoaded();
      if (!stillWanted()) return true;
      if (vm.loadedCount == before && !vm.loadingMore) {
        complete = false;
        break;
      }
    }

    _loadingAll = false;
    for (final item in shownCards()) {
      if (isSelectableItem(item)) _selected.add(keyOf(item));
    }
    _notify();
    return complete;
  }

  /// Marks everything selected watched or unwatched. What failed, or was never
  /// sent because of [close], stays selected, and with nothing left selection
  /// mode ends. It runs on when the page is left, and stops sending when
  /// another account signs in.
  ///
  /// Null when there was nothing to do or the account changed.
  Future<MarkFailures?> markAll({required bool played}) async {
    final targets = items;
    if (busy || targets.isEmpty) return null;
    final account = accountGeneration();
    bool sameAccount() => accountGeneration() == account;

    final changed = <String>{};
    final serverIds = <String>{};
    var failed = 0;
    final modeRun = _modeRun;
    _canceled = false;
    _progress = (done: 0, total: targets.length);
    _notify();

    await mapBounded<AggregatedItem, void>(targets, _concurrency, (item) async {
      if (_canceled || !sameAccount()) return;
      var ok = false;
      try {
        // A title already started is finished on every server it's on, even
        // once canceled, so no title is left half marked.
        final refused = _needsMarking(item, played)
            ? await changeEveryCopy(
                item,
                played: played,
                keepGoing: sameAccount,
              )
            : const <String>[];
        serverIds.addAll(refused);
        ok = refused.isEmpty;
      } catch (_) {}
      if (!sameAccount()) return;
      ok ? changed.add(keyOf(item)) : failed++;
      _progress = (done: _progress!.done + 1, total: targets.length);
      _notify();
    });

    _progress = null;
    if (!sameAccount()) {
      _notify();
      return null;
    }
    _selected.removeAll(changed);
    if (_disposed) return (count: failed, serverIds: serverIds);
    if (changed.isNotEmpty) {
      if (vm.playedFilter != PlayedStatusFilter.all) {
        _reloadOnStop = true;
      } else {
        unawaited(vm.syncUserDataIfStale());
      }
    }
    // Everything went through, or the list changed and took the rest with it.
    if (modeRun == _modeRun && _selected.isEmpty && failed == 0) stop();
    // The mode was left while the last requests ran.
    if (!_active && _reloadOnStop) {
      _reloadOnStop = false;
      unawaited(vm.refresh());
    }
    _notify();
    return (count: failed, serverIds: serverIds);
  }

  /// The card's menu doesn't offer Mark as Watched on a watched title either,
  /// and Plex would count another play. Unwatched always goes out, since a
  /// show part way through isn't watched but has progress to clear.
  static bool _needsMarking(AggregatedItem item, bool played) =>
      !played ||
      copiesOf(item).any(
        (copy) => !copy.isPlayed || (copy.playbackPositionTicks ?? 0) > 0,
      );

  /// What decides which cards show, apart from loading more of them.
  (String, LibraryGroupBy, String?, LibraryScrollDirection)? _shown;

  (String, LibraryGroupBy, String?, LibraryScrollDirection) _shownState() => (
    vm.searchQuery,
    vm.groupBy,
    _groupTab,
    vm.scrollDirection,
  );

  bool _listReady = false;

  /// Call on every change of [vm]. A reload, search, grouping or other group
  /// tab drops the selection, so nothing is done to a card no longer shown.
  void listChanged() {
    final wasReady = _listReady;
    _listReady = vm.state == LibraryBrowseState.ready;
    if (!_active) return;
    final shown = _shownState();
    if (_listReady && wasReady && shown == _shown) return;
    _shown = shown;
    if (!_listReady) _reloadOnStop = false;
    _clear();
    _notify();
  }

  void _clear() {
    _selected.clear();
    _lastToggled = null;
    _loadingAll = false;
  }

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
  void _pinGroupTab() {
    final tab = _groupTab;
    if (tab != null) vm.setSelectedCategoryTab(tab);
  }

  AggregatedItem? _selectableAt(int index) {
    if (!_active) return null;
    final cards = shownCards();
    if (index < 0 || index >= cards.length) return null;
    return isSelectableItem(cards[index]) ? cards[index] : null;
  }

  int? _placeOfLastToggled(List<AggregatedItem> cards) {
    final last = _lastToggled;
    if (last == null) return null;
    final (index, key) = last;
    if (index < cards.length && keyOf(cards[index]) == key) return index;
    // Another page put cards in front of it.
    final found = cards.indexWhere((card) => keyOf(card) == key);
    return found < 0 ? null : found;
  }

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
