import 'dart:async';
import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../data/services/plugin_sync_service.dart';
import '../preference/preference_constants.dart';
import '../preference/user_preferences.dart';
import '../ui/theme/app_theme_controller.dart';
import '../util/overlay_color_palette.dart';
import 'preview_block_bounds.dart';

/// One preview option the editor can set, as `ready.options` lists it.
class PreviewOption {
  const PreviewOption({
    this.values,
    this.range,
    this.scenes,
    this.local = false,
    this.rangeAsText = true,
  });

  const PreviewOption.toggle({List<String>? scenes}) : this(scenes: scenes);

  final List<String>? values;
  final (int, int)? range;
  final List<String>? scenes;

  /// The blurs sync their number as text, and the bar's opacity as a number.
  final bool rangeAsText;

  /// A setting this app doesn't sync, so it's written straight to the
  /// preference rather than through the synced field readers.
  final bool local;

  bool get isToggle => values == null && range == null;

  Map<String, Object?> toJson() => {
    if (values != null) 'values': values,
    if (range case (final min, final max)) 'range': [min, max],
    if (isToggle) 'bool': true,
    if (scenes != null) 'scenes': scenes,
  };

  /// [value] as a synced field reader takes it, or null when it isn't one of
  /// this option's values.
  Object? wire(Object? value) {
    if (values != null) return values!.contains(value) ? value : null;
    if (range case (final min, final max)) {
      if (value is! num || value != value.roundToDouble()) return null;
      if (value < min || value > max) return null;
      return rangeAsText ? '${value.toInt()}' : value.toInt();
    }
    return value is bool ? value : null;
  }
}

const _details = ['details-movie', 'details-series'];

/// The scenes a theme's screen layouts draw. A person's page without a tree
/// is drawn in the details style.
const _treeScenes = [..._details, 'person'];

/// Every option this profile can preview: SCHEMA.md's layout keys with their
/// values, and the settings only the preview offers. The editor lists a
/// scene's options in this order.
Map<String, PreviewOption> previewOptionsFor(String profile) {
  final mobile = profile == 'mobile';
  // The on-screen keyboard is a TV's, and a TV player keeps its play buttons
  // on screen, as the settings offer them.
  final tv = profile == 'tv';
  return {
    'navbarPosition': PreviewOption(
      values: ['top', 'left', if (mobile) 'bottom'],
    ),
    'topNavbarStyle': const PreviewOption(
      values: ['classic', 'tabline', 'atlas'],
    ),
    'sidebarStyle': const PreviewOption(values: ['classic', 'reel', 'mosaic']),
    if (mobile)
      'bottomNavbarStyle': const PreviewOption(
        values: ['dock', 'split', 'strip'],
      ),
    'detailScreenStyle': const PreviewOption(
      values: [
        'classic',
        'modern',
        'spotlight',
        'nouveau',
        'minimalist',
        'stage',
        'premiere',
        'quickLook',
        'frost',
        'marquee',
      ],
      scenes: _treeScenes,
    ),
    'homeRowsStyle': const PreviewOption(
      values: ['v1', 'v2', 'carousel'],
      scenes: ['home'],
    ),
    'libraryStyle': const PreviewOption(
      values: ['classic', 'modern', 'docked'],
      scenes: ['library-video'],
    ),
    'musicLibraryStyle': const PreviewOption(
      values: ['classic', 'quickAccess', 'immersive'],
      scenes: ['library-music'],
    ),
    'bookLibraryStyle': const PreviewOption(
      values: ['classic', 'readingRoom', 'bookstore'],
      scenes: ['library-books'],
    ),
    'calendarStyle': const PreviewOption(
      values: ['agenda', 'countdown'],
      scenes: ['calendar'],
    ),
    'mediaBarMode': const PreviewOption(
      values: ['moonfin', 'makd', 'bookshelf', 'gallery', 'banner', 'aya', 'off'],
      scenes: ['home'],
    ),
    'mediaBarRowPeek': const PreviewOption.toggle(scenes: ['home']),
    // The bar darkens its art in the viewer's own color and strength, not
    // the theme's scrim, so these show it the way different viewers see it.
    'mediaBarOverlayColor': const PreviewOption(
      values: OverlayColorPalette.keys,
      scenes: ['home'],
    ),
    'mediaBarOpacity': const PreviewOption(
      range: (0, 100),
      rangeAsText: false,
      scenes: ['home'],
    ),
    'homeBackdropStyle': const PreviewOption(
      values: ['off', 'fullScreen', 'corner', 'top'],
      scenes: ['home'],
    ),
    'detailsBackdropEnabled': const PreviewOption.toggle(scenes: _details),
    'detailsScreenBlur': const PreviewOption(range: (0, 25), scenes: _details),
    'browsingBlur': const PreviewOption(
      range: (0, 25),
      scenes: ['library-video', 'library-music', 'library-books'],
    ),
    'detailExpandedTabs': const PreviewOption.toggle(scenes: _details),
    'posterSize': const PreviewOption(
      values: ['small', 'medium', 'large', 'extraLarge'],
      scenes: ['home'],
    ),
    'detailsBackdropSize': const PreviewOption(
      values: [
        UserPreferences.detailsBackdropFullScreen,
        UserPreferences.detailsBackdropFit,
      ],
      scenes: _details,
    ),
    'homeRowInfoOverlay': const PreviewOption.toggle(scenes: ['home']),
    if (tv)
      'keyboardStyle': const PreviewOption(
        values: ['native', 'classic', 'glass', 'docked'],
        scenes: ['search'],
      ),
    'trickplayMode': PreviewOption(
      values: [for (final mode in TrickplayMode.values) mode.name],
      scenes: const ['player'],
      local: true,
    ),
    if (!tv)
      'playerTransportPosition': PreviewOption(
        values: [for (final p in PlayerTransportPosition.values) p.name],
        scenes: const ['player'],
        local: true,
      ),
    if (mobile)
      'epgMobileView': const PreviewOption(
        values: ['list', 'grid'],
        scenes: ['livetv'],
      ),
  };
}

/// What [PreviewBridge.ready] tells the editor about the running preview.
typedef PreviewReady = ({
  String profile,
  String source,
  bool signedIn,
  List<String> scenes,
  String? licenseLine,
});

/// The app's side of the theme editor's messages: takes its commands, applies
/// them in order once the preview is ready, and answers.
class PreviewBridge {
  PreviewBridge({
    required this.origin,
    required this.post,
    required this.theme,
    required this.prefs,
    required this.sync,
    required this.openScene,
  }) {
    theme.addListener(_keepPreview);
  }

  static PreviewBridge? instance;

  /// The page's own origin, the only one the editor can talk from.
  final String origin;
  final void Function(Map<String, Object?> message) post;
  final AppThemeController theme;
  final UserPreferences prefs;
  final PluginSyncService sync;
  final Future<void> Function(String scene) openScene;

  List<Map<String, dynamic>>? _pending = [];
  Future<void> _chain = Future.value();
  Set<String> _scenes = const {};
  Map<String, PreviewOption> _options = const {};

  ThemeSpec? _spec;
  Map<String, dynamic>? _layout;
  bool _useLayout = false;
  final Map<String, Object> _picked = {};
  Map<String, Object?> _startSynced = const {};
  TrickplayMode _startTrickplay = TrickplayMode.single;
  PlayerTransportPosition _startTransport = PlayerTransportPosition.onScreen;
  bool _startScreens = false;
  bool _startMediaBar = false;

  /// The scene on screen and the option values it was last given. Some
  /// screens read a setting once when they open, so a change to one of the
  /// scene's options opens it again.
  String _scene = 'home';
  Map<String, Object?> _applied = const {};
  bool _appliedScreens = false;

  Timer? _blocksTimer;
  String? _sentBlocks;

  /// While a scene opens, the blocks on screen belong to neither scene.
  bool _opening = false;

  /// A message from the page. Anything not from the editor's own origin and
  /// window is dropped unread, and so is anything that isn't the preview's.
  void receive(String origin, bool fromParent, Object? data) {
    if (origin != this.origin || !fromParent) return;
    final Object? message;
    try {
      // Turns the browser's nested maps into the JSON shapes parsers expect.
      message = jsonDecode(jsonEncode(data));
    } catch (_) {
      return;
    }
    if (message is! Map<String, dynamic> ||
        message['type'] != 'moonfin-preview') {
      return;
    }
    final pending = _pending;
    if (pending != null) {
      pending.add(message);
    } else {
      _enqueue(message);
    }
  }

  /// Tells the editor what it can drive, then applies what it already sent.
  Future<void> ready(PreviewReady info) async {
    _scenes = info.scenes.toSet();
    _options = previewOptionsFor(info.profile);
    _startSynced = sync.localSyncedValues([
      for (final MapEntry(:key, :value) in _options.entries)
        if (!value.local) key,
      'homeBackdropEnabled',
    ])..removeWhere((_, value) => value == null);
    _startTrickplay = prefs.get(UserPreferences.trickPlayMode);
    _startTransport = prefs.get(UserPreferences.playerTransportPosition);
    _startScreens = _appliedScreens = prefs.get(
      UserPreferences.themeScreenLayouts,
    );
    _startMediaBar = prefs.get(UserPreferences.themeMediaBarLayout);
    _applied = _effective(_startSynced);
    // The editor shows the theme's own focus ring and colors. Both stay in
    // memory with every other preview write.
    await prefs.set(UserPreferences.focusColor, AppTheme.themeDefault);
    await prefs.set(UserPreferences.oledMode, OledMode.off);
    _send('ready', {
      'profile': info.profile,
      'source': info.source,
      'signedIn': info.signedIn,
      'scenes': info.scenes,
      'options': {
        for (final MapEntry(:key, :value) in _options.entries)
          key: value.toJson(),
      },
      'licenseLine': ?info.licenseLine,
    });
    _blocksTimer = Timer.periodic(
      const Duration(milliseconds: 250),
      (_) => _sendBlocks(),
    );
    final pending = _pending ?? const [];
    _pending = null;
    pending.forEach(_enqueue);
    await _chain;
  }

  void error(String code, String message) =>
      _send('error', {'code': code, 'message': message});

  void _enqueue(Map<String, dynamic> message) {
    _chain = _chain.then((_) => _handle(message)).catchError((Object e) {
      debugPrint('[Preview] $e');
    });
  }

  Future<void> _handle(Map<String, dynamic> message) async {
    final cmd = message['cmd'];
    if (message['v'] != 1 || cmd is! String) {
      return error('bad-message', "The app doesn't understand this message.");
    }
    switch (cmd) {
      case 'theme':
        return _applyTheme(message['theme']);
      case 'layout':
        final layout = message['layout'];
        if (layout != null && layout is! Map<String, dynamic>) {
          return error('bad-message', 'The layout has to be an object.');
        }
        _layout = layout as Map<String, dynamic>?;
        _useLayout = message['use'] == true;
        await _applyLayoutAndOptions();
        _send('applied', {'what': 'layout'});
      case 'options':
        final options = message['options'];
        if (options is! Map<String, dynamic>) {
          return error('bad-message', 'The options have to be an object.');
        }
        // Unknown keys and values are skipped one at a time, like a layout's.
        for (final MapEntry(:key, :value) in options.entries) {
          if (value == null) {
            _picked.remove(key);
          } else if (_options[key]?.wire(value) case final wire?) {
            _picked[key] = wire;
          }
        }
        await _applyLayoutAndOptions();
        _send('applied', {'what': 'options'});
      case 'scene':
        final scene = message['scene'];
        if (scene is! String || !_scenes.contains(scene)) {
          return error('unknown-scene', "The preview can't open \"$scene\".");
        }
        await _open(scene);
        _scene = scene;
        _send('scene', {'scene': scene});
      default:
        error('bad-message', 'Unknown command "$cmd".');
    }
  }

  void _applyTheme(Object? json) {
    final ThemeSpec spec;
    try {
      spec = ThemeSpec.fromJson(json as Map<String, dynamic>);
    } catch (e) {
      final reason = e is ThemeSpecParseException ? e.message : '$e';
      return error('bad-theme', "This theme can't be shown: $reason");
    }
    _spec = spec;
    theme.preview(spec);
    _redrawAll();
    _send('applied', {'what': 'theme'});
  }

  /// Builds every widget again. Many read the theme from [AppColorScheme] as
  /// they build without depending on it, so a preview alone misses them.
  static void _redrawAll() {
    void visit(Element element) {
      element.markNeedsBuild();
      element.visitChildren(visit);
    }

    WidgetsBinding.instance.rootElement?.visitChildren(visit);
  }

  /// A preference change can redraw the picked theme, so the preview goes
  /// back over it.
  void _keepPreview() {
    final spec = _spec;
    if (spec != null && !theme.previewing) theme.preview(spec);
  }

  /// Puts back what the preview started with, then the layout when it's in
  /// use, then the options on top.
  Future<void> _applyLayoutAndOptions() async {
    final overrides = <String, Object>{
      if (_useLayout) ...sync.themeLayoutValues(_layout),
      for (final MapEntry(:key, :value) in _picked.entries)
        if (_options[key]?.local == false) key: value,
    };
    final synced = {..._startSynced};
    // Home's backdrop switch follows a style that's set, as the picker has it.
    if (overrides.containsKey('homeBackdropStyle')) {
      synced.remove('homeBackdropEnabled');
    }
    final wire = {...synced, ...overrides};
    await sync.writeSyncedValues(wire);
    await prefs.set(
      UserPreferences.trickPlayMode,
      TrickplayMode.values.asNameMap()[_picked['trickplayMode']] ??
          _startTrickplay,
    );
    await prefs.set(
      UserPreferences.playerTransportPosition,
      PlayerTransportPosition.values
              .asNameMap()[_picked['playerTransportPosition']] ??
          _startTransport,
    );
    // Using the layout also draws the theme's own screen layouts.
    final screens = _useLayout || _startScreens;
    await prefs.set(UserPreferences.themeScreenLayouts, screens);
    await prefs.set(
      UserPreferences.themeMediaBarLayout,
      _useLayout || _startMediaBar,
    );
    final applied = _effective(wire);
    final changed = {
      for (final key in _options.keys)
        if (applied[key] != _applied[key]) key,
    };
    _applied = applied;
    final screensChanged = screens != _appliedScreens;
    _appliedScreens = screens;
    if (screensChanged && _treeScenes.contains(_scene) ||
        changed.any((key) {
          final scenes = _options[key]!.scenes;
          return scenes == null || scenes.contains(_scene);
        })) {
      await _open(_scene);
    }
  }

  Future<void> _open(String scene) async {
    _opening = true;
    try {
      await openScene(scene);
    } finally {
      _opening = false;
    }
  }

  /// Tells the editor where each layout tree block on screen sits, when that
  /// has changed since it was last told.
  void _sendBlocks() {
    if (_opening) return;
    final view = WidgetsBinding.instance.platformDispatcher.implicitView;
    final size = view == null
        ? Size.zero
        : view.physicalSize / view.devicePixelRatio;
    final fields = {
      'scene': _scene,
      'size': [size.width.round(), size.height.round()],
      'blocks': previewBlockRects(),
    };
    final json = jsonEncode(fields);
    if (json == _sentBlocks) return;
    _sentBlocks = json;
    _send('blocks', fields);
  }

  /// Every option's value with [wire] written, the local ones included.
  Map<String, Object?> _effective(Map<String, Object?> wire) => {
    ...wire,
    'trickplayMode': prefs.get(UserPreferences.trickPlayMode).name,
    'playerTransportPosition': prefs
        .get(UserPreferences.playerTransportPosition)
        .name,
  };

  void _send(String event, Map<String, Object?> fields) => post({
    'type': 'moonfin-preview',
    'v': 1,
    'event': event,
    ...fields,
  });

  void dispose() {
    _blocksTimer?.cancel();
    theme.removeListener(_keepPreview);
  }
}
