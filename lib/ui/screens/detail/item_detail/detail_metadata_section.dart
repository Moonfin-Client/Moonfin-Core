part of '../item_detail_screen.dart';

/// A group's share of the width, from the length of its names. The floor keeps
/// a single name on one line.
int detailGroupWeight(Iterable<String> names) =>
    names.fold(0, (sum, name) => sum + name.length).clamp(20, 60);

class _MetadataItem {
  final String name;
  final String? id;
  final VoidCallback? onTap;

  const _MetadataItem({required this.name, this.id, this.onTap});
}

class _MetadataGroup {
  final String title;
  final List<_MetadataItem> items;

  const _MetadataGroup({required this.title, required this.items});
}

class _MetadataChip extends StatefulWidget {
  final _MetadataItem item;
  final FocusNode? focusNode;

  const _MetadataChip({required this.item, this.focusNode});

  @override
  State<_MetadataChip> createState() => _MetadataChipState();
}

class _MetadataChipState extends State<_MetadataChip> with FocusStateMixin {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final focusColor = Color(
      GetIt.instance<UserPreferences>()
          .get(UserPreferences.focusColor)
          .colorValue,
    );

    return MouseRegion(
      cursor: widget.item.onTap != null
          ? SystemMouseCursors.click
          : SystemMouseCursors.basic,
      onEnter: (_) => setHovered(true),
      onExit: (_) => setHovered(false),
      child: Focus(
        focusNode: widget.focusNode,
        onFocusChange: (focused) => setFocused(focused),
        onKeyEvent: (node, event) {
          if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
            return KeyEventResult.ignored;
          }
          if (isActivateKey(event)) {
            widget.item.onTap?.call();
            return KeyEventResult.handled;
          }
          return KeyEventResult.ignored;
        },
        child: GestureDetector(
          onTap: widget.item.onTap,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: showFocusBorder
                  ? focusColor.withValues(alpha: 0.15)
                  : Colors.white.withValues(alpha: 0.04),
              // Border width and font weight are kept constant across focus so
              // the chip's footprint never changes. Only color and fill react
              // to focus, which keeps the wrap from reflowing as focus moves.
              border: Border.all(
                color: showFocusBorder
                    ? focusColor
                    : (AppColorScheme.outlinePanels
                          ? AppColorScheme.accent.withValues(alpha: 0.3)
                          : Colors.white.withValues(alpha: 0.1)),
                width: 1.5,
              ),
              borderRadius: AppRadius.circular(8),
            ),
            child: Text(
              widget.item.name,
              style: theme.textTheme.bodySmall?.copyWith(
                color: showFocusBorder
                    ? (AppColorScheme.accentTitles
                          ? AppColorScheme.onSurface
                          : Colors.white)
                    : Colors.white.withValues(alpha: 0.85),
                fontSize: 12,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// A focusable category cell (Director / Writers / Studio) for the two-level
/// D-pad model. The whole cell is the parent focus stop. Select drills into its
/// name chips, which traverse trapped inside [trapScope] until Back.
class _MetadataGroupCell extends StatefulWidget {
  final String title;
  final List<_MetadataItem> items;
  final List<FocusNode> childNodes;
  final FocusScopeNode trapScope;
  final FocusNode focusNode;
  final bool accentTitles;
  final bool isEntered;
  final VoidCallback onEnter;
  final VoidCallback? onLeft;
  final VoidCallback? onRight;
  final KeyEventResult Function() onUp;
  final KeyEventResult Function() onDown;
  final BorderRadius borderRadius;

  const _MetadataGroupCell({
    required this.title,
    required this.items,
    required this.childNodes,
    required this.trapScope,
    required this.focusNode,
    required this.accentTitles,
    required this.isEntered,
    required this.onEnter,
    required this.onUp,
    required this.onDown,
    required this.borderRadius,
    this.onLeft,
    this.onRight,
  });

  @override
  State<_MetadataGroupCell> createState() => _MetadataGroupCellState();
}

class _MetadataGroupCellState extends State<_MetadataGroupCell>
    with FocusStateMixin {
  @override
  Widget build(BuildContext context) {
    // The cell border shows only while the cell itself holds focus at the
    // parent level. Once entered, focus (and the border) moves to a name chip.
    final showCellBorder = focused && !widget.isEntered;
    return Focus(
      focusNode: widget.focusNode,
      onFocusChange: (f) => setFocused(f),
      onKeyEvent: (node, event) {
        if (widget.isEntered) return KeyEventResult.ignored;
        if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
          return KeyEventResult.ignored;
        }
        if (isActivateKey(event)) {
          widget.onEnter();
          return KeyEventResult.handled;
        }
        // onLeft/onRight are null at the row edges, so returning handled there
        // caps focus inside the category row.
        if (event.logicalKey.isLeftKey) {
          widget.onLeft?.call();
          return KeyEventResult.handled;
        }
        if (event.logicalKey.isRightKey) {
          widget.onRight?.call();
          return KeyEventResult.handled;
        }
        // A page with nothing above or below lets the key go on to the next
        // section in reach.
        if (event.logicalKey.isUpKey) return widget.onUp();
        if (event.logicalKey.isDownKey) return widget.onDown();
        return KeyEventResult.ignored;
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: showCellBorder
              ? focusColor.withValues(alpha: 0.10)
              : Colors.transparent,
          border: Border.all(
            color: showCellBorder ? focusColor : Colors.transparent,
            width: 1.5,
          ),
          borderRadius: widget.borderRadius,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              widget.title,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: widget.accentTitles
                    ? AppColorScheme.accent
                    : Colors.white.withValues(alpha: 0.4),
                fontWeight: FontWeight.w600,
                letterSpacing: 1.0,
              ),
            ),
            const SizedBox(height: 8),
            Focus(
              canRequestFocus: false,
              descendantsAreFocusable: widget.isEntered,
              child: FocusScope(
                node: widget.trapScope,
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  alignment: WrapAlignment.center,
                  children: [
                    for (var c = 0; c < widget.items.length; c++)
                      _MetadataChip(
                        item: widget.items[c],
                        focusNode: widget.childNodes[c],
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DetailMetadataSection extends StatefulWidget {
  final ItemDetailViewModel viewModel;

  /// The directors and writers groups.
  final bool showCrew;
  final bool showStudios;
  final FocusNode? firstItemFocusNode;
  final FocusNode? upTarget;
  final FocusNode? downTarget;
  final KeyEventResult Function(FocusNode? target)? onRequestFocus;

  /// Left off the first group and right off the last, for a layout with a
  /// block beside the facts.
  final VoidCallback? onLeftEdge;
  final VoidCallback? onRightEdge;

  /// Gives each group a share of the width by how much it has to say, so a
  /// long list of studios sits side by side rather than one to a line.
  final bool weighByText;

  const DetailMetadataSection({
    required this.viewModel,
    this.showCrew = true,
    this.showStudios = true,
    this.firstItemFocusNode,
    this.upTarget,
    this.downTarget,
    this.onRequestFocus,
    this.onLeftEdge,
    this.onRightEdge,
    this.weighByText = false,
  });

  @override
  State<DetailMetadataSection> createState() => DetailMetadataSectionState();
}

class DetailMetadataSectionState extends State<DetailMetadataSection> {
  final List<FocusNode> _groupFocusNodes = [];
  final List<List<FocusNode>> _childFocusNodes = [];
  // Per-category scope that traps directional traversal while entered.
  final List<FocusScopeNode> _groupTrapScopes = [];
  // Null at the parent (category) level, else the entered category's index.
  int? _enteredGroupIndex;
  List<_MetadataGroup> _groups = [];
  bool _builtGroups = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Built here rather than in initState because group titles come from
    // AppLocalizations.of(context), which registers an inherited dependency
    // that initState isn't allowed to access.
    if (!_builtGroups) {
      _builtGroups = true;
      _buildGroupsAndFocusNodes();
    }
  }

  @override
  void didUpdateWidget(covariant DetailMetadataSection oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.viewModel.item != oldWidget.viewModel.item ||
        widget.showCrew != oldWidget.showCrew ||
        widget.showStudios != oldWidget.showStudios) {
      _buildGroupsAndFocusNodes();
    }
  }

  void _buildGroupsAndFocusNodes() {
    _disposeFocusNodes();
    _groupFocusNodes.clear();
    _childFocusNodes.clear();
    _groupTrapScopes.clear();
    _enteredGroupIndex = null;
    InlineBackInterceptor.remove(_handleInterceptedBack);

    final item = widget.viewModel.item!;
    final l10n = AppLocalizations.of(context);
    final serverId = widget.viewModel.item?.serverId;
    // Seerr's crew carry TMDB ids, which only Seerr's person page knows.
    String person(String id) => serverId == 'seerr'
        ? Destinations.seerrPerson(id)
        : Destinations.item(id, serverId: serverId);
    final newGroups = <_MetadataGroup>[];

    if (widget.showCrew && widget.viewModel.directors.isNotEmpty) {
      newGroups.add(
        _MetadataGroup(
          title: widget.viewModel.directors.length == 1
              ? l10n.director
              : l10n.directors,
          items: widget.viewModel.directors.map((d) {
            final name = d['Name']?.toString() ?? '';
            final id = d['Id']?.toString();
            return _MetadataItem(
              name: name,
              id: id,
              onTap: id != null ? () => context.push(person(id)) : null,
            );
          }).toList(),
        ),
      );
    }

    if (widget.showCrew && widget.viewModel.writers.isNotEmpty) {
      newGroups.add(
        _MetadataGroup(
          title: widget.viewModel.writers.length == 1
              ? l10n.writer
              : l10n.writers,
          items: widget.viewModel.writers.map((w) {
            final name = w['Name']?.toString() ?? '';
            final id = w['Id']?.toString();
            return _MetadataItem(
              name: name,
              id: id,
              onTap: id != null ? () => context.push(person(id)) : null,
            );
          }).toList(),
        ),
      );
    }

    if (widget.showStudios && item.studios.isNotEmpty) {
      newGroups.add(
        _MetadataGroup(
          title: l10n.studio,
          items: item.studios.map((s) {
            final name = s['Name']?.toString() ?? '';
            final id = s['Id']?.toString();
            return _MetadataItem(
              name: name,
              id: id,
              onTap: name.isNotEmpty
                  ? () => context.push(
                      Destinations.studio(name, serverId: serverId),
                    )
                  : null,
            );
          }).toList(),
        ),
      );
    }

    _groups = newGroups;

    for (var g = 0; g < _groups.length; g++) {
      // The first parent chip adopts the parent-owned firstItemFocusNode so the
      // screen's existing section-entry target lands on the first category.
      final parentNode = (g == 0 && widget.firstItemFocusNode != null)
          ? widget.firstItemFocusNode!
          : FocusNode(debugLabel: 'metadata_parent_$g');
      _groupFocusNodes.add(parentNode);
      _childFocusNodes.add([
        for (var c = 0; c < _groups[g].items.length; c++)
          FocusNode(debugLabel: 'metadata_child_${g}_$c'),
      ]);
      _groupTrapScopes.add(
        FocusScopeNode(
          debugLabel: 'metadata_trap_$g',
          traversalEdgeBehavior: TraversalEdgeBehavior.stop,
        ),
      );
    }
  }

  void _enterGroup(int g) {
    if (g < 0 || g >= _groups.length) return;
    final children = _childFocusNodes[g];
    if (children.isEmpty) return;
    // Single-item categories drill straight through to the lone item.
    if (_groups[g].items.length == 1) {
      _groups[g].items.first.onTap?.call();
      return;
    }
    setState(() => _enteredGroupIndex = g);
    InlineBackInterceptor.push(_handleInterceptedBack);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _enteredGroupIndex != g) return;
      children.first.requestFocus();
    });
  }

  bool _handleInterceptedBack() {
    final g = _enteredGroupIndex;
    if (g == null) return false;
    _exitGroup(g);
    return true;
  }

  void _exitGroup(int g) {
    if (g < 0 || g >= _groupFocusNodes.length) return;
    InlineBackInterceptor.remove(_handleInterceptedBack);
    setState(() => _enteredGroupIndex = null);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || g >= _groupFocusNodes.length) return;
      _groupFocusNodes[g].requestFocus();
    });
  }

  KeyEventResult _focusTarget(FocusNode? target) {
    if (widget.onRequestFocus != null) return widget.onRequestFocus!(target);
    if (target == null) return KeyEventResult.ignored;
    target.requestFocus();
    return KeyEventResult.handled;
  }

  void _disposeFocusNodes() {
    for (final node in _groupFocusNodes) {
      if (node != widget.firstItemFocusNode) {
        node.dispose();
      }
    }
    for (final group in _childFocusNodes) {
      for (final node in group) {
        node.dispose();
      }
    }
    for (final scope in _groupTrapScopes) {
      scope.dispose();
    }
  }

  @override
  void dispose() {
    InlineBackInterceptor.remove(_handleInterceptedBack);
    _disposeFocusNodes();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_groups.isEmpty) return const SizedBox.shrink();

    final isMobile = _isCompact(context);
    final outlinePanels = AppColorScheme.outlinePanels;
    final accentTitles = AppColorScheme.accentTitles;

    return Container(
      decoration: BoxDecoration(
        color: outlinePanels
            ? AppColorScheme.background.withValues(alpha: 0.25)
            : Colors.white.withValues(alpha: 0.03),
        border: Border.fromBorderSide(
          ThemeRegistry.active.borders.cardBorder.copyWith(
            color: outlinePanels
                ? AppColorScheme.accent.withValues(alpha: 0.95)
                : Colors.white.withValues(alpha: 0.06),
            width: outlinePanels ? 1.2 : null,
          ),
        ),
        borderRadius: AppRadius.circular(12),
      ),
      child: isMobile
          ? Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: _groups.map((group) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          group.title,
                          style: Theme.of(context).textTheme.labelSmall
                              ?.copyWith(
                                color: accentTitles
                                    ? AppColorScheme.accent
                                    : Colors.white.withValues(alpha: 0.4),
                                fontWeight: FontWeight.w600,
                                letterSpacing: 1.0,
                                fontSize: 10,
                              ),
                        ),
                        const SizedBox(height: 6),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: group.items
                              .map((item) => _MetadataChip(item: item))
                              .toList(),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            )
          : IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: _groups.asMap().entries.map((e) {
                  final groupIndex = e.key;
                  final group = e.value;
                  return Expanded(
                    flex: widget.weighByText
                        ? detailGroupWeight(group.items.map((i) => i.name))
                        : 1,
                    child: Row(
                      children: [
                        if (groupIndex > 0)
                          Container(
                            width: 1,
                            color: outlinePanels
                                ? AppColorScheme.accent.withValues(alpha: 0.8)
                                : Colors.white.withValues(alpha: 0.08),
                          ),
                        Expanded(
                          child: _MetadataGroupCell(
                            title: group.title,
                            items: group.items,
                            childNodes: _childFocusNodes[groupIndex],
                            trapScope: _groupTrapScopes[groupIndex],
                            focusNode: _groupFocusNodes[groupIndex],
                            accentTitles: accentTitles,
                            isEntered: _enteredGroupIndex == groupIndex,
                            onEnter: () => _enterGroup(groupIndex),
                            onLeft: groupIndex == 0
                                ? widget.onLeftEdge
                                : () => _groupFocusNodes[groupIndex - 1]
                                      .requestFocus(),
                            onRight: groupIndex == _groups.length - 1
                                ? widget.onRightEdge
                                : () => _groupFocusNodes[groupIndex + 1]
                                      .requestFocus(),
                            onUp: () => _focusTarget(widget.upTarget),
                            onDown: () => _focusTarget(widget.downTarget),
                            borderRadius: BorderRadius.only(
                              topLeft: groupIndex == 0
                                  ? const Radius.circular(11)
                                  : Radius.zero,
                              bottomLeft: groupIndex == 0
                                  ? const Radius.circular(11)
                                  : Radius.zero,
                              topRight: groupIndex == _groups.length - 1
                                  ? const Radius.circular(11)
                                  : Radius.zero,
                              bottomRight: groupIndex == _groups.length - 1
                                  ? const Radius.circular(11)
                                  : Radius.zero,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
    );
  }
}

class _OverviewText extends StatelessWidget {
  final String text;
  final TextStyle? style;
  final TextAlign? textAlign;
  final FocusNode? focusNode;
  final VoidCallback? onArrowUp;
  final VoidCallback? onArrowDown;
  final VoidCallback? onArrowLeft;
  final VoidCallback? onCollapse;

  const _OverviewText({
    required this.text,
    this.style,
    this.textAlign,
    this.focusNode,
    this.onArrowUp,
    this.onArrowDown,
    this.onArrowLeft,
    this.onCollapse,
  });

  @override
  Widget build(BuildContext context) {
    return ExpandableBiography(
      text: text,
      toggleFocusNode: focusNode,
      onArrowUp: onArrowUp,
      onArrowDown: onArrowDown,
      onArrowLeft: onArrowLeft,
      onCollapse: onCollapse,
      style:
          style ??
          Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: AppColorScheme.onBackground,
            shadows: _textShadows,
            height: 1.5,
          ),
      textAlign: textAlign,
    );
  }
}

class _EpisodeProgressBar extends StatelessWidget {
  final double percentage;

  const _EpisodeProgressBar({required this.percentage});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 0,
      right: 0,
      bottom: 0,
      child: LinearProgressIndicator(
        value: percentage / 100.0,
        minHeight: 3,
        backgroundColor: Colors.black38,
        valueColor: AlwaysStoppedAnimation<Color>(AppColorScheme.accent),
      ),
    );
  }
}
