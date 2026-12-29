import 'dart:async';
import 'dart:math' as math;

import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../data/models/aggregated_item.dart';
import '../../../data/utils/merged_copies.dart';
import '../../../l10n/app_localizations.dart';
import '../../../preference/user_preferences.dart';
import '../../../util/focus/dpad_keys.dart';
import '../../../util/platform_detection.dart';
import '../../../util/safe_side_padding.dart';
import '../../../util/signed_in_server_features.dart';
import '../../mixins/focus_state_mixin.dart';
import '../../navigation/route_lifecycle_observer.dart';
import '../../widgets/adaptive/adaptive_dialog.dart';
import '../../widgets/add_to_collection_dialog.dart';
import '../../widgets/add_to_playlist_dialog.dart';
import '../../widgets/focus/context_action.dart';
import '../../widgets/focus/context_menu_sheet.dart';
import '../../widgets/focus/focus_theme.dart';
import '../../widgets/media_badge.dart';
import '../../widgets/merged_copy_picker.dart';
import '../../widgets/overlay_sheet.dart';
import 'library_selection.dart';

/// Narrower than this the buttons drop their names.
const _kLabelsMinWidth = 1040.0;

/// What Remove from Collection adds to that.
const _kRemoveLabelWidth = 220.0;

/// Narrower than this, as on a phone held upright, the count is only a number,
/// so that every button fits beside it.
const _kCountTextMinWidth = 440.0;

const _kButtonSize = 40.0;

/// Above and below the bar, and around its buttons.
const _kOuterGap = 4.0;
const _kInnerGap = 4.0;

const _kProgressHeight = 3.0;

/// The mark on a card while its page is in selection mode. It sits in the
/// middle, the one spot the watched tick, the favorite heart, the server count
/// and an admin's poster labels in any corner all leave free.
class LibrarySelectionMark extends StatelessWidget {
  const LibrarySelectionMark({super.key, required this.selected, this.radius});

  final bool selected;

  /// The card's corners, where they aren't the theme's.
  final BorderRadius? radius;

  @override
  Widget build(BuildContext context) {
    final accent = AppColorScheme.accent;
    return Positioned.fill(
      child: Semantics(
        selected: selected,
        child: IgnorePointer(
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: selected ? accent.withValues(alpha: 0.28) : null,
              border: selected ? Border.all(color: accent, width: 3) : null,
              borderRadius: radius ?? ThemeRegistry.active.borders.cardRadius,
            ),
            child: Center(
              child: Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: selected
                      ? accent
                      : AppColorScheme.scrim.withValues(alpha: 0.45),
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColorScheme.onBadge, width: 2),
                  boxShadow: kMediaBadgeShadow,
                ),
                child: selected
                    ? Icon(
                        Icons.check_rounded,
                        size: 24,
                        color: AppColorScheme.onAccent,
                      )
                    : null,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Gives Back and Ctrl+A to [selection] while it's active.
///
/// Back goes through the route's local history rather than a PopScope: Esc and
/// a mouse's back button pop the route directly, which a PopScope can't stop,
/// and this also catches both ways Android sends Back.
///
/// It also ends the mode once Kids Mode is turned on, which settings opened
/// over the page can do.
class LibrarySelectionScope extends StatefulWidget {
  const LibrarySelectionScope({
    super.key,
    required this.selection,
    this.searchFocusNode,
    required this.onSelectAll,
    required this.child,
  });

  final LibrarySelection selection;

  /// Ctrl+A in the page's search field selects its text instead.
  final FocusNode? searchFocusNode;
  final VoidCallback onSelectAll;
  final Widget child;

  @override
  State<LibrarySelectionScope> createState() => _LibrarySelectionScopeState();
}

class _LibrarySelectionScopeState extends State<LibrarySelectionScope> {
  final _prefs = GetIt.instance<UserPreferences>();
  LocalHistoryEntry? _backEntry;
  bool _listening = false;

  @override
  void initState() {
    super.initState();
    widget.selection.addListener(_sync);
    _prefs.addListener(_onPrefs);
  }

  @override
  void dispose() {
    widget.selection.removeListener(_sync);
    _prefs.removeListener(_onPrefs);
    if (_listening) HardwareKeyboard.instance.removeHandler(_onKey);
    super.dispose();
  }

  void _onPrefs() {
    if (!selectionAllowed) widget.selection.stop();
  }

  void _sync() {
    final active = widget.selection.active;
    if (active != _listening) {
      _listening = active;
      active
          ? HardwareKeyboard.instance.addHandler(_onKey)
          : HardwareKeyboard.instance.removeHandler(_onKey);
    }
    if (active && _backEntry == null) {
      final entry = LocalHistoryEntry(onRemove: _onBack);
      _backEntry = entry;
      RouteListener.routeOf(context)?.addLocalHistoryEntry(entry);
      _tellSystem();
    } else if (!active && _backEntry != null) {
      final entry = _backEntry!;
      _backEntry = null;
      entry.remove();
      _tellSystem();
    }
  }

  /// Android 13 and newer only sends the app a Back it says it can take. A
  /// route's local history doesn't say so by itself, which matters when the
  /// library is the only page.
  void _tellSystem() => NavigationNotification(
    canHandlePop: Navigator.canPop(context),
  ).dispatch(context);

  void _onBack() {
    // Null when the mode ended some other way and took the entry with it.
    if (_backEntry == null || !mounted) return;
    _backEntry = null;
    // Going to another page takes the entry off too, while the navigator
    // rebuilds. That isn't a Back, so a run goes on without the page.
    if (SchedulerBinding.instance.schedulerPhase ==
        SchedulerPhase.persistentCallbacks) {
      return;
    }
    widget.selection.close();
    // A Back that canceled a run leaves the mode on, and the next one needs
    // an entry of its own.
    _sync();
    _tellSystem();
  }

  /// The search field, or any other text field on the page.
  bool get _typing =>
      (widget.searchFocusNode?.hasFocus ?? false) ||
      FocusManager.instance.primaryFocus?.context
              ?.findAncestorWidgetOfExactType<EditableText>() !=
          null;

  bool _onKey(KeyEvent event) {
    if (event is! KeyDownEvent ||
        event.logicalKey != LogicalKeyboardKey.keyA ||
        !selectionModifierPressed ||
        _typing ||
        OverlaySheetController.hasOpenSheet ||
        RouteListener.routeOf(context)?.isCurrent == false) {
      return false;
    }
    widget.onSelectAll();
    return true;
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

/// Runs [change], which is Select All or Invert, and says so when part of the
/// list couldn't load.
Future<void> changeWholeList(
  BuildContext context,
  Future<bool> Function() change,
) async {
  final messenger = ScaffoldMessenger.of(context);
  final message = AppLocalizations.of(context).librarySelectionNotAllLoaded;
  if (await change() || !messenger.mounted) return;
  messenger.showSnackBar(SnackBar(content: Text(message)));
}

/// The bar over the grid in selection mode: what is selected and what to do
/// with it. It sits over the grid rather than under it because a remote can't
/// leave the grid downwards while there is more to load.
class LibrarySelectionBar extends StatefulWidget {
  const LibrarySelectionBar({
    super.key,
    required this.selection,
    required this.compact,
    required this.gutter,
    this.namesOnTv = true,
    required this.onLeaveUp,
    required this.onLeaveDown,
    required this.onLeaveLeft,
    required this.onItemChanged,
  });

  final LibrarySelection selection;

  /// The phone layout, sized for touch rather than the UI scale.
  final bool compact;

  /// The space on either side, which lines the bar up with the page.
  final double gutter;

  /// Whether a TV shows the button names however narrow the bar is. Without
  /// them it goes by the width, as for a bar in a panel.
  final bool namesOnTv;
  final VoidCallback onLeaveUp;
  final VoidCallback onLeaveDown;

  /// Where Left goes from the first button, null when nothing is there.
  final VoidCallback? onLeaveLeft;

  /// Runs after an action from a card's own menu changed it.
  final VoidCallback onItemChanged;

  /// How tall the bar is, for a page that lays it over its own top.
  static double heightFor({required bool compact}) =>
      2 * _kOuterGap +
      (2 * _kInnerGap + _kButtonSize) * _scaleFor(compact: compact) +
      _kProgressHeight;

  static double _scaleFor({required bool compact}) => compact
      ? 1.0
      : GetIt.instance<UserPreferences>()
            .get(UserPreferences.desktopUiScale)
            .scaleFactor;

  @override
  State<LibrarySelectionBar> createState() => LibrarySelectionBarState();
}

enum _BarButton {
  close,
  selectAll,
  invert,
  watched,
  unwatched,
  collection,
  playlist,
  remove,
  menu,
}

/// A button with its icon, its name, whether it can be pressed and what it
/// does.
typedef _BarAction = (_BarButton, IconData, String, bool, VoidCallback);

class LibrarySelectionBarState extends State<LibrarySelectionBar> {
  final _nodes = {
    for (final button in _BarButton.values)
      button: FocusNode(debugLabel: 'library_selection:${button.name}'),
  };
  final _scope = FocusNode(
    debugLabel: 'library_selection_bar',
    canRequestFocus: false,
    skipTraversal: true,
  );

  /// Set from a press until its dialogs are done, so a second press can't
  /// stack another.
  bool _asking = false;

  LibrarySelection get _selection => widget.selection;

  bool get hasFocus => _scope.hasFocus;

  @override
  void dispose() {
    for (final node in _nodes.values) {
      node.dispose();
    }
    _scope.dispose();
    super.dispose();
  }

  /// Lands on what a selection is usually for, or on Select All without one.
  void focus() => _nodes[_selection.count > 0
          ? _BarButton.watched
          : _BarButton.selectAll]!
      .requestFocus();

  Future<bool> _confirm({
    required String title,
    required String question,
    required String action,
    required String? note,
    required List<AggregatedItem> items,
  }) async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showFocusRestoringDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog.adaptive(
        backgroundColor: const Color(0xFF171717),
        title: Text(title, style: const TextStyle(color: Colors.white)),
        content: Text(
          note != null ? '$question\n\n$note' : question,
          style: const TextStyle(color: Colors.white70),
        ),
        actions: [
          adaptiveDialogAction(
            onPressed: () => Navigator.pop(ctx, false),
            focusRingColor: AppColorScheme.accent,
            child: Text(l10n.cancel),
          ),
          adaptiveDialogAction(
            onPressed: () => Navigator.pop(ctx, true),
            focusRingColor: AppColorScheme.accent,
            child: Text(
              action,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
    // A reload behind the dialog drops the selection the question was about.
    return confirmed == true &&
        mounted &&
        _selection.count == items.length &&
        items.every(_selection.contains);
  }

  /// Says that more is meant than the cards picked, when it is.
  String? _contentsNote(List<AggregatedItem> items) =>
      items.any((item) => item.type != 'Movie')
      ? AppLocalizations.of(context).librarySelectionIncludesContents
      : null;

  /// A show goes into a collection as itself, and so does a collection where
  /// the server can nest them.
  String? _collectionNote(List<AggregatedItem> items, String serverId) =>
      items.any((item) => item.type == 'BoxSet') &&
          !itemServerSupports(serverId, (f) => f.supportsNestedCollections)
      ? AppLocalizations.of(context).librarySelectionCollectionsAsTitles
      : null;

  /// Runs [action] on the selected items, one at a time.
  Future<void> _ask(Future<void> Function(List<AggregatedItem>) action) async {
    if (_asking || _selection.busy) return;
    final items = _selection.items;
    if (items.isEmpty) return;
    _asking = true;
    try {
      await action(items);
    } finally {
      _asking = false;
    }
  }

  Future<void> _mark(List<AggregatedItem> items, {required bool played}) async {
    final l10n = AppLocalizations.of(context);
    // The run goes on when the page is left, and still says what failed.
    final messenger = ScaffoldMessenger.of(context);
    final title = played
        ? l10n.contextMenuMarkWatched
        : l10n.contextMenuMarkUnwatched;
    final confirmed = await _confirm(
      title: title,
      question: played
          ? l10n.librarySelectionMarkWatchedConfirm(items.length)
          : l10n.librarySelectionMarkUnwatchedConfirm(items.length),
      action: title,
      note: _contentsNote(items),
      items: items,
    );
    if (!confirmed) return;
    final failures = await _selection.markAll(played: played);
    if (failures == null || failures.count == 0 || !messenger.mounted) return;
    final servers = failures.serverIds.map(mergedServerName).join(', ');
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          [
            l10n.librarySelectionFailed(failures.count),
            if (servers.isNotEmpty) l10n.mergedCopiesNotChanged(servers),
          ].join('. '),
        ),
      ),
    );
  }

  Future<void> _addToCollection(List<AggregatedItem> items) => _addTo(
    items,
    allows: canManageCollectionsOn,
    title: AppLocalizations.of(context).contextMenuAddToCollection,
    question: AppLocalizations.of(
      context,
    ).librarySelectionAddToCollectionConfirm(items.length),
    note: (serverId) => _collectionNote(items, serverId),
    show: (ids, serverId) => AddToCollectionDialog.show(
      context,
      itemIds: ids,
      serverId: serverId,
    ),
  );

  Future<void> _addToPlaylist(List<AggregatedItem> items) => _addTo(
    items,
    allows: canAddToPlaylistOn,
    title: AppLocalizations.of(context).addToPlaylist,
    question: AppLocalizations.of(
      context,
    ).librarySelectionAddToPlaylistConfirm(items.length),
    note: (_) => _contentsNote(items),
    show: (ids, serverId) => AddToPlaylistDialog.show(
      context,
      itemIds: ids,
      serverId: serverId,
    ),
  );

  /// A collection and a playlist live on one server, so titles from several
  /// only go in when one server holds them all, under its own ids.
  Future<void> _addTo(
    List<AggregatedItem> items, {
    required bool Function(String serverId) allows,
    required String title,
    required String question,
    required String? Function(String serverId) note,
    required Future<bool?> Function(List<String> ids, String serverId) show,
  }) async {
    final l10n = AppLocalizations.of(context);
    final target = serverHoldingAll(items, allows: allows);
    if (target == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.librarySelectionNoSharedServer)),
      );
      return;
    }
    final confirmed = await _confirm(
      title: title,
      question: question,
      action: l10n.add,
      note: note(target.serverId),
      items: items,
    );
    if (!confirmed) return;
    if (await show(target.ids, target.serverId) == true) _selection.stop();
  }

  Future<void> _remove(List<AggregatedItem> items) async {
    final removal = _selection.source.removal;
    if (removal == null) return;
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final confirmed = await _confirm(
      title: l10n.contextMenuRemoveFromCollection,
      question: l10n.librarySelectionRemoveConfirm(
        items.length,
        removal.collectionName,
      ),
      action: l10n.remove,
      note: null,
      items: items,
    );
    if (!confirmed) return;
    final failed = await _selection.removeAll();
    if (failed == null || failed == 0 || !messenger.mounted) return;
    messenger.showSnackBar(
      SnackBar(content: Text(l10n.librarySelectionRemoveFailed(failed))),
    );
  }

  /// What the bar has no room for, [folded]. For one item on a phone it's the
  /// card's own menu, which has those too and which a long press doesn't open.
  void _openMenu(List<_BarAction> folded) {
    final items = _selection.items;
    if (items.isEmpty || _selection.busy) return;
    final removal = _selection.source.removal;
    unawaited(
      items.length == 1 && PlatformDetection.useMobileUi
          ? showContextMenu(
              context,
              items.single,
              onChanged: widget.onItemChanged,
              collectionRemoval: removal == null
                  ? null
                  : CollectionRemovalContext(
                      collectionName: removal.collectionName,
                      remove: removal.removeOne,
                    ),
            )
          : showActionsMenu(
              context,
              title: AppLocalizations.of(context).itemsSelected(items.length),
              actions: [
                for (final (_, icon, label, _, onTap) in folded)
                  ItemContextAction(
                    icon: icon,
                    label: label,
                    onSelect: () async => onTap(),
                  ),
              ],
            ),
    );
  }

  /// The servers behind the first selected title, or behind the first card
  /// before anything is selected.
  Set<String> _servers() {
    final cards = _selection.source.shownCards;
    final item =
        cards.where(_selection.contains).firstOrNull ??
        cards.where((card) => !card.isSeerrOnly).firstOrNull;
    return {
      if (item != null)
        for (final copy in copiesOf(item)) copy.serverId,
    };
  }

  /// Left and Right walk the buttons in order, and Up and Down leave the bar,
  /// so no press depends on which card or letter happens to be nearest.
  KeyEventResult _onKey(KeyEvent event, List<_BarButton> shown) {
    if (!event.isActionable) return KeyEventResult.ignored;
    final key = event.logicalKey;
    if (key.isUpKey) {
      widget.onLeaveUp();
    } else if (key.isDownKey) {
      widget.onLeaveDown();
    } else if (key.isLeftKey || key.isRightKey) {
      final at = shown.indexWhere((button) => _nodes[button]!.hasFocus);
      final forward =
          key.isRightKey == (Directionality.of(context) == TextDirection.ltr);
      final next = at + (forward ? 1 : -1);
      if (at >= 0 && next >= 0 && next < shown.length) {
        _nodes[shown[next]]!.requestFocus();
      } else if (key.isLeftKey) {
        widget.onLeaveLeft?.call();
      }
    } else {
      return KeyEventResult.ignored;
    }
    return KeyEventResult.handled;
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) => _buildBar(context, constraints.maxWidth),
  );

  Widget _buildBar(BuildContext context, double width) {
    final l10n = AppLocalizations.of(context);
    final scale = LibrarySelectionBar._scaleFor(compact: widget.compact);
    final outer = withSafeSides(
      context,
      EdgeInsets.symmetric(horizontal: widget.gutter, vertical: _kOuterGap),
    );
    final progress = _selection.progress;
    final loading = _selection.loadingAll;
    final usable = _selection.count > 0 && !_selection.busy;
    final servers = _servers();
    final allSelected = _selection.allSelected;
    final removes = _selection.source.removal != null;
    final all = <_BarAction>[
      (
        _BarButton.selectAll,
        allSelected ? Icons.deselect : Icons.select_all,
        allSelected ? l10n.librarySelectionDeselectAll : l10n.selectAll,
        !_selection.busy,
        allSelected
            ? _selection.deselectAll
            : () => unawaited(changeWholeList(context, _selection.selectAll)),
      ),
      (
        _BarButton.invert,
        Icons.flip_to_front,
        l10n.librarySelectionInvert,
        !_selection.busy,
        () => unawaited(changeWholeList(context, _selection.invert)),
      ),
      (
        _BarButton.watched,
        Icons.visibility_outlined,
        l10n.contextMenuMarkWatched,
        usable,
        () => _ask((items) => _mark(items, played: true)),
      ),
      (
        _BarButton.unwatched,
        Icons.visibility_off_outlined,
        l10n.contextMenuMarkUnwatched,
        usable,
        () => _ask((items) => _mark(items, played: false)),
      ),
      if (servers.any(canManageCollectionsOn))
        (
          _BarButton.collection,
          Icons.collections_bookmark,
          l10n.contextMenuAddToCollection,
          usable,
          () => _ask(_addToCollection),
        ),
      if (servers.any(canAddToPlaylistOn))
        (
          _BarButton.playlist,
          Icons.playlist_add,
          l10n.addToPlaylist,
          usable,
          () => _ask(_addToPlaylist),
        ),
      if (removes)
        (
          _BarButton.remove,
          Icons.playlist_remove,
          l10n.contextMenuRemoveFromCollection,
          usable,
          () => _ask(_remove),
        ),
    ];
    // A phone held upright and a narrow panel have no room for one more button,
    // and a TV none for one more name, so in a collection the two that add move
    // to the menu.
    final narrow =
        width - outer.horizontal < _kCountTextMinWidth * scale;
    bool folds(_BarAction action) =>
        removes &&
        (narrow || PlatformDetection.isTV) &&
        const {_BarButton.collection, _BarButton.playlist}.contains(action.$1);
    final folded = all.where(folds).toList();
    final actions = all.whereNot(folds).toList();
    final showsMenu =
        folded.isNotEmpty ||
        PlatformDetection.useMobileUi &&
            _selection.count == 1 &&
            !_selection.busy;
    final order = [
      _BarButton.close,
      for (final action in actions) action.$1,
      if (showsMenu) _BarButton.menu,
    ];
    final status = progress != null
        ? l10n.librarySelectionProgress(progress.done, progress.total)
        : loading
        ? l10n.downloadScopeLoading
        : l10n.itemsSelected(_selection.count);

    return Padding(
      padding: outer,
      child: Focus(
        focusNode: _scope,
        onKeyEvent: (_, event) => _onKey(event, order),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: AppColorScheme.surface.withValues(alpha: 0.85),
            borderRadius: AppRadius.circular(14),
            border: Border.all(
              color: AppColorScheme.onSurface.withValues(alpha: 0.08),
            ),
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final labels =
                  PlatformDetection.isTV && widget.namesOnTv ||
                  constraints.maxWidth >=
                      (_kLabelsMinWidth + (removes ? _kRemoveLabelWidth : 0)) *
                          scale;
              final padding = _kInnerGap * scale;
              final numberOnly =
                  constraints.maxWidth < _kCountTextMinWidth * scale;
              final besideButtons =
                  constraints.maxWidth -
                  2 * padding -
                  order.length * _kButtonSize * scale;
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: EdgeInsets.all(padding),
                    child: Row(
                      children: [
                        _SelectionButton(
                          focusNode: _nodes[_BarButton.close]!,
                          icon: Icons.close,
                          label: progress != null ? l10n.cancel : l10n.close,
                          showLabel: false,
                          scale: scale,
                          onTap: _selection.close,
                        ),
                        if (!numberOnly) SizedBox(width: 6 * scale),
                        ConstrainedBox(
                          constraints: BoxConstraints(
                            maxWidth: numberOnly
                                ? math.max(_kButtonSize * scale, besideButtons)
                                : constraints.maxWidth * 0.4,
                          ),
                          child: Semantics(
                            liveRegion: true,
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(
                                // The line under the bar shows the loading.
                                numberOnly && progress == null
                                    ? '${_selection.count}'
                                    : status,
                                semanticsLabel: status,
                                maxLines: 1,
                                style: TextStyle(
                                  fontSize: 14 * scale,
                                  fontWeight: FontWeight.w600,
                                  color: AppColorScheme.onSurface,
                                ),
                              ),
                            ),
                          ),
                        ),
                        if (!numberOnly) SizedBox(width: 6 * scale),
                        // Scrolls once a narrow screen or a long language
                        // can't fit every button.
                        Expanded(
                          child: Align(
                            alignment: AlignmentDirectional.centerEnd,
                            child: SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                children: [
                                  for (final (button, icon, label, on, onTap)
                                      in actions)
                                    _SelectionButton(
                                      focusNode: _nodes[button]!,
                                      icon: icon,
                                      label: label,
                                      name: button == _BarButton.invert
                                          ? l10n.librarySelectionInvertName
                                          : null,
                                      showLabel: labels,
                                      scale: scale,
                                      onTap: on ? onTap : null,
                                    ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        if (showsMenu)
                          _SelectionButton(
                            focusNode: _nodes[_BarButton.menu]!,
                            icon: Icons.more_vert,
                            label: l10n.more,
                            showLabel: false,
                            scale: scale,
                            onTap: usable ? () => _openMenu(folded) : null,
                          ),
                      ],
                    ),
                  ),
                  // Always there, so the grid doesn't move when a run starts.
                  SizedBox(
                    height: _kProgressHeight,
                    child: _selection.busy
                        ? LinearProgressIndicator(
                            value: progress == null
                                ? null
                                : progress.done / progress.total,
                            backgroundColor: Colors.transparent,
                            color: AppColorScheme.accent,
                          )
                        : null,
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

/// One of the bar's buttons. Without [onTap] it's dimmed but still takes
/// focus, so a remote on it isn't left nowhere when it turns off.
class _SelectionButton extends StatefulWidget {
  const _SelectionButton({
    required this.focusNode,
    required this.icon,
    required this.label,
    this.name,
    required this.showLabel,
    required this.scale,
    required this.onTap,
  });

  final FocusNode focusNode;
  final IconData icon;
  final String label;

  /// What a tooltip and a screen reader say when [label] is a short form.
  final String? name;
  final bool showLabel;
  final double scale;
  final VoidCallback? onTap;

  @override
  State<_SelectionButton> createState() => _SelectionButtonState();
}

class _SelectionButtonState extends State<_SelectionButton>
    with FocusStateMixin {
  void _onFocusChange(bool hasFocus) {
    setFocused(hasFocus);
    if (!hasFocus || !mounted) return;
    unawaited(
      Scrollable.ensureVisible(
        context,
        alignment: 0.5,
        duration: const Duration(milliseconds: 160),
        curve: Curves.easeOutCubic,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scale = widget.scale;
    final name = widget.name ?? widget.label;
    final enabled = widget.onTap != null;
    final color = (focused ? AppColors.black : AppColorScheme.onSurface)
        .withValues(alpha: enabled ? 1 : 0.38);
    final decoration = FocusTheme.focusDecoration(
      isFocused: focused || (hovered && enabled),
      radius: 8,
      color: focusColor,
      backgroundColor: focused ? AppColorScheme.onSurface : Colors.transparent,
      suppressFocusGlow: AppColorScheme.edgeGlow,
    );
    final button = MouseRegion(
      cursor: enabled ? SystemMouseCursors.click : MouseCursor.defer,
      onEnter: (_) => setHovered(true),
      onExit: (_) => setHovered(false),
      child: Focus(
        focusNode: widget.focusNode,
        onFocusChange: _onFocusChange,
        onKeyEvent: (_, event) {
          if (!isActivateKey(event)) return KeyEventResult.ignored;
          widget.onTap?.call();
          return KeyEventResult.handled;
        },
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: widget.onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            height: _kButtonSize * scale,
            constraints: BoxConstraints(minWidth: _kButtonSize * scale),
            padding: EdgeInsets.symmetric(
              horizontal: widget.showLabel ? 10 * scale : 0,
            ),
            // The border is always there so the button doesn't grow with it.
            decoration: decoration.border != null
                ? decoration
                : decoration.copyWith(
                    border: Border.all(
                      color: Colors.transparent,
                      width: FocusTheme.borderWidth,
                    ),
                  ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(widget.icon, size: 22 * scale, color: color),
                if (widget.showLabel) ...[
                  SizedBox(width: 6 * scale),
                  Text(
                    widget.label,
                    semanticsLabel: widget.name,
                    style: TextStyle(
                      fontSize: 14 * scale,
                      fontWeight: FontWeight.w500,
                      color: color,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
    return Semantics(
      button: true,
      enabled: enabled,
      label: widget.showLabel ? null : name,
      child: widget.showLabel && widget.name == null
          ? button
          : Tooltip(
              message: name,
              excludeFromSemantics: true,
              child: button,
            ),
    );
  }
}
