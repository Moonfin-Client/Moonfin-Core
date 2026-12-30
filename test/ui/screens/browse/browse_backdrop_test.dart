import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/services/background_service.dart';
import 'package:moonfin/ui/screens/browse/browse_backdrop.dart';

class _Backgrounds extends Fake implements BackgroundService {
  final _urls = StreamController<String?>.broadcast(sync: true);
  final loaded = <String>[];

  @override
  String? currentUrl = 'last screen';

  @override
  Stream<String?> get backgroundStream => _urls.stream;

  @override
  List<String> backdropUrlsFor(AggregatedItem item) => [
    if (item.id != 'bare') 'art/${item.id}',
  ];

  @override
  void setBackground(
    AggregatedItem? item, {
    BlurContext context = BlurContext.details,
  }) {
    loaded.add(item!.id);
    _urls.add(backdropUrlsFor(item).firstOrNull);
  }

  @override
  void setBackgroundUrl(
    String url, {
    BlurContext context = BlurContext.browsing,
  }) => _urls.add(url);

  @override
  void clearBackgrounds() => _urls.add(null);
}

AggregatedItem _card(String id) =>
    AggregatedItem(id: id, serverId: 'server', rawData: {'Id': id});

void main() {
  late _Backgrounds backgrounds;
  late BrowseBackdropController backdrop;

  setUp(() async {
    await GetIt.instance.reset();
    backgrounds = GetIt.instance.registerSingleton<BackgroundService>(
      _Backgrounds(),
    ) as _Backgrounds;
    backdrop = BrowseBackdropController();
  });

  tearDown(() async {
    backdrop.dispose();
    await GetIt.instance.reset();
  });

  test('only the card settled on loads its backdrop', () {
    fakeAsync((async) {
      backdrop.share();
      expect(backdrop.value, 'last screen');

      for (final id in ['a', 'b', 'c']) {
        backdrop.show(_card(id));
        async.elapse(const Duration(milliseconds: 100));
      }
      expect(backgrounds.loaded, isEmpty);

      async.elapse(const Duration(milliseconds: 200));
      expect(backgrounds.loaded, ['c']);
      expect(backdrop.value, 'art/c');
    });
  });

  test('a details page that closes leaves the card its own backdrop', () {
    fakeAsync((async) {
      backdrop.share(inherit: false);
      backgrounds.clearBackgrounds();
      expect(backdrop.value, isNull);

      backdrop.show(_card('a'));
      async.elapse(const Duration(seconds: 1));
      backgrounds.setBackgroundUrl('details');
      expect(backdrop.value, 'details');
      backgrounds.clearBackgrounds();
      expect(backdrop.value, 'art/a');

      backdrop.show(_card('bare'));
      async.elapse(const Duration(seconds: 1));
      expect(backdrop.value, isNull);
    });
  });

  test('a card with only a URL settles and comes back the same way', () {
    fakeAsync((async) {
      backdrop.share();
      backdrop.showUrl('art/a');
      backdrop.showUrl('art/b');
      expect(backdrop.value, 'last screen');

      async.elapse(const Duration(seconds: 1));
      expect(backdrop.value, 'art/b');
      backgrounds.setBackgroundUrl('details');
      backgrounds.clearBackgrounds();
      expect(backdrop.value, 'art/b');
    });
  });

  test('a preview leaves the shared backdrop alone', () {
    backdrop.show(_card('a'));
    expect(backdrop.value, 'art/a');
    expect(backgrounds.loaded, isEmpty);

    backgrounds.setBackgroundUrl('details');
    expect(backdrop.value, 'art/a');
  });
}
