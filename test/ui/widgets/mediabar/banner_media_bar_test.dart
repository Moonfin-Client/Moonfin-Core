import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin/data/models/media_bar_slide_item.dart';
import 'package:moonfin/data/models/media_bar_state.dart';
import 'package:moonfin/data/viewmodels/media_bar_view_model.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/navigation/app_router.dart';
import 'package:moonfin/ui/navigation/destinations.dart';
import 'package:moonfin/ui/widgets/bounded_network_image.dart';
import 'package:moonfin/ui/widgets/mediabar/banner_media_bar.dart';
import 'package:moonfin/ui/widgets/rating_display.dart';
import 'package:moonfin/ui/widgets/top_toolbar.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:playback_core/playback_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _ViewModel extends ChangeNotifier implements MediaBarViewModel {
  _ViewModel(MediaBarSlideItem item, [List<MediaBarSlideItem> more = const []])
    : items = [item, ...more];

  @override
  final List<MediaBarSlideItem> items;

  @override
  MediaBarState get state => MediaBarReady(items);

  @override
  Map<String, double> ratingsFor(String itemId) => const {};

  @override
  Future<void> ensureRatings(String itemId) async {}

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

// Issue #1265: the Banner bar shows an item's banner art where it has one,
// leaving off the title it already carries.
void main() {
  late UserPreferences prefs;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    prefs = UserPreferences(store);
    await prefs.set(UserPreferences.mediaBarAutoAdvance, false);
    // The top bar's height asks whether music is playing.
    GetIt.instance.registerSingleton<PlaybackManager>(PlaybackManager());
  });

  tearDown(() async {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic);
    GetIt.instance<PlaybackManager>().dispose();
    await GetIt.instance.reset();
  });

  Future<void> pumpBar(WidgetTester tester, MediaBarSlideItem item) async {
    tester.view.physicalSize = const Size(1920, 1080);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: const [Locale('en')],
        home: Scaffold(
          body: BannerMediaBar(
            viewModel: _ViewModel(item),
            prefs: prefs,
            height: 240,
            onOpen: (_) {},
            onPlay: (_) {},
          ),
        ),
      ),
    );
  }

  Iterable<String> imageUrls(WidgetTester tester) => tester
      .widgetList<BoundedNetworkImage>(find.byType(BoundedNetworkImage))
      .map((image) => image.imageUrl);

  const withBanner = MediaBarSlideItem(
    itemId: 'show',
    serverId: 'server',
    title: 'The Show',
    year: 2020,
    backdropUrl: 'http://server/backdrop',
    bannerUrl: 'http://server/banner',
  );

  testWidgets('a banner replaces the backdrop and the title on desktop', (
    tester,
  ) async {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.desktop);
    await pumpBar(tester, withBanner);

    expect(imageUrls(tester), ['http://server/banner', 'http://server/banner']);
    final whole = tester
        .widgetList<BoundedNetworkImage>(find.byType(BoundedNetworkImage))
        .where((image) => image.blurSigma == 0);
    expect(whole.single.fit, BoxFit.contain);
    expect(find.text('The Show'), findsNothing);
    expect(find.text('2020'), findsOneWidget);
  });

  testWidgets('an item without a banner keeps its backdrop and title', (
    tester,
  ) async {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.desktop);
    await pumpBar(
      tester,
      const MediaBarSlideItem(
        itemId: 'film',
        serverId: 'server',
        title: 'The Film',
        backdropUrl: 'http://server/backdrop',
      ),
    );

    expect(imageUrls(tester), ['http://server/backdrop']);
    expect(find.text('The Film'), findsOneWidget);
  });

  // Issue #2941: the top bar is drawn over Home, so the banner starts below it.
  testWidgets('the banner starts below the top bar on desktop', (tester) async {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.desktop);
    double frameTop() => tester.getTopLeft(find.byType(BannerFrame)).dy;

    // A bottom navbar kept from the phone layout draws as the top bar here.
    for (final position in [NavbarPosition.top, NavbarPosition.bottom]) {
      await prefs.set(UserPreferences.navbarPosition, position);
      await pumpBar(tester, withBanner);
      expect(
        frameTop(),
        TopToolbar.heightFor(tester.element(find.byType(BannerMediaBar))),
      );
    }

    await prefs.set(UserPreferences.navbarPosition, NavbarPosition.left);
    await pumpBar(tester, withBanner);
    expect(frameTop(), 0);
  });

  testWidgets('the backdrop decodes at the width the bar precaches it at', (
    tester,
  ) async {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.desktop);
    await pumpBar(
      tester,
      const MediaBarSlideItem(
        itemId: 'film',
        serverId: 'server',
        title: 'The Film',
        backdropUrl: 'http://server/backdrop',
      ),
    );

    final backdrop = tester.widget<BoundedNetworkImage>(
      find.byType(BoundedNetworkImage),
    );
    expect(backdrop.memCacheWidth, 1920);
  }, variant: TargetPlatformVariant.only(TargetPlatform.macOS));

  testWidgets('a phone keeps the backdrop even when there is a banner', (
    tester,
  ) async {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.phone);
    await prefs.set(UserPreferences.navbarPosition, NavbarPosition.bottom);
    await pumpBar(tester, withBanner);

    expect(imageUrls(tester), ['http://server/backdrop']);
    expect(find.text('The Show'), findsOneWidget);
  });

  testWidgets('Select only opens the item when the press started on the bar', (
    tester,
  ) async {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.desktop);
    final opened = <String>[];
    final menu = FocusNode();
    final bar = FocusNode();
    addTearDown(menu.dispose);
    addTearDown(bar.dispose);
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: const [Locale('en')],
        home: Scaffold(
          body: Column(
            children: [
              Focus(focusNode: menu, child: const SizedBox(height: 10)),
              BannerMediaBar(
                viewModel: _ViewModel(withBanner),
                prefs: prefs,
                height: 240,
                focusNode: bar,
                onOpen: (item) => opened.add(item.itemId),
                onPlay: (_) {},
              ),
            ],
          ),
        ),
      ),
    );

    // A menu takes the press, then hands focus to the bar while it's held.
    menu.requestFocus();
    await tester.pump();
    await tester.sendKeyDownEvent(LogicalKeyboardKey.select);
    bar.requestFocus();
    await tester.pump();
    await tester.sendKeyRepeatEvent(LogicalKeyboardKey.select);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.select);
    expect(opened, isEmpty);

    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    expect(opened, ['show']);
  });

  testWidgets('the bar holds its slide while a route covers Home', (
    tester,
  ) async {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.desktop);
    await prefs.set(UserPreferences.mediaBarAutoAdvance, true);
    await prefs.set(UserPreferences.mediaBarIntervalMs, 5000);
    appRouter.routerDelegate.currentConfiguration = appRouter.configuration
        .findMatch(Uri.parse(Destinations.home));
    addTearDown(
      () => appRouter.routerDelegate.currentConfiguration =
          RouteMatchList.empty,
    );
    tester.view.physicalSize = const Size(1920, 1080);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final navigator = GlobalKey<NavigatorState>();
    await tester.pumpWidget(
      MaterialApp(
        navigatorKey: navigator,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: const [Locale('en')],
        home: Scaffold(
          body: BannerMediaBar(
            viewModel: _ViewModel(
              const MediaBarSlideItem(
                itemId: 'first',
                serverId: 'server',
                title: 'First',
              ),
              const [
                MediaBarSlideItem(
                  itemId: 'second',
                  serverId: 'server',
                  title: 'Second',
                ),
              ],
            ),
            prefs: prefs,
            height: 240,
            onOpen: (_) {},
            onPlay: (_) {},
          ),
        ),
      ),
    );

    unawaited(
      navigator.currentState!.push(
        MaterialPageRoute<void>(builder: (_) => const SizedBox()),
      ),
    );
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 6));
    expect(find.text('Second', skipOffstage: false), findsNothing);

    navigator.currentState!.pop();
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 5));
    await tester.pump();
    expect(find.text('Second'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('on TV the slides only turn while the bar has focus', (
    tester,
  ) async {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);
    await prefs.set(UserPreferences.mediaBarAutoAdvance, true);
    await prefs.set(UserPreferences.mediaBarIntervalMs, 5000);
    appRouter.routerDelegate.currentConfiguration = appRouter.configuration
        .findMatch(Uri.parse(Destinations.home));
    addTearDown(
      () => appRouter.routerDelegate.currentConfiguration =
          RouteMatchList.empty,
    );
    tester.view.physicalSize = const Size(1920, 1080);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final rows = FocusNode();
    final bar = FocusNode();
    addTearDown(rows.dispose);
    addTearDown(bar.dispose);
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: const [Locale('en')],
        home: Scaffold(
          body: Column(
            children: [
              Focus(focusNode: rows, child: const SizedBox(height: 10)),
              BannerMediaBar(
                viewModel: _ViewModel(
                  const MediaBarSlideItem(
                    itemId: 'first',
                    serverId: 'server',
                    title: 'First',
                  ),
                  const [
                    MediaBarSlideItem(
                      itemId: 'second',
                      serverId: 'server',
                      title: 'Second',
                    ),
                    MediaBarSlideItem(
                      itemId: 'third',
                      serverId: 'server',
                      title: 'Third',
                    ),
                  ],
                ),
                prefs: prefs,
                height: 240,
                focusNode: bar,
                onOpen: (_) {},
                onPlay: (_) {},
              ),
            ],
          ),
        ),
      ),
    );
    rows.requestFocus();
    await tester.pump(const Duration(seconds: 6));
    expect(find.text('First'), findsOneWidget);

    // Coming back starts a full interval rather than finishing the old one.
    bar.requestFocus();
    await tester.pump(const Duration(seconds: 4));
    expect(find.text('First'), findsOneWidget);
    await tester.pump(const Duration(seconds: 2));
    expect(find.text('Second'), findsOneWidget);

    rows.requestFocus();
    await tester.pump(const Duration(seconds: 6));
    expect(find.text('Second'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
  });

  test('media bar ratings drop scores outside their scale', () {
    RatingsRow? row(double? community, int? critic) => RatingsRow.forMediaBar(
      item: MediaBarSlideItem(
        itemId: 'film',
        serverId: 'server',
        title: 'Film',
        communityRating: community,
        criticRating: critic,
      ),
      ratings: const {},
      prefs: prefs,
    );

    expect(row(0, 0), isNull);
    expect(row(11, 120), isNull);
    expect(row(7.5, 0)?.communityRating, 7.5);
    expect(row(7.5, 0)?.criticRating, isNull);
    expect(row(null, 88)?.criticRating, 88);
  });
}
