import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/ui/widgets/staggered_build.dart';
import 'package:moonfin/util/platform_detection.dart';

void main() {
  setUp(() => PlatformDetection.setInterfaceLayout(InterfaceLayout.tv));
  tearDown(
    () => PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic),
  );

  Widget cards(int count, {bool stagger = true}) => Directionality(
    textDirection: TextDirection.ltr,
    child: Column(
      children: [
        for (var i = 0; i < count; i++)
          StaggeredBuild(
            stagger: stagger,
            placeholder: const SizedBox(height: 10),
            builder: (_) => Text('$i'),
          ),
      ],
    ),
  );

  testWidgets('builds a few a frame, first ones first', (tester) async {
    await tester.pumpWidget(cards(7));
    expect(find.byType(Text), findsNothing);

    await tester.pump();
    expect(find.byType(Text), findsNWidgets(StaggeredBuild.perFrame));
    expect(find.text('0'), findsOneWidget);

    await tester.pump();
    await tester.pump();
    expect(find.byType(Text), findsNWidgets(7));
    expect(tester.binding.hasScheduledFrame, isFalse);
  });

  testWidgets('builds at once without stagger and off a TV', (tester) async {
    await tester.pumpWidget(cards(7, stagger: false));
    expect(find.byType(Text), findsNWidgets(7));

    PlatformDetection.setInterfaceLayout(InterfaceLayout.desktop);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpWidget(cards(7));
    expect(find.byType(Text), findsNWidgets(7));
  });

  testWidgets('one removed while waiting leaves its turn to the next', (
    tester,
  ) async {
    await tester.pumpWidget(cards(7));
    await tester.pumpWidget(cards(2));
    await tester.pump();
    expect(find.byType(Text), findsNWidgets(2));
    expect(tester.takeException(), isNull);
  });
}
