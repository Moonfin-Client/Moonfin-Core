import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../widgets/focus/focusable_button.dart';
import '../detail_buttons.dart';
import '../item_detail_screen.dart';

/// The audio, subtitle and version pickers as a row of chips, each showing
/// what it's set to. Select opens the same picker the button row would.
class StageTrackChips extends StatefulWidget {
  final List<DetailTrackChoice> choices;
  final FocusNode firstFocusNode;
  final ValueChanged<DetailButton> onOpen;
  final VoidCallback onNavigateUp;
  final VoidCallback onNavigateDown;

  /// Left off the first chip, back to the buttons beside the poster.
  final VoidCallback? onLeftEdge;

  /// Keeps the chips to one row, a share each at most, and leaves out their
  /// names, for a column too narrow for them to wrap.
  final bool shareRow;

  const StageTrackChips({
    super.key,
    required this.choices,
    required this.firstFocusNode,
    required this.onOpen,
    required this.onNavigateUp,
    required this.onNavigateDown,
    this.onLeftEdge,
    this.shareRow = false,
  });

  @override
  State<StageTrackChips> createState() => _StageTrackChipsState();
}

class _StageTrackChipsState extends State<StageTrackChips> {
  /// The chips after the first, which takes the page's node.
  final _rest = <FocusNode>[];

  FocusNode _node(int index) {
    if (index == 0) return widget.firstFocusNode;
    while (_rest.length < index) {
      _rest.add(FocusNode(debugLabel: 'stage-track-chip-${_rest.length + 1}'));
    }
    return _rest[index - 1];
  }

  @override
  void dispose() {
    for (final node in _rest) {
      node.dispose();
    }
    super.dispose();
  }

  /// Up and Down go through every line of chips that wrapped, to the chip
  /// nearest across, before they leave the row.
  void _move(int index, {required bool down}) {
    final from = _node(index).rect;
    double gap(Rect r) => down ? r.top - from.bottom : from.top - r.bottom;
    double across(Rect r) => (r.center.dx - from.center.dx).abs();
    FocusNode? best;
    for (var i = 0; i < widget.choices.length; i++) {
      final node = _node(i);
      if (i == index || node.context == null) continue;
      final r = node.rect;
      if (gap(r) < 0) continue;
      final b = best?.rect;
      if (b == null ||
          gap(r) < gap(b) - 1 ||
          (gap(r) <= gap(b) + 1 && across(r) < across(b))) {
        best = node;
      }
    }
    if (best != null) {
      best.requestFocus();
    } else if (down) {
      widget.onNavigateDown();
    } else {
      widget.onNavigateUp();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final muted = AppColorScheme.onBackground.withValues(alpha: 0.62);
    final shareRow = widget.shareRow;
    final choices = widget.choices;

    Widget chip(int index, DetailTrackChoice choice) => FocusableButton(
      focusNode: _node(index),
      onPressed: () => widget.onOpen(choice.kind),
      onNavigateUp: () => _move(index, down: false),
      onNavigateDown: () => _move(index, down: true),
      onNavigateLeft: index == 0 ? widget.onLeftEdge : null,
      borderRadius: 20,
      padding: EdgeInsets.zero,
      semanticLabel: '${choice.kind.label(l10n)}: ${choice.current}',
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
        decoration: BoxDecoration(
          color: AppColorScheme.onBackground.withValues(alpha: 0.06),
          borderRadius: AppRadius.circular(20),
          border: Border.all(
            color: AppColorScheme.onBackground.withValues(alpha: 0.22),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(choice.kind.icon, size: 18, color: muted),
            const SizedBox(width: 8),
            if (!shareRow) ...[
              Text(
                choice.kind.label(l10n),
                style: textTheme.bodySmall?.copyWith(color: muted),
              ),
              const SizedBox(width: 8),
            ],
            // Gives way on a screen too narrow for the whole name.
            Flexible(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 240),
                child: Text(
                  choice.current,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.bodyMedium?.copyWith(
                    color: AppColorScheme.onBackground,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );

    if (shareRow) {
      return Row(
        key: const ValueKey('stage-track-chips'),
        spacing: 8,
        children: [
          for (final (index, choice) in choices.indexed)
            Flexible(child: chip(index, choice)),
        ],
      );
    }
    return Wrap(
      key: const ValueKey('stage-track-chips'),
      spacing: 10,
      runSpacing: 10,
      children: [
        for (final (index, choice) in choices.indexed) chip(index, choice),
      ],
    );
  }
}
