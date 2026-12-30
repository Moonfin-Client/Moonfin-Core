import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../util/focus/dpad_keys.dart';
import '../../../util/focus/input_mode_tracker.dart';
import '../../theme/focus_foreground.dart';
import '../sliding_pill_tabs.dart';

const _namePadding = 11.0;
const _nameGap = 2.0;
const _arrowSize = 28.0;
const _arrowGap = 6.0;

/// The names a row [room] wide shows whole from [first] on, moved along no
/// more than it takes to fit [show] and never past the last full row.
@visibleForTesting
({int first, int last}) categoriesInView(
  List<double> widths,
  double room, {
  required int first,
  int? show,
}) {
  int lastFrom(int start) {
    var end = start;
    var used = widths[start];
    while (end + 1 < widths.length &&
        used + _nameGap + widths[end + 1] <= room) {
      used += _nameGap + widths[++end];
    }
    return end;
  }

  final count = widths.length;
  var fullest = count - 1;
  while (fullest > 0 && lastFrom(fullest - 1) == count - 1) {
    fullest--;
  }
  var start = math.min(first, fullest);
  if (show != null) {
    start = math.min(start, show);
    while (lastFrom(start) < show) {
      start++;
    }
  }
  return (first: start, last: lastFrom(start));
}

/// The settings categories on one line, whole names only, between two round
/// arrows that stay put and dim when there's nothing more that way. The arrows
/// are for a pointer. A remote steps through the names and the row follows.
class SettingsCategoryRow extends StatefulWidget {
  static const height = 32.0;

  final List<String> labels;
  final int selectedIndex;
  final ValueChanged<int> onChanged;
  final FocusNode focusNode;

  /// Past the last name in reading order.
  final VoidCallback? onExitEnd;
  final void Function(bool isUp) onVerticalNavigation;

  const SettingsCategoryRow({
    super.key,
    required this.labels,
    required this.selectedIndex,
    required this.onChanged,
    required this.focusNode,
    required this.onVerticalNavigation,
    this.onExitEnd,
  });

  @override
  State<SettingsCategoryRow> createState() => _SettingsCategoryRowState();
}

class _SettingsCategoryRowState extends State<SettingsCategoryRow> {
  int _first = 0;

  /// Off once an arrow has moved the row, so it can leave the selected name
  /// behind until the next one is picked.
  bool _followsSelected = true;

  /// Runs ahead of the widget's index until the next frame, so quick presses
  /// on a slow TV each count.
  late int _keyIndex = widget.selectedIndex;

  @override
  void didUpdateWidget(covariant SettingsCategoryRow oldWidget) {
    super.didUpdateWidget(oldWidget);
    _keyIndex = widget.selectedIndex;
    if (oldWidget.selectedIndex != widget.selectedIndex ||
        !listEquals(oldWidget.labels, widget.labels)) {
      _followsSelected = true;
    }
  }

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
      return KeyEventResult.ignored;
    }
    final key = event.logicalKey;
    if (isActivateKey(event)) {
      widget.onVerticalNavigation(false);
      return KeyEventResult.handled;
    }
    if (key.isUpKey || key.isDownKey) {
      if (event is KeyDownEvent) widget.onVerticalNavigation(key.isUpKey);
      return KeyEventResult.handled;
    }
    if (!key.isLeftKey && !key.isRightKey) return KeyEventResult.ignored;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final next = _keyIndex + (key.isRightKey != rtl ? 1 : -1);
    if (next >= widget.labels.length) {
      // Holding the key stops at the end rather than running on past it.
      if (event is KeyDownEvent) widget.onExitEnd?.call();
    } else if (next >= 0) {
      _keyIndex = next;
      widget.onChanged(next);
    }
    return KeyEventResult.handled;
  }

  @override
  Widget build(BuildContext context) {
    final widths = [
      for (final label in widget.labels)
        pillTextWidth(context, label, SlidingPillTabs.labelStyle) +
            _namePadding * 2,
    ];
    return Focus(
      focusNode: widget.focusNode,
      onKeyEvent: _onKey,
      child: SizedBox(
        height: SettingsCategoryRow.height,
        child: LayoutBuilder(
          builder: (context, box) {
            final room = box.maxWidth - (_arrowSize + _arrowGap) * 2;
            final view = categoriesInView(
              widths,
              room,
              first: _first,
              show: _followsSelected ? widget.selectedIndex : null,
            );
            _first = view.first;
            void showFrom(int first) => setState(() {
              _first = first;
              _followsSelected = false;
            });
            final hasMore = view.last < widths.length - 1;
            return Row(
              children: [
                _Arrow(
                  forward: false,
                  onTap: view.first == 0
                      ? null
                      : () {
                          var first = view.first - 1;
                          while (first > 0 &&
                              categoriesInView(
                                    widths,
                                    room,
                                    first: first - 1,
                                  ).last >=
                                  view.first - 1) {
                            first--;
                          }
                          showFrom(first);
                        },
                ),
                const SizedBox(width: _arrowGap),
                Expanded(
                  child: ListenableBuilder(
                    listenable: widget.focusNode,
                    builder: (context, _) => Row(
                      spacing: _nameGap,
                      children: [
                        for (var i = view.first; i <= view.last; i++)
                          Flexible(
                            child: _Name(
                              label: widget.labels[i],
                              width: widths[i],
                              selected: i == widget.selectedIndex,
                              focused: InputModeTracker.showFocusVisuals(
                                context,
                                widget.focusNode.hasFocus,
                              ),
                              onTap: () => widget.onChanged(i),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: _arrowGap),
                _Arrow(
                  forward: true,
                  onTap: hasMore ? () => showFrom(view.last + 1) : null,
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _Name extends StatelessWidget {
  final String label;
  final double width;
  final bool selected;
  final bool focused;
  final VoidCallback onTap;

  const _Name({
    required this.label,
    required this.width,
    required this.selected,
    required this.focused,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    selected: selected,
    child: MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Container(
          width: width,
          height: SettingsCategoryRow.height,
          alignment: Alignment.center,
          decoration: selected
              ? BoxDecoration(
                  color: focused
                      ? AppColorScheme.buttonFocused
                      : AppColorScheme.buttonActive,
                  borderRadius: AppRadius.circular(999),
                )
              : null,
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: SlidingPillTabs.labelStyle.copyWith(
              color: !selected
                  ? AppColorScheme.onSurface.withValues(alpha: 0.78)
                  : focused
                  ? AppColorScheme.onButtonFocused
                  : inkOnButtonActive(),
            ),
          ),
        ),
      ),
    ),
  );
}

class _Arrow extends StatelessWidget {
  final bool forward;
  final VoidCallback? onTap;

  const _Arrow({required this.forward, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final onSurface = AppColorScheme.onSurface;
    return ExcludeSemantics(
      child: Material(
        color: onSurface.withValues(alpha: onTap == null ? 0.05 : 0.16),
        shape: const CircleBorder(),
        child: InkWell(
          onTap: onTap,
          canRequestFocus: false,
          customBorder: const CircleBorder(),
          child: SizedBox.square(
            dimension: _arrowSize,
            child: Icon(
              forward ? Icons.chevron_right : Icons.chevron_left,
              size: 20,
              color: onSurface.withValues(alpha: onTap == null ? 0.3 : 1),
            ),
          ),
        ),
      ),
    );
  }
}

/// The categories on a phone: plain names in a line that scrolls under the
/// finger, with the open one in the accent color.
class SettingsCategoryStrip extends StatefulWidget {
  final List<String> labels;
  final int selectedIndex;
  final ValueChanged<int> onChanged;

  const SettingsCategoryStrip({
    super.key,
    required this.labels,
    required this.selectedIndex,
    required this.onChanged,
  });

  @override
  State<SettingsCategoryStrip> createState() => _SettingsCategoryStripState();
}

class _SettingsCategoryStripState extends State<SettingsCategoryStrip> {
  final _selectedKey = GlobalKey();

  @override
  void didUpdateWidget(covariant SettingsCategoryStrip oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedIndex == widget.selectedIndex) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final selected = _selectedKey.currentContext;
      if (selected == null || !selected.mounted) return;
      Scrollable.ensureVisible(
        selected,
        alignment: 0.5,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
      );
    });
  }

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 44,
    child: SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        children: [
          for (final (i, label) in widget.labels.indexed)
            Semantics(
              key: i == widget.selectedIndex ? _selectedKey : null,
              selected: i == widget.selectedIndex,
              child: TextButton(
                onPressed: () => widget.onChanged(i),
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  minimumSize: const Size(44, 44),
                  foregroundColor: i == widget.selectedIndex
                      ? AppColorScheme.accent
                      : AppColorScheme.onSurface.withValues(alpha: 0.78),
                  textStyle: Theme.of(context).textTheme.labelLarge?.merge(
                    SlidingPillTabs.labelStyle.copyWith(fontSize: 14),
                  ),
                ),
                child: Text(label, maxLines: 1),
              ),
            ),
        ],
      ),
    ),
  );
}
