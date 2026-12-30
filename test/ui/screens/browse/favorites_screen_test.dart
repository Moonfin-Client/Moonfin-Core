import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/repositories/mdblist_repository.dart';
import 'package:moonfin/data/services/background_service.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/browse/favorites_screen.dart';
import 'package:moonfin/ui/widgets/media_card.dart';
import 'package:moonfin/ui/widgets/sliding_pill_tabs.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:server_core/server_core.dart' hide ImageType;

import 'book_category_test_harness.dart';

class _MdbList extends Mock implements MdbListRepository {}

void main() {
  late UserPreferences prefs;
  late List<Map<String, dynamic>> titles;

  Map<String, dynamic> favorite(String type) => {
    ...bookTitle(type, 'My $type', type: type, favorite: true),
    'ProductionYear': 2020,
  };

  Future<void> signIn(String userId) async {
    await prefs.set(UserPreferences.lastServerId, 'server');
    await prefs.set(UserPreferences.lastUserId, userId);
  }

  setUp(() async {
    titles = [favorite('Movie'), favorite('Series'), favorite('Episode')];
    prefs = await setUpBookScreens(FakeBookLibrary(titles: titles));
    GetIt.instance
      ..registerSingleton<MdbListRepository>(_MdbList())
      ..registerSingleton<BackgroundService>(BackgroundService());
    when(() => GetIt.instance<MediaServerClient>().serverType)
        .thenReturn(ServerType.jellyfin);
    await signIn('user-1');
    // Posters, and cards without a year, overflow their cell by a pixel, which
    // a test counts as a failure.
    await prefs.set(
      UserPreferences.libraryImageType('favorites'),
      ImageType.banner,
    );
  });

  tearDown(tearDownBookScreens);

  Future<void> openFavorites(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await tester.pumpWidget(
      const MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: FavoritesScreen(),
      ),
    );
    await tester.pumpAndSettle();
  }

  void expectTab(WidgetTester tester, String label, String title) {
    final tabs = tester.widget<SlidingPillTabs>(find.byType(SlidingPillTabs));
    expect(tabs.labels[tabs.selectedIndex], label);
    expect(
      tester.widgetList<MediaCard>(find.byType(MediaCard)).map((c) => c.title),
      [title],
    );
  }

  testWidgets('opens on the first tab until one is picked', (tester) async {
    await openFavorites(tester);
    expectTab(tester, 'Movies: 1', 'My Movie');
  });

  testWidgets('opens on the tab picked last', (tester) async {
    await openFavorites(tester);
    var notified = 0;
    prefs.addListener(() => notified++);
    await tester.tap(find.text('Series: 1'));
    await tester.pumpAndSettle();
    expectTab(tester, 'Series: 1', 'My Series');
    expect(notified, 0);

    await openFavorites(tester);
    expectTab(tester, 'Series: 1', 'My Series');
  });

  testWidgets('a picked tab with no favorites left waits for new ones', (
    tester,
  ) async {
    await prefs.set(
      UserPreferences.lastFavoritesTab,
      FavoriteTypeFilter.series,
    );
    final series = titles.removeAt(1);
    await openFavorites(tester);
    expectTab(tester, 'Movies: 1', 'My Movie');

    titles.add(series);
    await openFavorites(tester);
    expectTab(tester, 'Series: 1', 'My Series');
  });

  testWidgets('each account has its own tab', (tester) async {
    await openFavorites(tester);
    await tester.tap(find.text('Series: 1'));
    await tester.pumpAndSettle();

    await signIn('user-2');
    await openFavorites(tester);
    expectTab(tester, 'Movies: 1', 'My Movie');

    await signIn('user-1');
    await openFavorites(tester);
    expectTab(tester, 'Series: 1', 'My Series');
  });

  testWidgets('the arrow keys start from the reopened tab', (tester) async {
    tester.view.physicalSize = const Size(1920, 1080);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    PlatformDetection.setInterfaceLayout(InterfaceLayout.desktop);

    await openFavorites(tester);
    await pressKey(tester, LogicalKeyboardKey.arrowRight);
    await openFavorites(tester);
    expectTab(tester, 'Series: 1', 'My Series');
    expect(focusedBookNode(), 'favorites_tabs');

    await pressKey(tester, LogicalKeyboardKey.arrowRight);
    expectTab(tester, 'Episodes: 1', 'My Episode');
  });
}
