import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../l10n/app_localizations.dart';
import '../../../util/platform_detection.dart';
import '../../widgets/focus/focus_theme.dart';
import '../../widgets/focus/focusable_button.dart';
import '../../widgets/focus/focusable_wrapper.dart';

/// The person's last searches, which fill the search page until they type.
class RecentSearchesList extends StatefulWidget {
  final List<String> searches;
  final ValueChanged<String> onPick;
  final ValueChanged<String> onRemove;
  final VoidCallback onClear;

  /// Up from the first search.
  final VoidCallback onExitUp;

  /// Left from any search, right in a right-to-left language. Returns whether
  /// something took focus.
  final bool Function() onExitLeft;

  const RecentSearchesList({
    super.key,
    required this.searches,
    required this.onPick,
    required this.onRemove,
    required this.onClear,
    required this.onExitUp,
    required this.onExitLeft,
  });

  @override
  State<RecentSearchesList> createState() => RecentSearchesListState();
}

class RecentSearchesListState extends State<RecentSearchesList> {
  // By position, so removing a search leaves focus on the one that moves up
  // into its place.
  final _searchNodes = <FocusNode>[];
  final _removeNodes = <FocusNode>[];
  final _clearNode = FocusNode(debugLabel: 'recent_searches_clear');
  final _scroll = ScrollController();

  @override
  void initState() {
    super.initState();
    _addNodes();
  }

  @override
  void didUpdateWidget(RecentSearchesList oldWidget) {
    super.didUpdateWidget(oldWidget);
    _addNodes();
    final last = widget.searches.length - 1;
    if (last < 0) return;
    for (var i = last + 1; i < _searchNodes.length; i++) {
      // The last search was the one removed.
      if (_removeNodes[i].hasFocus) _removeNodes[last].requestFocus();
    }
  }

  void _addNodes() {
    while (_searchNodes.length < widget.searches.length) {
      final i = _searchNodes.length;
      _searchNodes.add(FocusNode(debugLabel: 'recent_search_$i'));
      _removeNodes.add(FocusNode(debugLabel: 'recent_search_remove_$i'));
    }
  }

  @override
  void dispose() {
    for (final node in [..._searchNodes, ..._removeNodes, _clearNode]) {
      node.dispose();
    }
    _scroll.dispose();
    super.dispose();
  }

  bool focusFirst() {
    if (widget.searches.isEmpty) return false;
    if (_scroll.hasClients && _scroll.offset > 0) {
      // Scrolled away, the first search may not be built to take focus yet.
      _scroll.jumpTo(0);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _searchNodes.first.requestFocus();
      });
    } else {
      _searchNodes.first.requestFocus();
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isTV = PlatformDetection.isTV;
    final fontSize = isTV ? 20.0 : 16.0;
    final count = widget.searches.length;
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        // The search field's own width, so the list lines up under it.
        constraints: BoxConstraints(maxWidth: isTV ? 820 : 640),
        child: ListView(
          controller: _scroll,
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 32),
          keyboardDismissBehavior: PlatformDetection.isMobile
              ? ScrollViewKeyboardDismissBehavior.onDrag
              : ScrollViewKeyboardDismissBehavior.manual,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
              child: Semantics(
                header: true,
                child: Text(
                  l10n.recentSearches,
                  style: TextStyle(
                    color: AppColorScheme.onSurface,
                    fontSize: fontSize + 2,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            for (var i = 0; i < count; i++) _row(l10n, i, count, fontSize, isRtl),
            const SizedBox(height: 8),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: FocusableButton(
                focusNode: _clearNode,
                autoScroll: true,
                onPressed: widget.onClear,
                onNavigateUp: _searchNodes[count - 1].requestFocus,
                onNavigateDown: () {},
                onNavigateLeft: isRtl ? () {} : widget.onExitLeft,
                onNavigateRight: isRtl ? widget.onExitLeft : () {},
                child: Builder(
                  builder: (context) => Text(
                    l10n.clearAll,
                    style: TextStyle(
                      color: _foreground(context, 0.7),
                      fontSize: fontSize,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _row(
    AppLocalizations l10n,
    int i,
    int count,
    double fontSize,
    bool isRtl,
  ) {
    final query = widget.searches[i];
    VoidCallback up(List<FocusNode> column) =>
        i == 0 ? widget.onExitUp : column[i - 1].requestFocus;
    VoidCallback down(List<FocusNode> column) => i == count - 1
        ? _clearNode.requestFocus
        : column[i + 1].requestFocus;

    return Row(
      children: [
        Expanded(
          child: FocusableButton(
            focusNode: _searchNodes[i],
            autoScroll: true,
            onPressed: () => widget.onPick(query),
            onNavigateUp: up(_searchNodes),
            onNavigateDown: down(_searchNodes),
            onNavigateLeft: isRtl
                ? _removeNodes[i].requestFocus
                : widget.onExitLeft,
            onNavigateRight: isRtl
                ? widget.onExitLeft
                : _removeNodes[i].requestFocus,
            child: Builder(
              builder: (context) => Row(
                children: [
                  Icon(
                    Icons.history,
                    color: _foreground(context, 0.6),
                    size: fontSize + 6,
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Text(
                      query,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: _foreground(context, 1),
                        fontSize: fontSize,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        Tooltip(
          message: l10n.removeRecentSearch(query),
          excludeFromSemantics: true,
          child: FocusableButton(
            focusNode: _removeNodes[i],
            autoScroll: true,
            padding: const EdgeInsets.all(12),
            semanticLabel: l10n.removeRecentSearch(query),
            onPressed: () => widget.onRemove(query),
            onNavigateUp: up(_removeNodes),
            onNavigateDown: down(_removeNodes),
            onNavigateLeft: isRtl ? () {} : _searchNodes[i].requestFocus,
            onNavigateRight: isRtl ? _searchNodes[i].requestFocus : () {},
            child: Builder(
              builder: (context) => Icon(
                Icons.close,
                color: _foreground(context, 0.6),
                size: fontSize + 4,
              ),
            ),
          ),
        ),
      ],
    );
  }

  /// Text and icons flip with the solid fill a focused button gets.
  static Color _foreground(BuildContext context, double alpha) =>
      FocusableWrapper.isHighlighted(context)
      ? FocusTheme.solidFocusForeground
      : AppColorScheme.onSurface.withValues(alpha: alpha);
}
