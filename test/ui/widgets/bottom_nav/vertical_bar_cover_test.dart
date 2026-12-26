import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/ui/widgets/bottom_nav/bottom_nav_metrics.dart';
import 'package:moonfin/ui/widgets/quick_return_wrapper.dart';
import 'package:moonfin/util/device_hinge.dart';

import 'bottom_nav_fakes.dart';

const _cover = Size(466, 678);
const _column = Rect.fromLTRB(394, 160, 442, 644);

Future<double> _scrolledButtonBottom(WidgetTester tester) async {
  tester.view.physicalSize = _cover * 3;
  tester.view.devicePixelRatio = 3;
  tester.view.padding = const FakeViewPadding(right: 84 * 3, bottom: 34 * 3);
  tester.view.viewPadding = tester.view.padding;
  addTearDown(tester.view.reset);
  final controller = ScrollController();
  addTearDown(controller.dispose);
  await tester.pumpWidget(
    bottomNavApp(
      child: QuickReturnWrapper(
        scrollController: controller,
        inVerticalBar: true,
        child: ListView(
          controller: controller,
          children: [
            for (var i = 0; i < 80; i++)
              SizedBox(height: 60, child: Text('row $i')),
          ],
        ),
      ),
    ),
  );
  controller.jumpTo(800);
  await tester.pumpAndSettle();
  return tester.getRect(find.byIcon(Icons.arrow_upward_rounded)).bottom;
}

void main() {
  setUp(() {
    DeviceHinge.debugVerticalBar = const VerticalBar(
      edge: VerticalBarEdge.right,
      items: _column,
    );
  });

  tearDown(() async {
    DeviceHinge.debugVerticalBar = null;
    await tearDownBottomNav();
  });

  testWidgets(
    'jump to top rises above a Strip bar that runs under the column',
    (tester) async {
      await setUpBottomNav(style: BottomNavbarStyle.strip);
      final bottom = await _scrolledButtonBottom(tester);
      expect(bottom, 678 - 34 - BottomNavMetrics.stripHeight - 12 - 2);
    },
  );

  testWidgets('jump to top stays at the column foot beside a Dock bar', (
    tester,
  ) async {
    await setUpBottomNav(style: BottomNavbarStyle.dock);
    expect(await _scrolledButtonBottom(tester), 678 - 34 - 12 - 2);
  });
}
