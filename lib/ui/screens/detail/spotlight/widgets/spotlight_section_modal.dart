import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:moonfin_design/moonfin_design.dart';

import '../../../../../data/viewmodels/item_detail_view_model.dart';
import '../../../../../l10n/app_localizations.dart';
import '../../../../../util/focus/dpad_keys.dart';
import '../../../../../util/platform_detection.dart';
import '../../../../navigation/route_lifecycle_observer.dart';
import '../../../../widgets/adaptive/sf_symbol.dart';
import '../../../../widgets/focus/focusable_toolbar_button.dart';
import '../../../../widgets/focus/focusable_wrapper.dart';
import '../../../../widgets/overlay_sheet.dart';
import '../../../browse/library_selection_bar.dart';
import '../../detail_selection.dart';

/// One section inside a [SpotlightSectionModal]: an optional header plus a
/// grid (or list) built by [builder]. Only the first section of a modal that
/// can take focus receives a [FocusNode] to claim initial d-pad focus. A known
/// [count] shows as a pill next to the title. Leave [title] off for content
/// that stands on its own, like the Seerr chips and stats.
class SpotlightModalSection {
  final String? id;
  final String? title;
  final int? count;
  final bool collapsible;
  final bool initiallyExpanded;

  /// False for content with nothing in it the remote can land on, like the
  /// Seerr stats. The opening focus skips it for the next section down.
  final bool focusable;
  final Widget Function(BuildContext context)? headerActionBuilder;
  final Widget Function(BuildContext context, FocusNode? firstFocusNode)
  builder;

  const SpotlightModalSection({
    this.id,
    this.title,
    required this.builder,
    this.count,
    this.collapsible = false,
    this.initiallyExpanded = true,
    this.focusable = true,
    this.headerActionBuilder,
  });
}

/// The live title, icon and sections of an open [SpotlightSectionModal].
typedef SpotlightModalContent = ({
  String title,
  IconData? icon,
  List<SpotlightModalSection> sections,
});

/// The Spotlight pop-up modal: a scrollable column of titled grid sections.
///
/// Opened as a dialog route so the app-level back pipeline and the TV route
/// focus grab apply. D-pad focus is trapped inside
/// ([TraversalEdgeBehavior.stop]); pressing back closes the modal and returns
/// focus to [returnFocus] (the summary card that opened it).
///
/// With [collection] its content is the titles of an open collection, which can
/// be selected in it. [selecting] starts that right away. It closes once the
/// last title went, and [emptyFocus] gets the focus when [returnFocus] went
/// too.
abstract final class SpotlightSectionModal {
  static Future<T?> show<T>(
    BuildContext context, {
    required String title,
    required List<SpotlightModalSection> sections,
    IconData? icon,
    FocusNode? returnFocus,
    Listenable? refreshOn,
    SpotlightModalContent Function()? refresh,
    VoidCallback? onNearEnd,
    DetailSelection? collection,
    bool selecting = false,
    FocusNode? emptyFocus,
  }) {
    FocusManager.instance.primaryFocus?.unfocus();
    collection?.inWindow = true;
    final future = showGeneralDialog<T>(
      context: context,
      barrierDismissible: true,
      barrierLabel: title,
      barrierColor: AppColorScheme.scrim.withValues(alpha: 0.54),
      transitionDuration: const Duration(milliseconds: 200),
      pageBuilder: (_, anim, _) => _SpotlightModalShell(
        title: title,
        icon: icon,
        sections: sections,
        refreshOn: refreshOn,
        refresh: refresh,
        onNearEnd: onNearEnd,
        collection: collection,
        selecting: selecting,
      ),
      transitionBuilder: (context, anim, secondAnim, child) {
        final scale = Tween<double>(begin: 0.96, end: 1.0).animate(
          CurvedAnimation(parent: anim, curve: Curves.easeOutCubic),
        );
        return FadeTransition(
          opacity: anim,
          child: ScaleTransition(scale: scale, child: child),
        );
      },
    );
    return future.whenComplete(() {
      if (collection != null) {
        collection.selection.stop();
        collection.inWindow = false;
      }
      // A node keeps its context when another widget took its place.
      final gone =
          returnFocus?.parent == null || returnFocus?.context?.mounted != true;
      (gone && !PlatformDetection.useMobileUi
              ? emptyFocus ?? returnFocus
              : returnFocus)
          ?.requestFocus();
    });
  }
}

class _SpotlightModalShell extends StatefulWidget {
  final String title;
  final IconData? icon;
  final List<SpotlightModalSection> sections;

  /// Notifies, while the modal is open, that [refresh] may return new content.
  final Listenable? refreshOn;
  final SpotlightModalContent Function()? refresh;

  /// Called as the viewer nears the bottom, for content that pages.
  final VoidCallback? onNearEnd;

  /// Selecting among the titles, when those are the content.
  final DetailSelection? collection;
  final bool selecting;

  const _SpotlightModalShell({
    required this.title,
    required this.icon,
    required this.sections,
    this.refreshOn,
    this.refresh,
    this.onNearEnd,
    this.collection,
    this.selecting = false,
  });

  @override
  State<_SpotlightModalShell> createState() => _SpotlightModalShellState();
}

class _SpotlightModalShellState extends State<_SpotlightModalShell>
    with CollectionPage<_SpotlightModalShell>, RouteAware {
  final _trapScope = FocusScopeNode(
    debugLabel: 'SpotlightModalTrap',
    traversalEdgeBehavior: TraversalEdgeBehavior.stop,
  );
  final _firstCellFocusNode = FocusNode(debugLabel: 'SpotlightModalFirstCell');
  final _scrollController = ScrollController();

  /// The button that starts selecting, where a remote gets with Up from the top
  /// row.
  final _selectFocusNode = FocusNode(debugLabel: 'SpotlightModalSelect');
  bool _dismissed = false;

  late String _title = widget.title;
  late IconData? _icon = widget.icon;
  late List<SpotlightModalSection> _sections = widget.sections;
  final Map<String, bool> _expandedSections = {};

  String _sectionKey(SpotlightModalSection section, int index) =>
      section.id ?? section.title ?? '$index';

  bool _isSectionExpanded(SpotlightModalSection section, int index) {
    if (!section.collapsible) return true;
    final key = _sectionKey(section, index);
    return _expandedSections[key] ?? section.initiallyExpanded;
  }

  void _toggleSection(SpotlightModalSection section, int index) {
    final key = _sectionKey(section, index);
    final current = _isSectionExpanded(section, index);
    setState(() {
      _expandedSections[key] = !current;
    });
  }

  ItemDetailViewModel? get _titles => widget.collection?.source.vm;

  // Only a card of the collection asks for it.
  @override
  ItemDetailViewModel get pageViewModel => _titles!;

  @override
  ScrollController get pageScroll => _scrollController;

  @override
  DetailSelection? get pageSelection => widget.collection;

  /// Up from the top row goes to the button that starts selecting while the bar
  /// isn't in its place.
  @override
  bool cardKeyToBar(KeyEvent event, {required int row}) {
    if (super.cardKeyToBar(event, row: row)) return true;
    if (row != 0 ||
        !event.isActionable ||
        !event.logicalKey.isUpKey ||
        _selectFocusNode.context?.mounted != true) {
      return false;
    }
    _selectFocusNode.requestFocus();
    return true;
  }

  void _onSelectionChanged() {
    if (!mounted) return;
    setState(() {});
    _afterTitlesChanged();
  }

  /// Starts from the button, which the bar takes the place of along with the
  /// focus.
  void _startSelecting() {
    final focused = _selectFocusNode.hasFocus;
    widget.collection!.selection.start();
    if (!focused) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) widget.collection!.focusBar();
    });
  }

  /// Something over the window closed, which can have changed its titles.
  @override
  void didPopNext() {
    final titles = _titles;
    if (titles == null) return;
    unawaited(titles.syncUserDataIfStale());
    unawaited(titles.syncCollectionIfChanged());
    _afterTitlesChanged();
  }

  /// Closes the window once the last title is gone, unless one can still come
  /// back. A few titles may not make it scroll, so what still has to load is
  /// asked for here.
  void _afterTitlesChanged() {
    final collection = widget.collection;
    if (collection == null) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _dismissed) return;
      final titles = collection.source.vm;
      if (_sections.isNotEmpty) {
        if (titles.collectionPagesPending) _onScroll();
        return;
      }
      if (!collection.source.ready ||
          collection.selection.busy ||
          titles.collectionLoadingMore ||
          titles.removingFromCollection ||
          ModalRoute.of(context)?.isCurrent != true) {
        return;
      }
      collection.selection.stop();
      _dismiss(fromKeyEvent: false);
    });
  }

  /// Takes the latest content whenever the host notifies. Every cell carries
  /// a stable key, so a rebuild reuses the elements already on screen rather
  /// than moving focus around.
  void _onRefresh() {
    final refresh = widget.refresh;
    if (refresh == null || !mounted) return;
    final next = refresh();
    setState(() {
      _title = next.title;
      _icon = next.icon;
      _sections = next.sections;
    });
    _afterTitlesChanged();
  }

  /// Asks for the next page once the viewer is within a screenful of the
  /// bottom. The host ignores the call while a page is already in flight or
  /// when there's nothing left.
  void _onScroll() {
    final onNearEnd = widget.onNearEnd;
    if (onNearEnd == null || !_scrollController.hasClients) return;
    final position = _scrollController.position;
    if (position.pixels >= position.maxScrollExtent - position.viewportDimension) {
      onNearEnd();
    }
  }

  @override
  void initState() {
    super.initState();
    widget.refreshOn?.addListener(_onRefresh);
    if (widget.onNearEnd != null) _scrollController.addListener(_onScroll);
    widget.collection?.selection.addListener(_onSelectionChanged);
    _afterTitlesChanged();
    if (widget.selecting) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) widget.collection?.selection.start();
      });
    }
    if (PlatformDetection.isTV) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted || _firstCellFocusNode.hasFocus || focusLastCard()) return;
        if (_firstCellFocusNode.context?.mounted == true) {
          _firstCellFocusNode.requestFocus();
        } else {
          // A section that manages its own focus nodes, like a track list,
          // never attached the handed-in node. Land on the first traversable
          // cell instead so the remote is never stranded.
          _trapScope.nextFocus();
        }
      });
    }
  }

  @override
  void dispose() {
    widget.refreshOn?.removeListener(_onRefresh);
    widget.collection?.selection.removeListener(_onSelectionChanged);
    _scrollController.removeListener(_onScroll);
    _trapScope.dispose();
    _firstCellFocusNode.dispose();
    _selectFocusNode.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  /// Ends the selection when there is one, and otherwise closes the modal
  /// exactly once. [fromKeyEvent] marks it for [DialogBackSuppressor] so
  /// Android's follow-up popRoute is swallowed instead of popping what is
  /// underneath.
  void _dismiss({required bool fromKeyEvent}) {
    if (_dismissed || !mounted) return;
    if (fromKeyEvent) {
      DialogBackSuppressor.markDismissed();
    }
    if (selecting) {
      widget.collection!.selection.close();
      return;
    }
    _dismissed = true;
    Navigator.of(context, rootNavigator: true).pop();
  }

  Widget _sectionHeader(
    BuildContext context,
    TextTheme textTheme,
    SpotlightModalSection section,
    String title,
    int index,
    bool isExpanded,
  ) {
    final count = section.count;
    final row = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (section.collapsible) ...[
          AdaptiveIcon(
            isExpanded ? Icons.expand_more : Icons.chevron_right,
            size: 20,
            color: AppColorScheme.onSurface.withValues(alpha: 0.7),
          ),
          const SizedBox(width: 6),
        ],
        Flexible(
          child: Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: AppColorScheme.onSurface,
            ),
          ),
        ),
        if (count != null) ...[
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.08),
              borderRadius: AppRadius.circular(999),
            ),
            child: Text(
              '$count',
              style: textTheme.labelMedium?.copyWith(
                color: AppColorScheme.onSurface.withValues(alpha: 0.7),
              ),
            ),
          ),
        ],
        if (section.headerActionBuilder != null) ...[
          const SizedBox(width: 14),
          section.headerActionBuilder!(context),
        ],
      ],
    );

    if (!section.collapsible) {
      return row;
    }

    return FocusableWrapper(
      onSelect: () => _toggleSection(section, index),
      borderRadius: 8,
      disableScale: true,
      useBackgroundFocus: true,
      autoScroll: true,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
        child: row,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final compact = PlatformDetection.useMobileUi || size.width < 600;
    final glass = AppColorScheme.isGlass;
    final textTheme = Theme.of(context).textTheme;

    int? firstFocusableIndex;
    for (var i = 0; i < _sections.length; i++) {
      if (_sections[i].focusable && _isSectionExpanded(_sections[i], i)) {
        firstFocusableIndex = i;
        break;
      }
    }

    final scrollView = SingleChildScrollView(
      controller: _scrollController,
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (var i = 0; i < _sections.length; i++) ...[
            if (i > 0)
              SizedBox(
                height: _sections[i - 1].collapsible &&
                        !_isSectionExpanded(_sections[i - 1], i - 1)
                    ? 8
                    : 24,
              ),
            if (_sections[i].title case final title?)
              Padding(
                padding: EdgeInsets.only(
                  bottom: _isSectionExpanded(_sections[i], i) ? 10 : 0,
                ),
                child: _sectionHeader(
                  context,
                  textTheme,
                  _sections[i],
                  title,
                  i,
                  _isSectionExpanded(_sections[i], i),
                ),
              ),
            if (_isSectionExpanded(_sections[i], i))
              _sections[i].builder(
                context,
                i == firstFocusableIndex ? _firstCellFocusNode : null,
              ),
          ],
        ],
      ),
    );
    // Mouse users get a scrollbar; TV scrolls by focus and phones by touch.
    final showScrollbar = !PlatformDetection.isTV && !compact;

    final onSelectItems = widget.collection?.onSelectItems;
    final header = Padding(
      padding: const EdgeInsets.fromLTRB(24, 20, 12, 12),
      child: Row(
        children: [
          if (_icon != null)
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: AdaptiveIcon(
                _icon!,
                size: 22,
                color: AppColorScheme.onSurface.withValues(alpha: 0.8),
              ),
            ),
          Expanded(
            child: Text(
              _title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
                color: AppColorScheme.onSurface,
              ),
            ),
          ),
          if (onSelectItems != null)
            _keysDownToCards(
              FocusableToolbarButton(
                icon: Icons.checklist,
                tooltip: AppLocalizations.of(context).savedMediaSelectItems,
                focusNode: _selectFocusNode,
                onTap: _startSelecting,
              ),
            ),
          if (!PlatformDetection.isTV)
            IconButton(
              tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
              icon: const AdaptiveIcon(Icons.close),
              onPressed: () => _dismiss(fromKeyEvent: false),
            ),
        ],
      ),
    );

    final body = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        onSelectItems == null ? header : _headerOrBar(header, compact),
        Container(height: 1, color: Colors.white.withValues(alpha: 0.08)),
        Expanded(
          child: showScrollbar
              ? Scrollbar(controller: _scrollController, child: scrollView)
              : scrollView,
        ),
      ],
    );

    final radius = AppRadius.circular(compact ? 0 : 20);
    final clippedBody = ClipRRect(
      borderRadius: radius,
      child: body,
    );

    final borderDecoration = compact
        ? null
        : BoxDecoration(
            borderRadius: radius,
            border: Border.fromBorderSide(
              ThemeRegistry.active.borders.chipBorder,
            ),
          );

    final decorated = glass
        ? GlassSurface(
            cornerRadius: compact ? 0 : 20,
            reinforced: true,
            fallbackColor: Colors.transparent,
            child: Container(
              foregroundDecoration: borderDecoration,
              child: clippedBody,
            ),
          )
        : Container(
            decoration: BoxDecoration(
              color: AppColorScheme.surface.withValues(
                alpha: compact ? 0.98 : 0.94,
              ),
              borderRadius: radius,
            ),
            foregroundDecoration: borderDecoration,
            child: clippedBody,
          );

    final panel = compact
        ? SizedBox.expand(child: SafeArea(child: decorated))
        : Center(
            child: SizedBox(
              width: (size.width * 0.82).clamp(0.0, 1100.0),
              height: size.height * 0.85,
              child: decorated,
            ),
          );

    return FocusScope(
      node: _trapScope,
      // On the scope itself, which has the focus once a card left with it.
      onKeyEvent: (node, event) {
        if (!event.isActionable) return KeyEventResult.ignored;
        if (event.logicalKey.isBackKey) {
          // One that is held ends the selection and leaves the window open.
          if (event is KeyDownEvent) _dismiss(fromKeyEvent: true);
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      },
      child: PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, _) {
          if (didPop) return;
          _dismiss(fromKeyEvent: false);
        },
        child: widget.collection == null
            ? Material(type: MaterialType.transparency, child: panel)
            : _selectingFrame(panel),
      ),
    );
  }

  /// Down from the button goes back to the card a remote came from.
  Widget _keysDownToCards(Widget button) => Focus(
    canRequestFocus: false,
    skipTraversal: true,
    onKeyEvent: (_, event) =>
        event.isActionable && event.logicalKey.isDownKey && focusLastCard()
        ? KeyEventResult.handled
        : KeyEventResult.ignored,
    child: button,
  );

  /// The selection bar takes the place of the header, which keeps its height,
  /// so the titles stay where they are. Its X is then the only one in sight,
  /// and ends the selection.
  Widget _headerOrBar(Widget header, bool compact) {
    final collection = widget.collection!;
    // The bar's key is for one window, and this one can still be fading out
    // when the next opens.
    final selecting =
        this.selecting && ModalRoute.of(context)?.isActive != false;
    return ConstrainedBox(
      constraints: BoxConstraints(
        minHeight: LibrarySelectionBar.heightFor(compact: compact),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          ExcludeFocus(
            excluding: selecting,
            child: Visibility.maintain(visible: !selecting, child: header),
          ),
          if (selecting)
            LibrarySelectionBar(
              key: collection.barKey,
              selection: collection.selection,
              compact: compact,
              gutter: compact ? 8 : 24,
              namesOnTv: false,
              onLeaveUp: leaveBarUp,
              onLeaveDown: focusLastCard,
              onLeaveLeft: null,
              onItemChanged: _onRefresh,
            ),
        ],
      ),
    );
  }

  /// Back and Ctrl+A for the selection, and a Scaffold for its messages, as the
  /// page underneath shows them behind the window. That one takes the taps
  /// beside [panel] from the barrier.
  Widget _selectingFrame(Widget panel) => RouteListener(
    listener: this,
    child: Builder(
      builder: (context) => LibrarySelectionScope(
        selection: widget.collection!.selection,
        onSelectAll: () => unawaited(
          changeWholeList(context, widget.collection!.selection.selectAll),
        ),
        child: Scaffold(
          backgroundColor: Colors.transparent,
          resizeToAvoidBottomInset: false,
          body: Stack(
            fit: StackFit.expand,
            children: [
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                excludeFromSemantics: true,
                onTap: () => _dismiss(fromKeyEvent: false),
              ),
              panel,
            ],
          ),
        ),
      ),
    ),
  );
}
