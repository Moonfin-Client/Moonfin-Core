import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/repositories/mdblist_repository.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/widgets/rating_display.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Ratings extends Mock implements MdbListRepository {}

// Issue #2409: a rating on a title's page opens the page it comes from.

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
    PlatformDetection.setTvMode(false);
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
    await GetIt.instance.reset();
  });

  Future<void> show(
    WidgetTester tester, {
    Map<String, double> extras = const {},
    bool columns = false,
  }) => tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: Center(
          child: RatingsRow.forDetailScreen(
            item: _jaws,
            extraRatings: extras,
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

    // The critics' score comes from the server, which has no address for it.
    await tester.tap(find.text('97%'));
    expect(opened, isEmpty);
    expect(find.byType(InkWell), findsOneWidget);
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
        final ratings = _Ratings();
        when(() => ratings.ratingPagesFor(_jaws))
            .thenReturn(const {'tomatoes': '/m/jaws', 'metacritic': '/jaws'});
        GetIt.instance.registerSingleton<MdbListRepository>(ratings);

        await show(
          tester,
          extras: {'imdb': 8.1, 'tmdb': 77, 'metacritic': 87},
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
          widget is DecoratedBox &&
          widget.position == DecorationPosition.foreground &&
          (widget.decoration as BoxDecoration).border != null,
    );
    await show(tester);
    final before = tester.getRect(find.text('7.7'));
    expect(framed(), findsNothing);

    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();
    expect(
      find.descendant(of: framed(), matching: find.text('7.7')),
      findsOneWidget,
    );
    expect(tester.getRect(find.text('7.7')), before);

    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    expect(opened, ['https://www.imdb.com/title/tt0073195/']);
  });

  testWidgets('a TV has no browser, so nothing opens there', (tester) async {
    PlatformDetection.setTvMode(true);
    await show(tester);

    expect(find.text('7.7'), findsOneWidget);
    expect(find.byType(InkWell), findsNothing);
    expect(find.byType(Tooltip), findsNothing);
  });
}
