import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../../../data/models/aggregated_item.dart';
import '../../../util/platform_detection.dart';
import 'library_selection.dart';
import 'library_selection_bar.dart';

/// What a card does when its page can be selected from, the same on every
/// page. [index] is as in [LibrarySelection.toggle].
extension SelectableCards on LibrarySelection {
  /// Takes a tap on a card that selects rather than opens it.
  bool tapSelects(AggregatedItem item, [int? index]) {
    if (!isSelectableItem(item)) return false;
    if (active) {
      PlatformDetection.useDesktopUi && HardwareKeyboard.instance.isShiftPressed
          ? selectThrough(item, index)
          : toggle(item, index);
      return true;
    }
    if (!canStart ||
        !PlatformDetection.useDesktopUi ||
        !selectionModifierPressed) {
      return false;
    }
    start(item, index);
    return true;
  }

  /// The secondary click, a held OK and the menu key. The menu stays shut in
  /// selection mode, where a phone selects instead. Otherwise [open] shows it,
  /// with what its Select does, or null to leave Select out.
  void onCardMenu(
    AggregatedItem item, {
    int? index,
    required void Function(VoidCallback? onStartSelecting) open,
  }) {
    final selectable = isSelectableItem(item);
    if (selectable && active) {
      if (PlatformDetection.useMobileUi) toggle(item, index);
      return;
    }
    open(
      selectable && canStart && !PlatformDetection.useMobileUi
          ? () => start(item, index)
          : null,
    );
  }

  /// On phones and tablets a finger's long press selects rather than opening
  /// the menu, which moves to the bar.
  VoidCallback? onCardTouchLongPress(AggregatedItem item, [int? index]) {
    if (!PlatformDetection.useMobileUi || !canStart || !isSelectableItem(item)) {
      return null;
    }
    return () {
      HapticFeedback.mediumImpact();
      active ? toggle(item, index) : start(item, index);
    };
  }

  /// The mark for the card's image, null outside selection mode. [radius] is
  /// for a card with corners of its own.
  Widget? cardMark(AggregatedItem item, {BorderRadius? radius}) =>
      active && isSelectableItem(item)
      ? LibrarySelectionMark(selected: contains(item), radius: radius)
      : null;
}
