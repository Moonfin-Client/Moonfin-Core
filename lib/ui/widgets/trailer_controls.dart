import 'dart:async';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../l10n/app_localizations.dart';
import '../../playback/player_key_bindings.dart';
import '../../playback/prismatic_preview_player.dart';
import '../../util/fullscreen_helper.dart';
import '../../util/platform_detection.dart';
import '../../util/playback_time_label.dart';
import 'adaptive/sf_symbol.dart';
import 'playback/subtitle_lift.dart';
import 'player_volume_control.dart';

/// Play and seek for a trailer, and volume and fullscreen on a computer. They
/// hide while it plays and nobody touches it or moves the mouse.
class TrailerControls extends StatefulWidget {
  const TrailerControls({super.key, required this.player});

  final PrismaticPreviewPlayer player;

  @override
  State<TrailerControls> createState() => _TrailerControlsState();
}

class _TrailerControlsState extends State<TrailerControls> {
  static const _seekStep = Duration(seconds: 5);
  static const _volumeStep = 0.05;

  late final _positions = widget.player.positionStream;
  final _barKey = GlobalKey();
  Timer? _hideTimer;
  bool _visible = false;
  double _volume = 1;
  double _volumeBeforeMute = 1;
  Duration? _dragged;
  bool _wentFullscreen = false;

  @override
  void dispose() {
    _hideTimer?.cancel();
    if (_wentFullscreen) unawaited(FullscreenHelper.setFullscreen(false));
    super.dispose();
  }

  /// A tap shows and hides them on a touchscreen, which has no mouse to do it.
  void _onTap() {
    if (!_visible || !widget.player.isPlaying) return _show();
    _hideTimer?.cancel();
    setState(() => _visible = false);
  }

  void _show() {
    _hideTimer?.cancel();
    _hideTimer = Timer(const Duration(seconds: 3), () {
      if (widget.player.isPlaying && _dragged == null) {
        setState(() => _visible = false);
      }
    });
    if (!_visible) setState(() => _visible = true);
  }

  void _setPlaying(bool playing) {
    unawaited(playing ? widget.player.resume() : widget.player.pause());
    setState(() {});
    _show();
  }

  void _seekTo(Duration position) {
    final duration = widget.player.duration;
    unawaited(
      widget.player.seek(
        position < Duration.zero
            ? Duration.zero
            : position > duration
            ? duration
            : position,
      ),
    );
    _show();
  }

  void _setVolume(double volume) {
    setState(() => _volume = volume.clamp(0, 1));
    unawaited(widget.player.setVolume(_volume * 100));
    _show();
  }

  void _toggleMute() {
    if (_volume > 0) _volumeBeforeMute = _volume;
    _setVolume(_volume > 0 ? 0 : _volumeBeforeMute);
  }

  Future<void> _toggleFullscreen() async {
    _wentFullscreen = !await FullscreenHelper.isFullscreen();
    await FullscreenHelper.setFullscreen(_wentFullscreen);
  }

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    if (event is KeyUpEvent || HardwareKeyboard.instance.isAltPressed) {
      return KeyEventResult.ignored;
    }
    final player = widget.player;
    final action = PlayerKeyBindings.defaults.actionFor(
      event.logicalKey,
      shift: HardwareKeyboard.instance.isShiftPressed,
    );
    switch (action) {
      case PlayerAction.seekBack || PlayerAction.skipBack:
        _seekTo(player.position - _seekStep);
      case PlayerAction.seekForward || PlayerAction.skipForward:
        _seekTo(player.position + _seekStep);
      case PlayerAction.volumeUp:
        _setVolume(_volume + _volumeStep);
      case PlayerAction.volumeDown:
        _setVolume(_volume - _volumeStep);
      case _ when event is KeyRepeatEvent:
        return KeyEventResult.ignored;
      case PlayerAction.playPause || PlayerAction.showControlsOrPlayPause:
        _setPlaying(!player.isPlaying);
      case PlayerAction.play:
        _setPlaying(true);
      case PlayerAction.pause:
        _setPlaying(false);
      case PlayerAction.mute:
        _toggleMute();
      case PlayerAction.toggleFullscreen:
        unawaited(_toggleFullscreen());
      default:
        return KeyEventResult.ignored;
    }
    return KeyEventResult.handled;
  }

  @override
  Widget build(BuildContext context) {
    return Focus(
      autofocus: true,
      onKeyEvent: _onKey,
      child: MouseRegion(
        cursor: _visible ? MouseCursor.defer : SystemMouseCursors.none,
        onHover: (_) => _show(),
        child: Listener(
          onPointerSignal: (event) {
            if (event is PointerScrollEvent) {
              _setVolume(_volume - event.scrollDelta.dy.sign * _volumeStep);
            }
          },
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: PlatformDetection.isDesktop ? null : _onTap,
            onDoubleTap: PlatformDetection.isDesktop ? _toggleFullscreen : null,
            child: Align(
              alignment: Alignment.bottomCenter,
              child: IgnorePointer(
                ignoring: !_visible,
                child: AnimatedOpacity(
                  opacity: _visible ? 1 : 0,
                  duration: const Duration(milliseconds: 150),
                  // Every button has a key, and a focused slider would take
                  // the arrows.
                  child: ExcludeFocus(
                    child: SafeArea(child: _buildBar(context)),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBar(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final player = widget.player;
    final color = AppColorScheme.onSurface;
    return Container(
      key: _barKey,
      height: 56,
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: AppColorScheme.surface.withValues(alpha: 0.85),
        borderRadius: AppRadius.circular(12),
      ),
      child: Row(
        children: [
          if (_visible)
            SubtitleLift(
              setClearance: player.setSubtitleClearance,
              controls: _barKey,
            ),
          IconButton(
            tooltip: player.isPlaying ? l10n.pause : l10n.play,
            icon: AdaptiveIcon(
              player.isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
              color: color,
            ),
            onPressed: () => _setPlaying(!player.isPlaying),
          ),
          Expanded(
            child: StreamBuilder<Duration>(
              stream: _positions,
              builder: (context, _) {
                final duration = player.duration;
                final position = _dragged ?? player.position;
                final end = duration.inMilliseconds.toDouble();
                return Row(
                  children: [
                    Expanded(
                      child: Slider(
                        value: position.inMilliseconds.toDouble().clamp(0, end),
                        max: end,
                        activeColor: AppColorScheme.rangeProgress,
                        inactiveColor: AppColorScheme.rangeTrack,
                        thumbColor: AppColorScheme.rangeThumb,
                        onChanged: (value) => setState(
                          () => _dragged = Duration(milliseconds: value.round()),
                        ),
                        onChangeEnd: (value) {
                          _dragged = null;
                          _seekTo(Duration(milliseconds: value.round()));
                        },
                      ),
                    ),
                    Text(
                      '${formatPlaybackDuration(position)} / '
                      '${formatPlaybackDuration(duration)}',
                      style: TextStyle(color: color),
                    ),
                  ],
                );
              },
            ),
          ),
          if (PlatformDetection.isDesktop) ...[
            PlayerVolumeControl(
              volume: _volume,
              onChanged: _setVolume,
              onToggleMute: _toggleMute,
            ),
            IconButton(
              tooltip: l10n.fullscreen,
              icon: AdaptiveIcon(Icons.fullscreen_rounded, color: color),
              onPressed: _toggleFullscreen,
            ),
          ],
        ],
      ),
    );
  }
}
