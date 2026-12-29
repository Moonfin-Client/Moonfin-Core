import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin/auth/models/user.dart';
import 'package:moonfin/auth/repositories/session_repository.dart';
import 'package:moonfin/auth/repositories/user_repository.dart';
import 'package:moonfin/data/models/aggregated_library.dart';
import 'package:moonfin/data/repositories/user_views_repository.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/preference/seerr_preferences.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/widgets/baked_gradient.dart';
import 'package:moonfin/ui/widgets/navigation_layout.dart';
import 'package:moonfin/ui/widgets/top_toolbar.dart';
import 'package:moonfin/util/game_library.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:playback_core/playback_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeUserRepository extends Fake implements UserRepository {
  @override
  User? get currentUser => null;

  @override
  Stream<User?> get currentUserStream => const Stream.empty();
}

class _FakeUserViewsRepository extends ChangeNotifier
    implements UserViewsRepository {
  List<AggregatedLibrary> views = [];

  @override
  Future<List<AggregatedLibrary>> getUserViews() async => views;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakePluginSyncService extends ChangeNotifier
    implements PluginSyncService {
  @override
  bool get seerrAvailable => false;

  @override
  bool get seerrEntryAvailable => false;

  @override
  bool get calendarAvailable => false;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeSessionRepository extends Fake implements SessionRepository {
  @override
  String? get activeUserId => null;
}

class _FakePlaybackManager extends Fake implements PlaybackManager {
  @override
  final PlayerState state = PlayerState();

  @override
  final QueueService queueService = QueueService();
}

const _movies = AggregatedLibrary(
  id: 'movies',
  name: 'Movies',
  collectionType: 'movies',
  serverId: 's1',
);

Widget _host(Widget chrome) {
  return MaterialApp(
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: Scaffold(body: chrome),
  );
}

final _homeButton = find.byKey(const ValueKey('toolbar_home'));

/// An unexpanded button holds only an icon, so finding a Text means the label
/// animated in.
final _homeLabel = find.descendant(
  of: _homeButton,
  matching: find.byType(Text),
);

FocusNode _homeFocusNode(WidgetTester tester) => tester
    .widget<Focus>(
      find.descendant(of: _homeButton, matching: find.byType(Focus)).first,
    )
    .focusNode!;

Future<TestGesture> _mouseOver(WidgetTester tester, Finder target) async {
  final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
  addTearDown(mouse.removePointer);
  await mouse.addPointer(location: Offset.zero);
  await mouse.moveTo(tester.getCenter(target));
  return mouse;
}

void main() {
  setUp(() async {
    // Hover only exists off TV, and the toolbar sizes itself from the form
    // factor.
    PlatformDetection.setInterfaceLayout(InterfaceLayout.desktop);
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    final getIt = GetIt.instance;
    getIt.registerSingleton<PreferenceStore>(store);
    getIt.registerSingleton<UserPreferences>(UserPreferences(store));
    getIt.registerSingleton<UserRepository>(_FakeUserRepository());
    getIt.registerSingleton<UserViewsRepository>(_FakeUserViewsRepository());
    getIt.registerSingleton<PluginSyncService>(_FakePluginSyncService());
    getIt.registerSingleton<SeerrPreferences>(
      SeerrPreferences(store, _FakeSessionRepository()),
    );
    getIt.registerSingleton<PlaybackManager>(_FakePlaybackManager());
    getIt.registerSingleton<GameLibraryRegistry>(GameLibraryRegistry());
  });

  tearDown(() async {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic);
    NavigationLayout.chromeFocusRoots.clear();
    await GetIt.instance.reset();
  });

  Future<void> pumpToolbar(
    WidgetTester tester, {
    bool showBackButton = false,
  }) async {
    tester.view.physicalSize = const Size(1600, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(_host(TopToolbar(showBackButton: showBackButton)));
  }

  testWidgets('a nav item expands on the frame the pointer arrives', (
    tester,
  ) async {
    await pumpToolbar(tester);
    expect(_homeLabel, findsNothing);

    await _mouseOver(tester, _homeButton);
    // No elapsed duration. A dwell timer would still be pending here.
    await tester.pump();

    expect(_homeLabel, findsOneWidget);
  });

  testWidgets('screen readers get one name for each button', (tester) async {
    final semantics = tester.ensureSemantics();
    await pumpToolbar(tester, showBackButton: true);

    for (final name in ['Account', 'Back', 'Home', 'Settings']) {
      expect(find.bySemanticsLabel(name), findsOneWidget, reason: name);
    }

    // The label an open button draws takes over from the hidden one.
    await _mouseOver(tester, _homeButton);
    await tester.pumpAndSettle();
    expect(find.bySemanticsLabel('Home'), findsOneWidget);
    semantics.dispose();
  });

  testWidgets('a nav item stays expanded while the pointer rests on it', (
    tester,
  ) async {
    await pumpToolbar(tester);

    final focusNode = _homeFocusNode(tester);
    focusNode.requestFocus();
    await tester.pump();

    await _mouseOver(tester, _homeButton);
    await tester.pump();
    expect(_homeLabel, findsOneWidget);

    // Losing focus must not take the hover with it, or the button goes dark
    // under a pointer that never moved.
    focusNode.unfocus();
    await tester.pump();

    expect(_homeLabel, findsOneWidget);
  });

  testWidgets('a nav item collapses once the pointer leaves', (tester) async {
    await pumpToolbar(tester);

    final mouse = await _mouseOver(tester, _homeButton);
    await tester.pump();
    expect(_homeLabel, findsOneWidget);

    await mouse.moveTo(const Offset(2000, 2000));
    await tester.pump();

    expect(_homeLabel, findsNothing);
  });

  testWidgets('the classic bar darkens only while the page is under it', (
    tester,
  ) async {
    final controller = ScrollController();
    addTearDown(controller.dispose);
    Future<void> pumpPage({required double height}) async {
      await tester.pumpWidget(
        _host(
          NavigationLayout(
            activeRoute: '/home',
            child: SingleChildScrollView(
              controller: controller,
              child: SizedBox(height: height),
            ),
          ),
        ),
      );
      await tester.pump();
    }

    double scrim() => tester
        .widget<AnimatedOpacity>(
          find
              .ancestor(
                of: find.byType(BakedGradient),
                matching: find.byType(AnimatedOpacity),
              )
              .first,
        )
        .opacity;

    await pumpPage(height: 5000);
    expect(scrim(), 0);

    controller.jumpTo(300);
    await tester.pump();
    expect(scrim(), 1);

    // A page that gets shorter goes back to the top without a scroll.
    await pumpPage(height: 100);
    expect(controller.offset, 0);
    expect(scrim(), 0);
  });

  // The app scales all text by the UI scale, so the test does too.
  for (final style in [TopNavbarStyle.classic, TopNavbarStyle.tabline]) {
    testWidgets('on TV Libraries lines up with the other ${style.name} labels '
        'at every UI scale', (tester) async {
      PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);
      (GetIt.instance<UserViewsRepository>() as _FakeUserViewsRepository)
          .views = [_movies];
      final prefs = GetIt.instance<UserPreferences>();
      await prefs.set(UserPreferences.topNavbarStyle, style);
      await prefs.set(UserPreferences.navbarAlwaysExpanded, true);
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

      for (final scale in DesktopUiScale.values) {
        await prefs.set(UserPreferences.desktopUiScale, scale);
        tester.platformDispatcher.textScaleFactorTestValue = scale.scaleFactor;
        await tester.pumpWidget(const SizedBox());
        await pumpToolbar(tester);
        await tester.pump();

        final home = tester.getRect(_homeLabel);
        final libraries = tester.getRect(find.text('Libraries'));
        expect(libraries.top, closeTo(home.top, 0.5), reason: scale.name);
        expect(libraries.height, home.height, reason: scale.name);
      }
    });
  }

  testWidgets('the libraries label stays out while its dropdown is open', (
    tester,
  ) async {
    (GetIt.instance<UserViewsRepository>() as _FakeUserViewsRepository).views =
        [_movies];
    await pumpToolbar(tester);
    await tester.pump();

    final librariesButton = find.byKey(const ValueKey('toolbar_libraries'));
    final librariesLabel = find.descendant(
      of: librariesButton,
      matching: find.text('Libraries'),
    );
    final mouse = await _mouseOver(tester, librariesButton);
    await tester.pump();
    await mouse.down(tester.getCenter(librariesButton));
    await mouse.up();
    await tester.pump();
    expect(find.text('Movies'), findsOneWidget);

    // Collapsing the label would recenter the toolbar and slide the menu out
    // from under a pointer heading down into it.
    await mouse.moveTo(const Offset(2000, 2000));
    await tester.pump();

    expect(librariesLabel, findsOneWidget);
  });

  testWidgets("a TV toolbar keeps only its own margin from the screen's sides", (
    tester,
  ) async {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);
    tester.view.padding = const FakeViewPadding(left: 48, right: 48);
    await pumpToolbar(tester);

    final overscan = find.byWidgetPredicate(
      (widget) =>
          widget is Padding &&
          widget.padding ==
              const EdgeInsets.symmetric(horizontal: 48, vertical: 27),
    );
    expect(tester.getTopLeft(overscan).dx, 0);
    expect(tester.getTopRight(overscan).dx, 1600);
  });
}
