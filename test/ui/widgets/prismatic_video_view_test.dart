import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/playback/prismatic_backend.dart';
import 'package:moonfin/ui/widgets/prismatic_video_view.dart';

class _FakeEngine extends Fake implements PrismaticBackend {
  final places = <Rect?>[];
  final fits = <BoxFit>[];

  @override
  final underlay = ValueNotifier(true);

  @override
  void placeUnder(Rect? rect, {required Object by, double pixelRatio = 1}) =>
      places.add(rect);

  @override
  set underFit(BoxFit fit) => fits.add(fit);

  @override
  Widget buildView({required BoxFit fit}) => Text('texture ${fit.name}');
}

void main() {
  late _FakeEngine engine;
  late ValueNotifier<double> left;

  setUp(() {
    engine = _FakeEngine();
    left = ValueNotifier(0);
  });

  /// A screen over home, with the video in a box that [left] moves.
  Future<NavigatorState> openScreen(WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    final navigator = tester.state<NavigatorState>(find.byType(Navigator));
    navigator.push(
      MaterialPageRoute<void>(
        builder: (_) => ValueListenableBuilder(
          valueListenable: left,
          builder: (_, left, child) => Stack(
            children: [
              Positioned(left: left, width: 160, height: 90, child: child!),
            ],
          ),
          child: PrismaticVideoView(
            engine,
            owner: engine,
            fit: BoxFit.contain,
            followsPosition: true,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    return navigator;
  }

  testWidgets('keeps the video in its place under a dialog', (tester) async {
    final navigator = await openScreen(tester);
    expect(engine.places.last, isNotNull);
    expect(engine.fits.toSet(), {BoxFit.contain});

    showDialog<void>(
      context: navigator.context,
      builder: (_) => const AlertDialog(),
    );
    await tester.pumpAndSettle();
    engine.places.clear();
    left.value = 40;
    await tester.pumpAndSettle();
    expect(engine.places.single?.left, 40 * tester.view.devicePixelRatio);
  });

  testWidgets('leaves the video alone once its screen closes', (tester) async {
    final navigator = await openScreen(tester);
    engine.places.clear();
    navigator.pop();
    await tester.pump();
    left.value = 40;
    await tester.pumpAndSettle();
    expect(engine.places, [null]);
  });

  testWidgets('shows the texture when the engine has no surface', (
    tester,
  ) async {
    engine.underlay.value = false;
    await openScreen(tester);
    expect(find.text('texture contain'), findsOneWidget);
    expect(engine.places, isEmpty);

    engine.underlay.value = true;
    await tester.pumpAndSettle();
    expect(find.text('texture contain'), findsNothing);
    expect(engine.places.single, isNotNull);
  });
}
