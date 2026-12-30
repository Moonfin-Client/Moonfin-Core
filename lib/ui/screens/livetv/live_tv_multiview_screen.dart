import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';

import '../../../data/services/log_service.dart';
import '../../../data/viewmodels/live_tv_guide_view_model.dart';
import '../../../l10n/app_localizations.dart';
import '../../../playback/media_kit_player_backend.dart';
import '../../../playback/multiview/multiview_controller.dart';
import '../../../playback/multiview/multiview_player.dart';
import '../../../preference/user_preferences.dart';
import '../../../util/focus/dpad_keys.dart';
import '../../../util/platform_detection.dart';
import '../../screensaver/screensaver_controller.dart';
import '../../widgets/overlay_sheet.dart';
import '../../widgets/track_selector_dialog.dart';

/// Where each of [count] tiles goes in [size]: two share the longer side,
/// three are one large and two small, four are two by two.
@visibleForTesting
List<Rect> multiviewLayout(int count, Size size) {
  final Size(width: w, height: h) = size;
  final portrait = h > w;
  return switch (count) {
    0 => const [],
    1 => [Offset.zero & size],
    2 when portrait => [
      Rect.fromLTWH(0, 0, w, h / 2),
      Rect.fromLTWH(0, h / 2, w, h / 2),
    ],
    2 => [
      Rect.fromLTWH(0, 0, w / 2, h),
      Rect.fromLTWH(w / 2, 0, w / 2, h),
    ],
    3 when portrait => [
      Rect.fromLTWH(0, 0, w, h * 2 / 3),
      Rect.fromLTWH(0, h * 2 / 3, w / 2, h / 3),
      Rect.fromLTWH(w / 2, h * 2 / 3, w / 2, h / 3),
    ],
    3 => [
      Rect.fromLTWH(0, 0, w * 2 / 3, h),
      Rect.fromLTWH(w * 2 / 3, 0, w / 3, h / 2),
      Rect.fromLTWH(w * 2 / 3, h / 2, w / 3, h / 2),
    ],
    _ => [
      for (var i = 0; i < 4; i++)
        Rect.fromLTWH((i % 2) * w / 2, (i ~/ 2) * h / 2, w / 2, h / 2),
    ],
  };
}

/// Several live channels at once. Pops with the channel to go on watching in
/// the normal player, or with nothing when the viewer is done.
class LiveTvMultiviewScreen extends StatefulWidget {
  const LiveTvMultiviewScreen({
    super.key,
    required this.client,
    required this.channels,
    required this.initialChannel,
    this.controller,
  });

  final MediaServerClient client;
  final List<GuideChannel> channels;
  final GuideChannel initialChannel;

  /// Stands in for the real one in tests.
  @visibleForTesting
  final LiveTvMultiviewController? controller;

  @override
  State<LiveTvMultiviewScreen> createState() => _LiveTvMultiviewScreenState();
}

class _LiveTvMultiviewScreenState extends State<LiveTvMultiviewScreen>
    with WidgetsBindingObserver {
  static const _controlsTimeout = Duration(seconds: 5);

  /// How long leaving waits for the server, so that a slow one can't hold the
  /// viewer here. The streams are still released after that.
  static const _exitTimeout = Duration(seconds: 4);

  /// The same for a channel that opens next. It's worth a longer wait, but a
  /// tile's request to a server that doesn't answer can take minutes. Has to
  /// outlast a release that is never confirmed and the tuner's wait after it.
  static const _handOverTimeout = Duration(seconds: 25);

  final _screensaver = GetIt.instance<ScreensaverController>();
  late final LiveTvMultiviewController _controller =
      widget.controller ?? _createController();
  final _focusNodes = <MultiviewTile, FocusNode>{};
  final _controlsNode = FocusNode(canRequestFocus: false, skipTraversal: true);
  Timer? _hideTimer;
  bool _controlsVisible = true;
  bool _leaving = false;
  final _gaveUpChannel = Completer<void>();

  /// Completes when a route may have opened or closed above this one.
  var _routeChanged = Completer<void>();

  LiveTvMultiviewController _createController() {
    final getIt = GetIt.instance;
    final prefs = getIt<UserPreferences>();
    final usesPlayerVolume =
        PlatformDetection.isWindows || PlatformDetection.isLinux;
    return LiveTvMultiviewController(
      streams: MultiviewStreams(
        resolver: getIt<MediaStreamResolver>(),
        service: getIt<PlayerService>(),
        serverId: widget.client.baseUrl,
        // Tiles always play through mpv, whichever engine the app is set to.
        deviceProfile: ({required forceTranscode}) =>
            getIt<MediaKitPlayerBackend>().getDeviceProfile(
              useProgressiveTranscode: forceTranscode,
            ),
        directPlayEnabled: () =>
            prefs.get(UserPreferences.liveTvDirectPlayEnabled),
        autoBitrate: getIt<PlaybackManager>().autoBitrateProvider,
      ),
      createPlayer: () => MpvMultiviewPlayer(prefs),
      arbiter: getIt<PlaybackArbiter>(),
      volume: usesPlayerVolume
          ? prefs
                .get(UserPreferences.playerVolume)
                .clamp(0.0, maxPlayerVolume)
                .toDouble()
          : 100,
      log: (message) =>
          getIt<LogService>().playback(message, level: LogLevel.warning),
    );
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    InlineBackInterceptor.push(_leaveFromBack, wouldHandle: () => _isOnTop);
    _screensaver.setMultiviewActive(true);
    _controller
      ..onTakenOver = _onTakenOver
      ..addListener(_onChanged)
      ..add(widget.initialChannel);
    _showControls();
    // One channel isn't multiview yet, so ask for the next right away.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _focusSelected();
      if (mounted) unawaited(_addChannel());
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _routeChanged.complete();
    _routeChanged = Completer<void>();
  }

  @override
  void dispose() {
    _routeChanged.complete();
    WidgetsBinding.instance.removeObserver(this);
    InlineBackInterceptor.remove(_leaveFromBack);
    _hideTimer?.cancel();
    _controller
      ..removeListener(_onChanged)
      ..dispose();
    for (final node in _focusNodes.values) {
      node.dispose();
    }
    _controlsNode.dispose();
    _screensaver.setMultiviewActive(false);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // A minimized window goes on playing, as it does in the normal player.
    // Android has no picture-in-picture for several videos, and holding up to
    // four tuners for a screen nobody sees would keep others off them.
    if (!PlatformDetection.isAndroid) return;
    switch (state) {
      case AppLifecycleState.resumed:
        _controller.resume();
      case AppLifecycleState.paused ||
          AppLifecycleState.hidden ||
          AppLifecycleState.detached:
        unawaited(_controller.suspend());
      case AppLifecycleState.inactive:
        break;
    }
  }

  void _onChanged() {
    if (!mounted) return;
    final tiles = _controller.tiles;
    _focusNodes.removeWhere((tile, node) {
      if (tiles.contains(tile)) return false;
      // Still attached until the frame without its tile is built.
      WidgetsBinding.instance.addPostFrameCallback((_) => node.dispose());
      return true;
    });
    setState(() {});
    WidgetsBinding.instance.addPostFrameCallback((_) => _focusSelected());
  }

  FocusNode _focusNodeFor(MultiviewTile tile) => _focusNodes.putIfAbsent(
    tile,
    () => FocusNode(debugLabel: 'MultiviewTile'),
  );

  /// Keeps focus and sound on the same tile, unless a dialog or one of the
  /// buttons has the focus.
  void _focusSelected() {
    if (!mounted || ModalRoute.of(context)?.isCurrent != true) return;
    final selected = _controller.selected;
    if (selected == null) return;
    final focused = FocusManager.instance.primaryFocus;
    final onButton =
        focused != null &&
        focused is! FocusScopeNode &&
        // A button that was hidden can still be the one with the focus.
        focused.context?.mounted == true &&
        !_focusNodes.containsValue(focused) &&
        focused.context?.findAncestorStateOfType<_LiveTvMultiviewScreenState>() ==
            this;
    if (!onButton) _focusNodes[selected]?.requestFocus();
  }

  void _onTakenOver() {
    if (!mounted || _leaving) return;
    _leaving = true;
    unawaited(_pop());
  }

  /// With a [channel], the normal player opens it next, so its tuner has to be
  /// free first. Leaving again during that wait gives the channel up.
  Future<void> _leave([GuideChannel? channel]) async {
    if (_leaving) {
      if (channel == null && !_gaveUpChannel.isCompleted) {
        _gaveUpChannel.complete();
      }
      return;
    }
    setState(() => _leaving = true);
    if (channel != null) {
      try {
        await Future.any([
          _controller.closeAndSettle(),
          _gaveUpChannel.future,
        ]).timeout(_handOverTimeout);
      } catch (_) {}
      if (_gaveUpChannel.isCompleted) channel = null;
    }
    if (channel == null) {
      try {
        await _controller.closeAll().timeout(_exitTimeout);
      } catch (_) {}
    }
    if (mounted) await _pop(channel);
  }

  /// Closes this screen once its streams are, with any dialog over it. Another
  /// page on top stays, and this one goes when the viewer returns to it.
  Future<void> _pop([GuideChannel? channel]) async {
    final navigator = Navigator.of(context)
      ..popUntil((route) => route is PageRoute);
    // Nothing plays here any more, however long the other page stays.
    if (!_isOnTop) _screensaver.setMultiviewActive(false);
    while (!_isOnTop) {
      await _routeChanged.future;
      if (!mounted) return;
    }
    navigator.pop(channel);
  }

  bool get _isOnTop => mounted && ModalRoute.of(context)?.isCurrent == true;

  /// The app pops a page on Escape without asking its [PopScope], which would
  /// skip the wait for the tuners.
  bool _leaveFromBack() {
    if (!_isOnTop) return false;
    unawaited(_leave());
    return true;
  }

  void _showControls() {
    _hideTimer?.cancel();
    _hideTimer = Timer(_controlsTimeout, () {
      if (!mounted) return;
      setState(() => _controlsVisible = false);
      // A button that had the focus is gone now.
      WidgetsBinding.instance.addPostFrameCallback((_) => _focusSelected());
    });
    if (!_controlsVisible && mounted) setState(() => _controlsVisible = true);
  }

  Future<GuideChannel?> _pickChannel(String title) async {
    final choices = [
      for (final channel in widget.channels)
        if (!_controller.shows(channel.id)) channel,
    ];
    if (choices.isEmpty) return null;
    final index = await TrackSelectorDialog.show(
      context,
      title: title,
      options: [
        for (final channel in choices)
          TrackOption(
            label: switch (channel.number) {
              final number? when number.isNotEmpty =>
                '$number  ${channel.name}',
              _ => channel.name,
            },
          ),
      ],
    );
    return index == null || !mounted ? null : choices[index];
  }

  Future<void> _addChannel() async {
    if (_controller.isFull) return;
    final channel = await _pickChannel(
      AppLocalizations.of(context).multiviewAddChannel,
    );
    if (channel != null) _controller.add(channel);
  }

  Future<void> _changeChannel(MultiviewTile tile) async {
    final channel = await _pickChannel(
      AppLocalizations.of(context).multiviewChangeChannel,
    );
    if (channel != null) _controller.change(tile, channel);
  }

  void _remove(MultiviewTile tile) {
    if (_controller.tiles.length == 1) {
      unawaited(_leave());
    } else {
      _controller.remove(tile);
    }
  }

  List<({IconData icon, String label, VoidCallback run})> _actions(
    MultiviewTile tile,
  ) {
    final l10n = AppLocalizations.of(context);
    return [
      if (tile.status == MultiviewTileStatus.failed)
        (
          icon: Icons.refresh_rounded,
          label: l10n.retry,
          run: () => _controller.retry(tile),
        ),
      if (!_controller.isFull)
        (
          icon: Icons.add_rounded,
          label: l10n.multiviewAddChannel,
          run: () => unawaited(_addChannel()),
        ),
      (
        icon: Icons.swap_horiz_rounded,
        label: l10n.multiviewChangeChannel,
        run: () => unawaited(_changeChannel(tile)),
      ),
      (
        icon: Icons.fullscreen_rounded,
        label: l10n.fullscreen,
        run: () => unawaited(_leave(tile.channel)),
      ),
      (
        icon: Icons.remove_circle_outline_rounded,
        label: l10n.remove,
        run: () => _remove(tile),
      ),
    ];
  }

  Future<void> _showActions(MultiviewTile tile) async {
    final actions = _actions(tile);
    final index = await TrackSelectorDialog.show(
      context,
      title: tile.channel.name,
      options: [
        for (final action in actions)
          TrackOption(label: action.label, icon: action.icon),
      ],
    );
    if (index != null && mounted && _controller.tiles.contains(tile)) {
      actions[index].run();
    }
  }

  KeyEventResult _onScreenKey(FocusNode _, KeyEvent event) {
    if (event is KeyDownEvent &&
        event.logicalKey == LogicalKeyboardKey.mediaStop) {
      unawaited(_leave());
      return KeyEventResult.handled;
    }
    if (event.isActionable) _showControls();
    return KeyEventResult.ignored;
  }

  KeyEventResult _onTileKey(MultiviewTile tile, KeyEvent event) {
    if (isActivateKey(event) || event.logicalKey.isContextMenuKey) {
      if (event is KeyDownEvent) unawaited(_showActions(tile));
      return KeyEventResult.handled;
    }
    final direction = switch (event.logicalKey) {
      LogicalKeyboardKey.arrowUp => TraversalDirection.up,
      LogicalKeyboardKey.arrowDown => TraversalDirection.down,
      LogicalKeyboardKey.arrowLeft => TraversalDirection.left,
      LogicalKeyboardKey.arrowRight => TraversalDirection.right,
      _ => null,
    };
    if (direction == null || !event.isActionable) return KeyEventResult.ignored;
    _showControls();
    // The buttons lie over the tiles, so one of them can be the nearest. They
    // are left out of this search only, which keeps them reachable by Tab.
    _controlsNode.descendantsAreTraversable = false;
    _focusNodes[tile]?.focusInDirection(direction);
    _controlsNode.descendantsAreTraversable = true;
    return KeyEventResult.handled;
  }

  /// Arrow keys retrace their last step, which would lead back to a button.
  void _onControlsFocusChange(bool focused) {
    final scope = _controlsNode.enclosingScope;
    final context = _controlsNode.context;
    if (focused || scope == null || context == null) return;
    FocusTraversalGroup.maybeOf(context)?.invalidateScopeData(scope);
  }

  @override
  Widget build(BuildContext context) {
    // The players go away while closing, so nothing may draw them any more.
    final tiles = _leaving || _controller.isClosed
        ? const <MultiviewTile>[]
        : _controller.tiles;
    final selected = _controller.selected;
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) unawaited(_leave());
      },
      child: Scaffold(
        backgroundColor: Colors.black,
        body: Focus(
          canRequestFocus: false,
          onKeyEvent: _onScreenKey,
          child: Listener(
            onPointerHover: (_) => _showControls(),
            onPointerDown: (_) => _showControls(),
            child: SafeArea(
              child: Stack(
                children: [
                  Positioned.fill(
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final rects = multiviewLayout(
                          tiles.length,
                          constraints.biggest,
                        );
                        return Stack(
                          children: [
                            for (final (index, tile) in tiles.indexed)
                              // Keyed, so a tile moving to another place keeps
                              // its picture.
                              Positioned.fromRect(
                                key: ObjectKey(tile),
                                rect: rects[index],
                                child: _TileView(
                                  tile: tile,
                                  selected: identical(tile, selected),
                                  showName: _controlsVisible,
                                  focusNode: _focusNodeFor(tile),
                                  onSelected: () => _controller.select(tile),
                                  onKeyEvent: (event) =>
                                      _onTileKey(tile, event),
                                  onRetry: () => _controller.retry(tile),
                                ),
                              ),
                          ],
                        );
                      },
                    ),
                  ),
                  if (_leaving)
                    const Center(child: CircularProgressIndicator()),
                  // A remote opens the same actions with OK.
                  if (_controlsVisible &&
                      !PlatformDetection.isTV &&
                      selected != null &&
                      tiles.isNotEmpty)
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: AppSpacing.spaceLg,
                      child: ListenableBuilder(
                        listenable: selected,
                        builder: (context, _) => Focus(
                          focusNode: _controlsNode,
                          onFocusChange: _onControlsFocusChange,
                          child: _buildControls(selected),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildControls(MultiviewTile selected) => Center(
    child: Container(
      padding: const EdgeInsets.all(AppSpacing.spaceSm),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.7),
        borderRadius: AppRadius.circular(32),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final action in _actions(selected))
            IconButton(
              onPressed: action.run,
              tooltip: action.label,
              icon: Icon(action.icon, color: Colors.white),
            ),
          IconButton(
            onPressed: () => unawaited(_leave()),
            tooltip: AppLocalizations.of(context).close,
            icon: const Icon(Icons.close_rounded, color: Colors.white),
          ),
        ],
      ),
    ),
  );
}

class _TileView extends StatelessWidget {
  const _TileView({
    required this.tile,
    required this.selected,
    required this.showName,
    required this.focusNode,
    required this.onSelected,
    required this.onKeyEvent,
    required this.onRetry,
  });

  final MultiviewTile tile;
  final bool selected;
  final bool showName;
  final FocusNode focusNode;
  final VoidCallback onSelected;
  final KeyEventResult Function(KeyEvent event) onKeyEvent;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Semantics(
      label: tile.channel.name,
      selected: selected,
      child: Focus(
        focusNode: focusNode,
        onFocusChange: (focused) {
          if (focused) onSelected();
        },
        onKeyEvent: (_, event) => onKeyEvent(event),
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {
            onSelected();
            focusNode.requestFocus();
          },
          child: Container(
            foregroundDecoration: BoxDecoration(
              border: Border.all(
                color: selected ? AppColorScheme.accent : Colors.black,
                width: selected ? 4 : 1,
              ),
            ),
            color: Colors.black,
            child: ListenableBuilder(
              listenable: tile,
              builder: (context, _) => Stack(
                fit: StackFit.expand,
                children: [
                  tile.player.buildView(),
                  if (tile.status == MultiviewTileStatus.loading)
                    const ColoredBox(
                      color: Colors.black,
                      child: Center(child: CircularProgressIndicator()),
                    ),
                  if (tile.status == MultiviewTileStatus.failed)
                    ColoredBox(
                      color: Colors.black,
                      child: Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              l10n.failedToPlayChannel(tile.channel.name),
                              textAlign: TextAlign.center,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(color: Colors.white),
                            ),
                            const SizedBox(height: AppSpacing.spaceSm),
                            // A remote retries from the tile's actions, so
                            // focus stays on the tile.
                            ExcludeFocus(
                              child: TextButton.icon(
                                onPressed: onRetry,
                                icon: const Icon(Icons.refresh_rounded),
                                label: Text(l10n.retry),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  if (showName)
                    Positioned(
                      left: AppSpacing.spaceSm,
                      top: AppSpacing.spaceSm,
                      right: AppSpacing.spaceSm,
                      child: Row(
                        children: [
                          if (selected) ...[
                            const Icon(
                              Icons.volume_up_rounded,
                              size: 18,
                              color: Colors.white,
                            ),
                            const SizedBox(width: AppSpacing.spaceXs),
                          ],
                          Flexible(
                            child: Text(
                              tile.channel.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Colors.white,
                                shadows: [Shadow(blurRadius: 4)],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
