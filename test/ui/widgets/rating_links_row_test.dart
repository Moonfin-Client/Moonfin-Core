import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/widgets/focus/focusable_wrapper.dart';
import 'package:moonfin/ui/widgets/rating_display.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:shared_preferences/shared_preferences.dart';

final _jaws = AggregatedItem(
  id: 'item-1',
  serverId: 'server-1',
  rawData: const {
    'Type': 'Movie',
    'CommunityRating': 7.7,
    'CriticRating': 97,
    'ProviderIds': {'Imdb': 'tt0073195', 'Tmdb': '578'},
  },
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const channel = MethodChannel('plugins.flutter.io/url_launcher');
  late UserPreferences prefs;
  late List<String> opened;

  setUp(() async {
    await GetIt.instance.reset();
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    prefs = UserPreferences(store);
    GetIt.instance.registerSingleton<UserPreferences>(prefs);
    opened = [];
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (call) async {
          if (call.method == 'launch') {
            opened.add((call.arguments as Map)['url'] as String);
          }
          return true;
        });
  });

  tearDown(() async {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
    await GetIt.instance.reset();
  });

  Future<void> show(
    WidgetTester tester, {
    Map<String, double> extras = const {},
    Map<String, String> pages = const {},
    bool columns = false,
  }) => tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: Center(
          child: RatingsRow.forDetailScreen(
            item: _jaws,
            extraRatings: extras,
            ratingPages: pages,
            prefs: prefs,
            columns: columns,
          ),
        ),
      ),
    ),
  );

  testWidgets('the server rating opens IMDb with no extra ratings set up', (
    tester,
  ) async {
    await show(tester);

    expect(find.byTooltip('imdb.com'), findsOneWidget);
    await tester.tap(find.text('7.7'));
    expect(opened, ['https://www.imdb.com/title/tt0073195/']);
  });

  testWidgets('a rating with no page to open stays as it was', (tester) async {
    await show(tester);

    // The server sends no page for the critics' score.
    await tester.tap(find.text('97%'));
    expect(opened, isEmpty);
    expect(find.byType(FocusableWrapper), findsOneWidget);
  });

  for (final columns in [false, true]) {
    testWidgets(
      'every rating opens its own site${columns ? ' in columns' : ''}',
      (tester) async {
        await prefs.set(UserPreferences.enableAdditionalRatings, true);
        await prefs.set(
          UserPreferences.enabledRatings,
          'imdb,tmdb,tomatoes,metacritic',
        );
        await show(
          tester,
          extras: const {'imdb': 8.1, 'tmdb': 77, 'metacritic': 87},
          pages: const {'tomatoes': '/m/jaws', 'metacritic': '/jaws'},
          columns: columns,
        );
        for (final score in ['8.1', '77%', '97%', '87%']) {
          await tester.tap(find.text(score));
        }

        expect(opened, [
          'https://www.imdb.com/title/tt0073195/',
          'https://www.themoviedb.org/movie/578',
          'https://www.rottentomatoes.com/m/jaws',
          'https://www.metacritic.com/movie/jaws',
        ]);
      },
    );
  }

  testWidgets('a keyboard opens a rating too, and shows where it is', (
    tester,
  ) async {
    Finder framed() => find.byWidgetPredicate(
      (widget) =>
          widget is Container &&
          widget.child == null &&
          (widget.decoration as BoxDecoration?)?.border?.top.strokeAlign ==
              BorderSide.strokeAlignOutside,
    );
    await show(tester);
    final before = tester.getRect(find.text('7.7'));
    expect(framed(), findsNothing);

    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();
    expect(
      tester.getRect(framed()),
      tester.getRect(
        find.ancestor(
          of: find.text('7.7'),
          matching: find.byType(FocusableWrapper),
        ),
      ),
    );
    expect(tester.getRect(find.text('7.7')), before);

    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    expect(opened, ['https://www.imdb.com/title/tt0073195/']);
  });

  group('on a TV', () {
    setUp(() => PlatformDetection.setInterfaceLayout(InterfaceLayout.tv));
    tearDown(
      () => PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic),
    );

    testWidgets('there is no browser, so no rating opens', (tester) async {
      await show(tester);

      expect(find.text('7.7'), findsOneWidget);
      expect(find.byType(FocusableWrapper), findsNothing);
      expect(find.byType(Tooltip), findsNothing);
    });
  });
}
