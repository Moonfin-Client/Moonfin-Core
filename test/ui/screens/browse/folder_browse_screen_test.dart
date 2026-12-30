import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/browse/folder_browse_screen.dart';
import 'package:moonfin/ui/widgets/media_card.dart';
import 'package:moonfin/util/platform_detection.dart';

import 'book_category_test_harness.dart';

void main() {
  late UserPreferences prefs;
  late List<Map<String, dynamic>> titles;

  setUp(() async {
    titles = [
      for (var i = 0; i < 12; i++) bookTitle('v$i', 'Lesson $i', type: 'Video'),
    ];
    prefs = await setUpBookScreens(FakeBookLibrary(titles: titles));
    // The library size is a per-user setting, so it needs someone signed in.
    await prefs.set(UserPreferences.lastServerId, 'server');
    await prefs.set(UserPreferences.lastUserId, 'user-1');
  });

  tearDown(tearDownBookScreens);

  Map<String, dynamic> folder(
    String id, {
    double? primary,
    bool thumb = false,
  }) => {
    'Id': id,
    'Name': id,
    'Type': 'Folder',
    'IsFolder': true,
    'PrimaryImageAspectRatio': ?primary,
    'ImageTags': {
      if (primary != null) 'Primary': 'primary',
      if (thumb) 'Thumb': 'thumb',
    },
  };

  void useDesktop(WidgetTester tester, Size size) {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    PlatformDetection.setInterfaceLayout(InterfaceLayout.desktop);
  }

  void useTitles(List<Map<String, dynamic>> items) => titles
    ..clear()
    ..addAll(items);

  Future<void> openFolder(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const FolderBrowseScreen(folderId: 'lib-1'),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<double> cardWidth(WidgetTester tester) async {
    await openFolder(tester);
    return tester.getSize(find.byType(MediaCard).first).width;
  }

  MediaCard card(WidgetTester tester, String title) => tester.widget(
    find.byWidgetPredicate((w) => w is MediaCard && w.title == title),
  );

  double thumbWidth(PosterSize size) => size.landscapeHeight * 16 / 9;

  testWidgets('folder cards follow the library Poster Size', (tester) async {
    useDesktop(tester, const Size(1920, 1080));

    await prefs.set(UserPreferences.libraryPosterSize, PosterSize.small);
    expect(await cardWidth(tester), lessThan(thumbWidth(PosterSize.medium)));

    await prefs.set(UserPreferences.libraryPosterSize, PosterSize.extraLarge);
    expect(
      await cardWidth(tester),
      greaterThanOrEqualTo(thumbWidth(PosterSize.extraLarge)),
    );
  });

  testWidgets('movie folders show whole posters in rows of one height', (
    tester,
  ) async {
    useTitles([
      for (var i = 0; i < 5; i++)
        folder('film $i', primary: 0.667, thumb: true),
      bookTitle('m', 'a movie', type: 'Movie'),
      folder('wide', primary: 1.78),
      folder('plain'),
    ]);
    await openFolder(tester);

    expect(
      tester
          .widgetList<MediaCard>(find.byType(MediaCard))
          .map((card) => card.aspectRatio),
      everyElement(2 / 3),
    );
    expect(card(tester, 'film 0').imageUrl, endsWith('/Images/Primary'));
    expect(card(tester, 'film 0').fitImage, isFalse);
    expect(card(tester, 'a movie').fitImage, isFalse);
    expect(card(tester, 'wide').fitImage, isTrue);
  });

  testWidgets('folders with wide art or none keep wide cards', (tester) async {
    useTitles([
      folder('photos', primary: 1.5),
      folder('clips', thumb: true),
      folder('poster', primary: 0.667),
    ]);
    await openFolder(tester);
    expect(card(tester, 'photos').aspectRatio, 16 / 9);
    expect(card(tester, 'photos').fitImage, isFalse);
    expect(card(tester, 'clips').fitImage, isFalse);
    expect(card(tester, 'poster').fitImage, isTrue);

    useTitles([folder('one'), folder('two')]);
    await openFolder(tester);
    expect(card(tester, 'one').aspectRatio, 16 / 9);
  });

  testWidgets('seasons and episodes without art show the whole show poster', (
    tester,
  ) async {
    Map<String, dynamic> withoutArt(String type, String name) => {
      'Id': name,
      'Name': name,
      'Type': type,
      'SeriesId': 'show',
      'SeriesPrimaryImageTag': 'poster',
    };
    useTitles([
      withoutArt('Season', 'Season 1'),
      withoutArt('Season', 'Season 2'),
      withoutArt('Episode', 'Pilot'),
    ]);
    await openFolder(tester);
    for (final title in ['Season 1', 'Pilot']) {
      expect(card(tester, title).imageUrl, endsWith('/show/Images/Primary'));
      expect(card(tester, title).aspectRatio, 2 / 3);
      expect(card(tester, title).fitImage, isFalse);
    }
  });

  testWidgets('photos take the shape of their own image', (tester) async {
    useTitles([
      for (var i = 0; i < 4; i++)
        bookTitle('p$i', 'Photo $i', type: 'Photo')
          ..['PrimaryImageAspectRatio'] = 1.5,
      bookTitle('up', 'Upright', type: 'Photo')
        ..['PrimaryImageAspectRatio'] = 0.75,
    ]);
    await openFolder(tester);
    expect(card(tester, 'Photo 0').aspectRatio, 16 / 9);
    expect(card(tester, 'Photo 0').fitImage, isFalse);
    expect(card(tester, 'Upright').fitImage, isTrue);
  });

  testWidgets('more items do not change the shape of the cards', (
    tester,
  ) async {
    useTitles([
      for (var i = 0; i < 100; i++) folder('film $i', primary: 0.667),
      for (var i = 0; i < 190; i++) folder('wide $i', primary: 1.78),
    ]);
    await openFolder(tester);
    await tester.drag(find.byType(GridView), const Offset(0, -20000));
    await tester.pumpAndSettle();
    await tester.drag(find.byType(GridView), const Offset(0, -20000));
    await tester.pumpAndSettle();
    expect(find.textContaining('film'), findsNothing);
    expect(
      tester.widget<MediaCard>(find.byType(MediaCard).first).aspectRatio,
      2 / 3,
    );
  });

  testWidgets('each Poster Size gives upright cards its own column count', (
    tester,
  ) async {
    useDesktop(tester, const Size(1920, 1080));
    useTitles([for (var i = 0; i < 60; i++) folder('film $i', primary: 0.667)]);

    final columns = <int>[];
    for (final size in PosterSize.gridValues) {
      await prefs.set(UserPreferences.libraryPosterSize, size);
      await openFolder(tester);
      final grid = tester.widget<GridView>(find.byType(GridView)).gridDelegate;
      columns.add(
        (grid as SliverGridDelegateWithFixedCrossAxisCount).crossAxisCount,
      );
    }
    expect(columns, [20, 16, 14, 12]);
  });

  testWidgets('a first page that leaves room loads the next one', (
    tester,
  ) async {
    useDesktop(tester, const Size(3840, 2160));
    await prefs.set(UserPreferences.libraryPosterSize, PosterSize.small);
    useTitles([
      for (var i = 0; i < 230; i++) folder('film $i', primary: 0.667),
    ]);
    await openFolder(tester);
    expect(find.text('film 105'), findsOneWidget);
    expect(
      tester.getBottomLeft(find.byType(MediaCard).last).dy,
      greaterThan(2160),
    );
  });
}
