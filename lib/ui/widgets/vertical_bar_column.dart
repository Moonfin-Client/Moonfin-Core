import 'package:flutter/widgets.dart';

const _capsule = Color(0x59000000);

/// Stacks buttons on a capsule down the status bar column, from the top of
/// [slot]. Goes directly in a [Stack] whose top left is the window's.
class VerticalBarColumn extends StatelessWidget {
  const VerticalBarColumn({
    super.key,
    required this.slot,
    required this.children,
  });

  final Rect slot;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: slot.center.dx,
      top: slot.top,
      child: FractionalTranslation(
        translation: const Offset(-0.5, 0),
        child: DecoratedBox(
          decoration: const ShapeDecoration(
            color: _capsule,
            shape: StadiumBorder(),
          ),
          child: Padding(
            padding: const EdgeInsets.all(4),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final (i, child) in children.indexed) ...[
                  if (i > 0) const SizedBox(height: 8),
                  child,
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
