import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/models/media_bar_slide_item.dart';
import 'package:moonfin/data/services/media_bar_cache_store.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class _FakePathProvider extends PathProviderPlatform
    with MockPlatformInterfaceMixin {
  _FakePathProvider(this.supportPath);

  final String supportPath;

  @override
  Future<String?> getApplicationSupportPath() async => supportPath;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Directory support;

  setUp(() {
    support = Directory.systemTemp.createTempSync('moonfin_media_bar');
    PathProviderPlatform.instance = _FakePathProvider(support.path);
  });

  tearDown(() => support.deleteSync(recursive: true));

  test('the saved file holds no token and the slides get it back', () async {
    const slide = MediaBarSlideItem(
      itemId: 'a',
      serverId: 's',
      title: 'A',
      backdropUrl: 'http://s/a?w=1&X-Plex-Token=secret',
    );
    final store = MediaBarCacheStore();
    await store.write('key', [slide], 'secret');

    final saved = File(
      '${support.path}/media_bar_cache.json',
    ).readAsStringSync();
    expect(saved, isNot(contains('secret')));
    final slides = await store.read('key', 'secret');
    expect(slides?.single.backdropUrl, slide.backdropUrl);
  });
}
