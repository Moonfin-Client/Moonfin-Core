import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:server_core/server_core.dart';

import '../../../../data/services/modern_guide_request.dart';
import '../../../../data/services/user_data_sync.dart';
import '../../../../data/viewmodels/live_tv_guide_view_model.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../preference/user_preferences.dart';
import '../../../../util/platform_detection.dart';
import '../guide/guide_window.dart';
import '../live_tv_recordings_screen.dart';
import 'modern_channels_view.dart';
import 'modern_common.dart';
import 'modern_guide_view.dart';

enum ModernTab { channels, guide, recordings }

/// The modern Live TV interface: one lineup shared by Channels and Guide, and
/// the recordings tabs beside them.
class ModernLiveTvScreen extends StatefulWidget {
  /// Null opens the tab used last.
  final ModernTab? initialTab;

  /// Which recordings tab to open: recorded, scheduled or series.
  final int recordingsSection;

  const ModernLiveTvScreen({
    super.key,
    this.initialTab,
    this.recordingsSection = 0,
  });

  @override
  State<ModernLiveTvScreen> createState() => _ModernLiveTvScreenState();
}

class _ModernLiveTvScreenState extends State<ModernLiveTvScreen> {
  final _prefs = GetIt.instance<UserPreferences>();
  final _guideBack = GlobalKey<ModernGuideViewState>();
  late ModernTab _tab;
  LiveTvGuideViewModel? _vm;
  Timer? _clock;
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    // Progress bars and minutes left move with the clock.
    _clock = Timer.periodic(const Duration(seconds: 30), (_) {
      if (!mounted) return;
      final vm = _vm;
      if (vm != null && _tab == ModernTab.channels) advanceModernWindow(vm);
      setState(() {});
    });
    modernGuideRequests.addListener(_onGuideRequest);
    _lifecycle = AppLifecycleListener(
      onResume: () {
        _vm?.scheduleBoundaryRefresh();
        unawaited(_vm?.refreshAtQuarterHour() ?? Future<void>.value());
      },
    );
    final saved = _prefs.get(UserPreferences.liveTvModernLastTab);
    _tab =
        widget.initialTab ??
        ModernTab.values.asNameMap()[saved] ??
        ModernTab.channels;
    if (_tab != ModernTab.recordings) _ensureGuide();
  }

  void _onGuideRequest() {
    if (mounted) _select(ModernTab.guide);
  }

  /// The lineup is only fetched once a tab needs it.
  LiveTvGuideViewModel _ensureGuide() {
    final existing = _vm;
    if (existing != null) return existing;
    final vm = LiveTvGuideViewModel(
      GetIt.instance<MediaServerClient>(),
      initialSortBy: _prefs.get(UserPreferences.liveTvChannelSortBy),
    );
    _vm = vm;
    vm.addListener(_onChanged);
    userDataSync.addListener(vm.syncChannelUserData);
    unawaited(
      vm.load(
        window: kModernGuideWindow,
        windowStart: guideLeftEdge(DateTime.now()),
      ),
    );
    return vm;
  }

  void _onChanged() {
    if (!mounted) return;
    if (_vm?.state == GuideState.ready) _vm?.scheduleBoundaryRefresh();
    setState(() {});
  }

  @override
  void dispose() {
    _clock?.cancel();
    modernGuideRequests.removeListener(_onGuideRequest);
    _lifecycle.dispose();
    final vm = _vm;
    if (vm != null) {
      userDataSync.removeListener(vm.syncChannelUserData);
      vm.removeListener(_onChanged);
      vm.dispose();
    }
    super.dispose();
  }

  void _select(ModernTab tab) {
    if (tab != ModernTab.recordings) {
      final vm = _ensureGuide();
      // Channels shows what is on now, whatever day the guide was left on.
      if (tab == ModernTab.channels && vm.state == GuideState.ready) {
        final now = guideLeftEdge(DateTime.now());
        unawaited(moveModernWindow(vm, now, livePosition: true));
      }
      unawaited(vm.reloadIfRecordingsChanged());
    }
    setState(() => _tab = tab);
    unawaited(_prefs.set(UserPreferences.liveTvModernLastTab, tab.name));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      backgroundColor: Colors.black,
      // Each tab claims its own first focus: the list, the grid or its chip.
      body: DecoratedBox(
        decoration: const BoxDecoration(gradient: kModernBackground),
        child: SafeArea(
          left: !PlatformDetection.isAppleTV,
          top: !PlatformDetection.isAppleTV,
          right: !PlatformDetection.isAppleTV,
          bottom: !PlatformDetection.isAppleTV,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                child: Row(
                  children: [
                    if (!PlatformDetection.isTV) ...[
                      ModernChip(
                        icon: Icons.arrow_back,
                        onPressed: () => Navigator.of(context).maybePop(),
                      ),
                      const SizedBox(width: 12),
                    ],
                    Expanded(
                      child: ModernChipRow(
                        children: [
                          for (final (tab, label) in [
                            (ModernTab.channels, l10n.channels),
                            (ModernTab.guide, l10n.guide),
                            (ModernTab.recordings, l10n.recordings),
                          ])
                            ModernChip(
                              label: label,
                              selected: _tab == tab,
                              autofocus:
                                  _tab == tab && tab == ModernTab.recordings,
                              onPressed: () => _select(tab),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(child: _buildTab()),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTab() => switch (_tab) {
    ModernTab.channels => ModernChannelsView(vm: _ensureGuide()),
    ModernTab.guide => PopScope(
      canPop: false,
      // Back returns to now before it leaves the screen.
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        if (_guideBack.currentState?.consumeBack() ?? false) return;
        Navigator.of(context).pop();
      },
      child: ModernGuideView(key: _guideBack, vm: _ensureGuide()),
    ),
    ModernTab.recordings => LiveTvRecordingsScreen(
      key: ValueKey(widget.recordingsSection),
      modern: true,
      initialSection: widget.recordingsSection,
    ),
  };
}
