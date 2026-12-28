import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/ui/widgets/horizontal_scroll_section.dart';
import 'package:moonfin/util/platform_detection.dart';

void main() {
  setUp(() {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.desktop);
  });

  tearDown(() {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic);
  });

  Future<void> pump(
    WidgetTester tester, {
    required String title,
    bool showControls = true,
    double rowWidth = 2000,
  }) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: HorizontalScrollSection(
            title: title,
            showControls: showControls,
            contentSpacing: 12,
            builder: (context, controller) => SizedBox(
              height: 80,
              child: ListView(
                controller: controller,
                scrollDirection: Axis.horizontal,
                children: [SizedBox(key: const Key('row'), width: rowWidth)],
              ),
            ),
          ),
        ),
      ),
    );
    // The chevrons show once the row has been measured.
    await tester.pump();
  }

  Finder chevrons() => find.byIcon(Icons.chevron_right);

  testWidgets('a titled section keeps its title and its chevrons on desktop', (
    tester,
  ) async {
    await pump(tester, title: 'Recommendations');

    expect(find.text('Recommendations'), findsOneWidget);
    expect(chevrons(), findsOneWidget);
  });

  testWidgets('an untitled section still shows the chevrons on desktop', (
    tester,
  ) async {
    await pump(tester, title: '');

    expect(chevrons(), findsOneWidget);
  });

  testWidgets(
    'on phone layout, chevrons are hidden and untitled sections have no header',
    (tester) async {
      PlatformDetection.setInterfaceLayout(InterfaceLayout.phone);
      await pump(tester, title: '');

      expect(chevrons(), findsNothing);
      expect(find.byType(Spacer), findsNothing);
      expect(tester.getSize(find.byType(HorizontalScrollSection)).height, 80);
    },
  );

  testWidgets('a titled section without chevrons keeps their header height', (
    tester,
  ) async {
    double rowTop() => tester.getTopLeft(find.byKey(const Key('row'))).dy;

    await pump(tester, title: 'Next Up');
    final withChevrons = rowTop();

    await pump(tester, title: 'Next Up', showControls: false);
    expect(rowTop(), withChevrons);
    expect(chevrons().hitTestable(), findsNothing);
  });

  testWidgets('an untitled section with no controls has no header at all', (
    tester,
  ) async {
    // What a TV build gets. There is nothing to put in a header, so neither
    // the header nor the gap that separates it from the row is built.
    await pump(tester, title: '', showControls: false);

    expect(chevrons(), findsNothing);
    // The Spacer only exists to push chevrons right, so its absence is how
    // "no header was built" reads from the outside.
    expect(find.byType(Spacer), findsNothing);
    // 80 is the row on its own: no header, and no contentSpacing above it.
    expect(tester.getSize(find.byType(HorizontalScrollSection)).height, 80);
  });

  testWidgets('a row that fits hides its chevrons until it gains cards', (
    tester,
  ) async {
    await pump(tester, title: 'Recommendations', rowWidth: 100);
    expect(chevrons().hitTestable(), findsNothing);

    await pump(tester, title: 'Recommendations');
    expect(chevrons().hitTestable(), findsOneWidget);

    await pump(tester, title: 'Recommendations', rowWidth: 100);
    expect(chevrons().hitTestable(), findsNothing);
  });

  testWidgets('a chevron only works while the row can go its way', (
    tester,
  ) async {
    await pump(tester, title: '');
    bool enabled(IconData icon) =>
        tester
            .widget<IconButton>(find.widgetWithIcon(IconButton, icon))
            .onPressed !=
        null;
    expect(enabled(Icons.chevron_left), isFalse);
    expect(enabled(Icons.chevron_right), isTrue);

    final controller = tester
        .widget<ListView>(find.byType(ListView))
        .controller!;
    controller.jumpTo(controller.position.maxScrollExtent);
    await tester.pump();
    expect(enabled(Icons.chevron_left), isTrue);
    expect(enabled(Icons.chevron_right), isFalse);

    // More cards loading must bring it back without a scroll.
    await pump(tester, title: '', rowWidth: 4000);
    expect(enabled(Icons.chevron_right), isTrue);
  });

  testWidgets('the chevrons scroll the row they were given', (tester) async {
    await pump(tester, title: '');
    final controller = tester
        .widget<ListView>(find.byType(ListView))
        .controller!;
    expect(controller.offset, 0);

    await tester.tap(chevrons());
    await tester.pumpAndSettle();

    expect(controller.offset, greaterThan(0));
  });

  testWidgets('HorizontalScrollControls scrolls left and right on a controller', (
    tester,
  ) async {
    final controller = ScrollController();
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Column(
            children: [
              HorizontalScrollControls(controller: controller),
              SizedBox(
                height: 80,
                child: ListView(
                  controller: controller,
                  scrollDirection: Axis.horizontal,
                  children: const [SizedBox(width: 2000)],
                ),
              ),
            ],
          ),
        ),
      ),
    );

    expect(controller.offset, 0);
    await tester.pump();

    await tester.tap(find.byIcon(Icons.chevron_right));
    await tester.pumpAndSettle();
    final afterRight = controller.offset;
    expect(afterRight, greaterThan(0));

    await tester.tap(find.byIcon(Icons.chevron_left));
    await tester.pumpAndSettle();
    expect(controller.offset, lessThan(afterRight));
  });

  testWidgets('a row with nowhere to go hands the press to its callbacks', (
    tester,
  ) async {
    final controller = ScrollController();
    addTearDown(controller.dispose);
    final calls = <String>[];

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Column(
            children: [
              HorizontalScrollControls(
                controller: controller,
                onScrollPastStart: () => calls.add('start'),
                onScrollPastEnd: () => calls.add('end'),
              ),
              SizedBox(
                height: 80,
                child: ListView(
                  controller: controller,
                  scrollDirection: Axis.horizontal,
                  children: const [SizedBox(width: 100)],
                ),
              ),
            ],
          ),
        ),
      ),
    );

    await tester.pump();
    await tester.tap(find.byIcon(Icons.chevron_left));
    await tester.tap(find.byIcon(Icons.chevron_right));
    await tester.pumpAndSettle();

    expect(calls, ['start', 'end']);
    expect(controller.offset, 0);
  });
}
