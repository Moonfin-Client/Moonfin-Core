import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:server_core/server_core.dart';

import '../../../data/services/recording_owners_service.dart';
import '../../../data/viewmodels/recordings_view_model.dart';
import '../../../data/viewmodels/schedule_view_model.dart';
import '../../../l10n/app_localizations.dart';
import '../../../preference/user_preferences.dart';
import '../../../ui/mixins/focus_state_mixin.dart';
import '../../../util/focus/dpad_keys.dart';
import '../../../util/focus/focus_scroll.dart';
import '../../widgets/adaptive/adaptive_dialog.dart';
import '../../widgets/live_tv/incomplete_recording.dart';
import '../../widgets/live_tv/shared_recording_warning.dart';
import '../../widgets/overlay_sheet.dart';
import '../../widgets/focus/request_initial_focus.dart';
import '../../widgets/offline_aware_image.dart';
import 'live_tv_recordings_screen.dart';
import 'widgets/live_tv_section_header.dart';

class LiveTvScheduleScreen extends StatefulWidget {
  const LiveTvScheduleScreen({super.key});

  @override
  State<LiveTvScheduleScreen> createState() => _LiveTvScheduleScreenState();
}

class _LiveTvScheduleScreenState extends State<LiveTvScheduleScreen> {
  late final ScheduleViewModel _vm;

  @override
  void initState() {
    super.initState();
    _vm = ScheduleViewModel(GetIt.instance<MediaServerClient>());
    _vm.addListener(_onChanged);
    _vm.load();
  }

  void _onChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _vm.removeListener(_onChanged);
    _vm.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      RequestInitialFocus(child: _buildScreenContent(context));

  Widget _buildScreenContent(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: _buildContent(),
      ),
    );
  }

  Widget _buildContent() {
    return Column(
      children: [
        _buildHeader(),
        Expanded(child: _buildBody()),
      ],
    );
  }

  Widget _buildHeader() {
    return LiveTvSectionHeader(
      title: AppLocalizations.of(context).schedule,
      details: _FocusedItemHud(item: _vm.focusedItem),
    );
  }

  Widget _buildBody() {
    if (_vm.state == ScheduleState.loading) {
      return const Center(
        child: CircularProgressIndicator(color: Color(0xFF0066CC)),
      );
    }

    if (_vm.state == ScheduleState.error) {
      return Center(
        child: Text(
          AppLocalizations.of(context).failedToLoadSchedule,
          style: const TextStyle(color: Colors.white54),
        ),
      );
    }

    if (_vm.groups.isEmpty) {
      return Center(
        child: Text(
          AppLocalizations.of(context).noScheduledRecordings,
          style: TextStyle(
            fontSize: 16,
            color: Colors.white.withValues(alpha: 0.5),
          ),
        ),
      );
    }

    return ListView(
      padding: const EdgeInsets.only(bottom: 24),
      children: [
        for (final group in _vm.groups)
          _ScheduleGroupRow(
            group: group,
            vm: _vm,
            onCancelTimer: _cancelTimer,
          ),
      ],
    );
  }

  Future<void> _cancelTimer(RecordingItem item) async {
    if (!canManageLiveTv()) return;
    final l10n = AppLocalizations.of(context);
    // Other owners get the shared warning in place of this question.
    final confirmed = await confirmRecordingCancel(
      context,
      OwnedKind.timer,
      item.timerId,
      confirm: () async => await _askCancelTimer(item) == true,
    );

    if (confirmed && mounted) {
      try {
        await _vm.cancelTimer(
          item.timerId ?? (throw StateError('No timer for ${item.name}')),
        );
      } catch (_) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(l10n.failedToCancelRecording)),
          );
        }
      }
    }
  }

  Future<bool?> _askCancelTimer(RecordingItem item) {
    final l10n = AppLocalizations.of(context);
    return showFocusRestoringDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog.adaptive(
        backgroundColor: const Color(0xFF1A1A2E),
        title: Text(
          l10n.cancelRecording,
          style: const TextStyle(color: Colors.white),
        ),
        content: Text(
          l10n.cancelScheduledRecordingOf(item.name),
          style: TextStyle(color: Colors.white.withValues(alpha: 0.8)),
        ),
        actions: [
          adaptiveDialogAction(
            onPressed:
                () => Navigator.of(ctx, rootNavigator: true).pop(false),
            child: Text(l10n.no),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx, rootNavigator: true).pop(true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: Text(l10n.yesCancel),
          ),
        ],
      ),
    );
  }
}

class _FocusedItemHud extends StatelessWidget {
  final RecordingItem? item;

  const _FocusedItemHud({required this.item});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: item == null
          ? const SizedBox.shrink()
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  item!.name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                if (item!.subtitle.isNotEmpty)
                  Text(
                    item!.subtitle,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.white.withValues(alpha: 0.6),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
              ],
            ),
    );
  }
}

class _ScheduleGroupRow extends StatelessWidget {
  final ScheduleGroup group;
  final ScheduleViewModel vm;
  final Future<void> Function(RecordingItem) onCancelTimer;

  const _ScheduleGroupRow({
    required this.group,
    required this.vm,
    required this.onCancelTimer,
  });

  @override
  Widget build(BuildContext context) {
    return RevealOnFocus(
      child: Padding(
        padding: const EdgeInsets.only(top: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 60, bottom: 8),
              child: Text(
                group.dateLabel,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
            SizedBox(
              height: liveTvRowStripHeight,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: liveTvRowStripPadding,
                itemCount: group.items.length,
                separatorBuilder: (_, _) => const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  final item = group.items[index];
                  return _ScheduleCard(
                    item: item,
                    imageUrl: item.imageUrl(vm.imageApi),
                    onFocused: () => vm.setFocusedItem(item),
                    onTap: () => onCancelTimer(item),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ScheduleCard extends StatefulWidget {
  final RecordingItem item;
  final String? imageUrl;
  final VoidCallback onFocused;
  final VoidCallback onTap;

  const _ScheduleCard({
    required this.item,
    required this.imageUrl,
    required this.onFocused,
    required this.onTap,
  });

  @override
  State<_ScheduleCard> createState() => _ScheduleCardState();
}

class _ScheduleCardState extends State<_ScheduleCard> with FocusStateMixin {

  @override
  Widget build(BuildContext context) {
    final cardExpansion =
        GetIt.instance<UserPreferences>().get(UserPreferences.cardFocusExpansion);
    final scale = cardExpansion && showFocusBorder ? 1.08 : 1.0;
    final alpha = showFocusBorder ? 1.0 : 0.75;
    final focusColor = Color(
      GetIt.instance<UserPreferences>().get(UserPreferences.focusColor).colorValue,
    );

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setHovered(true),
      onExit: (_) => setHovered(false),
      child: Focus(
        onFocusChange: (focused) {
          setFocused(focused);
          if (focused) widget.onFocused();
        },
        onKeyEvent: (_, event) {
          if (isActivateKey(event)) {
            widget.onTap();
            return KeyEventResult.handled;
          }
          return KeyEventResult.ignored;
        },
        child: GestureDetector(
          onTap: widget.onTap,
          child: AnimatedScale(
            scale: scale,
            duration: const Duration(milliseconds: 150),
            child: Opacity(
              opacity: alpha,
              child: SizedBox(
                width: 200,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 200,
                      height: 112,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.06),
                        borderRadius: AppRadius.circular(4),
                        border: showFocusBorder
                            ? Border.fromBorderSide(
                                ThemeRegistry.active.borders.focusBorder.copyWith(
                                  color: focusColor,
                                ),
                              )
                            : null,
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: _buildImage(),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      widget.item.name,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (widget.item.subtitle.isNotEmpty)
                      Text(
                        widget.item.subtitle,
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.white.withValues(alpha: 0.5),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildImage() {
    if (widget.imageUrl != null) {
      return OfflineAwareImage(
        imageUrl: widget.imageUrl!,
        fit: BoxFit.cover,
        width: 200,
        height: 112,
      );
    }
    return Center(
      child: Icon(
        Icons.schedule,
        size: 48,
        color: Colors.white.withValues(alpha: 0.2),
      ),
    );
  }
}
