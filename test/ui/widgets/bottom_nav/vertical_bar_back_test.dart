import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/util/device_hinge.dart';

import 'bottom_nav_fakes.dart';

const _innerPortrait = Size(669, 951);
const _column = Rect.fromLTRB(613, 120, 661, 400);

Offset _backCenter(WidgetTester tester) =>
    tester.getCenter(find.byIcon(Icons.arrow_back));

void main() {
  setUp(() async {
    await setUpBottomNav(style: BottomNavbarStyle.dock);
    DeviceHinge.debugVerticalBar = const VerticalBar(
      edge: VerticalBarEdge.right,
      items: _column,
    );
  });

  tearDown(() async {
    DeviceHinge.debugVerticalBar = null;
    DeviceHinge.debugStatus = HingeStatus.unknown;
    await tearDownBottomNav();
  });

  testWidgets('back sits at the top of the side column', (tester) async {
    usePhoneView(tester, size: _innerPortrait);
    await tester.pumpWidget(bottomNavApp(showBackButton: true));
    await tester.pump();

    expect(_backCenter(tester), const Offset(637, 144));
  });

  testWidgets('without a column, back stays at the top left', (tester) async {
    usePhoneView(tester, size: _innerPortrait);
    DeviceHinge.debugVerticalBar = null;
    await tester.pumpWidget(
      DeviceHingeScope(child: bottomNavApp(showBackButton: true)),
    );
    await tester.pump();
    expect(_backCenter(tester), const Offset(36, 36));

    DeviceHinge.debugVerticalBar = const VerticalBar(
      edge: VerticalBarEdge.right,
      items: _column,
    );
    await tester.pump();
    expect(_backCenter(tester), const Offset(637, 144));
  });

  testWidgets('with no column, back sits in the top bar band', (tester) async {
    usePhoneView(tester, size: _innerPortrait);
    DeviceHinge.debugVerticalBar = null;
    DeviceHinge.debugTopBar = const Rect.fromLTRB(0, 24, 560, 72);
    addTearDown(() => DeviceHinge.debugTopBar = null);
    await tester.pumpWidget(bottomNavApp(showBackButton: true));
    await tester.pump();
    expect(_backCenter(tester), const Offset(28, 48));
  });
}
