import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../../data/services/recording_owners_service.dart';
import '../../../../data/viewmodels/live_tv_guide_view_model.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../playback/external_player_policy.dart';
import '../../../../preference/user_preferences.dart';
import '../../../../util/clock_format.dart';
import '../../../../util/focus/dpad_keys.dart';
import '../../../../util/focus/key_event_utils.dart';
import '../../../navigation/destinations.dart';
import '../guide/guide_window.dart';
import '../live_tv_channel_player_loader.dart';
import '../program_details_dialog.dart';
import '../recording_from_start.dart';

/// How much of the lineup's future one load covers, so the guide scrolls a
/// whole day without asking the server again.
const kModernGuideWindow = Duration(hours: 24);

const kModernBackground = LinearGradient(
  begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
  colors: [Color(0xFF101828), Color(0xFF07090F)],
);

String modernTime(BuildContext context, DateTime time) => formatClockTime(
  time,
  use24Hour: GetIt.instance<UserPreferences>().get(
    UserPreferences.use24HourClock,
  ),
);

/// Moves the guide window and reloads what was cached for the old one. A failed
/// move goes back, so the same day can be chosen again, unless a newer move
/// has taken over.
Future<void> moveModernWindow(
  LiveTvGuideViewModel vm,
  DateTime start, {
  bool livePosition = false,
}) async {
  final previous = vm.windowStart;
  final moved = start != previous;
  try {
    await vm.setWindowStart(start, livePosition: livePosition);
  } catch (_) {
    if (vm.windowStart == start) {
      await vm.setWindowStart(previous).catchError((_) {});
    }
    return;
  }
  if (moved && vm.windowStart == start) await vm.refreshCategory();
}

/// A guide left open past half its window moves up to now.
void advanceModernWindow(LiveTvGuideViewModel vm) {
  final now = DateTime.now();
  if (vm.state != GuideState.ready || !vm.atLivePosition) return;
  if (now.difference(vm.windowStart) < kModernGuideWindow ~/ 2) return;
  unawaited(moveModernWindow(vm, guideLeftEdge(now), livePosition: true));
}

String modernFilterLabel(AppLocalizations l10n, GuideFilter filter) =>
    switch (filter) {
      GuideFilter.all => l10n.all,
      GuideFilter.movies => l10n.movies,
      GuideFilter.series => l10n.series,
      GuideFilter.sports => l10n.sports,
      GuideFilter.news => l10n.news,
      GuideFilter.kids => l10n.kids,
      GuideFilter.premiere => l10n.premiere,
      GuideFilter.favorites => l10n.favorites,
    };

/// Tunes [channelId]. [lineup] is what the player zaps through.
Future<void> watchModernChannel(
  BuildContext context,
  LiveTvGuideViewModel vm,
  String channelId,
) async {
  unawaited(
    GetIt.instance<UserPreferences>().set(
      UserPreferences.liveTvLastChannelId,
      channelId,
    ),
  );
  final channels = vm.filteredChannels;
  final index = channels.indexWhere((channel) => channel.id == channelId);
  if (index < 0) return;
  final timerId = vm.nowNextForChannel(channelId).now?.rawData['TimerId'];
  if (timerId != null) {
    final handled = await offerRecordingFromStart(
      context,
      timerId: timerId.toString(),
    );
    if (handled != false || !context.mounted) return;
  }
  final external =
      ExternalPlayerPolicy.isEnabled &&
      await queueChannelForExternalPlayer(channels[index]);
  if (!context.mounted) return;
  await context.push(
    external ? Destinations.externalPlayer : Destinations.liveTvPlayer,
    extra: external ? null : {'channels': channels, 'startIndex': index},
  );
  if (!context.mounted) return;
  await vm.reloadIfStale(
    window: kModernGuideWindow,
    windowStart: guideLeftEdge(DateTime.now()),
  );
  vm.scheduleBoundaryRefresh();
}

/// The programme dialog, with recording owners read first when they matter.
Future<void> showModernProgram(
  BuildContext context, {
  required LiveTvGuideViewModel vm,
  required GuideProgram program,
  required void Function(String channelId) watch,
}) async {
  final owners = supportedRecordingOwners();
  final timerId = program.hasTimer
      ? program.rawData['TimerId']?.toString() ?? ''
      : '';
  final seriesId = program.hasSeriesTimer
      ? program.rawData['SeriesTimerId']?.toString() ?? ''
      : '';
  if (owners != null && (timerId.isNotEmpty || seriesId.isNotEmpty)) {
    try {
      await owners
          .lookup(
            timerIds: [if (timerId.isNotEmpty) timerId],
            seriesTimerIds: [if (seriesId.isNotEmpty) seriesId],
          )
          .timeout(const Duration(seconds: 2));
    } catch (_) {
      // The dialog opens with its ordinary buttons.
    }
    if (!context.mounted || !(ModalRoute.of(context)?.isCurrent ?? true)) {
      return;
    }
  }
  openProgramDetails(
    context,
    vm: vm,
    program: program,
    formatTime: (time) => modernTime(context, time),
    watchChannel: watch,
  );
}

/// OK tells a short press (watch) from a held one (details).
/// Both act on release: a dialog opened with the key still down would take the
/// remaining repeats as presses of its focused button.
class SelectPress {
  bool _down = false;
  bool _held = false;

  KeyEventResult handle(
    KeyEvent event, {
    required VoidCallback onPress,
    VoidCallback? onHold,
  }) {
    if (event.logicalKey.isContextMenuKey && event is KeyDownEvent) {
      (onHold ?? onPress)();
      return KeyEventResult.handled;
    }
    if (!event.logicalKey.isSelectKey) return KeyEventResult.ignored;
    if (event is KeyDownEvent) {
      _down = true;
      _held = false;
    } else if (event is KeyRepeatEvent) {
      if (_down && onHold != null) _held = true;
    } else if (event is KeyUpEvent) {
      final down = _down;
      _down = false;
      if (down) _held ? onHold!() : onPress();
    }
    return KeyEventResult.handled;
  }
}

/// The rounded button every modern Live TV screen uses, for remote and touch.
class ModernChip extends StatefulWidget {
  final String? label;
  final IconData? icon;
  final bool selected;
  final bool autofocus;
  final FocusNode? focusNode;
  final String? semanticLabel;
  final VoidCallback onPressed;

  const ModernChip({
    super.key,
    this.label,
    this.icon,
    this.selected = false,
    this.autofocus = false,
    this.focusNode,
    this.semanticLabel,
    required this.onPressed,
  });

  @override
  State<ModernChip> createState() => _ModernChipState();
}

class _ModernChipState extends State<ModernChip> {
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    final accent = AppColorScheme.accent;
    final foreground = _focused ? Colors.black : Colors.white;
    return Semantics(
      button: true,
      selected: widget.selected,
      label: widget.semanticLabel,
      child: Focus(
        focusNode: widget.focusNode,
        autofocus: widget.autofocus,
        onFocusChange: (focused) => setState(() => _focused = focused),
        onKeyEvent: (_, event) => handleOneShotSelect(event, widget.onPressed),
        child: GestureDetector(
          onTap: widget.onPressed,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 140),
            padding: EdgeInsets.symmetric(
              horizontal: widget.label == null ? 10 : 16,
              vertical: 8,
            ),
            decoration: BoxDecoration(
              color: _focused
                  ? Colors.white
                  : widget.selected
                  ? accent.withValues(alpha: 0.28)
                  : Colors.white.withValues(alpha: 0.06),
              borderRadius: AppRadius.circular(22),
              border: Border.all(
                color: widget.selected ? accent : Colors.transparent,
                width: 1.5,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (widget.icon != null)
                  Icon(widget.icon, size: 18, color: foreground),
                if (widget.icon != null && widget.label != null)
                  const SizedBox(width: 6),
                if (widget.label != null)
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 180),
                    child: Text(
                      widget.label!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: foreground,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// A horizontally scrolling row of chips that never wraps.
class ModernChipRow extends StatelessWidget {
  final List<Widget> children;

  const ModernChipRow({super.key, required this.children});

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    scrollDirection: Axis.horizontal,
    child: Row(
      children: [
        for (final child in children)
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 8),
            child: child,
          ),
      ],
    ),
  );
}

/// The loading, failed and empty states of the two lineup views.
class ModernGuideStatus extends StatelessWidget {
  final LiveTvGuideViewModel vm;
  final bool empty;

  const ModernGuideStatus({super.key, required this.vm, this.empty = false});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    if (vm.state == GuideState.loading) {
      return Center(
        child: CircularProgressIndicator(color: AppColorScheme.accent),
      );
    }
    final failed = vm.state == GuideState.error;
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            failed ? Icons.cloud_off : Icons.tv_off,
            color: Colors.white38,
            size: 40,
          ),
          const SizedBox(height: 12),
          Text(
            failed ? l10n.failedToLoadGuide('') : l10n.noChannelsFound,
            style: const TextStyle(color: Colors.white70),
          ),
          if (failed) ...[
            const SizedBox(height: 16),
            ModernChip(
              label: l10n.retry,
              autofocus: true,
              onPressed: () => unawaited(
                vm.load(
                  window: kModernGuideWindow,
                  windowStart: guideLeftEdge(DateTime.now()),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
