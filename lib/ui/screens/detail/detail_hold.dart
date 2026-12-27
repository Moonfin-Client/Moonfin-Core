import 'package:flutter/widgets.dart';

/// Tells the styles under it whether the page should still hold back its
/// text: while it's drawn from the card that opened it, and until the late
/// details like the ratings have come in.
class DetailHoldScope extends InheritedWidget {
  final bool held;

  const DetailHoldScope({super.key, required this.held, required super.child});

  @override
  bool updateShouldNotify(DetailHoldScope oldWidget) => held != oldWidget.held;
}

/// A card doesn't carry the overview and the rest of the full item's text, and
/// the ratings and badges land a moment after that, so a page drawn as each
/// one arrives keeps shifting. This hides what it wraps until the page is
/// complete, then fades it in once. The widgets underneath stay the same, so
/// letting go of the hold keeps focus and state.
class DetailHold extends StatelessWidget {
  final Widget child;

  const DetailHold({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<DetailHoldScope>();
    if (scope == null) return child;
    return AnimatedOpacity(
      opacity: scope.held ? 0 : 1,
      duration: const Duration(milliseconds: 200),
      child: child,
    );
  }
}
