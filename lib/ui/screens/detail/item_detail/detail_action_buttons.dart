part of '../item_detail_screen.dart';

class DetailActionButtons extends StatefulWidget {
  final ItemDetailViewModel viewModel;
  final String? itemId;
  final String? selectedMediaSourceId;
  final ValueChanged<String?> onSelectedMediaSourceChanged;
  final FocusNode? tvPlayFocusNode;
  final FocusNode? upTarget;
  final FocusNode? downTarget;
  final KeyEventResult Function(FocusNode? target)? onRequestFocus;
  final bool autoPlay;

  /// When set, caps the number of buttons shown before the rest collapse under
  /// "More", regardless of form factor. Used by layouts (e.g. Modern) that
  /// host the buttons in a narrow pane where the width-based heuristic would
  /// otherwise show too many.
  final int? maxVisibleButtonsOverride;

  /// For a style with room for no more than [maxVisibleButtonsOverride], so
  /// All folds the rest under More there too.
  final bool capsAll;

  /// Invoked when the right arrow is pressed on the rightmost visible button.
  /// Lets a host layout move focus out of the button cluster (e.g. into a tab
  /// rail) instead of trapping it.
  final VoidCallback? onArrowRightAtEnd;

  /// Left on the leading button. Without it Left there opens a sidebar nav.
  final VoidCallback? onArrowLeftAtStart;

  /// Renders the "modern" detail style: a high-contrast Play pill plus circular
  /// secondary icon buttons. Defaults to the classic square layout.
  final bool modernStyle;

  /// Renders the "nouveau" detail style: a dedicated cinematic action layout
  /// with Nouveau-specific overflow, progress, and directional focus behavior.
  final bool nouveauStyle;

  /// In modern style, render the primary Play as a full-width pill (portrait).
  /// When false Play sits inline with the other buttons (landscape).
  final bool fullWidthPrimary;

  /// Spotlight mode: the overflow button is an ellipsis that opens a popup
  /// menu of the remaining actions instead of expanding them inline, and the
  /// count split applies to every item type (the Series/Season two-column
  /// heuristic is bypassed). Overflow also triggers strictly, so never more
  /// than [maxVisibleButtonsOverride] minus the ellipsis slot stays inline,
  /// even when the menu would hold a single action.
  final bool overflowAsMenu;

  /// How wide the column hosting the row is. The two column layout measures
  /// its buttons against this to decide when they stop fitting on one line,
  /// which the per device count gets wrong in a column this narrow. With
  /// [fullWidthPrimary] or [overflowAsMenu] it also caps how many buttons
  /// show before the rest move behind the ellipsis.
  final double? rowMaxWidth;
  final FocusNode? actionRowRightFocusNode;
  final FocusNode? extraFirstFocusNode;
  final ValueChanged<bool>? onFocusExtra;
  final bool? actionsExpanded;
  final ValueChanged<bool>? onActionsExpandedChanged;

  /// When set, overrides the tracks played by the primary Play action and
  /// shuffle action for playlist items (e.g. honoring active sorting or filtering).
  final List<AggregatedItem>? playlistTracksOverride;

  /// Callback when the Extras action button is pressed. When non-null, an Extras
  /// button is included in the actions row.
  final VoidCallback? onExtrasPressed;

  /// Adds a Collections button to the row when set.
  final VoidCallback? onCollectionsPressed;

  /// Names that button for what it opens, when that isn't Collections.
  final String? collectionsLabel;

  /// Leaves the audio, subtitle and version buttons out of the row, for a
  /// style that offers them on their own through
  /// [DetailActionButtonsState.trackChoices].
  final bool omitTrackButtons;

  /// Leaves out the download status when the page shows its own.
  final bool omitDownloads;

  /// A focused circle keeps its resting size and shows its label under it
  /// instead of growing to fit it, for a row too narrow for a circle to grow.
  final bool labelsUnderCircles;

  /// Centers the modern row under a centered title instead of starting it at
  /// the leading edge.
  final bool centerRow;

  /// Frost's toolbar: Play is a white pill and the rest are bare icons that
  /// take a lighter platter when focused, with the label floating above.
  final bool frosted;

  /// Whether "Leaving in N days" and the deletion request's state go under the
  /// row. Frost's wide layout shows them with the year and runtime instead, as
  /// here they would make the toolbar taller and cover the credits.
  final bool showLeavingSoonLabel;

  /// Marquee's strip: Play is a ticket with [marqueeStub] on its stub and the
  /// rest are square icon buttons. Needs [modernStyle].
  final bool marqueeStyle;
  final String? marqueeStub;

  const DetailActionButtons({
    super.key,
    required this.viewModel,
    this.itemId,
    this.selectedMediaSourceId,
    required this.onSelectedMediaSourceChanged,
    this.tvPlayFocusNode,
    this.upTarget,
    this.downTarget,
    this.onRequestFocus,
    this.autoPlay = false,
    this.maxVisibleButtonsOverride,
    this.capsAll = false,
    this.onArrowRightAtEnd,
    this.onArrowLeftAtStart,
    this.modernStyle = false,
    this.nouveauStyle = false,
    this.fullWidthPrimary = false,
    this.overflowAsMenu = false,
    this.rowMaxWidth,
    this.actionRowRightFocusNode,
    this.extraFirstFocusNode,
    this.onFocusExtra,
    this.actionsExpanded,
    this.onActionsExpandedChanged,
    this.playlistTracksOverride,
    this.onExtrasPressed,
    this.onCollectionsPressed,
    this.collectionsLabel,
    this.omitTrackButtons = false,
    this.omitDownloads = false,
    this.labelsUnderCircles = false,
    this.centerRow = false,
    this.frosted = false,
    this.showLeavingSoonLabel = true,
    this.marqueeStyle = false,
    this.marqueeStub,
  });

  @override
  State<DetailActionButtons> createState() => DetailActionButtonsState();
}

class _DolbyVisionPlayDecision {
  final bool forceTranscode;
  final DolbyVisionFallbackBehavior? rememberBehavior;

  const _DolbyVisionPlayDecision({
    required this.forceTranscode,
    this.rememberBehavior,
  });
}

class _HorizontalActionRow extends StatefulWidget {
  final List<Widget> children;
  final double spacing;
  final double? buttonWidth;
  final AlignmentGeometry alignment;
  final CrossAxisAlignment crossAxisAlignment;

  const _HorizontalActionRow({
    required this.children,
    required this.spacing,
    this.buttonWidth,
    this.alignment = AlignmentDirectional.centerStart,
    this.crossAxisAlignment = CrossAxisAlignment.center,
  });

  @override
  State<_HorizontalActionRow> createState() => _HorizontalActionRowState();
}

class _HorizontalActionRowState extends State<_HorizontalActionRow> {
  final ScrollController _scrollController = ScrollController();
  bool _canScrollLeft = false;
  bool _canScrollRight = false;
  bool _hasOverflow = false;
  int _fitCount = 1;
  double _effectiveButtonWidth = 108.0;
  Key? _focusedChildKey;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_updateScrollMetrics);
    WidgetsBinding.instance.addPostFrameCallback((_) => _updateScrollMetrics());
  }

  @override
  void didUpdateWidget(covariant _HorizontalActionRow oldWidget) {
    super.didUpdateWidget(oldWidget);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _updateScrollMetrics();
      // A focused button shifts when the ones before it come and go, and it's
      // only scrolled to when focus moves, so it could slide out of view.
      final key = _focusedChildKey;
      if (key == null) return;
      final index = widget.children.indexWhere((child) => child.key == key);
      if (index >= 0) _scrollToIndex(index);
    });
  }

  @override
  void dispose() {
    _scrollController.removeListener(_updateScrollMetrics);
    _scrollController.dispose();
    super.dispose();
  }

  void _updateScrollMetrics() {
    if (!mounted || !_scrollController.hasClients) return;
    final position = _scrollController.position;
    if (!position.hasContentDimensions) return;
    final maxScroll = position.maxScrollExtent;
    final hasOverflow = maxScroll > 0;
    final canLeft = position.pixels > 0;
    final canRight = position.pixels < maxScroll;
    if (hasOverflow != _hasOverflow ||
        canLeft != _canScrollLeft ||
        canRight != _canScrollRight) {
      setState(() {
        _hasOverflow = hasOverflow;
        _canScrollLeft = canLeft;
        _canScrollRight = canRight;
      });
    }
  }

  void _scrollToIndex(int index) {
    if (!mounted || !_scrollController.hasClients) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && _scrollController.hasClients) _scrollToIndex(index);
      });
      return;
    }
    final stride = _effectiveButtonWidth + widget.spacing;
    final visibleContentWidth =
        _fitCount * _effectiveButtonWidth + (_fitCount - 1) * widget.spacing;
    final currentOffset = _scrollController.offset;
    final bStart = index * stride;
    final bEnd = bStart + _effectiveButtonWidth;

    if (bStart >= currentOffset - 1.0 &&
        bEnd <= currentOffset + visibleContentWidth + 1.0) {
      return;
    }

    double targetOffset;
    if (bEnd > currentOffset + visibleContentWidth) {
      targetOffset = (index - _fitCount + 1) * stride;
    } else {
      targetOffset = index * stride;
    }

    final maxOffset = _scrollController.position.maxScrollExtent;
    targetOffset = targetOffset.clamp(0.0, maxOffset);

    _scrollController.animateTo(
      targetOffset,
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOutCubic,
    );
  }

  void _scrollByButtons(int count) {
    if (!_scrollController.hasClients) return;
    final stride = _effectiveButtonWidth + widget.spacing;
    final current = _scrollController.offset;
    final targetIndex = ((current + count * stride) / stride).round();
    final maxOffset = _scrollController.position.maxScrollExtent;
    final maxIndex = (maxOffset / stride).ceil();
    final clampedIndex = targetIndex.clamp(0, maxIndex);
    final target = (clampedIndex * stride).clamp(0.0, maxOffset);
    _scrollController.animateTo(
      target,
      duration: const Duration(milliseconds: 240),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final showDesktopChevrons =
        _hasOverflow && PlatformDetection.useDesktopUi && !PlatformDetection.isTV;

    final scrollRow = NotificationListener<ScrollNotification>(
      onNotification: (notification) {
        _updateScrollMetrics();
        return false;
      },
      child: SingleChildScrollView(
        controller: _scrollController,
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        physics: PlatformDetection.isTV
            ? const NeverScrollableScrollPhysics()
            : const BouncingScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: widget.crossAxisAlignment,
            children: [
              for (var i = 0; i < widget.children.length; i++) ...[
                if (i > 0) SizedBox(width: widget.spacing),
                Focus(
                  // Lets a button's element follow it when the ones before it
                  // come and go.
                  key: widget.children[i].key,
                  canRequestFocus: false,
                  skipTraversal: true,
                  onFocusChange: (focused) {
                    final key = widget.children[i].key;
                    if (focused) {
                      _focusedChildKey = key;
                      _scrollToIndex(i);
                    } else if (_focusedChildKey == key) {
                      _focusedChildKey = null;
                    }
                  },
                  child: widget.children[i],
                ),
              ],
            ],
          ),
        ),
      ),
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        WidgetsBinding.instance.addPostFrameCallback((_) => _updateScrollMetrics());

        final isMobile = _isCompact(context);
        final desktopScale = _desktopUiScale();
        final double bWidth = widget.buttonWidth ??
            (isMobile ? 80.0 : 108.0 * desktopScale);
        final double spacing = widget.spacing;
        _effectiveButtonWidth = bWidth;

        const double horizontalPadding = 14.0;
        const double totalPadding = horizontalPadding * 2;

        final double stride = bWidth + spacing;
        // With no width limit there's nothing to scroll, so every button fits.
        int fitCount = constraints.hasBoundedWidth
            ? ((constraints.maxWidth - totalPadding + spacing) / stride).floor()
            : widget.children.length;
        fitCount = fitCount.clamp(1, widget.children.length);
        _fitCount = fitCount;

        final double snappedInnerWidth =
            fitCount * bWidth + (fitCount - 1) * spacing;
        final double pillWidth = snappedInnerWidth + totalPadding;

        Widget pillRow = scrollRow;
        if (_hasOverflow) {
          pillRow = Container(
            width: pillWidth,
            clipBehavior: Clip.antiAlias,
            padding: const EdgeInsets.symmetric(horizontal: horizontalPadding, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.32),
              borderRadius: BorderRadius.circular(999),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.15),
                width: 1.0,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.25),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: scrollRow,
          );
        }

        if (!showDesktopChevrons) {
          return Align(
            alignment: widget.alignment,
            child: pillRow,
          );
        }

        final int chevronStep = fitCount >= 5 ? 3 : (fitCount >= 3 ? 2 : 1);

        return Align(
          alignment: widget.alignment,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: pillWidth,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Focus(
                      canRequestFocus: false,
                      skipTraversal: true,
                      descendantsAreFocusable: false,
                      child: IconButton(
                        icon: const Icon(Icons.chevron_left),
                        onPressed: _canScrollLeft
                            ? () => _scrollByButtons(-chevronStep)
                            : null,
                        visualDensity: VisualDensity.compact,
                      ),
                    ),
                    Focus(
                      canRequestFocus: false,
                      skipTraversal: true,
                      descendantsAreFocusable: false,
                      child: IconButton(
                        icon: const Icon(Icons.chevron_right),
                        onPressed: _canScrollRight
                            ? () => _scrollByButtons(chevronStep)
                            : null,
                        visualDensity: VisualDensity.compact,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 6),
              pillRow,
            ],
          ),
        );
      },
    );
  }
}

class DetailActionButtonsState extends State<DetailActionButtons> {
  int? get _selectedAudioIndex => viewModel.selectedAudioIndex;
  set _selectedAudioIndex(int? value) => viewModel.selectedAudioIndex = value;

  int? get _selectedSubtitleIndex => viewModel.selectedSubtitleIndex;
  set _selectedSubtitleIndex(int? value) =>
      viewModel.selectedSubtitleIndex = value;

  bool _localExpanded = false;
  bool get _expanded => widget.actionsExpanded ?? _localExpanded;
  set _expanded(bool val) {
    if (widget.onActionsExpandedChanged != null) {
      widget.onActionsExpandedChanged!(val);
    } else {
      setState(() => _localExpanded = val);
    }
  }

  bool _playLaunchInFlight = false;
  // Static so a page drawing these buttons twice still asks only once.
  static ({String key, Future<List<Map<String, dynamic>>> intros})?
  _earlyIntros;
  static const _indexPrefetchDelay = Duration(milliseconds: 1500);
  Timer? _indexPrefetchTimer;
  String? _indexPrefetchKey;
  bool _autoPlayTriggered = false;
  bool _availableOffline = false;
  DownloadService? _downloadService;
  StreamSubscription<Object?>? _userSub;
  final FocusNode _localTvPlayFocusNode = FocusNode(
    debugLabel: 'detail_play_button',
  );
  final FocusNode _overflowMoreFocusNode = FocusNode(
    debugLabel: 'detail_more_button',
  );
  final FocusNode _overflowFirstExtraFocusNode = FocusNode(
    debugLabel: 'detail_overflow_first_extra',
  );
  final List<FocusNode> _primaryFocusNodes = [];
  final List<FocusNode> _extraFocusNodes = [];

  FocusNode _primaryFocusNode(int index) {
    if (index == 0) return _tvPlayFocusNode;
    final listIndex = index - 1;
    while (_primaryFocusNodes.length <= listIndex) {
      _primaryFocusNodes.add(
        FocusNode(debugLabel: 'primary_btn_${_primaryFocusNodes.length + 1}'),
      );
    }
    return _primaryFocusNodes[listIndex];
  }

  /// Focus nodes of the row's actions, one per action rather than per slot.
  /// An action that comes or goes (Restart once the resume point is cleared)
  /// shifts the slots after it, and a node tied to a slot would leave focus on
  /// whichever button slid under it.
  final Map<Object, FocusNode> _actionFocusNodes = {};

  /// What sits in each slot of the first and second row in the last build.
  List<Object> _rowPrimaryIds = const [];
  List<Object> _rowExtraIds = const [];

  /// The node each action was given in the last build.
  Map<Object, FocusNode> _nodeByAction = const {};

  FocusNode _actionFocusNode(Object id) => _actionFocusNodes.putIfAbsent(
    id,
    () => FocusNode(debugLabel: 'detail_action_$id'),
  );

  /// Returns the focus node for extra-row button [index], matching the same
  /// logic used when assigning focus nodes during build so index 0 always
  /// resolves to [widget.extraFirstFocusNode] when provided.
  FocusNode _extraFocusNode(int index) {
    if (index == 0 && widget.extraFirstFocusNode != null) {
      return widget.extraFirstFocusNode!;
    }
    if (index < _rowExtraIds.length) {
      return _actionFocusNode(_rowExtraIds[index]);
    }
    while (_extraFocusNodes.length <= index) {
      _extraFocusNodes.add(
        FocusNode(debugLabel: 'extra_btn_${_extraFocusNodes.length}'),
      );
    }
    return _extraFocusNodes[index];
  }

  void _focusSecondRowButton(int index, int extraCount) {
    if (extraCount <= 0) return;
    final targetIndex = index.clamp(0, extraCount - 1);
    _extraFocusNode(targetIndex).requestFocus();
  }

  /// Resolves the focus node for primary-row button [index] in a full (non-
  /// overflow) row, where the last slot shares the right-edge node.
  FocusNode _primaryNodeAt(int index, int count) {
    if (index == 0) return widget.tvPlayFocusNode ?? _primaryFocusNode(0);
    if (index == count - 1) {
      return widget.actionRowRightFocusNode ?? _primaryNodePlain(index);
    }
    return _primaryNodePlain(index);
  }

  /// Resolves the focus node for primary-row button [index] in an overflow row,
  /// where the More button owns the right-edge node separately.
  FocusNode _primaryNodePlain(int index) {
    if (index == 0) return widget.tvPlayFocusNode ?? _primaryFocusNode(0);
    if (index < _rowPrimaryIds.length) {
      return _actionFocusNode(_rowPrimaryIds[index]);
    }
    return _primaryFocusNode(index);
  }

  /// Focuses the nearest mounted button along [nodeAt], scanning from [from] by
  /// [step]. Skips slots that currently render nothing (unattached focus node),
  /// e.g. the hidden delete-download action, so the d-pad chain is never
  /// stranded on an invisible button. A node keeps its context after its
  /// button goes away, so check that the context is still mounted.
  bool _focusAdjacent(
    FocusNode Function(int) nodeAt,
    int from,
    int step,
    int count,
  ) {
    for (var i = from; i >= 0 && i < count; i += step) {
      final node = nodeAt(i);
      if (node.context?.mounted == true) {
        node.requestFocus();
        return true;
      }
    }
    return false;
  }

  void _focusFirstRowButton(int index, int primaryCount) {
    final targetIndex = index.clamp(0, primaryCount - 1);
    _primaryNodePlain(targetIndex).requestFocus();
  }

  String? _tvPlayFocusAppliedForItemId;
  String? _tvPlayFocusRetryItemId;
  bool _rowHasFocus = false;

  FocusNode get _tvPlayFocusNode =>
      widget.tvPlayFocusNode ?? _localTvPlayFocusNode;

  ItemDetailViewModel get viewModel => widget.viewModel;

  @override
  void initState() {
    super.initState();
    if (GetIt.instance.isRegistered<DownloadService>()) {
      _downloadService = GetIt.instance<DownloadService>();
      _downloadService!.addListener(_onDownloadChanged);
    }
    _userSub = GetIt.instance<UserRepository>().currentUserStream.listen((_) {
      if (!mounted) return;
      setState(() {});
    });
    _checkOffline();
    _loadRecordingOwners();
    _maybeStartIntrosLookup();
    _maybeFindCopies();
    _maybeScheduleIndexPrefetch();
    _maybeTriggerAutoPlay();
  }

  @override
  void dispose() {
    _downloadService?.removeListener(_onDownloadChanged);
    _recordingOwners?.removeListener(_onOwnersChanged);
    _userSub?.cancel();
    _indexPrefetchTimer?.cancel();
    _localTvPlayFocusNode.dispose();
    _overflowMoreFocusNode.dispose();
    _overflowFirstExtraFocusNode.dispose();
    for (final node in _primaryFocusNodes) {
      node.dispose();
    }
    for (final node in _extraFocusNodes) {
      node.dispose();
    }
    for (final node in _actionFocusNodes.values) {
      node.dispose();
    }
    super.dispose();
  }

  _DetailActionButton _copyActionButton(
    _DetailActionButton button, {
    VoidCallback? onFocused,
    VoidCallback? onArrowUp,
    VoidCallback? onArrowDown,
    VoidCallback? onArrowLeft,
    VoidCallback? onArrowRight,
    FocusNode? focusNode,
    bool? autofocus,
    bool? suppressAutoScrollToTop,
  }) {
    return _DetailActionButton(
      label: button.label,
      icon: button.icon,
      iconBuilder: button.iconBuilder,
      onPressed: button.onPressed,
      onLongPress: button.onLongPress,
      onFocused: onFocused ?? button.onFocused,
      onArrowUp: onArrowUp ?? button.onArrowUp,
      onArrowDown: onArrowDown ?? button.onArrowDown,
      onArrowLeft: onArrowLeft ?? button.onArrowLeft,
      onArrowRight: onArrowRight ?? button.onArrowRight,
      isActive: button.isActive,
      activeColor: button.activeColor,
      focusNode: focusNode ?? button.focusNode,
      autofocus: autofocus ?? button.autofocus,
      neonAccentColor: button.neonAccentColor,
      suppressAutoScrollToTop:
          suppressAutoScrollToTop ?? button.suppressAutoScrollToTop,
      isPrimary: button.isPrimary,
    );
  }

  /// Applies the row's per-slot focus node and arrow wiring to any action
  /// widget, including the download/delete wrappers that aren't themselves
  /// _DetailActionButtons (without this they never join the d-pad chain).
  Widget _wireButton(
    Widget button, {
    VoidCallback? onFocused,
    VoidCallback? onArrowUp,
    VoidCallback? onArrowDown,
    VoidCallback? onArrowLeft,
    VoidCallback? onArrowRight,
    FocusNode? focusNode,
    bool? autofocus,
    bool? suppressAutoScrollToTop,
  }) {
    if (button is _DetailActionButton) {
      return _copyActionButton(
        button,
        onFocused: onFocused,
        onArrowUp: onArrowUp,
        onArrowDown: onArrowDown,
        onArrowLeft: onArrowLeft,
        onArrowRight: onArrowRight,
        focusNode: focusNode,
        autofocus: autofocus,
        suppressAutoScrollToTop: suppressAutoScrollToTop,
      );
    }
    if (button is _DownloadButton) {
      return _DownloadButton(
        item: button.item,
        resolveAudioStreamIndex: button.resolveAudioStreamIndex,
        viewModel: button.viewModel,
        focusNode: focusNode,
        onFocused: onFocused,
        onArrowUp: onArrowUp,
        onArrowDown: onArrowDown,
        onArrowLeft: onArrowLeft,
        onArrowRight: onArrowRight,
        suppressAutoScrollToTop: suppressAutoScrollToTop ?? false,
      );
    }
    if (button is _DeleteDownloadButton) {
      return _DeleteDownloadButton(
        item: button.item,
        focusNode: focusNode,
        onFocused: onFocused,
        onArrowUp: onArrowUp,
        onArrowDown: onArrowDown,
        onArrowLeft: onArrowLeft,
        onArrowRight: onArrowRight,
        suppressAutoScrollToTop: suppressAutoScrollToTop ?? false,
      );
    }
    return button;
  }

  NouveauAction _toNouveauAction(
    _DetailActionButton button, {
    FocusNode? focusNode,
    VoidCallback? onFocused,
    VoidCallback? onArrowUp,
    VoidCallback? onArrowDown,
    VoidCallback? onArrowLeft,
    VoidCallback? onArrowRight,
    double? progress,
    String? trailingLabel,
  }) {
    return NouveauAction(
      label: button.label,
      icon: button.icon,
      iconBuilder: button.iconBuilder,
      onPressed: button.onPressed,
      onLongPress: button.onLongPress,
      onFocused: onFocused ?? button.onFocused,
      onArrowUp: onArrowUp ?? button.onArrowUp,
      onArrowDown: onArrowDown ?? button.onArrowDown,
      onArrowLeft: onArrowLeft ?? button.onArrowLeft,
      onArrowRight: onArrowRight ?? button.onArrowRight,
      focusNode: focusNode ?? button.focusNode,
      autofocus: button.autofocus,
      isActive: button.isActive,
      activeColor: button.activeColor,
      progress: progress,
      trailingLabel: trailingLabel,
    );
  }

  bool _tryFocusSidebar() {
    if (GetIt.instance<UserPreferences>().get(UserPreferences.navbarPosition) !=
        NavbarPosition.left) {
      return false;
    }
    final focusNavbar = NavigationLayout.focusNavbarNotifier.value;
    if (focusNavbar != null) {
      focusNavbar();
      return true;
    }
    return FocusScope.of(context).previousFocus();
  }

  void _focusSidebar() {
    final leftAtStart = widget.onArrowLeftAtStart;
    if (leftAtStart != null) return leftAtStart();
    _tryFocusSidebar();
  }

  void _focusTarget(FocusNode? target, {double alignment = 0.2}) {
    if (target == null) {
      if (GetIt.instance<UserPreferences>().get(
            UserPreferences.navbarPosition,
          ) ==
          NavbarPosition.top) {
        NavigationLayout.focusNavbarNotifier.value?.call();
      }
      return;
    }

    final requestFocus = widget.onRequestFocus;
    if (requestFocus != null) {
      final result = requestFocus(target);
      if (result != KeyEventResult.ignored) {
        return;
      }
    }

    if (target.context?.mounted != true) {
      if (GetIt.instance<UserPreferences>().get(
            UserPreferences.navbarPosition,
          ) ==
          NavbarPosition.top) {
        NavigationLayout.focusNavbarNotifier.value?.call();
      }
      return;
    }

    if (target.canRequestFocus) {
      target.requestFocus();
      if (target.context
              ?.findAncestorWidgetOfExactType<ExpandableBiography>() !=
          null) {
        return;
      }
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        final targetContext = target.context;
        if (targetContext == null) return;
        Scrollable.ensureVisible(
          targetContext,
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
          alignment: alignment,
          alignmentPolicy: ScrollPositionAlignmentPolicy.explicit,
        );
      });
    }
  }

  void _focusDownTarget() {
    _focusTarget(widget.downTarget, alignment: 0.42);
  }

  /// A full width Play sits over the other buttons rather than beside them,
  /// so Right from it leaves the row when the host has somewhere to send it.
  bool get _rightFromPlayLeavesRow =>
      widget.fullWidthPrimary && widget.onArrowRightAtEnd != null;

  /// The width both button kinds are laid out at when focused, and the one the
  /// circles are actually capped to.
  static const _modernFocusedFloor = 200.0;

  /// The narrowest the focused Play pill is drawn at, below
  /// [_modernFocusedFloor] so a short label doesn't reserve the width of a
  /// long one.
  static const _modernPlayFocusedFloor = 140.0;

  /// The width the focused Play pill actually takes, which is its label plus
  /// the icon, the gap and the padding around them. Bounded by the same cap
  /// the pill is drawn within, so a label too long to fit is measured at the
  /// width it ends up ellipsised to rather than the width it wanted.
  double _modernPlayFocusedWidth(String? label) {
    final scale = _modernButtonScale(context);
    if (label == null) return _modernFocusedFloor * scale;
    // Matching what _buildModernChild lays out around the label.
    final iconWidth = 54.0 * scale - 4; // height - 4
    final iconGap = 6.0 * scale;
    final horizontalPadding = 22.0 * scale; // left (6) + right (16)
    const borderWidth = 5.0; // showHighlight ? 2.5 * 2
    final painter = TextPainter(
      text: TextSpan(
        text: label,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
          fontWeight: FontWeight.bold,
          fontSize: 13,
          height: 1.1,
        ),
      ),
      textDirection: Directionality.of(context),
      textScaler: MediaQuery.textScalerOf(context),
    )..layout();
    final measured =
        painter.width + iconWidth + iconGap + horizontalPadding + borderWidth;
    painter.dispose();
    return measured.clamp(
      _modernPlayFocusedFloor * scale,
      _modernFocusedFloor * scale,
    );
  }

  /// The widest a modern row of [buttonCount] buttons can get. One button
  /// holds focus and every grown button stops at the same cap, so the widest
  /// row is that cap plus the rest at rest, and Play rests wider than a
  /// circle. Counting Play grown as well describes a row that can't happen
  /// and sends buttons to the overflow menu that had room to stay.
  ///
  /// Public for the width tests. Every production caller lives in this file.
  @visibleForTesting
  static double modernRowWorstWidth(
    int buttonCount,
    double spacing,
    double playFocused, {
    double scale = 1.0,
  }) {
    final playResting = 54.0 * scale;
    final circleResting = 52.0 * scale;
    final circleFocused = _modernFocusedFloor * scale;

    final circles = buttonCount - 1;
    if (circles <= 0) return playFocused;

    return circles * spacing +
        circleFocused +
        playResting +
        (circles - 1) * circleResting;
  }

  void _focusUpTarget() {
    final upTarget = widget.upTarget;
    if (upTarget != null &&
        upTarget.context?.mounted == true &&
        upTarget.canRequestFocus) {
      upTarget.requestFocus();
    } else if (NavigationLayout.focusNavbarNotifier.value != null) {
      final isAlbumOrPlaylist =
          widget.viewModel.item?.type == 'MusicAlbum' ||
          widget.viewModel.item?.type == 'Playlist';
      if (!isAlbumOrPlaylist) {
        NavigationLayout.focusNavbarNotifier.value?.call();
      }
    } else {
      _focusTarget(widget.upTarget);
    }
  }

  void _ensureOverflowButtonVisible(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
        alignment: 0.82,
        alignmentPolicy: ScrollPositionAlignmentPolicy.explicit,
      );
    });
  }

  /// [node] defaults to Play's. A person page leads with Favorite instead.
  void _ensureTvPlayFocus(String itemId, {FocusNode? node}) {
    if (PlatformDetection.useMobileUi) return;
    // Marquee swaps rows as episodes are picked and claims Play once itself.
    if (widget.marqueeStyle) return;
    if (_tvPlayFocusAppliedForItemId == itemId) return;
    // Every build asks until focus lands, so only the first one retries.
    if (_tvPlayFocusRetryItemId == itemId) return;
    _tvPlayFocusRetryItemId = itemId;
    _tryRequestPlayFocus(itemId, 0, node);
  }

  void _tryRequestPlayFocus(String itemId, int attempt, FocusNode? target) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _tvPlayFocusRetryItemId != itemId) return;
      // Inside the retry rather than on the way in, since it runs for
      // seconds and a panel can open partway through it.
      if (!canClaimInitialFocus(context)) {
        _tvPlayFocusRetryItemId = null;
        return;
      }
      final node = target ?? _tvPlayFocusNode;
      if (node.context != null && node.canRequestFocus) node.requestFocus();
      // The request lands in a microtask. Checking after it, rather than on
      // the next try, keeps an arrow pressed in between from being undone.
      scheduleMicrotask(() {
        if (!mounted || _tvPlayFocusRetryItemId != itemId) return;
        final landed = node.hasFocus;
        if (landed) _tvPlayFocusAppliedForItemId = itemId;
        if (landed || !PlatformDetection.isTV || attempt + 1 >= 60) {
          _tvPlayFocusRetryItemId = null;
          return;
        }
        Future<void>.delayed(const Duration(milliseconds: 50), () {
          if (!mounted) return;
          _tryRequestPlayFocus(itemId, attempt + 1, target);
        });
      });
    });
  }

  void _onDownloadChanged() => _checkOffline();

  /// The download service notifies on every progress tick, so only rebuild
  /// when the resolved offline availability actually changes.
  Future<void> _checkOffline() async {
    final item = viewModel.item;
    if (item == null || !_isDownloadable(item.type)) return;
    final repo = GetIt.instance<OfflineRepository>();

    bool available;
    if (item.type == 'Season' || item.type == 'Series') {
      final episodes = item.type == 'Season'
          ? await repo.getSeasonEpisodes(item.id)
          : await repo.getSeriesEpisodes(item.id);
      available = episodes.any(
        (e) => e.downloadStatus == 2 && e.localFilePath != null,
      );
    } else {
      final row = await repo.getItem(item.id);
      available = row != null && row.downloadStatus == 2;
    }

    if (mounted && available != _availableOffline) {
      setState(() => _availableOffline = available);
    }
  }

  /// The actions behind More, as of the last build.
  List<Widget> _overflowButtons = const [];

  /// Opens the More menu, as its button does, for a style that offers it
  /// elsewhere too (Marquee's long press on a season poster). Does nothing
  /// when every action fits on the row.
  void openOverflowMenu() {
    if (!mounted || !widget.overflowAsMenu) return;
    unawaited(_showOverflowMenu(context, _overflowButtons));
  }

  /// Spotlight overflow: opens the remaining actions as a popup menu. Each
  /// row invokes the original button's handler after the menu closes, so no
  /// action logic is duplicated. Focus returns to the ellipsis through the
  /// dialog's focus-restore wrapper.
  Future<void> _showOverflowMenu(
    BuildContext context,
    List<Widget> extraButtons,
  ) async {
    final l10n = AppLocalizations.of(context);
    final actions = <_DetailActionButton>[
      for (final btn in extraButtons)
        ?_actionForOverflow(context, btn),
    ];
    if (actions.isEmpty) return;
    final selected = await showStyledPlayerDialog<VoidCallback>(
      context,
      title: l10n.spotlightMoreActions,
      builder: (dialogContext) => ListView.builder(
        shrinkWrap: true,
        itemCount: actions.length,
        itemBuilder: (rowContext, index) {
          final action = actions[index];
          return _SpotlightOverflowTile(
            action: action,
            autofocus: index == 0,
            onTap: () => Navigator.pop(rowContext, action.onPressed),
            onLongPress: action.onLongPress == null
                ? null
                : () => Navigator.pop(rowContext, action.onLongPress),
          );
        },
      ),
    );
    if (selected != null) {
      // Let the pop and focus restore settle first, since several actions
      // immediately open a dialog of their own.
      WidgetsBinding.instance.addPostFrameCallback((_) => selected());
    }
  }

  _DetailActionButton? _actionForOverflow(
    BuildContext context,
    Widget button,
  ) {
    if (button is _DetailActionButton) {
      return button;
    }
    if (button is _DownloadButton) {
      return _buildDownloadDetailAction(
        context,
        button.item,
        button.resolveAudioStreamIndex,
      );
    }
    if (button is _DeleteDownloadButton) {
      return _buildDeleteDetailAction(context, button.item);
    }
    return null;
  }

  _DetailActionButton _buildDownloadDetailAction(
    BuildContext context,
    AggregatedItem item,
    int? Function()? resolveAudioStreamIndex,
  ) {
    final l10n = AppLocalizations.of(context);
    final downloadService = GetIt.instance.isRegistered<DownloadService>()
        ? GetIt.instance<DownloadService>()
        : null;
    final progress = downloadService?.activeDownloads[item.id];
    final batch = downloadService?.batchProgressFor(item.id);

    if (progress != null && !progress.isComplete && progress.error == null) {
      final label = progress.isFinalizing
          ? l10n.finalizingDownload
          : progress.isQueued
          ? l10n.queuedDownload
          : progress.progress >= 0
          ? '${(progress.progress * 100).toInt()}%'
          : progress.bytesReceived > 0
          ? '${(progress.bytesReceived / 1048576).toStringAsFixed(1)} MB'
          : '…';
      return _DetailActionButton(
        label: label,
        icon: Icons.close,
        onPressed: () => downloadService?.cancelDownload(item.id),
        isActive: true,
        activeColor: AppColorScheme.accent,
      );
    }

    if (batch != null) {
      return _DetailActionButton(
        label: _DownloadButtonState._batchLabel(batch),
        icon: Icons.close,
        onPressed: () => downloadService!.cancelBatch(item.id),
        isActive: true,
        activeColor: AppColorScheme.accent,
      );
    }

    if (_availableOffline || (progress != null && progress.isComplete)) {
      return _DetailActionButton(
        label: l10n.downloaded,
        icon: Icons.download_done,
        isActive: true,
        activeColor: const Color(0xFF4CAF50),
        onPressed: () {
          if (downloadService != null) {
            _DownloadButton.showDownloadOptions(
              context,
              item,
              downloadService,
              audioStreamIndex: resolveAudioStreamIndex?.call(),
            );
          }
        },
      );
    }

    return _DetailActionButton(
      label: l10n.download,
      icon: Icons.download_for_offline,
      onPressed: () {
        if (downloadService != null) {
          _DownloadButton.showDownloadOptions(
            context,
            item,
            downloadService,
            audioStreamIndex: resolveAudioStreamIndex?.call(),
          );
        }
      },
    );
  }

  _DetailActionButton _buildDeleteDetailAction(
    BuildContext context,
    AggregatedItem item,
  ) {
    final l10n = AppLocalizations.of(context);
    return _DetailActionButton(
      label: l10n.deleteDownloadedFiles,
      icon: Icons.delete_outline,
      onPressed: () => _DeleteDownloadButton.confirmDelete(
        context,
        item,
        onDeleted: () {
          if (mounted) {
            setState(() => _availableOffline = false);
          }
        },
      ),
      isActive: true,
      activeColor: const Color(0xFFFF4757),
    );
  }

  /// The count-based overflow decision, extracted pure so the Spotlight cap
  /// (Play + 3 secondaries + ellipsis, strictly) is pinned by tests.
  ///
  /// [totalButtons] counts every button including the primary Play slot.
  /// On the modern mobile layout the full-width primary sits on its own row,
  /// so it neither occupies a visible slot nor counts toward the split. In
  /// [overflowAsMenu] (Spotlight) mode overflow triggers as soon as one more
  /// button exists than the visible slots hold, even when the ellipsis menu
  /// would hold a single action. Otherwise a row exactly at the cap stays
  /// inline.
  @visibleForTesting
  static ({int visibleCount, bool needsOverflow}) countSplit({
    required int totalButtons,
    required int maxVisible,
    required bool isModernMobile,
    required bool overflowAsMenu,
    required bool countCapped,
  }) {
    final secondaryCount = isModernMobile ? totalButtons - 1 : totalButtons;
    final visibleCount = isModernMobile ? maxVisible : maxVisible - 1;
    final overflowThreshold = overflowAsMenu
        ? (isModernMobile ? visibleCount - 1 : visibleCount)
        : maxVisible;
    return (
      visibleCount: visibleCount,
      needsOverflow: countCapped && secondaryCount > overflowThreshold,
    );
  }

  /// Whether a Series or Season row puts its everyday buttons inline and the
  /// management ones behind More, along with any everyday ones the line has no
  /// room for. The Modern mobile layout, the
  /// menu-overflow (Spotlight) mode, a button count the user picked and an
  /// order the user arranged all use the count split instead, the same as
  /// every other type. The management split ignores the order, so a button
  /// moved to the front would still end up behind More.
  @visibleForTesting
  static bool usesTwoColumnLayout({
    required String? itemType,
    required bool isModernMobile,
    required bool overflowAsMenu,
    required int buttonLimit,
    required bool userArranged,
  }) =>
      (itemType == 'Series' || itemType == 'Season') &&
      !isModernMobile &&
      !overflowAsMenu &&
      buttonLimit == 0 &&
      !userArranged;

  /// How a modern row of [width] lays out the circles under a full-width
  /// Play: how many share the line, the ellipsis among them, and the gap that
  /// spreads a full line to end flush with Play's edge. The gap may close to
  /// three quarters of the usual one to fit one more circle.
  @visibleForTesting
  static ({int circles, double spacing}) stackedRowLayout(
    double width, {
    double scale = 1.0,
  }) {
    final slot = 52.0 * scale;
    final usual = 8.0 * scale;
    final tightest = usual * 0.75;
    // A column exactly n slots wide can land a hair under n at some scales.
    final fit = ((width + tightest) / (slot + tightest) + 1e-6).floor();
    if (fit < 2) return (circles: fit < 1 ? 1 : fit, spacing: usual);
    // A hair under the exact gap, so rounding never pushes the last circle
    // onto a line of its own.
    final spacing = (width - fit * slot) / (fit - 1) - 0.01;
    return (circles: fit, spacing: spacing);
  }

  /// How many buttons a modern row of [width] holds with Play inline and the
  /// ellipsis at the end, measured with one circle grown to its widest so
  /// moving focus along the row never wraps it.
  @visibleForTesting
  static int inlineRowCapacity(
    double width,
    double spacing, {
    double scale = 1.0,
  }) {
    final grown = _modernFocusedFloor * scale;
    var count = 1;
    while (count < 50 &&
        modernRowWorstWidth(count + 1, spacing, grown, scale: scale) <=
            width) {
      count++;
    }
    return count;
  }

  /// The count that fits the host's column on a desktop or TV: the [stacked]
  /// line under a full-width Play plus Play's own slot when there's one, or
  /// what a row holds inline with Play and its ellipsis or More at the end.
  /// Null when the host gives no width, and on a compact layout, which keeps
  /// the host's count.
  int? _rowFit(
    BuildContext context,
    ({int circles, double spacing})? stacked, {
    required bool hasPrimary,
  }) {
    if (stacked != null) return stacked.circles + (hasPrimary ? 1 : 0);
    final width = widget.rowMaxWidth;
    if (!widget.modernStyle || width == null || _isCompact(context)) {
      return null;
    }
    final scale = _desktopUiScale();
    return inlineRowCapacity(width, 8.0 * scale, scale: scale);
  }

  /// [stackedRowLayout] for this row, or null when Play doesn't span a
  /// column the host measured, or the layout is compact.
  ({int circles, double spacing})? _stackedLayout(BuildContext context) {
    final width = widget.rowMaxWidth;
    if (!widget.modernStyle ||
        !widget.fullWidthPrimary ||
        width == null ||
        _isCompact(context)) {
      return null;
    }
    return stackedRowLayout(width, scale: _desktopUiScale());
  }

  /// Whether a row centers its buttons. Classic and phone tiles grow a line
  /// when their label wraps, so those line up by their icons instead.
  bool _centersButtons(BuildContext context) =>
      widget.modernStyle && (widget.frosted || !_isCompact(context));

  int _calculateMaxVisibleButtons(BuildContext context, int? fit) {
    final prefs = GetIt.instance<UserPreferences>();
    final prefLimit = prefs.get(UserPreferences.detailButtonsMaxVisible);
    final override = widget.maxVisibleButtonsOverride ??
        (prefLimit > 0 ? prefLimit + 1 : null);
    if (override != null || fit != null) {
      final count = override == null
          ? fit!
          : (fit == null || override < fit ? override : fit);
      return count > 2 ? count : 2;
    }
    if (PlatformDetection.isTV) {
      final maxItems = widget.modernStyle ? 11 : 7;
      final desktopScale = _desktopUiScale();
      final maxTVButtons = (maxItems / desktopScale).floor();
      return maxTVButtons > 2 ? maxTVButtons : 2;
    }
    final screenWidth = MediaQuery.sizeOf(context).width;
    final compact =
        (widget.modernStyle && _isCompact(context)) ||
        !_useDesktopDetailLayout(context);
    final desktopScale = _desktopUiScale();
    // On mobile, secondary buttons are labeled vertical tiles 66 wide. The
    // spacing and content padding below mirror the real layout exactly so the
    // row packs as many tiles as physically fit before the rest fold into More.
    final buttonWidth = compact ? _kMobileActionTileWidth : 108.0 * desktopScale;
    final spacing = compact ? 4.0 : 8.0 * desktopScale;
    final horizontalPadding = compact ? 40.0 : 64.0;

    final availableWidth = screenWidth - horizontalPadding;
    final maxButtons = ((availableWidth + spacing) / (buttonWidth + spacing))
        .floor();

    return maxButtons > 2 ? maxButtons : 2;
  }

  PersonalRatingStyle _personalRatingStyle() {
    final style = GetIt.instance<UserPreferences>().get(
      UserPreferences.personalRatingStyle,
    );
    return viewModel.supportsNumericUserRatings
        ? style
        : PersonalRatingStyle.thumbs;
  }

  int _personalRatingIntervals() =>
      _personalRatingStyle() != PersonalRatingStyle.thumbs &&
          viewModel.supportsFractionalRatings
      ? GetIt.instance<UserPreferences>().get(
          UserPreferences.personalRatingIntervals,
        )
      : defaultPersonalRatingIntervals;

  bool? _displayRatingLikes(AggregatedItem item) =>
      item.personalRatingLikes ??
      (item.personalRating == null
          ? null
          : item.personalRating! >= AggregatedItem.likedRatingThreshold);

  String _personalRatingActionLabel(
    AppLocalizations l10n,
    AggregatedItem item,
  ) {
    final rating = item.personalRating;
    switch (_personalRatingStyle()) {
      case PersonalRatingStyle.thumbs:
        // A thumb rating only stores Likes on the server, so the numeric
        // rating alone can't say whether this item was rated.
        final likes = _displayRatingLikes(item);
        if (likes == null) return l10n.rate;
        return likes ? l10n.like : l10n.dislike;
      case PersonalRatingStyle.stars:
        if (rating == null) return l10n.rate;
        return formatPersonalStarActionLabel(
          rating,
          _personalRatingIntervals(),
          l10n.personalRatingOutOfFive('0'),
        );
      case PersonalRatingStyle.numeric:
        return rating == null ? l10n.rate : l10n.personalRatingRated;
    }
  }

  Future<void> _showPersonalRatingDialog(BuildContext context) {
    final item = viewModel.item;
    if (item == null) return Future.value();
    return PersonalRatingDialog.show(
      context,
      style: _personalRatingStyle(),
      intervals: _personalRatingIntervals(),
      rating: item.personalRating,
      likes: _displayRatingLikes(item),
      onSetThumbRating: viewModel.setThumbRating,
      onSetNumericRating: viewModel.setNumericRating,
      onClearRating: viewModel.clearRating,
    );
  }

  RecordingOwnersService? _recordingOwners;
  String? _ownersLookedUpFor;
  // The item whose owners lookup is in flight, and whether owners changed
  // meanwhile (its answer may then be dropped, so one more read follows).
  String? _ownersLookupPendingFor;
  bool _ownersChangedDuringLookup = false;

  /// Whether this recording can be added to the current user's own
  /// recordings: the plugin keeps owners, the owners are known, the user isn't
  /// one, and the item is a recording. A finished recording isn't typed
  /// Recording, so the plugin's word or known owners also count.
  bool _canClaimRecording(AggregatedItem item) {
    final owners = _recordingOwners;
    if (owners == null || !owners.supported) return false;
    if (!ownersCoverServer(item.serverId)) return false;
    if (owners.isMine(OwnedKind.item, item.id) != false) return false;
    return item.type == 'Recording' ||
        owners.isRecording(item.id) == true ||
        owners.ownersOf(OwnedKind.item, item.id).isNotEmpty;
  }

  /// Reads who owns the shown item, once per item. The service is looked up
  /// and listened to once, even before the plugin is known to keep owners, and
  /// that same reference is released in dispose.
  void _loadRecordingOwners() {
    final item = viewModel.item;
    if (item == null || item.isFolder || !ownersCoverServer(item.serverId)) {
      return;
    }
    if (_recordingOwners == null) {
      final getIt = GetIt.instance;
      if (!getIt.isRegistered<RecordingOwnersService>()) return;
      _recordingOwners = getIt<RecordingOwnersService>()
        ..addListener(_onOwnersChanged);
    }
    final owners = _recordingOwners!;
    if (!owners.supported) return;
    if (_ownersLookedUpFor == item.id) return;
    _ownersLookedUpFor = item.id;
    _ownersLookupPendingFor = item.id;
    _ownersChangedDuringLookup = false;
    unawaited(
      owners.lookup(itemIds: [item.id]).catchError((_) {}).then((_) {
        if (_ownersLookupPendingFor != item.id) return;
        _ownersLookupPendingFor = null;
        if (!mounted) return;
        if (_ownersChangedDuringLookup) {
          _ownersChangedDuringLookup = false;
          _rereadOwnersIfUnknown();
        }
        setState(() {});
      }),
    );
  }

  // Reads the shown item's owners again when they aren't known, unless a read
  // is already in flight. That read then decides once it answers.
  void _rereadOwnersIfUnknown() {
    final owners = _recordingOwners;
    final item = viewModel.item;
    if (owners == null ||
        !owners.supported ||
        item == null ||
        GetIt.instance<UserRepository>().currentUser == null ||
        owners.isMine(OwnedKind.item, item.id) != null) {
      return;
    }
    if (_ownersLookupPendingFor == item.id) {
      _ownersChangedDuringLookup = true;
      return;
    }
    _ownersLookedUpFor = null;
    _loadRecordingOwners();
  }

  void _onOwnersChanged() {
    if (!mounted) return;
    // Owners dropped (a recording changed) or support arrived late: read them
    // again. A failed lookup doesn't notify, so this can't loop.
    _rereadOwnersIfUnknown();
    setState(() {});
  }

  Future<void> _claimRecording(BuildContext context, AggregatedItem item) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    try {
      // The claim goes to the active server, which can change after the
      // button was offered.
      if (!ownersCoverServer(item.serverId)) throw StateError('Another server');
      await joinRecording(OwnedKind.item, item.id);
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.addedToMyRecordings)),
      );
    } catch (_) {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.unableToCreateRecording)),
      );
    }
  }

  /// Keeps the title and answers with a snackbar, in the server's own words
  /// when it gave a reason for saying no.
  Future<void> _keepLeavingSoon(AppLocalizations l10n) async {
    final messenger = ScaffoldMessenger.of(context);
    final pressed = FocusManager.instance.primaryFocus;
    final result = await viewModel.keepLeavingSoon();
    if (result == null || !mounted) return;
    // Kept, or no longer this user's to keep: either way the button is gone.
    if (result.success || result.staleStatus) _returnFocusToPlay(pressed);
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          result.success
              ? l10n.leavingSoonKept
              : result.error ?? l10n.leavingSoonActionFailed,
        ),
      ),
    );
  }

  /// Asks for the title to be removed once the viewer has given a reason. The
  /// dialog shows a failed try itself and closes once the request went through
  /// or can't be made any more, which a snackbar then says.
  Future<void> _requestLeavingSoonDeletion(
    AppLocalizations l10n,
    String title,
  ) async {
    final messenger = ScaffoldMessenger.of(context);
    final result = await showRequestDeletionDialog(
      context,
      title: title,
      send: viewModel.requestLeavingSoonDeletion,
    );
    if (result == null || !mounted) return;
    // Asked, or not this viewer's to ask: either way the button is gone. The
    // closing dialog has just asked for the focus to go back to it, so this
    // has to ask after that.
    if (!PlatformDetection.useMobileUi) _tvPlayFocusNode.requestFocus();
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          result.success
              ? l10n.requestDeletionSent
              : result.error ?? l10n.requestDeletionFailed,
        ),
      ),
    );
  }

  /// A button that has done its job leaves the row, which would take the
  /// remote's focus with it.
  void _returnFocusToPlay(FocusNode? pressed) {
    if (PlatformDetection.useMobileUi) return;
    if (!identical(FocusManager.instance.primaryFocus, pressed)) return;
    _tvPlayFocusNode.requestFocus();
  }

  /// [row] with "Leaving in N days" and where the viewer's deletion request
  /// stands under it, and untouched when there is neither to say.
  Widget _withLeavingSoonLabel(
    Widget row,
    AppLocalizations l10n, {
    required bool alignStart,
  }) {
    final label = widget.showLeavingSoonLabel
        ? leavingSoonLabel(viewModel.leavingSoon, l10n)
        : null;
    final requestLabel = widget.showLeavingSoonLabel
        ? leavingSoonRequestLabel(context, viewModel.leavingSoon)
        : null;
    if (label == null && requestLabel == null) return row;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: alignStart
          ? CrossAxisAlignment.start
          : CrossAxisAlignment.center,
      children: [
        row,
        if (label != null) ...[
          const SizedBox(height: 12),
          label,
        ],
        if (requestLabel != null) ...[
          const SizedBox(height: 12),
          requestLabel,
        ],
      ],
    );
  }

  @override
  void didUpdateWidget(covariant DetailActionButtons oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedMediaSourceId != widget.selectedMediaSourceId ||
        oldWidget.itemId != widget.itemId) {
      _selectedAudioIndex = null;
      _selectedSubtitleIndex = null;
    }
    if (oldWidget.itemId != widget.itemId) {
      _availableOffline = false;
      _checkOffline();
      _loadRecordingOwners();
    }
    // Auto play can be asked for again once the first has been used up.
    if (widget.autoPlay && !oldWidget.autoPlay) _autoPlayTriggered = false;
    _maybeStartIntrosLookup();
    _maybeFindCopies();
    _maybeScheduleIndexPrefetch();
    _maybeTriggerAutoPlay();
  }

  void _syncAudioSelectionFromActivePlayback() {
    final activeAudioIndex = _activePlaybackAudioIndex();
    if (activeAudioIndex != null) {
      _selectedAudioIndex = activeAudioIndex;
    }
  }

  void _syncSubtitleSelectionFromActivePlayback() {
    final activeSubtitleIndex = _activePlaybackSubtitleIndex();
    if (activeSubtitleIndex != null) {
      _selectedSubtitleIndex = activeSubtitleIndex;
    }
  }

  void _maybeTriggerAutoPlay() {
    if (!widget.autoPlay || _autoPlayTriggered) return;

    final item = widget.viewModel.item;
    if (item == null) return;

    _autoPlayTriggered = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final fromStart =
          GoRouterState.of(context).uri.queryParameters['fromStart'] == 'true';

      // Consume autoPlay from the current detail route so back navigation
      // doesn't re-trigger playback. The browsed season has to survive the
      // rewrite, or the screen reloads against the item's own season.
      context.replace(
        Destinations.item(
          item.id,
          serverId: item.serverId,
          seasonContext: viewModel.contextSeasonId,
        ),
      );

      final isPhoto = item.type == 'Photo';
      final ws = watchStateOf(item);
      _play(context, item, resume: !fromStart && !isPhoto && ws.hasProgress);
    });
  }

  List<Map<String, dynamic>> _streamsForTrackSelectors(
    AggregatedItem item,
    Map<String, dynamic>? selectedSource,
  ) {
    final manager = GetIt.instance<PlaybackManager>();
    final queued = manager.queueService.currentItem;
    final resolution = manager.currentResolution;
    if (queued?.id == item.id &&
        resolution != null &&
        resolution.mediaStreams.isNotEmpty &&
        !manager.streamsOutdatedFor(item.id)) {
      return resolution.mediaStreams;
    }
    return mediaStreamsForItem(item, selectedSource);
  }

  void _openSubtitleSelector(BuildContext context, AggregatedItem item) {
    final selectedSource = selectedMediaSourceForItem(
      item,
      widget.selectedMediaSourceId,
    );
    final selectorStreams = _streamsForTrackSelectors(item, selectedSource);
    final subtitleStreams = selectorStreams
        .where((s) => s['Type'] == 'Subtitle')
        .toList();
    final audioStreams = selectorStreams
        .where((s) => s['Type'] == 'Audio')
        .toList();
    _showSubtitleSelector(context, item, subtitleStreams, audioStreams);
  }

  bool _isManagementButton(_DetailActionButton button) {
    return button.icon == Icons.check_circle ||
        button.icon == Icons.check_circle_outline ||
        button.icon == Icons.favorite ||
        button.icon == Icons.playlist_add ||
        button.icon == Icons.delete_outline ||
        button.icon == DetailButton.requestDeletion.icon ||
        button.icon == Icons.movie_outlined;
  }

  bool _isSeasonManagementButton(_DetailActionButton button) {
    return button.icon == Icons.check_circle ||
        button.icon == Icons.check_circle_outline ||
        button.icon == Icons.favorite ||
        button.icon == Icons.playlist_add ||
        button.icon == DetailButton.requestDeletion.icon ||
        button.icon == Icons.settings;
  }

  bool _isSeriesManagementButton(_DetailActionButton button) {
    return button.icon == Icons.check_circle ||
        button.icon == Icons.check_circle_outline ||
        button.icon == Icons.favorite ||
        button.icon == Icons.playlist_add ||
        button.icon == Icons.settings ||
        button.icon == DetailButton.requestDeletion.icon ||
        button.icon == Icons.movie_outlined;
  }

  /// The buttons in the order they should be laid out.
  ///
  /// Kids Mode uses its own order rather than the saved arrangement, which
  /// belongs to the parent.
  List<DetailButton> _orderedButtons(UserPreferences prefs) =>
      prefs.get(UserPreferences.kidsModeEnabled)
      ? DetailButton.kidsModeOrder
      : detailButtonLayout.ordered(
          DetailButton.values,
          (button) => button.id,
          prefs,
        );

  // Held back for a moment while the late lookups land, so the row shows with
  // its buttons at once instead of growing one after the rest. It still lays
  // out, so nothing below it moves when it fades in. Focus is kept out too, or
  // OK on a remote would press an invisible Play. The rebuild that shows the
  // row asks for Play's focus again.
  @override
  Widget build(BuildContext context) {
    final settled = viewModel.actionsSettled;
    return ExcludeFocus(
      excluding: !settled,
      child: IgnorePointer(
        ignoring: !settled,
        child: AnimatedOpacity(
          opacity: settled ? 1 : 0,
          duration: const Duration(milliseconds: 100),
          child: _buildActions(context),
        ),
      ),
    );
  }

  /// Request Collection, for a collection that's only in Seerr with movies
  /// left to ask for.
  Widget? _seerrCollectionRequestButton(
    BuildContext context,
    AppLocalizations l10n,
    bool autofocus,
  ) {
    final collection = viewModel.seerrCollection;
    final user = viewModel.seerrUser;
    if (collection == null ||
        user == null ||
        !canRequestCollection(user, collection)) {
      return null;
    }
    return _DetailActionButton(
      label: l10n.requestCollection,
      icon: Icons.add,
      isPrimary: true,
      focusNode: _tvPlayFocusNode,
      autofocus: autofocus,
      onPressed: () => showSeerrCollectionRequestSheet(
        context,
        collection: collection,
        user: user,
        onRequested: viewModel.reloadSeerrCollection,
      ),
    );
  }

  Widget _buildActions(BuildContext context) {
    final featuredBook = viewModel.seriesFeaturedBook;
    final item = featuredBook ?? viewModel.item!;
    final l10n = AppLocalizations.of(context);
    // Only grab initial focus when this screen is actually in front. A settings
    // panel change (detail style or theme) rebuilds the details underneath the
    // open panel, and without this guard the play button would autofocus and
    // pull focus off the panel and onto the media page.
    final autofocusPlay =
        !PlatformDetection.useMobileUi && !SettingsPanel.isOpenNotifier.value;

    if (item.type == 'Person') {
      final canFavorite = viewModel.supportsPersonFavorites;
      // On a phone every button is a round tile with its label underneath,
      // Seerr included, rather than one wide Favorite.
      final compact = _isCompact(context);
      // Marquee's person page lists the Seerr credits itself.
      final hasSeerrButton =
          compact && !widget.marqueeStyle && viewModel.canOpenSeerrPersonPage;
      final favoriteFocusNode = widget.tvPlayFocusNode ?? _primaryFocusNode(0);
      // Autofocus alone tries once, and misses while the row is still held
      // back. With no heart Display has this node, so it needs the same help.
      if (autofocusPlay) {
        _ensureTvPlayFocus(item.id, node: favoriteFocusNode);
      }
      // With no heart, Display takes over its focus.
      final displayFocusNode = canFavorite
          ? _primaryFocusNode(1)
          : favoriteFocusNode;
      final normalizedPrimaryButtons = [
        if (canFavorite)
          _DetailActionButton(
            label: item.isFavorite ? l10n.favorited : l10n.favorite,
            icon: Icons.favorite,
            isPrimary: !compact,
            focusNode: favoriteFocusNode,
            autofocus: autofocusPlay,
            onPressed: viewModel.toggleFavorite,
            isActive: item.isFavorite,
            activeColor: const Color(0xFFFF4757),
            onArrowUp:
                NavigationLayout.focusNavbarNotifier.value != null ||
                    widget.upTarget != null
                ? _focusUpTarget
                : null,
            onArrowDown: widget.downTarget != null ? _focusDownTarget : null,
            onArrowLeft: _focusSidebar,
            onArrowRight: () {
              _primaryFocusNode(1).requestFocus();
            },
          ),
        _DetailActionButton(
          label: l10n.display,
          icon: Icons.tune,
          focusNode: displayFocusNode,
          autofocus: !canFavorite && autofocusPlay,
          onPressed: () {
            showFocusRestoringDialog(
              context: context,
              useRootNavigator: false,
              builder: (_) => PersonDisplaySettingsDialog(
                prefs: GetIt.instance<UserPreferences>(),
              ),
            );
          },
          onArrowUp:
              NavigationLayout.focusNavbarNotifier.value != null ||
                  widget.upTarget != null
              ? _focusUpTarget
              : null,
          onArrowDown: widget.downTarget != null ? _focusDownTarget : null,
          onArrowLeft: canFavorite
              ? () {
                  (widget.tvPlayFocusNode ?? _primaryFocusNode(0))
                      .requestFocus();
                }
              : _focusSidebar,
          onArrowRight: hasSeerrButton
              ? () => _primaryFocusNode(2).requestFocus()
              : widget.onArrowRightAtEnd ?? () {},
        ),
        if (hasSeerrButton)
          _DetailActionButton(
            label: GetIt.instance<SeerrPreferences>().labelOrDefault(
              l10n.seerr,
            ),
            iconBuilder: (size, color) => SeerrIcon(size: size, color: color),
            focusNode: _primaryFocusNode(2),
            onPressed: () {
              _openRequestsForPerson(context, item);
            },
            onArrowUp:
                NavigationLayout.focusNavbarNotifier.value != null ||
                    widget.upTarget != null
                ? _focusUpTarget
                : null,
            onArrowDown: widget.downTarget != null ? _focusDownTarget : null,
            onArrowLeft: () => displayFocusNode.requestFocus(),
            onArrowRight: widget.onArrowRightAtEnd ?? () {},
          ),
      ];

      // Marquee centers its phone row, as it does its hero.
      final alignStart =
          widget.modernStyle && !(widget.marqueeStyle && compact);
      return Align(
        alignment: alignStart ? Alignment.centerLeft : Alignment.center,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: alignStart
              ? CrossAxisAlignment.start
              : CrossAxisAlignment.center,
          children: [
            Wrap(
              spacing: widget.modernStyle ? 12.0 : 8.0,
              runSpacing: 12.0,
              crossAxisAlignment: _centersButtons(context)
                  ? WrapCrossAlignment.center
                  : WrapCrossAlignment.start,
              alignment: alignStart
                  ? WrapAlignment.start
                  : WrapAlignment.center,
              children: normalizedPrimaryButtons,
            ),
            PersonLinksRow(
              item: item,
              accounts: viewModel.personAccounts,
              alignment: alignStart
                  ? WrapAlignment.start
                  : WrapAlignment.center,
              padding: const EdgeInsets.only(top: 16),
            ),
          ],
        ),
      );
    }

    final prefs = GetIt.instance<UserPreferences>();
    final shows = _buttonVisibility();

    final isPhoto = item.type == 'Photo';
    final isBook = _isReadableBookItem(item);
    final isSeries = item.type == 'Series';
    final mediaType = item.rawData['MediaType'] as String?;
    final isAudio =
        item.type == 'Audio' ||
        item.type == 'MusicAlbum' ||
        item.type == 'AudioBook' ||
        mediaType == 'Audio';
    final isVideo = !isPhoto && !isBook && !isAudio;
    final isPlayableVideo =
        item.type == 'Movie' ||
        item.type == 'Episode' ||
        item.type == 'Video' ||
        item.type == 'MusicVideo';
    final isPlayableMedia =
        isPlayableVideo || item.type == 'Audio' || item.type == 'AudioBook';
    final ws = watchStateOf(item);
    final isFullyWatched = ws.isFullyWatched;
    final isFullyUnwatched = ws.isFullyUnwatched;
    final hasProgress = ws.hasProgress;
    final bool isBoxSet = item.type == 'BoxSet';
    final bool boxSetAllWatched;
    final bool boxSetAllUnwatched;
    if (isBoxSet) {
      final items = viewModel.collectionItems;
      if (items.isEmpty) {
        boxSetAllWatched = item.isPlayed;
        boxSetAllUnwatched = !item.isPlayed;
      } else {
        // A watched set with an item being rewatched resumes like a set in
        // progress.
        boxSetAllWatched =
            items.every((e) => e.isPlayed) && latestRewatch(items) == null;
        boxSetAllUnwatched = items.every(
          (e) =>
              !e.isPlayed &&
              (e.playbackPosition == null ||
                  e.playbackPosition == Duration.zero),
        );
      }
    } else {
      boxSetAllWatched = false;
      boxSetAllUnwatched = false;
    }
    final isSeason = item.type == 'Season';
    bool seasonAllWatched = false;
    bool seasonAllUnwatched = false;
    AggregatedItem? seasonNextUpEp;
    AggregatedItem? seasonRewatchEp;
    if (isSeason && viewModel.episodes.isNotEmpty) {
      seasonAllWatched = viewModel.episodes.every((e) => e.isPlayed);
      if (seasonAllWatched) {
        seasonRewatchEp = latestRewatch(
          viewModel.episodes.where(isEligibleNextEpisodeCandidate),
        );
      }
      seasonAllUnwatched = viewModel.episodes.every(
        (e) =>
            !e.isPlayed &&
            (e.playedPercentage == null || e.playedPercentage == 0),
      );
      if (!seasonAllWatched && !seasonAllUnwatched) {
        try {
          seasonNextUpEp = viewModel.episodes.firstWhere((e) => !e.isPlayed);
        } catch (_) {}
      }
    }
    final selectedSource = selectedMediaSourceForItem(
      item,
      widget.selectedMediaSourceId,
    );
    final mediaStreams = mediaStreamsForItem(item, selectedSource);
    final subtitleStreams = mediaStreams
        .where((s) => s['Type'] == 'Subtitle')
        .toList();
    final audioStreams = _streamsForTrackSelectors(
      item,
      selectedSource,
    ).where((s) => s['Type'] == 'Audio').toList();

    final canShowDownloadActions =
        _isDownloadable(item.type) && userCanDownload();

    final String playButtonLabel;
    if (isPhoto) {
      playButtonLabel = l10n.view;
    } else if (isBook) {
      playButtonLabel = hasProgress ? l10n.resumeReading : l10n.read;
    } else if (isSeason) {
      if (seasonRewatchEp != null) {
        playButtonLabel = l10n.resume;
      } else if (seasonAllWatched) {
        playButtonLabel = l10n.replay;
      } else if (seasonAllUnwatched) {
        playButtonLabel = l10n.play;
      } else {
        playButtonLabel = l10n.resume;
      }
    } else if (isSeries) {
      if (isFullyWatched) {
        playButtonLabel = l10n.replay;
      } else if (isFullyUnwatched) {
        playButtonLabel = l10n.play;
      } else {
        final nextUp = viewModel.nextUp;
        if (nextUp != null) {
          final s = nextUp.parentIndexNumber;
          final e = nextUp.indexNumber;
          if (s != null && e != null) {
            if (s == 1 && e == 1) {
              playButtonLabel = l10n.play;
            } else {
              playButtonLabel = l10n.resume;
            }
          } else {
            playButtonLabel = l10n.resume;
          }
        } else {
          playButtonLabel = l10n.resume;
        }
      }
    } else if (isBoxSet) {
      playButtonLabel = (boxSetAllWatched || boxSetAllUnwatched)
          ? l10n.play
          : l10n.resume;
    } else if (hasProgress) {
      playButtonLabel = l10n.resumeFrom(
        _formatResumePosition(item.playbackPosition),
      );
    } else {
      playButtonLabel = l10n.play;
    }

    _ensureTvPlayFocus(item.id);

    final playButton = _DetailActionButton(
      label: playButtonLabel,
      isPrimary: true,
      icon: isPhoto
          ? Icons.photo
          : isBook
          ? Icons.menu_book
          : Icons.play_arrow,
      focusNode: _tvPlayFocusNode,
      autofocus: autofocusPlay,
      onPressed: () {
        if (isSeason && viewModel.episodes.isNotEmpty) {
          final targetEp =
              seasonRewatchEp ?? seasonNextUpEp ?? viewModel.episodes[0];
          _play(
            context,
            targetEp,
            resume: seasonRewatchEp != null || seasonNextUpEp != null,
          );
        } else {
          // A watched series or box set may have an episode being rewatched,
          // which only the queue fetched on play can tell.
          _play(
            context,
            item,
            resume: isBoxSet
                ? !boxSetAllUnwatched
                : (!isPhoto && (hasProgress || (isSeries && isFullyWatched))),
          );
        }
      },
      onLongPress: isVideo
          ? () => _showAdvancedPlaybackMenu(context, item)
          : null,
    );

    // Null until the lookup lands, and null when it found nothing, so a title
    // Seerr doesn't have never grows a request button.
    final overlay = viewModel.seerr;
    final seerr = overlay != null && overlay.state.tmdbId != 0 ? overlay : null;
    final onWatchlist = seerr?.state.onUserWatchlist ?? false;
    final seerrTrailer = seerr?.state.bestTrailer;
    final seriesName = item.seriesName?.trim() ?? '';
    final copies = openedCopiesOf(item.serverId, item.id);

    final byButton = <DetailButton, Widget>{
      if (_supportsShuffle(item) && shows(DetailButton.shuffle))
        DetailButton.shuffle: _DetailActionButton(
          label: (item.type == 'MusicArtist' || item.type == 'AlbumArtist')
              ? l10n.shuffleAll
              : l10n.shuffle,
          icon: Icons.shuffle_rounded,
          onPressed: () => _shuffle(context, item),
        ),
      if (item.type == 'Series' ||
          (isBoxSet
              ? !(boxSetAllWatched || boxSetAllUnwatched)
              : (hasProgress && !isPhoto)))
        DetailButton.restart: _DetailActionButton(
          label: isBook ? l10n.startOver : l10n.restart,
          icon: Icons.restart_alt,
          onPressed: () => _play(context, item),
          onLongPress: isVideo
              ? () => _showAdvancedPlaybackMenu(
                  context,
                  item,
                  forceStartOver: true,
                )
              : null,
        ),
      if (!widget.omitTrackButtons &&
          isPlayableVideo &&
          audioStreams.length > 1 &&
          shows(DetailButton.audio))
        DetailButton.audio: _DetailActionButton(
          label: l10n.audio,
          icon: Icons.audiotrack,
          onPressed: () => _showAudioSelector(context, audioStreams),
        ),
      if (!widget.omitTrackButtons &&
          isPlayableVideo &&
          (subtitleStreams.isNotEmpty || _canDownloadRemoteSubtitles(item)) &&
          shows(DetailButton.subtitles))
        DetailButton.subtitles: _DetailActionButton(
          label: l10n.subtitles,
          icon: Icons.subtitles,
          onPressed: () => _openSubtitleSelector(context, item),
        ),
      if (!widget.omitTrackButtons &&
          isPlayableMedia &&
          item.mediaSources.length > 1 &&
          shows(DetailButton.version))
        DetailButton.version: _DetailActionButton(
          label: l10n.version,
          icon: Icons.video_file,
          onPressed: () => _showVersionSelector(context, item.mediaSources),
          isActive: widget.selectedMediaSourceId != null,
          activeColor: AppColorScheme.accent,
        ),
      // Copies on one server alone, such as two libraries' editions, have
      // no other server to switch to.
      if (copies.map((copy) => copy.serverId).toSet().length > 1 &&
          !viewModel.isSeerrOnly &&
          shows(DetailButton.server))
        DetailButton.server: _DetailActionButton(
          label: mergedServerName(item.serverId),
          icon: Icons.dns_rounded,
          onPressed: () => _switchServer(context, item, copies),
        ),
      if (!isBook && !PlatformDetection.isTV && shows(DetailButton.cast))
        DetailButton.cast: _DetailActionButton(
          label: l10n.cast,
          icon: Icons.cast,
          onPressed: () => _castToDevice(context, item),
        ),
      if (viewModel.isSeerrOnly
          ? seerrTrailer != null && shows(DetailButton.trailer)
          // A series keeps the button even when nothing was counted for it,
          // since a trailer in a season folder belongs to that season and
          // isn't counted against the series it came from.
          : (item.type == 'Series' ||
                    hasTrailer(item, viewModel.features) ||
                    (item.type == 'Movie' &&
                        viewModel.searchesYouTubeForTrailer)) &&
                shows(DetailButton.trailer))
        DetailButton.trailer: _DetailActionButton(
          label: l10n.trailer,
          icon: Icons.movie_outlined,
          onPressed: () => viewModel.isSeerrOnly
              ? _playSeerrTrailer(
                  context,
                  item.name,
                  seerr!.state.relatedVideos,
                  seerrTrailer!,
                )
              : _playTrailer(context, item),
        ),
      if (!isBook &&
          !isPhoto &&
          (_isInSyncPlayGroup() || _canPickForWatchParty()) &&
          shows(DetailButton.watchWithGroup))
        DetailButton.watchWithGroup: _DetailActionButton(
          label: l10n.watchWithGroup,
          icon: Icons.groups_rounded,
          onPressed: () => _isInSyncPlayGroup()
              ? _watchWithGroup(context, item)
              : _pickForWatchParty(context, item),
        ),
      if (shows(DetailButton.watched))
        DetailButton.watched: _DetailActionButton(
          label: isBook
              ? (item.isPlayed ? l10n.finished : l10n.unread)
              : (item.isPlayed ? l10n.watched : l10n.unwatched),
          icon: item.isPlayed ? Icons.check_circle : Icons.check_circle_outline,
          onPressed: viewModel.togglePlayed,
          isActive: item.isPlayed,
          activeColor: AppColorScheme.accent,
        ),
      if (shows(DetailButton.favorite) &&
          itemServerSupports(
            item.serverId,
            (f) => f.supportsFavoriteFor(item.type),
          ))
        DetailButton.favorite: _DetailActionButton(
          label: item.isFavorite ? l10n.favorited : l10n.favorite,
          icon: Icons.favorite,
          onPressed: viewModel.toggleFavorite,
          isActive: item.isFavorite,
          activeColor: const Color(0xFFFF4757),
        ),
      if (_ratableItemTypes.contains(item.type) &&
          viewModel.supportsPersonalRating &&
          shows(DetailButton.personalRating))
        DetailButton.personalRating: _DetailActionButton(
          label: _personalRatingActionLabel(l10n, item),
          icon: switch (_personalRatingStyle()) {
            PersonalRatingStyle.thumbs =>
              _displayRatingLikes(item) == true
                  ? Icons.thumb_up
                  : _displayRatingLikes(item) == false
                  ? Icons.thumb_down
                  : Icons.thumb_up_outlined,
            PersonalRatingStyle.stars => Icons.star_outline,
            PersonalRatingStyle.numeric => Icons.numbers,
          },
          iconBuilder: (size, color) => PersonalRatingActionIcon(
            style: _personalRatingStyle(),
            intervals: _personalRatingIntervals(),
            rating: item.personalRating,
            likes: _displayRatingLikes(item),
            size: size,
            color: color,
          ),
          onPressed: viewModel.isRatingMutationInProgress
              ? () {}
              : () => _showPersonalRatingDialog(context),
          isActive: _displayRatingLikes(item) != null,
          activeColor: Colors.amber,
        ),
      if (!isBook &&
          shows(DetailButton.playlist) &&
          itemServerSupports(item.serverId, (f) => f.supportsPlaylists))
        DetailButton.playlist: _DetailActionButton(
          label: l10n.addToPlaylist,
          icon: Icons.playlist_add,
          onPressed: () => AddToPlaylistDialog.show(
            context,
            itemIds: [item.id],
            serverId: item.serverId,
          ),
        ),
      if (canShowDownloadActions &&
          itemIsOnActiveServer(item.serverId) &&
          shows(DetailButton.download))
        DetailButton.download: _DownloadButton(
          // Led by the picked version so the size estimate and the download
          // follow it.
          item: withPreferredMediaSource(item, widget.selectedMediaSourceId),
          resolveAudioStreamIndex: () => _effectiveAudioStreamIndex(
            _mediaStreamsForCurrentSelection(item),
          ),
          viewModel: viewModel,
        ),
      if (canShowDownloadActions &&
          shows(DetailButton.deleteFiles) &&
          _availableOffline)
        DetailButton.deleteFiles: _DeleteDownloadButton(item: item),
      if ((item.type == 'Episode' || item.type == 'Season') &&
          item.seriesId != null &&
          shows(DetailButton.goToSeries))
        DetailButton.goToSeries: _DetailActionButton(
          label: l10n.goToSeries,
          icon: Icons.tv,
          onPressed: () => context.push(
            Destinations.item(item.seriesId!, serverId: item.serverId),
          ),
        ),
      // A series page features one of its own books, which mustn't link back.
      if (item.type == 'Book' &&
          featuredBook == null &&
          seriesName.isNotEmpty &&
          shows(DetailButton.goToSeries))
        DetailButton.goToSeries: _DetailActionButton(
          label: l10n.goToSeries,
          icon: Icons.book,
          onPressed: () async {
            final libraryId = await viewModel.libraryIdOf(item);
            if (!context.mounted) return;
            context.push(
              Destinations.item(
                'bookSeries:$seriesName',
                serverId: item.serverId,
                libraryId: libraryId,
              ),
            );
          },
        ),
      if (shows(DetailButton.seerrRequest))
        DetailButton.seerrRequest: ?_seerrRequestButton(
          context,
          seerr,
          l10n,
          is4k: false,
        ),
      if (shows(DetailButton.seerrRequest4k))
        DetailButton.seerrRequest4k: ?_seerrRequestButton(
          context,
          seerr,
          l10n,
          is4k: true,
        ),
      if (seerr != null && shows(DetailButton.seerrWatchlist))
        DetailButton.seerrWatchlist: _DetailActionButton(
          label: onWatchlist ? l10n.removeFromWatchlist : l10n.addToWatchlist,
          icon: onWatchlist ? Icons.bookmark : Icons.bookmark_border,
          onPressed: () => seerr.toggleWatchlist(),
          isActive: onWatchlist,
          activeColor: AppColorScheme.accent,
        ),
      if (viewModel.siloIssueKind != null &&
          shows(DetailButton.seerrReportIssue))
        DetailButton.seerrReportIssue: _DetailActionButton(
          label: l10n.reportIssue,
          icon: Icons.report_problem_outlined,
          onPressed: () =>
              showSiloReportIssueDialog(context: context, vm: viewModel),
        )
      else if (seerr != null &&
          seerr.canReportIssue &&
          shows(DetailButton.seerrReportIssue))
        DetailButton.seerrReportIssue: _DetailActionButton(
          label: l10n.reportIssue,
          icon: Icons.report_problem_outlined,
          onPressed: () => showSeerrReportIssueDialog(
            context: context,
            vm: seerr,
            initialSeason: item.type == 'Episode'
                ? item.parentIndexNumber
                : (item.type == 'Season' ? item.indexNumber : null),
            initialEpisode: item.type == 'Episode' ? item.indexNumber : null,
          ),
        ),
      if (seerr != null &&
          seerr.canManageRequests &&
          seerrPendingRequests(seerr.state).isNotEmpty &&
          shows(DetailButton.seerrManage))
        DetailButton.seerrManage: _DetailActionButton(
          label: l10n.manageRequests,
          icon: Icons.rule,
          onPressed: () =>
              showSeerrManageRequestsSheet(context: context, vm: seerr),
        ),
      if (viewModel.leavingSoon?.canKeep == true &&
          shows(DetailButton.leavingSoonKeep))
        DetailButton.leavingSoonKeep: _DetailActionButton(
          label: l10n.keep,
          icon: DetailButton.leavingSoonKeep.icon,
          onPressed: () => _keepLeavingSoon(l10n),
        ),
      if (viewModel.leavingSoon?.canRequestDelete == true &&
          shows(DetailButton.requestDeletion))
        DetailButton.requestDeletion: _DetailActionButton(
          label: l10n.requestDeletion,
          icon: DetailButton.requestDeletion.icon,
          onPressed: () => _requestLeavingSoonDeletion(l10n, item.name),
        ),
      if (incompleteRecordingFor(item.id) != null &&
          shows(DetailButton.keepAsComplete))
        DetailButton.keepAsComplete: _DetailActionButton(
          label: l10n.keepAsComplete,
          icon: DetailButton.keepAsComplete.icon,
          onPressed: () => keepRecordingAsComplete(context, item.id),
        ),
      if (_canClaimRecording(item) && shows(DetailButton.addToMyRecordings))
        DetailButton.addToMyRecordings: _DetailActionButton(
          label: l10n.addToMyRecordings,
          icon: DetailButton.addToMyRecordings.icon,
          onPressed: () => _claimRecording(context, item),
        ),
      if (_adminActionsFor(item).isNotEmpty && shows(DetailButton.admin))
        DetailButton.admin: _DetailActionButton(
          label: l10n.admin,
          icon: Icons.settings,
          onPressed: () => _showAdminDialog(context, item),
          isActive: true,
          activeColor: const Color(0xFFD32F2F),
        ),
    };

    // Taking a request back rides in the same arrangement slot as the track's
    // request button, so moving or hiding seerrRequest carries its cancel
    // along with it. Swapping a stuck download for another release rides with
    // Manage Requests the same way, since both are an admin's request tools,
    // and that keeps the synced button arrangement free of a new id.
    final cancelByButton = <DetailButton, Widget>{
      if (shows(DetailButton.seerrRequest))
        DetailButton.seerrRequest: ?_seerrCancelButton(
          context,
          seerr,
          l10n,
          is4k: false,
        ),
      if (shows(DetailButton.seerrRequest4k))
        DetailButton.seerrRequest4k: ?_seerrCancelButton(
          context,
          seerr,
          l10n,
          is4k: true,
        ),
      // Only on the title itself. A season or episode page shows the series'
      // download, and offering there to swap another season's pack would
      // surprise.
      if (seerr != null &&
          item.type != 'Season' &&
          item.type != 'Episode' &&
          seerr.state.hd.replaceableDownload != null &&
          shows(DetailButton.seerrManage))
        DetailButton.seerrManage: _DetailActionButton(
          label: l10n.seerrGetDifferentRelease,
          icon: Icons.find_replace,
          onPressed: () =>
              showSeerrDifferentReleaseDialog(context: context, vm: seerr),
        ),
    };

    // Requesting is the only thing to do with a title you don't have, so it
    // takes the primary slot, keeping Play's focus node so everything that
    // reaches for that anchor still finds it. The request entry then leaves the
    // arranged row, since it's already leading it.
    final Widget? primaryAction;
    if (viewModel.isSeerrOnly) {
      // One slot covers both tracks, since the sheet it opens carries the
      // quality switch. It's built off the HD track, falling back to the 4K
      // one for a viewer who is only allowed that.
      Widget? requestSlot(bool is4k) => _seerrRequestButton(
        context,
        seerr,
        l10n,
        is4k: is4k,
        qualityToggle: true,
        isPrimary: true,
        focusNode: _tvPlayFocusNode,
        autofocus: autofocusPlay,
      );
      // A title with nothing left to ask for leads with its cancel instead, so
      // focus still has a primary button to land on. The row then drops that
      // copy rather than offering the same button twice.
      Widget? cancelSlot() {
        for (final slot in [
          DetailButton.seerrRequest,
          DetailButton.seerrRequest4k,
        ]) {
          final cancel = _seerrCancelButton(
            context,
            seerr,
            l10n,
            is4k: slot == DetailButton.seerrRequest4k,
            isPrimary: true,
            focusNode: _tvPlayFocusNode,
            autofocus: autofocusPlay,
          );
          if (cancel != null) {
            cancelByButton.remove(slot);
            return cancel;
          }
        }
        return null;
      }

      primaryAction =
          _seerrCollectionRequestButton(context, l10n, autofocusPlay) ??
          requestSlot(false) ??
          requestSlot(true) ??
          cancelSlot();
      byButton.removeWhere(
        (button, _) =>
            !button.availableInSeerrOnly || button == DetailButton.seerrRequest,
      );
    } else {
      primaryAction = playButton;
    }

    final extrasButton = widget.onExtrasPressed != null
        ? _DetailActionButton(
            label: l10n.detailSectionExtras,
            icon: Icons.video_library_outlined,
            onPressed: widget.onExtrasPressed!,
          )
        : null;
    final collectionsButton = widget.onCollectionsPressed != null
        ? _DetailActionButton(
            label: widget.collectionsLabel ?? l10n.detailSectionCollections,
            icon: Icons.collections_bookmark_outlined,
            onPressed: widget.onCollectionsPressed!,
          )
        : null;

    var allButtons = <Widget>[
      ?primaryAction,
      ?extrasButton,
      ?collectionsButton,
      for (final button in _orderedButtons(prefs)) ...[
        ?byButton[button],
        ?cancelByButton[button],
      ],
    ];
    // What each button is, in the same order, so its focus node and element
    // follow it when the buttons before it come and go.
    final allIds = <Object>[
      if (primaryAction != null) 'primary',
      if (extrasButton != null) 'extras',
      if (collectionsButton != null) 'collections',
      for (final button in _orderedButtons(prefs)) ...[
        if (byButton[button] != null) button,
        if (cancelByButton[button] != null) ('cancel', button),
      ],
    ];

    if (AppColorScheme.accentTitles) {
      var neonSlot = 0;
      allButtons = allButtons.map((widget) {
        if (widget is! _DetailActionButton) {
          return widget;
        }
        final accentColor = neonSlot.isEven
            ? AppColorScheme.accent
            : AppColorScheme.accentSecondary;
        neonSlot += 1;
        return _DetailActionButton(
          label: widget.label,
          icon: widget.icon,
          iconBuilder: widget.iconBuilder,
          isPrimary: widget.isPrimary,
          onPressed: widget.onPressed,
          onLongPress: widget.onLongPress,
          onFocused: widget.onFocused,
          onArrowUp: widget.onArrowUp,
          onArrowDown: widget.onArrowDown,
          onArrowLeft: widget.onArrowLeft,
          onArrowRight: widget.onArrowRight,
          isActive: widget.isActive,
          activeColor: widget.activeColor,
          focusNode: widget.focusNode,
          autofocus: widget.autofocus,
          neonAccentColor: accentColor,
          suppressAutoScrollToTop: widget.suppressAutoScrollToTop,
        );
      }).toList();
    }

    if (widget.nouveauStyle) {
      final orderedSecondary = <(Object, _DetailActionButton)>[
        for (final detailButton in _orderedButtons(prefs)) ...[
          if (byButton[detailButton] case final btn?)
            if (_actionForOverflow(context, btn) case final action?)
              (detailButton, action),
          if (cancelByButton[detailButton] case final btn?)
            if (_actionForOverflow(context, btn) case final action?)
              (('cancel', detailButton), action),
        ],
      ];
      final secondaryNodes = [
        for (final (id, _) in orderedSecondary) _actionFocusNode(id),
      ];

      // A null primary only means there's nothing to play, and the secondary
      // actions still stand on their own. NouveauActionButtons shrinks itself
      // when every slot is empty.
      final primaryButton = primaryAction is _DetailActionButton
          ? primaryAction
          : null;

      final primaryFocusNode =
          widget.tvPlayFocusNode ?? _primaryFocusNode(0);

      final runtime = item.runtime;
      final playbackPosition =
          item.playbackPosition ?? Duration.zero;

      double? playbackProgress;
      String? remainingLabel;

      if (runtime != null &&
          runtime.inMilliseconds > 0 &&
          playbackPosition.inMilliseconds > 0 &&
          playbackPosition < runtime) {
        playbackProgress =
            (playbackPosition.inMilliseconds /
                runtime.inMilliseconds)
                .clamp(0.0, 1.0);

        final remaining = runtime - playbackPosition;

        final remainingMinutes =
        (remaining.inSeconds / 60).ceil();

        if (remainingMinutes >= 60) {
          final hours = remainingMinutes ~/ 60;
          final minutes = remainingMinutes % 60;

          final formatted = minutes > 0
              ? '${hours}h ${minutes}m'
              : '${hours}h';

          remainingLabel = l10n.timeRemaining(formatted);
        } else if (remainingMinutes > 0) {
          remainingLabel =
              l10n.timeRemaining('${remainingMinutes}m');
        }
      }

      final nouveauPrimaryAction = primaryButton == null
          ? null
          : _toNouveauAction(
              primaryButton,
              focusNode: primaryFocusNode,
              progress: playbackProgress,
              trailingLabel: remainingLabel,
              onArrowUp:
                  NavigationLayout.focusNavbarNotifier.value != null ||
                      widget.upTarget != null
                  ? _focusUpTarget
                  : null,
              onArrowDown: widget.downTarget != null
                  ? _focusDownTarget
                  : null,
              onArrowLeft: _focusSidebar,
              onArrowRight: secondaryNodes.isNotEmpty
                  ? () => secondaryNodes.first.requestFocus()
                  : widget.onArrowRightAtEnd,
            );

      final secondaryActions = orderedSecondary.asMap().entries.map((entry) {
        final index = entry.key;
        final (_, button) = entry.value;

        return _toNouveauAction(
          button,
          focusNode: secondaryNodes[index],
          onArrowUp:
              NavigationLayout.focusNavbarNotifier.value != null ||
                  widget.upTarget != null
              ? _focusUpTarget
              : null,
          onArrowDown: widget.downTarget != null
              ? _focusDownTarget
              : null,
          // With no primary button there's nothing to the left of the first
          // secondary, so fall back to the sidebar the primary would have used.
          onArrowLeft: index == 0
              ? (primaryButton == null
                    ? _focusSidebar
                    : () => primaryFocusNode.requestFocus())
              : () => secondaryNodes[index - 1].requestFocus(),
          onArrowRight: index == secondaryNodes.length - 1
              ? widget.onArrowRightAtEnd
              : () => secondaryNodes[index + 1].requestFocus(),
        );
      }).toList();

      final rowContent = NouveauActionButtons(
        primaryAction: nouveauPrimaryAction,
        secondaryActions: secondaryActions,
        maxVisibleButtons: prefs.get(UserPreferences.detailButtonsMaxVisible),
      );

      final downloads = seerrItemDownloads(viewModel);

      final withDownloads = downloads == null
          ? rowContent
          : Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          rowContent,
          SeerrItemDownloadBars(
            state: downloads,
          ),
        ],
      );

      return Focus(
        canRequestFocus: false,
        skipTraversal: true,
        child: _withLeavingSoonLabel(withDownloads, l10n, alignStart: true),
      );
    }

    final compact =
        (widget.modernStyle && _isCompact(context)) ||
        !_useDesktopDetailLayout(context);
    final desktopScale = _desktopUiScale();
    // Marquee's phone row is centered with a fixed gap (MarqueeMetrics.stripGap).
    final buttonSpacing = widget.marqueeStyle && compact
        ? 8.0
        : compact
        ? 4.0
        : 8.0 * desktopScale;
    final buttonRunSpacing = compact ? 10.0 : 12.0 * desktopScale;
    final stacked = _stackedLayout(context);
    final rowFit = _rowFit(context, stacked, hasPrimary: primaryAction != null);
    final maxVisible = _calculateMaxVisibleButtons(context, rowFit);
    // Only a full line of circles spreads to end flush with Play. A shorter
    // one keeps the usual gap rather than drifting apart.
    double circleSpacing(int circles) =>
        stacked != null && circles >= stacked.circles
        ? stacked.spacing
        : buttonSpacing;

    List<Widget> primaryButtons;
    List<Widget> extraButtons;
    bool needsOverflow;

    final bool isTvSeries = item.type == 'Series';
    final bool isTvSeason = item.type == 'Season';
    final bool isModernMobile = widget.modernStyle && _isCompact(context);
    final centersButtons = _centersButtons(context);
    final wrapCrossAlignment = centersButtons
        ? WrapCrossAlignment.center
        : WrapCrossAlignment.start;
    final storedLimit = prefs.get(UserPreferences.detailButtonsMaxVisible);
    final prefLimit = widget.capsAll && storedLimit == -1 ? 0 : storedLimit;
    final bool isTwoColumnLayout = usesTwoColumnLayout(
      itemType: item.type,
      isModernMobile: isModernMobile,
      overflowAsMenu: widget.overflowAsMenu,
      buttonLimit: prefLimit,
      userArranged: prefs.get(detailButtonLayout.orderPreference).isNotEmpty,
    );

    // The buttons only fold into More once they stop fitting on one line.
    // Measuring the worst case, where whichever button is focused has grown
    // to its widest, means focus can never push the end of the row past the
    // column and behind the Next Up card. Hosts that don't report a width
    // fall back to the count for this device.
    final rowBudget = widget.rowMaxWidth;
    final playLabel = allButtons
        .whereType<_DetailActionButton>()
        .where((button) => button.isPrimary)
        .map((button) => button.label)
        .firstOrNull;
    final fitsOneLine = prefLimit == -1
        ? true
        : (widget.modernStyle && rowBudget != null
            ? modernRowWorstWidth(
                    allButtons.length,
                    buttonSpacing,
                    _modernPlayFocusedWidth(playLabel),
                    scale: _modernButtonScale(context),
                  ) <=
                  rowBudget
            : allButtons.length <= maxVisible);

    if (isTwoColumnLayout && fitsOneLine) {
      primaryButtons = allButtons;
      extraButtons = const [];
      needsOverflow = false;
    } else if (isTwoColumnLayout) {
      final List<Widget> prim = [];
      final List<Widget> ext = [];
      for (final btn in allButtons) {
        if (btn is _DetailActionButton) {
          final isManagement = isTvSeries
              ? _isSeriesManagementButton(btn)
              : (isTvSeason
                    ? _isSeasonManagementButton(btn)
                    : _isManagementButton(btn));
          if (isManagement) {
            ext.add(btn);
          } else {
            prim.add(btn);
          }
        } else {
          prim.add(btn);
        }
      }
      // A row the host measured never wraps, so a button past what the line
      // holds would squeeze Play.
      primaryButtons = rowFit == null
          ? prim
          : prim.take(maxVisible - 1).toList();
      extraButtons = [...prim.skip(primaryButtons.length), ...ext];
      needsOverflow = extraButtons.isNotEmpty;
    } else {
      // On mobile the full-width primary sits on its own row, so it doesn't
      // occupy a slot in the secondary row: exclude it from the count and split.
      final split = countSplit(
        totalButtons: allButtons.length,
        maxVisible: maxVisible,
        isModernMobile: isModernMobile,
        overflowAsMenu: widget.overflowAsMenu,
        countCapped: prefLimit == -1
            ? false
            : (prefLimit > 0
                ? true
                : (compact ||
                    PlatformDetection.isTV ||
                    widget.maxVisibleButtonsOverride != null ||
                    rowFit != null)),
      );
      final int visibleCount = split.visibleCount;
      needsOverflow = split.needsOverflow;
      if (needsOverflow) {
        primaryButtons = allButtons.take(visibleCount).toList();
        extraButtons = allButtons.skip(visibleCount).toList();
      } else {
        primaryButtons = allButtons;
        extraButtons = const [];
      }
    }

    final idOf = Map<Widget, Object>.identity();
    for (var i = 0; i < allButtons.length; i++) {
      idOf[allButtons[i]] = allIds[i];
    }
    // Add to My Recordings lives in the More menu only, so the visible row
    // stays as it is even when a recording has few buttons.
    final claimIndex = allIds.indexOf(DetailButton.addToMyRecordings);
    if (claimIndex >= 0) {
      final claim = allButtons[claimIndex];
      if (primaryButtons.contains(claim)) {
        primaryButtons = [
          for (final button in primaryButtons)
            if (!identical(button, claim)) button,
        ];
        extraButtons = [...extraButtons, claim];
        needsOverflow = true;
      }
    }
    _rowPrimaryIds = [for (final button in primaryButtons) idOf[button]!];
    _rowExtraIds = [for (final button in extraButtons) idOf[button]!];
    _overflowButtons = const [];
    // The page's own nodes stay with their slot, so an action that moves into
    // or out of one changes node. Focus follows the action, not the node.
    final focused = FocusManager.instance.primaryFocus;
    final focusedAction = _nodeByAction.entries
        .where((entry) => identical(entry.value, focused))
        .firstOrNull
        ?.key;
    final nodeByAction = <Object, FocusNode>{};
    Widget keyed(Widget button, Widget wired, FocusNode node) {
      nodeByAction[idOf[button]!] = node;
      return KeyedSubtree(key: ValueKey(idOf[button]), child: wired);
    }

    final isRtl = Directionality.of(context) == TextDirection.rtl;

    final Widget rowContent;
    if (!needsOverflow) {
      final normalizedButtons = allButtons.asMap().entries.map((entry) {
        final index = entry.key;
        final button = entry.value;
        final existingUp = button is _DetailActionButton
            ? button.onArrowUp
            : null;
        final fNode = index == allButtons.length - 1
            ? (widget.actionRowRightFocusNode ?? _primaryNodePlain(index))
            : _primaryNodePlain(index);
        final wired = _wireButton(
          button,
          focusNode: fNode,
          onArrowUp:
              existingUp ??
              (NavigationLayout.focusNavbarNotifier.value != null ||
                      widget.upTarget != null
                  ? _focusUpTarget
                  : null),
          onArrowLeft: () {
            final step = isRtl ? 1 : -1;
            if (!_focusAdjacent(
              (i) => _primaryNodeAt(i, allButtons.length),
              index + step,
              step,
              allButtons.length,
            )) {
              _focusSidebar();
            }
          },
          onArrowDown: widget.downTarget != null ? _focusDownTarget : null,
          onArrowRight: () {
            if (index == 0 && _rightFromPlayLeavesRow) {
              widget.onArrowRightAtEnd!();
              return;
            }
            final step = isRtl ? -1 : 1;
            if (!_focusAdjacent(
              (i) => _primaryNodeAt(i, allButtons.length),
              index + step,
              step,
              allButtons.length,
            )) {
              (widget.onArrowRightAtEnd ?? () {})();
            }
          },
        );
        return keyed(button, wired, fNode);
      }).toList();
      final startsRow =
          widget.modernStyle &&
          !widget.centerRow &&
          !(widget.marqueeStyle && compact);
      final rowAlignment = startsRow
          ? AlignmentDirectional.centerStart
          : Alignment.center;
      // A row that scrolls sideways has no width for a full-width Play to fill,
      // so Play sits above it.
      final playAbove =
          prefLimit == -1 && widget.fullWidthPrimary && primaryAction != null;
      final row = prefLimit == -1
          ? _HorizontalActionRow(
              spacing: buttonSpacing,
              buttonWidth: compact ? 80.0 : 108.0 * desktopScale,
              alignment: rowAlignment,
              crossAxisAlignment: centersButtons
                  ? CrossAxisAlignment.center
                  : CrossAxisAlignment.start,
              children: normalizedButtons.sublist(playAbove ? 1 : 0),
            )
          : Align(
              alignment: rowAlignment,
              child: Wrap(
                spacing: circleSpacing(allButtons.length - 1),
                runSpacing: buttonRunSpacing,
                crossAxisAlignment: wrapCrossAlignment,
                alignment: startsRow
                    ? WrapAlignment.start
                    : WrapAlignment.center,
                children: normalizedButtons,
              ),
            );
      rowContent = playAbove
          ? Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                normalizedButtons.first,
                if (normalizedButtons.length > 1) ...[
                  SizedBox(height: buttonRunSpacing),
                  row,
                ],
              ],
            )
          : row;
    } else {
      final normalizedPrimaryButtons = primaryButtons.asMap().entries.map((
        entry,
      ) {
        final index = entry.key;
        final button = entry.value;
        final existingUp = button is _DetailActionButton
            ? button.onArrowUp
            : null;
        final fNode = _primaryNodePlain(index);
        final wired = _wireButton(
          button,
          focusNode: fNode,
          onFocused: () => widget.onFocusExtra?.call(false),
          onArrowUp:
              existingUp ??
              (NavigationLayout.focusNavbarNotifier.value != null ||
                      widget.upTarget != null
                  ? _focusUpTarget
                  : null),
          onArrowLeft: () {
            final step = isRtl ? 1 : -1;
            if (!_focusAdjacent(
              _primaryNodePlain,
              index + step,
              step,
              primaryButtons.length,
            )) {
              _focusSidebar();
            }
          },
          onArrowRight: () {
            if (index == 0 && _rightFromPlayLeavesRow) {
              widget.onArrowRightAtEnd!();
              return;
            }
            // Skip any unmounted slot (e.g. hidden delete-download) and fall
            // through to the More button so it's always reachable.
            final step = isRtl ? -1 : 1;
            if (!_focusAdjacent(
              _primaryNodePlain,
              index + step,
              step,
              primaryButtons.length,
            )) {
              (widget.actionRowRightFocusNode ?? _overflowMoreFocusNode)
                  .requestFocus();
            }
          },
          onArrowDown: _expanded
              ? () => _focusSecondRowButton(index, extraButtons.length)
              : (widget.downTarget != null ? _focusDownTarget : null),
        );
        return keyed(button, wired, fNode);
      }).toList();

      final normalizedExtraButtons = extraButtons.asMap().entries.map((entry) {
        final index = entry.key;
        final button = entry.value;
        final fNode = _extraFocusNode(index);
        final wired = _wireButton(
          button,
          focusNode: fNode,
          onFocused: () {
            _ensureOverflowButtonVisible(context);
            widget.onFocusExtra?.call(true);
          },
          onArrowUp: () {
            if (index == extraButtons.length - 1) {
              (widget.actionRowRightFocusNode ?? _overflowMoreFocusNode)
                  .requestFocus();
            } else {
              _focusFirstRowButton(index, primaryButtons.length);
            }
          },
          onArrowDown: widget.downTarget != null ? _focusDownTarget : null,
          onArrowLeft: () {
            final step = isRtl ? 1 : -1;
            if (!_focusAdjacent(
              _extraFocusNode,
              index + step,
              step,
              extraButtons.length,
            )) {
              _focusSidebar();
            }
          },
          onArrowRight: () {
            final step = isRtl ? -1 : 1;
            if (!_focusAdjacent(
              _extraFocusNode,
              index + step,
              step,
              extraButtons.length,
            )) {
              (widget.onArrowRightAtEnd ?? () {})();
            }
          },
          suppressAutoScrollToTop: true,
        );
        return keyed(button, wired, fNode);
      }).toList();

      _overflowButtons = extraButtons;
      final moreButton = _DetailActionButton(
        label: widget.overflowAsMenu
            ? l10n.spotlightMoreActions
            : (_expanded ? l10n.less : l10n.more),
        icon: widget.overflowAsMenu
            ? Icons.more_horiz
            : (_expanded ? Icons.expand_less : Icons.expand_more),
        focusNode: widget.actionRowRightFocusNode ?? _overflowMoreFocusNode,
        onFocused: () => widget.onFocusExtra?.call(false),
        onArrowUp:
            NavigationLayout.focusNavbarNotifier.value != null ||
                widget.upTarget != null
            ? _focusUpTarget
            : null,
        onArrowDown: _expanded && extraButtons.isNotEmpty
            ? () {
                _extraFocusNode(extraButtons.length - 1).requestFocus();
              }
            : (widget.downTarget != null ? _focusDownTarget : null),
        onArrowLeft: () {
          // Scan back from the last primary slot, skipping any unmounted button
          // (e.g. hidden delete-download) so More can always return to the row.
          _focusAdjacent(
            _primaryNodePlain,
            isRtl ? 0 : primaryButtons.length - 1,
            isRtl ? 1 : -1,
            primaryButtons.length,
          );
        },
        onArrowRight: widget.onArrowRightAtEnd ?? () {},
        onPressed: widget.overflowAsMenu
            ? () => unawaited(_showOverflowMenu(context, extraButtons))
            : () => setState(() => _expanded = !_expanded),
      );

      if (widget.modernStyle) {
        if (isTwoColumnLayout) {
          // Build a Row so the play pill (first button) can grow via Flexible
          // to fill available space, which keeps long labels from truncating.
          final pillButton = normalizedPrimaryButtons.isNotEmpty
              ? normalizedPrimaryButtons.first
              : null;
          final circleButtons = normalizedPrimaryButtons.skip(1).toList();

          Widget primaryRow = Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              if (pillButton != null)
                Flexible(fit: FlexFit.loose, child: pillButton),
              for (final btn in circleButtons) ...[
                SizedBox(width: buttonSpacing),
                btn,
              ],
              SizedBox(width: buttonSpacing),
              moreButton,
            ],
          );

          if (_expanded) {
            rowContent = Align(
              alignment: AlignmentDirectional.centerStart,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  primaryRow,
                  Padding(
                    padding: EdgeInsets.only(top: buttonRunSpacing),
                    child: Wrap(
                      spacing: buttonSpacing,
                      runSpacing: buttonRunSpacing,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      alignment: WrapAlignment.start,
                      children: normalizedExtraButtons,
                    ),
                  ),
                ],
              ),
            );
          } else {
            rowContent = Align(
              alignment: AlignmentDirectional.centerStart,
              child: primaryRow,
            );
          }
        } else {
          // Primary row keeps the More/Less button pinned at its end. The extra
          // buttons reveal in a second wrap below, so More/Less never moves.
          final rowCircles =
              primaryButtons.length + (primaryAction == null ? 1 : 0);
          rowContent = Align(
            alignment: widget.centerRow || (widget.marqueeStyle && compact)
                ? Alignment.center
                : AlignmentDirectional.centerStart,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Wrap(
                  spacing: circleSpacing(rowCircles),
                  runSpacing: buttonRunSpacing,
                  crossAxisAlignment: wrapCrossAlignment,
                  // On mobile the collapsed row is full (overflow is active), so
                  // justify the tiles edge to edge with the full-width Play pill
                  // above instead of piling leftover space on the right.
                  alignment: compact
                      ? WrapAlignment.spaceBetween
                      : WrapAlignment.start,
                  children: [...normalizedPrimaryButtons, moreButton],
                ),
                if (_expanded) ...[
                  SizedBox(height: buttonRunSpacing),
                  // Force full width so spaceBetween has room to justify. Unlike
                  // the collapsed row it has no full-width Play pill to stretch it.
                  SizedBox(
                    width: double.infinity,
                    child:
                        compact &&
                            widget.fullWidthPrimary &&
                            !widget.frosted &&
                            rowCircles > 0
                        // A Wrap would break the revealed tiles wherever they
                        // fit, not where the row above breaks. Lay them out in
                        // those columns, padding a short last line with blank
                        // tiles so spaceBetween can't spread it out.
                        ? LayoutBuilder(
                            builder: (context, constraints) {
                              final gap = circleSpacing(rowCircles);
                              final fit =
                                  ((constraints.maxWidth + gap) ~/
                                          (_kMobileActionTileWidth + gap))
                                      .clamp(1, rowCircles);
                              final count = normalizedExtraButtons.length;
                              return Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  for (
                                    var start = 0;
                                    start < count;
                                    start += fit
                                  )
                                    Padding(
                                      padding: EdgeInsets.only(
                                        top: start == 0 ? 0 : buttonRunSpacing,
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          for (
                                            var i = start;
                                            i < start + fit;
                                            i++
                                          )
                                            i < count
                                                ? normalizedExtraButtons[i]
                                                : const SizedBox(
                                                    width:
                                                        _kMobileActionTileWidth,
                                                  ),
                                        ],
                                      ),
                                    ),
                                ],
                              );
                            },
                          )
                        : Wrap(
                            spacing: circleSpacing(extraButtons.length),
                            runSpacing: buttonRunSpacing,
                            crossAxisAlignment: wrapCrossAlignment,
                            // Match the collapsed row: justify the revealed
                            // tiles edge to edge on mobile instead of piling
                            // space on the right.
                            alignment: compact
                                ? WrapAlignment.spaceBetween
                                : WrapAlignment.start,
                            children: normalizedExtraButtons,
                          ),
                  ),
                ],
              ],
            ),
          );
        }
      } else {
        final wrapAlignment = widget.modernStyle
            ? WrapAlignment.start
            : WrapAlignment.center;
        rowContent = Align(
          alignment: widget.modernStyle
              ? AlignmentDirectional.centerStart
              : Alignment.center,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: widget.modernStyle
                ? CrossAxisAlignment.start
                : CrossAxisAlignment.center,
            children: [
              Wrap(
                spacing: buttonSpacing,
                runSpacing: buttonRunSpacing,
                crossAxisAlignment: WrapCrossAlignment.start,
                alignment: wrapAlignment,
                children: [...normalizedPrimaryButtons, moreButton],
              ),
              if (_expanded) ...[
                SizedBox(height: buttonRunSpacing),
                Wrap(
                  spacing: buttonSpacing,
                  runSpacing: buttonRunSpacing,
                  crossAxisAlignment: WrapCrossAlignment.start,
                  alignment: wrapAlignment,
                  children: normalizedExtraButtons,
                ),
              ],
            ],
          ),
        );
      }
    }

    _nodeByAction = nodeByAction;
    final refocus = nodeByAction[focusedAction];
    if (refocus != null && !identical(refocus, focused)) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && refocus.context?.mounted == true) refocus.requestFocus();
      });
    }

    // Under the row rather than in it, so a bar never takes a focus slot. The
    // row is left exactly as it was when nothing is downloading, since a Column
    // around it would re-align it.
    // Frost, Premiere and Stage show their own.
    final downloads = widget.frosted || widget.omitDownloads
        ? null
        : seerrItemDownloads(viewModel);
    final withDownloads = downloads == null
        ? rowContent
        : Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              rowContent,
              // Space it off the buttons, or it reads as an underline.
              SizedBox(height: buttonRunSpacing),
              SeerrItemDownloadBars(state: downloads),
            ],
          );

    return Focus(
      canRequestFocus: false,
      skipTraversal: true,
      onFocusChange: (focused) {
        if (focused == _rowHasFocus) return;
        _rowHasFocus = focused;
        if (!focused) return;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!mounted) return;
          final scrollable = Scrollable.maybeOf(context);
          if (scrollable == null) return;
          final position = scrollable.position;
          if (position.pixels <= position.minScrollExtent) return;
          position.animateTo(
            position.minScrollExtent,
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOut,
          );
        });
      },
      child: _withLeavingSoonLabel(
        withDownloads,
        l10n,
        alignStart:
            widget.modernStyle &&
            !widget.centerRow &&
            !(widget.marqueeStyle && compact),
      ),
    );
  }

  String _formatResumePosition(Duration? position) {
    if (position == null) return '0:00';
    final h = position.inHours;
    final m = position.inMinutes.remainder(60);
    if (h > 0) return '${h}h ${m}m';
    return '${m}m';
  }

  Set<DetailAdminAction> _adminActionsFor(AggregatedItem item) =>
      detailAdminActions(
        isAdministrator:
            GetIt.instance<UserRepository>().currentUser?.isAdministrator ??
            false,
        isTV: PlatformDetection.isTV,
        itemType: item.type,
        canDelete: item.canDelete,
        adminPanel: adminServerSupported(),
      );

  void _afterIdentify(String? identified, AggregatedItem item) {
    if (identified == null || !mounted) return;
    if (identified == item.id) {
      viewModel.load();
    } else {
      // The match gave the item a new id, and the old one is gone.
      context.pushReplacement(
        Destinations.item(identified, serverId: item.serverId),
      );
    }
  }

  void _showAdminDialog(BuildContext context, AggregatedItem item) {
    final l10n = AppLocalizations.of(context);
    final actions = _adminActionsFor(item);
    showDialog(
      context: context,
      builder: (dialogCtx) {
        return AlertDialog(
          backgroundColor: const Color(0xFF1E1E24),
          title: Text(
            l10n.adminControls,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (actions.contains(DetailAdminAction.identify))
                Focus(
                  onKeyEvent: (_, event) {
                    if (isActivateKey(event)) {
                      Navigator.of(dialogCtx).pop();
                      IdentifyDialog.show(
                        context,
                        itemId: item.id,
                        itemType: item.type,
                        itemName: item.name,
                        itemYear: item.productionYear,
                      ).then((identified) => _afterIdentify(identified, item));
                      return KeyEventResult.handled;
                    }
                    return KeyEventResult.ignored;
                  },
                  child: Builder(
                    builder: (buttonCtx) {
                      final hasFocus = Focus.of(buttonCtx).hasFocus;
                      return InkWell(
                        onTap: () async {
                          Navigator.of(dialogCtx).pop();
                          final identified = await IdentifyDialog.show(
                            context,
                            itemId: item.id,
                            itemType: item.type,
                            itemName: item.name,
                            itemYear: item.productionYear,
                          );
                          _afterIdentify(identified, item);
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            vertical: 12,
                            horizontal: 16,
                          ),
                          decoration: BoxDecoration(
                            color: hasFocus
                                ? Colors.white12
                                : Colors.transparent,
                            borderRadius: AppRadius.circular(8),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.search, color: Colors.white70),
                              const SizedBox(width: 12),
                              Text(
                                l10n.adminMetadataIdentify,
                                style: const TextStyle(color: Colors.white),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              if (actions.contains(DetailAdminAction.editMetadata))
                Focus(
                  onKeyEvent: (_, event) {
                    if (isActivateKey(event)) {
                      Navigator.of(dialogCtx).pop();
                      context.push(Destinations.adminMetadata(item.id));
                      return KeyEventResult.handled;
                    }
                    return KeyEventResult.ignored;
                  },
                  child: Builder(
                    builder: (buttonCtx) {
                      final hasFocus = Focus.of(buttonCtx).hasFocus;
                      return InkWell(
                        onTap: () {
                          Navigator.of(dialogCtx).pop();
                          context.push(Destinations.adminMetadata(item.id));
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            vertical: 12,
                            horizontal: 16,
                          ),
                          decoration: BoxDecoration(
                            color: hasFocus
                                ? Colors.white12
                                : Colors.transparent,
                            borderRadius: AppRadius.circular(8),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.edit_note,
                                color: Colors.white70,
                              ),
                              const SizedBox(width: 12),
                              Text(
                                l10n.editMetadata,
                                style: const TextStyle(color: Colors.white),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              if (actions.contains(DetailAdminAction.changeArtwork))
                Focus(
                  onKeyEvent: (_, event) {
                    if (isActivateKey(event)) {
                      Navigator.of(dialogCtx).pop();
                      ChangeArtworkDialog.show(context, item: item).then((
                        changed,
                      ) {
                        if (changed == true) {
                          viewModel.load();
                        }
                      });
                      return KeyEventResult.handled;
                    }
                    return KeyEventResult.ignored;
                  },
                  child: Builder(
                    builder: (buttonCtx) {
                      final hasFocus = Focus.of(buttonCtx).hasFocus;
                      return InkWell(
                        onTap: () async {
                          Navigator.of(dialogCtx).pop();
                          final changed = await ChangeArtworkDialog.show(
                            context,
                            item: item,
                          );
                          if (changed == true) {
                            viewModel.load();
                          }
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            vertical: 12,
                            horizontal: 16,
                          ),
                          decoration: BoxDecoration(
                            color: hasFocus ? Colors.white12 : Colors.transparent,
                            borderRadius: AppRadius.circular(8),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.image, color: Colors.white70),
                              const SizedBox(width: 12),
                              Text(
                                l10n.changeArtwork,
                                style: const TextStyle(color: Colors.white),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              if (actions.contains(DetailAdminAction.delete))
                Focus(
                  onKeyEvent: (_, event) {
                    if (isActivateKey(event)) {
                      Navigator.of(dialogCtx).pop();
                      _confirmDeleteItem(context, item);
                      return KeyEventResult.handled;
                    }
                    return KeyEventResult.ignored;
                  },
                  child: Builder(
                    builder: (buttonCtx) {
                      final hasFocus = Focus.of(buttonCtx).hasFocus;
                      return InkWell(
                        onTap: () {
                          Navigator.of(dialogCtx).pop();
                          _confirmDeleteItem(context, item);
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            vertical: 12,
                            horizontal: 16,
                          ),
                          decoration: BoxDecoration(
                            color: hasFocus
                                ? Colors.white12
                                : Colors.transparent,
                            borderRadius: AppRadius.circular(8),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.delete_forever,
                                color: Colors.redAccent,
                              ),
                              const SizedBox(width: 12),
                              Text(
                                l10n.delete,
                                style: const TextStyle(color: Colors.redAccent),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _confirmDeleteItem(
    BuildContext context,
    AggregatedItem item,
  ) async {
    final l10n = AppLocalizations.of(context);
    final confirmed =
        await _confirmSharedRecordingDelete(context, item) ??
        (context.mounted
            ? await _showDeleteConfirmationDialog(
                context,
                title: l10n.deleteItem,
                message: l10n.deleteConfirmMessage(item.name),
              )
            : false);
    if (!confirmed) return;

    appRouter.go(Destinations.home);
    _deleteItemInBackground(viewModel, isPlaylist: false);
  }

  int? _activePlaybackAudioIndex() {
    final item = widget.viewModel.item;
    if (item == null) return null;
    final manager = GetIt.instance<PlaybackManager>();
    final queued = manager.queueService.currentItem;
    if (queued?.id != item.id) return null;
    return manager.audioStreamIndex;
  }

  int? _activePlaybackSubtitleIndex() {
    final item = widget.viewModel.item;
    if (item == null) return null;
    final manager = GetIt.instance<PlaybackManager>();
    final queued = manager.queueService.currentItem;
    if (queued?.id != item.id) return null;
    return manager.subtitleStreamIndex;
  }

  int? _effectiveAudioStreamIndex(
    List<Map<String, dynamic>> streams, {
    AggregatedItem? item,
  }) {
    final targetItem = item ?? widget.viewModel.item;
    final source = targetItem == null
        ? null
        : selectedMediaSourceForItem(targetItem, widget.selectedMediaSourceId);
    return highlightedAudioIndex(
      audioStreams: streams.where((s) => s['Type'] == 'Audio').toList(),
      seriesId: targetItem?.seriesId,
      originalLanguage: widget.viewModel.item?.originalLanguage,
      serverAudioIndex: source?['DefaultAudioStreamIndex'],
      selectedIndex: _selectedAudioIndex,
      activePlaybackIndex: _activePlaybackAudioIndex(),
    );
  }

  int? _effectiveSubtitleStreamIndex(
    List<Map<String, dynamic>> subtitleStreams,
    List<Map<String, dynamic>> audioStreams, {
    AggregatedItem? item,
  }) {
    final prefs = GetIt.instance<UserPreferences>();
    final audioStreamIndex = _effectiveAudioStreamIndex(
      audioStreams,
      item: item,
    );
    String? activeAudioLanguage;
    if (audioStreamIndex != null) {
      final activeAudioStream = audioStreams.firstWhere(
        (s) => s['Index'] == audioStreamIndex,
        orElse: () => <String, dynamic>{},
      );
      activeAudioLanguage = activeAudioStream['Language'] as String?;
    }

    // Only for the item on screen. Callers naming a different episode want it
    // resolved against that episode's own streams, where an index picked here
    // means nothing.
    if (item == null && _selectedSubtitleIndex != null) {
      return _selectedSubtitleIndex;
    }

    final targetItem = item ?? widget.viewModel.item;
    var preferredLanguage = prefs.get(UserPreferences.defaultSubtitleLanguage);
    var subtitleMode = prefs.get(UserPreferences.subtitleMode);

    if (targetItem != null) {
      final seriesId = targetItem.seriesId;
      if (seriesId != null && seriesId.isNotEmpty) {
        final seriesSubPref = prefs.getSeriesSubtitlePreference(seriesId);
        if (seriesSubPref.isNone) {
          return -1;
        } else if (seriesSubPref.isNotEmpty) {
          final matchedIndex = matchSeriesTrackIndex(
            streams: subtitleStreams,
            pref: seriesSubPref,
          );
          if (matchedIndex != null) return matchedIndex;
        }
      }
    }

    return computeEffectiveSubtitleIndex(
      subtitleStreams: subtitleStreams,
      selectedSubtitleIndex: _selectedSubtitleIndex,
      activePlaybackSubtitleIndex: _activePlaybackSubtitleIndex(),
      subtitleMode: subtitleMode,
      preferredLanguage: preferredLanguage,
      fallbackLanguage: prefs.get(UserPreferences.fallbackSubtitleLanguage),
      preferSdh: prefs.get(UserPreferences.preferSdhSubtitles),
      preferTextSubtitles: prefs.get(UserPreferences.preferTextSubtitles),
      preferExternalSubtitles:
          prefs.get(UserPreferences.preferExternalSubtitles),
      pgsDirectPlay: prefs.get(UserPreferences.pgsDirectPlay),
      assDirectPlay: prefs.get(UserPreferences.assDirectPlay),
      preferredAudioLanguage: prefs.get(UserPreferences.defaultAudioLanguage),
      activeAudioLanguage: activeAudioLanguage,
    );
  }

  bool _isInSyncPlayGroup() {
    try {
      return GetIt.instance<SyncPlayManager>().state.enabled;
    } catch (_) {
      return false;
    }
  }

  Future<bool> _shouldForceTranscodeForDolbyVision(
    BuildContext context,
    List<AggregatedItem> queue, {
    String? mediaSourceId,
  }) async {
    return shouldForceTranscodeForDolbyVisionQueue(
      context,
      queue,
      mediaSourceId: mediaSourceId ?? widget.selectedMediaSourceId,
    );
  }

  /// On Silo and Moonbase the host picks what a watch party watches, and
  /// anyone else can open a party by picking. A Jellyfin user who starts
  /// SyncPlay groups picks through SyncPlay instead.
  bool _canPickForWatchParty() {
    try {
      final party = GetIt.instance<SiloWatchPartyManager>();
      final moonbase =
          party.isMoonbase || (party.moonbaseAvailable && !startsSyncPlay());
      if (party.activeSiloClient == null && !moonbase) return false;
      return party.room?.isHost ?? true;
    } catch (_) {
      return false;
    }
  }

  Future<void> _pickForWatchParty(
    BuildContext context,
    AggregatedItem item,
  ) async {
    final party = GetIt.instance<SiloWatchPartyManager>();
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    final suggested = party.room?.isVoting == true && item.type == 'Movie';
    // A room plays files, so a series or season stands for its next episode.
    final episode = await _watchPartyEpisodeFor(item);
    if (!mounted) return;
    if (episode == null) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.noEpisodesLoaded)));
      return;
    }
    final picked = await party.pick(episode);
    if (!mounted) return;
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          !picked
              ? party.error ?? ''
              : suggested
              ? l10n.watchPartySuggested
              : l10n.watchPartyStaged,
        ),
      ),
    );
    if (picked) {
      unawaited(
        navigator.push(
          MaterialPageRoute<void>(builder: (_) => const SiloWatchPartyScreen()),
        ),
      );
    }
  }

  /// For a series, Next Up, else its first unwatched episode outside the
  /// specials. For a season, its first unwatched episode. Other items are
  /// themselves.
  Future<AggregatedItem?> _watchPartyEpisodeFor(AggregatedItem item) async {
    Future<List<AggregatedItem>?> load(
      String seriesId, {
      String? seasonId,
    }) async {
      try {
        final data = await _clientForItem(
          item,
        ).itemsApi.getEpisodes(seriesId, seasonId: seasonId);
        return _mapRawItemsForServer(data['Items'], item.serverId);
      } catch (_) {
        return null;
      }
    }

    final List<AggregatedItem>? episodes;
    switch (item.type) {
      case 'Series':
        if (viewModel.nextUp != null) return viewModel.nextUp;
        // Episodes with no season number aren't specials.
        episodes = (await load(
          item.id,
        ))?.where((e) => e.parentIndexNumber != 0).toList();
      case 'Season':
        // The page's own list may not have loaded yet.
        final seriesId = item.seriesId;
        episodes = viewModel.episodes.isNotEmpty || seriesId == null
            ? viewModel.episodes
            : await load(seriesId, seasonId: item.id);
      default:
        return item;
    }
    if (episodes == null) return null;
    final playable = episodes.where(isEligibleNextEpisodeCandidate);
    return playable.where((e) => !e.isPlayed).firstOrNull ??
        playable.firstOrNull;
  }

  void _watchWithGroup(BuildContext context, AggregatedItem item) {
    _play(context, item);
    final syncPlay = GetIt.instance<SyncPlayManager>();
    final l10n = AppLocalizations.of(context);
    final groupName =
        syncPlay.state.groupName ?? l10n.syncPlayGroupFallbackName;
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.syncPlaySyncingPlaybackToGroup(groupName))),
      );
    }
  }

  void _showAdvancedPlaybackMenu(
    BuildContext context,
    AggregatedItem item, {
    bool forceStartOver = false,
  }) async {
    // A long press can land after the page it came from has closed.
    if (!context.mounted) return;
    // Transcode overrides and the external player handoff shouldn't be a
    // long press away in Kids Mode. Gated here to cover every entry point.
    if (GetIt.instance<UserPreferences>().get(
      UserPreferences.kidsModeEnabled,
    )) {
      return;
    }
    final l10n = AppLocalizations.of(context);
    final resume =
        !forceStartOver && (item.playbackPosition?.inMilliseconds ?? 0) > 0;

    final canChangeArtwork =
        GetIt.instance<UserRepository>().currentUser?.isAdministrator ?? false;

    final options = [
      if (canChangeArtwork)
        _AdvancedPlaybackOption(
          label: l10n.changeArtwork,
          icon: Icons.image_outlined,
          onTap: () async {
            final changed = await ChangeArtworkDialog.show(context, item: item);
            if (changed == true) {
              viewModel.load();
            }
          },
        ),
      if (PlatformDetection.isAndroid &&
          GetIt.instance<UserPreferences>()
              .get(UserPreferences.externalPlayerComponentName)
              .trim()
              .isNotEmpty)
        _AdvancedPlaybackOption(
          label: l10n.advancedPlaybackOpenInExternalPlayer,
          icon: Icons.open_in_new,
          onTap: () {
            _play(context, item, resume: resume, openInExternalPlayer: true);
          },
        ),
      if (canPlayFromServer(item))
        _AdvancedPlaybackOption(
          label: l10n.playFromServer,
          icon: Icons.cloud_outlined,
          onTap: () {
            GetIt.instance<PlaybackManager>().streamFromServerOnce(item.id);
            _play(context, item, resume: resume);
          },
        ),
      _AdvancedPlaybackOption(
        label: l10n.advancedPlaybackTranscodeHigh,
        icon: Icons.high_quality,
        onTap: () {
          _play(
            context,
            item,
            resume: resume,
            forceMaxBitrateMbps: 4,
            forceTranscode: true,
          );
        },
      ),
      _AdvancedPlaybackOption(
        label: l10n.advancedPlaybackTranscodeMedium,
        icon: Icons.video_settings,
        onTap: () {
          _play(
            context,
            item,
            resume: resume,
            forceMaxBitrateMbps: 2,
            forceTranscode: true,
          );
        },
      ),
      _AdvancedPlaybackOption(
        label: l10n.advancedPlaybackTranscodeLow,
        icon: Icons.sd,
        onTap: () {
          _play(
            context,
            item,
            resume: resume,
            forceMaxBitrateMbps: 1,
            forceTranscode: true,
          );
        },
      ),
    ];

    var picked = false;
    await showFocusRestoringDialog<void>(
      context: context,
      useRootNavigator: false,
      builder: (dialogContext) => SimpleDialog(
        title: Text(l10n.advancedPlayback),
        // Lines the row icons up under the title.
        contentPadding: const EdgeInsets.fromLTRB(4, 12, 4, 16),
        children: options.asMap().entries.map((entry) {
          final i = entry.key;
          final option = entry.value;
          return MenuActionRow(
            icon: option.icon,
            label: option.label,
            autofocus: i == 0,
            onPressed: () {
              if (picked) return;
              picked = true;
              Navigator.of(dialogContext).pop();
              option.onTap();
            },
          );
        }).toList(),
      ),
    );
  }

  Future<void> _play(
    BuildContext context,
    AggregatedItem item, {
    bool resume = false,
    int? forceMaxBitrateMbps,
    bool forceTranscode = false,
    bool openInExternalPlayer = false,
  }) async {
    if (_playLaunchInFlight) return;
    _playLaunchInFlight = true;
    try {
      final manager = GetIt.instance<PlaybackManager>();
      manager.setBitrateOverride(forceMaxBitrateMbps);
      if (openInExternalPlayer) {
        manager.forceExternalPlayerOnce();
      }
      await _playInternal(
        context,
        item,
        resume: resume,
        forceTranscode: forceTranscode,
        useExternalPlayer:
            openInExternalPlayer ||
            (PlatformDetection.isTV &&
                ExternalPlayerPolicy.coversQueue([item])),
      );
    } finally {
      _playLaunchInFlight = false;
    }
  }

  Future<void> playItem(
      BuildContext context,
      AggregatedItem item, {
        bool resume = false,
      }) {
    return _play(
      context,
      item,
      resume: resume,
    );
  }

  void shuffleItem(BuildContext context, AggregatedItem item) =>
      _shuffle(context, item);

  void _shuffle(BuildContext context, AggregatedItem item) async {
    if (_playLaunchInFlight) return;
    _playLaunchInFlight = true;
    try {
      await _shuffleInternal(context, item);
    } finally {
      _playLaunchInFlight = false;
    }
  }

  bool _supportsShuffle(AggregatedItem item) {
    switch (item.type) {
      case 'Series':
        // The seasons can land after the buttons show, so the item's own
        // season count stands in until then.
        return viewModel.nextUp != null ||
            (viewModel.seasonsLoaded
                ? viewModel.seasons.isNotEmpty
                : (item.childCount ?? 0) > 0);
      case 'Season':
        return viewModel.episodes.length > 1;
      case 'BoxSet':
        return viewModel.collectionItems.length > 1 ||
            (item.rawData['ChildCount'] as num? ?? 0) > 1;
      case 'Folder':
      case 'CollectionFolder':
      case 'UserView':
        final childCount = item.rawData['ChildCount'];
        if (childCount is num) {
          return childCount > 1;
        }
        return true;
      case 'MusicArtist':
      case 'AlbumArtist':
        if (viewModel.tracks.isNotEmpty) return viewModel.tracks.length > 1;
        if (viewModel.albums.isNotEmpty) return true;
        final childCount =
            item.rawData['ChildCount'] ?? item.rawData['SongCount'];
        if (childCount is num) return childCount > 1;
        return true;
      case 'MusicAlbum':
      case 'Playlist':
        if (item.type == 'Playlist' && widget.playlistTracksOverride != null) {
          return widget.playlistTracksOverride!.length > 1;
        }
        final playlistTracks =
            widget.playlistTracksOverride ?? viewModel.tracks;
        if (playlistTracks.isNotEmpty) return playlistTracks.length > 1;
        final childCount =
            item.rawData['ChildCount'] ??
            item.rawData['SongCount'] ??
            item.rawData['RecursiveItemCount'];
        if (childCount is num) return childCount > 1;
        return true;
      default:
        return false;
    }
  }

  MediaServerClient _clientForItem(AggregatedItem item) =>
      GetIt.instance<MediaServerClientFactory>()
          .clientForServerOrActive(item.serverId);

  /// An artist's songs, or an author's audiobooks.
  Future<List<AggregatedItem>> _loadArtistTracks(AggregatedItem artist) async {
    final data = await _clientForItem(artist).itemsApi.getItems(
      artistIds: [artist.id],
      includeItemTypes: const ['Audio', 'AudioBook'],
      sortBy: 'Album,ParentIndexNumber,IndexNumber,SortName',
      recursive: true,
      fields: 'PrimaryImageAspectRatio,BasicSyncInfo',
    );
    return _mapRawItemsForServer(data['Items'], artist.serverId);
  }

  Future<AggregatedItem> _ensureHydrated(AggregatedItem target) async {
    if (target.mediaSources.isNotEmpty) {
      return target;
    }
    try {
      final client = _clientForItem(target);
      final fullData = await client.itemsApi.getItem(target.id);
      return AggregatedItem(
        id: target.id,
        serverId: target.serverId,
        rawData: Map<String, dynamic>.from(fullData),
      );
    } catch (_) {
      return target;
    }
  }

  /// Whether [item] could get prerolls. The server decides which libraries
  /// actually get them, so this only rules out what can't ever carry one.
  bool _mayHavePrerolls(AggregatedItem item) {
    if ((item.rawData['MediaType'] as String?) != 'Video' ||
        item.type == 'TvChannel' ||
        (item.rawData['Status'] as String?) == 'InProgress') {
      return false;
    }
    final prefs = GetIt.instance<UserPreferences>();
    if (!prefs.get(UserPreferences.cinemaModeEnabled)) return false;
    return item.type != 'Episode' ||
        prefs.get(UserPreferences.cinemaModeEpisodesEnabled);
  }

  static String _itemKey(AggregatedItem item) =>
      '${item.serverId}/${item.id}';

  /// Asks for the page item's prerolls as soon as it loads, so a Play press
  /// finds the answer waiting. The next play of that item takes it.
  void _maybeStartIntrosLookup() {
    final item = viewModel.item;
    if (item == null ||
        _earlyIntros?.key == _itemKey(item) ||
        !_mayHavePrerolls(item)) {
      return;
    }
    final intros = _clientForItem(item).itemsApi.getIntros(item.id);
    // A failure still reaches the play that awaits it, which then starts
    // without prerolls.
    intros.ignore();
    _earlyIntros = (key: _itemKey(item), intros: intros);
  }

  Future<List<AggregatedItem>> _prerollsForStart(
    AggregatedItem item,
    Duration startPosition, {
    required bool useExternalPlayer,
  }) async {
    if (useExternalPlayer ||
        startPosition > Duration.zero ||
        !_mayHavePrerolls(item)) {
      return const [];
    }

    try {
      final early = _earlyIntros;
      final Future<List<Map<String, dynamic>>> lookup;
      if (early != null && early.key == _itemKey(item)) {
        _earlyIntros = null;
        lookup = early.intros;
      } else {
        lookup = _clientForItem(item).itemsApi.getIntros(item.id);
      }
      final intros = await lookup;
      if (intros.isEmpty) {
        return const [];
      }

      final prerolls = <AggregatedItem>[];
      for (final raw in intros) {
        final id = raw['Id']?.toString();
        if (id == null || id.isEmpty) {
          continue;
        }
        final prerollRaw = Map<String, dynamic>.from(raw)
          ..['__moonfinIsPreroll'] = true;
        prerolls.add(
          AggregatedItem(id: id, serverId: item.serverId, rawData: prerollRaw),
        );
      }
      return prerolls;
    } catch (_) {
      return const [];
    }
  }

  /// The other files of a movie or episode split across several, like DVD1
  /// and DVD2, so they play on after it.
  Future<List<AggregatedItem>> _additionalPartsFor(
    AggregatedItem item,
    String? mediaSourceId,
  ) async {
    if (item.partCount < 2) return const [];
    // A picked alternate version has its own parts under its own id.
    final partsId = (mediaSourceId?.isNotEmpty ?? false)
        ? mediaSourceId!
        : item.id;
    try {
      final client = _clientForItem(item);
      final parts = await client.itemsApi.getAdditionalParts(partsId);
      return _mapRawItemsForServer(parts, item.serverId);
    } catch (_) {
      return const [];
    }
  }

  /// Starts [queue] with any [prerolls] playing ahead of [target] and its
  /// additional parts after it.
  ///
  /// The prerolls go in front of the target rather than in front of the queue,
  /// which can open on an earlier episode, so [startIndex] ends up pointing at
  /// the first preroll. The stream picks belong to the target, so when a
  /// preroll plays first they're held back instead of landing on the preroll.
  Future<void> _playQueueWithPrerolls(
    PlaybackManager manager, {
    PlaybackLaunchSession? launchSession,
    required List<AggregatedItem> queue,
    required List<AggregatedItem> prerolls,
    required AggregatedItem target,
    required Duration startPosition,
    required bool directAllowed,
    int startIndex = 0,
    int? audioStreamIndex,
    int? subtitleStreamIndex,
    String? mediaSourceId,
    bool audioSelectionExplicit = false,
    bool subtitleSelectionExplicit = false,
  }) async {
    final parts = await _additionalPartsFor(target, mediaSourceId);
    final withParts = queueWithAdditionalParts(
      queue,
      startIndex: startIndex,
      target: target,
      parts: parts,
    );
    if (!identical(withParts, queue)) {
      (startIndex, startPosition) = startInParts(
        startIndex: startIndex,
        startPosition: startPosition,
        firstFile: detailRuntimeForItem(
          target,
          selectedMediaSourceForItem(target, mediaSourceId),
        ),
        parts: parts,
      );
    }
    queue = withParts;
    final applyNow = prerolls.isEmpty;
    Future<void> playItems() => manager.playItems(
      applyNow
          ? queue
          : <AggregatedItem>[
              ...queue.take(startIndex),
              ...prerolls,
              ...queue.skip(startIndex),
            ],
      startIndex: startIndex,
      startPosition: startPosition,
      audioStreamIndex: applyNow ? audioStreamIndex : null,
      subtitleStreamIndex: applyNow ? subtitleStreamIndex : null,
      audioSelectionExplicit: applyNow && audioSelectionExplicit,
      subtitleSelectionExplicit: applyNow && subtitleSelectionExplicit,
      mediaSourceId: applyNow ? mediaSourceId : null,
      pinMediaSource: _isPickedVersion(widget.viewModel, mediaSourceId),
      enableDirectPlay: directAllowed,
      enableDirectStream: directAllowed,
    );
    final playItemsFuture = launchSession == null
        ? playItems()
        : launchSession.runIfActive(playItems);
    // playItems wipes any pending overrides as its first act, so the held back
    // picks have to land after the call and before the await.
    if (!applyNow &&
        (audioStreamIndex != null ||
            subtitleStreamIndex != null ||
            (mediaSourceId?.isNotEmpty ?? false))) {
      manager.setPendingItemOverrides(
        itemId: target.id,
        audioStreamIndex: audioStreamIndex,
        subtitleStreamIndex: subtitleStreamIndex,
        mediaSourceId: mediaSourceId,
        pinMediaSource: _isPickedVersion(widget.viewModel, mediaSourceId),
        audioSelectionExplicit: audioSelectionExplicit,
        subtitleSelectionExplicit: subtitleSelectionExplicit,
      );
    }
    await playItemsFuture;
  }

  Future<List<AggregatedItem>> _shuffleQueueForItem(AggregatedItem item) async {
    const shuffleQueueFields = 'Overview,RunTimeTicks,UserData';
    switch (item.type) {
      case 'Series':
        if (viewModel.episodes.length > 1) {
          return viewModel.episodes;
        }
        return _loadSeriesEpisodesForShuffle(item, fields: shuffleQueueFields);
      case 'Season':
        return viewModel.episodes;
      case 'BoxSet':
        if (viewModel.collectionItems.length > 1) {
          return viewModel.collectionItems;
        }
        return _loadFolderPlayableItemsForShuffle(
          item,
          fields: shuffleQueueFields,
        );
      case 'Folder':
      case 'CollectionFolder':
      case 'UserView':
        return _loadFolderPlayableItemsForShuffle(
          item,
          fields: shuffleQueueFields,
        );
      case 'MusicArtist':
      case 'AlbumArtist':
        if (viewModel.tracks.isNotEmpty) {
          return viewModel.tracks;
        }
        return _loadArtistTracks(item);
      case 'MusicAlbum':
        if (viewModel.tracks.isNotEmpty) {
          return viewModel.tracks;
        }
        final client = _clientForItem(item);
        final data = await client.itemsApi.getItems(
          parentId: item.id,
          includeItemTypes: const ['Audio'],
          sortBy: 'ParentIndexNumber,IndexNumber,SortName',
          fields: 'PrimaryImageAspectRatio,BasicSyncInfo',
        );
        return _mapRawItemsForServer(data['Items'], item.serverId);
      case 'Playlist':
        if (widget.playlistTracksOverride != null) {
          return widget.playlistTracksOverride!;
        }
        if (viewModel.tracks.isNotEmpty) {
          return viewModel.tracks;
        }
        final client = _clientForItem(item);
        final data = await client.itemsApi.getPlaylistItems(item.id);
        return _mapRawItemsForServer(data['Items'], item.serverId);
      default:
        return const [];
    }
  }

  Future<List<AggregatedItem>> _loadSeriesEpisodesForShuffle(
    AggregatedItem item, {
    required String fields,
  }) async {
    final client = _clientForItem(item);
    try {
      final data = await client.itemsApi.getEpisodes(item.id, fields: fields);
      return _mapRawItemsForServer(data['Items'], item.serverId);
    } catch (_) {
      return const [];
    }
  }

  Future<List<AggregatedItem>> _loadFolderPlayableItemsForShuffle(
    AggregatedItem item, {
    required String fields,
  }) async {
    final client = _clientForItem(item);
    try {
      final isBoxSet = item.type == 'BoxSet';
      final data = await client.itemsApi.getItems(
        parentId: item.id,
        recursive: true,
        includeItemTypes: const ['Episode', 'Movie', 'Video', 'Audio'],
        sortBy: isBoxSet ? 'PremiereDate,ProductionYear,SortName' : 'SortName',
        sortOrder: isBoxSet ? 'Ascending' : null,
        fields: fields,
      );
      return _mapRawItemsForServer(data['Items'], item.serverId);
    } catch (_) {
      return const [];
    }
  }

  List<AggregatedItem> _mapRawItemsForServer(
    dynamic rawItems,
    String serverId,
  ) {
    final items =
        (rawItems as List?)
            ?.whereType<Map>()
            .map((raw) => raw.cast<String, dynamic>())
            .toList() ??
        const <Map<String, dynamic>>[];
    return items
        .where((raw) {
          final id = raw['Id']?.toString();
          return id != null && id.isNotEmpty;
        })
        .map(
          (raw) => AggregatedItem(
            id: raw['Id']?.toString() ?? '',
            serverId: serverId,
            rawData: raw,
          ),
        )
        .toList();
  }

  /// The playable season list that actually holds [target], as the season pages
  /// display it.
  ///
  /// A special is filed under Specials but shown inside a regular season once
  /// the library inlines it, and nothing on the item says which season claimed
  /// it. So for a special, ask about the seasons of its neighbors in aired
  /// order. The one that lists it is the one to queue. Regular episodes take
  /// the first candidate, their own season, on the first request.
  Future<List<AggregatedItem>> _seasonQueueContaining(
    MediaServerClient client, {
    required String seriesId,
    required String serverId,
    required AggregatedItem target,
    required List<AggregatedItem> airedEpisodes,
    required String fields,
  }) async {
    final candidates = <String>[];
    void addCandidate(String? seasonId) {
      if (seasonId == null || seasonId.isEmpty) return;
      if (candidates.contains(seasonId)) return;
      candidates.add(seasonId);
    }

    if (isSpecialEpisode(target)) {
      final at = airedEpisodes.indexWhere((e) => e.id == target.id);
      if (at >= 0) {
        // Airs-before is the common case, so the season that follows leads.
        for (var i = at + 1; i < airedEpisodes.length; i++) {
          if (isSpecialEpisode(airedEpisodes[i])) continue;
          addCandidate(airedEpisodes[i].seasonId);
          break;
        }
        for (var i = at - 1; i >= 0; i--) {
          if (isSpecialEpisode(airedEpisodes[i])) continue;
          addCandidate(airedEpisodes[i].seasonId);
          break;
        }
      }
    }
    addCandidate(target.seasonId);

    for (final seasonId in candidates) {
      try {
        final seasonData = await client.itemsApi.getEpisodes(
          seriesId,
          seasonId: seasonId,
          fields: fields,
        );
        final seasonEpisodes = _mapRawItemsForServer(
          seasonData['Items'],
          serverId,
        );
        if (!seasonEpisodes.any((e) => e.id == target.id)) continue;
        final playable = seasonEpisodes
            .where(isEligibleNextEpisodeCandidate)
            .toList();
        if (playable.isNotEmpty) return playable;
      } catch (_) {}
    }
    return const <AggregatedItem>[];
  }

  Future<List<AggregatedItem>> _truncateQueueIfImmediateNextUnplayable(
    List<AggregatedItem> queue, {
    required int startIndex,
  }) async {
    if (startIndex < 0 || startIndex >= queue.length - 1) {
      return queue;
    }

    // Queues arrive without MediaSources and a missing key reads as playable,
    // so hydrate the next item first or a broken episode passes the check and
    // fails once the current one ends.
    final nextIndex = startIndex + 1;
    final immediateNext = await _ensureHydrated(queue[nextIndex]);
    queue[nextIndex] = immediateNext;
    if (isEligibleNextEpisodeCandidate(immediateNext)) {
      return queue;
    }

    return queue.sublist(0, nextIndex);
  }

  /// Hydrates the episode about to play while the one after it is checked,
  /// since neither waits on the other. The page's own item already carries
  /// MediaSources, so it's reused instead of fetched again.
  Future<(AggregatedItem, List<AggregatedItem>)> _hydrateEpisodeQueue(
    List<AggregatedItem> queue,
    int index, {
    AggregatedItem? pageItem,
  }) async {
    final queued = queue[index];
    final hydrated =
        pageItem != null &&
            queued.id == pageItem.id &&
            pageItem.mediaSources.isNotEmpty
        ? Future.value(pageItem)
        : _ensureHydrated(queued);
    final truncated = _truncateQueueIfImmediateNextUnplayable(
      queue,
      startIndex: index,
    );
    final selected = await hydrated;
    queue[index] = selected;
    final result = await truncated;
    // A shortened queue is a copy that may predate the swap above.
    result[index] = selected;
    return (selected, result);
  }

  /// Starts what only needs the page's own item before the player screen is
  /// pushed, so it overlaps building that screen: the preroll lookup, and
  /// Media3's download of the file's startup bytes. Items without their own
  /// media, like a series or a playlist, play something else and are skipped.
  Future<List<AggregatedItem>>? _startEarlyPlaybackWork(
    AggregatedItem item, {
    required Duration startPosition,
    required bool useExternalPlayer,
    required bool forceTranscode,
  }) {
    if (item.rawData['MediaType'] != 'Video' || item.mediaSources.isEmpty) {
      return null;
    }
    if (!useExternalPlayer && !forceTranscode) _prefetchStartupBytes(item);
    return _prerollsForStart(
      item,
      startPosition,
      useExternalPlayer: useExternalPlayer,
    );
  }

  /// Once the page has been open a moment, fetches just its file's header and
  /// index, a few megabytes at most, so a later Play finds them on disk. A page
  /// left right away fetches nothing.
  void _maybeScheduleIndexPrefetch() {
    final item = viewModel.item;
    if (item == null ||
        _indexPrefetchKey == _itemKey(item) ||
        item.rawData['MediaType'] != 'Video' ||
        item.mediaSources.isEmpty ||
        (PlatformDetection.isTV && ExternalPlayerPolicy.coversQueue([item]))) {
      return;
    }
    _indexPrefetchKey = _itemKey(item);
    _indexPrefetchTimer?.cancel();
    _indexPrefetchTimer = Timer(_indexPrefetchDelay, () {
      if (!mounted || RouteListener.routeOf(context)?.isCurrent == false) {
        return;
      }
      _prefetchStartupBytes(item, indexOnly: true);
    });
  }

  void _prefetchStartupBytes(AggregatedItem item, {bool indexOnly = false}) {
    if (!PlatformDetection.isAndroid) return;
    final prefs = GetIt.instance<UserPreferences>();
    if (prefs.get(UserPreferences.playbackEnginePreference) !=
        PlaybackEnginePreference.media3) {
      return;
    }
    final source = selectedMediaSourceForItem(
      item,
      widget.selectedMediaSourceId,
    );
    final sourceId = source?['Id']?.toString();
    if (source == null ||
        sourceId == null ||
        source['Protocol'] != 'File' ||
        source['IsRemote'] == true) {
      return;
    }
    final client = _clientForItem(item);
    final token = client.accessToken;
    final type = client.serverType;
    if (token == null ||
        (type != ServerType.jellyfin && type != ServerType.emby)) {
      return;
    }
    final url = client.playbackApi.getStreamUrl(
      item.id,
      mediaSourceId: sourceId,
    );
    final separator = url.contains('?') ? '&' : '?';
    Media3PlayerBackend.prefetchStartup(
      url:
          '$url$separator${type.tokenQueryParam}='
          '${Uri.encodeQueryComponent(token)}',
      bitrate: (source['Bitrate'] as num?)?.toInt(),
      indexOnly: indexOnly,
    );
  }

  Future<bool> _pushPlayerRouteWhileStartingPlayback(
    BuildContext context, {
    required String destination,
    required PlaybackStarter startPlayback,
    bool reloadOnReturn = true,
  }) async {
    if (!context.mounted) return false;
    final manager = GetIt.instance<PlaybackManager>();
    final started = await launchPlayerWhilePreparing(
      context,
      manager: manager,
      destination: destination,
      startPlayback: startPlayback,
    );
    if (!started || !context.mounted) return false;

    _syncAudioSelectionFromActivePlayback();
    _syncSubtitleSelectionFromActivePlayback();

    final lastPlayed = manager.lastPlayedItem;
    if (lastPlayed is AggregatedItem) {
      final lastPlayedType = lastPlayed.type?.toLowerCase();
      final currentType = viewModel.item?.type?.toLowerCase();

      if (currentType == 'episode' &&
          lastPlayedType == 'episode' &&
          lastPlayed.id != widget.itemId) {
        if (context.mounted) {
          // An inlined special owns the Specials season while being listed in
          // the one on screen, so membership of the loaded list, not the
          // season id, decides whether playback left the season.
          final browsedSeasonId = viewModel.effectiveSeasonId;
          final stayedInSeason =
              viewModel.episodes.any((e) => e.id == lastPlayed.id) ||
              lastPlayed.seasonId == browsedSeasonId;
          // A special's own season is Specials, which is never the season the
          // viewer was moved into. Rebuilding the stack under it would drop
          // them into Specials instead.
          if (!stayedInSeason &&
              !isSpecialEpisode(lastPlayed) &&
              lastPlayed.seasonId != null &&
              lastPlayed.seasonId!.isNotEmpty) {
            final router = GoRouter.of(context);
            router.pushReplacement(
              Destinations.item(
                lastPlayed.seasonId!,
                serverId: lastPlayed.serverId,
              ),
            );
            WidgetsBinding.instance.addPostFrameCallback((_) {
              router.push(
                Destinations.item(lastPlayed.id, serverId: lastPlayed.serverId),
              );
            });
          } else {
            context.pushReplacement(
              Destinations.item(
                lastPlayed.id,
                serverId: lastPlayed.serverId,
                seasonContext: seasonContextParam(
                  contextSeasonId: browsedSeasonId,
                  episodeSeasonId: lastPlayed.seasonId,
                ),
              ),
            );
          }
        }
        return true;
      } else if (currentType == 'season' &&
          lastPlayedType == 'episode' &&
          lastPlayed.seasonId != null &&
          lastPlayed.seasonId!.isNotEmpty &&
          lastPlayed.seasonId != widget.itemId &&
          // A special inlined into this season is displayed here, so finishing
          // on one must not bounce the viewer over to the Specials season.
          !viewModel.episodes.any((e) => e.id == lastPlayed.id)) {
        if (context.mounted) {
          context.pushReplacement(
            Destinations.item(
              lastPlayed.seasonId!,
              serverId: lastPlayed.serverId,
            ),
          );
        }
        return true;
      }
    }

    if (reloadOnReturn) {
      viewModel.load();
    }
    return true;
  }

  /// Puts [queue] in playlist order. Items the playlist doesn't list go last,
  /// in the order they arrived.
  static void _sortQueueByFlattenedIds(
    List<AggregatedItem> queue,
    List<String>? flattenedIds,
  ) {
    if (flattenedIds == null || flattenedIds.isEmpty || queue.length < 2) return;
    final idOrder = {
      for (var i = 0; i < flattenedIds.length; i++) flattenedIds[i]: i,
    };
    final originalIndices = {
      for (var i = 0; i < queue.length; i++) queue[i].id: i,
    };
    queue.sort((a, b) {
      final aRank = idOrder[a.id];
      final bRank = idOrder[b.id];
      if (aRank != null && bRank != null) {
        return aRank.compareTo(bRank);
      }
      if (aRank != null) return -1;
      if (bRank != null) return 1;
      final aOrig = originalIndices[a.id] ?? 0;
      final bOrig = originalIndices[b.id] ?? 0;
      return aOrig.compareTo(bOrig);
    });
  }

  /// Resolves where a mixed video queue should start playing. Resumes an item
  /// left partway through, otherwise the first unwatched one, and the top when
  /// everything is watched or nothing has been started. With [resumeRewatch], a
  /// watched queue with an item being rewatched resumes that item.
  static (int, Duration) _resolveQueueResumeStart(
    List<AggregatedItem> items, {
    bool resumeRewatch = false,
  }) {
    final allWatched = items.every((e) => e.isPlayed);
    final allUnwatched = items.every(
      (e) =>
          !e.isPlayed &&
          (e.playbackPosition == null || e.playbackPosition == Duration.zero),
    );
    final rewatch = allWatched && resumeRewatch ? latestRewatch(items) : null;
    if (rewatch != null) {
      return (items.indexOf(rewatch), rewatch.playbackPosition!);
    }
    if (allWatched || allUnwatched) return (0, Duration.zero);

    final resumeIndex = items.indexWhere(
      (e) =>
          !e.isPlayed &&
          e.playbackPosition != null &&
          e.playbackPosition! > Duration.zero,
    );
    if (resumeIndex >= 0) {
      return (
        resumeIndex,
        items[resumeIndex].playbackPosition ?? Duration.zero,
      );
    }

    final nextUnwatchedIndex = items.indexWhere((e) => !e.isPlayed);
    return (nextUnwatchedIndex >= 0 ? nextUnwatchedIndex : 0, Duration.zero);
  }

  Future<void> _playInternal(
    BuildContext context,
    AggregatedItem item, {
    bool resume = false,
    bool forceTranscode = false,
    bool useExternalPlayer = false,
  }) async {
    final manager = GetIt.instance<PlaybackManager>();
    final mediaStreams = _mediaStreamsForCurrentSelection(item);
    final audioStreams = mediaStreams
        .where((s) => s['Type'] == 'Audio')
        .toList();
    final subtitleStreams = mediaStreams
        .where((s) => s['Type'] == 'Subtitle')
        .toList();
    final audioStreamIndex = _effectiveAudioStreamIndex(
      audioStreams,
      item: item,
    );
    final subtitleStreamIndex = _effectiveSubtitleStreamIndex(
      subtitleStreams,
      audioStreams,
      item: item,
    );

    if (item.type == 'Photo') {
      await context.push(Destinations.photo(item.id));
      return;
    }

    if (Destinations.isLiveTvChannelType(item.type)) {
      final timerId = (item.rawData['CurrentProgram'] as Map?)?['TimerId'];
      if (timerId != null &&
          await offerRecordingFromStart(context, timerId: timerId.toString()) !=
              false) {
        return;
      }
      if (!context.mounted) return;
      await context.push(Destinations.liveTvChannel(item.id));
      return;
    }

    if (_isReadableBookItem(item)) {
      if (PlatformDetection.isAppleTV) {
        await showBookReadingUnavailableDialog(context);
        return;
      }
      final extension = BookReaderService.detectExtension(item);
      if (extension != null &&
          !BookReaderService.isSupportedExtension(extension)) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                AppLocalizations.of(context).unsupportedBookFormat(extension),
              ),
            ),
          );
        }
        return;
      }

      await context.push(Destinations.book(item.id, serverId: item.serverId));
      viewModel.load();
      return;
    }

    final mediaType = item.rawData['MediaType'] as String?;
    // Route by what the queue will contain, not just the tapped item: artists
    // are containers whose Type isn't 'Audio' and whose MediaType is null,
    // but their play queue is all tracks. Without them here the queue opened
    // in the video player, which formats disc/track as "S1:E2".
    final isAudio =
        item.type == 'Audio' ||
        item.type == 'MusicAlbum' ||
        item.type == 'AudioBook' ||
        item.type == 'MusicArtist' ||
        item.type == 'AlbumArtist' ||
        mediaType == 'Audio';

    final earlyStart = resume
        ? (item.playbackPosition ?? Duration.zero)
        : Duration.zero;
    final earlyPrerolls = isAudio
        ? null
        : _startEarlyPlaybackWork(
            item,
            startPosition: earlyStart,
            useExternalPlayer: useExternalPlayer,
            forceTranscode: forceTranscode,
          );
    Future<List<AggregatedItem>> prerollsFor(
      AggregatedItem target,
      Duration startPosition,
    ) =>
        earlyPrerolls != null &&
            target.id == item.id &&
            startPosition == earlyStart
        ? earlyPrerolls
        : _prerollsForStart(
            target,
            startPosition,
            useExternalPlayer: useExternalPlayer,
          );

    PlaybackLaunchSession? launchSession;
    Future<bool> preparePlayback() => _runWithDolbyVisionStartupFallbackPrompt(
      context,
      manager,
      () async {
        switch (item.type) {
          case 'Series':
            const episodeQueueFields = 'Overview,RunTimeTicks,UserData';

            final client = _clientForItem(item);
            final ws = watchStateOf(item);
            final isFullyWatched = ws.isFullyWatched;
            final isFullyUnwatched = ws.isFullyUnwatched;

            // An unwatched Next Up is the episode to play. The whole series
            // list is only needed to find a special's season, so skip it.
            final shownNextUp = viewModel.nextUp;
            final knownNextUp =
                !isFullyWatched &&
                    !isFullyUnwatched &&
                    shownNextUp != null &&
                    !shownNextUp.isPlayed &&
                    !isSpecialEpisode(shownNextUp)
                ? shownNextUp
                : null;
            final allEpisodes = knownNextUp != null
                ? <AggregatedItem>[]
                : _mapRawItemsForServer(
                    (await client.itemsApi.getEpisodes(
                      item.id,
                      fields: episodeQueueFields,
                    ))['Items'],
                    item.serverId,
                  ).where(isEligibleNextEpisodeCandidate).toList();

            if (knownNextUp == null && allEpisodes.isEmpty) {
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      AppLocalizations.of(context).noEpisodesLoaded,
                    ),
                  ),
                );
              }
              throw PlaybackStartupRecoveryAbortedException();
            }

            // Resuming a watched run carries on with an episode being
            // rewatched instead of starting over.
            final rewatch = isFullyWatched && resume
                ? latestRewatch(allEpisodes)
                : null;
            AggregatedItem targetEpisode;
            if (knownNextUp != null) {
              targetEpisode = knownNextUp;
            } else if (rewatch != null) {
              targetEpisode = rewatch;
            } else if (isFullyWatched || isFullyUnwatched) {
              targetEpisode = allEpisodes.firstWhere(
                (e) => e.parentIndexNumber == 1 && e.indexNumber == 1,
                orElse: () => allEpisodes.first,
              );
            } else {
              // Next Up arrives on its own future, so fall back to whatever is part
              // way through. First unwatched can sit behind the user, since a
              // skipped episode or a special counts as unwatched. A Next Up
              // marked played is stale until its refetch lands, so go on from
              // the first unwatched episode after it.
              final shownNextUp = viewModel.nextUp;
              var nextUp = shownNextUp;
              if (shownNextUp != null && shownNextUp.isPlayed) {
                final at = allEpisodes.indexWhere(
                  (e) => e.id == shownNextUp.id,
                );
                nextUp = at < 0
                    ? null
                    : allEpisodes
                          .skip(at + 1)
                          .where((e) => !e.isPlayed)
                          .firstOrNull;
              }
              targetEpisode =
                  nextUp ??
                  allEpisodes.firstWhere(
                    (e) => !e.isPlayed && (e.playedPercentage ?? 0) > 0,
                    orElse: () => allEpisodes.firstWhere(
                      (e) => !e.isPlayed,
                      orElse: () => allEpisodes.first,
                    ),
                  );
            }

            final playableSeasonEpisodes = await _seasonQueueContaining(
              client,
              seriesId: item.id,
              serverId: item.serverId,
              target: targetEpisode,
              airedEpisodes: allEpisodes,
              fields: episodeQueueFields,
            );
            final queueEpisodes = playableSeasonEpisodes.isNotEmpty
                ? playableSeasonEpisodes
                : <AggregatedItem>[targetEpisode];

            final startIndex = queueEpisodes.indexWhere(
              (e) => e.id == targetEpisode.id,
            );
            final idx = startIndex >= 0 ? startIndex : 0;
            final (selectedEpisode, seriesQueue) =
                await _hydrateEpisodeQueue(queueEpisodes, idx);
            final startPosition =
                resume && (rewatch != null || !isFullyWatched)
                ? (selectedEpisode.playbackPosition ?? Duration.zero)
                : Duration.zero;

            ensureLaunchStillWanted(launchSession);
            final prerolls = await _prerollsForStart(
              selectedEpisode,
              startPosition,
              useExternalPlayer: useExternalPlayer,
            );
            ensureLaunchStillWanted(launchSession);
            final dvForceTranscode =
                context.mounted &&
                await _shouldForceTranscodeForDolbyVision(context, [
                  selectedEpisode,
                ]);
            final directAllowed = !dvForceTranscode && !forceTranscode;

            final epMediaStreams = _mediaStreamsForCurrentSelection(
              selectedEpisode,
            );
            final epAudioStreams = epMediaStreams
                .where((s) => s['Type'] == 'Audio')
                .toList();
            final epSubtitleStreams = epMediaStreams
                .where((s) => s['Type'] == 'Subtitle')
                .toList();
            final epAudioStreamIndex = _effectiveAudioStreamIndex(
              epAudioStreams,
              item: selectedEpisode,
            );
            final epSubtitleStreamIndex = _effectiveSubtitleStreamIndex(
              epSubtitleStreams,
              epAudioStreams,
              item: selectedEpisode,
            );

            await _playQueueWithPrerolls(
              manager,
              launchSession: launchSession,
              queue: seriesQueue,
              prerolls: prerolls,
              target: selectedEpisode,
              startIndex: idx,
              startPosition: startPosition,
              audioStreamIndex: epAudioStreamIndex,
              subtitleStreamIndex: epSubtitleStreamIndex,
              directAllowed: directAllowed,
            );

          case 'Season':
            final episodes = viewModel.episodes
                .where(isEligibleNextEpisodeCandidate)
                .toList();
            if (episodes.isEmpty) {
              throw PlaybackStartupRecoveryAbortedException();
            }
            final startIndex = resume
                ? episodes.indexWhere(
                    (e) => (e.playedPercentage ?? 0) > 0 && !e.isPlayed,
                  )
                : episodes.indexWhere((e) => !e.isPlayed);
            final idx = startIndex >= 0 ? startIndex : 0;
            final (selectedEpisode, seasonQueue) =
                await _hydrateEpisodeQueue(episodes, idx);
            ensureLaunchStillWanted(launchSession);
            final startPosition = resume
                ? (selectedEpisode.playbackPosition ?? Duration.zero)
                : Duration.zero;
            ensureLaunchStillWanted(launchSession);
            final prerolls = await _prerollsForStart(
              selectedEpisode,
              startPosition,
              useExternalPlayer: useExternalPlayer,
            );
            ensureLaunchStillWanted(launchSession);
            final dvForceTranscode =
                context.mounted &&
                await _shouldForceTranscodeForDolbyVision(context, [
                  selectedEpisode,
                ]);
            final directAllowed = !dvForceTranscode && !forceTranscode;

            final epMediaStreams = _mediaStreamsForCurrentSelection(
              selectedEpisode,
            );
            final epAudioStreams = epMediaStreams
                .where((s) => s['Type'] == 'Audio')
                .toList();
            final epSubtitleStreams = epMediaStreams
                .where((s) => s['Type'] == 'Subtitle')
                .toList();
            final epAudioStreamIndex = _effectiveAudioStreamIndex(
              epAudioStreams,
              item: selectedEpisode,
            );
            final epSubtitleStreamIndex = _effectiveSubtitleStreamIndex(
              epSubtitleStreams,
              epAudioStreams,
              item: selectedEpisode,
            );

            await _playQueueWithPrerolls(
              manager,
              launchSession: launchSession,
              queue: seasonQueue,
              prerolls: prerolls,
              target: selectedEpisode,
              startIndex: idx,
              startPosition: startPosition,
              audioStreamIndex: epAudioStreamIndex,
              subtitleStreamIndex: epSubtitleStreamIndex,
              directAllowed: directAllowed,
            );

          case 'Episode':
            var episodes = viewModel.episodes;
            if (episodes.isEmpty || !episodes.any((e) => e.id == item.id)) {
              final seriesId = item.seriesId;
              // Matches the list on screen, which for an inlined special is the
              // season being browsed rather than Specials.
              final seasonId = viewModel.effectiveSeasonId ?? item.seasonId;
              if (seriesId != null && seriesId.isNotEmpty) {
                try {
                  const episodeQueueFields = 'Overview,RunTimeTicks,UserData';
                  final client = _clientForItem(item);
                  final data = await client.itemsApi.getEpisodes(
                    seriesId,
                    seasonId: seasonId,
                    fields: episodeQueueFields,
                  );
                  episodes = _mapRawItemsForServer(
                    data['Items'],
                    item.serverId,
                  );
                } catch (_) {}
              }
            }
            ensureLaunchStillWanted(launchSession);

            if (episodes.length > 1) {
              final playableEpisodes = episodes
                  .where(
                    (e) => e.id == item.id || isEligibleNextEpisodeCandidate(e),
                  )
                  .toList();
              final startIndex = playableEpisodes.indexWhere(
                (e) => e.id == item.id,
              );
              final idx = startIndex >= 0 ? startIndex : 0;
              final (selectedEpisode, episodeQueue) =
                  await _hydrateEpisodeQueue(
                    playableEpisodes,
                    idx,
                    pageItem: item,
                  );
              ensureLaunchStillWanted(launchSession);

              // Fallback to the master item's position context if it's the target episode
              final startPosition = resume
                  ? ((selectedEpisode.id == item.id
                            ? item.playbackPosition
                            : selectedEpisode.playbackPosition) ??
                        Duration.zero)
                  : Duration.zero;

              final prerolls = await prerollsFor(
                selectedEpisode,
                startPosition,
              );
              ensureLaunchStillWanted(launchSession);

              final dvForceTranscode =
                  context.mounted &&
                  await _shouldForceTranscodeForDolbyVision(context, [
                    selectedEpisode,
                  ], mediaSourceId: widget.selectedMediaSourceId);
              final directAllowed = !dvForceTranscode && !forceTranscode;
              await _playQueueWithPrerolls(
                manager,
                launchSession: launchSession,
                queue: episodeQueue,
                prerolls: prerolls,
                target: selectedEpisode,
                startIndex: idx,
                startPosition: startPosition,
                audioStreamIndex: audioStreamIndex,
                subtitleStreamIndex: subtitleStreamIndex,
                mediaSourceId: widget.selectedMediaSourceId,
                audioSelectionExplicit: viewModel.selectedAudioIndex != null,
                subtitleSelectionExplicit:
                    viewModel.selectedSubtitleIndex != null,
                directAllowed: directAllowed,
              );
              break;
            }
            continue defaultCase;

          case 'Movie':
          case 'Video':
            if (viewModel.item?.type == 'BoxSet') {
              final playableQueue = await _loadFolderPlayableItemsForShuffle(
                viewModel.item!,
                fields: 'Overview,RunTimeTicks,UserData',
              );
              if (playableQueue.isNotEmpty) {
                _sortQueueByFlattenedIds(playableQueue, viewModel.flattenedIds);
                final startIndex = playableQueue.indexWhere(
                  (e) => e.id == item.id,
                );
                if (startIndex >= 0) {
                  ensureLaunchStillWanted(launchSession);
                  var targetItem = playableQueue[startIndex];
                  targetItem = await _ensureHydrated(targetItem);
                  playableQueue[startIndex] = targetItem;
                  ensureLaunchStillWanted(launchSession);

                  final startPosition = resume
                      ? (targetItem.playbackPosition ??
                            item.playbackPosition ??
                            Duration.zero)
                      : Duration.zero;
                  final prerolls = await _prerollsForStart(
                    targetItem,
                    startPosition,
                    useExternalPlayer: useExternalPlayer,
                  );
                  ensureLaunchStillWanted(launchSession);

                  final selectedMediaSourceId = widget.selectedMediaSourceId;
                  final dvForceTranscode =
                      !isAudio &&
                      context.mounted &&
                      await _shouldForceTranscodeForDolbyVision(context, [
                        targetItem,
                      ], mediaSourceId: selectedMediaSourceId);
                  final directAllowed = !dvForceTranscode && !forceTranscode;

                  final epMediaStreams =
                      _mediaStreamsForCurrentSelection(targetItem);
                  final epAudioStreams = epMediaStreams
                      .where((s) => s['Type'] == 'Audio')
                      .toList();
                  final epSubtitleStreams = epMediaStreams
                      .where((s) => s['Type'] == 'Subtitle')
                      .toList();
                  final epAudioStreamIndex = _effectiveAudioStreamIndex(
                    epAudioStreams,
                    item: targetItem,
                  );
                  final epSubtitleStreamIndex = _effectiveSubtitleStreamIndex(
                    epSubtitleStreams,
                    epAudioStreams,
                    item: targetItem,
                  );

                  await _playQueueWithPrerolls(
                    manager,
                    launchSession: launchSession,
                    queue: playableQueue,
                    prerolls: prerolls,
                    target: targetItem,
                    startIndex: startIndex,
                    startPosition: startPosition,
                    audioStreamIndex: epAudioStreamIndex,
                    subtitleStreamIndex: epSubtitleStreamIndex,
                    mediaSourceId: selectedMediaSourceId,
                    audioSelectionExplicit:
                        viewModel.selectedAudioIndex != null,
                    subtitleSelectionExplicit:
                        viewModel.selectedSubtitleIndex != null,
                    directAllowed: directAllowed,
                  );
                  break;
                }
              }
            }
            continue defaultCase;

          case 'BoxSet':
            final playableQueue = await _loadFolderPlayableItemsForShuffle(
              item,
              fields: 'Overview,RunTimeTicks,UserData',
            );
            if (playableQueue.isEmpty) {
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      AppLocalizations.of(context).noEpisodesLoaded,
                    ),
                  ),
                );
              }
              throw PlaybackStartupRecoveryAbortedException();
            }

            _sortQueueByFlattenedIds(playableQueue, viewModel.flattenedIds);

            final (startIndex, startPosition) = _resolveQueueResumeStart(
              playableQueue,
              resumeRewatch: resume,
            );

            ensureLaunchStillWanted(launchSession);
            var targetItem = playableQueue[startIndex];
            targetItem = await _ensureHydrated(targetItem);
            playableQueue[startIndex] = targetItem;
            ensureLaunchStillWanted(launchSession);

            final dvForceTranscode =
                context.mounted &&
                await _shouldForceTranscodeForDolbyVision(context, [
                  targetItem,
                ]);
            final directAllowed = !dvForceTranscode && !forceTranscode;

            final epMediaStreams = _mediaStreamsForCurrentSelection(targetItem);
            final epAudioStreams = epMediaStreams
                .where((s) => s['Type'] == 'Audio')
                .toList();
            final epSubtitleStreams = epMediaStreams
                .where((s) => s['Type'] == 'Subtitle')
                .toList();
            final epAudioStreamIndex = _effectiveAudioStreamIndex(
              epAudioStreams,
              item: targetItem,
            );
            final epSubtitleStreamIndex = _effectiveSubtitleStreamIndex(
              epSubtitleStreams,
              epAudioStreams,
              item: targetItem,
            );

            await runPlaybackStart(
              launchSession,
              () => manager.playItems(
                playableQueue,
                startIndex: startIndex,
                startPosition: startPosition,
                audioStreamIndex: epAudioStreamIndex,
                subtitleStreamIndex: epSubtitleStreamIndex,
                audioSelectionExplicit: false,
                subtitleSelectionExplicit: false,
                enableDirectPlay: directAllowed,
                enableDirectStream: directAllowed,
              ),
            );
            break;

          case 'MusicArtist':
            final tracks = await _loadArtistTracks(item);
            if (tracks.isEmpty) {
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(AppLocalizations.of(context).noItemsFound),
                  ),
                );
              }
              throw PlaybackStartupRecoveryAbortedException();
            }
            await runPlaybackStart(
              launchSession,
              () => manager.playItems(tracks),
            );
            break;

          case 'MusicAlbum':
            var tracks = viewModel.tracks;
            if (tracks.isEmpty) {
              final client = _clientForItem(item);
              final data = await client.itemsApi.getItems(
                parentId: item.id,
                includeItemTypes: const ['Audio'],
                sortBy: 'ParentIndexNumber,IndexNumber,SortName',
                fields:
                    'PrimaryImageAspectRatio,BasicSyncInfo,UserData,RunTimeTicks',
              );
              tracks = _mapRawItemsForServer(data['Items'], item.serverId);
            }
            if (tracks.isEmpty) {
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(AppLocalizations.of(context).noItemsFound),
                  ),
                );
              }
              throw PlaybackStartupRecoveryAbortedException();
            }
            int albumStartIndex = 0;
            if (resume) {
              final resumeIdx = tracks.indexWhere(
                (e) =>
                    !e.isPlayed &&
                    ((e.playbackPosition?.inMilliseconds ?? 0) > 0 ||
                        (e.playedPercentage ?? 0) > 0),
              );
              if (resumeIdx >= 0) {
                albumStartIndex = resumeIdx;
              }
            }
            // Music remembers which track was playing but starts it from the
            // beginning, matching standard music player behavior.
            await runPlaybackStart(
              launchSession,
              () => manager.playItems(tracks, startIndex: albumStartIndex),
            );
            break;

          case 'Playlist':
            var tracks = widget.playlistTracksOverride ?? viewModel.tracks;
            if (tracks.isEmpty && widget.playlistTracksOverride == null) {
              final client = _clientForItem(item);
              final data = await client.itemsApi.getPlaylistItems(item.id);
              tracks = _mapRawItemsForServer(data['Items'], item.serverId);
            }
            if (tracks.isEmpty) {
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(AppLocalizations.of(context).noItemsFound),
                  ),
                );
              }
              throw PlaybackStartupRecoveryAbortedException();
            }
            ensureLaunchStillWanted(launchSession);

            // Start at the first unwatched item, or resume the one left partway
            // through, instead of always restarting from the top.
            final (startIndex, startPosition) = _resolveQueueResumeStart(
              tracks,
            );

            // Playlists can contain video, so honor the Dolby Vision
            // force-transcode check before allowing direct play/stream.
            final dvForceTranscode =
                context.mounted &&
                await _shouldForceTranscodeForDolbyVision(context, tracks);
            final directAllowed = !dvForceTranscode && !forceTranscode;
            await runPlaybackStart(
              launchSession,
              () => manager.playItems(
                tracks,
                startIndex: startIndex,
                startPosition: startPosition,
                enableDirectPlay: directAllowed,
                enableDirectStream: directAllowed,
              ),
            );
            break;

          case 'AudioBook':
            final client = _clientForItem(item);
            const audioChildFields =
                'BasicSyncInfo,PrimaryImageAspectRatio,RunTimeTicks,MediaSources,MediaSourceCount,MediaType,IndexNumber,ParentIndexNumber,Artists,AlbumArtist,Genres,Chapters,UserData';
            bool isAudioChild(dynamic e) {
              final childType = e is Map ? e['Type']?.toString() : null;
              return childType == 'Audio' || childType == 'AudioBook';
            }

            // A container audiobook lists its chapters as child items, so only
            // a folder is worth asking about. A ParentId query against a leaf
            // times the server out, and where it answers it ignores the filter
            // and hands back the top level libraries, which the check drops.
            if (item.isFolder) {
              final data = await client.itemsApi.getItems(
                parentId: item.id,
                includeItemTypes: const ['Audio', 'AudioBook'],
                sortBy: 'ParentIndexNumber,IndexNumber,SortName',
                fields: audioChildFields,
              );
              final rawChildren = (data['Items'] as List?) ?? const [];
              final childItems = rawChildren.where(isAudioChild).toList();
              if (childItems.isNotEmpty) {
                final children = _mapRawItemsForServer(childItems, item.serverId);
                int startIndex = 0;
                Duration startPos = Duration.zero;
                if (resume) {
                  final resumeIdx = children.indexWhere(
                    (e) =>
                        !e.isPlayed &&
                        ((e.playbackPosition?.inMilliseconds ?? 0) > 0 ||
                            (e.playedPercentage ?? 0) > 0),
                  );
                  if (resumeIdx >= 0) {
                    startIndex = resumeIdx;
                    startPos =
                        children[resumeIdx].playbackPosition ?? Duration.zero;
                  } else {
                    final nextUnplayed = children.indexWhere((e) => !e.isPlayed);
                    if (nextUnplayed >= 0) {
                      startIndex = nextUnplayed;
                    }
                  }
                }
                await runPlaybackStart(
                  launchSession,
                  () => manager.playItems(
                    children,
                    startIndex: startIndex,
                    startPosition: startPos,
                  ),
                );
                break;
              }
            }

            // Leaf audiobook: enqueue the sibling chapters from the parent
            // folder so the book plays through, starting at this file.
            final parentId = item.rawData['ParentId']?.toString();
            if (parentId != null && parentId.isNotEmpty) {
              final siblingsRaw = await audiobookSiblingsRaw(
                client.itemsApi,
                parentId,
                fields: audioChildFields,
              );
              final siblings = _mapRawItemsForServer(
                siblingsRaw.where(isAudioChild).toList(),
                item.serverId,
              );
              final startIndex = siblings.indexWhere((t) => t.id == item.id);
              if (siblings.isNotEmpty && startIndex >= 0) {
                final targetSibling = siblings[startIndex];
                final startPos = resume
                    ? (targetSibling.playbackPosition ??
                          item.playbackPosition ??
                          Duration.zero)
                    : Duration.zero;
                await runPlaybackStart(
                  launchSession,
                  () => manager.playItems(
                    siblings,
                    startIndex: startIndex,
                    startPosition: startPos,
                  ),
                );
                break;
              }
            }

            continue defaultCase;

          defaultCase:
          default:
            final startPosition = resume
                ? (item.playbackPosition ?? Duration.zero)
                : Duration.zero;
            final prerolls = await prerollsFor(item, startPosition);
            ensureLaunchStillWanted(launchSession);
            final selectedMediaSourceId = widget.selectedMediaSourceId;
            final dvForceTranscode =
                !isAudio &&
                context.mounted &&
                await _shouldForceTranscodeForDolbyVision(context, [
                  item,
                ], mediaSourceId: selectedMediaSourceId);
            final directAllowed = !dvForceTranscode && !forceTranscode;
            await _playQueueWithPrerolls(
              manager,
              launchSession: launchSession,
              queue: <AggregatedItem>[item],
              prerolls: prerolls,
              target: item,
              startPosition: startPosition,
              audioStreamIndex: audioStreamIndex,
              subtitleStreamIndex: subtitleStreamIndex,
              mediaSourceId: selectedMediaSourceId,
              audioSelectionExplicit: viewModel.selectedAudioIndex != null,
              subtitleSelectionExplicit:
                  viewModel.selectedSubtitleIndex != null,
              directAllowed: directAllowed,
            );
        }
      },
    );

    await _pushPlayerRouteWhileStartingPlayback(
      context,
      destination: isAudio
          ? Destinations.audioPlayer
          : Destinations.videoPlayer,
      startPlayback: (session) {
        launchSession = session;
        return preparePlayback();
      },
    );
  }

  /// The first items of the server's own shuffle of [item], or null when
  /// its server doesn't shuffle it (or starting one failed).
  Future<List<AggregatedItem>?> _serverShuffleQueue(AggregatedItem item) async {
    try {
      return await ServerShuffleQueue.instance.start(
        _clientForItem(item),
        item,
      );
    } catch (_) {
      return null;
    }
  }

  Future<void> _shuffleInternal(
    BuildContext context,
    AggregatedItem item,
  ) async {
    final manager = GetIt.instance<PlaybackManager>();
    Future<({List<AggregatedItem> queue, bool isAudio, bool forceTranscode})?>
    prepareQueue(PlaybackLaunchSession? session) async {
      // With a player route already up, the session is the lifecycle: the
      // rotation the player forces on a phone unmounts this context while
      // the start is still wanted. Without one the context is all there is.
      bool launchGone() =>
          session == null ? !context.mounted : !session.isActive;
      // A server that shuffles itself (Silo) hands out the order. Otherwise
      // every item is loaded and shuffled here.
      final serverShuffled = await _serverShuffleQueue(item);
      if (launchGone()) return null;
      final List<AggregatedItem> shuffled;
      if (serverShuffled != null && serverShuffled.isNotEmpty) {
        shuffled = List<AggregatedItem>.from(serverShuffled);
      } else {
        final queue = await _shuffleQueueForItem(item);
        final playableQueue = queue
            .where((e) => isEligibleNextEpisodeCandidate(e) || e.id == item.id)
            .toList();
        if (playableQueue.isEmpty || launchGone()) return null;
        shuffled = List<AggregatedItem>.from(playableQueue)..shuffle();
      }
      shuffled[0] = await _ensureHydrated(shuffled.first);
      if (launchGone()) return null;
      final isAudio = shuffled.every((queuedItem) {
        final mediaType = queuedItem.rawData['MediaType'] as String?;
        return queuedItem.type == 'Audio' || mediaType == 'Audio';
      });
      final forceTranscode =
          !isAudio &&
          context.mounted &&
          await _shouldForceTranscodeForDolbyVision(context, [shuffled.first]);
      if (launchGone()) return null;
      return (
        queue: shuffled,
        isAudio: isAudio,
        forceTranscode: forceTranscode,
      );
    }

    Future<bool> startPlayback(
      PlaybackLaunchSession? launchSession,
      ({List<AggregatedItem> queue, bool isAudio, bool forceTranscode})
      prepared,
    ) => _runWithDolbyVisionStartupFallbackPrompt(
      context,
      manager,
      () => runPlaybackStart(
        launchSession,
        () => manager.playItems(
          prepared.queue,
          enableDirectPlay: !prepared.forceTranscode,
          enableDirectStream: !prepared.forceTranscode,
        ),
      ),
    );

    final canOpenVideoBeforeQueueWork = switch (item.type) {
      'Series' || 'Season' || 'BoxSet' => true,
      _ => false,
    };
    if (canOpenVideoBeforeQueueWork) {
      await _pushPlayerRouteWhileStartingPlayback(
        context,
        destination: Destinations.videoPlayer,
        startPlayback: (launchSession) async {
          final prepared = await prepareQueue(launchSession);
          if (prepared == null) return false;
          return startPlayback(launchSession, prepared);
        },
      );
      return;
    }

    final prepared = await prepareQueue(null);
    if (prepared == null || !context.mounted) return;

    await _pushPlayerRouteWhileStartingPlayback(
      context,
      destination: prepared.isAudio
          ? Destinations.audioPlayer
          : Destinations.videoPlayer,
      startPlayback: (launchSession) => startPlayback(launchSession, prepared),
    );
  }

  Future<void> _castToDevice(BuildContext context, AggregatedItem item) async {
    // A series, season or box set carries no media sources of its own, and
    // asking the server for PlaybackInfo on one fails with a 500. Cast
    // whatever the play button would play instead.
    if (item.mediaSources.isEmpty) {
      final nextUp = widget.viewModel.nextUp;
      if (nextUp == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(AppLocalizations.of(context).failedToLoad)),
        );
        return;
      }
      // Next Up comes without its streams, so they're loaded first, as Play
      // does. Without them the tracks are unknown, which isn't the same as
      // subtitles off.
      final episode = await _ensureHydrated(nextUp);
      if (!context.mounted) return;
      await showRemotePlayToSessionDialog(
        context,
        episode.mediaSources.isEmpty
            ? PlaybackSelection.serverDefaults(
                item: episode,
                startPositionTicks: episode.playbackPositionTicks,
              )
            : _castSelection(
                episode,
                mediaSourceId: null,
                pinMediaSource: false,
                omitDefaultAudio: true,
              ),
      );
      return;
    }

    await showRemotePlayToSessionDialog(
      context,
      _castSelection(
        item,
        mediaSourceId: widget.selectedMediaSourceId,
        pinMediaSource: _isPickedVersion(
          widget.viewModel,
          widget.selectedMediaSourceId,
        ),
      ),
    );
  }

  /// [item] from its resume point, with the tracks Play would pick.
  /// [omitDefaultAudio] leaves out the audio the file plays anyway, since
  /// sending it as a pick makes some receivers transcode.
  PlaybackSelection _castSelection(
    AggregatedItem item, {
    required String? mediaSourceId,
    required bool pinMediaSource,
    bool omitDefaultAudio = false,
  }) {
    final mediaStreams = _mediaStreamsForCurrentSelection(item);
    final audioStreams = mediaStreams
        .where((s) => s['Type'] == 'Audio')
        .toList();
    final subtitleStreams = mediaStreams
        .where((s) => s['Type'] == 'Subtitle')
        .toList();
    var audioStreamIndex = _effectiveAudioStreamIndex(
      audioStreams,
      item: item,
    );
    if (omitDefaultAudio &&
        audioStreamIndex == fileDefaultAudioIndex(audioStreams)) {
      audioStreamIndex = null;
    }
    return PlaybackSelection(
      item: item,
      startPositionTicks: item.playbackPositionTicks,
      mediaSourceId: mediaSourceId,
      pinMediaSource: pinMediaSource,
      audioStreamIndex: audioStreamIndex,
      subtitleStreamIndex: _effectiveSubtitleStreamIndex(
        subtitleStreams,
        audioStreams,
        item: item,
      ),
    );
  }

  List<Map<String, dynamic>> _mediaStreamsForCurrentSelection(
    AggregatedItem item,
  ) {
    final selectedSource = selectedMediaSourceForItem(
      item,
      widget.selectedMediaSourceId,
    );
    return mediaStreamsForItem(item, selectedSource);
  }

  List<AggregatedItem> _localTrailersFromFeatures(
    List<AggregatedItem> features,
  ) => features
      .where((feature) => isTrailerFeature(feature) && feature.id.isNotEmpty)
      .toList(growable: false);

  List<AggregatedItem> _preferredLocalTrailerFirst(
    List<AggregatedItem> candidates,
  ) {
    final preferred = _preferredLocalTrailer(candidates);
    if (preferred == null) return candidates;
    return [preferred, ...candidates.where((c) => !identical(c, preferred))];
  }

  AggregatedItem? _preferredLocalTrailer(List<AggregatedItem> candidates) {
    if (candidates.isEmpty) {
      return null;
    }

    final preferred = GetIt.instance<UserPreferences>()
        .get(UserPreferences.defaultAudioLanguage)
        .trim();
    if (preferred.isEmpty) {
      return candidates.first;
    }

    final preferredNormalized = normalizeLanguage(preferred);
    if (preferredNormalized.isEmpty) {
      return candidates.first;
    }
    final preferredIso3 = toIso3Language(preferredNormalized);

    for (final candidate in candidates) {
      if (_trailerHasPreferredAudio(
        candidate,
        preferredNormalized,
        preferredIso3,
      )) {
        return candidate;
      }
    }

    return candidates.first;
  }

  bool _trailerHasPreferredAudio(
    AggregatedItem trailer,
    String preferredNormalized,
    String preferredIso3,
  ) {
    final audioStreams = _audioStreamsForTrailer(trailer);
    return audioStreams.any(
      (stream) => languageMatchesPreferred(
        (stream['Language'] as String?)?.trim(),
        preferredNormalized,
        preferredIso3,
      ),
    );
  }

  List<Map<String, dynamic>> _audioStreamsForTrailer(AggregatedItem trailer) {
    final List<Map<String, dynamic>> audio = <Map<String, dynamic>>[];

    for (final stream in trailer.mediaStreams) {
      if (stream['Type'] == 'Audio') {
        audio.add(stream);
      }
    }

    for (final source in trailer.mediaSources) {
      final streams =
          (source['MediaStreams'] as List?)?.whereType<Map>() ?? const <Map>[];
      for (final stream in streams) {
        final casted = stream.cast<String, dynamic>();
        if (casted['Type'] == 'Audio') {
          audio.add(casted);
        }
      }
    }

    return audio;
  }

  Future<List<AggregatedItem>> _loadLocalTrailersOnDemand(
    AggregatedItem item,
  ) async {
    final client = _clientForItem(item);
    final candidates = <AggregatedItem>[];
    try {
      final trailers = await client.itemsApi.getLocalTrailers(item.id);
      for (final raw in trailers) {
        final id = raw['Id']?.toString();
        if (id == null || id.isEmpty) {
          continue;
        }
        candidates.add(
          AggregatedItem(id: id, serverId: item.serverId, rawData: raw),
        );
      }
    } catch (_) {}
    return candidates;
  }

  String? _localTrailerImageUrl(AggregatedItem trailer, AggregatedItem item) {
    final imageApi = viewModel.imageApi;
    if (trailer.primaryImageTag case final tag?) {
      return imageApi.getPrimaryImageUrl(trailer.id, maxWidth: 320, tag: tag);
    }
    if (item.backdropImageTags.isEmpty) return null;
    return imageApi.getBackdropImageUrl(
      item.id,
      maxWidth: 320,
      tag: item.backdropImageTags.first,
    );
  }

  Future<void> _playTrailer(BuildContext context, AggregatedItem item) async {
    var locals = _localTrailersFromFeatures(viewModel.features);
    if (locals.isEmpty) locals = await _loadLocalTrailersOnDemand(item);
    final choices = trailerChoicesFor(
      locals: _preferredLocalTrailerFirst(locals),
      remoteTrailers: item.remoteTrailers,
      localImageUrl: (trailer) => _localTrailerImageUrl(trailer, item),
    );
    if (choices.isEmpty && viewModel.searchesYouTubeForTrailer) {
      final url = await YouTubeStreamResolver.searchTrailer(
        item.name,
        year: item.productionYear,
      );
      if (url != null) choices.add(TrailerChoice.remote(url, null));
    }
    if (!context.mounted) return;

    if (choices.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context).noPlayableTrailerFound),
        ),
      );
      return;
    }
    final choice = choices.length == 1
        ? choices.single
        : await TrailerPicker.show(
            context,
            itemName: item.name,
            choices: choices,
          );
    if (choice == null || !context.mounted) return;
    await _playTrailerChoice(context, choice);
  }

  Future<void> _playSeerrTrailer(
    BuildContext context,
    String itemName,
    List<SeerrVideo> videos,
    SeerrVideo best,
  ) async {
    final choices = seerrTrailerChoices(videos);
    if (choices.length < 2) return openSeerrTrailer(context, best);
    final choice = await TrailerPicker.show(
      context,
      itemName: itemName,
      choices: choices,
    );
    if (choice == null || !context.mounted) return;
    await _playTrailerChoice(context, choice);
  }

  Future<void> _playTrailerChoice(
    BuildContext context,
    TrailerChoice choice,
  ) async {
    final manager = GetIt.instance<PlaybackManager>();
    final localTrailer = choice.local;
    if (localTrailer != null) {
      await _pushPlayerRouteWhileStartingPlayback(
        context,
        destination: Destinations.videoPlayer,
        startPlayback: (launchSession) async {
          final forceTranscode = await shouldForceTranscodeForDolbyVisionQueue(
            context,
            [localTrailer],
          );
          if (!context.mounted) return false;
          return _runWithDolbyVisionStartupFallbackPrompt(
            context,
            manager,
            () => runPlaybackStart(
              launchSession,
              () => manager.playItems(
                [localTrailer],
                enableDirectPlay: !forceTranscode,
                enableDirectStream: !forceTranscode,
              ),
            ),
          );
        },
      );
      return;
    }

    final trailerUrl = choice.url;
    if (trailerUrl == null) return;
    if (opensTrailersExternally() &&
        await launchTrailerExternally(trailerUrl)) {
      return;
    }
    if (!context.mounted) return;
    await context.push(Destinations.trailer(url: trailerUrl));
  }

  void _showAudioSelector(
    BuildContext context,
    List<Map<String, dynamic>> streams,
  ) async {
    _syncAudioSelectionFromActivePlayback();
    final effectiveAudioIndex = _effectiveAudioStreamIndex(streams);
    final currentIdx = effectiveAudioIndex != null
        ? streams.indexWhere((s) => s['Index'] == effectiveAudioIndex)
        : streams.indexWhere((s) => s['IsDefault'] == true);
    final result = await TrackSelectorDialog.show(
      context,
      title: AppLocalizations.of(context).audioTrack,
      options: streams.asMap().entries.map((entry) {
        final l10n = AppLocalizations.of(context);
        final trackNumber = entry.key + 1;
        final s = entry.value;
        final display =
            s['DisplayTitle'] as String? ??
            s['Language'] as String? ??
            l10n.unknown;
        final codec = s['Codec'] as String?;
        return TrackOption(
          label: '$trackNumber - $display',
          subtitle: codec?.toUpperCase(),
          scrollLabel: true,
          scrollSubtitle: true,
        );
      }).toList(),
      selectedIndex: currentIdx >= 0 ? currentIdx : null,
    );
    if (result != null && result < streams.length) {
      setState(() => _selectedAudioIndex = streams[result]['Index'] as int?);
    }
  }

  bool _canDownloadRemoteSubtitles(AggregatedItem item) {
    final user = GetIt.instance<UserRepository>().currentUser;
    final mediaType = item.rawData['MediaType'] as String?;
    final isAudio =
        item.type == 'Audio' ||
        item.type == 'MusicAlbum' ||
        item.type == 'AudioBook' ||
        mediaType == 'Audio';

    return (user?.canManageSubtitles ?? false) &&
        item.mediaSources.isNotEmpty &&
        item.type != 'Photo' &&
        !_isReadableBookItem(item) &&
        !isAudio;
  }

  /// Waits for a freshly downloaded subtitle to show up on the item.
  ///
  /// The wait asks the item endpoint for the media streams alone rather than
  /// reloading the view model: a view model load blanks the screen behind a
  /// loading overlay and fans out into ratings, similar items, features and
  /// Seerr, none of which say anything about whether the subtitle has landed.
  /// One reload happens at the end, when there's something new to show.
  Future<Map<String, dynamic>?> _awaitDownloadedSubtitle(
    AggregatedItem currentItem,
    MediaServerClient client,
    Set<int> existingIndexes,
  ) async {
    final found = await awaitNewSubtitleStream(
      client: client,
      item: currentItem,
      existingIndexes: existingIndexes,
      streamsOf: (refreshed) => mediaStreamsForItem(
        refreshed,
        selectedMediaSourceForItem(refreshed, widget.selectedMediaSourceId),
      ),
      keepGoing: () => mounted,
    );

    if (found != null) {
      // The playing session resolved before the download, so its stream list
      // has to stop standing in for the item the reload is about to bring back.
      GetIt.instance<PlaybackManager>().markStreamsOutdated(currentItem.id);
      await viewModel.load();
    }
    return found;
  }

  Future<void> _downloadRemoteSubtitles(
    BuildContext context,
    AggregatedItem item,
    List<Map<String, dynamic>> subtitleStreams,
    List<Map<String, dynamic>> audioStreams,
  ) async {
    final messenger = ScaffoldMessenger.of(context);
    final client = _clientForItem(item);
    final languages = remoteSubtitleLanguages(subtitleStreams, audioStreams);

    List<Map<String, dynamic>> results;
    try {
      results = await withProgressSnackBar(
        messenger,
        AppLocalizations.of(context).searchingSubtitles,
        () => searchRemoteSubtitlesIn(
          client.itemsApi,
          item.id,
          languages,
          mediaSourceId: selectedMediaSourceForItem(
            item,
            widget.selectedMediaSourceId,
          )?['Id']?.toString(),
        ),
      );
    } catch (error) {
      if (!context.mounted) {
        return;
      }
      trySnackBar(
        messenger,
        SnackBar(
          content: Text(
            remoteSubtitleErrorMessage(
              error,
              AppLocalizations.of(context),
              action: AppLocalizations.of(context).search,
            ),
          ),
        ),
      );
      return;
    }

    if (!context.mounted) {
      return;
    }
    if (results.isEmpty) {
      trySnackBar(
        messenger,
        SnackBar(
          content: Text(
            AppLocalizations.of(
              context,
            ).noRemoteSubtitlesFound(languages.join(', ')),
          ),
        ),
      );
      return;
    }

    final l10n = AppLocalizations.of(context);
    final result = await TrackSelectorDialog.show(
      context,
      title: l10n.downloadSubtitles,
      options: results.map((subtitle) {
        final label =
            subtitle['Name'] as String? ??
            subtitle['Author'] as String? ??
            l10n.subtitles;
        final subtitleText = remoteSubtitleDetails(subtitle, l10n);
        return TrackOption(
          label: label,
          subtitle: subtitleText.isNotEmpty ? subtitleText : null,
          subtitleMaxLines: 2,
          badges: remoteSubtitleFlags(subtitle, l10n),
        );
      }).toList(),
    );

    if (!context.mounted || result == null || result >= results.length) {
      return;
    }

    final subtitleId = results[result]['Id']?.toString();
    if (subtitleId == null || subtitleId.isEmpty) {
      trySnackBar(
        messenger,
        SnackBar(
          content: Text(AppLocalizations.of(context).selectedSubtitleInvalid),
        ),
      );
      return;
    }

    final existingIndexes = subtitleStreams
        .map((stream) => stream['Index'] as int?)
        .whereType<int>()
        .toSet();

    try {
      final newStream = await withProgressSnackBar(
        messenger,
        AppLocalizations.of(context).downloadingSubtitle,
        () async {
          await client.itemsApi.downloadRemoteSubtitle(item.id, subtitleId);
          return _awaitDownloadedSubtitle(item, client, existingIndexes);
        },
      );
      if (!context.mounted) {
        return;
      }

      if (newStream != null) {
        setState(() => _selectedSubtitleIndex = newStream['Index'] as int?);
        trySnackBar(
          messenger,
          SnackBar(
            content: Text(
              AppLocalizations.of(context).subtitleDownloadedSelected(
                newStream['DisplayTitle'] as String? ??
                    newStream['Title'] as String? ??
                    newStream['Language'] as String? ??
                    AppLocalizations.of(context).unknown,
              ),
            ),
          ),
        );
        return;
      }

      trySnackBar(
        messenger,
        SnackBar(
          content: Text(AppLocalizations.of(context).subtitleDownloadedPending),
        ),
      );
    } catch (error) {
      if (!context.mounted) {
        return;
      }
      trySnackBar(
        messenger,
        SnackBar(
          content: Text(
            remoteSubtitleErrorMessage(
              error,
              AppLocalizations.of(context),
              action: AppLocalizations.of(context).download,
            ),
          ),
        ),
      );
    }
  }

  void _showSubtitleSelector(
    BuildContext context,
    AggregatedItem item,
    List<Map<String, dynamic>> streams,
    List<Map<String, dynamic>> audioStreams,
  ) async {
    final prefs = GetIt.instance<UserPreferences>();
    _syncSubtitleSelectionFromActivePlayback();
    final canDownloadRemote = _canDownloadRemoteSubtitles(item);
    final displayStreams = sortedSubtitleStreams(streams);
    final effectiveSubtitleIndex = _effectiveSubtitleStreamIndex(
      streams,
      audioStreams,
    );
    final currentIdx = computeSubtitleDialogSelectedIndex(
      displayStreams,
      effectiveSubtitleIndex,
    );
    final options = [
      TrackOption(label: AppLocalizations.of(context).none),
      ...displayStreams.asMap().entries.map((entry) {
        final l10n = AppLocalizations.of(context);
        final trackNumber = entry.key + 1;
        final s = entry.value;
        final display =
            s['DisplayTitle'] as String? ??
            s['Language'] as String? ??
            l10n.unknown;
        final subtitleType = ((s['Codec'] as String?) ?? l10n.unknown)
            .toUpperCase();
        final deliveryMethod = (s['DeliveryMethod'] as String?)
            ?.trim()
            .toLowerCase();
        final location = s['IsExternal'] == true
            ? l10n.external
            : (deliveryMethod == 'embed' ? l10n.embedded : l10n.internal);
        return TrackOption(
          label: '$trackNumber - $display',
          subtitle: '$subtitleType · $location',
          scrollLabel: true,
          scrollSubtitle: true,
        );
      }),
    ];
    final downloadOptionIndex = canDownloadRemote ? options.length : null;
    if (canDownloadRemote) {
      options.add(
        TrackOption(
          label: AppLocalizations.of(context).downloadSubtitlesLabel,
          subtitle: AppLocalizations.of(context).searchOpenSubtitlesPlugin,
        ),
      );
    }
    final result = await TrackSelectorDialog.show(
      context,
      title: AppLocalizations.of(context).subtitleTrack,
      options: options,
      selectedIndex: currentIdx >= 0 ? currentIdx : 0,
    );
    if (!context.mounted) return;
    if (result != null) {
      if (downloadOptionIndex != null && result == downloadOptionIndex) {
        await _downloadRemoteSubtitles(context, item, streams, audioStreams);
        return;
      }
      final streamIndex = mapSubtitleResultToStreamIndex(
        result,
        displayStreams,
      );
      if (streamIndex != null) {
        setState(() => _selectedSubtitleIndex = streamIndex);
        if (item.type == 'Episode' && item.seriesId != null) {
          final pref = createSeriesTrackPreferenceFromStream(
            streams: streams,
            selectedIndex: streamIndex,
          );
          await prefs.setSeriesSubtitlePreference(item.seriesId!, pref);
        }
      }
    }
  }

  void _showVersionSelector(
    BuildContext context,
    List<Map<String, dynamic>> sources,
  ) async {
    final currentIdx = widget.selectedMediaSourceId != null
        ? sources.indexWhere((s) => s['Id'] == widget.selectedMediaSourceId)
        : 0;
    final result = await TrackSelectorDialog.show(
      context,
      title: AppLocalizations.of(context).selectVersion,
      options: sources.asMap().entries.map((entry) {
        final s = entry.value;
        final name =
            s['Name'] as String? ??
            AppLocalizations.of(context).versionNumber(entry.key + 1);
        final subtitle = versionSummary(s).join(' | ');
        return TrackOption(
          label: name,
          subtitle: subtitle.isNotEmpty ? subtitle : null,
          labelMaxLines: null,
          // On a phone the line can run past one row, and the size at its
          // end is what tells versions apart.
          subtitleMaxLines: 2,
        );
      }).toList(),
      selectedIndex: currentIdx >= 0 ? currentIdx : 0,
    );
    if (result != null && result < sources.length) {
      final id = sources[result]['Id']?.toString();
      widget.viewModel.pickedMediaSourceId = id;
      widget.onSelectedMediaSourceChanged(id);
    }
  }

  /// The arrangement is the user's own, and it can't speak for what this
  /// device allows, which is what isOffered is for. Kids Mode hands the
  /// screen to someone else entirely, so it offers its own fixed set rather
  /// than whatever the parent switched off for themselves.
  bool Function(DetailButton) _buttonVisibility() {
    final prefs = GetIt.instance<UserPreferences>();
    final hidden = prefs.get(UserPreferences.kidsModeEnabled)
        ? const <String>{}
        : detailButtonLayout.hidden(prefs);
    return (button) =>
        button.isOffered && (!button.canHide || !hidden.contains(button.id));
  }

  /// The audio, subtitle and version pickers with what each is set to, for a
  /// style that draws them away from the button row. A picker with nothing to
  /// choose between is left out, the same as its button would be.
  List<DetailTrackChoice> trackChoices(AppLocalizations l10n) {
    final item = viewModel.item;
    if (item == null || viewModel.isSeerrOnly) return const [];
    const videoTypes = {'Movie', 'Episode', 'Video', 'MusicVideo'};
    if (!videoTypes.contains(item.type)) return const [];

    final source = selectedMediaSourceForItem(
      item,
      widget.selectedMediaSourceId,
    );
    final streams = _streamsForTrackSelectors(item, source);
    final audio = streams.where((s) => s['Type'] == 'Audio').toList();
    final subtitles = streams.where((s) => s['Type'] == 'Subtitle').toList();
    final shows = _buttonVisibility();
    String nameOf(Map<String, dynamic> stream) =>
        stream['DisplayTitle'] as String? ??
        stream['Language'] as String? ??
        l10n.unknown;
    Map<String, dynamic>? byIndex(List<Map<String, dynamic>> list, int? i) {
      for (final s in list) {
        if (s['Index'] == i) return s;
      }
      return null;
    }

    final choices = <DetailTrackChoice>[];
    if (audio.length > 1 && shows(DetailButton.audio)) {
      final current =
          byIndex(audio, _effectiveAudioStreamIndex(audio)) ?? audio.first;
      choices.add(DetailTrackChoice(DetailButton.audio, nameOf(current)));
    }
    if ((subtitles.isNotEmpty || _canDownloadRemoteSubtitles(item)) &&
        shows(DetailButton.subtitles)) {
      final current = byIndex(
        subtitles,
        _effectiveSubtitleStreamIndex(subtitles, audio),
      );
      choices.add(
        DetailTrackChoice(
          DetailButton.subtitles,
          current == null ? l10n.none : nameOf(current),
        ),
      );
    }
    if (item.mediaSources.length > 1 && shows(DetailButton.version)) {
      final current = source ?? item.mediaSources.first;
      choices.add(
        DetailTrackChoice(
          DetailButton.version,
          current['Name'] as String? ?? l10n.versionNumber(1),
        ),
      );
    }
    return choices;
  }

  String? _copiesSought;

  /// Asks the other servers for this title, so its page can switch to another
  /// server's copy. A merged card only carries the copies its row fetched, so
  /// the servers it didn't bring are still asked.
  /// Waits for the full item when the card had no provider ids to match on.
  void _maybeFindCopies() {
    final item = viewModel.item;
    if (item == null ||
        !MultiServerRepository.mergesLibraries ||
        viewModel.isSeerrOnly ||
        _copiesSought == _itemKey(item) ||
        titleMatchKeys(item).isEmpty) {
      return;
    }
    _copiesSought = _itemKey(item);
    final knownServers = {
      for (final copy in openedCopiesOf(item.serverId, item.id)) copy.serverId,
    };
    final repository = GetIt.instance<MultiServerRepository>();
    repository.findCopiesOf(item, exceptServerIds: knownServers).then((found) {
      if (!mounted) return;
      final known = openedCopiesOf(item.serverId, item.id);
      final seen = <String>{};
      final copies = [
        for (final copy in [...known, ...found])
          if (seen.add(_itemKey(copy))) copy,
      ];
      if (copies.length == known.length ||
          copies.map((copy) => copy.serverId).toSet().length < 2) {
        return;
      }
      rememberOpenedCopies(copies);
      setState(() {});
    });
  }

  /// Lists the servers holding [copies] of [item]'s title, and opens the
  /// picked one's copy in place of this page.
  Future<void> _switchServer(
    BuildContext context,
    AggregatedItem item,
    List<AggregatedItem> copies,
  ) async {
    final picked = await pickCopy(context, copies, current: item);
    if (picked == null || !context.mounted) return;
    if (picked.serverId == item.serverId && picked.id == item.id) return;
    // Quick Look's full page stays the full page. The season and library the
    // page was reached through belong to the old server, so they are dropped.
    var full = false;
    try {
      full = GoRouterState.of(context).uri.queryParameters['full'] == 'true';
    } catch (_) {}
    context.pushReplacement(
      Destinations.item(picked.id, serverId: picked.serverId, full: full),
    );
  }

  /// Opens the picker a [trackChoices] entry stands for.
  void openTrackPicker(DetailButton kind) {
    final item = viewModel.item;
    if (item == null) return;
    switch (kind) {
      case DetailButton.audio:
        final source = selectedMediaSourceForItem(
          item,
          widget.selectedMediaSourceId,
        );
        _showAudioSelector(
          context,
          _streamsForTrackSelectors(
            item,
            source,
          ).where((s) => s['Type'] == 'Audio').toList(),
        );
      case DetailButton.subtitles:
        _openSubtitleSelector(context, item);
      case DetailButton.version:
        _showVersionSelector(context, item.mediaSources);
      default:
        break;
    }
  }
}

class _AdvancedPlaybackOption {
  final String label;
  final IconData icon;
  final VoidCallback onTap;

  _AdvancedPlaybackOption({
    required this.label,
    required this.icon,
    required this.onTap,
  });
}

/// "Leaving in N days" while [status] has a date, in red once it is close.
/// Null when the title isn't leaving.
Widget? leavingSoonLabel(
  LeavingSoonStatus? status,
  AppLocalizations l10n, {
  TextStyle? style,
}) {
  final leavingAt = status?.leavingAt;
  if (leavingAt == null) return null;
  final days = leavingSoonDaysLeft(leavingAt);
  final color = days <= leavingSoonUrgentDays
      ? AppColorScheme.statusError
      : AppColorScheme.onSurface.withValues(alpha: 0.75);
  return Text(
    l10n.leavingSoonIn(days),
    style: (style ?? const TextStyle(fontWeight: FontWeight.w600)).copyWith(
      color: color,
    ),
  );
}

/// Where the viewer's own deletion request stands. Null when there is nothing
/// to tell, or once the day set for a scheduled title has passed.
Widget? leavingSoonRequestLabel(
  BuildContext context,
  LeavingSoonStatus? status, {
  TextStyle? style,
}) {
  final l10n = AppLocalizations.of(context);
  final deleteAt = status?.requestState?.deleteAt;
  if (deleteAt != null && !deleteAt.isAfter(DateTime.now())) return null;
  final text = switch (status?.requestState?.status) {
    LeavingSoonRequestStatus.pending => l10n.requestDeletionPending,
    LeavingSoonRequestStatus.scheduled =>
      deleteAt == null
          ? l10n.requestDeletionScheduledNoDate
          : l10n.requestDeletionScheduled(
              formatMediumDate(
                deleteAt.toLocal(),
                locale: Localizations.localeOf(context).toString(),
              ),
            ),
    LeavingSoonRequestStatus.rejected => l10n.requestDeletionRejected,
    _ => null,
  };
  if (text == null) return null;
  return Text(
    text,
    style: (style ?? const TextStyle(fontWeight: FontWeight.w600)).copyWith(
      color: AppColorScheme.onSurface.withValues(alpha: 0.75),
    ),
  );
}
