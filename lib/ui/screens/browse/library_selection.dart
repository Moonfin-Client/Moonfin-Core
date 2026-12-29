import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../../../data/models/aggregated_item.dart';
import '../../../data/repositories/copy_mutations.dart';
import '../../../data/services/kids_ask.dart';
import '../../../data/utils/bounded_concurrency.dart';
import '../../../data/utils/merged_copies.dart';
import '../../widgets/merged_copy_picker.dart';

const selectableTypes = {'Movie', 'Series', 'BoxSet'};

/// Whether [item] can be selected, which a title only in Seerr can't: no
/// server has it to change. Everything else keeps its usual tap and menu.
bool isSelectableItem(AggregatedItem item) =>
    selectableTypes.contains(item.type) && !item.isSeerrOnly;

/// Whether this device may select at all. In Kids Mode it can't, so a child
/// doesn't change a whole library at once.
bool get selectionAllowed => !deviceInKidsMode();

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

/// Taking titles out of the collection a page shows. They stay on the server.
class SelectionRemoval {
  const SelectionRemoval({
    required this.collectionName,
    required this.removeOne,
    required this.removeMany,
  });

  final String collectionName;
  final Future<void> Function(AggregatedItem item) removeOne;

  /// Returns how many the server refused, which stay on the page while the
  /// rest leave it. Sends nothing more once [goesOn] or [sameAccount] is false.
  final Future<int> Function(
    List<AggregatedItem> items, {
    required bool Function() goesOn,
    required bool Function() sameAccount,
    required ValueChanged<int> onProgress,
  })
  removeMany;
}

/// The list of cards a [LibrarySelection] works on.
abstract class SelectionSource {
  /// Every card the page shows or would show once scrolled to, in order. A
  /// title in two groups that show together is in it twice.
  List<AggregatedItem> get shownCards;

  /// Whether the list is there, rather than loading for the first time or
  /// again.
  bool get ready;

  /// Whether part of the list still has to load, even when it failed before.
  bool get hasMore;
  bool get loadingMore;
  int get loadedCount;
  Future<void> loadRest();

  /// What decides which cards show, apart from loading more of them. The
  /// selection is dropped when it changes.
  Object? get shownBy;

  /// Runs as selection mode turns on.
  void onStart() {}

  /// Fetches the new state of marked items the page shows.
  Future<void> syncMarked();

  /// Whether marked items can leave the list, which then loads again with
  /// [reload] rather than [syncMarked] once the mode ends.
  bool get reloadsAfterMark => false;
  Future<void> reload() async {}

  /// Null unless the page shows a collection the viewer may change.
  SelectionRemoval? get removal => null;
}

/// Which cards of a page are selected, and the watched state changes made to
/// all of them at once.
class LibrarySelection extends ChangeNotifier {
  LibrarySelection(this.source, {this.enabled = true});

  final SelectionSource source;

  /// Off in the settings live preview, which selects nothing.
  final bool enabled;

  bool get canStart => enabled && selectionAllowed;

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
      for (final item in source.shownCards)
        if (left.remove(keyOf(item))) item,
    ];
  }

  /// Where Shift+click starts: the card toggled last, by its place and its key
  /// so that a card in two groups counts from the one that was clicked.
  (int, String)? _lastToggled;

  /// Whether nothing the list shows is left to select, which more to load would
  /// be.
  bool get allSelected =>
      _selected.isNotEmpty &&
      !source.hasMore &&
      source.shownCards.where(isSelectableItem).every(contains);

  /// Set while Select All or Invert loads the rest of the list.
  bool get loadingAll => _loadingAll;
  bool _loadingAll = false;
  int _loadRun = 0;

  /// How far a run of [markAll] or [removeAll] is, or null when there is none.
  ({int done, int total})? get progress => _progress;
  ({int done, int total})? _progress;
  bool _canceled = false;

  bool get busy => _loadingAll || _progress != null;

  /// Items that no longer match the played filter stay up while failed ones
  /// are selected, since a reload would drop the selection with them.
  bool _reloadOnStop = false;
  bool _disposed = false;

  /// Turns selection mode on, with [item] selected if given and still there,
  /// as the list can move on while a card's menu is open. [index] is as in
  /// [toggle].
  void start([AggregatedItem? item, int? index]) {
    if (_active || _disposed || !canStart) return;
    if (item != null && _placeOf(keyOf(item), index) == null) return;
    _active = true;
    _modeRun++;
    source.onStart();
    _shown = source.shownBy;
    _listReady = source.ready;
    if (item != null) {
      toggle(item, index);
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
    if (reload && !_disposed) unawaited(source.reload());
  }

  /// [index] is the card's place in [SelectionSource.shownCards], which tells
  /// a title in two groups apart. A card that only knows its place in its own
  /// row leaves it out and is looked up.
  void toggle(AggregatedItem item, [int? index]) {
    final at = _selectablePlace(item, index);
    if (at == null || busy) return;
    final key = keyOf(item);
    if (!_selected.remove(key)) _selected.add(key);
    _lastToggled = (at, key);
    _notify();
  }

  /// Selects every card from the one toggled last up to [item], or toggles
  /// just that one when there is none. [index] is as in [toggle].
  void selectThrough(AggregatedItem item, [int? index]) {
    final at = _selectablePlace(item, index);
    if (at == null || busy) return;
    final last = _lastToggled;
    final from = last == null ? null : _placeOf(last.$2, last.$1);
    if (from == null) return toggle(item, at);
    final cards = source.shownCards;
    for (var i = from < at ? from : at; i <= (from < at ? at : from); i++) {
      if (isSelectableItem(cards[i])) _selected.add(keyOf(cards[i]));
    }
    _lastToggled = (at, keyOf(item));
    _notify();
  }

  /// Selects everything the filters, the search and the group tab leave.
  Future<bool> selectAll() => _changeWholeList(_selected.addAll);

  /// Selects everything they leave that isn't selected, and nothing else.
  Future<bool> invert() => _changeWholeList((shown) {
    final before = {..._selected};
    _selected
      ..clear()
      ..addAll(shown.difference(before));
    _lastToggled = null;
  });

  /// Runs [change] with the key of every card that can be selected, once the
  /// rest of the list is loaded. False when part of it couldn't load.
  Future<bool> _changeWholeList(void Function(Set<String> shown) change) async {
    if (!_active || busy || !source.ready) return true;
    final run = ++_loadRun;
    bool stillWanted() => !_disposed && _loadingAll && run == _loadRun;
    _loadingAll = true;
    _notify();

    var complete = true;
    while (source.hasMore) {
      // A page already on its way would end the walk before it starts.
      while (source.loadingMore) {
        await Future<void>.delayed(const Duration(milliseconds: 30));
        if (!stillWanted()) return true;
      }
      if (!source.hasMore) break;
      final before = source.loadedCount;
      await source.loadRest();
      if (!stillWanted()) return true;
      if (source.loadedCount == before && !source.loadingMore) {
        complete = false;
        break;
      }
    }

    _loadingAll = false;
    change({...source.shownCards.where(isSelectableItem).map(keyOf)});
    _notify();
    return complete;
  }

  /// Leaves nothing selected but stays in selection mode.
  void deselectAll() {
    if (!_active || busy) return;
    _selected.clear();
    _lastToggled = null;
    _notify();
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
    final sameAccount = _startRun(targets.length);
    final changed = <String>{};
    final serverIds = <String>{};
    var failed = 0;
    final modeRun = _modeRun;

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
                skipWatched: true,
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
    // One that some of its servers refused changed on the others.
    if (changed.isNotEmpty || serverIds.isNotEmpty) {
      if (source.reloadsAfterMark) {
        _reloadOnStop = true;
      } else {
        unawaited(source.syncMarked());
      }
    }
    _stopWhenDone(modeRun, failed);
    // The mode was left while the last requests ran.
    if (!_active && _reloadOnStop) {
      _reloadOnStop = false;
      unawaited(source.reload());
    }
    _notify();
    return (count: failed, serverIds: serverIds);
  }

  /// Takes everything selected out of the collection the page shows, and
  /// returns how many that failed for. Those stay selected, and otherwise it
  /// goes as [markAll] does.
  Future<int?> removeAll() async {
    final targets = items;
    final removal = source.removal;
    if (busy || targets.isEmpty || removal == null) return null;
    final sameAccount = _startRun(targets.length);
    final modeRun = _modeRun;
    final failed = await removal.removeMany(
      targets,
      goesOn: () => !_canceled,
      sameAccount: sameAccount,
      onProgress: (done) {
        _progress = (done: done, total: targets.length);
        _notify();
      },
    );
    _progress = null;
    if (!sameAccount()) {
      _notify();
      return null;
    }
    if (_disposed) return failed;
    _dropGone();
    _stopWhenDone(modeRun, failed);
    _notify();
    return failed;
  }

  /// Keeps the bar busy until [_progress] is cleared, and returns whether the
  /// account that started it is still signed in.
  bool Function() _startRun(int total) {
    final account = accountGeneration();
    _canceled = false;
    _progress = (done: 0, total: total);
    _notify();
    return () => accountGeneration() == account;
  }

  /// Everything went through, or the list changed and took the rest with it.
  void _stopWhenDone(int modeRun, int failed) {
    if (modeRun == _modeRun && _selected.isEmpty && failed == 0) stop();
  }

  /// The card's menu doesn't offer Mark as Watched on a watched title either,
  /// and Plex would count another play. Unwatched always goes out, since a
  /// show part way through isn't watched but has progress to clear. So does a
  /// title on several servers, as the card can't tell which of them have it as
  /// watched: it shows it once any of them took it.
  static bool _needsMarking(AggregatedItem item, bool played) =>
      !played || !item.isWatchedThrough || copiesOf(item).length > 1;

  Object? _shown;
  bool _listReady = false;

  /// Call on every change of [source]. A reload or another
  /// [SelectionSource.shownBy] drops the selection, so nothing is done to a
  /// card no longer shown. A card that left the list on its own goes alone.
  void listChanged() {
    final wasReady = _listReady;
    _listReady = source.ready;
    if (!_active) return;
    final shown = source.shownBy;
    if (_listReady && wasReady && shown == _shown) {
      if (_dropGone()) _notify();
      return;
    }
    _shown = shown;
    if (!_listReady) _reloadOnStop = false;
    _clear();
    _notify();
  }

  /// Whether any selected item had left the list.
  bool _dropGone() {
    if (_selected.isEmpty) return false;
    final before = _selected.length;
    _selected.retainAll({...source.shownCards.map(keyOf)});
    return _selected.length != before;
  }

  void _clear() {
    _selected.clear();
    _lastToggled = null;
    _loadingAll = false;
  }

  int? _selectablePlace(AggregatedItem item, int? index) =>
      _active && isSelectableItem(item) ? _placeOf(keyOf(item), index) : null;

  /// Where the card with [key] is now: at [index], or elsewhere once another
  /// page put cards in front of it.
  int? _placeOf(String key, int? index) {
    final cards = source.shownCards;
    if (index != null && index < cards.length && keyOf(cards[index]) == key) {
      return index;
    }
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
