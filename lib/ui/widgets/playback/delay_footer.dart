import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../l10n/app_localizations.dart';
import '../adaptive/sf_symbol.dart';

class DelayFooter extends StatefulWidget {
  const DelayFooter({
    super.key,
    required this.initialDelay,
    required this.label,
    this.minDelay,
    this.maxDelay,
    required this.onDelayChanged,
    required this.formatDelay,
    this.fineStep = 0.01,
    this.coarseStep = 0.1,
    this.resetDelay = 0.0,
  });

  final double initialDelay;
  final String label;
  final double? minDelay;
  final double? maxDelay;
  final void Function(double delay) onDelayChanged;
  final String Function(double seconds) formatDelay;

  /// The small step, in seconds, for dialing in a delay precisely. Lip sync
  /// is noticeable well below 100 ms, so the coarse step alone can't land on
  /// the right value.
  final double fineStep;

  /// The large step, in seconds, for covering a big offset quickly.
  final double coarseStep;

  /// The value Reset returns to. The saved default when there is one, so
  /// Reset undoes this playback's adjustment rather than the saved delay.
  final double resetDelay;

  @override
  State<DelayFooter> createState() => _DelayFooterState();
}

class _DelayFooterState extends State<DelayFooter> {
  late double _delay;

  @override
  void initState() {
    super.initState();
    _delay = widget.initialDelay;
  }

  void _adjust(double delta) {
    // Snapped to whole milliseconds, so repeated steps don't drift on
    // floating point error.
    var next = ((_delay + delta) * 1000).roundToDouble() / 1000;
    final min = widget.minDelay;
    final max = widget.maxDelay;
    if (min != null && next < min) next = min;
    if (max != null && next > max) next = max;
    if (next == _delay) return;
    setState(() => _delay = next);
    widget.onDelayChanged(next);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 4),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  widget.label,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: AppTypography.fontSizeSm,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                widget.formatDelay(_delay),
                style: TextStyle(
                  color: AppColorScheme.accent,
                  fontSize: AppTypography.fontSizeSm,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _stepButton(
                l10n,
                -widget.coarseStep,
                Icons.remove_circle_outline,
              ),
              _stepButton(l10n, -widget.fineStep, Icons.remove),
              const Spacer(),
              OutlinedButton(
                autofocus: true,
                onPressed: () {
                  setState(() => _delay = widget.resetDelay);
                  widget.onDelayChanged(widget.resetDelay);
                },
                style: OutlinedButton.styleFrom(
                  side: ThemeRegistry.active.borders.chipBorder,
                ),
                child: Text(
                  l10n.reset,
                  style: const TextStyle(color: Colors.white),
                ),
              ),
              const Spacer(),
              _stepButton(l10n, widget.fineStep, Icons.add),
              _stepButton(
                l10n,
                widget.coarseStep,
                Icons.add_circle_outline,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _stepButton(AppLocalizations l10n, double delta, IconData icon) {
    final ms = (delta.abs() * 1000).round();
    final label = delta < 0 ? l10n.delayMinusMs(ms) : l10n.delayPlusMs(ms);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          onPressed: () => _adjust(delta),
          icon: AdaptiveIcon(icon, color: Colors.white, size: 28),
          tooltip: label,
        ),
        Text(
          label,
          style: const TextStyle(
            color: Colors.white54,
            fontSize: AppTypography.fontSizeXs,
          ),
        ),
      ],
    );
  }
}
