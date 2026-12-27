import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/models/media_bar_slide_item.dart';
import 'package:moonfin/ui/widgets/mediabar/bookshelf_layout.dart';
import 'package:server_core/server_core.dart';

class _Client extends Mock implements MediaServerClient {}

void main() {
  testWidgets('an outside title without a poster asks the server for nothing', (
    tester,
  ) async {
    final client = _Client();
    GetIt.instance.registerSingleton<MediaServerClient>(client);
    addTearDown(GetIt.instance.reset);

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SizedBox(
            height: 400,
            child: BookshelfLayout(
              items: const [
                MediaBarSlideItem(
                  itemId: '603',
                  serverId: MediaBarSlideItem.externalServerId,
                  title: 'The Matrix',
                ),
              ],
              activeIndex: 0,
              onSelect: (_) {},
              onInfo: () {},
            ),
          ),
        ),
      ),
    );

    verifyNever(() => client.imageApi);
  });
}
