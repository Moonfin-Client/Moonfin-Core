import 'package:flutter_test/flutter_test.dart';

/// Pumps until a TV, which builds its cards a few a frame, has built them all.
Future<void> pumpCards(WidgetTester tester) async {
  for (var i = 0; i < 8; i++) {
    await tester.pump();
  }
}
