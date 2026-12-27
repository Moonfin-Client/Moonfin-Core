import 'package:animated_reorderable_list/animated_reorderable_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:server_core/server_core.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../data/services/plugin_sync_service.dart';
import '../../../data/services/rating_icon_provider.dart';
import '../../../preference/user_preferences.dart';
import '../../../util/extensions.dart';
import '../../../util/platform_detection.dart';
import '../../../l10n/app_localizations.dart';
import '../../widgets/adaptive/adaptive_dialog.dart';
import '../../widgets/overlay_sheet.dart';
import '../../widgets/settings/clean_settings_typography.dart';
import '../../widgets/settings/settings_preview_scope.dart';
import 'settings_app_bar.dart';
import '../../widgets/focus/request_initial_focus.dart';
import '../../../util/focus/input_mode_tracker.dart';
import '../../../util/focus/scroll_utils.dart';

// The rating sources MDBList actually returns, plus the Jellyfin community
// rating ('stars') and the viewer's own rating ('personal'). Stored
// selections with unknown sources are ignored.
const _allSources = [
  'personal',
  'tomatoes',
  'tomatoes_audience',
  'imdb',
  'tmdb',
  'metacritic',
  'metacriticuser',
  'trakt',
  'letterboxd',
  'myanimelist',
  'rogerebert',
  'stars',
];

class _RatingItem {
  final String key;
  bool enabled;

  _RatingItem({required this.key, required this.enabled});
}

class RatingsConfigScreen extends StatefulWidget {
  const RatingsConfigScreen({super.key, this.settings});

  /// Which surface's settings this edits and resets. Null is the global set.
  final RatingSettings? settings;

  @override
  State<RatingsConfigScreen> createState() => _RatingsConfigScreenState();
}

class _RatingsConfigScreenState extends State<RatingsConfigScreen> {
  String _sourceLabel(String key, AppLocalizations l10n) => switch (key) {
    'tomatoes' => l10n.rottenTomatoesCritics,
    'tomatoes_audience' => l10n.rottenTomatoesAudience,
    'imdb' => l10n.imdb,
    'tmdb' => l10n.tmdb,
    'metacritic' => l10n.metacritic,
    'metacriticuser' => l10n.metacriticUser,
    'trakt' => l10n.trakt,
    'letterboxd' => l10n.letterboxd,
    'myanimelist' => l10n.myAnimeList,
    'stars' => l10n.communityRating,
    _ => RatingIconProvider.sourceDisplayName(key),
  };

  final _prefs = GetIt.instance<UserPreferences>();
  late final _settings = widget.settings ?? UserPreferences.detailsRatings;
  String _lastEnabledRatingsCsv = '';
  late List<_RatingItem> _items;
  final _focusNodes = <FocusNode>[];
  final _restoreFocusNode = FocusNode(debugLabel: 'ratings_restore');

  @override
  void initState() {
    super.initState();
    _loadFromPrefs();
    _prefs.addListener(_onPrefsChanged);
  }

  @override
  void dispose() {
    _prefs.removeListener(_onPrefsChanged);
    for (final n in _focusNodes) {
      n.dispose();
    }
    _restoreFocusNode.dispose();
    super.dispose();
  }

  void _onPrefsChanged() {
    if (!mounted) return;
    final currentCsv = _prefs.get(_settings.sources);
    if (currentCsv == _lastEnabledRatingsCsv) return;
    setState(_loadFromPrefs);
  }

  void _loadFromPrefs() {
    final csv = _prefs.get(_settings.sources);
    _lastEnabledRatingsCsv = csv;
    final enabled = csv.split(',').where((s) => s.isNotEmpty).toList();

    final items = <_RatingItem>[];
    for (final key in _allSources) {
      items.add(_RatingItem(key: key, enabled: enabled.contains(key)));
    }
    // Sorting by position in the enabled CSV already yields enabled-first
    // (disabled keys resolve to -1 and sink to the bottom) in saved order.
    items.sort((a, b) {
      final indexA = enabled.indexOf(a.key);
      final indexB = enabled.indexOf(b.key);
      if (indexA == -1 && indexB == -1) return 0;
      if (indexA == -1) return 1;
      if (indexB == -1) return -1;
      return indexA.compareTo(indexB);
    });
    _items = items;
    _rebuildFocusNodes();
  }

  void _rebuildFocusNodes() {
    for (final n in _focusNodes) {
      n.dispose();
    }
    _focusNodes.clear();
    for (var i = 0; i < _items.length; i++) {
      _focusNodes.add(FocusNode(debugLabel: 'rating_$i'));
    }
  }

  void _save() {
    final csv = _items.where((i) => i.enabled).map((i) => i.key).join(',');
    // Keep local ordering/focus stable for in-screen edits; external updates
    // still refresh via _onPrefsChanged when the stored CSV differs.
    _lastEnabledRatingsCsv = csv;
    _prefs.set(_settings.sources, csv);

    final syncService = GetIt.instance<PluginSyncService>();
    if (syncService.pluginAvailable) {
      final client = GetIt.instance<MediaServerClient>();
      syncService.pushSettings(client);
    }
  }

  Future<void> _resetToDefaults() async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showFocusRestoringDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog.adaptive(
        title: Text(l10n.resetRatingsTitle),
        content: Text(l10n.resetRatingsDescription),
        actions: [
          // Focused on open, so a remote lands on the harmless action rather
          // than on the dialog scope, where the first press would go on waking
          // focus up instead of moving between the two.
          adaptiveDialogAction(
            onPressed: () => Navigator.pop(dialogContext, false),
            autofocus: true,
            focusRingColor: AppColorScheme.accent,
            child: Text(l10n.cancel),
          ),
          adaptiveDialogAction(
            onPressed: () => Navigator.pop(dialogContext, true),
            isDestructive: true,
            focusRingColor: AppColorScheme.accent,
            child: Text(l10n.reset),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    await _prefs.batchNotifications(() async {
      // Every ratings setting of this surface, including the ones the parent
      // screen shows, so the reset covers the whole set rather than just the
      // source list.
      for (final pref in _settings.all) {
        await _prefs.removePreference(pref);
      }
    });

    if (!mounted) return;
    setState(_loadFromPrefs);

    // Forced, because a reset has to overwrite whatever the server holds. A
    // plain push is skipped when the payload matches what this device sent
    // last, which is exactly the case when the settings were already default.
    final syncService = GetIt.instance<PluginSyncService>();
    if (syncService.pluginAvailable) {
      await syncService.pushSettings(
        GetIt.instance<MediaServerClient>(),
        force: true,
      );
    }

    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(l10n.ratingsReset)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final useControllerList =
        PlatformDetection.isTV ||
        InputModeTracker.of(context) == InputMode.keyboard;
    return withCleanSettingsTypography(
      context,
      RequestInitialFocus(
        targetNode: useControllerList
            ? (_items.isNotEmpty ? _focusNodes[0] : _restoreFocusNode)
            : null,
        child: Scaffold(
          appBar: buildSettingsAppBar(
            context,
            Text(l10n.ratings),
            actions: [
              IconButton(
                focusNode: _restoreFocusNode,
                style: IconButton.styleFrom(
                  focusColor: AppColorScheme.accent.withValues(alpha: 0.18),
                ),
                icon: const Icon(Icons.restore),
                tooltip: l10n.resetToDefaults,
                onPressed: _resetToDefaults,
              ),
            ],
          ),
          body: SettingsPreviewReporter(
            describe: () => SettingsPreviewEntry(
              prefKey: _settings.sources.key,
              title: l10n.ratingSources,
              description: l10n.ratingSourcesDescription,
            ),
            child: useControllerList
                ? _buildTvList(l10n)
                : _buildReorderableList(l10n),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(AppLocalizations l10n) {
    return ListTile(
      leading: const Icon(Icons.reorder),
      title: Text(l10n.ratingSources),
      subtitle: Text(l10n.ratingSourcesDescription),
    );
  }

  Widget _buildReorderableList(AppLocalizations l10n) {
    return ListView(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).padding.bottom + 16,
      ),
      children: [
        _buildHeader(l10n),
        ReorderableListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: _items.length,
          onReorder: (oldIndex, newIndex) {
            if (newIndex > oldIndex) newIndex--;
            _moveItemTo(oldIndex, newIndex);
          },
          itemBuilder: (context, index) {
            final item = _items[index];
            return _ReorderableTile(
              key: ValueKey(item.key),
              focusNode: _focusNodes[index],
              label: _sourceLabel(item.key, l10n),
              enabled: item.enabled,
              isFirst: index == 0,
              isLast: index == _items.length - 1,
              trailing: ReorderableDragStartListener(
                index: index,
                child: Icon(
                  Icons.drag_handle,
                  color: Theme.of(
                    context,
                  ).colorScheme.onSurface.withValues(alpha: 0.7),
                ),
              ),
              onToggle: (enabled) => _toggleRatingItem(index, enabled),
              onMoveUp: () => _moveItemTo(index, index - 1),
              onMoveDown: () => _moveItemTo(index, index + 1),
            );
          },
        ),
      ],
    );
  }

  Widget _buildTvList(AppLocalizations l10n) {
    return CustomScrollView(
      scrollCacheExtent: const ScrollCacheExtent.pixels(3000.0),
      slivers: [
        SliverToBoxAdapter(child: _buildHeader(l10n)),
        ReorderableAnimatedListImpl<_RatingItem>(
          items: _items,
          scrollDirection: Axis.vertical,
          // Comparing the enabled state and turning off swap detection makes a
          // toggled row read as a removal from its old slot and an insert at
          // its sorted slot, so it animates instead of jumping.
          isSameItem: (a, b) => a.key == b.key && a.enabled == b.enabled,
          enableSwap: true,
          enterTransition: [FadeIn(), SizeAnimation()],
          exitTransition: [FadeIn(), SizeAnimation()],
          itemBuilder: (context, itemIndex) {
            final item = _items[itemIndex];
            return _ReorderableTile(
              key: ValueKey('${item.key}:${item.enabled}'),
              focusNode: _focusNodes[itemIndex],
              label: _sourceLabel(item.key, l10n),
              enabled: item.enabled,
              isFirst: itemIndex == 0,
              isLast: itemIndex == _items.length - 1,
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (itemIndex != 0) const Icon(Icons.arrow_left, size: 18),
                  if (itemIndex != _items.length - 1)
                    const Icon(Icons.arrow_right, size: 18),
                ],
              ),
              onToggle: (enabled) => _toggleRatingItem(itemIndex, enabled),
              onMoveUp: () => _moveItemTo(itemIndex, itemIndex - 1),
              onMoveDown: () => _moveItemTo(itemIndex, itemIndex + 1),
            );
          },
        ),
      ],
    );
  }

  void _toggleRatingItem(int index, bool enabled) {
    final toggledKey = _items[index].key;
    final nodeMap = <String, FocusNode>{};
    for (var i = 0; i < _items.length; i++) {
      nodeMap[_items[i].key] = _focusNodes[i];
    }

    setState(() {
      _items[index].enabled = enabled;
      _items = _items.sortedEnabledAboveDisabled((i) => i.enabled);

      final newNodes = <FocusNode>[];
      for (final item in _items) {
        final node = nodeMap[item.key];
        if (node != null) {
          newNodes.add(node);
        } else {
          newNodes.add(FocusNode(debugLabel: 'rating_new'));
        }
      }
      _focusNodes.clear();
      _focusNodes.addAll(newNodes);
    });

    _save();

    // Keep focus on the neighbor that slid into the toggled row's old slot so
    // the viewport stays put. If the item didn't move (it was the last row),
    // step to the previous neighbor instead.
    final newIndex = _items.indexWhere((i) => i.key == toggledKey);
    final targetIndex = (newIndex == index && index > 0) ? index - 1 : index;
    _focusItemAndEnsureVisible(targetIndex);
  }

  void _focusItemAndEnsureVisible(int index) {
    focusItemAndEnsureVisible(
      isMounted: () => mounted,
      focusNodes: _focusNodes,
      index: index,
    );
  }

  void _moveItemTo(int index, int newIndex) {
    if (newIndex < 0 || newIndex >= _items.length || index == newIndex) return;
    setState(() {
      final item = _items.removeAt(index);
      _items.insert(newIndex, item);
      final node = _focusNodes.removeAt(index);
      _focusNodes.insert(newIndex, node);
    });
    _save();
    _focusItemAndEnsureVisible(newIndex);
  }
}

class _ReorderableTile extends StatefulWidget {
  final FocusNode focusNode;
  final String label;
  final bool enabled;
  final bool isFirst;
  final bool isLast;
  final Widget? trailing;
  final ValueChanged<bool> onToggle;
  final VoidCallback onMoveUp;
  final VoidCallback onMoveDown;

  const _ReorderableTile({
    super.key,
    required this.focusNode,
    required this.label,
    required this.enabled,
    required this.isFirst,
    required this.isLast,
    this.trailing,
    required this.onToggle,
    required this.onMoveUp,
    required this.onMoveDown,
  });

  @override
  State<_ReorderableTile> createState() => _ReorderableTileState();
}

class _ReorderableTileState extends State<_ReorderableTile> {
  bool _focused = false;

  @override
  void initState() {
    super.initState();
    _focused = widget.focusNode.hasFocus;
  }

  @override
  void didUpdateWidget(covariant _ReorderableTile oldWidget) {
    super.didUpdateWidget(oldWidget);
    final hasFocus = widget.focusNode.hasFocus;
    if (_focused != hasFocus) {
      _focused = hasFocus;
    }
  }

  void _ensureFocusedTileVisible() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_focused) return;
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOut,
        alignment: 0.2,
        alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtEnd,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final bg = _focused
        ? colorScheme.primary.withValues(alpha: 0.18)
        : Colors.transparent;

    return Focus(
      focusNode: widget.focusNode,
      onFocusChange: (f) {
        if (_focused != f && mounted) {
          setState(() => _focused = f);
        }
        if (f) {
          _ensureFocusedTileVisible();
        }
      },
      onKeyEvent: (node, event) {
        if (event is! KeyDownEvent) return KeyEventResult.ignored;
        if (event.logicalKey == LogicalKeyboardKey.arrowLeft &&
            !widget.isFirst) {
          widget.onMoveUp();
          return KeyEventResult.handled;
        }
        if (event.logicalKey == LogicalKeyboardKey.arrowRight &&
            !widget.isLast) {
          widget.onMoveDown();
          return KeyEventResult.handled;
        }
        if (event.logicalKey == LogicalKeyboardKey.select ||
            event.logicalKey == LogicalKeyboardKey.enter) {
          widget.onToggle(!widget.enabled);
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 90),
        color: bg,
        child: Material(
          type: MaterialType.transparency,
          child: ListTile(
            onTap: () => widget.onToggle(!widget.enabled),
            leading: Icon(
              widget.enabled ? Icons.check_box : Icons.check_box_outline_blank,
              color: widget.enabled ? colorScheme.primary : null,
            ),
            title: Text(widget.label),
            trailing: widget.trailing,
          ),
        ),
      ),
    );
  }
}
