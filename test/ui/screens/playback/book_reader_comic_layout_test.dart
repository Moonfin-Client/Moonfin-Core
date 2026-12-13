import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/database/offline_database.dart';
import 'package:moonfin/data/repositories/offline_repository.dart';
import 'package:moonfin/data/services/media_server_client_factory.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/ui/screens/playback/book_reader_screen.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockClient extends Mock implements MediaServerClient {}

class _FakeClientFactory extends Fake implements MediaServerClientFactory {}

class _FakeItemsApi extends Fake implements ItemsApi {
  @override
  Future<Map<String, dynamic>> getItem(
    String itemId, {
    String? mediaSourceId,
    String? fields,
  }) async => {
    'Id': itemId,
    'Name': 'Comic',
    'Type': 'Book',
    'Path': '/books/c.cbz',
  };
}

class _FakeUserLibraryApi extends Fake implements UserLibraryApi {
  @override
  dynamic noSuchMethod(Invocation invocation) => Future<void>.value();
}

class _FakeOfflineRepository extends Fake implements OfflineRepository {
  final String path;

  _FakeOfflineRepository(this.path);

  @override
  Future<DownloadedItem?> getItem(String itemId) async => DownloadedItem(
    itemId: itemId,
    serverId: 'http://server',
    type: 'Book',
    name: 'Comic',
    localFilePath: path,
    metadataJson: '{}',
    downloadStatus: 2,
    downloadProgress: 1,
    fileSizeBytes: 0,
    playbackPositionTicks: 0,
    progressSynced: true,
    played: false,
    qualityPreset: 'original',
    downloadSource: 'manual',
  );
}

final _png = base64Decode(
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNk+M9QDwADhgGAWjR9awAAAABJRU5ErkJggg==',
);

const _pageKey = 'book_reader_comic_http://server_comic-1_page';

void main() {
  late Directory dir;

  void seed(Map<String, Object> prefs) =>
      SharedPreferences.setMockInitialValues(prefs);

  setUp(() {
    seed({});
    dir = Directory.systemTemp.createTempSync('comic');
    final archive = Archive();
    for (var i = 1; i <= 10; i++) {
      archive.addFile(ArchiveFile('page$i.png', _png.length, _png));
    }
    // A macOS zip carries a resource fork for every page.
    archive.addFile(ArchiveFile('__MACOSX/._page1.png', 4, [0, 5, 22, 7]));
    final file = File('${dir.path}/c.cbz')
      ..writeAsBytesSync(ZipEncoder().encode(archive));

    final client = _MockClient();
    when(() => client.baseUrl).thenReturn('http://server');
    when(() => client.serverType).thenReturn(ServerType.jellyfin);
    when(() => client.itemsApi).thenReturn(_FakeItemsApi());
    when(() => client.userLibraryApi).thenReturn(_FakeUserLibraryApi());
    final getIt = GetIt.instance;
    getIt.registerSingleton<MediaServerClient>(client);
    getIt.registerSingleton<MediaServerClientFactory>(_FakeClientFactory());
    getIt.registerSingleton<OfflineRepository>(
      _FakeOfflineRepository(file.path),
    );
  });

  tearDown(() async {
    await GetIt.instance.reset();
    dir.deleteSync(recursive: true);
  });

  Future<void> settle(WidgetTester tester, String label) async {
    for (var i = 0; i < 50 && find.text(label).evaluate().isEmpty; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 20)),
      );
      await tester.pump();
    }
    expect(find.text(label), findsOneWidget);
  }

  Future<void> openComic(WidgetTester tester, String label) async {
    tester.view.physicalSize = const Size(1280, 720);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      const MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: BookReaderScreen(itemId: 'comic-1'),
      ),
    );
    await settle(tester, label);
  }

  double? pageViewPage(WidgetTester tester) =>
      tester.widget<PageView>(find.byType(PageView)).controller?.page;

  testWidgets('switching to two pages shows the spread holding the page', (
    tester,
  ) async {
    seed({_pageKey: 4});
    await openComic(tester, '5/10');
    expect(pageViewPage(tester), 4);

    // The cover stands alone, so page 5 shares a spread with page 4.
    await tester.tap(find.text('Two-page'));
    await tester.pump();
    await tester.pump();
    expect(find.text('4-5/10'), findsOneWidget);
    expect(pageViewPage(tester), 2);

    await tester.tap(find.text('Single'));
    await tester.pump();
    await tester.pump();
    expect(find.text('5/10'), findsOneWidget);
    expect(pageViewPage(tester), 4);
  });

  testWidgets('the vertical strip opens on the saved page and keeps it', (
    tester,
  ) async {
    seed({_pageKey: 6, 'book_reader_comic_layout': 'vertical'});
    await openComic(tester, '7/10');
    await tester.pump();
    final strip = tester.widget<ListView>(find.byType(ListView).first);
    expect(strip.controller!.offset, greaterThan(0));

    // The save that follows the jump keeps the page instead of the top.
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 600)),
    );
    await tester.pump(const Duration(milliseconds: 500));
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getInt(_pageKey), 6);
    expect(find.text('7/10'), findsOneWidget);
  });
}
