import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/models/media_bar_slide_item.dart';
import 'package:moonfin/data/models/media_bar_state.dart';
import 'package:moonfin/data/services/background_service.dart';
import 'package:moonfin/data/viewmodels/media_bar_view_model.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screensaver/screensaver_controller.dart';
import 'package:moonfin/ui/widgets/media_bar.dart';
import 'package:moonfin/ui/widgets/mediabar/aya_media_bar.dart';
import 'package:moonfin/ui/widgets/mediabar/banner_media_bar.dart';
import 'package:moonfin/ui/widgets/mediabar/makd_classic.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:playback_core/playback_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../support/artwork_fixture.dart';

class _Backdrops extends Mock implements BackgroundService {}

class _ViewModel extends ChangeNotifier implements MediaBarViewModel {
  @override
  final List<MediaBarSlideItem> items = const [
    MediaBarSlideItem(
      itemId: 'a',
      serverId: 's',
      title: 'Alpha Centauri',
      overview:
          'A long way from home, a crew learns that the stars keep their own '
          'time, and that every signal they send home arrives too late.',
      backdropUrl: 'http://server/a/backdrop',
      thumbUrl: 'http://server/a/thumb',
      bannerUrl: 'http://server/a/banner',
      logoUrl: 'http://server/a/logo',
      officialRating: 'PG-13',
      year: 2020,
      genres: ['Drama', 'Science Fiction', 'Mystery'],
      runtime: Duration(minutes: 125),
      communityRating: 7.6,
      criticRating: 88,
      newRelease: MediaBarNewReleaseInfo(
        kind: MediaBarNewRelease.newMovie,
        tagline: 'Every signal arrives too late.',
      ),
    ),
    MediaBarSlideItem(
      itemId: 'b',
      serverId: 's',
      title: 'Bravo',
      overview: 'The second one.',
      backdropUrl: 'http://server/b/backdrop',
      logoUrl: 'http://server/b/logo',
      year: 2021,
      itemType: 'Series',
      childCount: 3,
    ),
    MediaBarSlideItem(
      itemId: 'c',
      serverId: 's',
      title: 'Charlie',
      backdropUrl: 'http://server/c/backdrop',
      year: 2022,
    ),
  ];

  @override
  MediaBarState get state => MediaBarReady(items);

  @override
  Map<String, double> ratingsFor(String itemId) => const {};

  @override
  Future<void> ensureRatings(String itemId) async {}

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// The look's media bar trees, as the editor's preset writes them.
Map<String, dynamic> _lookTrees(String look) =>
    (jsonDecode(
              File(
                'packages/design/test/fixtures/themes/good/'
                'looks_$look.theme.json',
              ).readAsStringSync(),
            )
            as Map<String, dynamic>)['screens']['mediaBar']
        as Map<String, dynamic>;

typedef _Case = ({
  String name,
  InterfaceLayout layout,
  Size size,
  NavbarPosition navbar,
  TopNavbarStyle topStyle,
  double peek,
});

const List<_Case> _cases = [
  (
    name: 'TV with the sidebar',
    layout: InterfaceLayout.tv,
    size: Size(1920, 1080),
    navbar: NavbarPosition.left,
    topStyle: TopNavbarStyle.classic,
    peek: 0,
  ),
  (
    name: 'TV with the top bar',
    layout: InterfaceLayout.tv,
    size: Size(1920, 1080),
    navbar: NavbarPosition.top,
    topStyle: TopNavbarStyle.classic,
    peek: 0,
  ),
  (
    name: 'TV with a peeking row',
    layout: InterfaceLayout.tv,
    size: Size(1920, 1080),
    navbar: NavbarPosition.left,
    topStyle: TopNavbarStyle.classic,
    peek: 160,
  ),
  (
    name: 'desktop',
    layout: InterfaceLayout.desktop,
    size: Size(1440, 900),
    navbar: NavbarPosition.top,
    topStyle: TopNavbarStyle.classic,
    peek: 0,
  ),
  (
    name: 'desktop with Tabline',
    layout: InterfaceLayout.desktop,
    size: Size(1440, 900),
    navbar: NavbarPosition.top,
    topStyle: TopNavbarStyle.tabline,
    peek: 0,
  ),
  (
    name: 'phone',
    layout: InterfaceLayout.phone,
    size: Size(390, 844),
    navbar: NavbarPosition.top,
    topStyle: TopNavbarStyle.classic,
    peek: 0,
  ),
];

/// A picture with a different color at every spot, so a crop or an offset
/// that moves the art by a pixel shows up.
Future<File> _patternPng(Directory dir) async {
  final recorder = ui.PictureRecorder();
  final canvas = ui.Canvas(recorder);
  const w = 1920.0, h = 1080.0;
  canvas.drawRect(
    const ui.Rect.fromLTWH(0, 0, w, h),
    ui.Paint()
      ..shader = ui.Gradient.linear(
        const ui.Offset(0, 0),
        const ui.Offset(w, h),
        [const ui.Color(0xFF203A80), const ui.Color(0xFFC07030)],
      ),
  );
  final stripe = ui.Paint()..color = const ui.Color(0x55FFFFFF);
  for (var x = 0.0; x < w; x += 97) {
    canvas.drawRect(ui.Rect.fromLTWH(x, 0, 11, h), stripe);
  }
  for (var y = 0.0; y < h; y += 61) {
    canvas.drawRect(ui.Rect.fromLTWH(0, y, w, 7), stripe);
  }
  final image = await recorder.endRecording().toImage(w.toInt(), h.toInt());
  final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
  image.dispose();
  final file = File('${dir.path}/pattern.png');
  await file.writeAsBytes(bytes!.buffer.asUint8List(), flush: true);
  return file;
}

void main() {
  late UserPreferences prefs;
  late Directory temp;
  final moonfin = ThemeRegistry.resolveById(ThemeRegistry.moonfinId);
  final out = Platform.environment['LOOK_PARITY_OUT'];

  setUpAll(() async {
    temp = await Directory.systemTemp.createTemp('moonfin-looks');
    CachedNetworkImageProvider.defaultCacheManager = FakeArtworkCacheManager(
      await _patternPng(temp),
    );
  });

  tearDownAll(() => temp.delete(recursive: true));

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    prefs = UserPreferences(store);
    await prefs.set(UserPreferences.mediaBarAutoAdvance, false);
    final manager = PlaybackManager();
    GetIt.instance
      ..registerSingleton<UserPreferences>(prefs)
      ..registerSingleton<BackgroundService>(_Backdrops())
      ..registerSingleton<PlaybackManager>(manager)
      ..registerSingleton<PlaybackArbiter>(PlaybackArbiter())
      ..registerSingleton<ScreensaverController>(
        ScreensaverController(prefs, manager),
      );
  });

  tearDown(() async {
    FocusManager.instance.highlightStrategy = FocusHighlightStrategy.automatic;
    ThemeRegistry.setActiveById(ThemeRegistry.moonfinId);
    PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic);
    GetIt.instance<ScreensaverController>().dispose();
    GetIt.instance<PlaybackManager>().dispose();
    await GetIt.instance.reset();
  });

  /// The bar's pixels once its art has loaded and every motion has ended.
  Future<(Uint8List, Uint8List)> shot(
    WidgetTester tester,
    String look,
    _Case c, {
    Map<String, dynamic>? trees,
    bool focused = false,
    void Function()? inspect,
  }) async {
    tester.view.physicalSize = c.size;
    tester.view.devicePixelRatio = 1;
    PlatformDetection.setInterfaceLayout(c.layout);
    await prefs.set(UserPreferences.mediaBarMode, look);
    await prefs.set(UserPreferences.navbarPosition, c.navbar);
    await prefs.set(UserPreferences.topNavbarStyle, c.topStyle);
    await prefs.set(UserPreferences.themeMediaBarLayout, trees != null);
    ThemeRegistry.setActiveSpec(
      trees == null
          ? moonfin
          : ThemeSpec.fromJson({
              ...moonfin.toStoredJson(),
              'screens': {'mediaBar': trees},
            }),
    );
    PaintingBinding.instance.imageCache.clear();
    final key = GlobalKey();
    final focus = FocusNode();
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: const [Locale('en')],
        home: Scaffold(
          body: RepaintBoundary(
            key: key,
            // Home draws the Banner bar with its own widget.
            child: look == 'banner' && trees == null
                ? BannerMediaBar(
                    viewModel: _ViewModel(),
                    prefs: prefs,
                    height: c.size.height,
                    focusNode: focus,
                    onOpen: (_) {},
                    onPlay: (_) {},
                  )
                : MediaBar(
                    viewModel: _ViewModel(),
                    prefs: prefs,
                    height: c.size.height,
                    rowPeek: c.peek,
                    focusNode: focus,
                  ),
          ),
        ),
      ),
    );
    if (focused) {
      // A remote's focus, so the rings show.
      FocusManager.instance.highlightStrategy =
          FocusHighlightStrategy.alwaysTraditional;
      focus.requestFocus();
    }
    await tester.runAsync(() async {
      for (var i = 0; i < 40; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 20));
        await tester.pump();
      }
    });
    await tester.pump(const Duration(seconds: 15));
    await tester.pump(const Duration(seconds: 1));
    inspect?.call();
    final pixels = await tester.runAsync(() async {
      final boundary =
          key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
      final image = await boundary.toImage();
      final raw = await image.toByteData(
        format: ui.ImageByteFormat.rawStraightRgba,
      );
      final png = await image.toByteData(format: ui.ImageByteFormat.png);
      image.dispose();
      return (raw!.buffer.asUint8List(), png!.buffer.asUint8List());
    });
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 2));
    focus.dispose();
    tester.view.reset();
    return pixels!;
  }

  Future<void> expectSame(
    String name,
    (Uint8List, Uint8List) builtIn,
    (Uint8List, Uint8List) look,
    Size size,
  ) async {
    var differ = 0;
    var left = size.width.toInt(), top = size.height.toInt();
    var right = -1, bottom = -1;
    final a = builtIn.$1, b = look.$1;
    for (var i = 0; i < a.length && i < b.length; i += 4) {
      if (a[i] != b[i] ||
          a[i + 1] != b[i + 1] ||
          a[i + 2] != b[i + 2] ||
          a[i + 3] != b[i + 3]) {
        differ++;
        final x = (i ~/ 4) % size.width.toInt();
        final y = (i ~/ 4) ~/ size.width.toInt();
        if (x < left) left = x;
        if (x > right) right = x;
        if (y < top) top = y;
        if (y > bottom) bottom = y;
      }
    }
    if (out != null) {
      final file = name.replaceAll(RegExp('[^a-z0-9]+'), '_');
      Directory(out).createSync(recursive: true);
      File('$out/${file}_builtin.png').writeAsBytesSync(builtIn.$2);
      File('$out/${file}_look.png').writeAsBytesSync(look.$2);
    }
    expect(
      differ,
      0,
      reason:
          '$name: $differ pixels differ, between ($left, $top) and '
          '($right, $bottom)',
    );
  }

  for (final look in const ['moonfin', 'makd', 'aya', 'banner']) {
    group('the $look look draws its built-in bar', () {
      for (final c in _cases) {
        for (final focused in const [false, true]) {
          final name = '$look ${c.name}${focused ? ' focused' : ''}';
          testWidgets(name, (tester) async {
            final builtIn = await shot(tester, look, c, focused: focused);
            final drawn = await shot(
              tester,
              look,
              c,
              trees: _lookTrees(look),
              focused: focused,
            );
            await expectSame(name, builtIn, drawn, c.size);
          });
        }
      }
    });
  }

  Finder marks(String kind) => switch (kind) {
    'bars' => find.byType(MediaBarIndicatorBars),
    'dots' => find.byWidgetPredicate(
      (w) => w.runtimeType.toString() == '_IndicatorDots',
    ),
    'makd' => find.byType(MakdDots),
    _ => find.byType(BannerDots),
  };

  group('a look draws the slide marks its tree asks for', () {
    for (final (look, style, own) in const [
      ('makd', 'bars', 'makd'),
      ('aya', 'dots', 'bars'),
      ('banner', 'bars', 'banner'),
    ]) {
      testWidgets('$look with $style', (tester) async {
        final trees = _lookTrees(look);
        final global = trees['global'] as Map<String, dynamic>;
        trees['global'] = {
          ...global,
          'children': [
            for (final child in global['children'] as List)
              child is Map && child['block'] == 'dots'
                  ? {...child, 'style': style}
                  : child,
          ],
        };
        await shot(
          tester,
          look,
          _cases.first,
          trees: trees,
          inspect: () {
            expect(marks(style), findsOneWidget);
            expect(marks(own), findsNothing);
          },
        );
      });
    }
  });
}
