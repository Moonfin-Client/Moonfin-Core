import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:server_core/server_core.dart';

import '../../../../data/services/user_data_sync.dart';
import '../../../../data/viewmodels/live_tv_guide_view_model.dart';
import '../../../../preference/preference_constants.dart';
import '../../../../preference/user_preferences.dart';
import '../guide/guide_window.dart';
import '../live_tv_guide_screen.dart';
import 'modern_common.dart';
import 'modern_guide_view.dart';

/// The guide opened over the player, in whichever layout is chosen. The
/// parameters are [LiveTvGuideScreen]'s.
class LiveTvGuideEntry extends StatelessWidget {
  final bool embedded;
  final bool miniPlayerMode;
  final GuideChannel? currentChannel;
  final ValueChanged<String>? onChannelSelected;
  final VoidCallback? onClose;
  final Future<void> Function()? onOpenRecordings;
  final LiveTvGuideBackController? backController;
  final ValueListenable<int?>? appleTvTextureId;

  const LiveTvGuideEntry({
    super.key,
    this.embedded = false,
    this.miniPlayerMode = false,
    this.currentChannel,
    this.onChannelSelected,
    this.onClose,
    this.onOpenRecordings,
    this.backController,
    this.appleTvTextureId,
  });

  @override
  Widget build(BuildContext context) {
    final layout = GetIt.instance<UserPreferences>().get(
      UserPreferences.liveTvLayout,
    );
    if (layout == LiveTvLayout.classic) {
      return LiveTvGuideScreen(
        embedded: embedded,
        miniPlayerMode: miniPlayerMode,
        currentChannel: currentChannel,
        onChannelSelected: onChannelSelected,
        onClose: onClose,
        onOpenRecordings: onOpenRecordings,
        backController: backController,
        appleTvTextureId: appleTvTextureId,
      );
    }
    return _ModernPlayerGuide(entry: this);
  }
}

class _ModernPlayerGuide extends StatefulWidget {
  final LiveTvGuideEntry entry;

  const _ModernPlayerGuide({required this.entry});

  @override
  State<_ModernPlayerGuide> createState() => _ModernPlayerGuideState();
}

class _ModernPlayerGuideState extends State<_ModernPlayerGuide> {
  late final LiveTvGuideViewModel _vm;
  final _view = GlobalKey<ModernGuideViewState>();

  @override
  void initState() {
    super.initState();
    _vm = LiveTvGuideViewModel(
      GetIt.instance<MediaServerClient>(),
      initialSortBy: GetIt.instance<UserPreferences>().get(
        UserPreferences.liveTvChannelSortBy,
      ),
    );
    userDataSync.addListener(_vm.syncChannelUserData);
    _vm.load(
      window: kModernGuideWindow,
      windowStart: guideLeftEdge(DateTime.now()),
    );
  }

  @override
  void dispose() {
    userDataSync.removeListener(_vm.syncChannelUserData);
    _vm.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final entry = widget.entry;
    final view = ModernGuideView(
      key: _view,
      vm: _vm,
      embedded: entry.embedded,
      miniPlayerMode: entry.miniPlayerMode,
      currentChannel: entry.currentChannel,
      onChannelSelected: entry.onChannelSelected,
      onClose: entry.onClose,
      onOpenRecordings: entry.onOpenRecordings,
      backController: entry.backController,
      appleTvTextureId: entry.appleTvTextureId,
    );
    // Embedded, it shares the player's route and lets the video show through
    // the mini player, as the classic guide does.
    if (entry.embedded)
      return Material(type: MaterialType.transparency, child: view);
    return PopScope<Object?>(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        if (_view.currentState?.consumeBack() ?? false) return;
        Navigator.of(context).pop();
      },
      child: Scaffold(backgroundColor: Colors.black, body: view),
    );
  }
}
