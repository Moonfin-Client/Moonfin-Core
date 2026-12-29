import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../../../data/models/aggregated_item.dart';
import '../../../data/viewmodels/item_detail_view_model.dart';
import '../../../util/focus/dpad_keys.dart';
import '../../widgets/focus/context_action.dart';
import '../../widgets/focus/context_menu_sheet.dart';
import '../../widgets/top_toolbar.dart';
import '../browse/library_selection.dart';
import '../browse/library_selection_bar.dart';
import '../browse/library_selection_cards.dart';
import 'detail_layout_metrics.dart';

/// The titles of an open collection, for a [LibrarySelection].
class CollectionSelectionSource extends SelectionSource {
  CollectionSelectionSource(this.vm, this._groups);

  final ItemDetailViewModel vm;

  /// The titles in the order the page's style draws them, each group with its
  /// id and its name.
  final List<(String, String, List<AggregatedItem>)> Function() _groups;

  /// The page that draws them, set by the page itself.
  CollectionPage? page;

  @override
  List<AggregatedItem> get shownCards {
    final open = page?.openGroup;
    final cards = [
      for (final (id, _, items) in _groups())
        if (open == null || id == open) ...items,
    ];
    return page?.inShownOrder(cards) ?? cards;
  }

  /// Whether the collection has anything to select, in sight or not.
  bool get holdsSelectableItems =>
      _groups().any((group) => group.$3.any(isSelectableItem));

  /// The card's copy of the collection is only drawn, so it can't be used yet.
  @override
  bool get ready => vm.state == ItemDetailState.ready && !vm.isCardCopy;

  @override
  bool get hasMore => vm.collectionHasMore;

  @override
  bool get loadingMore => vm.collectionLoadingMore;

  @override
  int get loadedCount => vm.collectionFetchedCount;

  /// Asking for one page first tries one that failed before again.
  @override
  Future<void> loadRest() async {
    await vm.loadMoreCollectionItems();
    await vm.loadAllCollectionItems();
  }

  /// The page has no search or filters.
  @override
  Object? get shownBy => page?.openGroup;

  @override
  void onStart() => page?.openTitles();

  @override
  Future<void> syncMarked() => vm.syncUserDataIfStale();

  @override
  SelectionRemoval? get removal {
    final collection = vm.item;
    if (collection == null ||
        !vm.canRemoveFromCollection ||
        !canManageCollectionsOn(collection.serverId)) {
      return null;
    }
    return SelectionRemoval(
      collectionName: collection.name,
      removeOne: vm.removeFromCollection,
      removeMany: vm.removeManyFromCollection,
    );
  }
}

/// Selecting on a collection's page. The page's screen owns it and draws the
/// bar over the top, and a style that takes part reads it from
/// [DetailSelectionScope] for its cards, its button and its focus.
class DetailSelection {
  DetailSelection(this.source, {this.inPanel = false});

  final CollectionSelectionSource source;
  late final selection = LibrarySelection(source);

  /// Whether the page is a panel over another one, which has no toolbar.
  final bool inPanel;
  final barKey = GlobalKey<LibrarySelectionBarState>();

  /// Whether a window over the page shows the titles, with the bar in it.
  bool inWindow = false;

  /// Whether titles are being selected on the page itself.
  bool get activeOnPage => active && !inWindow;

  /// Moves the focus to the card the viewer was last on. False when the page
  /// shows none.
  bool focusCards() => source.page?.focusLastCard() ?? false;

  bool get active => selection.active;

  /// Null when there is nothing to select. Selection mode keeps its button
  /// once everything was taken out.
  VoidCallback? get onSelectItems {
    if (!selection.canStart) return null;
    if (active) return selection.close;
    return source.holdsSelectableItems ? selection.start : null;
  }

  /// False when the bar isn't up.
  bool focusBar() {
    final bar = barKey.currentState;
    bar?.focus();
    return bar != null;
  }

  /// Where the bar starts: halfway down the toolbar it takes the place of, or
  /// at the very top on a phone and in a panel.
  double barTop(BuildContext context) {
    final safe = MediaQuery.paddingOf(context).top;
    if (inPanel || detailIsCompact(context)) return safe;
    final spare =
        TopToolbar.baseHeightFor(context) -
        LibrarySelectionBar.heightFor(compact: false);
    return safe + math.max(0, spare / 2).floorToDouble();
  }

  /// How far down the page the bar reaches while it's up. It grows with the UI
  /// scale, so a style with little room over its heading always keeps this
  /// much, or the heading would move as the bar comes.
  double barReach(BuildContext context) =>
      barTop(context) +
      LibrarySelectionBar.heightFor(compact: detailIsCompact(context));

  /// [barReach], or nothing while the bar is gone.
  double barBottom(BuildContext context) => active ? barReach(context) : 0;
}

/// Hands a style the page's [DetailSelection], or null where it has none.
class DetailSelectionScope extends InheritedWidget {
  const DetailSelectionScope({
    super.key,
    required this.selection,
    required super.child,
  });

  final DetailSelection? selection;

  static DetailSelection? maybeOf(BuildContext context) => context
      .dependOnInheritedWidgetOfExactType<DetailSelectionScope>()
      ?.selection;

  @override
  bool updateShouldNotify(DetailSelectionScope oldWidget) =>
      selection != oldWidget.selection;
}

/// [CollectionPage.underSelectionBar], for a layout in a file of its own.
typedef UnderSelectionBar =
    Widget Function({
      required double topInset,
      required Widget Function(double topInset) page,
    });

/// For a layout without a selection bar over it.
Widget noSelectionBar({
  required double topInset,
  required Widget Function(double topInset) page,
}) => page(topInset);

/// A page that shows a collection's titles, whatever its style: their focus,
/// their menu and the page's place under the selection bar.
mixin CollectionPage<T extends StatefulWidget> on State<T> {
  ItemDetailViewModel get pageViewModel;
  ScrollController get pageScroll;

  /// Selecting among a collection's titles, null where the page can't.
  DetailSelection? get pageSelection => DetailSelectionScope.maybeOf(context);
  DetailSelection? _selection;

  bool get selecting => pageSelection?.active ?? false;

  /// The group whose titles show, for a style that shows one at a time. An id
  /// that none of them has is a part of the page without titles.
  String? get openGroup => null;

  /// [titles] with the ones on screen first, for a style that draws them in
  /// another order while more load.
  List<AggregatedItem> inShownOrder(List<AggregatedItem> titles) => titles;

  /// Selecting starts, so a style that can hide the titles brings them up.
  void openTitles() {}

  /// Goes to the tabs between the bar and the cards, which a remote passes both
  /// ways, as the groups in a library. False without any in sight.
  bool focusTabs() => false;

  /// Up from the bar, which stays there without anything to go to.
  void leaveBarUp() {}

  /// The page got longer or shorter, or its screen did.
  void onPageResized() {}

  /// Starts [page] under the selection bar while that's up, with
  /// [topInset] shrunk by as much, so nothing on it moves as the bar comes
  /// and goes and the backdrop still runs on behind it. A picture that scrolls
  /// with the page is cut off there with the rest of it, so it's given as
  /// [topPicture] too.
  Widget underSelectionBar({
    required double topInset,
    Widget? topPicture,
    required Widget Function(double topInset) page,
  }) {
    final covered = pageSelection?.barBottom(context) ?? 0;
    final body = Padding(
      padding: EdgeInsets.only(top: covered),
      // Taking titles out can shorten the page back to its top, which isn't
      // a scroll.
      child: NotificationListener<ScrollMetricsNotification>(
        onNotification: (notification) {
          if (notification.depth == 0) onPageResized();
          return false;
        },
        child: page(math.max(0, topInset - covered)),
      ),
    );
    if (topPicture == null) return body;
    return Stack(
      fit: StackFit.expand,
      children: [
        body,
        if (covered > 0)
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: covered,
            child: ClipRect(
              child: AnimatedBuilder(
                animation: pageScroll,
                builder: (context, child) => Transform.translate(
                  offset: Offset(
                    0,
                    pageScroll.hasClients ? -pageScroll.offset : 0,
                  ),
                  child: child,
                ),
                child: OverflowBox(
                  minHeight: 0,
                  maxHeight: double.infinity,
                  alignment: Alignment.topCenter,
                  child: topPicture,
                ),
              ),
            ),
          ),
      ],
    );
  }

  // The card each row was last left from, by the row's entry node, so coming
  // back lands where the row is still scrolled to. A row scrolled far enough
  // no longer builds its first card.
  final _rowLeftFrom = <FocusNode, FocusNode>{};

  /// Where focus goes on entering the section that [node] stands for: the
  /// card its row was left from while that's still built, else [node].
  FocusNode entryFor(FocusNode node) {
    final card = _rowLeftFrom[node];
    if (card == null) return node;
    if (card.context?.mounted == true) return card;
    _rowLeftFrom.remove(node);
    return node;
  }

  /// Remembers the focused card, so coming back into [node]'s row lands on it.
  void rememberRowCard(FocusNode node) {
    final card = FocusManager.instance.primaryFocus;
    if (card != null) _rowLeftFrom[node] = card;
  }

  /// Takes that back, for a row that returned to its start.
  void forgetRowCard(FocusNode node) => _rowLeftFrom.remove(node);

  final _cardNodes = <String, FocusNode>{};

  /// Where each card of the collection sits, by its node: its row, counted
  /// from the top of the page, and its place in that row.
  final _cardPlaces = <FocusNode, (int row, int index)>{};
  (int row, int index)? _lastCard;

  /// The nodes for the cards of the collection's row [id], which focus enters
  /// by [entry]. Null where nothing has to find a card again.
  FocusNode Function(int index)? cardNodesFor(
    String id, {
    required int row,
    required FocusNode entry,
  }) {
    if (pageSelection == null) return null;
    return (index) {
      if (index != 0) return cardNode('$id-$index', row: row, index: index);
      _cardPlaces[entry] = (row, index);
      return entry;
    };
  }

  /// The node for the card called [name], for a page whose cards keep theirs
  /// when they move up. [row] and [index] are as in [_cardPlaces].
  FocusNode cardNode(String name, {required int row, required int index}) {
    final card = _cardNodes.putIfAbsent(
      name,
      () => FocusNode(debugLabel: 'detail-collection-$name'),
    );
    _cardPlaces[card] = (row, index);
    return card;
  }

  /// Goes to the card focused last, or to the one nearest its place when it
  /// left the collection. Without one it's the first card.
  bool focusLastCard() {
    final (lastRow, lastIndex) = _lastCard ?? (0, 0);
    final built = [
      for (final MapEntry(key: node, value: (row, index))
          in _cardPlaces.entries)
        // A card that took over another one's place has a node of its own, and
        // the old one keeps its context.
        if (node.parent != null && node.context?.mounted == true)
          (node, (row - lastRow).abs(), (index - lastIndex).abs()),
    ];
    if (built.isEmpty) return false;
    built.sort((a, b) {
      final byRow = a.$2.compareTo(b.$2);
      return byRow != 0 ? byRow : a.$3.compareTo(b.$3);
    });
    final card = built.first.$1..requestFocus();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final context = card.context;
      if (!mounted || context == null || !context.mounted) return;
      if (offScreen(context) == 0) return;
      // The row rather than the card, so it isn't pulled sideways, and well
      // clear of the edges.
      Scrollable.ensureVisible(
        Scrollable.of(context).context,
        alignment: 0.3,
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
      );
    });
    return true;
  }

  /// Starts [focusLastCard] at the first card again, as other titles show now.
  void forgetLastCard() => _lastCard = null;

  void _trackCardFocus() =>
      _lastCard = _cardPlaces[FocusManager.instance.primaryFocus] ?? _lastCard;

  /// Takes Up from the collection's top row to the bar while that's up, by way
  /// of [focusTabs]. The bar stays in sight wherever the page is scrolled to,
  /// so it comes right after those. The rest of the page would only scroll the
  /// cards away.
  bool cardKeyToBar(KeyEvent event, {required int row}) =>
      selecting &&
      row == 0 &&
      event.isActionable &&
      event.logicalKey.isUpKey &&
      (focusTabs() || pageSelection!.focusBar());

  /// Whether [event] goes off the end of a row while the bar is up. Only the
  /// bar is further that way, and its X, next to the [first] card, would drop
  /// the selection.
  bool leavesRow(KeyEvent event, {required bool first, bool last = false}) {
    if (!selecting || !event.isActionable) return false;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final key = event.logicalKey;
    return first && (rtl ? key.isRightKey : key.isLeftKey) ||
        last && (rtl ? key.isLeftKey : key.isRightKey);
  }

  /// Takes Up from the page's own buttons to the bar, past what's over them.
  /// It has to be on the page, as [barEntry].
  final barEntryNode = FocusNode(
    debugLabel: 'detail-collection-to-bar',
    skipTraversal: true,
  );

  Widget get barEntry => Focus(
    focusNode: barEntryNode,
    onFocusChange: (focused) {
      if (focused) pageSelection?.focusBar();
    },
    child: const SizedBox.shrink(),
  );

  /// The menu of a card in the collection, which starts selecting too where
  /// the page can.
  void onCollectionCardMenu(AggregatedItem item) {
    final selection = pageSelection?.selection;
    if (selection == null) return _showCollectionCardMenu(item, null);
    selection.onCardMenu(
      item,
      open: (onStartSelecting) =>
          _showCollectionCardMenu(item, onStartSelecting),
    );
  }

  /// The card menu, plus the entry that pulls a title out of this collection.
  void _showCollectionCardMenu(
    AggregatedItem item,
    VoidCallback? onStartSelecting,
  ) {
    final vm = pageViewModel;
    unawaited(
      showContextMenu(
        context,
        item,
        collectionRemoval: vm.canRemoveFromCollection
            ? CollectionRemovalContext(
                collectionName: vm.item?.name ?? '',
                remove: vm.removeFromCollection,
              )
            : null,
        onStartSelecting: onStartSelecting,
        onChanged: () {
          if (mounted) setState(() {});
        },
      ),
    );
  }

  /// Which way [target] runs out of the page: -1 above it, 1 below it, and
  /// 0 when it's wholly on screen, in which case scrolling to it would only
  /// fight whatever it scrolls itself.
  int offScreen(BuildContext target) {
    if (!pageScroll.hasClients) return 0;
    final page = pageScroll.position.context.storageContext.findRenderObject();
    final box = target.findRenderObject();
    if (page is! RenderBox || box is! RenderBox) return 0;
    if (!page.attached || !box.attached) return 0;
    // In the page's own units. The app draws at its own scale inside the
    // window, so screen positions don't compare with the page's height.
    final y = box.localToGlobal(Offset.zero, ancestor: page).dy;
    if (y < 0) return -1;
    if (y + box.size.height > page.size.height) return 1;
    return 0;
  }

  @override
  void initState() {
    super.initState();
    FocusManager.instance.addListener(_trackCardFocus);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _selection = pageSelection?..source.page = this;
  }

  @override
  void dispose() {
    if (_selection?.source.page == this) _selection?.source.page = null;
    FocusManager.instance.removeListener(_trackCardFocus);
    barEntryNode.dispose();
    for (final node in _cardNodes.values) {
      node.dispose();
    }
    super.dispose();
  }
}
