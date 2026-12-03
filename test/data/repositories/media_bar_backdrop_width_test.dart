import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/repositories/media_bar_repository.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/preference/user_preferences.dart';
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
}
