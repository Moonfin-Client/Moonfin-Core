import 'package:flutter/material.dart';

import '../../../util/platform_detection.dart';

/// Wraps a category's first screen in the Settings panel. On a phone the
/// category pill above already names it, so that screen drops its title bar.
class SettingsCategoryRoot extends InheritedWidget {
  const SettingsCategoryRoot({super.key, required super.child});

  @override
  bool updateShouldNotify(SettingsCategoryRoot oldWidget) => false;
}

AppBar? buildSettingsAppBar(
  BuildContext context,
  Widget title, {
  List<Widget>? actions,
  Widget? leading,
}) {
  final isCategoryRoot =
      context.getInheritedWidgetOfExactType<SettingsCategoryRoot>() != null;
  if (isCategoryRoot &&
      (PlatformDetection.useMobileUi || MediaQuery.sizeOf(context).width < 880)) {
    return null;
  }
  final canPop = Navigator.maybeOf(context)?.canPop() ?? false;
  final effectiveLeading = PlatformDetection.isTV
      ? const SizedBox.shrink()
      : leading ??
            (canPop
                ? Focus(
                    canRequestFocus: false,
                    skipTraversal: true,
                    child: const BackButton(),
                  )
                : null);
  return AppBar(
    title: title,
    actions: actions,
    automaticallyImplyLeading: false,
    leading: effectiveLeading,
    scrolledUnderElevation: 0,
  );
}
