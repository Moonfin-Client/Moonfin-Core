import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../data/models/reader_settings.dart';
import '../../../l10n/app_localizations.dart';
import '../../../util/platform_detection.dart';
import 'reader_chrome_bar.dart';

class ReaderHubEntry {
  final String title;
  final String? trailing;
  final int depth;
  final bool isCurrent;
  final VoidCallback onTap;
  final VoidCallback? onDelete;

  const ReaderHubEntry({
    required this.title,
    required this.onTap,
    this.trailing,
    this.depth = 0,
    this.isCurrent = false,
    this.onDelete,
  });
}

Future<void> showReaderContentsHub({
  required BuildContext context,
  required Color accent,
  required ReaderThemeColors pageColors,
  required List<ReaderHubEntry> chapters,
  required List<ReaderHubEntry> bookmarks,
  required List<ReaderHubEntry> highlights,
  required bool isPlayed,
  required VoidCallback onToggleRead,
  required VoidCallback onReload,
  String? progressLabel,
  String? extraActionLabel,
  IconData? extraActionIcon,
  VoidCallback? onExtraAction,
}) {
  final surface = pageColors.isDark
      ? Color.alphaBlend(
          Colors.white.withValues(alpha: 0.06),
          pageColors.background,
        )
      : Color.alphaBlend(
          Colors.white.withValues(alpha: 0.7),
          pageColors.background,
        );

  final body = _ContentsHubBody(
    accent: accent,
    surface: surface,
    textColor: pageColors.foreground,
    chapters: chapters,
    bookmarks: bookmarks,
    highlights: highlights,
    isPlayed: isPlayed,
    onToggleRead: onToggleRead,
    onReload: onReload,
    progressLabel: progressLabel,
    extraActionLabel: extraActionLabel,
    extraActionIcon: extraActionIcon,
    onExtraAction: onExtraAction,
  );

  if (PlatformDetection.useDesktopUi) {
    return showGeneralDialog<void>(
      context: context,
      barrierDismissible: true,
      barrierLabel: AppLocalizations.of(context).readerContents,
      barrierColor: const Color(0xB3000000),
      transitionDuration: const Duration(milliseconds: 220),
      pageBuilder: (ctx, _, _) {
        final media = MediaQuery.of(ctx);
        final width = (media.size.width * 0.4).clamp(320.0, 460.0);
        return Align(
          alignment: Alignment.centerLeft,
          child: Material(
            color: surface,
            child: SizedBox(
              width: width,
              height: media.size.height,
              child: SafeArea(child: body),
            ),
          ),
        );
      },
      transitionBuilder: (ctx, animation, _, child) => SlideTransition(
        position: Tween<Offset>(begin: const Offset(-1, 0), end: Offset.zero)
            .animate(
              CurvedAnimation(parent: animation, curve: Curves.easeOutCubic),
            ),
        child: child,
      ),
    );
  }

  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    backgroundColor: surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
    ),
    builder: (ctx) => FractionallySizedBox(heightFactor: 0.85, child: body),
  );
}

enum _HubTab { chapters, bookmarks, highlights }

class _ContentsHubBody extends StatefulWidget {
  final Color accent;
  final Color surface;
  final Color textColor;
  final List<ReaderHubEntry> chapters;
  final List<ReaderHubEntry> bookmarks;
  final List<ReaderHubEntry> highlights;
  final bool isPlayed;
  final VoidCallback onToggleRead;
  final VoidCallback onReload;
  final String? progressLabel;
  final String? extraActionLabel;
  final IconData? extraActionIcon;
  final VoidCallback? onExtraAction;

  const _ContentsHubBody({
    required this.accent,
    required this.surface,
    required this.textColor,
    required this.chapters,
    required this.bookmarks,
    required this.highlights,
    required this.isPlayed,
    required this.onToggleRead,
    required this.onReload,
    this.progressLabel,
    this.extraActionLabel,
    this.extraActionIcon,
    this.onExtraAction,
  });

  @override
  State<_ContentsHubBody> createState() => _ContentsHubBodyState();
}

class _ContentsHubBodyState extends State<_ContentsHubBody> {
  _HubTab _tab = _HubTab.chapters;
  String _query = '';
  // Deleting leaves the panel open, so it keeps its own lists to take rows
  // out of.
  late final List<ReaderHubEntry> _bookmarks = [...widget.bookmarks];
  late final List<ReaderHubEntry> _highlights = [...widget.highlights];
  final ScrollController _scroll = ScrollController();
  final GlobalKey _currentRow = GlobalKey();
  final FocusNode _currentFocus = FocusNode();
  late final int _current = widget.chapters.indexWhere((e) => e.isCurrent);

  @override
  void initState() {
    super.initState();
    if (_current >= 0) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _revealCurrent());
    }
  }

  @override
  void dispose() {
    _scroll.dispose();
    _currentFocus.dispose();
    super.dispose();
  }

  /// Opens the list at the chapter being read. Rows far down aren't built
  /// yet, so it jumps near the row first and then brings it into view. On TV
  /// the remote goes there too, since the row wasn't built in time to take
  /// focus when the panel opened.
  void _revealCurrent() {
    if (!mounted || !_scroll.hasClients) return;
    final position = _scroll.position;
    // Rows are 40 points high on macOS and 48 elsewhere, so the height comes
    // from the laid out list.
    final rowHeight =
        (position.maxScrollExtent + position.viewportDimension) /
        widget.chapters.length;
    position.jumpTo(
      (_current * rowHeight - position.viewportDimension / 3).clamp(
        0.0,
        position.maxScrollExtent,
      ),
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final row = _currentRow.currentContext;
      if (mounted && row != null) {
        Scrollable.ensureVisible(row, alignment: 0.3);
        if (PlatformDetection.isTV) _currentFocus.requestFocus();
      }
    });
  }

  Color get _accent => widget.accent;
  Color get _text => widget.textColor;
  Color get _muted => widget.textColor.withValues(alpha: 0.6);
  Color get _fill => widget.textColor.withValues(alpha: 0.07);

  List<ReaderHubEntry> get _active => switch (_tab) {
    _HubTab.chapters => widget.chapters,
    _HubTab.bookmarks => _bookmarks,
    _HubTab.highlights => _highlights,
  };

  List<ReaderHubEntry> get _filtered {
    if (_query.trim().isEmpty) return _active;
    final q = _query.toLowerCase();
    return _active.where((e) => e.title.toLowerCase().contains(q)).toList();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
          child: Row(
            children: [
              _tabChip(l10n.chapters, _HubTab.chapters),
              const SizedBox(width: 8),
              _tabChip(l10n.bookmarks, _HubTab.bookmarks),
              const SizedBox(width: 8),
              _tabChip(l10n.readerHighlights, _HubTab.highlights),
            ],
          ),
        ),
        // A remote would open the keyboard just by passing through the field.
        if (!PlatformDetection.isTV)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: TextField(
              onChanged: (v) => setState(() => _query = v),
              style: TextStyle(color: _text, fontSize: 14),
              decoration: InputDecoration(
                isDense: true,
                hintText: l10n.search,
                hintStyle: TextStyle(color: _muted),
                prefixIcon: Icon(Icons.search, color: _muted, size: 18),
                filled: true,
                fillColor: _fill,
                contentPadding: const EdgeInsets.symmetric(vertical: 10),
                border: OutlineInputBorder(
                  borderRadius: AppRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
        Flexible(child: _list(l10n)),
        _footer(l10n),
      ],
    );
  }

  Widget _tabChip(String label, _HubTab tab) {
    final selected = _tab == tab;
    return Expanded(
      child: readerPressable(
        onTap: () => setState(() => _tab = tab),
        radius: 20,
        // On TV the remote starts on the chapter being read when there is one.
        autofocus: selected && (!PlatformDetection.isTV || _current < 0),
        child: Container(
          height: 34,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected ? _accent : _fill,
            borderRadius: AppRadius.circular(20),
          ),
          child: Text(
            label,
            style: TextStyle(
              color: selected ? Colors.white : _text,
              fontSize: 12.5,
              fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ),
      ),
    );
  }

  Widget _list(AppLocalizations l10n) {
    final items = _filtered;
    if (items.isEmpty) {
      final msg = switch (_tab) {
        _HubTab.chapters => l10n.noTableOfContentsAvailable,
        _HubTab.bookmarks => l10n.noBookmarksYet,
        _HubTab.highlights => l10n.readerNoHighlights,
      };
      return Padding(
        padding: const EdgeInsets.all(28),
        child: Center(
          child: Text(
            msg,
            textAlign: TextAlign.center,
            style: TextStyle(color: _muted),
          ),
        ),
      );
    }
    return ListView.builder(
      key: ValueKey(_tab),
      controller: _scroll,
      shrinkWrap: true,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      itemCount: items.length,
      itemBuilder: (context, i) {
        final e = items[i];
        // Several PDF outline entries can start on the page being read, and
        // only the first can hold the key and the focus.
        final current = _tab == _HubTab.chapters && i == _current;
        return ListTile(
          key: current ? _currentRow : null,
          focusNode: current ? _currentFocus : null,
          dense: true,
          contentPadding: EdgeInsets.fromLTRB(12.0 + e.depth * 14, 0, 8, 0),
          title: Text(
            e.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: e.isCurrent ? _accent : _text,
              fontSize: 14,
              fontWeight: e.isCurrent ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
          trailing: e.onDelete != null
              ? IconButton(
                  icon: Icon(Icons.delete_outline, color: _muted, size: 18),
                  onPressed: () {
                    setState(() {
                      _bookmarks.remove(e);
                      _highlights.remove(e);
                    });
                    e.onDelete!();
                  },
                )
              : (e.trailing != null
                    ? Text(
                        e.trailing!,
                        style: TextStyle(
                          color: e.isCurrent ? _accent : _muted,
                          fontSize: 12,
                        ),
                      )
                    : null),
          onTap: () {
            Navigator.of(context).maybePop();
            e.onTap();
          },
        );
      },
    );
  }

  Widget _footer(AppLocalizations l10n) {
    return SafeArea(
      top: false,
      child: Container(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(color: _muted.withValues(alpha: 0.18)),
          ),
        ),
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
        child: Row(
          children: [
            // Longer translations scroll instead of overflowing.
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _footerAction(
                      widget.isPlayed
                          ? Icons.check_circle
                          : Icons.check_circle_outline,
                      widget.isPlayed ? l10n.read : l10n.readerMarkRead,
                      () {
                        Navigator.of(context).maybePop();
                        widget.onToggleRead();
                      },
                    ),
                    const SizedBox(width: 18),
                    _footerAction(Icons.refresh, l10n.readerReload, () {
                      Navigator.of(context).maybePop();
                      widget.onReload();
                    }),
                    if (widget.onExtraAction != null) ...[
                      const SizedBox(width: 18),
                      _footerAction(
                        widget.extraActionIcon ?? Icons.tune,
                        widget.extraActionLabel ?? l10n.more,
                        widget.onExtraAction!,
                      ),
                    ],
                  ],
                ),
              ),
            ),
            if (widget.progressLabel != null) ...[
              const SizedBox(width: 12),
              Text(
                widget.progressLabel!,
                style: TextStyle(color: _muted, fontSize: 12),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _footerAction(IconData icon, String label, VoidCallback onTap) {
    return readerPressable(
      onTap: onTap,
      radius: 8,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18, color: _text),
          const SizedBox(width: 6),
          Text(label, style: TextStyle(color: _text, fontSize: 12.5)),
        ],
      ),
    );
  }
}
