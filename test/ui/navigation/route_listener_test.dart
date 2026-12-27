import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/ui/navigation/route_lifecycle_observer.dart';
import 'package:moonfin/ui/widgets/focus/can_claim_initial_focus.dart';

class _Screen extends StatefulWidget {
  const _Screen();

  @override
  State<_Screen> createState() => _ScreenState();
}

class _ScreenState extends State<_Screen> with RouteAware {
  final events = <String>[];
  int contentBuilds = 0;
  late BuildContext content;

  @override
  void didPushNext() => events.add('covered');

  @override
  void didPopNext() => events.add('back');

  @override
  Widget build(BuildContext context) => RouteListener(
    listener: this,
    child: Builder(
      builder: (context) {
        contentBuilds++;
        content = context;
        return const SizedBox.expand();
      },
    ),
  );
}

void main() {
  testWidgets('a screen hears of one on top of it without building again', (
    tester,
  ) async {
    final navigator = GlobalKey<NavigatorState>();
    await tester.pumpWidget(
      MaterialApp(
        navigatorKey: navigator,
        navigatorObservers: [routeLifecycleObserver],
        home: const _Screen(),
      ),
    );
    final screen = tester.state<_ScreenState>(find.byType(_Screen));
    expect(canClaimInitialFocus(screen.content), isTrue);

    navigator.currentState!.push(
      DialogRoute<void>(
        context: navigator.currentContext!,
        builder: (_) => const Text('on top'),
      ),
    );
    await tester.pumpAndSettle();
    expect(screen.events, ['covered']);
    expect(canClaimInitialFocus(screen.content), isFalse);

    navigator.currentState!.pop();
    await tester.pumpAndSettle();
    expect(screen.events, ['covered', 'back']);
    expect(canClaimInitialFocus(screen.content), isTrue);
    expect(screen.contentBuilds, 1);
  });
}
