import 'dart:convert';
import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/auth/repositories/session_repository.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/preference/seerr_preferences.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/preview/preview_bridge.dart';
import 'package:moonfin/ui/theme/app_theme_controller.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockSession extends Mock implements SessionRepository {}

const _origin = 'https://media.example';
const _themes = 'packages/design/test/fixtures/themes';

Map<String, dynamic> _themeFixture(String path) =>
    jsonDecode(File('$_themes/$path').readAsStringSync())
        as Map<String, dynamic>;

Map<String, Object?> _cmd(String cmd, [Map<String, Object?> fields = const {}]) =>
    {'type': 'moonfin-preview', 'v': 1, 'cmd': cmd, ...fields};

/// Reads the accent as it builds, the way most of the app does.
class _AccentProbe extends StatelessWidget {
  const _AccentProbe();

  @override
  Widget build(BuildContext context) => ColoredBox(color: AppColorScheme.accent);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late UserPreferences prefs;
  late AppThemeController theme;
  late PreviewBridge bridge;
  late List<Map<String, Object?>> sent;
  late List<String> opened;

  setUp(() async {
    SharedPreferences.setMockInitialValues({'pref_last_server_id': 'srv1'});
    final store = PreferenceStore();
    await store.init();
    prefs = UserPreferences(store);
    GetIt.instance.registerSingleton<UserPreferences>(prefs);
    final session = _MockSession();
    when(() => session.activeUserId).thenReturn('user1');
    GetIt.instance.registerSingleton<SeerrPreferences>(
      SeerrPreferences(store, session),
    );
    theme = AppThemeController.fromPreferences(prefs);
    sent = [];
    opened = [];
    bridge = PreviewBridge(
      origin: _origin,
      post: sent.add,
      theme: theme,
      prefs: prefs,
      sync: PluginSyncService(prefs, store),
      openScene: (scene) async => opened.add(scene),
    );
  });

  tearDown(() async {
    bridge.dispose();
    ThemeRegistry.setActiveById(ThemeRegistry.moonfinId);
    await GetIt.instance.reset();
  });

  Future<void> ready({List<String> scenes = const ['home', 'search']}) =>
      bridge.ready((
        profile: 'mobile',
        source: 'sample',
        signedIn: false,
        scenes: scenes,
        licenseLine: 'Sample titles: CC BY.',
      ));

  /// Lets queued commands run.
  Future<void> settle() => Future<void>.delayed(Duration.zero);

  Iterable<Map<String, Object?>> events(String event) =>
      sent.where((m) => m['event'] == event);

  group('message checks', () {
    test('drops messages from another origin or another window', () async {
      await ready();
      bridge.receive('https://evil.example', true, _cmd('scene', {'scene': 'home'}));
      bridge.receive(_origin, false, _cmd('scene', {'scene': 'home'}));
      await settle();
      expect(opened, isEmpty);
      expect(sent.where((m) => m['event'] != 'ready'), isEmpty);
    });

    test('ignores messages that are not the preview protocol', () async {
      await ready();
      bridge.receive(_origin, true, 'hello');
      bridge.receive(_origin, true, {'type': 'something-else', 'cmd': 'scene'});
      await settle();
      expect(sent.where((m) => m['event'] != 'ready'), isEmpty);
    });

    test('answers a malformed or unknown command with bad-message', () async {
      await ready();
      bridge.receive(_origin, true, {'type': 'moonfin-preview', 'v': 2, 'cmd': 'scene'});
      bridge.receive(_origin, true, {'type': 'moonfin-preview', 'v': 1});
      bridge.receive(_origin, true, _cmd('dance'));
      bridge.receive(_origin, true, _cmd('options', {'options': 'all'}));
      await settle();
      expect(events('error').map((e) => e['code']), List.filled(4, 'bad-message'));
    });
  });

  test('queues commands until ready, then applies them in order', () async {
    bridge.receive(_origin, true, _cmd('scene', {'scene': 'search'}));
    bridge.receive(
      _origin,
      true,
      _cmd('theme', {'theme': _themeFixture('good/fixture_neon_pulse.theme.json')}),
    );
    await settle();
    expect(sent, isEmpty);
    expect(opened, isEmpty);

    await ready();
    expect(sent.map((m) => m['event']), ['ready', 'scene', 'applied']);
    expect(opened, ['search']);
    expect(sent.every((m) => m['type'] == 'moonfin-preview' && m['v'] == 1), isTrue);
  });

  test('ready reports the scenes, the options and the license line', () async {
    await ready();
    final message = events('ready').single;
    expect(message['profile'], 'mobile');
    expect(message['source'], 'sample');
    expect(message['signedIn'], isFalse);
    expect(message['scenes'], ['home', 'search']);
    expect(message['licenseLine'], 'Sample titles: CC BY.');
    final options = message['options'] as Map<String, Object?>;
    expect(
      options.keys,
      containsAll(PluginSyncService.themeLayoutKeys),
    );
    expect(options['detailsScreenBlur'], {
      'range': [0, 25],
      'scenes': ['details-movie', 'details-series'],
    });
    expect(options['detailsBackdropEnabled'], containsPair('bool', true));
    expect(
      (options['navbarPosition'] as Map)['values'],
      ['top', 'left', 'bottom'],
    );
    expect(options.keys, containsAll(['trickplayMode', 'epgMobileView']));
    expect(previewOptionsFor('tv').keys, isNot(contains('bottomNavbarStyle')));
    expect(
      previewOptionsFor('tv')['navbarPosition']!.values,
      isNot(contains('bottom')),
    );
    // Each only where the app has it.
    expect(options.keys, isNot(contains('keyboardStyle')));
    expect(previewOptionsFor('tv').keys, contains('keyboardStyle'));
    expect(options.keys, contains('playerTransportPosition'));
    expect(
      previewOptionsFor('tv').keys,
      isNot(contains('playerTransportPosition')),
    );
  });

  group('theme', () {
    test('draws a theme that parses without saving it', () async {
      await ready();
      final before = prefs.get(UserPreferences.customThemeId);
      bridge.receive(
        _origin,
        true,
        _cmd('theme', {'theme': _themeFixture('good/fixture_neon_pulse.theme.json')}),
      );
      await settle();
      expect(events('applied').single['what'], 'theme');
      expect(theme.previewing, isTrue);
      expect(theme.activeSpec.id, 'fixture_neon_pulse');
      expect(prefs.get(UserPreferences.customThemeId), before);
    });

    test('a bad theme gets bad-theme and the last good one stays', () async {
      await ready();
      bridge.receive(
        _origin,
        true,
        _cmd('theme', {'theme': _themeFixture('good/fixture_neon_pulse.theme.json')}),
      );
      for (final bad in [
        _themeFixture('bad/schema_version_3.theme.json'),
        _themeFixture('bad/missing_color.theme.json'),
        'not a theme',
      ]) {
        bridge.receive(_origin, true, _cmd('theme', {'theme': bad}));
      }
      await settle();
      final errors = events('error').toList();
      expect(errors.map((e) => e['code']), List.filled(3, 'bad-theme'));
      expect(errors.first['message'], contains('schemaVersion'));
      expect(theme.activeSpec.id, 'fixture_neon_pulse');
    });

    test('keeps the preview up when a setting redraws the picked theme', () async {
      await ready();
      bridge.receive(
        _origin,
        true,
        _cmd('theme', {'theme': _themeFixture('good/fixture_neon_pulse.theme.json')}),
      );
      await settle();
      theme.setByThemeId(VisualThemeId.glass);
      expect(theme.activeSpec.id, 'fixture_neon_pulse');
    });
  });

  testWidgets('a theme redraws what reads it as it builds', (tester) async {
    await tester.pumpWidget(const _AccentProbe());
    Color drawn() => tester.widget<ColoredBox>(find.byType(ColoredBox)).color;
    final before = drawn();
    final neon = _themeFixture('good/fixture_neon_pulse.theme.json');
    await tester.runAsync(() async {
      await ready();
      bridge.receive(_origin, true, _cmd('theme', {'theme': neon}));
      await settle();
    });
    await tester.pump();
    expect(drawn(), isNot(before));
    expect(drawn(), AppColorScheme.accent);
  });

  test('an unknown scene gets unknown-scene', () async {
    await ready();
    bridge.receive(_origin, true, _cmd('scene', {'scene': 'livetv'}));
    bridge.receive(_origin, true, _cmd('scene', {'scene': 'moon'}));
    await settle();
    expect(events('error').map((e) => e['code']), ['unknown-scene', 'unknown-scene']);
    expect(opened, isEmpty);
  });

  group('layout and options', () {
    final layout = {
      'global': {'detailScreenStyle': 'premiere', 'posterSize': 'small'},
      'mobile': {'posterSize': 'large', 'navbarPosition': 'bottom'},
      'tv': {'sidebarStyle': 'reel'},
    };

    test('a layout in use applies global then this profile', () async {
      await prefs.set(UserPreferences.detailScreenStyle, DetailScreenStyle.modern);
      await ready();
      bridge.receive(_origin, true, _cmd('layout', {'layout': layout, 'use': true}));
      await settle();
      expect(events('applied').single['what'], 'layout');
      expect(prefs.get(UserPreferences.detailScreenStyle), DetailScreenStyle.premiere);
      expect(prefs.get(UserPreferences.posterSize), PosterSize.large);
      expect(prefs.get(UserPreferences.sidebarStyle), SidebarStyle.classic);

      bridge.receive(_origin, true, _cmd('layout', {'layout': layout, 'use': false}));
      await settle();
      expect(prefs.get(UserPreferences.detailScreenStyle), DetailScreenStyle.modern);
      expect(
        prefs.get(UserPreferences.posterSize),
        UserPreferences.posterSize.defaultValue,
      );
    });

    test('options go over the layout, and null takes one off', () async {
      await ready();
      bridge.receive(_origin, true, _cmd('layout', {'layout': layout, 'use': true}));
      bridge.receive(
        _origin,
        true,
        _cmd('options', {
          'options': {
            'detailScreenStyle': 'frost',
            'detailsScreenBlur': 12,
            'trickplayMode': 'strip',
            'sidebarStyle': 'sideways',
            'madeUp': true,
          },
        }),
      );
      await settle();
      expect(prefs.get(UserPreferences.detailScreenStyle), DetailScreenStyle.frost);
      expect(prefs.get(UserPreferences.detailsBackgroundBlurAmount), 12);
      expect(prefs.get(UserPreferences.trickPlayMode), TrickplayMode.strip);
      expect(prefs.get(UserPreferences.sidebarStyle), SidebarStyle.classic);

      bridge.receive(
        _origin,
        true,
        _cmd('options', {
          'options': {'detailScreenStyle': null, 'trickplayMode': null},
        }),
      );
      await settle();
      expect(prefs.get(UserPreferences.detailScreenStyle), DetailScreenStyle.premiere);
      expect(prefs.get(UserPreferences.trickPlayMode), TrickplayMode.single);
      expect(events('applied').map((e) => e['what']), ['layout', 'options', 'options']);
    });

    test("using the layout draws the theme's screens", () async {
      expect(
        previewOptionsFor('tv')['detailScreenStyle']!.values,
        contains('marquee'),
      );
      await ready(scenes: const ['home', 'details-movie']);
      bridge.receive(_origin, true, _cmd('scene', {'scene': 'details-movie'}));
      await settle();
      opened.clear();
      // Nothing else changes, so only the screens open the page again.
      final empty = {'global': <String, Object?>{}};

      bridge.receive(_origin, true, _cmd('layout', {'layout': empty, 'use': true}));
      await settle();
      expect(prefs.get(UserPreferences.themeScreenLayouts), isTrue);
      expect(opened, ['details-movie']);

      bridge.receive(_origin, true, _cmd('layout', {'layout': empty, 'use': false}));
      await settle();
      expect(prefs.get(UserPreferences.themeScreenLayouts), isFalse);
      expect(opened, ['details-movie', 'details-movie']);
    });

    // Quick Look is picked when a title's page opens, and the guide reads
    // its view once, so a change has to open the scene again to show.
    test('a change to the scene on screen opens it again', () async {
      await ready(scenes: const ['home', 'details-movie']);
      bridge.receive(_origin, true, _cmd('scene', {'scene': 'details-movie'}));
      await settle();
      opened.clear();
      void option(String key, Object? value) => bridge.receive(
        _origin,
        true,
        _cmd('options', {
          'options': {key: value},
        }),
      );

      option('mediaBarMode', 'gallery');
      await settle();
      expect(opened, isEmpty, reason: 'the media bar is on Home only');
      option('detailScreenStyle', 'quickLook');
      await settle();
      expect(opened, ['details-movie']);
      option('detailScreenStyle', 'quickLook');
      await settle();
      expect(opened, ['details-movie'], reason: 'nothing changed');
      option('navbarPosition', 'left');
      await settle();
      expect(opened, ['details-movie', 'details-movie']);
      expect(events('applied').length, 4);
    });
  });
}
