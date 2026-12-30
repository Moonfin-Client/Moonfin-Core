import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/browse/library_focus_anchor.dart';
import 'package:moonfin/ui/screens/detail/layout/detail_layout.dart';
import 'package:moonfin/ui/theme/app_theme_controller.dart';
import 'package:moonfin/ui/widgets/media_card.dart';
import 'package:moonfin/ui/widgets/mediabar/media_bar_layout.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  tearDown(() => ThemeRegistry.setActiveById(ThemeRegistry.moonfinId));

  test(
    'Cinema follows preview and selection without changing layouts',
    () async {
      SharedPreferences.setMockInitialValues({
        'pref_last_server_id': 'srv1',
        'pref_last_user_id': 'usr1',
      });
      final store = PreferenceStore();
      await store.init();
      final prefs = UserPreferences(store);
      final controller = AppThemeController.fromPreferences(prefs);
      final rows = prefs.get(UserPreferences.homeRowsStyle);
      final detail = prefs.get(UserPreferences.detailScreenStyle);
      final controls = prefs.get(UserPreferences.osdButtonOrderTv);
      expect(ThemeRegistry.cinemaPresentation, isFalse);
      final cinema = ThemeRegistry.resolveById(ThemeRegistry.cinemaId);
      expect(mediaBarScreen.layoutIn(cinema), isNotNull);
      expect(detailsScreen.layoutIn(cinema), isNotNull);
      expect(() => ThemeRegistry.registerCustom(cinema), throwsArgumentError);
      controller.preview(cinema);
      expect(ThemeRegistry.cinemaPresentation, isTrue);
      controller.endPreview();
      expect(ThemeRegistry.cinemaPresentation, isFalse);
      await controller.applyThemeById(prefs, ThemeRegistry.cinemaId);
      expect(prefs.get(UserPreferences.visualTheme), VisualThemeId.cinema);
      expect(ThemeRegistry.cinemaPresentation, isTrue);
      expect(prefs.get(UserPreferences.homeRowsStyle), rows);
      expect(prefs.get(UserPreferences.detailScreenStyle), detail);
      expect(prefs.get(UserPreferences.osdButtonOrderTv), controls);
      await controller.applyThemeById(prefs, ThemeRegistry.moonfinId);
      expect(ThemeRegistry.cinemaPresentation, isFalse);
    },
  );

  test('Library restores server and item before clamping the old index', () {
    const a = AggregatedItem(id: '1', serverId: 'a', rawData: {});
    const b = AggregatedItem(id: '1', serverId: 'b', rawData: {});
    final anchor = LibraryFocusAnchor(b, 3);
    expect(anchor.resolve([a, b, a]), 1);
    expect(anchor.resolve([a, a]), 1);
    expect(anchor.resolve([]), isNull);
  });

  testWidgets('only Cinema library cards expose the extra menu', (
    tester,
  ) async {
    var presses = 0;
    for (final id in [ThemeRegistry.moonfinId, ThemeRegistry.cinemaId]) {
      ThemeRegistry.setActiveById(id);
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: MediaCard(
              title: 'Test Movie',
              width: 150,
              aspectRatio: 2 / 3,
              itemType: 'Movie',
              onTap: () {},
              onLongPress: () => presses++,
              cinemaLibrary: ThemeRegistry.cinemaPresentation,
            ),
          ),
        ),
      );
      expect(find.text('Test Movie'), findsOneWidget);
      final menu = find.byIcon(Icons.more_horiz);
      expect(
        menu,
        id == ThemeRegistry.cinemaId ? findsOneWidget : findsNothing,
      );
    }
    await tester.tap(find.byIcon(Icons.more_horiz));
    expect(presses, 1);
  });
}
