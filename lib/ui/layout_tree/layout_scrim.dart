import 'package:flutter/widgets.dart';

import '../widgets/baked_gradient.dart';
import 'screen_layout.dart';

/// How a backdrop block darkens its art, as its `scrim` option names it.
enum LayoutScrim { flat, bottom, start, none }

/// The values a backdrop block's `scrim` option takes.
const layoutScrims = {'flat', 'bottom', 'start', 'none'};

/// The values a backdrop block's `position` option takes, the align names.
const layoutPositions = {
  'topStart',
  'top',
  'topEnd',
  'start',
  'center',
  'end',
  'bottomStart',
  'bottom',
  'bottomEnd',
};

/// The part of the art [block] keeps in view when it's cropped, or null when
/// it names none.
AlignmentDirectional? layoutPositionOf(LayoutBlock? block) =>
    layoutAlignments[block?.options['position']];

/// The scrim [block] asks for, or [fallback] when it names none.
LayoutScrim layoutScrimOf(LayoutBlock? block, LayoutScrim fallback) =>
    LayoutScrim.values.asNameMap()[block?.options['scrim']] ?? fallback;

/// [scrim] drawn in [color], which already carries its strength. The
/// gradients fade from [color] to clear, toward the top or the end side.
Widget scrimLayer(LayoutScrim scrim, Color color) {
  final clear = color.withValues(alpha: 0);
  return switch (scrim) {
    LayoutScrim.none => const SizedBox.expand(),
    LayoutScrim.flat => ColoredBox(color: color),
    LayoutScrim.bottom => BakedGradient(
      gradient: LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [clear, color],
        stops: const [0.2, 1],
      ),
    ),
    // Resolved to left or right so it bakes as a strip drawn only where it
    // isn't clear, rather than as a picture of the whole box.
    LayoutScrim.start => Builder(
      builder: (context) {
        final direction = Directionality.of(context);
        return BakedGradient(
          gradient: LinearGradient(
            begin: AlignmentDirectional.centerStart.resolve(direction),
            end: AlignmentDirectional.centerEnd.resolve(direction),
            colors: [color, clear],
            stops: const [0, 0.75],
          ),
        );
      },
    ),
  };
}
