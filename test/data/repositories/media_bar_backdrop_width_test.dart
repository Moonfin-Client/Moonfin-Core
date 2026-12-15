import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/repositories/media_bar_repository.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/widgets/media_bar.dart';
import 'package:moonfin/util/artwork_request_size.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Client extends Mock implements MediaServerClient {}

class _ItemsApi extends Mock implements ItemsApi {}

class _ImageApi extends Mock implements ImageApi {}

void main() {
  Future<String?> backdropFor(
    WidgetTester tester, {
    required double screenWidth,
    required String mode,
    DevicePerformanceMode performance = DevicePerformanceMode.standard,
  }) async {
    tester.view.physicalSize = Size(screenWidth, screenWidth * 9 / 16);
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    final prefs = UserPreferences(store);
    await prefs.set(UserPreferences.mediaBarMode, mode);
    await prefs.set(UserPreferences.performanceMode, performance);

    final items = _ItemsApi();
    when(
      () => items.getItems(
        includeItemTypes: any(named: 'includeItemTypes'),
        sortBy: any(named: 'sortBy'),
        sortOrder: any(named: 'sortOrder'),
        recursive: any(named: 'recursive'),
        limit: any(named: 'limit'),
        fields: any(named: 'fields'),
      ),
    ).thenAnswer(
      (_) async => {
        'Items': [
          {
            'Id': 'film',
            'Name': 'The Film',
            'BackdropImageTags': ['b1'],
          },
        ],
      },
    );
    final images = _ImageApi();
    when(
      () => images.getBackdropImageUrl(
        any(),
        tag: any(named: 'tag'),
        maxWidth: any(named: 'maxWidth'),
      ),
    ).thenAnswer((call) => 'backdrop@${call.namedArguments[#maxWidth]}');
    when(
      () => images.getPrimaryImageUrl(
        any(),
        tag: any(named: 'tag'),
        maxWidth: any(named: 'maxWidth'),
      ),
    ).thenReturn('primary');
    final client = _Client();
    when(() => client.itemsApi).thenReturn(items);
    when(() => client.imageApi).thenReturn(images);

    final slides = await MediaBarRepository(client, prefs).fetchPreviewItems();
    return slides.single.backdropUrl;
  }

  testWidgets('Aya asks for a backdrop as wide as a 1080p screen', (
    tester,
  ) async {
    expect(
      await backdropFor(
        tester,
        screenWidth: 1920,
        mode: UserPreferences.mediaBarModeAya,
      ),
      'backdrop@1920',
    );
  });

  testWidgets('a 4K screen stops at the 1920 decode ceiling', (tester) async {
    expect(
      await backdropFor(
        tester,
        screenWidth: 3840,
        mode: UserPreferences.mediaBarModeAya,
      ),
      'backdrop@1920',
    );
  });

  testWidgets('the other layouts keep 1280', (tester) async {
    expect(
      await backdropFor(
        tester,
        screenWidth: 1920,
        mode: UserPreferences.mediaBarModeMoonfin,
      ),
      'backdrop@1280',
    );
  });

  testWidgets('the reduced tier keeps 1280', (tester) async {
    expect(
      await backdropFor(
        tester,
        screenWidth: 1920,
        mode: UserPreferences.mediaBarModeAya,
        performance: DevicePerformanceMode.reduced,
      ),
      'backdrop@1280',
    );
  });

  test('screen widths round to landscape steps between 1280 and 1920', () {
    expect(screenBackdropRequestWidth(0), 1280);
    expect(screenBackdropRequestWidth(1080), 1280);
    expect(screenBackdropRequestWidth(1366), 1440);
    expect(screenBackdropRequestWidth(1920), 1920);
    expect(screenBackdropRequestWidth(2560), 1920);
  });

  test('a desktop screen goes up to 2560', () {
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    expect(screenBackdropRequestWidth(1920), 1920);
    expect(screenBackdropRequestWidth(2560), 2560);
    expect(screenBackdropRequestWidth(3440), 2560);
  });

  testWidgets(
    'a desktop asks for its window width on every layout but Gallery',
    (tester) async {
      Future<String?> on(double width, String mode) =>
          backdropFor(tester, screenWidth: width, mode: mode);
      final moonfin = UserPreferences.mediaBarModeMoonfin;
      expect(await on(1920, moonfin), 'backdrop@1920');
      expect(await on(3440, moonfin), 'backdrop@2560');
      expect(await on(3440, UserPreferences.mediaBarModeMakd), 'backdrop@2560');
      expect(await on(3840, UserPreferences.mediaBarModeAya), 'backdrop@2560');
      expect(
        await on(3440, UserPreferences.mediaBarModeGallery),
        'backdrop@1280',
      );
      expect(
        await backdropFor(
          tester,
          screenWidth: 3440,
          mode: moonfin,
          performance: DevicePerformanceMode.reduced,
        ),
        'backdrop@1280',
      );
    },
    variant: TargetPlatformVariant.only(TargetPlatform.macOS),
  );

  Future<int> decodeAt(WidgetTester tester, double width) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = Size(width, width * 9 / 16);
    addTearDown(tester.view.reset);
    late int decode;
    await tester.pumpWidget(
      Builder(
        builder: (context) {
          decode = MediaBar.backdropDecodeWidth(context);
          return const SizedBox();
        },
      ),
    );
    return decode;
  }

  testWidgets('a desktop decodes the backdrop as wide as it asks for it', (
    tester,
  ) async {
    expect(await decodeAt(tester, 1920), 1920);
    expect(await decodeAt(tester, 3440), 2560);
  }, variant: TargetPlatformVariant.only(TargetPlatform.macOS));

  testWidgets('elsewhere the backdrop still decodes at 1280', (tester) async {
    expect(await decodeAt(tester, 3440), 1280);
  });

  test('a desktop warms as many wide backdrops as half its cache holds', () {
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    const desktopCache = 256 << 20;
    expect(MediaBar.backdropSlidesAhead(1920, desktopCache), 11);
    expect(MediaBar.backdropSlidesAhead(2560, desktopCache), 7);
    expect(MediaBar.backdropSlidesAhead(2560, 32 << 20), 4);
  });

  test('elsewhere the bar warms 11 slides ahead whatever the cache', () {
    expect(MediaBar.backdropSlidesAhead(1280, 32 << 20), 11);
  });
}
