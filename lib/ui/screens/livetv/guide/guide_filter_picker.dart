import 'package:custom_tv_text_field/custom_tv_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../../data/viewmodels/live_tv_guide_view_model.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../util/accent_folding.dart';
import '../../../../util/focus/dpad_keys.dart';
import '../../../../util/focus/key_event_utils.dart';
import '../../../../util/platform_detection.dart';
import '../../../widgets/local_search_field.dart';
import '../../../widgets/marquee_text.dart';
import '../../../widgets/overlay_sheet.dart';
import 'guide_filter_labels.dart';

export '../../../../data/viewmodels/live_tv_guide_view_model.dart'
    show GuideFilterChoice;

class GuideFilterPicker extends StatefulWidget {
  const GuideFilterPicker({
    super.key,
    required this.vm,
    required this.includeGroups,
    required this.includeCategories,
    required this.sidePanel,
    this.onDirectionalClose,
  });

  final LiveTvGuideViewModel vm;
  final bool includeGroups;
  final bool Function() includeCategories;
  final bool sidePanel;
  final VoidCallback? onDirectionalClose;

  @override
  State<GuideFilterPicker> createState() => _GuideFilterPickerState();
}

typedef _Row = ({String label, GuideFilterChoice? id});

class _GuideFilterPickerState extends State<GuideFilterPicker> {
  final _searchFieldKey = GlobalKey();
  final _tvSearchKey = GlobalKey<CustomTVTextFieldState>();
  final _search = TextEditingController();
  final _searchFocus = FocusNode();
  final _nodes = <GuideFilterChoice, FocusNode>{};
  GuideFilterChoice? _focusedRow;
  ScrollController? _scroll;
  bool _resetScrollOnAttach = false;
  String _query = '';
  Map<GuideFilterChoice, int> _visibleIndices = const {};

  @override
  void initState() {
    super.initState();
    if (!PlatformDetection.isTV) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || ModalRoute.isCurrentOf(context) != true) return;
      _focusRow(widget.sidePanel ? widget.vm.filterChoice : null);
    });
  }

  @override
  void didUpdateWidget(GuideFilterPicker oldWidget) {
    super.didUpdateWidget(oldWidget);
    final focused = _focusedRow;
    if (focused == null) return;
    final (filter, group) = focused;
    if ((group != null && !widget.includeGroups) ||
        (filter.isProgrammeCategory && !widget.includeCategories())) {
      _searchFocus.requestFocus();
    }
  }

  void _focusRow(GuideFilterChoice? id) {
    final index = _visibleIndices[id];
    final scroll = _scroll;
    if (id == null || index == null || scroll == null || !scroll.hasClients) {
      _searchFocus.requestFocus();
      return;
    }
    final height = _rowHeight;
    final top = index * height;
    final position = scroll.position;
    final visibleRoom = (position.viewportDimension - height).clamp(
      0.0,
      double.infinity,
    );
    final offset = position.pixels
        .clamp(top - visibleRoom, top)
        .clamp(0.0, position.maxScrollExtent);
    if (position.pixels != offset) scroll.jumpTo(offset);
    // Lazy rows beyond the old viewport attach during the next layout.
    _nodes.putIfAbsent(id, FocusNode.new).requestFocus();
  }

  double get _rowHeight => MediaQuery.textScalerOf(context).scale(20) + 36;

  List<_Row> _rows(AppLocalizations l10n) {
    final rows = <_Row>[];
    void addSection(Iterable<GuideFilterChoice> choices, {String? heading}) {
      for (final choice in choices) {
        final label = guideFilterChoiceLabel(choice, l10n);
        if (_query.isNotEmpty && !foldForSearch(label).contains(_query)) {
          continue;
        }
        if (heading != null) {
          rows.add((label: heading, id: null));
          heading = null;
        }
        rows.add((label: label, id: choice));
      }
    }

    addSection(const [(GuideFilter.all, null), (GuideFilter.favorites, null)]);
    if (widget.includeGroups) {
      addSection(
        widget.vm.availableGroups.map((g) => (GuideFilter.all, g)),
        heading: l10n.liveTvChannelGroups,
      );
    }
    if (widget.includeCategories()) {
      addSection(
        widget.vm.availableProgrammeCategories.map((f) => (f, null)),
        heading: l10n.liveTvProgrammeCategories,
      );
    }
    return rows;
  }

  IconData _iconFor(GuideFilterChoice choice) => switch (choice) {
    (_, String()) => Icons.folder_outlined,
    (GuideFilter.movies, null) => Icons.movie_outlined,
    (GuideFilter.series, null) => Icons.tv,
    (GuideFilter.sports, null) => Icons.sports_soccer,
    (GuideFilter.news, null) => Icons.newspaper,
    (GuideFilter.kids, null) => Icons.child_care,
    (GuideFilter.premiere, null) => Icons.new_releases_outlined,
    (GuideFilter.favorites, null) => Icons.favorite_border,
    (GuideFilter.all, null) => Icons.live_tv,
  };

  Widget _remoteHint(String key, String action) => Row(
    mainAxisSize: MainAxisSize.min,
    spacing: 6,
    children: [
      Container(
        decoration: BoxDecoration(
          color: AppColorScheme.onSurface.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(5),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
        child: Text(key),
      ),
      Text(action),
    ],
  );

  @override
  void dispose() {
    _scroll?.dispose();
    _search.dispose();
    _searchFocus.dispose();
    for (final node in _nodes.values) {
      node.dispose();
    }
    super.dispose();
  }

  KeyEventResult _onKey(KeyEvent event, VoidCallback closeOnBack) {
    final key = event.logicalKey;
    final id = _focusedRow;
    if (PlatformDetection.isTV && id != null && _nodes[id]?.hasFocus == true) {
      final selected = handleOneShotSelect(
        event,
        () => Navigator.of(context).pop(id),
      );
      if (selected != KeyEventResult.ignored) return selected;
      if (event is KeyRepeatEvent && key.isSelectKey) {
        return KeyEventResult.handled;
      }
      if (event.isActionable && key.isUpKey) {
        // The index map follows display order and excludes section headings.
        _focusRow(
          _visibleIndices.keys.takeWhile((key) => key != id).lastOrNull,
        );
        return KeyEventResult.handled;
      }
    }
    final keyboardVisible =
        _tvSearchKey.currentState?.isKeyboardVisible == true;
    final editing =
        key == LogicalKeyboardKey.backspace &&
        _searchFocus.hasFocus &&
        (!PlatformDetection.isTV || keyboardVisible);
    if (event.isActionable && key.isBackKey && !editing) {
      if (event is KeyDownEvent &&
          !DialogBackSuppressor.handleAppKeyboardBack(
            event,
            isAndroid: PlatformDetection.isAndroid,
          )) {
        if (PlatformDetection.isAndroid && key == LogicalKeyboardKey.goBack) {
          closeOnBack();
        } else if (ModalRoute.isCurrentOf(context) == true) {
          Navigator.of(context).pop();
        }
      }
      return KeyEventResult.handled;
    }
    if (widget.sidePanel &&
        (PlatformDetection.isTV || !_searchFocus.hasFocus) &&
        !keyboardVisible &&
        event is KeyDownEvent &&
        key.isTowardEnd(Directionality.of(context))) {
      widget.onDirectionalClose?.call();
      Navigator.of(context).pop();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  Color get _selectedOutlineColor =>
      ThemeData.estimateBrightnessForColor(AppColorScheme.accent) ==
          Brightness.dark
      ? Colors.white
      : Colors.black;

  Widget _buildRow(BuildContext context, _Row row, {required bool autofocus}) {
    final id = row.id;
    if (id == null) {
      return Align(
        alignment: AlignmentDirectional.centerStart,
        child: Text(row.label, style: Theme.of(context).textTheme.labelLarge),
      );
    }
    final active = id == widget.vm.filterChoice;
    final (filter, group) = id;
    final rowFocus = _nodes.putIfAbsent(id, FocusNode.new);
    final outlineOnFocus =
        active && PlatformDetection.isTV && !widget.sidePanel;
    return ListTile(
      key: ValueKey(id),
      focusNode: rowFocus,
      onFocusChange: (focused) {
        if (focused) {
          _focusedRow = id;
        } else if (_focusedRow == id) {
          _focusedRow = null;
        }
        if (outlineOnFocus && mounted) setState(() {});
      },
      autofocus: autofocus,
      selected: active,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: outlineOnFocus && rowFocus.hasFocus
            ? BorderSide(color: _selectedOutlineColor, width: 2)
            : BorderSide.none,
      ),
      focusColor: AppColorScheme.accent.withValues(alpha: 0.32),
      selectedColor: widget.sidePanel
          ? AppColorScheme.accent
          : AppColorScheme.onAccent,
      selectedTileColor: widget.sidePanel ? null : AppColorScheme.accent,
      leading: Icon(
        _iconFor(id),
        color: filter == GuideFilter.favorites
            ? AppColorScheme.onSurface
            : null,
      ),
      title: Builder(
        builder: (context) {
          if (group != null && PlatformDetection.isTV && Focus.of(context).hasFocus) {
            return Semantics(
              label: row.label,
              excludeSemantics: true,
              child: MarqueeText(text: row.label, style: DefaultTextStyle.of(context).style),
            );
          }
          return Text(row.label, maxLines: 1, overflow: TextOverflow.ellipsis);
        },
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (group != null) Text('${widget.vm.channelCountForGroup(group)}'),
          if (active) const Icon(Icons.check),
        ],
      ),
      onTap: () => Navigator.of(context).pop(id),
    );
  }

  Widget _buildList(AppLocalizations l10n) {
    final rows = _rows(l10n);
    final rowHeight = _rowHeight;
    final indices = _visibleIndices = {
      for (var i = 0; i < rows.length; i++)
        if (rows[i].id != null) rows[i].id!: i,
    };
    final focused = _focusedRow;
    if (focused != null && !indices.containsKey(focused)) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted ||
            ModalRoute.isCurrentOf(context) != true ||
            _visibleIndices.containsKey(focused)) {
          return;
        }
        final primary = FocusManager.instance.primaryFocus;
        if (primary == null ||
            primary is FocusScopeNode ||
            primary.context?.mounted != true) {
          _searchFocus.requestFocus();
        }
      });
    }
    final selected = indices[widget.vm.filterChoice] ?? -1;
    _scroll ??= ScrollController(
      initialScrollOffset: selected > 2 ? (selected - 2) * rowHeight : 0,
      onAttach: (position) {
        if (!_resetScrollOnAttach) return;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted &&
              _resetScrollOnAttach &&
              _scroll?.positions.contains(position) == true) {
            _resetScrollOnAttach = false;
            position.jumpTo(0);
          }
        });
      },
    );
    // Keep the list attached so query edits can reset its offset.
    return Stack(
      fit: StackFit.expand,
      children: [
        ListView.builder(
          key: const PageStorageKey('guide-filter-picker-list'),
          controller: _scroll,
          findChildIndexCallback: (key) =>
              key is ValueKey<GuideFilterChoice> ? indices[key.value] : null,
          itemCount: rows.length,
          itemExtent: rowHeight,
          itemBuilder: (context, index) => _buildRow(
            context,
            rows[index],
            autofocus: widget.sidePanel && index == selected && _query.isEmpty,
          ),
        ),
        if (rows.isEmpty) Center(child: Text(l10n.noResults)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final direction = Directionality.of(context);
    final keyboard = MediaQuery.viewInsetsOf(context).bottom;
    final heightAboveKeyboard = MediaQuery.sizeOf(context).height - keyboard;
    final compact = keyboard > 0 && heightAboveKeyboard < 240;
    const topPadding = 8.0;
    final availableHeight =
        (heightAboveKeyboard -
                MediaQuery.paddingOf(context).vertical -
                topPadding)
            .clamp(0.0, double.infinity);
    final headerOnly = compact && availableHeight < kMinInteractiveDimension;
    final search = ListenableBuilder(
      listenable: widget.vm,
      builder: (context, _) => LocalSearchField(
        key: _searchFieldKey,
        controller: _search,
        focusNode: _searchFocus,
        tvFieldKey: _tvSearchKey,
        compact: compact,
        hint: !widget.includeGroups || widget.vm.availableGroups.isEmpty
            ? l10n.search
            : widget.includeCategories()
            ? l10n.guideSearchGroupsAndCategories
            : l10n.guideSearchGroups,
        onChanged: (value) {
          setState(() => _query = foldForSearch(value.trim()));
          if (_scroll?.hasClients == true) {
            _scroll!.jumpTo(0);
          } else {
            _resetScrollOnAttach = true;
          }
        },
      ),
    );
    final header = Row(
      children: [
        if (!widget.sidePanel) const BackButton(),
        Expanded(
          child: compact
              ? search
              : Text(
                  l10n.filters,
                  style: Theme.of(context).textTheme.titleLarge,
                  overflow: TextOverflow.ellipsis,
                ),
        ),
      ],
    );
    final closeOnBack = createDialogBackCloseHandler(context);
    return Focus(
      canRequestFocus: false,
      onKeyEvent: (_, event) => _onKey(event, closeOnBack),
      child: Material(
        color: AppColorScheme.surface,
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.fromLTRB(
              12,
              topPadding,
              12,
              keyboard + (compact ? 0 : 8),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Keep the search alive while the keyboard covers the list.
                if (compact)
                  ConstrainedBox(
                    constraints: BoxConstraints(maxHeight: availableHeight),
                    child: SingleChildScrollView(primary: false, child: header),
                  )
                else
                  header,
                if (!compact)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: search,
                  ),
                if (!headerOnly)
                  Expanded(
                    child: ListenableBuilder(
                      listenable: widget.vm,
                      builder: (context, _) => _buildList(l10n),
                    ),
                  ),
                if (PlatformDetection.isTV && !compact)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Wrap(
                      spacing: 16,
                      children: [
                        _remoteHint(l10n.ok, l10n.select),
                        if (widget.sidePanel)
                          _remoteHint(
                            direction == TextDirection.ltr ? '→' : '←',
                            l10n.close,
                          ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
