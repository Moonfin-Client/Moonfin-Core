import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/ui/widgets/bottom_nav/bottom_nav_cover.dart';

class _Host extends StatefulWidget {
  const _Host({required this.active, required this.child});

  final bool active;
  final Widget child;

  @override
  State<_Host> createState() => _HostState();
}

class _HostState extends State<_Host> {
  final cover = BottomNavCover();

  @override
  void dispose() {
    cover.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => BottomNavCoverScope(
    cover: cover,
    active: widget.active,
    child: widget.child,
  );
}

Widget _pane({double height = 60}) => Directionality(
  textDirection: TextDirection.ltr,
  child: Align(
    alignment: Alignment.bottomCenter,
    child: BottomNavCoverReporter(
      child: SizedBox(width: double.infinity, height: height),
    ),
  ),
);

BottomNavCover _cover(WidgetTester tester) =>
    tester.state<_HostState>(find.byType(_Host)).cover;

void main() {
  group('BottomNavCover', () {
    test('keeps one rect per owner and notifies on change', () {
      final cover = BottomNavCover();
      addTearDown(cover.dispose);
      var notified = 0;
      cover.addListener(() => notified++);
      final owner = Object();

      cover.report(owner, const Rect.fromLTWH(0, 600, 400, 60));
      cover.report(owner, const Rect.fromLTWH(0, 600, 400, 60));
      expect(cover.rects, [const Rect.fromLTWH(0, 600, 400, 60)]);
      expect(notified, 1);

      cover.report(owner, null);
      expect(cover.rects, isEmpty);
      expect(notified, 2);
    });

    test('ignores reports after it is disposed', () {
      final cover = BottomNavCover()..dispose();
      expect(
        () => cover.report(Object(), const Rect.fromLTWH(0, 0, 1, 1)),
        returnsNormally,
      );
    });
  });

  testWidgets('a pane reports where it paints while the scope is active', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(_Host(active: true, child: _pane()));
    await tester.pump();
    expect(_cover(tester).rects, [const Rect.fromLTWH(0, 740, 400, 60)]);

    await tester.pumpWidget(_Host(active: true, child: _pane(height: 0)));
    await tester.pump();
    expect(_cover(tester).rects, isEmpty);
  });

  testWidgets('a pane measures from the scope, so moving both keeps it', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    Widget shifted(double dx) => Transform.translate(
      offset: Offset(dx, 0),
      child: _Host(active: true, child: RepaintBoundary(child: _pane())),
    );

    await tester.pumpWidget(shifted(200));
    await tester.pump();
    expect(_cover(tester).rects, [const Rect.fromLTWH(0, 740, 400, 60)]);

    await tester.pumpWidget(shifted(0));
    await tester.pump();
    expect(_cover(tester).rects, [const Rect.fromLTWH(0, 740, 400, 60)]);
  });

  testWidgets('an inactive scope gets no reports', (tester) async {
    await tester.pumpWidget(_Host(active: false, child: _pane()));
    await tester.pump();
    expect(_cover(tester).rects, isEmpty);

    await tester.pumpWidget(_Host(active: true, child: _pane()));
    await tester.pump();
    expect(_cover(tester).rects, hasLength(1));

    await tester.pumpWidget(_Host(active: false, child: _pane()));
    await tester.pump();
    expect(_cover(tester).rects, isEmpty);
  });

  testWidgets('a pane leaving takes its rect with it', (tester) async {
    await tester.pumpWidget(_Host(active: true, child: _pane()));
    await tester.pump();
    expect(_cover(tester).rects, hasLength(1));

    await tester.pumpWidget(
      const _Host(active: true, child: SizedBox.shrink()),
    );
    await tester.pump();
    expect(_cover(tester).rects, isEmpty);
  });

  testWidgets('tearing down the scope with its panes is quiet', (tester) async {
    await tester.pumpWidget(_Host(active: true, child: _pane()));
    await tester.pump();

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();
    expect(tester.takeException(), isNull);
  });
}
