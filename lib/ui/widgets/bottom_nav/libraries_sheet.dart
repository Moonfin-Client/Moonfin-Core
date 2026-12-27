import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../data/models/aggregated_library.dart';
import '../../../l10n/app_localizations.dart';
import '../../../preference/preference_constants.dart';
import '../../../util/focus/dpad_keys.dart';
import '../../../util/focus/input_mode_tracker.dart';
import '../../../util/game_library.dart';
import '../../navigation/destinations.dart';
import '../adaptive/sf_symbol.dart';
import 'bottom_nav_controller.dart';
import 'bottom_nav_sheet.dart';
import 'bottom_nav_theme.dart';

/// The Libraries tab. Libraries have no screen of their own, so the tab asks
/// which one to open.
Future<void> showBottomNavLibrariesSheet({
  required BuildContext context,
  required BottomNavController controller,
  required BottomNavTheme theme,
  required BottomNavbarStyle style,
  required double barHeight,
}) {
  return showBottomNavSheet(
    context: context,
    theme: theme,
    style: style,
    barHeight: barHeight,
    builder: (sheetContext) => _LibrariesSheet(
      libraries: controller.navLibraries,
      theme: theme,
      onOpen: (lib) {
        Navigator.of(sheetContext).pop();
        if (!context.mounted) return;
        context.navigateTopLevel(
          libraryRoute(
            lib.id,
            lib.collectionType,
            lib.name,
            serverId: lib.serverId,
          ),
        );
      },
    ),
  );
}

IconData _libraryIcon(String? collectionType) =>
    switch ((collectionType ?? '').toLowerCase()) {
      'movies' => Icons.movie_rounded,
      'tvshows' => Icons.tv_rounded,
      'music' => Icons.music_note_rounded,
      'books' || 'audiobooks' => Icons.menu_book_rounded,
      'livetv' => Icons.live_tv_rounded,
      'homevideos' || 'photos' => Icons.photo_library_rounded,
      'boxsets' => Icons.collections_bookmark_rounded,
      _ => Icons.video_library_rounded,
    };

class _LibrariesSheet extends StatefulWidget {
  final List<AggregatedLibrary> libraries;
  final BottomNavTheme theme;
  final ValueChanged<AggregatedLibrary> onOpen;

  const _LibrariesSheet({
    required this.libraries,
    required this.theme,
    required this.onOpen,
  });

  @override
  State<_LibrariesSheet> createState() => _LibrariesSheetState();
}

class _LibrariesSheetState extends State<_LibrariesSheet> {
  late List<FocusNode> _nodes;

  @override
  void initState() {
    super.initState();
    _nodes = [
      for (var i = 0; i < widget.libraries.length; i++)
        FocusNode(debugLabel: 'LibrariesSheetItem:$i'),
    ];
  }

  @override
  void didUpdateWidget(_LibrariesSheet oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.libraries.length != widget.libraries.length) {
      for (final node in _nodes) {
        node.dispose();
      }
      _nodes = [
        for (var i = 0; i < widget.libraries.length; i++)
          FocusNode(debugLabel: 'LibrariesSheetItem:$i'),
      ];
    }
  }

  @override
  void dispose() {
    for (final node in _nodes) {
      node.dispose();
    }
    super.dispose();
  }

  KeyEventResult _onItemKey(int index, KeyEvent event) {
    if (!event.isActionable) return KeyEventResult.ignored;
    final key = event.logicalKey;
    if (key.isUpKey) {
      if (index > 0) _nodes[index - 1].requestFocus();
      return KeyEventResult.handled;
    }
    if (key.isDownKey) {
      if (index + 1 < _nodes.length) _nodes[index + 1].requestFocus();
      return KeyEventResult.handled;
    }
    if (key.isLeftKey || key.isRightKey) {
      return KeyEventResult.handled;
    }
    if (event is KeyDownEvent && key.isSelectKey) {
      widget.onOpen(widget.libraries[index]);
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final onBar = widget.theme.onBar;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        BottomNavSheetGrabber(color: onBar),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 2, 20, 10),
          child: Text(
            l10n.libraries,
            style: widget.theme.labelStyle.copyWith(
              color: onBar,
              fontSize: 17,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        Flexible(
          child: ListView(
            shrinkWrap: true,
            padding: const EdgeInsets.fromLTRB(8, 0, 8, 12),
            children: [
              for (var i = 0; i < widget.libraries.length; i++)
                _LibrarySheetRow(
                  library: widget.libraries[i],
                  theme: widget.theme,
                  focusNode: _nodes[i],
                  autofocus: i == 0,
                  onKeyEvent: (_, event) => _onItemKey(i, event),
                  onTap: () => widget.onOpen(widget.libraries[i]),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _LibrarySheetRow extends StatefulWidget {
  final AggregatedLibrary library;
  final BottomNavTheme theme;
  final FocusNode focusNode;
  final bool autofocus;
  final FocusOnKeyEventCallback onKeyEvent;
  final VoidCallback onTap;

  const _LibrarySheetRow({
    required this.library,
    required this.theme,
    required this.focusNode,
    required this.autofocus,
    required this.onKeyEvent,
    required this.onTap,
  });

  @override
  State<_LibrarySheetRow> createState() => _LibrarySheetRowState();
}

class _LibrarySheetRowState extends State<_LibrarySheetRow> {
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
          alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtEnd,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final onBar = widget.theme.onBar;
    final showFocus = InputModeTracker.showFocusVisuals(context, _focused);
    final accent = widget.theme.accent;
    final radius = AppRadius.circular(16);

    return Focus(
      focusNode: widget.focusNode,
      autofocus: widget.autofocus,
      onFocusChange: _onFocusChange,
      onKeyEvent: widget.onKeyEvent,
      child: AnimatedContainer(
        duration: AppMotion.fast,
        curve: AppMotion.enterCurve,
        margin: const EdgeInsets.symmetric(vertical: 2),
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
            shape: RoundedRectangleBorder(borderRadius: radius),
            leading: Container(
              width: 36,
              height: 36,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: accent.withValues(alpha: showFocus ? 0.28 : 0.16),
                borderRadius: AppRadius.circular(12),
              ),
              child: AdaptiveIcon(
                _libraryIcon(widget.library.collectionType),
                size: 20,
                color: widget.theme.activeColor(0),
              ),
            ),
            title: Text(
              widget.library.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: onBar,
                fontWeight: showFocus ? FontWeight.w700 : FontWeight.w600,
              ),
            ),
            onTap: widget.onTap,
          ),
        ),
      ),
    );
  }
}
