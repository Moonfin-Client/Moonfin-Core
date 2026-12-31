import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../../data/viewmodels/live_tv_guide_view_model.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../preference/preference_constants.dart';
import '../../../../preference/user_preferences.dart';
import '../../../../util/focus/dpad_keys.dart';
import '../../../navigation/destinations.dart';
import '../../../widgets/bounded_network_image.dart';
import '../../../widgets/live_tv/live_tv_mini_player.dart';
import '../guide/guide_cell.dart';
import '../guide/guide_window.dart';
import '../live_tv_guide_screen.dart';
import 'modern_channels_view.dart' show modernLogoUrl;
import 'modern_common.dart';

const _kDays = 7;
const _kScrollDuration = Duration(milliseconds: 180);

/// The modern programme guide: one vertical list, a continuous timeline and a
/// single focus node that moves a (channel, time) selection over it.
class ModernGuideView extends StatefulWidget {
  final LiveTvGuideViewModel vm;
  final bool miniPlayerMode;
  final bool embedded;
  final GuideChannel? currentChannel;
  final ValueChanged<String>? onChannelSelected;
  final VoidCallback? onClose;
  final Future<void> Function()? onOpenRecordings;
  final LiveTvGuideBackController? backController;
  final ValueListenable<int?>? appleTvTextureId;

  const ModernGuideView({
    super.key,
    required this.vm,
    this.miniPlayerMode = false,
    this.embedded = false,
    this.currentChannel,
    this.onChannelSelected,
    this.onClose,
    this.onOpenRecordings,
    this.backController,
    this.appleTvTextureId,
  });

  @override
  State<ModernGuideView> createState() => ModernGuideViewState();
}

class ModernGuideViewState extends State<ModernGuideView> {
  final _horizontal = ScrollController();
  final _vertical = ScrollController();
  final _gridFocus = FocusNode(debugLabel: 'ModernGuideGrid');
  final _press = SelectPress();
  Drag? _drag;
  Timer? _clock;

  int _row = 0;

  /// The channel on [_row], to follow it when the lineup reorders.
  String? _rowId;
  bool _onChannel = true;
  DateTime _anchor = DateTime.now();
  bool _placed = false;
  bool _switchingDay = false;
  double _rowHeight = 64;
  double _pixelsPerMinute = 5;
  double _timelineWidth = 600;

  LiveTvGuideViewModel get _vm => widget.vm;

  /// Exposed for tests.
  @visibleForTesting
  ({int row, bool onChannel, DateTime anchor}) get selection =>
      (row: _row, onChannel: _onChannel, anchor: _anchor);

  @override
  void initState() {
    super.initState();
    _vm.addListener(_onChanged);
    widget.backController?.attach(consumeBack);
    _clock = Timer.periodic(const Duration(seconds: 30), (_) {
      if (!mounted) return;
      advanceModernWindow(_vm);
      setState(() {});
    });
    _gridFocus.addListener(_onFocusChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) => _onChanged());
  }

  @override
  void dispose() {
    _vm.removeListener(_onChanged);
    widget.backController?.attach(null);
    _clock?.cancel();
    _gridFocus.dispose();
    _horizontal.dispose();
    _vertical.dispose();
    super.dispose();
  }

  void _onFocusChanged() {
    if (mounted) setState(() {});
  }

  void _onChanged() {
    if (!mounted) return;
    setState(() {});
    // A full reload swaps the grid for a spinner: place and focus it again.
    if (_vm.state == GuideState.loading) _placed = false;
    if (_placed && _rowId != null) {
      final index = _vm.filteredChannels.indexWhere((c) => c.id == _rowId);
      if (index >= 0 && index != _row) {
        _row = index;
        _revealRow(animate: false);
      }
    }
    if (_placed || _vm.state != GuideState.ready) return;
    if (_vm.filteredChannels.isEmpty) return;
    _placed = true;
    _vm.scheduleBoundaryRefresh();
    if (_vm.filter == GuideFilter.favorites) {
      unawaited(
        _vm.ensureProgramsForChannels([
          for (final c in _vm.filteredChannels) c.id,
        ]),
      );
    }
    _row = _homeRow();
    _rowId = _vm.filteredChannels[_row].id;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _revealRow(animate: false);
      // Only take focus when nobody else holds it, so the tab bar keeps it.
      final focused = FocusManager.instance.primaryFocus;
      if (widget.miniPlayerMode ||
          focused == null ||
          focused is FocusScopeNode) {
        _gridFocus.requestFocus();
      }
    });
  }

  int _homeRow() {
    final id =
        widget.currentChannel?.id ??
        GetIt.instance<UserPreferences>().get(
          UserPreferences.liveTvLastChannelId,
        );
    final index = _vm.filteredChannels.indexWhere((c) => c.id == id);
    return index < 0 ? 0 : index;
  }

  List<GuideCell> _cells(String channelId) => buildRowCells(
    visible: _vm.programsForChannel(channelId),
    unfiltered: _vm.unfilteredProgramsForChannel(channelId),
    windowStart: _vm.windowStart,
    windowEnd: _vm.windowEnd,
    // While a new day is on its way its holes are loading, not empty.
    loadState: _switchingDay && _vm.programsForChannel(channelId).isEmpty
        ? GuideChannelLoadState.loading
        : _vm.loadStateFor(channelId),
  );

  int _cellIndexAt(List<GuideCell> cells, DateTime time) {
    final index = cells.indexWhere((c) => time.isBefore(c.end));
    return index < 0 ? cells.length - 1 : index;
  }

  double _xOf(DateTime time) =>
      time.difference(_vm.windowStart).inSeconds / 60 * _pixelsPerMinute;

  DateTime _timeAt(double x) => _vm.windowStart.add(
    Duration(seconds: (x / _pixelsPerMinute * 60).round()),
  );

  void _revealRow({bool animate = true}) {
    if (!_vertical.hasClients) return;
    final position = _vertical.position;
    final top = _row * _rowHeight;
    var target = position.pixels;
    if (top < target) target = top;
    if (top + _rowHeight > target + position.viewportDimension) {
      target = top + _rowHeight - position.viewportDimension;
    }
    target = target.clamp(0.0, position.maxScrollExtent);
    if (target == position.pixels) return;
    if (animate) {
      _vertical.animateTo(
        target,
        duration: _kScrollDuration,
        curve: Curves.easeOutCubic,
      );
    } else {
      _vertical.jumpTo(target);
    }
  }

  void _scrollTimeTo(double x, {bool animate = true}) {
    if (!_horizontal.hasClients) return;
    final target = x.clamp(0.0, _horizontal.position.maxScrollExtent);
    if (animate) {
      _horizontal.animateTo(
        target,
        duration: _kScrollDuration,
        curve: Curves.easeOutCubic,
      );
    } else {
      _horizontal.jumpTo(target);
    }
  }

  void _revealCell(GuideCell cell) {
    if (!_horizontal.hasClients) return;
    final offset = _horizontal.offset;
    final left = _xOf(cell.start);
    final right = _xOf(cell.end);
    // A cell already covering a readable part of the view stays put.
    if (left >= offset && right <= offset + _timelineWidth) return;
    if (left < offset && right - offset > _timelineWidth * 0.3) return;
    if (left >= offset && left < offset + _timelineWidth * 0.6) return;
    _scrollTimeTo(left - 16);
  }

  void _moveRow(int delta) {
    final count = _vm.filteredChannels.length;
    if (count == 0) return;
    setState(() => _row = (_row + delta).clamp(0, count - 1));
    _rowId = _vm.filteredChannels[_row].id;
    _revealRow();
  }

  void _moveTime(int delta) {
    final channels = _vm.filteredChannels;
    if (_row >= channels.length) return;
    final cells = _cells(channels[_row].id);
    if (cells.isEmpty) return;
    if (_onChannel) {
      if (delta < 0) return;
      final offset = _horizontal.hasClients ? _horizontal.offset : 0.0;
      final now = DateTime.now();
      final left = _timeAt(offset);
      setState(() {
        _onChannel = false;
        _anchor = now.isAfter(left) ? now : left;
      });
      _revealCell(cells[_cellIndexAt(cells, _anchor)]);
      return;
    }
    final next = _cellIndexAt(cells, _anchor) + delta;
    if (next < 0) {
      setState(() => _onChannel = true);
      _scrollTimeTo(0);
      return;
    }
    if (next >= cells.length) return;
    setState(() => _anchor = cells[next].start);
    _revealCell(cells[next]);
  }

  Future<void> _showDay(DateTime day) async {
    final now = DateTime.now();
    final today = DateUtils.isSameDay(day, now);
    final start = today
        ? guideLeftEdge(now)
        : DateTime(day.year, day.month, day.day);
    setState(() {
      _switchingDay = true;
      // The selection goes with the view: same time of day, on that day.
      _anchor = today ? now : start.add(Duration(hours: now.hour));
    });
    try {
      final move = moveModernWindow(_vm, start, livePosition: today);
      // Another day opens at the time of day the viewer is in.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        _scrollTimeTo(
          today ? 0 : (now.hour * 60.0) * _pixelsPerMinute,
          animate: false,
        );
      });
      await move;
    } finally {
      if (mounted) setState(() => _switchingDay = false);
    }
  }

  Future<void> _goToNow() async {
    setState(() {
      _anchor = DateTime.now();
      _onChannel = true;
    });
    if (_vm.windowStart != guideLeftEdge(DateTime.now())) {
      await _showDay(DateTime.now());
    }
    _scrollTimeTo(0);
  }

  /// Back returns to now first. False when the guide is already there.
  bool consumeBack() {
    final away =
        !_onChannel ||
        (_horizontal.hasClients && _horizontal.offset > 1) ||
        // The half hour passing by itself is not being away from now.
        !DateUtils.isSameDay(_vm.windowStart, DateTime.now());
    if (!away) return false;
    unawaited(_goToNow());
    _gridFocus.requestFocus();
    return true;
  }

  Future<void> _watch(String channelId) async {
    final select = widget.onChannelSelected;
    if (select != null) {
      unawaited(
        GetIt.instance<UserPreferences>().set(
          UserPreferences.liveTvLastChannelId,
          channelId,
        ),
      );
      select(channelId);
      return;
    }
    if (widget.miniPlayerMode) {
      Navigator.of(context).pop(channelId);
      return;
    }
    await watchModernChannel(context, _vm, channelId);
    if (!mounted) return;
    setState(() => _row = _homeRow());
    _rowId = null;
    _revealRow(animate: false);
    _gridFocus.requestFocus();
  }

  void _details(GuideProgram program) => unawaited(
    showModernProgram(
      context,
      vm: _vm,
      program: program,
      watch: (id) => unawaited(_watch(id)),
    ),
  );

  GuideProgram? _selectedProgram() {
    final channels = _vm.filteredChannels;
    if (_row >= channels.length) return null;
    final id = channels[_row].id;
    if (_onChannel) return _vm.nowNextForChannel(id).now;
    final cells = _cells(id);
    return cells.isEmpty ? null : cells[_cellIndexAt(cells, _anchor)].program;
  }

  void _activate() {
    final channels = _vm.filteredChannels;
    if (_row >= channels.length) return;
    final id = channels[_row].id;
    if (_onChannel) {
      unawaited(_watch(id));
      return;
    }
    final cells = _cells(id);
    if (cells.isEmpty) return;
    final cell = cells[_cellIndexAt(cells, _anchor)];
    switch (cell.kind) {
      case GuideCellKind.program:
        _details(cell.program!);
      case GuideCellKind.gap:
      case GuideCellKind.filtered:
        unawaited(_watch(id));
      case GuideCellKind.loading:
      case GuideCellKind.failed:
        break;
    }
  }

  void _hold() {
    final program = _selectedProgram();
    if (program != null) _details(program);
  }

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    final key = event.logicalKey;
    if (key.isSelectKey || key.isContextMenuKey) {
      return _press.handle(event, onPress: _activate, onHold: _hold);
    }
    if (!event.isActionable) return KeyEventResult.ignored;
    if (key.isRecordingsKey) {
      if (event is KeyDownEvent) unawaited(_openRecordings());
      return KeyEventResult.handled;
    }
    final page = _vertical.hasClients
        ? math.max(1, _vertical.position.viewportDimension ~/ _rowHeight)
        : 1;
    if (key == LogicalKeyboardKey.pageUp ||
        key == LogicalKeyboardKey.channelUp) {
      _moveRow(-page);
    } else if (key == LogicalKeyboardKey.pageDown ||
        key == LogicalKeyboardKey.channelDown) {
      _moveRow(page);
    } else if (key.isUpKey) {
      // Above the first row the header takes over.
      if (_row == 0) return KeyEventResult.ignored;
      _moveRow(-1);
    } else if (key.isDownKey) {
      _moveRow(1);
    } else if (key.isLeftKey) {
      if (_onChannel) return KeyEventResult.ignored;
      _moveTime(-1);
    } else if (key.isRightKey) {
      _moveTime(1);
    } else {
      return KeyEventResult.ignored;
    }
    return KeyEventResult.handled;
  }

  /// The grid handles its own keys; this catches the header and the loading
  /// state.
  KeyEventResult _onRecordingsKey(FocusNode node, KeyEvent event) {
    if (!event.logicalKey.isRecordingsKey) return KeyEventResult.ignored;
    if (event is KeyDownEvent) unawaited(_openRecordings());
    return KeyEventResult.handled;
  }

  Future<void> _openRecordings() async {
    final open = widget.onOpenRecordings;
    if (open != null) {
      await open();
    } else {
      await context.push(Destinations.liveTvRecordings);
    }
    if (mounted) await _vm.reloadIfRecordingsChanged();
  }

  Future<void> _sort() async {
    final l10n = AppLocalizations.of(context);
    final value = await showDialog<ChannelSortBy>(
      context: context,
      builder: (context) => SimpleDialog(
        backgroundColor: AppColorScheme.surface,
        title: Text(l10n.sortBy, style: const TextStyle(color: Colors.white)),
        children: [
          for (final option in ChannelSortBy.values)
            ListTile(
              autofocus: option == _vm.sortBy,
              selected: option == _vm.sortBy,
              title: Text(
                option.displayName,
                style: const TextStyle(color: Colors.white),
              ),
              onTap: () => Navigator.of(context).pop(option),
            ),
        ],
      ),
    );
    if (value == null || !mounted) return;
    unawaited(
      GetIt.instance<UserPreferences>().set(
        UserPreferences.liveTvChannelSortBy,
        value,
      ),
    );
    _vm.setSortBy(value);
  }

  @override
  Widget build(BuildContext context) {
    return Focus(
      canRequestFocus: false,
      onKeyEvent: _onRecordingsKey,
      child: Column(
        children: [
          _buildDetails(),
          _buildBar(),
          Expanded(child: _buildGrid()),
        ],
      ),
    );
  }

  Widget _buildDetails() {
    final l10n = AppLocalizations.of(context);
    final channels = _vm.filteredChannels;
    final channel = _row < channels.length ? channels[_row] : null;
    final program = _selectedProgram();
    const dim = TextStyle(color: Colors.white60, fontSize: 13);
    final text = Semantics(
      liveRegion: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            program?.titleWithEpisode ?? channel?.name ?? l10n.guide,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 2),
          Text(
            [
              if (program != null)
                '${modernTime(context, program.startDate)} – '
                    '${modernTime(context, program.endDate)}',
              ?channel?.name,
            ].join('   '),
            style: dim,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          Expanded(
            child: Text(
              program?.overview ?? '',
              style: dim,
              maxLines: widget.miniPlayerMode ? 6 : 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
    if (!widget.miniPlayerMode) {
      return Padding(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 6),
        child: SizedBox(
          height: 88 * MediaQuery.textScalerOf(context).scale(1),
          width: double.infinity,
          child: text,
        ),
      );
    }
    final current = widget.currentChannel;
    // The player draws its video at the classic guide's mini player position,
    // so the offsets here are that screen's.
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        LiveTvGuideScreen.miniPlayerVideoLeft,
        LiveTvGuideScreen.miniPlayerVideoTop,
        16,
        6,
      ),
      child: SizedBox(
        height: LiveTvGuideScreen.miniPlayerVideoHeight,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: LiveTvGuideScreen.miniPlayerVideoWidth,
              height: LiveTvGuideScreen.miniPlayerVideoHeight,
              child: LiveTvMiniPlayer(
                imageUrl: current == null ? null : modernLogoUrl(_vm, current),
                channelName: current?.name ?? l10n.channels,
                channelNumber: current?.number,
                programTitle: current == null
                    ? null
                    : _vm.nowNextForChannel(current.id).now?.name,
                showLiveVideo: true,
                transparentPreview: widget.embedded,
                appleTvTextureId: widget.appleTvTextureId,
                onActivate: widget.onClose ?? () => Navigator.of(context).pop(),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(child: text),
          ],
        ),
      ),
    );
  }

  Widget _buildBar() {
    final l10n = AppLocalizations.of(context);
    final now = DateTime.now();
    final material = MaterialLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
      child: ModernChipRow(
        children: [
          ModernChip(label: l10n.now, onPressed: _goToNow),
          for (var i = 0; i < _kDays; i++)
            () {
              final day = DateTime(now.year, now.month, now.day + i);
              return ModernChip(
                label: material.formatShortMonthDay(day),
                selected: DateUtils.isSameDay(day, _vm.windowStart),
                onPressed: () => _showDay(day),
              );
            }(),
          for (final filter in _vm.filters)
            ModernChip(
              label: modernFilterLabel(l10n, filter),
              selected: _vm.filter == filter,
              onPressed: () {
                setState(() {
                  _row = 0;
                  _rowId = null;
                });
                _vm.setFilter(filter);
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  if (mounted) _revealRow(animate: false);
                });
              },
            ),
          ModernChip(
            icon: Icons.sort,
            semanticLabel: l10n.sortBy,
            onPressed: _sort,
          ),
          if (widget.miniPlayerMode)
            ModernChip(
              icon: Icons.fiber_dvr,
              label: l10n.recordings,
              onPressed: _openRecordings,
            ),
        ],
      ),
    );
  }

  Widget _buildGrid() {
    final channels = _vm.filteredChannels;
    if (_vm.state != GuideState.ready || channels.isEmpty) {
      return ModernGuideStatus(vm: _vm, empty: true);
    }
    if (_row >= channels.length) _row = channels.length - 1;
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final scale = MediaQuery.textScalerOf(context).scale(1);
        final channelWidth = (width * 0.18).clamp(96.0, 220.0);
        _rowHeight = 64 * scale;
        _timelineWidth = math.max(1, width - channelWidth);
        // Narrow screens show an hour and a half, wide ones three hours.
        _pixelsPerMinute = _timelineWidth / (width < 600 ? 90 : 180);
        final total =
            _vm.windowEnd.difference(_vm.windowStart).inMinutes *
            _pixelsPerMinute;
        final now = DateTime.now();
        return Focus(
          focusNode: _gridFocus,
          onKeyEvent: _onKey,
          child: Column(
            children: [
              Row(
                children: [
                  SizedBox(width: channelWidth),
                  Expanded(
                    // The one scrollable that owns the timeline position; the
                    // rows paint from it and hand their drags to it.
                    child: SingleChildScrollView(
                      controller: _horizontal,
                      scrollDirection: Axis.horizontal,
                      physics: const ClampingScrollPhysics(),
                      child: CustomPaint(
                        size: Size(total, 24 * scale),
                        painter: _RulerPainter(
                          start: _vm.windowStart,
                          end: _vm.windowEnd,
                          pixelsPerMinute: _pixelsPerMinute,
                          format: (t) => modernTime(context, t),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Expanded(
                child: ListView.builder(
                  controller: _vertical,
                  itemExtent: _rowHeight,
                  itemCount: channels.length,
                  itemBuilder: (context, index) {
                    if (_vm.hasMorePrograms &&
                        index + 12 >= _vm.programsHighWater) {
                      WidgetsBinding.instance.addPostFrameCallback(
                        (_) => unawaited(_vm.loadMorePrograms()),
                      );
                    }
                    return _buildRow(channels[index], index, channelWidth, now);
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildRow(
    GuideChannel channel,
    int index,
    double channelWidth,
    DateTime now,
  ) {
    final l10n = AppLocalizations.of(context);
    final selected = index == _row;
    final focused = selected && _gridFocus.hasFocus;
    final cells = _cells(channel.id);
    final logo = modernLogoUrl(_vm, channel);
    final onChannel = focused && _onChannel;
    final selectedCell = selected && !_onChannel && cells.isNotEmpty
        ? _cellIndexAt(cells, _anchor)
        : -1;
    return Row(
      children: [
        Semantics(
          button: true,
          selected: selected,
          label: '${channel.number ?? ''} ${channel.name}',
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => _watch(channel.id),
            child: Container(
              width: channelWidth - 4,
              margin: const EdgeInsetsDirectional.only(
                end: 4,
                top: 2,
                bottom: 2,
              ),
              padding: const EdgeInsets.symmetric(horizontal: 8),
              decoration: BoxDecoration(
                color: onChannel
                    ? Colors.white
                    : Colors.white.withValues(alpha: 0.06),
                borderRadius: AppRadius.circular(10),
              ),
              child: Row(
                children: [
                  // A phone's column has room for the name or logo only.
                  if (channelWidth >= 120)
                    SizedBox(
                      width: 30,
                      child: Text(
                        channel.number ?? '',
                        maxLines: 1,
                        style: TextStyle(
                          color: onChannel ? Colors.black54 : Colors.white54,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  Expanded(
                    child: logo == null
                        ? _channelName(channel, onChannel)
                        : BoundedNetworkImage(
                            imageUrl: logo,
                            fit: BoxFit.contain,
                            fadeInDuration: Duration.zero,
                            maxWidth: 160,
                            errorBuilder: (_, _, _) =>
                                _channelName(channel, onChannel),
                          ),
                  ),
                ],
              ),
            ),
          ),
        ),
        Expanded(
          child: Semantics(
            label: _vm.nowNextForChannel(channel.id).now?.titleWithEpisode,
            child: Listener(
              onPointerSignal: (event) {
                if (event is PointerScrollEvent &&
                    event.scrollDelta.dx != 0 &&
                    _horizontal.hasClients) {
                  _horizontal.position.pointerScroll(event.scrollDelta.dx);
                }
              },
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onHorizontalDragStart: (details) {
                  if (!_horizontal.hasClients) return;
                  _drag = _horizontal.position.drag(
                    details,
                    () => _drag = null,
                  );
                },
                onHorizontalDragUpdate: (details) => _drag?.update(details),
                onHorizontalDragEnd: (details) => _drag?.end(details),
                onTapUp: (details) {
                  final offset = _horizontal.hasClients
                      ? _horizontal.offset
                      : 0.0;
                  setState(() {
                    _row = index;
                    _onChannel = false;
                    _anchor = _timeAt(offset + details.localPosition.dx);
                  });
                  _gridFocus.requestFocus();
                  _activate();
                },
                child: RepaintBoundary(
                  child: CustomPaint(
                    size: Size.infinite,
                    painter: _RowPainter(
                      cells: cells,
                      scroll: _horizontal,
                      xOf: _xOf,
                      now: now,
                      selected: selectedCell,
                      focused: focused,
                      accent: AppColorScheme.accent,
                      noData: l10n.noProgramData,
                      scaler: MediaQuery.textScalerOf(context),
                      format: (t) => modernTime(context, t),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _channelName(GuideChannel channel, bool focused) => Center(
    child: Text(
      channel.name,
      maxLines: 2,
      textAlign: TextAlign.center,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        color: focused ? Colors.black : Colors.white,
        fontSize: 12,
        fontWeight: FontWeight.w600,
      ),
    ),
  );
}

void _text(
  Canvas canvas,
  String value,
  Offset at,
  double maxWidth,
  TextStyle style,
  TextScaler scaler,
) {
  if (maxWidth < 8) return;
  final painter = TextPainter(
    text: TextSpan(text: value, style: style),
    maxLines: 1,
    ellipsis: '…',
    textDirection: TextDirection.ltr,
    textScaler: scaler,
  )..layout(maxWidth: maxWidth);
  painter.paint(canvas, at);
  painter.dispose();
}

class _RulerPainter extends CustomPainter {
  final DateTime start;
  final DateTime end;
  final double pixelsPerMinute;
  final String Function(DateTime) format;

  _RulerPainter({
    required this.start,
    required this.end,
    required this.pixelsPerMinute,
    required this.format,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final minutes = end.difference(start).inMinutes;
    for (var m = 0; m < minutes; m += 30) {
      _text(
        canvas,
        format(start.add(Duration(minutes: m))),
        Offset(m * pixelsPerMinute + 6, 4),
        30 * pixelsPerMinute - 6,
        const TextStyle(color: Colors.white60, fontSize: 12),
        TextScaler.noScaling,
      );
    }
  }

  @override
  bool shouldRepaint(_RulerPainter old) =>
      old.start != start || old.pixelsPerMinute != pixelsPerMinute;
}

/// Paints only the cells on screen, so scrolling costs a repaint and no
/// rebuild. A programme that started off screen keeps its title visible.
class _RowPainter extends CustomPainter {
  final List<GuideCell> cells;
  final ScrollController scroll;
  final double Function(DateTime) xOf;
  final DateTime now;
  final int selected;
  final bool focused;
  final Color accent;
  final String noData;
  final TextScaler scaler;
  final String Function(DateTime) format;

  _RowPainter({
    required this.cells,
    required this.scroll,
    required this.xOf,
    required this.now,
    required this.selected,
    required this.focused,
    required this.accent,
    required this.noData,
    required this.scaler,
    required this.format,
  }) : super(repaint: scroll);

  @override
  void paint(Canvas canvas, Size size) {
    canvas.clipRect(Offset.zero & size);
    final offset = scroll.hasClients ? scroll.offset : 0.0;
    for (var i = 0; i < cells.length; i++) {
      final cell = cells[i];
      final left = xOf(cell.start) - offset;
      final right = xOf(cell.end) - offset;
      if (right <= 0 || left >= size.width) continue;
      final rect = Rect.fromLTRB(left + 2, 2, right - 2, size.height - 2);
      if (rect.width <= 0) continue;
      final shape = RRect.fromRectAndRadius(rect, const Radius.circular(10));
      final program = cell.program;
      final live =
          program != null &&
          !now.isBefore(program.startDate) &&
          now.isBefore(program.endDate);
      final highlight = i == selected && focused;
      canvas.drawRRect(
        shape,
        Paint()
          ..color = highlight
              ? Colors.white
              : live
              ? accent.withValues(alpha: 0.22)
              : Colors.white.withValues(alpha: 0.06),
      );
      if (i == selected && !focused) {
        canvas.drawRRect(
          shape.deflate(1),
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2
            ..color = accent,
        );
      }
      final textLeft = math.max(rect.left, 0.0) + 10;
      final textWidth = rect.right - textLeft - 8;
      final colour = highlight ? Colors.black : Colors.white;
      final ended = cell.end.isBefore(now);
      final recording =
          program != null && (program.hasTimer || program.hasSeriesTimer);
      final title = switch (cell.kind) {
        GuideCellKind.program => program!.name,
        GuideCellKind.loading => '…',
        _ => noData,
      };
      _text(
        canvas,
        recording ? '● $title' : title,
        Offset(textLeft, size.height * 0.16),
        textWidth,
        TextStyle(
          color: colour.withValues(alpha: ended ? 0.5 : 1),
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
        scaler,
      );
      if (program != null) {
        _text(
          canvas,
          '${format(program.startDate)} – ${format(program.endDate)}',
          Offset(textLeft, size.height * 0.55),
          textWidth,
          TextStyle(color: colour.withValues(alpha: 0.6), fontSize: 11),
          scaler,
        );
      }
      if (live) {
        final done = program.progressAt(now).clamp(0.0, 1.0);
        canvas.drawRect(
          Rect.fromLTWH(
            rect.left + 6,
            rect.bottom - 4,
            (rect.width - 12) * done,
            2,
          ),
          Paint()..color = highlight ? Colors.black54 : accent,
        );
      }
    }
    final line = xOf(now) - offset;
    if (line >= 0 && line <= size.width) {
      canvas.drawRect(
        Rect.fromLTWH(line - 1, 0, 2, size.height),
        Paint()..color = AppColors.red500,
      );
    }
  }

  @override
  bool shouldRepaint(_RowPainter old) => true;
}
