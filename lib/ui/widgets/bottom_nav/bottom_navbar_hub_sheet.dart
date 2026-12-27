import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../l10n/app_localizations.dart';
import '../../../preference/bottom_nav_tabs.dart';
import '../../../preference/preference_constants.dart';
import '../../../util/focus/dpad_keys.dart';
import '../../../util/focus/input_mode_tracker.dart';
import '../../screens/settings/settings_side_panel.dart';
import '../adaptive/sf_symbol.dart';
import '../friends_nav_slot.dart';
import '../server_messages_dialog.dart';
import '../settings/settings_panel.dart';
import '../user_menu_dialog.dart';
import 'bottom_nav_controller.dart';
import 'bottom_nav_destinations.dart';
import 'bottom_nav_model.dart';
import 'bottom_nav_sheet.dart';
import 'bottom_nav_tab.dart';
import 'bottom_nav_theme.dart';
import 'libraries_sheet.dart';

/// The bottom navbar hub: who is signed in, everything that isn't on the bar,
/// and the way into settings.
Future<void> showBottomNavbarHub({
  required BuildContext context,
  required BottomNavController controller,
  required BottomNavTheme theme,
  required BottomNavbarStyle style,
  required double barHeight,
}) async {
  controller.hubOpen = true;
  try {
    await showBottomNavSheet(
      context: context,
      theme: theme,
      style: style,
      barHeight: barHeight,
      builder: (sheetContext) {
        // The sheet outlives nothing it opens, so each action closes it first
        // and then runs against the bar's context.
        void then(void Function() action) {
          Navigator.of(sheetContext).pop();
          if (context.mounted) action();
        }

        return ListenableBuilder(
          listenable: controller,
          builder: (_, _) => _BottomNavbarHub(
            controller: controller,
            theme: theme,
            onAccount: () => then(() => showUserMenu(context)),
            onTile: (tile) => then(() {
              final tab = tile.tab;
              if (tab == BottomNavTab.libraries) {
                showBottomNavLibrariesSheet(
                  context: context,
                  controller: controller,
                  theme: theme,
                  style: style,
                  barHeight: barHeight,
                );
              } else if (tab != null) {
                openBottomNavTab(context, tab);
              } else {
                runBottomNavHubAction(context, tile.action!);
              }
            }),
            onFriends: () => then(() => FriendsNavSlot.open(context)),
            onMessages: () => then(() => showServerMessagesDialog(context)),
            onSettings: () => then(
              () => SettingsPanel.open(context, const SettingsSidePanel()),
            ),
          ),
        );
      },
    );
  } finally {
    controller.hubOpen = false;
  }
}

class _BottomNavbarHub extends StatelessWidget {
  final BottomNavController controller;
  final BottomNavTheme theme;
  final VoidCallback onAccount;
  final ValueChanged<BottomNavHubTile> onTile;
  final VoidCallback onFriends;
  final VoidCallback onMessages;
  final VoidCallback onSettings;

  const _BottomNavbarHub({
    required this.controller,
    required this.theme,
    required this.onAccount,
    required this.onTile,
    required this.onFriends,
    required this.onMessages,
    required this.onSettings,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final onBar = theme.onBar;
    final tiles = controller.hubTiles();
    final serverName = controller.serverName;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          BottomNavSheetGrabber(color: onBar),
          Row(
            children: [
              BottomNavAvatar(
                imageUrl: controller.userImageUrl,
                name: controller.userName,
                size: 52,
                ring: theme.activeColor(0),
                fallbackColor: onBar,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      controller.userName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.labelStyle.copyWith(
                        color: onBar,
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    if (serverName != null && serverName.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(
                        serverName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.labelStyle.copyWith(
                          color: onBar.withValues(alpha: 0.6),
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              _HubAccountButton(
                label: l10n.account,
                theme: theme,
                onTap: onAccount,
              ),
            ],
          ),
          if (tiles.isNotEmpty) const SizedBox(height: 16),
          // A label that wraps to a second line grows its whole row, so the
          // tiles next to it stay the same height.
          for (var row = 0; row < tiles.length; row += 3) ...[
            if (row > 0) const SizedBox(height: 10),
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var i = row; i < row + 3; i++) ...[
                    if (i > row) const SizedBox(width: 10),
                    Expanded(
                      child: i < tiles.length
                          ? _HubTile(
                              tile: tiles[i],
                              slot: i,
                              theme: theme,
                              autofocus: i == 0,
                              onTap: () => onTile(tiles[i]),
                            )
                          : const SizedBox.shrink(),
                    ),
                  ],
                ],
              ),
            ),
          ],
          const SizedBox(height: 16),
          Material(
            color: onBar.withValues(alpha: 0.05),
            borderRadius: AppRadius.circular(18),
            clipBehavior: Clip.antiAlias,
            child: Column(
              children: [
                if (controller.friendsVisible)
                  _HubRow(
                    icon: Icons.people_alt_rounded,
                    label: l10n.friends,
                    theme: theme,
                    autofocus: tiles.isEmpty,
                    trailing: _countBadge(controller.friendsBadge),
                    onTap: onFriends,
                  ),
                if (controller.messagesVisible)
                  _HubRow(
                    icon: Icons.info_outline_rounded,
                    label: l10n.serverMessages,
                    theme: theme,
                    autofocus: tiles.isEmpty && !controller.friendsVisible,
                    trailing: _countBadge(controller.unreadMessages),
                    onTap: onMessages,
                  ),
                _HubRow(
                  icon: Icons.settings_rounded,
                  label: l10n.settings,
                  theme: theme,
                  autofocus:
                      tiles.isEmpty &&
                      !controller.friendsVisible &&
                      !controller.messagesVisible,
                  onTap: onSettings,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget? _countBadge(int unread) {
    if (unread <= 0) return null;
    return Container(
      constraints: const BoxConstraints(minWidth: 22, minHeight: 22),
      padding: const EdgeInsets.symmetric(horizontal: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFE03B36),
        borderRadius: AppRadius.circular(11),
      ),
      // Sized to the count. An alignment on the Container would stretch it
      // across the whole row, which a ListTile trailing can't lay out.
      child: Center(
        widthFactor: 1,
        heightFactor: 1,
        child: Text(
          unread > 9 ? '9+' : '$unread',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 11,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
    );
  }
}

class _HubAccountButton extends StatefulWidget {
  final String label;
  final BottomNavTheme theme;
  final VoidCallback onTap;

  const _HubAccountButton({
    required this.label,
    required this.theme,
    required this.onTap,
  });

  @override
  State<_HubAccountButton> createState() => _HubAccountButtonState();
}

class _HubAccountButtonState extends State<_HubAccountButton> {
  final _inertFocusNode = FocusNode(canRequestFocus: false, skipTraversal: true);
  bool _focused = false;

  @override
  void dispose() {
    _inertFocusNode.dispose();
    super.dispose();
  }

  void _onFocusChange(bool focused) {
    if (_focused != focused) setState(() => _focused = focused);
    if (focused) {
      unawaited(
        Scrollable.ensureVisible(
          context,
          duration: AppMotion.fast,
          curve: AppMotion.enterCurve,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final onBar = widget.theme.onBar;
    final accent = widget.theme.accent;
    final showFocus = InputModeTracker.showFocusVisuals(context, _focused);
    return Focus(
      onFocusChange: _onFocusChange,
      onKeyEvent: (_, event) {
        if (event is KeyDownEvent && event.logicalKey.isSelectKey) {
          widget.onTap();
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      },
      child: OutlinedButton.icon(
        focusNode: _inertFocusNode,
        onPressed: widget.onTap,
        icon: AdaptiveIcon(
          Icons.manage_accounts_rounded,
          size: 18,
          color: onBar,
        ),
        label: Text(widget.label),
        style: OutlinedButton.styleFrom(
          foregroundColor: onBar,
          backgroundColor: showFocus
              ? accent.withValues(alpha: 0.22)
              : Colors.transparent,
          side: BorderSide(
            color: showFocus ? accent : onBar.withValues(alpha: 0.16),
            width: showFocus ? 2 : 1,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: AppRadius.circular(18),
          ),
        ),
      ),
    );
  }
}

class _HubTile extends StatefulWidget {
  static const double _minHeight = 72;
  static const double _iconSize = 32;

  final BottomNavHubTile tile;
  final int slot;
  final BottomNavTheme theme;
  final bool autofocus;
  final VoidCallback onTap;

  const _HubTile({
    required this.tile,
    required this.slot,
    required this.theme,
    required this.onTap,
    this.autofocus = false,
  });

  @override
  State<_HubTile> createState() => _HubTileState();
}

class _HubTileState extends State<_HubTile> {
  bool _focused = false;

  void _onFocusChange(bool focused) {
    if (_focused != focused) setState(() => _focused = focused);
    if (focused) {
      unawaited(
        Scrollable.ensureVisible(
          context,
          duration: AppMotion.fast,
          curve: AppMotion.enterCurve,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final onBar = widget.theme.onBar;
    final accent = widget.theme.accent;
    final showFocus = InputModeTracker.showFocusVisuals(context, _focused);
    final iconColor = widget.theme.activeColor(widget.slot);
    final tab = widget.tile.tab;
    final label = tab != null
        ? bottomNavTabLabel(l10n, tab)
        : bottomNavHubActionLabel(
            l10n,
            widget.tile.action!,
            silo: BottomNavController.activeServerIsSilo,
          );
    final icon = tab != null
        ? bottomNavTabIconWidget(
            tab,
            active: showFocus,
            size: _HubTile._iconSize,
            color: iconColor,
          )
        : AdaptiveIcon(
            bottomNavHubActionIcon(widget.tile.action!),
            size: _HubTile._iconSize,
            color: iconColor,
          );
    // Capped so a large text setting can't stretch a two-line label's row
    // far past the others.
    final textScaler = MediaQuery.textScalerOf(context).clamp(
      maxScaleFactor: 1.3,
    );

    return Semantics(
      button: true,
      label: label,
      excludeSemantics: true,
      child: Focus(
        autofocus: widget.autofocus,
        onFocusChange: _onFocusChange,
        onKeyEvent: (_, event) {
          if (event is KeyDownEvent && event.logicalKey.isSelectKey) {
            widget.onTap();
            return KeyEventResult.handled;
          }
          return KeyEventResult.ignored;
        },
        child: AnimatedScale(
          scale: showFocus ? 1.04 : 1.0,
          duration: AppMotion.fast,
          curve: AppMotion.enterCurve,
          child: Material(
            type: MaterialType.transparency,
            child: InkWell(
              canRequestFocus: false,
              onTap: widget.onTap,
              borderRadius: AppRadius.circular(18),
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: _HubTile._minHeight),
                child: Ink(
                  decoration: BoxDecoration(
                    color: showFocus
                        ? accent.withValues(alpha: 0.2)
                        : onBar.withValues(alpha: 0.06),
                    borderRadius: AppRadius.circular(18),
                    border: Border.all(
                      color: showFocus ? accent : onBar.withValues(alpha: 0.06),
                      width: showFocus ? 2 : 1,
                    ),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 6,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      icon,
                      const SizedBox(height: 6),
                      Text(
                        label,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                        textScaler: textScaler,
                        style: widget.theme.labelStyle.copyWith(
                          color: onBar,
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _HubRow extends StatefulWidget {
  final IconData icon;
  final String label;
  final BottomNavTheme theme;
  final Widget? trailing;
  final bool autofocus;
  final VoidCallback onTap;

  const _HubRow({
    required this.icon,
    required this.label,
    required this.theme,
    required this.onTap,
    this.trailing,
    this.autofocus = false,
  });

  @override
  State<_HubRow> createState() => _HubRowState();
}

class _HubRowState extends State<_HubRow> {
  final _inertFocusNode = FocusNode(canRequestFocus: false, skipTraversal: true);
  bool _focused = false;

  @override
  void dispose() {
    _inertFocusNode.dispose();
    super.dispose();
  }

  void _onFocusChange(bool focused) {
    if (_focused != focused) setState(() => _focused = focused);
    if (focused) {
      unawaited(
        Scrollable.ensureVisible(
          context,
          duration: AppMotion.fast,
          curve: AppMotion.enterCurve,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final onBar = widget.theme.onBar;
    final accent = widget.theme.accent;
    final showFocus = InputModeTracker.showFocusVisuals(context, _focused);
    final radius = AppRadius.circular(18);
    return Focus(
      autofocus: widget.autofocus,
      onFocusChange: _onFocusChange,
      onKeyEvent: (_, event) {
        if (event is KeyDownEvent && event.logicalKey.isSelectKey) {
          widget.onTap();
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      },
      child: AnimatedContainer(
        duration: AppMotion.fast,
        curve: AppMotion.enterCurve,
        decoration: BoxDecoration(
          color: showFocus ? accent.withValues(alpha: 0.18) : Colors.transparent,
          borderRadius: radius,
          border: Border.all(
            color: showFocus ? accent : Colors.transparent,
            width: 2,
          ),
        ),
        child: Material(
          type: MaterialType.transparency,
          child: ListTile(
            focusNode: _inertFocusNode,
            onTap: widget.onTap,
            shape: RoundedRectangleBorder(borderRadius: radius),
            leading: AdaptiveIcon(
              widget.icon,
              size: 22,
              color: showFocus ? accent : onBar.withValues(alpha: 0.8),
            ),
            title: Text(
              widget.label,
              style: TextStyle(
                color: onBar,
                fontWeight: showFocus ? FontWeight.w700 : FontWeight.w600,
              ),
            ),
            trailing:
                widget.trailing ??
                AdaptiveIcon(
                  Icons.chevron_right_rounded,
                  size: 20,
                  color: showFocus ? onBar : onBar.withValues(alpha: 0.4),
                ),
          ),
        ),
      ),
    );
  }
}
