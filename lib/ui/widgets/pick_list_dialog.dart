import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../l10n/app_localizations.dart';
import '../../util/accent_folding.dart';
import '../../util/focus/dpad_keys.dart';
import '../../util/platform_detection.dart';
import 'focusable_dialog_row.dart';
import 'local_search_field.dart';

typedef PickListEntry = ({String id, String name});

/// The dialog that picks the collection or playlist to add to: a row that makes
/// a new one, and under it the [entries], with a search field when there are
/// any.
class PickListDialog extends StatefulWidget {
  const PickListDialog({
    super.key,
    required this.title,
    required this.createLabel,
    required this.onCreate,
    required this.entries,
    required this.entryIcon,
    required this.emptyLabel,
    required this.onPick,
  });

  final String title;
  final String createLabel;
  final VoidCallback onCreate;

  /// Null while they load.
  final List<PickListEntry>? entries;
  final IconData entryIcon;
  final String emptyLabel;
  final ValueChanged<String> onPick;

  @override
  State<PickListDialog> createState() => _PickListDialogState();
}

class _PickListDialogState extends State<PickListDialog> {
  static const _listHeight = 400.0;

  /// Below this height, as over a phone's keyboard, the title and Cancel make
  /// room for the list, and below the other one the row for a new list too.
  /// Tapping beside the dialog still closes it. Scrolling the whole dialog
  /// instead would send a remote past the list, straight to Cancel.
  static const _roomForAll = 400.0;
  static const _roomForCreate = 200.0;

  final _searchController = TextEditingController();
  final _searchFocus = FocusNode(debugLabel: 'pickListSearch');

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocus.dispose();
    super.dispose();
  }

  /// A text field keeps Up and Down to itself, which would leave a keyboard
  /// only Tab to get out with. On TV they already move on.
  KeyEventResult _onSearchKey(FocusNode node, KeyEvent event) {
    if (PlatformDetection.isTV || !event.isActionable) {
      return KeyEventResult.ignored;
    }
    final key = event.logicalKey;
    if (!key.isUpKey && !key.isDownKey) return KeyEventResult.ignored;
    _searchFocus.focusInDirection(
      key.isUpKey ? TraversalDirection.up : TraversalDirection.down,
    );
    return KeyEventResult.handled;
  }

  Widget _emptyMessage({required double vertical}) => Padding(
    padding: EdgeInsets.symmetric(horizontal: 24, vertical: vertical),
    child: Text(
      widget.emptyLabel,
      style: TextStyle(color: AppColorScheme.onSurface.withValues(alpha: 0.5)),
    ),
  );

  Widget _list(List<PickListEntry> entries) {
    if (entries.isEmpty) return _emptyMessage(vertical: 24);
    final query = foldForSearch(_searchController.text.trim());
    final found = [
      for (final entry in entries)
        if (foldForSearch(entry.name).contains(query)) entry,
    ];
    // The whole list stays under what a search finds and keeps its height, so
    // the field doesn't move while typing.
    return IndexedStack(
      index: query.isEmpty ? 0 : 1,
      children: [
        _rows(entries),
        if (query.isNotEmpty)
          // No higher than a row, as there may be only one.
          found.isEmpty
              ? _emptyMessage(vertical: 13)
              // Each search starts at its first match.
              : _rows(found, key: ValueKey(query)),
      ],
    );
  }

  Widget _rows(List<PickListEntry> shown, {Key? key}) {
    return ListView.builder(
      key: key,
      shrinkWrap: true,
      itemCount: shown.length,
      itemBuilder: (_, i) => FocusableDialogRow(
        icon: widget.entryIcon,
        label: shown[i].name,
        onTap: () => widget.onPick(shown[i].id),
      ),
    );
  }

  Widget _content(BuildContext context, double height) {
    final l10n = AppLocalizations.of(context);
    final entries = widget.entries;
    final divider = Container(
      height: 1,
      color: AppColorScheme.onSurface.withValues(alpha: 0.08),
    );
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (height >= _roomForAll) ...[
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 12),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                widget.title,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: AppColorScheme.onSurface,
                ),
              ),
            ),
          ),
          divider,
          const SizedBox(height: 8),
        ],
        if (height >= _roomForCreate)
          FocusableDialogRow(
            // Keyed like the field, which keeps its focus as others make room.
            key: const ValueKey('create'),
            icon: Icons.add,
            label: widget.createLabel,
            onTap: widget.onCreate,
            autofocus: true,
          ),
        if (entries != null && entries.isNotEmpty)
          Padding(
            key: const ValueKey('search'),
            padding: const EdgeInsets.fromLTRB(24, 4, 24, 8),
            child: Focus(
              canRequestFocus: false,
              skipTraversal: true,
              onKeyEvent: _onSearchKey,
              child: LocalSearchField(
                controller: _searchController,
                focusNode: _searchFocus,
                hint: l10n.search,
                onChanged: (_) => setState(() {}),
              ),
            ),
          ),
        if (entries == null)
          Padding(
            padding: const EdgeInsets.all(24),
            child: Center(
              child: CircularProgressIndicator(
                color: AppColorScheme.accent,
                strokeWidth: 2,
              ),
            ),
          )
        else
          Flexible(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: _listHeight),
              child: _list(entries),
            ),
          ),
        if (height >= _roomForAll) ...[
          const SizedBox(height: 4),
          divider,
          const SizedBox(height: 4),
          FocusableDialogRow(
            label: l10n.cancel,
            onTap: () => Navigator.pop(context),
            dimmed: true,
          ),
        ],
      ],
    );
  }

  @override
  Widget build(BuildContext context) => Dialog(
    backgroundColor: Colors.transparent,
    child: LayoutBuilder(
      builder: (context, constraints) => Container(
        clipBehavior: Clip.antiAlias,
        constraints: const BoxConstraints(minWidth: 340, maxWidth: 440),
        decoration: BoxDecoration(
          color: AppColorScheme.surface.withValues(alpha: 0.9),
          borderRadius: AppRadius.circular(20),
          border: Border.fromBorderSide(
            ThemeRegistry.active.borders.chipBorder,
          ),
        ),
        padding: EdgeInsets.symmetric(
          vertical: constraints.maxHeight >= _roomForAll ? 20 : 8,
        ),
        child: _content(context, constraints.maxHeight),
      ),
    ),
  );
}
