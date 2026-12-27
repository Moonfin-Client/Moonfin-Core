import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/ui/widgets/bounded_network_image.dart';
import 'package:moonfin/ui/widgets/library_card_art.dart';

void main() {
  const library = AggregatedItem(
    id: 'lib',
    serverId: 'server',
    rawData: {
      'Name': 'Live TV',
      'Type': 'CollectionFolder',
      'CollectionType': 'livetv',
    },
  );

  Future<void> pump(WidgetTester tester, double aspect, String? url) =>
      tester.pumpWidget(
        MaterialApp(
          home: Center(
            child: SizedBox(
              width: 180,
              height: 180 / aspect,
              child: LibraryCardArt(item: library, imageUrl: url),
            ),
          ),
        ),
      );

  testWidgets('a poster card runs the wide art over a blurred copy', (
    tester,
  ) async {
    await pump(tester, 2 / 3, 'http://fake/wide.jpg');
    final images = tester
        .widgetList<BoundedNetworkImage>(find.byType(BoundedNetworkImage))
        .toList();
    expect(images.map((i) => i.blurSigma > 0), [true, false]);
    expect(images.last.fit, BoxFit.fitWidth);
  });

  testWidgets('a wide card shows the art alone', (tester) async {
    await pump(tester, 16 / 9, 'http://fake/wide.jpg');
    final image = tester.widget<BoundedNetworkImage>(
      find.byType(BoundedNetworkImage),
    );
    expect(image.blurSigma, 0);
    expect(image.fit, BoxFit.cover);
  });

  testWidgets('a library with no art gets a tile drawn from its type', (
    tester,
  ) async {
    await pump(tester, 2 / 3, null);
    expect(find.byType(BoundedNetworkImage), findsNothing);
    expect(find.text('Live TV'), findsOneWidget);
    expect(find.byIcon(Icons.live_tv_rounded), findsOneWidget);
  });
}
