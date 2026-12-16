import 'package:custom_tv_text_field/custom_tv_text_field.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:server_core/server_core.dart';

import '../data/models/aggregated_library.dart';
import '../data/repositories/user_views_repository.dart';
import '../data/services/plugin_sync_service.dart';
import '../preference/user_preferences.dart';
import '../ui/navigation/destinations.dart';
import '../ui/screens/settings/live_preview/settings_live_preview.dart';
import '../ui/screens/settings/settings_side_panel.dart';
import '../ui/widgets/settings/settings_panel.dart';
import '../util/game_library.dart';
import '../util/live_tv_library.dart';
import '../util/platform_detection.dart';

/// The screens the theme editor can open, by the editor's scene ids, each a
/// real screen on whichever library the preview runs on.
class PreviewScenes {
  PreviewScenes(this.routes);

  static const playerRoute = '/preview/player';

  /// The editor's order, which is also the order `ready` reports them in.
  static const ids = [
    'home',
    'details-movie',
    'details-series',
    'person',
    'library-video',
    'library-music',
    'library-books',
    'player',
    'search',
    'livetv',
    'settings',
    'seerr',
    'calendar',
  ];

  /// The route behind each scene this library can show. Settings is a panel
  /// over Home, so its route is Home's.
  final Map<String, String> routes;

  List<String> get available => [
    for (final id in ids)
      if (routes.containsKey(id)) id,
  ];

  /// Finds a movie, a series, a person and the libraries to open on the
  /// active server. A scene whose content the library lacks is left out.
  static Future<PreviewScenes> resolve({required bool sample}) async {
    final getIt = GetIt.instance;
    final client = getIt<MediaServerClient>();
    final prefs = getIt<UserPreferences>();
    final kidsMode = prefs.get(UserPreferences.kidsModeEnabled);

    // A list only carries the cast when it's asked for, and the person scene
    // opens the first credit on these titles.
    Future<List<Map<String, dynamic>>> titles(String type) async {
      try {
        final page = await client.itemsApi.getItems(
          includeItemTypes: [type],
          recursive: true,
          sortBy: 'SortName',
          limit: 10,
          fields: 'People',
        );
        return [
          for (final item in (page['Items'] as List?) ?? const [])
            if (item is Map) Map<String, dynamic>.from(item),
        ];
      } catch (_) {
        return const [];
      }
    }

    final routes = <String, String>{
      'home': Destinations.home,
      'player': playerRoute,
      'settings': Destinations.home,
    };
    final movies = await titles('Movie');
    final shows = await titles('Series');
    if (movies.firstOrNull case final movie?) {
      routes['details-movie'] = Destinations.item(movie['Id'] as String);
      final word = '${movie['Name']}'.split(' ').first;
      routes['search'] =
          '${Destinations.search}?query=${Uri.encodeQueryComponent(word)}';
    }
    if (shows.firstOrNull case final series?) {
      routes['details-series'] = Destinations.item(series['Id'] as String);
    }
    final person = [
      for (final title in [...movies, ...shows])
        for (final credit in (title['People'] as List?) ?? const [])
          if (credit case {'Id': final String id} when id.isNotEmpty) id,
    ].firstOrNull;
    if (person != null) routes['person'] = Destinations.item(person);

    var libraries = const <AggregatedLibrary>[];
    try {
      libraries = await getIt<UserViewsRepository>().getUserViews();
      for (final (scene, types) in const [
        ('library-video', {'movies', 'tvshows'}),
        ('library-music', {'music'}),
        ('library-books', {'books'}),
      ]) {
        final library = libraries
            .where((l) => types.contains(l.collectionType.toLowerCase()))
            .firstOrNull;
        if (library == null) continue;
        routes[scene] = libraryRoute(
          library.id,
          library.collectionType,
          library.name,
          serverId: library.serverId,
        );
      }
    } catch (_) {}

    // A server user without Live TV has no Live TV view, and the server
    // would refuse the channel read.
    if (!kidsMode &&
        client.features.supportsLiveTv &&
        (sample || libraries.any(isLiveTvLibrary))) {
      try {
        final channels = await client.liveTvApi.getChannels(limit: 1);
        if ((channels['Items'] as List?)?.isNotEmpty ?? false) {
          routes['livetv'] = Destinations.liveTvGuide;
        }
      } catch (_) {}
    }

    final sync = getIt<PluginSyncService>();
    if (!kidsMode && (sample || sync.seerrAvailable)) {
      routes['seerr'] = Destinations.seerrDiscover;
    }
    if (sample || sync.calendarAvailable) {
      routes['calendar'] = Destinations.calendar;
    }
    return PreviewScenes(routes);
  }

  /// Opens [scene], closing whatever panel or keyboard the last one left up.
  /// Titles and people open over Home, the way the app opens them from a row.
  Future<void> open(GoRouter router, String scene) async {
    final route = routes[scene];
    if (route == null) return;
    CustomTVTextField.closeTopKeyboard();
    router.routerDelegate.navigatorKey.currentState?.popUntil(
      (r) => r is! PopupRoute,
    );
    final page = scene == 'person' || scene.startsWith('details-');
    final overHome = page || scene == 'settings';
    final target = overHome ? Destinations.home : route;
    // Going where the app already is keeps that screen, so opening a scene
    // again steps away first and the screen reads its settings afresh. Home
    // follows its settings as they change, and a second Home would start
    // while the first is still leaving.
    if (target != Destinations.home &&
        router.routerDelegate.currentConfiguration.uri == Uri.parse(target)) {
      router.go(target == playerRoute ? Destinations.home : playerRoute);
      await WidgetsBinding.instance.endOfFrame;
    }
    router.go(target);
    await WidgetsBinding.instance.endOfFrame;
    if (page) {
      router.push(route);
    } else if (scene == 'settings') {
      final context = router.routerDelegate.navigatorKey.currentContext;
      if (context != null && context.mounted) {
        SettingsPanel.open(context, const SettingsSidePanel());
      }
    }
    // The screen's own entry transition, so the editor hears of it once the
    // screen is up.
    await Future<void>.delayed(const Duration(milliseconds: 400));
    // The native style is the TV's own keyboard, which a browser can't show.
    if (scene == 'search' &&
        PlatformDetection.isTV &&
        GetIt.instance<UserPreferences>().get(UserPreferences.keyboardStyle) !=
            KeyboardStyle.native) {
      _openTvKeyboard(router);
    }
  }

  /// Search on a TV shows its on-screen keyboard, as it does once the field
  /// is picked with a remote.
  static void _openTvKeyboard(GoRouter router) {
    final root = router.routerDelegate.navigatorKey.currentContext;
    CustomTVTextFieldState? field;
    void visit(Element element) {
      if (field != null) return;
      if (element is StatefulElement &&
          element.state is CustomTVTextFieldState) {
        field = element.state as CustomTVTextFieldState;
        return;
      }
      element.visitChildren(visit);
    }

    if (root is Element) root.visitChildren(visit);
    field?.openKeyboard();
  }
}

/// The player over the media bar's first title mid-seek, with its seek bar,
/// trickplay strip and transport controls, as the settings live preview draws
/// it.
class PreviewPlayerScene extends StatelessWidget {
  const PreviewPlayerScene({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: Colors.black,
    body: ListenableBuilder(
      listenable: GetIt.instance<UserPreferences>(),
      // The preview reads settings once per build, so a change redraws it.
      builder: (context, _) => Center(
        child: SettingsPlayerPreview(
          key: UniqueKey(),
          focusedKey: 'trickplay_mode',
          asItem: true,
        ),
      ),
    ),
  );
}
