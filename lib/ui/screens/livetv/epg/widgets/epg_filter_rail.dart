import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../../widgets/adaptive/adaptive_glass.dart';
import '../../../../widgets/focus/focus_theme.dart';
import '../../../../widgets/focus/focusable_wrapper.dart';

/// Horizontal genre filter rail. Focusable pill chips (full d-pad on every
/// platform); on Apple the chips sit inside a frosted segmented-style container
/// with a light selected capsule, on Material they are standalone accent pills.
/// The rail scrolls horizontally so the list can grow past the available width,
/// scrolling the focused chip into view and fading whichever edge is clipped.
class EpgFilterRail extends StatefulWidget {
  final List<String> labels;
  final int selectedIndex;
  final ValueChanged<int> onSelect;
  final bool apple;
  final bool tallerChips;
  final FocusNode Function(int index) focusNodeFor;
  final VoidCallback? onNavigate;
  final VoidCallback? onNavigateDown;
  final VoidCallback? onNavigateEnd;

  const EpgFilterRail({
    super.key,
    required this.labels,
    required this.selectedIndex,
    required this.onSelect,
    required this.apple,
    required this.focusNodeFor,
    this.onNavigate,
    this.onNavigateDown,
    this.onNavigateEnd,
    this.tallerChips = false,
  });

  @override
  State<EpgFilterRail> createState() => _EpgFilterRailState();
}

class _EpgFilterRailState extends State<EpgFilterRail> {
  final ScrollController _scrollController = ScrollController();
  final Map<FocusNode, GlobalKey> _chipKeys = {};
  final Map<FocusNode, VoidCallback> _focusListeners = {};
  bool _clippedStart = false;
  bool _clippedEnd = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_updateClippedEdges);
    _attachFocusListeners();
    WidgetsBinding.instance.addPostFrameCallback((_) => _updateClippedEdges());
  }

  @override
  void didUpdateWidget(EpgFilterRail oldWidget) {
    super.didUpdateWidget(oldWidget);
    final focused = FocusManager.instance.primaryFocus;
    final selectedIndex = widget.selectedIndex;
    final selectedNode = selectedIndex >= 0 && selectedIndex < widget.labels.length
        ? widget.focusNodeFor(selectedIndex)
        : null;
    final nodesChanged = !listEquals(oldWidget.labels, widget.labels) ||
        _focusListeners.keys.indexed.any(
          (entry) => entry.$2 != widget.focusNodeFor(entry.$1),
        );
    if (nodesChanged) {
      final hadFocus = _focusListeners.containsKey(focused);
      _detachFocusListeners();
      _attachFocusListeners();
      _chipKeys.removeWhere((node, _) => !_focusListeners.containsKey(node));
      if (hadFocus &&
          !_focusListeners.containsKey(focused) &&
          focused!.enclosingScope?.focusedChild == focused &&
          selectedNode != null &&
          ModalRoute.isCurrentOf(context) != false) {
        // Set the replacement before detachment falls back to an older control.
        // A newly inserted chip receives the request when it attaches.
        selectedNode.requestFocus();
      }
    }
    if (nodesChanged || oldWidget.selectedIndex != selectedIndex) {
      final chipToReveal = _focusListeners.containsKey(focused) ? focused : selectedNode;
      if (chipToReveal != null) _revealChip(chipToReveal);
    }
    WidgetsBinding.instance.addPostFrameCallback((_) => _updateClippedEdges());
  }

  @override
  void dispose() {
    _detachFocusListeners();
    _scrollController.dispose();
    super.dispose();
  }

  void _attachFocusListeners() {
    for (var i = 0; i < widget.labels.length; i++) {
      final node = widget.focusNodeFor(i);
      void listener() {
        if (node.hasFocus) _revealChip(node);
      }

      node.addListener(listener);
      _focusListeners[node] = listener;
    }
  }

  void _detachFocusListeners() {
    for (final entry in _focusListeners.entries) {
      entry.key.removeListener(entry.value);
    }
    _focusListeners.clear();
  }

  GlobalKey _chipKey(int index) =>
      _chipKeys.putIfAbsent(widget.focusNodeFor(index), () => GlobalKey());

  // Scroll after the frame: focus can change mid-build, and scrolling then
  // would fire during layout.
  void _revealChip(FocusNode node) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final chipContext = _chipKeys[node]?.currentContext;
      if (chipContext == null) return;
      Scrollable.ensureVisible(
        chipContext,
        alignment: 0.5,
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
      );
    });
  }

  void _updateClippedEdges() {
    if (!mounted || !_scrollController.hasClients) return;
    final position = _scrollController.position;
    final start = position.pixels > position.minScrollExtent + 1;
    final end = position.pixels < position.maxScrollExtent - 1;
    if (start != _clippedStart || end != _clippedEnd) {
      setState(() {
        _clippedStart = start;
        _clippedEnd = end;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final rightStep = Directionality.of(context) == TextDirection.rtl ? -1 : 1;
    VoidCallback? focusChip(int index) {
      if (index < 0) return null;
      if (index >= widget.labels.length) return widget.onNavigateEnd;
      return () {
        widget.onNavigate?.call();
        widget.focusNodeFor(index).requestFocus();
      };
    }
    final row = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < widget.labels.length; i++)
          Padding(
            key: _chipKey(i),
            padding: EdgeInsets.only(right: widget.apple ? 2 : 4),
            child: FocusableWrapper(
              focusNode: widget.focusNodeFor(i),
              disableScale: true,
              useBackgroundFocus: true,
              borderRadius: 14,
              onSelect: () => widget.onSelect(i),
              onNavigateLeft: focusChip(i - rightStep),
              onNavigateRight: focusChip(i + rightStep),
              onNavigateDown: widget.onNavigateDown == null ? null : () {
                widget.onNavigate?.call();
                widget.onNavigateDown!();
              },
              child: Builder(builder: (context) => _chip(context, i)),
            ),
          ),
      ],
    );

    final scroller = SingleChildScrollView(
      controller: _scrollController,
      scrollDirection: Axis.horizontal,
      child: widget.apple
          ? adaptiveGlass(
              context: context,
              cornerRadius: 15,
              blur: 14,
              fallbackColor: AppColorScheme.surface.withValues(alpha: 0.35),
              tint: Colors.white.withValues(alpha: 0.06),
              child: Padding(padding: const EdgeInsets.all(2), child: row),
            )
          : row,
    );

    // The mask stays in the tree in every state so toggling a fade doesn't
    // rebuild the scroll view and drop its offset.
    return ShaderMask(
      blendMode: BlendMode.dstIn,
      shaderCallback: (bounds) => LinearGradient(
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
        colors: [
          _clippedStart ? Colors.transparent : Colors.white,
          Colors.white,
          Colors.white,
          _clippedEnd ? Colors.transparent : Colors.white,
        ],
        stops: const [0.0, 0.06, 0.94, 1.0],
      ).createShader(Offset.zero & bounds.size),
      child: scroller,
    );
  }

  Widget _chip(BuildContext context, int i) {
    final selected = i == widget.selectedIndex;
    final highlighted = FocusableWrapper.isHighlighted(context);
    final textTheme = Theme.of(context).textTheme;
    final apple = widget.apple;
    final Color bg;
    final Color fg;
    if (highlighted) {
      // Clear so the wrapper's focus fill shows through.
      bg = Colors.transparent;
      fg = FocusTheme.solidFocusForeground;
    } else if (selected) {
      bg = apple ? const Color(0xFFF4F8FC) : AppColorScheme.accent;
      fg = const Color(0xFF10242E);
    } else {
      bg = apple
          ? Colors.transparent
          : AppColorScheme.surface.withValues(alpha: 0.55);
      fg = AppColorScheme.onSurface.withValues(alpha: 0.85);
    }
    // A constant-width border avoids layout shift: faint on Material's idle
    // pills, otherwise transparent.
    final borderColor = !apple && !selected && !highlighted
        ? AppColorScheme.onSurface.withValues(alpha: 0.12)
        : Colors.transparent;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: widget.tallerChips ? 6 : 5),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: AppRadius.circular(13),
        border: Border.all(color: borderColor, width: 2),
      ),
      child: Text(
        widget.labels[i],
        style: textTheme.labelLarge?.copyWith(
          color: fg,
          fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
        ),
      ),
    );
  }
}
