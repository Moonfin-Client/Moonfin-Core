import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/models/media_bar_slide_item.dart';
import 'package:moonfin/data/models/media_bar_state.dart';
import 'package:moonfin/data/services/background_service.dart';
import 'package:moonfin/data/viewmodels/media_bar_view_model.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/media_bar_style.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screensaver/screensaver_controller.dart';
import 'package:moonfin/ui/widgets/bounded_network_image.dart';
import 'package:moonfin/ui/widgets/media_bar.dart';
import 'package:moonfin/ui/widgets/mediabar/aya_media_bar.dart';
import 'package:moonfin/ui/widgets/mediabar/makd_classic.dart';
import 'package:moonfin/ui/widgets/mediabar/media_bar_layout.dart';
import 'package:moonfin/ui/widgets/mediabar/media_bar_nav_arrow.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:playback_core/playback_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Backdrops extends Mock implements BackgroundService {}

class _ViewModel extends ChangeNotifier implements MediaBarViewModel {
  _ViewModel([this.items = _three]);

  static const _three = [
    MediaBarSlideItem(
      itemId: 'a',
      serverId: 's',
      title: 'A',
      year: 2020,
      overview: 'The first one.',
    ),
    MediaBarSlideItem(itemId: 'b', serverId: 's', title: 'B', year: 2021),
    MediaBarSlideItem(itemId: 'c', serverId: 's', title: 'C', year: 2022),
  ];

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

ThemeSpec _withBar(Object tree) => ThemeSpec.fromJson({
  ...ThemeRegistry.resolveById(ThemeRegistry.moonfinId).toStoredJson(),
  'screens': {
    'mediaBar': {'tv': tree},
  },
});

const _withButtons = {
  'type': 'overlay',
  'children': [
    {'block': 'backdrop', 'scrim': 'start'},
    {
      'type': 'column',
      'align': 'start',
      'children': ['logo', 'info', 'overview', 'buttons'],
    },
    {'block': 'dots', 'style': 'bars', 'align': 'bottom'},
  ],
};

void main() {
  late UserPreferences prefs;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    prefs = UserPreferences(store);
    await prefs.set(UserPreferences.mediaBarAutoAdvance, false);
    await prefs.set(
      UserPreferences.mediaBarMode,
      UserPreferences.mediaBarModeMakd,
    );
    await prefs.set(UserPreferences.themeMediaBarLayout, true);
    PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);
    final manager = PlaybackManager();
    GetIt.instance
      ..registerSingleton<BackgroundService>(_Backdrops())
      ..registerSingleton<PlaybackManager>(manager)
      ..registerSingleton<PlaybackArbiter>(PlaybackArbiter())
      ..registerSingleton<ScreensaverController>(
        ScreensaverController(prefs, manager),
      );
  });

  tearDown(() async {
    ThemeRegistry.setActiveById(ThemeRegistry.moonfinId);
    PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic);
    GetIt.instance<ScreensaverController>().dispose();
    GetIt.instance<PlaybackManager>().dispose();
    await GetIt.instance.reset();
  });

  Future<FocusNode> pumpBar(
    WidgetTester tester,
    Object tree, {
    Size size = const Size(1920, 1080),
    _ViewModel? viewModel,
    double rowPeek = 0,
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    ThemeRegistry.setActiveSpec(_withBar(tree));
    final focus = FocusNode();
    addTearDown(focus.dispose);
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: const [Locale('en')],
        home: Scaffold(
          body: MediaBar(
            viewModel: viewModel ?? _ViewModel(),
            prefs: prefs,
            height: size.height,
            rowPeek: rowPeek,
            focusNode: focus,
          ),
        ),
      ),
    );
    focus.requestFocus();
    await tester.pump();
    return focus;
  }

  Future<void> unmount(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 2));
  }

  int slide(WidgetTester tester) => tester
      .widget<MediaBarIndicatorBars>(find.byType(MediaBarIndicatorBars))
      .current;

  Future<void> press(WidgetTester tester, LogicalKeyboardKey key) async {
    await tester.sendKeyEvent(key);
    await tester.pump();
  }

  testWidgets('a theme tree draws in place of the picked mode', (tester) async {
    await pumpBar(tester, _withButtons);
    expect(drawnMediaBarStyle(prefs), MediaBarStyle.moonfin);
    expect(find.byType(MediaBarTreeButtons), findsOneWidget);
    expect(find.byType(MakdDots), findsNothing);
    expect(find.text('The first one.'), findsOneWidget);
    await unmount(tester);
  });

  testWidgets('its buttons take Left and Right before the slides do', (
    tester,
  ) async {
    await pumpBar(tester, _withButtons);
    await press(tester, LogicalKeyboardKey.arrowRight);
    await press(tester, LogicalKeyboardKey.arrowRight);
    expect(slide(tester), 0, reason: 'Info to Play to Favorite');
    await press(tester, LogicalKeyboardKey.arrowRight);
    expect(slide(tester), 1, reason: 'Right past Favorite turns the slide');
    await unmount(tester);
  });

  testWidgets('without buttons Right turns the slide at once', (tester) async {
    await pumpBar(tester, {
      'type': 'overlay',
      'children': [
        'logo',
        {'block': 'dots', 'style': 'bars'},
      ],
    });
    await press(tester, LogicalKeyboardKey.arrowRight);
    expect(slide(tester), 1);
    await unmount(tester);
  });

  testWidgets('arrows a tree leaves out sit at the edges', (tester) async {
    await pumpBar(tester, {
      'type': 'overlay',
      'children': ['logo'],
    });
    final arrows = tester.widget<MediaBarTreeArrows>(
      find.byType(MediaBarTreeArrows),
    );
    expect(arrows.pair, isFalse);
    final rect = tester.getRect(find.byType(MediaBarTreeArrows));
    expect(rect.width, greaterThan(1800), reason: 'they span the bar');
    await unmount(tester);
  });

  testWidgets('pair arrows sit together where the tree puts them', (
    tester,
  ) async {
    await pumpBar(tester, {
      'type': 'overlay',
      'children': [
        'logo',
        {'block': 'arrows', 'style': 'pair', 'align': 'bottomEnd'},
      ],
    });
    final rect = tester.getRect(find.byType(MediaBarTreeArrows));
    expect(rect.width, lessThan(200));
    expect(rect.right, greaterThan(1800));
    expect(rect.bottom, greaterThan(1000));
    await unmount(tester);
  });

  testWidgets('its blocks shrink to keep clear of a peeking row', (
    tester,
  ) async {
    await pumpBar(tester, {
      'type': 'overlay',
      'height': 0.8,
      'children': [
        {
          'type': 'column',
          'align': 'bottomStart',
          'children': ['logo', 'info', 'overview', 'buttons'],
        },
      ],
    }, rowPeek: 850);
    expect(tester.takeException(), isNull);
    expect(
      tester.getRect(find.byType(MediaBarTreeButtons)).bottom,
      lessThanOrEqualTo(1080 - 850),
    );
    await unmount(tester);
  });

  testWidgets('a long slideshow shrinks its dots to a narrow bar', (
    tester,
  ) async {
    await pumpBar(
      tester,
      {
        'type': 'overlay',
        'children': ['logo', 'dots'],
      },
      size: const Size(800, 600),
      viewModel: _ViewModel([
        for (var i = 0; i < 60; i++)
          MediaBarSlideItem(itemId: '$i', serverId: 's', title: '$i'),
      ]),
    );
    expect(tester.takeException(), isNull);
    expect(
      tester.getRect(find.byType(FittedBox)).width,
      lessThanOrEqualTo(800),
    );
    await unmount(tester);
  });

  testWidgets('its backdrop shows the thumb at the position the tree names', (
    tester,
  ) async {
    await pumpBar(
      tester,
      {
        'type': 'overlay',
        'children': [
          {'block': 'backdrop', 'image': 'thumb', 'position': 'top'},
          'logo',
        ],
      },
      viewModel: _ViewModel(const [
        MediaBarSlideItem(
          itemId: 'a',
          serverId: 's',
          title: 'A',
          backdropUrl: 'http://server/backdrop',
          thumbUrl: 'http://server/thumb',
        ),
      ]),
    );
    expect(mediaBarArtImage(prefs), 'thumb');
    final art = tester
        .widgetList<BoundedNetworkImage>(find.byType(BoundedNetworkImage))
        .where((image) => image.imageUrl.contains('server/'));
    expect(art.single.imageUrl, 'http://server/thumb');
    expect(art.single.alignment, Alignment.topCenter);
    await unmount(tester);
  });

  testWidgets('without the theme layout the picked mode draws', (tester) async {
    await prefs.set(UserPreferences.themeMediaBarLayout, false);
    ThemeRegistry.setActiveSpec(_withBar(_withButtons));
    expect(activeMediaBarLayout(prefs), isNull);
    expect(drawnMediaBarStyle(prefs), MediaBarStyle.makd);
    await prefs.set(UserPreferences.themeMediaBarLayout, true);
    await prefs.set(
      UserPreferences.mediaBarMode,
      UserPreferences.mediaBarModeOff,
    );
    expect(activeMediaBarLayout(prefs), isNull, reason: 'Off stays off');
  });
}
