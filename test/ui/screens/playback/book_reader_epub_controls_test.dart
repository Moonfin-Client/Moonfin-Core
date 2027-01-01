import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/database/offline_database.dart';
import 'package:moonfin/data/repositories/offline_repository.dart';
import 'package:moonfin/data/services/media_server_client_factory.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/ui/screens/playback/book_reader_screen.dart';
import 'package:moonfin/ui/widgets/reader/epub_js_view.dart';
import 'package:moonfin/ui/widgets/reader/reader_chrome_bar.dart';
import 'package:moonfin/ui/widgets/reader/reader_search_bar.dart';
import 'package:moonfin/util/platform_detection.dart';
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
    'Name': 'Novel',
    'Type': 'Book',
    'Path': '/books/n.epub',
  };
}

class _FakeUserLibraryApi extends Fake implements UserLibraryApi {
  @override
  dynamic noSuchMethod(Invocation invocation) => Future<void>.value();
}

/// The book is a downloaded file, so it opens without the network.
class _FakeOfflineRepository extends Fake implements OfflineRepository {
  final String path;

  _FakeOfflineRepository(this.path);

  @override
  Future<DownloadedItem?> getItem(String itemId) async => DownloadedItem(
    itemId: itemId,
    serverId: 'http://server',
    type: 'Book',
    name: 'Novel',
    localFilePath: path,
    metadataJson: '{}',
    downloadStatus: 2,
    downloadProgress: 1,
    fileSizeBytes: 0,
    playbackPositionTicks: 0,
    progressSynced: true,
    qualityPreset: 'original',
    downloadSource: 'manual',
  );
}

/// Stands in for the web view, which has no implementation in tests.
class _FakeWebViewPlatform extends InAppWebViewPlatform {
  @override
  PlatformInAppWebViewWidget createPlatformInAppWebViewWidget(
    PlatformInAppWebViewWidgetCreationParams params,
  ) => _FakeWebView(params);
}

class _FakeWebView extends PlatformInAppWebViewWidget {
  _FakeWebView(super.params) : super.implementation();

  @override
  Widget build(BuildContext context) => const SizedBox.expand();

  @override
  T controllerFromPlatform<T>(PlatformInAppWebViewController controller) =>
      throw UnimplementedError();

  @override
  void dispose() {}
}

List<int> _epub() {
  final archive = Archive();
  void add(String name, String text) {
    final bytes = utf8.encode(text);
    archive.addFile(ArchiveFile(name, bytes.length, bytes));
  }

  add('META-INF/container.xml', '''
<?xml version="1.0"?>
<container version="1.0" xmlns="urn:oasis:names:tc:opendocument:xmlns:container">
  <rootfiles><rootfile full-path="book.opf" media-type="application/oebps-package+xml"/></rootfiles>
</container>''');
  add('book.opf', '''
<?xml version="1.0"?>
<package xmlns="http://www.idpf.org/2007/opf" version="3.0">
  <manifest>
    <item id="c1" href="c1.xhtml" media-type="application/xhtml+xml"/>
    <item id="c2" href="c2.xhtml" media-type="application/xhtml+xml"/>
  </manifest>
  <spine><itemref idref="c1"/><itemref idref="c2"/></spine>
</package>''');
  for (final n in [1, 2]) {
    add('c$n.xhtml', '''
<html xmlns="http://www.w3.org/1999/xhtml"><head><title>Chapter $n</title></head>
<body><p>${'Words of chapter $n. ' * 40}</p></body></html>''');
  }
  return ZipEncoder().encode(archive);
}

final _webViewPlatforms = TargetPlatformVariant({
  TargetPlatform.android,
  TargetPlatform.iOS,
});

void main() {
  late Directory dir;

  setUp(() async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    InAppWebViewPlatform.instance = _FakeWebViewPlatform();
    dir = Directory.systemTemp.createTempSync('epub');
    final file = File('${dir.path}/n.epub')..writeAsBytesSync(_epub());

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

  EpubJsView page(WidgetTester tester) =>
      tester.widget<EpubJsView>(find.byType(EpubJsView));

  Future<void> openBook(WidgetTester tester, {bool ready = true}) async {
    await tester.pumpWidget(
      const MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: BookReaderScreen(itemId: 'novel-1'),
      ),
    );
    for (
      var i = 0;
      i < 250 && find.byType(EpubJsView).evaluate().isEmpty;
      i++
    ) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 20)),
      );
      await tester.pump();
    }
    if (ready) {
      page(tester).onReady(2, false);
      await tester.pump();
      // The slider works once the page has said where it is.
      page(tester).onRelocated(
        const EpubJsLocation(
          cfi: 'epubcfi(/6/2!/4/2/1:0)',
          sectionIndex: 0,
          fraction: 0.5,
        ),
      );
      await tester.pump();
      expect(find.byType(ReaderBottomBar), findsOneWidget);
    }
  }

  double opacityOf<T extends Widget>(WidgetTester tester) => tester
      .widget<AnimatedOpacity>(
        find
            .ancestor(
              of: find.byType(T),
              matching: find.byType(AnimatedOpacity),
            )
            .first,
      )
      .opacity;

  void expectBars(WidgetTester tester, {required bool shown}) {
    expect(opacityOf<ReaderTopBar>(tester), shown ? 1 : 0);
    expect(opacityOf<ReaderBottomBar>(tester), shown ? 1 : 0);
  }

  Future<void> waitForHide(WidgetTester tester) async {
    await tester.pump(const Duration(seconds: 5));
    await tester.pump(const Duration(milliseconds: 300));
  }

  /// Lets the save that follows a page's place run out.
  Future<void> close(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 5));
  }

  testWidgets('the bars hide on their own, and a tap in the middle brings '
      'them back for a while', (tester) async {
    await openBook(tester);
    expectBars(tester, shown: true);
    await tester.pump(const Duration(seconds: 3));
    expectBars(tester, shown: true);
    await waitForHide(tester);
    expectBars(tester, shown: false);

    page(tester).onToggleChrome();
    await tester.pump();
    expectBars(tester, shown: true);
    await waitForHide(tester);
    expectBars(tester, shown: false);
    await close(tester);
  }, variant: _webViewPlatforms);

  testWidgets('the bars wait for the page to show', (tester) async {
    await openBook(tester, ready: false);
    await waitForHide(tester);
    expect(opacityOf<ReaderTopBar>(tester), 1);

    page(tester).onReady(2, false);
    await waitForHide(tester);
    expectBars(tester, shown: false);
    await close(tester);
  }, variant: _webViewPlatforms);

  testWidgets('the bars stay while a finger is on them', (tester) async {
    await openBook(tester);
    final finger = await tester.startGesture(
      tester.getCenter(find.byType(ReaderBottomBar)),
    );
    await waitForHide(tester);
    expectBars(tester, shown: true);

    await finger.up();
    await waitForHide(tester);
    expectBars(tester, shown: false);
    await close(tester);
  }, variant: _webViewPlatforms);

  testWidgets('the bars stay while the mouse is over them', (tester) async {
    await openBook(tester);
    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    addTearDown(mouse.removePointer);
    await mouse.addPointer(location: const Offset(400, 300));
    await mouse.moveTo(tester.getCenter(find.byType(ReaderTopBar)));
    await waitForHide(tester);
    expectBars(tester, shown: true);

    await mouse.moveTo(const Offset(400, 300));
    await waitForHide(tester);
    expectBars(tester, shown: false);
    await close(tester);
  }, variant: _webViewPlatforms);

  testWidgets('the bars stay while search is open', (tester) async {
    await openBook(tester);
    final search = tester.widget<ReaderTopBar>(find.byType(ReaderTopBar));
    await tester.tap(find.byTooltip('Search'));
    await waitForHide(tester);
    expectBars(tester, shown: true);

    search.onSearch!();
    await waitForHide(tester);
    expectBars(tester, shown: false);
    await close(tester);
  }, variant: _webViewPlatforms);

  for (final panel in ['Contents', 'Reading settings']) {
    testWidgets('the bars stay under the $panel panel', (tester) async {
      await openBook(tester);
      await tester.tap(find.byTooltip(panel));
      await waitForHide(tester);
      await waitForHide(tester);
      expectBars(tester, shown: true);

      Navigator.of(tester.element(find.byType(ReaderTopBar))).pop();
      await waitForHide(tester);
      await waitForHide(tester);
      expectBars(tester, shown: false);
      await close(tester);
    }, variant: _webViewPlatforms);
  }

  testWidgets('the bars stay up for a screen reader', (tester) async {
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(accessibleNavigation: true);
    addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
    await openBook(tester);
    await waitForHide(tester);
    expectBars(tester, shown: true);
    await close(tester);
  }, variant: _webViewPlatforms);

  testWidgets('a screen reader turned on mid-book brings the bars back', (
    tester,
  ) async {
    void screenReader({required bool on}) =>
        tester.platformDispatcher.accessibilityFeaturesTestValue =
            FakeAccessibilityFeatures(accessibleNavigation: on);
    addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
    await openBook(tester);
    await waitForHide(tester);
    expectBars(tester, shown: false);

    screenReader(on: true);
    await tester.pump();
    await tester.pump();
    expectBars(tester, shown: true);
    await waitForHide(tester);
    expectBars(tester, shown: true);

    screenReader(on: false);
    await tester.pump();
    await tester.pump();
    expectBars(tester, shown: true);
    await waitForHide(tester);
    expectBars(tester, shown: false);
    await close(tester);
  }, variant: _webViewPlatforms);

  group('with a keyboard', () {
    setUp(() => PlatformDetection.setInterfaceLayout(InterfaceLayout.desktop));
    tearDown(
      () => PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic),
    );
    final windows = TargetPlatformVariant.only(TargetPlatform.windows);

    bool keyboardIsOnSlider() =>
        FocusManager.instance.primaryFocus?.context
            ?.findAncestorWidgetOfExactType<Slider>() !=
        null;

    Future<void> press(WidgetTester tester, LogicalKeyboardKey key) async {
      await tester.sendKeyEvent(key);
      await tester.pump();
    }

    testWidgets('hidden bars give it back to the page', (tester) async {
      await openBook(tester);
      await press(tester, LogicalKeyboardKey.tab);
      expect(keyboardIsOnSlider(), isTrue);

      await waitForHide(tester);
      expectBars(tester, shown: false);
      expect(keyboardIsOnSlider(), isFalse);
      await press(tester, LogicalKeyboardKey.tab);
      expect(keyboardIsOnSlider(), isFalse);
      await close(tester);
    }, variant: windows);

    testWidgets('Enter on the page shows and hides the bars', (tester) async {
      await openBook(tester);
      await waitForHide(tester);
      expectBars(tester, shown: false);

      await press(tester, LogicalKeyboardKey.enter);
      expectBars(tester, shown: true);
      await press(tester, LogicalKeyboardKey.enter);
      expectBars(tester, shown: false);

      await press(tester, LogicalKeyboardKey.enter);
      await press(tester, LogicalKeyboardKey.tab);
      expect(keyboardIsOnSlider(), isTrue);
      await press(tester, LogicalKeyboardKey.enter);
      expectBars(tester, shown: true);
      await close(tester);
    }, variant: windows);

    testWidgets('Enter presses the search buttons', (tester) async {
      await openBook(tester);
      tester.widget<ReaderTopBar>(find.byType(ReaderTopBar)).onSearch!();
      await tester.pump();
      expect(find.byType(ReaderSearchBar), findsOneWidget);

      final closeButton = find.descendant(
        of: find.byType(ReaderSearchBar),
        matching: find.byIcon(Icons.close),
      );
      Focus.of(tester.element(closeButton)).requestFocus();
      await tester.pump();
      await press(tester, LogicalKeyboardKey.enter);
      expect(find.byType(ReaderSearchBar), findsNothing);
      expectBars(tester, shown: true);
      await close(tester);
    }, variant: windows);

    testWidgets('Enter works after a click on the page', (tester) async {
      await openBook(tester);
      // The Windows page view takes the keyboard once it's clicked.
      final view = tester.element(find.byType(EpubJsView));
      final viewFocus = FocusNode();
      addTearDown(viewFocus.dispose);
      viewFocus.attach(view).reparent(parent: Focus.of(view));
      viewFocus.requestFocus();
      await waitForHide(tester);
      expectBars(tester, shown: false);
      expect(viewFocus.hasPrimaryFocus, isTrue);

      await press(tester, LogicalKeyboardKey.enter);
      expectBars(tester, shown: true);
      await close(tester);
    }, variant: windows);

    testWidgets('the bars stay while it is on them', (tester) async {
      await openBook(tester);
      await press(tester, LogicalKeyboardKey.tab);
      for (var i = 0; i < 3; i++) {
        await tester.pump(const Duration(seconds: 3));
        await press(tester, LogicalKeyboardKey.arrowRight);
      }
      expectBars(tester, shown: true);
      await waitForHide(tester);
      expectBars(tester, shown: false);
      await close(tester);
    }, variant: windows);

    testWidgets('turning pages does not keep the bars up', (tester) async {
      await openBook(tester);
      await tester.pump(const Duration(seconds: 3));
      await press(tester, LogicalKeyboardKey.arrowRight);
      await tester.pump(const Duration(seconds: 2));
      expectBars(tester, shown: false);
      await close(tester);
    }, variant: windows);
  });

  group('on TV', () {
    setUp(() => PlatformDetection.setInterfaceLayout(InterfaceLayout.tv));
    tearDown(
      () => PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic),
    );

    testWidgets('the remote keeps the bars up, and gets the page back once '
        'they hide', (tester) async {
      bool remoteIsOnBars() =>
          FocusManager.instance.primaryFocus?.context
              ?.findAncestorWidgetOfExactType<ReaderTopBar>() !=
          null;

      await openBook(tester);
      for (var i = 0; i < 3; i++) {
        await tester.pump(const Duration(seconds: 3));
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
        await tester.pump();
      }
      expectBars(tester, shown: true);
      expect(remoteIsOnBars(), isTrue);

      await waitForHide(tester);
      expectBars(tester, shown: false);
      expect(remoteIsOnBars(), isFalse);

      await tester.sendKeyEvent(LogicalKeyboardKey.select);
      await tester.pump();
      expectBars(tester, shown: true);
      await close(tester);
    }, variant: TargetPlatformVariant.only(TargetPlatform.android));
  });

  testWidgets('keeping the comic bars up leaves books alone', (tester) async {
    SharedPreferences.setMockInitialValues(<String, Object>{
      'book_reader_comic_auto_hide': false,
    });
    await openBook(tester);
    await waitForHide(tester);
    expectBars(tester, shown: false);
    await close(tester);
  }, variant: _webViewPlatforms);

  testWidgets('the chapter reader on Linux keeps its bars', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: BookReaderScreen(itemId: 'novel-1'),
      ),
    );
    for (
      var i = 0;
      i < 250 && find.byType(ReaderBottomBar).evaluate().isEmpty;
      i++
    ) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 20)),
      );
      await tester.pump();
    }
    await waitForHide(tester);
    expectBars(tester, shown: true);
    await close(tester);
  }, variant: TargetPlatformVariant.only(TargetPlatform.linux));
}
