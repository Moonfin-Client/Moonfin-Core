import 'dart:async';

import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../data/services/plugin_sync_service.dart';
import '../../../l10n/app_localizations.dart';
import '../../../preference/user_preferences.dart';
import '../../layout_tree/screen_layout.dart';
import '../../theme/app_theme_controller.dart';
import '../detail/layout/detail_layout.dart';
import '../../widgets/adaptive/adaptive_dialog.dart';
import '../../widgets/mediabar/media_bar_layout.dart';
import '../../widgets/overlay_sheet.dart';

/// Picks [themeId] from a theme screen. A theme with its own layout then
/// offers it, when that would change something on this device.
Future<void> pickTheme(BuildContext context, String themeId) async {
  if (!context.mounted) return;
  final l10n = AppLocalizations.of(context);
  final prefs = GetIt.instance<UserPreferences>();
  // Read before applying, since Keep runs while the preview still draws the
  // proposed theme.
  final controller = AppThemeScope.of(context);
  final inUse = controller.pickedTheme;
  await controller.applyThemeById(prefs, themeId);
  final spec = ThemeRegistry.availableThemes[themeId];
  if (spec == null || !context.mounted) return;

  final sync = GetIt.instance<PluginSyncService>();
  final changes = sync.themeLayoutChanges(spec.layout);
  final screensOn = prefs.get(UserPreferences.themeScreenLayouts);
  final mediaBarOn = prefs.get(UserPreferences.themeMediaBarLayout);
  final details =
      (detailsScreen.layoutIn(spec) != null ||
          personScreen.layoutIn(spec) != null) &&
      (!screensOn ||
          _treesDiffer(inUse, spec, [detailsScreen, personScreen]));
  final mediaBar =
      mediaBarScreen.layoutIn(spec) != null &&
      (!mediaBarOn || _treesDiffer(inUse, spec, [mediaBarScreen]));
  if (changes.isEmpty && !details && !mediaBar) return;
  final labels = [
    for (final key in changes.keys) _layoutLabel(l10n, key),
    if (details) l10n.themeLayoutScreens,
    if (mediaBar) l10n.themeLayoutMediaBar,
  ];
  final useLayout = await showFocusRestoringDialog<bool>(
    context: context,
    builder: (_) => _ThemeChoiceDialog(
      title: l10n.themeLayoutPromptTitle(spec.displayName),
      message: l10n.themeLayoutPromptMessage(labels.join(', ')),
      cancelLabel: l10n.themeLayoutKeepMine,
      confirmLabel: l10n.themeLayoutUse,
    ),
  );
  if (useLayout == true) {
    await sync.applyThemeLayout(
      changes,
      screens: details,
      mediaBar: mediaBar,
    );
    // The restore tile comes in above and can push what was picked from out
    // of view.
    await WidgetsBinding.instance.endOfFrame;
    if (context.mounted) {
      await Scrollable.ensureVisible(
        context,
        alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtEnd,
      );
    }
  } else {
    // With a switch on, the new theme's tree would draw anyway, so Keep mine
    // turns that switch off. Restore can bring it back.
    await sync.declineThemeLayout(
      screens: details && screensOn,
      mediaBar: mediaBar && mediaBarOn,
    );
  }
}

/// Draws [spec] without saving or pushing it, under a Keep and Revert bar.
/// Keep runs [keep], the screen's normal pick. Revert, Back or anything else
/// that closes the bar draws the picked theme again.
Future<void> previewTheme(
  BuildContext context,
  ThemeSpec spec,
  Future<void> Function() keep,
) async {
  final l10n = AppLocalizations.of(context);
  final controller = AppThemeScope.of(context)..preview(spec);
  try {
    final kept = await showFocusRestoringDialog<bool>(
      context: context,
      barrierColor: Colors.transparent,
      builder: (_) => _ThemeChoiceDialog(
        title: spec.displayName,
        cancelLabel: l10n.themePreviewRevert,
        confirmLabel: l10n.themePreviewKeep,
        onClosedWithoutConfirm: controller.endPreview,
      ),
    );
    if (kept == true) await keep();
  } finally {
    controller.endPreview();
  }
}

/// Whether [spec] has a different tree than [inUse] for any of [screens]. A
/// re-pick of the same theme is never asked about.
bool _treesDiffer(ThemeSpec inUse, ThemeSpec spec, List<ThemeScreen> screens) {
  if (identical(inUse, spec)) return false;
  const equality = DeepCollectionEquality();
  return screens.any(
    (screen) => !equality.equals(
      screen.treeIn(inUse),
      screen.treeIn(spec),
    ),
  );
}

/// The label each layout key has on its own settings screen.
String _layoutLabel(AppLocalizations l10n, String key) => switch (key) {
  'navbarPosition' => l10n.navigationStyle,
  'topNavbarStyle' => l10n.topNavbarStyle,
  'sidebarStyle' => l10n.sidebarStyle,
  'bottomNavbarStyle' => l10n.bottomNavbarStyle,
  'detailScreenStyle' => l10n.detailScreenStyle,
  'homeRowsStyle' => l10n.rowsType,
  'libraryStyle' => l10n.libraryStyle,
  'musicLibraryStyle' => l10n.musicLibraryStyle,
  'bookLibraryStyle' => l10n.bookLibraryStyle,
  'calendarStyle' => l10n.calendarSettingsStyle,
  'mediaBarMode' => l10n.mediaBarMode,
  'mediaBarRowPeek' => l10n.peekHomeRows,
  'homeBackdropStyle' => l10n.homeScreenBackdrop,
  'detailsBackdropEnabled' => l10n.detailsScreenBackdrop,
  'detailsScreenBlur' => l10n.detailsBackgroundBlur,
  'browsingBlur' => l10n.browsingBackgroundBlur,
  'detailExpandedTabs' => l10n.expandedTabs,
  'posterSize' => l10n.cardSize,
  _ => key,
};

/// A two-button question whose confirm button takes focus once the dialog is
/// up. On TV the route focuses its first button after autofocus resolves, so
/// autofocus alone would land on cancel.
class _ThemeChoiceDialog extends StatefulWidget {
  const _ThemeChoiceDialog({
    required this.title,
    this.message,
    required this.cancelLabel,
    required this.confirmLabel,
    this.onClosedWithoutConfirm,
  });

  final String title;
  final String? message;
  final String cancelLabel;
  final String confirmLabel;
  final VoidCallback? onClosedWithoutConfirm;

  @override
  State<_ThemeChoiceDialog> createState() => _ThemeChoiceDialogState();
}

class _ThemeChoiceDialogState extends State<_ThemeChoiceDialog> {
  final _confirmFocus = FocusNode(debugLabel: 'theme_choice_confirm');
  bool _confirmed = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _confirmFocus.requestFocus();
    });
  }

  @override
  void dispose() {
    _confirmFocus.dispose();
    // A route removed without popping never answers its caller, and the tree
    // is locked during dispose, so this runs just after.
    final onClosed = widget.onClosedWithoutConfirm;
    if (!_confirmed && onClosed != null) scheduleMicrotask(onClosed);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog.adaptive(
      title: Text(widget.title),
      content: widget.message == null ? null : Text(widget.message!),
      actions: [
        adaptiveDialogAction(
          onPressed: () => Navigator.of(context).pop(false),
          focusRingColor: AppColorScheme.accent,
          child: Text(widget.cancelLabel),
        ),
        adaptiveDialogAction(
          onPressed: () {
            _confirmed = true;
            Navigator.of(context).pop(true);
          },
          isDefault: true,
          focusNode: _confirmFocus,
          focusRingColor: AppColorScheme.accent,
          child: Text(widget.confirmLabel),
        ),
      ],
    );
  }
}
