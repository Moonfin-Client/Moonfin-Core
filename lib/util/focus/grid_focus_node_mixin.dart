import 'package:flutter/widgets.dart';

import '../../ui/widgets/focus/can_claim_initial_focus.dart';

/// Clears cached directional traversal history before moving focus directly so
/// subsequent arrow presses do not snap back to the pre-jump row on Flutter
/// versions that do not auto-invalidate scope data on manual focus requests.
void requestFocusClearingTraversalHistory(FocusNode node) {
  if (!node.canRequestFocus) return;
  final current = FocusManager.instance.primaryFocus;
  final currentScope = current?.nearestScope;
  final currentPolicy = current == null
      ? null
      : FocusTraversalGroup.maybeOfNode(current);
  if (currentScope != null) {
    currentPolicy?.invalidateScopeData(currentScope);
  }
  final targetScope = node.nearestScope;
  final targetPolicy = FocusTraversalGroup.maybeOfNode(node);
  if (targetScope != null &&
      (targetScope != currentScope || targetPolicy != currentPolicy)) {
    targetPolicy?.invalidateScopeData(targetScope);
  }
  node.requestFocus();
}

mixin GridFocusNodeMixin<T extends StatefulWidget> on State<T> {
  final Map<int, FocusNode> gridItemFocusNodes = {};
  final Map<int, VoidCallback> _gridItemListeners = {};
  int? lastFocusedGridIndex;
  int gridContentVersion = 0;
  int lastFocusedGridContentVersion = 0;

  FocusNode getGridItemFocusNode(int index, {String prefix = 'grid_item'}) {
    final existing = gridItemFocusNodes[index];
    if (existing != null) return existing;
    final node = FocusNode(debugLabel: '$prefix:$index');
    void listener() => trackGridItemFocus(index, node.hasFocus);
    node.addListener(listener);
    gridItemFocusNodes[index] = node;
    _gridItemListeners[index] = listener;
    return node;
  }

  void trackGridItemFocus(int index, bool hasFocus) {
    if (!hasFocus) return;
    lastFocusedGridIndex = index;
    lastFocusedGridContentVersion = gridContentVersion;
  }

  void cleanupGridFocusNodes(int currentCount) {
    final toRemove = gridItemFocusNodes.keys
        .where((i) => i >= currentCount)
        .toList(growable: false);
    for (final i in toRemove) {
      final node = gridItemFocusNodes.remove(i);
      final listener = _gridItemListeners.remove(i);
      if (node != null) {
        if (listener != null) node.removeListener(listener);
        node.dispose();
      }
    }
  }

  void disposeGridFocusNodes() {
    for (final entry in gridItemFocusNodes.entries) {
      final listener = _gridItemListeners[entry.key];
      if (listener != null) entry.value.removeListener(listener);
      entry.value.dispose();
    }
    gridItemFocusNodes.clear();
    _gridItemListeners.clear();
  }

  void restoreGridFocusIfNeeded() {
    if (lastFocusedGridContentVersion == gridContentVersion) return;
    final idx = lastFocusedGridIndex;
    if (idx == null) return;
    // The grid may have shrunk, so fall back to the last available row when the
    // remembered index no longer exists.
    var node = gridItemFocusNodes[idx];
    if (node == null && gridItemFocusNodes.isNotEmpty) {
      final maxIndex = gridItemFocusNodes.keys.reduce((a, b) => a > b ? a : b);
      node = gridItemFocusNodes[maxIndex];
    }
    // Asked from the card, as asking from here could rebuild the whole screen
    // whenever another one opens or closes on top.
    final card = node?.context;
    if (!canClaimInitialFocus(card != null && card.mounted ? card : context)) {
      return;
    }
    if (node != null && node.canRequestFocus) {
      requestFocusClearingTraversalHistory(node);
    }
    lastFocusedGridContentVersion = gridContentVersion;
  }
}
