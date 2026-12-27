import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/repositories/mdblist_repository.dart';
import 'package:moonfin/data/repositories/tmdb_repository.dart';
import 'package:moonfin/data/services/background_service.dart';
import 'package:moonfin/data/services/media_server_client_factory.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/data/services/row_data_source.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/preference_constants.dart'
    show LibraryScrollDirection, LibraryStyle, NavbarPosition, PosterSize;
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/browse/library_browse_screen.dart';
import 'package:moonfin/ui/theme/app_theme.dart';
import 'package:moonfin/ui/widgets/media_card.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:server_core/server_core.dart';

import '../../../support/focus_crawler.dart';
import '../../widgets/bottom_nav/bottom_nav_fakes.dart';

class _MockClient extends Mock implements MediaServerClient {}

class _MockClientFactory extends Mock implements MediaServerClientFactory {}

class _MockPluginSync extends Mock implements PluginSyncService {}

class _MockImageApi extends Mock implements ImageApi {}

class _FakeBackgroundService extends Fake implements BackgroundService {
  @override
  Stream<String?> get backgroundStream => const Stream.empty();

  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

const _total = 130;

/// [_total] movies, served a page at a time.
class _MoviesItemsApi extends Fake implements ItemsApi {
  @override
  dynamic noSuchMethod(Invocation invocation) {
    if (invocation.memberName == #getItem) {
      return Future.value(const {
        'Id': 'lib-1',
        'Name': 'Movies',
        'Type': 'CollectionFolder',
        'CollectionType': 'movies',
      });
    }
    final start = invocation.namedArguments[#startIndex] as int? ?? 0;
    final limit = invocation.namedArguments[#limit] as int? ?? _total;
    return Future.value({
      'Items': [
        for (var i = start; i < _total && i < start + limit; i++)
          {
            'Id': 'movie-$i',
            'Name': 'Movie $i',
            'Type': 'Movie',
            'ServerId': 'server',
            'ProductionYear': 2000,
            'UserData': const {'Played': false, 'IsFavorite': false},
          },
      ],
      'TotalRecordCount': _total,
    });
  }
}

int _number(MediaCard card) =>
    int.parse(card.posterBadgeItemId!.substring('movie-'.length));

void main() {
  late UserPreferences prefs;

  setUp(() async {
    prefs = (await setUpBottomNav()).prefs;
    await prefs.set(UserPreferences.navbarPosition, NavbarPosition.top);
    final client = _MockClient();
    when(() => client.baseUrl).thenReturn('http://server');
    when(() => client.userId).thenReturn('user-1');
    when(() => client.serverType).thenReturn(ServerType.jellyfin);
    when(() => client.itemsApi).thenReturn(_MoviesItemsApi());
    when(() => client.imageApi).thenReturn(_MockImageApi());
    final factory = _MockClientFactory();
    when(() => factory.clientForServerOrActive(any())).thenReturn(client);
    final plugin = _MockPluginSync();
    when(() => plugin.seerrAvailable).thenReturn(false);
    when(() => plugin.pluginAvailable).thenReturn(false);
    when(() => plugin.calendarAvailable).thenReturn(false);
    GetIt.instance
      ..unregister<PluginSyncService>()
      ..registerSingleton<PluginSyncService>(plugin)
      ..unregister<MediaServerClientFactory>()
      ..registerSingleton<MediaServerClientFactory>(factory)
      ..registerSingleton<MediaServerClient>(client)
      ..registerSingleton<MdbListRepository>(
        MdbListRepository(client, TmdbRepository(client)),
      )
      ..registerSingleton<RowDataSource>(RowDataSource(client))
      ..registerSingleton<BackgroundService>(_FakeBackgroundService());
  });

  tearDown(tearDownBottomNav);

  Finder cards() => find.descendant(
    of: find.byType(CustomScrollView),
    matching: find.byType(MediaCard),
  );

  Rect viewport(WidgetTester tester) =>
      tester.getRect(find.byType(CustomScrollView));

  MediaCard? focusedCard(WidgetTester tester) => tester
      .widgetList<MediaCard>(cards())
      .where((card) => card.focusNode?.hasPrimaryFocus ?? false)
      .firstOrNull;

  int focused(WidgetTester tester) {
    final card = focusedCard(tester);
    expect(
      card,
      isNotNull,
      reason: 'a card holds focus, not ${FocusManager.instance.primaryFocus}',
    );
    return _number(card!);
  }

  /// Numbers of the cards with any part on screen.
  Set<int> onScreen(WidgetTester tester) => {
    for (final element in cards().evaluate())
      if (tester
          .getRect(find.byWidget(element.widget))
          .deflate(1)
          .overlaps(viewport(tester)))
        _number(element.widget as MediaCard),
  };

  Future<void> pumpLibrary(
    WidgetTester tester,
    LibraryScrollDirection direction, {
    double scale = 1,
    LibraryStyle style = LibraryStyle.classic,
    String? themeId,
  }) async {
    useTvView(tester);
    final activeTheme = ThemeRegistry.active.id;
    addTearDown(() => ThemeRegistry.setActiveById(activeTheme));
    if (themeId != null) ThemeRegistry.setActiveById(themeId);
    // Its text overflows the title room in a horizontal grid, paging or not.
    await prefs.set(
      UserPreferences.libraryCardTitles,
      themeId != ThemeRegistry.eightbitHeroId,
    );
    await prefs.set(UserPreferences.libraryStyle, style);
    tester.view.physicalSize = const Size(960, 540) * scale;
    await prefs.set(UserPreferences.libraryScrollDirection('lib-1'), direction);
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.buildTheme(ThemeRegistry.active),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: tvAppBuilder,
        home: const LibraryBrowseScreen(libraryId: 'lib-1'),
      ),
    );
    await tester.pump(const Duration(seconds: 2));
    await settleFocus(tester);
    tester
        .widgetList<MediaCard>(cards())
        .firstWhere((card) => _number(card) == 1)
        .focusNode!
        .requestFocus();
    await settleFocus(tester);
    expect(focused(tester), 1);
  }

  Future<void> settlePage(WidgetTester tester) async {
    await settleFocus(tester);
    // Cards new to the screen build a few a frame.
    for (var i = 0; i < 20; i++) {
      await tester.pump(const Duration(milliseconds: 16));
    }
  }

  Future<void> pageThereAndBack(WidgetTester tester) async {
    for (final (key, step) in [
      (LogicalKeyboardKey.mediaFastForward, 1),
      (LogicalKeyboardKey.mediaRewind, -1),
    ]) {
      final seen = onScreen(tester);
      var stuck = 0;
      for (var press = 0; press < 150 && stuck < 2; press++) {
        final from = focused(tester);
        await tester.sendKeyEvent(key);
        await settlePage(tester);
        final now = focused(tester);
        stuck = now == from ? stuck + 1 : 0;
        expect((now - from) * step, greaterThanOrEqualTo(0));
        seen.addAll(onScreen(tester));
        final rect = tester.getRect(find.byWidget(focusedCard(tester)!));
        final view = viewport(tester).inflate(1);
        expect(
          view.contains(rect.topLeft) && view.contains(rect.bottomRight),
          isTrue,
          reason: 'card $now at $rect is whole in $view',
        );
      }
      expect(seen.length, _total, reason: 'every card came on screen');
    }
  }

  for (final direction in LibraryScrollDirection.values) {
    for (final style in LibraryStyle.values) {
      for (final themeId in ThemeRegistry.builtInIds) {
        testWidgets(
          '${direction.name} ${style.name} under $themeId pages to the end '
          'and back with nothing unseen',
          (tester) async {
            await pumpLibrary(
              tester,
              direction,
              style: style,
              themeId: themeId,
            );
            await pageThereAndBack(tester);
          },
        );
      }
    }

    testWidgets('${direction.name} pages the same on a 1920x1080 layout', (
      tester,
    ) async {
      await pumpLibrary(tester, direction, scale: 2);
      await pageThereAndBack(tester);
    });

    for (final size in [PosterSize.small, PosterSize.large]) {
      for (final frames in [3, 1]) {
        testWidgets('${direction.name} keeps paging while a key is held with '
            '${size.name} posters and $frames frames a repeat', (tester) async {
          await prefs.set(UserPreferences.posterSize, size);
          await pumpLibrary(tester, direction);
          await tester.sendKeyEvent(LogicalKeyboardKey.mediaFastForward);
          await settlePage(tester);
          final page = focused(tester) - 1;
          // Every repeat has a page to turn before the end of the first batch.
          final repeats = (74 - 1) ~/ page - 1;
          await tester.sendKeyDownEvent(LogicalKeyboardKey.mediaFastForward);
          for (var i = 1; i < repeats; i++) {
            for (var frame = 0; frame < frames; frame++) {
              await tester.pump(Duration(milliseconds: 48 ~/ frames));
            }
            await tester.sendKeyRepeatEvent(
              LogicalKeyboardKey.mediaFastForward,
            );
          }
          await tester.sendKeyUpEvent(LogicalKeyboardKey.mediaFastForward);
          await settlePage(tester);
          final turned = (focused(tester) - 1 - page) / page;
          if (frames > 1) {
            expect(turned, repeats);
          } else {
            // A repeat can fall between one card going and the next building.
            expect(turned, greaterThanOrEqualTo(repeats / 2));
            expect(turned, turned.roundToDouble());
          }
        });
      }
    }
  }
}
