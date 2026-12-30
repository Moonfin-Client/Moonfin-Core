import 'package:flutter/foundation.dart' show setEquals;
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:server_core/server_core.dart';

import '../../../data/models/live_tv_recording_state.dart';
import '../../../data/models/recording_group.dart';
import '../../../data/services/recording_owners_service.dart';
import '../../../data/viewmodels/recordings_view_model.dart';
import '../../../data/viewmodels/schedule_view_model.dart';
import '../../../data/viewmodels/series_recordings_view_model.dart';
import '../../../l10n/app_localizations.dart';
import '../../../preference/user_preferences.dart';
import '../../../ui/mixins/focus_state_mixin.dart';
import '../../../util/focus/dpad_keys.dart';
import '../../../util/focus/focus_scroll.dart';
import '../../navigation/destinations.dart';
import '../../widgets/adaptive/adaptive_dialog.dart';
import '../../widgets/focus/request_initial_focus.dart';
import '../../widgets/live_tv/incomplete_recording.dart';
import '../../widgets/live_tv/recording_owner_badge.dart';
import '../../widgets/live_tv/series_recording_dialog.dart';
import '../../widgets/live_tv/shared_recording_warning.dart';
import '../../widgets/overlay_sheet.dart';
import '../../widgets/offline_aware_image.dart';

class LiveTvRecordingsScreen extends StatefulWidget {
  const LiveTvRecordingsScreen({super.key});

  @override
  State<LiveTvRecordingsScreen> createState() => _LiveTvRecordingsScreenState();
}

enum _RecordingsTab { recordings, scheduled, series }

/// Whose recordings the screen lists, when the server's plugin keeps owners.
enum _RecordingsScope { mine, everyone }

class _LiveTvRecordingsScreenState extends State<LiveTvRecordingsScreen> {
  late final RecordingsViewModel _vm;
  late final ScheduleViewModel _scheduleVm;
  late final SeriesRecordingsViewModel _seriesVm;
  _RecordingsTab _activeTab = _RecordingsTab.recordings;

  // Owner data is only there with the plugin. Without it [_mine] stays null
  // and the screen is exactly what it was: no switch, no row, no badges.
  RecordingOwnersService? _ownersService;
  bool _ownersSupported = false;
  MineIds? _mine;
  _RecordingsScope _scope = _RecordingsScope.everyone;
  int _loads = 0;
  int _changeReads = 0;

  // The first visit lands on My Recordings once it arrives, unless the user
  // has already moved off the header.
  bool _pendingRowFocus = true;
  final FocusNode _headerFocus = FocusNode(
    debugLabel: 'recordingsHeader',
    canRequestFocus: false,
    skipTraversal: true,
  );
  final FocusNode _myRowFocus = FocusNode(debugLabel: 'myRecordingsFirst');

  @override
  void initState() {
    super.initState();
    _vm = RecordingsViewModel(GetIt.instance<MediaServerClient>());
    _scheduleVm = ScheduleViewModel(GetIt.instance<MediaServerClient>());
    _seriesVm = SeriesRecordingsViewModel(GetIt.instance<MediaServerClient>());
    _vm.addListener(_onChanged);
    _scheduleVm.addListener(_onChanged);
    _seriesVm.addListener(_onChanged);
    if (GetIt.instance.isRegistered<RecordingOwnersService>()) {
      _ownersService = GetIt.instance<RecordingOwnersService>()
        ..addListener(_onOwnersChanged);
    }
    _load();
    liveTvRecordingRevision.addListener(_onRecordingsChanged);
  }

  void _onChanged() {
    if (mounted) setState(() {});
  }

  void _onOwnersChanged() {
    if (!mounted) return;
    // The plugin's support is learned after sign in, so it can arrive late.
    if ((supportedRecordingOwners() != null) != _ownersSupported) {
      _load();
      return;
    }
    setState(() {});
  }

  Future<MineIds?> _readMine(RecordingOwnersService owners) async {
    try {
      return await owners.mine().timeout(const Duration(seconds: 8));
    } catch (_) {
      return null;
    }
  }

  Future<void> _load() async {
    final load = ++_loads;
    final owners = supportedRecordingOwners();
    _ownersSupported = owners != null;
    if (owners == null) {
      _mine = null;
      _scope = _RecordingsScope.everyone;
      _scheduleVm.applyOwnerFilter(null);
      _seriesVm.applyOwnerFilter(null);
      _vm.load();
      _scheduleVm.load();
      _seriesVm.load();
      return;
    }
    final saved = GetIt.instance<UserPreferences>().get(
      UserPreferences.recordingsScope,
    );
    // The timer lists don't depend on the scope (it only filters them), and
    // a saved Everyone needs nothing from the plugin for its rows, so those
    // start alongside the owners read rather than behind it.
    final scheduleLoad = _scheduleVm.load();
    final seriesLoad = _seriesVm.load();
    final everyoneRows = saved == 'everyone' ? _vm.load() : null;
    final mine = await _readMine(owners);
    if (!mounted || load != _loads) return;
    if (mine == null) {
      _mine = null;
      _scope = _RecordingsScope.everyone;
      _applyOwnerFilters();
      await (everyoneRows ?? _vm.load());
      return;
    }
    if (saved == 'mine') {
      _scope = _RecordingsScope.mine;
    } else if (saved == 'everyone') {
      _scope = _RecordingsScope.everyone;
    } else {
      // First visit: Mine only when the user owns something that is still
      // there, so stale timer and rule ids don't count.
      await Future.wait([scheduleLoad, seriesLoad]);
      if (!mounted || load != _loads) return;
      _scope = _ownsAnything(mine)
          ? _RecordingsScope.mine
          : _RecordingsScope.everyone;
    }
    // Only now does the switch show, so it can't be used before the scope
    // is decided.
    _mine = mine;
    _applyOwnerFilters();
    if (everyoneRows != null && _scope == _RecordingsScope.everyone) {
      await Future.wait([everyoneRows, _vm.loadMyRecordings(mine)]);
      _focusRowOnFirstLoad();
    } else {
      await _loadRecordings();
    }
    await Future.wait([scheduleLoad, seriesLoad]);
    if (!mounted || load != _loads) return;
    _lookupOwners();
  }

  static String _normalizeId(String id) => id.replaceAll('-', '').toLowerCase();

  /// Whether the user owns a recording, or a timer or rule the server still
  /// has. The plugin's timer ids can outlive the timers.
  bool _ownsAnything(MineIds mine) {
    if (mine.itemIds.isNotEmpty) return true;
    bool anyIn(Iterable<String> loaded, Set<String> owned) {
      if (owned.isEmpty) return false;
      final normalized = {for (final id in owned) _normalizeId(id)};
      return loaded.any((id) => normalized.contains(_normalizeId(id)));
    }

    return anyIn(_scheduleVm.loadedTimerIds, mine.timerIds) ||
        anyIn(_seriesVm.loadedSeriesTimerIds, mine.seriesTimerIds);
  }

  bool get _mineOnly => _mine != null && _scope == _RecordingsScope.mine;

  void _applyOwnerFilters() {
    final mine = _mineOnly ? _mine : null;
    _scheduleVm.applyOwnerFilter(mine?.timerIds);
    _seriesVm.applyOwnerFilter(mine?.seriesTimerIds);
  }

  Future<void> _loadRecordings() async {
    final mine = _mine;
    if (mine != null && _scope == _RecordingsScope.mine) {
      _pendingRowFocus = false;
      await _vm.loadMine(mine);
      return;
    }
    await _vm.load(mine: mine);
    _focusRowOnFirstLoad();
  }

  /// Reads the recordings again after some or all of them failed to load.
  Future<void> _retryRecordings() async {
    // The owners may not have been read either, which the full load does.
    if (_mine == null) return _load();
    final load = ++_loads;
    await _loadRecordings();
    if (!mounted || load != _loads) return;
    _lookupOwners();
  }

  void _focusRowOnFirstLoad() {
    if (_pendingRowFocus && _vm.state == RecordingsState.ready) {
      _pendingRowFocus = false;
      if (_vm.myRecordings.isNotEmpty) _focusMyRecordingsRow();
    }
  }

  void _focusMyRecordingsRow() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _myRowFocus.context?.mounted != true) return;
      final primary = FocusManager.instance.primaryFocus;
      final untouched = primary == null ||
          _headerFocus.hasFocus ||
          !FocusScope.of(context).hasFocus;
      if (untouched) _myRowFocus.requestFocus();
    });
  }

  Future<void> _setScope(_RecordingsScope scope) async {
    if (_mine == null || scope == _scope) return;
    setState(() => _scope = scope);
    GetIt.instance<UserPreferences>().set(
      UserPreferences.recordingsScope,
      scope == _RecordingsScope.mine ? 'mine' : 'everyone',
    );
    final load = ++_loads;
    _applyOwnerFilters();
    await _loadRecordings();
    if (!mounted || load != _loads) return;
    _lookupOwners();
  }

  /// One owners read for everything on screen.
  void _lookupOwners() {
    final owners = supportedRecordingOwners();
    if (owners == null) return;
    final itemIds = <String>{};
    final timerIds = <String>{};
    void add(Iterable<RecordingItem> items) {
      for (final item in items) {
        final timerId = item.timerId;
        if (timerId != null) {
          timerIds.add(timerId);
        } else if (item.id.isNotEmpty) {
          itemIds.add(item.id);
        }
      }
    }

    add(_vm.myRecordings);
    add(_vm.scheduledNext24h);
    add(_vm.recentRecordings);
    add(_vm.seriesRecordings);
    add(_vm.movieRecordings);
    add(_vm.sportsRecordings);
    add(_vm.kidsRecordings);
    for (final group in _scheduleVm.groups) {
      add(group.items);
    }
    owners.lookup(
      timerIds: timerIds,
      seriesTimerIds: [for (final t in _seriesVm.seriesTimers) t.id],
      itemIds: itemIds,
    );
  }

  /// The owners a card shows: all of them in Everyone, only the others in
  /// Mine so cards that are only yours stay clean. Null without the plugin.
  List<RecordingOwner> Function(OwnedKind, String)? get _ownersFor {
    final owners = supportedRecordingOwners();
    if (owners == null || _mine == null) return null;
    return _mineOnly ? owners.othersOf : owners.ownersOf;
  }

  List<RecordingOwner> Function(RecordingItem)? get _itemOwners {
    final ownersFor = _ownersFor;
    if (ownersFor == null) return null;
    return (item) => item.timerId != null
        ? ownersFor(OwnedKind.timer, item.timerId!)
        : ownersFor(OwnedKind.item, item.id);
  }

  // Timer lists are shown card for card; wrapping each list once keeps the
  // rows from seeing a new list on every frame.
  final _singleEntries = Expando<List<RecordingEntry>>();

  List<RecordingEntry> _singles(List<RecordingItem> items) =>
      _singleEntries[items] ??= [
        for (final item in items) SingleRecording(item),
      ];

  /// Cancelling a series rule also cancels its scheduled showings, and a rule
  /// can be added or changed from a screen opened over this one, so every tab
  /// re-reads rather than keep the old list.
  Future<void> _onRecordingsChanged() async {
    if (!mounted) return;
    // An owners read that failed (a slow or unreachable plugin) left the page
    // in Everyone with no switch; a change is the moment to read again, and
    // the full load also decides the scope and reloads every tab.
    if (supportedRecordingOwners() != null && _mine == null) {
      await _load();
      return;
    }
    final scheduleRefresh = _scheduleVm.refresh();
    final seriesRefresh = _seriesVm.refresh();
    final owners = supportedRecordingOwners();
    if (owners == null || _mine == null) {
      _vm.refreshScheduled();
      return;
    }
    // What the user owns may have changed with it. The filters follow
    // whichever scope is showing once the ids are back, so a switch made
    // meanwhile still gets them.
    final before = _mine!.itemIds;
    final read = ++_changeReads;
    final mine = await _readMine(owners);
    // A newer change's read answers for both; an older one landing last
    // would put back ids from before it.
    if (!mounted || _mine == null || read != _changeReads) return;
    if (mine != null) _mine = mine;
    _applyOwnerFilters();
    // A recording claimed or left from a page opened over this one changes
    // the finished rows, not just the timers. A Mine load that failed is
    // tried again even when the ids are the same.
    final itemsChanged = mine != null && !setEquals(before, mine.itemIds);
    final reloadMine =
        _mineOnly && (itemsChanged || _vm.state == RecordingsState.error);
    await Future.wait([
      scheduleRefresh,
      seriesRefresh,
      if (reloadMine)
        _vm.loadMine(_mine!)
      else ...[
        _vm.refreshScheduled(mine: _mine),
        if (itemsChanged) _vm.loadMyRecordings(_mine!),
      ],
    ]);
    if (!mounted) return;
    _lookupOwners();
  }

  @override
  void dispose() {
    liveTvRecordingRevision.removeListener(_onRecordingsChanged);
    _ownersService?.removeListener(_onOwnersChanged);
    _headerFocus.dispose();
    _myRowFocus.dispose();
    _vm.removeListener(_onChanged);
    _scheduleVm.removeListener(_onChanged);
    _seriesVm.removeListener(_onChanged);
    _vm.dispose();
    _scheduleVm.dispose();
    _seriesVm.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      RequestInitialFocus(child: _buildScreenContent(context));

  Widget _buildScreenContent(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: _buildContent(),
      ),
    );
  }

  Widget _buildContent() {
    return Column(
      children: [
        // Lets the screen tell whether focus is still on the header.
        Focus(
          focusNode: _headerFocus,
          canRequestFocus: false,
          skipTraversal: true,
          child: _buildHeader(),
        ),
        Expanded(child: _buildBody()),
      ],
    );
  }

  // A recording can sit in several rows (Recent and TV Series, say), so each
  // is counted once.
  int get _recordingsCount => {
        for (final item in [
          ..._vm.recentRecordings,
          ..._vm.seriesRecordings,
          ..._vm.movieRecordings,
          ..._vm.sportsRecordings,
          ..._vm.kidsRecordings,
          // Can hold older recordings past the other rows' limits.
          if (_mine != null && !_mineOnly) ..._vm.myRecordings,
        ])
          item.id,
      }.length;

  int get _scheduledCount =>
      _scheduleVm.groups.fold(0, (sum, g) => sum + g.items.length);

  Widget _buildHeader() {
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 12),
      child: Row(
        children: [
          Text(
            l10n.recordings,
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          const SizedBox(width: 16),
          // A phone is too narrow for every pill beside the title, so there
          // they wrap onto another line instead of running off the edge.
          Expanded(
            child: Wrap(
              alignment: WrapAlignment.end,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 8,
              runSpacing: 8,
              children: [
                if (_mine != null)
                  Padding(
                    padding: const EdgeInsetsDirectional.only(end: 4),
                    child: _ScopeSwitch(
                      mineLabel: l10n.recordingsScopeMine,
                      everyoneLabel: l10n.recordingsScopeEveryone,
                      mineActive: _scope == _RecordingsScope.mine,
                      onChanged: (mine) => _setScope(
                        mine ? _RecordingsScope.mine : _RecordingsScope.everyone,
                      ),
                    ),
                  ),
                _RecordingsPillButton(
                  label: '${l10n.recordings} ($_recordingsCount)',
                  isActive: _activeTab == _RecordingsTab.recordings,
                  onPressed: () =>
                      setState(() => _activeTab = _RecordingsTab.recordings),
                ),
                _RecordingsPillButton(
                  label: '${l10n.schedule} ($_scheduledCount)',
                  isActive: _activeTab == _RecordingsTab.scheduled,
                  onPressed: () =>
                      setState(() => _activeTab = _RecordingsTab.scheduled),
                ),
                _RecordingsPillButton(
                  label:
                      '${l10n.seriesRecordings} (${_seriesVm.seriesTimers.length})',
                  isActive: _activeTab == _RecordingsTab.series,
                  onPressed: () =>
                      setState(() => _activeTab = _RecordingsTab.series),
                ),
                Padding(
                  padding: const EdgeInsetsDirectional.only(start: 4),
                  child: _RecordingsPillButton(
                    icon: Icons.arrow_back,
                    onPressed: () => Navigator.of(context).maybePop(),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBody() {
    return switch (_activeTab) {
      _RecordingsTab.recordings => _buildRecordingsTab(),
      _RecordingsTab.scheduled => _buildScheduledTab(),
      _RecordingsTab.series => _buildSeriesTab(),
    };
  }

  Widget _buildRecordingsTab() {
    if (_vm.state == RecordingsState.loading) {
      return Center(child: CircularProgressIndicator(color: AppColorScheme.accent));
    }
    if (_vm.state == RecordingsState.error) {
      return Center(child: _buildLoadFailure());
    }
    final l10n = AppLocalizations.of(context);
    final rows = <Widget>[];
    final itemOwners = _itemOwners;
    void addRow(
      String id,
      String title,
      List<RecordingEntry> entries, {
      FocusNode? firstItemFocusNode,
    }) {
      if (entries.isEmpty) {
        return;
      }
      rows.add(
        _RecordingRow(
          // A row appearing above must not hand this one's focus to another.
          key: ValueKey<String>(id),
          title: title,
          entries: entries,
          imageApi: _vm.imageApi,
          onItemFocused: _vm.setFocusedItem,
          onItemTap: _onItemTap,
          onShowTap: _onShowTap,
          ownersOf: itemOwners,
          highlightCurrentUser: !_mineOnly,
          firstItemFocusNode: firstItemFocusNode,
        ),
      );
    }

    // Everyone's view starts with the user's own, so they come first. In
    // Mine every row is already theirs.
    if (_mine != null && !_mineOnly) {
      addRow(
        'mine',
        l10n.myRecordings,
        _vm.myEntries,
        firstItemFocusNode: _myRowFocus,
      );
    }
    addRow(
      'next24h',
      l10n.scheduledInNext24Hours,
      _singles(_vm.scheduledNext24h),
    );
    addRow('recent', l10n.recentRecordings, _vm.recentEntries);
    addRow('series', l10n.tvSeries, _vm.seriesEntries);
    addRow('movies', l10n.movies, _vm.movieEntries);
    addRow('sports', l10n.sports, _vm.sportsEntries);
    addRow('kids', l10n.kids, _vm.kidsEntries);
    if (rows.isEmpty) {
      if (_vm.rowsMissing) return Center(child: _buildLoadFailure());
      return Center(
        child: Text(
          _mineOnly ? l10n.myRecordingsEmpty : l10n.noRecordingsFound,
          style: TextStyle(
            color: AppColorScheme.onBackground.withValues(alpha: 0.5),
          ),
        ),
      );
    }
    return ListView(
      padding: const EdgeInsets.only(bottom: 24),
      children: [
        if (_vm.rowsMissing)
          Padding(
            key: const ValueKey<String>('rowsMissing'),
            padding: const EdgeInsets.fromLTRB(60, 8, 60, 0),
            child: _buildLoadFailure(),
          ),
        ...rows,
      ],
    );
  }

  Widget _buildLoadFailure() {
    final l10n = AppLocalizations.of(context);
    return Wrap(
      spacing: 16,
      runSpacing: 8,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(
          l10n.failedToLoadRecordings,
          style: TextStyle(
            color: AppColorScheme.onBackground.withValues(alpha: 0.7),
          ),
        ),
        _RecordingsPillButton(label: l10n.retry, onPressed: _retryRecordings),
      ],
    );
  }

  Widget _buildScheduledTab() {
    if (_scheduleVm.state == ScheduleState.loading) {
      return Center(child: CircularProgressIndicator(color: AppColorScheme.accent));
    }
    if (_scheduleVm.state == ScheduleState.error) {
      return Center(
        child: Text(
          AppLocalizations.of(context).failedToLoadSchedule,
          style: const TextStyle(color: Colors.white54),
        ),
      );
    }
    if (_scheduleVm.groups.isEmpty) {
      return Center(
        child: Text(
          AppLocalizations.of(context).noScheduledRecordings,
          style: TextStyle(color: Colors.white.withValues(alpha: 0.5)),
        ),
      );
    }
    return ListView(
      padding: const EdgeInsets.only(bottom: 24),
      children: [
        for (final group in _scheduleVm.groups)
          _RecordingRow(
            title: group.dateLabel,
            entries: _singles(group.items),
            imageApi: _scheduleVm.imageApi,
            onItemFocused: _scheduleVm.setFocusedItem,
            onItemTap: (item) => _cancelTimer(item),
            ownersOf: _itemOwners,
            highlightCurrentUser: !_mineOnly,
          ),
      ],
    );
  }

  Widget _buildSeriesTab() {
    if (_seriesVm.state == SeriesRecordingsState.loading) {
      return Center(child: CircularProgressIndicator(color: AppColorScheme.accent));
    }
    if (_seriesVm.state == SeriesRecordingsState.error) {
      return Center(
        child: Text(
          AppLocalizations.of(context).failedToLoadSeriesRecordings,
          style: const TextStyle(color: Colors.white54),
        ),
      );
    }
    if (_seriesVm.seriesTimers.isEmpty) {
      return Center(
        child: Text(
          AppLocalizations.of(context).noSeriesRecordings,
          style: TextStyle(color: Colors.white.withValues(alpha: 0.5)),
        ),
      );
    }
    final seriesOwners = _ownersFor;
    return ListView(
      padding: const EdgeInsets.only(bottom: 24),
      children: [
        _SeriesTimerRow(
          timers: _seriesVm.seriesTimers,
          onItemFocused: _seriesVm.setFocusedTimer,
          onItemTap: (timer) => _showSeriesTimerOptions(timer),
          ownersOf: seriesOwners == null
              ? null
              : (timer) => seriesOwners(OwnedKind.series, timer.id),
          highlightCurrentUser: !_mineOnly,
        ),
      ],
    );
  }

  Future<void> _cancelTimer(RecordingItem item) async {
    if (!canManageLiveTv()) return;
    final l10n = AppLocalizations.of(context);
    // Other owners get the shared warning in place of this question.
    final confirmed = await confirmRecordingCancel(
      context,
      OwnedKind.timer,
      item.timerId,
      confirm: () async => await _askCancelTimer(item) == true,
    );
    if (confirmed && mounted) {
      try {
        await _scheduleVm.cancelTimer(
          item.timerId ?? (throw StateError('No timer for ${item.name}')),
        );
      } catch (_) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(l10n.failedToCancelRecording)),
          );
        }
      }
    }
  }

  Future<bool?> _askCancelTimer(RecordingItem item) {
    final l10n = AppLocalizations.of(context);
    return showFocusRestoringDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog.adaptive(
        backgroundColor: const Color(0xFF1A1A2E),
        title: Text(l10n.cancelRecording, style: const TextStyle(color: Colors.white)),
        content: Text(
          l10n.cancelScheduledRecordingOf(item.name),
          style: TextStyle(color: Colors.white.withValues(alpha: 0.8)),
        ),
        actions: [
          adaptiveDialogAction(
            onPressed: () => Navigator.of(ctx, rootNavigator: true).pop(false),
            child: Text(l10n.no),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx, rootNavigator: true).pop(true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: Text(l10n.yesCancel),
          ),
        ],
      ),
    );
  }

  Future<void> _showSeriesTimerOptions(SeriesTimerItem timer) async {
    if (!canManageLiveTv()) return;
    final option = await showSeriesTimerOptionsDialog(
      context: context,
      name: timer.name,
      subtitle: timer.subtitle,
      seriesTimerId: timer.id,
    );
    if (!mounted) return;
    switch (option) {
      case SeriesTimerOption.changeSettings:
        await _changeSeriesTimer(timer);
      case SeriesTimerOption.join:
        await _joinSeriesTimer(timer);
      case SeriesTimerOption.cancel:
        await _cancelSeriesTimer(timer);
      case null:
        break;
    }
  }

  Future<void> _changeSeriesTimer(SeriesTimerItem timer) async {
    final l10n = AppLocalizations.of(context);
    try {
      final changed = await changeSeriesRecordingEpisodes(
        context: context,
        liveTvApi: GetIt.instance<MediaServerClient>().liveTvApi,
        seriesTimerId: timer.id,
      );
      if (!changed || !mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.seriesRecordingUpdated)),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.failedToUpdateSeriesRecording)),
      );
    }
  }

  Future<void> _joinSeriesTimer(SeriesTimerItem timer) async {
    final l10n = AppLocalizations.of(context);
    try {
      await joinRecording(OwnedKind.series, timer.id);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.seriesSetToRecord)),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.unableToCreateSeriesRecording)),
      );
    }
  }

  Future<void> _cancelSeriesTimer(SeriesTimerItem timer) async {
    final l10n = AppLocalizations.of(context);
    // Other owners get the shared warning in place of this question.
    final confirmed = await confirmRecordingCancel(
      context,
      OwnedKind.series,
      timer.id,
      confirm: () async => await _askCancelSeriesTimer(timer) == true,
    );
    if (confirmed && mounted) {
      try {
        await _seriesVm.cancelSeriesTimer(timer.id);
      } catch (_) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(l10n.failedToCancelSeriesRecording)),
          );
        }
      }
    }
  }

  Future<bool?> _askCancelSeriesTimer(SeriesTimerItem timer) {
    final l10n = AppLocalizations.of(context);
    return showFocusRestoringDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog.adaptive(
        backgroundColor: const Color(0xFF1A1A2E),
        title: Text(l10n.cancelSeriesRecordingQuestion, style: const TextStyle(color: Colors.white)),
        content: Text(
          l10n.stopRecordingName(timer.name),
          style: TextStyle(color: Colors.white.withValues(alpha: 0.8)),
        ),
        actions: [
          adaptiveDialogAction(
            onPressed: () => Navigator.of(ctx, rootNavigator: true).pop(false),
            child: Text(l10n.no),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx, rootNavigator: true).pop(true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: Text(l10n.yesCancel),
          ),
        ],
      ),
    );
  }

  void _onItemTap(RecordingItem item) {
    context.push(Destinations.itemDetail.replaceFirst(':itemId', item.id));
  }

  void _onShowTap(RecordingGroup group) {
    context.push(Destinations.item(group.seriesId));
  }
}

class _SeriesTimerRow extends StatelessWidget {
  final List<SeriesTimerItem> timers;
  final ValueChanged<SeriesTimerItem> onItemFocused;
  final ValueChanged<SeriesTimerItem> onItemTap;

  /// The owners each card's badge shows, or null for no badges.
  final List<RecordingOwner> Function(SeriesTimerItem)? ownersOf;
  final bool highlightCurrentUser;

  const _SeriesTimerRow({
    required this.timers,
    required this.onItemFocused,
    required this.onItemTap,
    this.ownersOf,
    this.highlightCurrentUser = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: SizedBox(
        height: liveTvRowStripHeight,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: liveTvRowStripPadding,
          itemCount: timers.length,
          separatorBuilder: (_, _) => const SizedBox(width: 12),
          itemBuilder: (context, index) {
            final timer = timers[index];
            return _SeriesTimerCard(
              timer: timer,
              owners: ownersOf?.call(timer),
              highlightCurrentUser: highlightCurrentUser,
              onFocused: () => onItemFocused(timer),
              onTap: () => onItemTap(timer),
            );
          },
        ),
      ),
    );
  }
}

class _SeriesTimerCard extends StatefulWidget {
  final SeriesTimerItem timer;
  /// Null without the plugin: no badge, and the card as it always was.
  final List<RecordingOwner>? owners;
  final bool highlightCurrentUser;
  final VoidCallback onFocused;
  final VoidCallback onTap;

  const _SeriesTimerCard({
    required this.timer,
    this.owners,
    this.highlightCurrentUser = false,
    required this.onFocused,
    required this.onTap,
  });

  @override
  State<_SeriesTimerCard> createState() => _SeriesTimerCardState();
}

class _SeriesTimerCardState extends State<_SeriesTimerCard> with FocusStateMixin {
  @override
  Widget build(BuildContext context) {
    final cardExpansion =
        GetIt.instance<UserPreferences>().get(UserPreferences.cardFocusExpansion);
    final scale = cardExpansion && showFocusBorder ? 1.08 : 1.0;
    final alpha = showFocusBorder ? 1.0 : 0.75;
    final focusColor = Color(
      GetIt.instance<UserPreferences>().get(UserPreferences.focusColor).colorValue,
    );

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setHovered(true),
      onExit: (_) => setHovered(false),
      child: Focus(
        onFocusChange: (focused) {
          setFocused(focused);
          if (focused) widget.onFocused();
        },
        onKeyEvent: (_, event) {
          if (isActivateKey(event)) {
            widget.onTap();
            return KeyEventResult.handled;
          }
          return KeyEventResult.ignored;
        },
        child: GestureDetector(
          onTap: widget.onTap,
          child: AnimatedScale(
            scale: scale,
            duration: const Duration(milliseconds: 150),
            child: Opacity(
              opacity: alpha,
              child: SizedBox(
                width: 200,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 200,
                      height: 112,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.06),
                        borderRadius: AppRadius.circular(4),
                        border: showFocusBorder
                            ? Border.fromBorderSide(
                                ThemeRegistry.active.borders.focusBorder.copyWith(
                                  color: focusColor,
                                ),
                              )
                            : null,
                      ),
                      child: _withOwnerBadge(
                        owners: widget.owners,
                        highlightCurrentUser: widget.highlightCurrentUser,
                        child: Center(
                          child: Icon(
                            Icons.fiber_smart_record,
                            size: 48,
                            color: showFocusBorder
                                ? AppColorScheme.onBackground.withValues(alpha: 0.4)
                                : AppColorScheme.onBackground.withValues(alpha: 0.15),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      widget.timer.name,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (widget.timer.subtitle.isNotEmpty)
                      Text(
                        widget.timer.subtitle,
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.white.withValues(alpha: 0.5),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The owner badge in the thumbnail's bottom-right corner, clear of the
/// incomplete badge top-left, sized from the thumbnail's actual width.
/// [owners] is null without the plugin, which leaves [child] as it was; the
/// layout is otherwise the same with or without owners, so the artwork isn't
/// rebuilt when they arrive.
Widget _withOwnerBadge({
  required List<RecordingOwner>? owners,
  required bool highlightCurrentUser,
  required Widget child,
}) {
  if (owners == null) return child;
  return LayoutBuilder(
    builder: (context, constraints) {
      final width = constraints.maxWidth.isFinite ? constraints.maxWidth : 0.0;
      final inset = width * 0.03;
      return Stack(
        fit: StackFit.expand,
        children: [
          child,
          if (owners.isNotEmpty)
            Positioned(
              right: inset,
              bottom: inset,
              child: RecordingOwnerBadge(
                owners: owners,
                cardWidth: width,
                highlightCurrentUser: highlightCurrentUser,
              ),
            ),
        ],
      );
    },
  );
}

/// Mine | Everyone, styled as a pair of pills on one track so it reads as a
/// switch rather than two more tabs. Each half takes focus on its own.
class _ScopeSwitch extends StatelessWidget {
  final String mineLabel;
  final String everyoneLabel;
  final bool mineActive;
  final ValueChanged<bool> onChanged;

  const _ScopeSwitch({
    required this.mineLabel,
    required this.everyoneLabel,
    required this.mineActive,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: AppColorScheme.onBackground.withValues(alpha: 0.10),
        borderRadius: AppRadius.circular(22),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _RecordingsPillButton(
            label: mineLabel,
            isActive: mineActive,
            quiet: true,
            onPressed: () => onChanged(true),
          ),
          _RecordingsPillButton(
            label: everyoneLabel,
            isActive: !mineActive,
            quiet: true,
            onPressed: () => onChanged(false),
          ),
        ],
      ),
    );
  }
}

class _RecordingsPillButton extends StatefulWidget {
  final String? label;
  final IconData? icon;
  final bool isActive;
  final VoidCallback? onPressed;

  /// No fill while inactive, for a half of [_ScopeSwitch] on its track.
  final bool quiet;

  const _RecordingsPillButton({
    this.label,
    this.icon,
    this.isActive = false,
    this.onPressed,
    this.quiet = false,
  });

  @override
  State<_RecordingsPillButton> createState() => _RecordingsPillButtonState();
}

class _RecordingsPillButtonState extends State<_RecordingsPillButton> {
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    final active = _focused || widget.isActive;
    return Material(
      color: Colors.transparent,
      borderRadius: AppRadius.circular(20),
      child: InkWell(
        onTap: widget.onPressed,
        borderRadius: AppRadius.circular(20),
        focusColor: Colors.transparent,
        hoverColor: Colors.white.withValues(alpha: 0.05),
        splashColor: Colors.white24,
        highlightColor: Colors.transparent,
        onFocusChange: (f) {
          if (_focused != f) setState(() => _focused = f);
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
          decoration: BoxDecoration(
            color: active
                ? AppColorScheme.accent.withValues(alpha: _focused ? 1.0 : 0.7)
                : widget.quiet
                ? Colors.transparent
                : Colors.white.withValues(alpha: 0.10),
            borderRadius: AppRadius.circular(20),
          ),
          child: widget.icon != null
              ? Icon(widget.icon, color: Colors.white.withValues(alpha: active ? 1.0 : 0.8), size: 18)
              : Text(
                  widget.label ?? '',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: active ? 1.0 : 0.8),
                    fontSize: 13,
                  ),
                ),
        ),
      ),
    );
  }
}

// A focused card grows by its focus expansion (about 8%), so the strip leaves
// room above and below it. Without it the list clips the card's top edge and
// focus outline.
const double _rowStripFocusRoom = 8;
const double liveTvRowStripHeight = 160 + 2 * _rowStripFocusRoom;
const EdgeInsets liveTvRowStripPadding = EdgeInsets.symmetric(
  horizontal: 60,
  vertical: _rowStripFocusRoom,
);

class _RecordingRow extends StatefulWidget {
  final String title;
  final List<RecordingEntry> entries;
  final ImageApi imageApi;
  final ValueChanged<RecordingItem> onItemFocused;
  final ValueChanged<RecordingItem> onItemTap;
  final ValueChanged<RecordingGroup>? onShowTap;

  /// The owners each card's badge shows, or null for no badges.
  final List<RecordingOwner> Function(RecordingItem)? ownersOf;
  final bool highlightCurrentUser;

  /// Given to the first card, so the screen can land focus on this row.
  final FocusNode? firstItemFocusNode;

  const _RecordingRow({
    super.key,
    required this.title,
    required this.entries,
    required this.imageApi,
    required this.onItemFocused,
    required this.onItemTap,
    this.onShowTap,
    this.ownersOf,
    this.highlightCurrentUser = false,
    this.firstItemFocusNode,
  });

  @override
  State<_RecordingRow> createState() => _RecordingRowState();
}

class _RecordingRowState extends State<_RecordingRow> {
  List<String> _keys = const [];
  Map<String, int> _indexes = const {};
  final _aliases = <String, String>{};
  String? _focusedKey;
  Set<String> _focusedIds = const {};
  FocusNode? _focusedNode;
  String? _nodeKey;

  @override
  void initState() {
    super.initState();
    _updateKeys();
  }

  @override
  void didUpdateWidget(_RecordingRow oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.entries, widget.entries)) _updateKeys();
  }

  static String _normalizeId(String id) => id.replaceAll('-', '').toLowerCase();

  static String _ownKey(RecordingEntry entry) => switch (entry) {
    RecordingGroup(:final seriesId) => 'show:${_normalizeId(seriesId)}',
    SingleRecording(:final item) =>
      item.timerId != null ? 'timer:${item.timerId}' : 'item:${item.id}',
  };

  static List<RecordingItem> _itemsOf(RecordingEntry entry) => switch (entry) {
    RecordingGroup(:final items) => items,
    SingleRecording(:final item) => [item],
  };

  void _updateKeys() {
    final own = [for (final entry in widget.entries) _ownKey(entry)];
    // A key another card took over stays with that card while it is here, even
    // when the card it came from is back.
    _aliases.removeWhere((ownKey, _) => !own.contains(ownKey));
    final taken = {for (final ownKey in own) ?_aliases[ownKey]};
    final used = <String>{};
    final keys = <String>[];
    for (final ownKey in own) {
      final alias = _aliases[ownKey];
      var key = alias ?? ownKey;
      while ((alias == null && taken.contains(key)) || !used.add(key)) {
        key = '$key#';
      }
      keys.add(key);
    }
    // When the focused card is gone, the one now holding its recording, or
    // else in its place, takes over its key so focus isn't dropped with it.
    final focused = _focusedKey;
    if (focused != null && keys.isNotEmpty && !used.contains(focused)) {
      final was = _keys.indexOf(focused);
      if (was >= 0) {
        final heir = widget.entries.indexWhere(
          (entry) => _itemsOf(entry).any((i) => _focusedIds.contains(i.id)),
        );
        final at = heir >= 0 ? heir : was.clamp(0, keys.length - 1);
        _aliases[own[at]] = focused;
        keys[at] = focused;
      }
    }
    _keys = keys;
    _indexes = {for (var i = 0; i < keys.length; i++) keys[i]: i};
  }

  /// The card that holds [_RecordingRow.firstItemFocusNode].
  String? _focusNodeKey() {
    if (widget.firstItemFocusNode == null) return null;
    // Moving the node while this row holds the screen's focus, even under
    // another page, would move or drop that focus.
    final focused = _focusedNode;
    if (focused == null || focused.enclosingScope?.focusedChild != focused) {
      _nodeKey = _keys.firstOrNull;
    }
    return _nodeKey;
  }

  /// Every owner of any of [items], the newest recording's first.
  List<RecordingOwner>? _combinedOwners(List<RecordingItem> items) {
    final ownersOf = widget.ownersOf;
    if (ownersOf == null) return null;
    final seen = <String>{};
    return [
      for (final item in items)
        for (final owner in ownersOf(item))
          if (seen.add(_normalizeId(owner.userId))) owner,
    ];
  }

  void _onCardFocused(String key, RecordingEntry entry) {
    _focusedKey = key;
    final items = _itemsOf(entry);
    _focusedIds = {for (final item in items) item.id};
    _focusedNode = FocusManager.instance.primaryFocus;
    widget.onItemFocused(items.first);
  }

  Widget _buildCard(
    BuildContext context,
    RecordingEntry entry,
    String key,
    FocusNode? focusNode,
  ) {
    switch (entry) {
      case SingleRecording(:final item):
        return _RecordingCard(
          key: ValueKey<String>(key),
          title: item.name,
          subtitle: item.subtitle,
          imageUrl: item.imageUrl(widget.imageApi),
          incompleteItemId: item.id,
          owners: widget.ownersOf?.call(item),
          highlightCurrentUser: widget.highlightCurrentUser,
          focusNode: focusNode,
          onFocused: () => _onCardFocused(key, entry),
          onTap: () => widget.onItemTap(item),
        );
      case RecordingGroup(:final name, :final items, :final complete):
        return _RecordingCard(
          key: ValueKey<String>(key),
          title: name,
          subtitle: complete
              ? AppLocalizations.of(context).recordingsCount(items.length)
              : '',
          imageUrl: entry.imageUrl(widget.imageApi),
          isShow: true,
          owners: _combinedOwners(items),
          highlightCurrentUser: widget.highlightCurrentUser,
          focusNode: focusNode,
          onFocused: () => _onCardFocused(key, entry),
          onTap: () => widget.onShowTap?.call(entry),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final nodeKey = _focusNodeKey();
    return RevealOnFocus(
      child: Padding(
        padding: const EdgeInsets.only(top: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 60, bottom: 8),
              child: Text(
                widget.title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
            SizedBox(
              height: liveTvRowStripHeight,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: liveTvRowStripPadding,
                itemCount: widget.entries.length,
                findItemIndexCallback: (key) =>
                    _indexes[(key as ValueKey<String>).value],
                separatorBuilder: (_, _) => const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  final key = _keys[index];
                  return _buildCard(
                    context,
                    widget.entries[index],
                    key,
                    key == nodeKey ? widget.firstItemFocusNode : null,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RecordingCard extends StatefulWidget {
  final String title;
  final String subtitle;
  final String? imageUrl;

  /// The recording the Incomplete badge asks about; a show card has none.
  final String? incompleteItemId;

  /// A show's card, drawn as a stack.
  final bool isShow;

  /// Null without the plugin: no badge, and the card as it always was.
  final List<RecordingOwner>? owners;
  final bool highlightCurrentUser;
  final FocusNode? focusNode;
  final VoidCallback onFocused;
  final VoidCallback onTap;

  const _RecordingCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.imageUrl,
    this.incompleteItemId,
    this.isShow = false,
    this.owners,
    this.highlightCurrentUser = false,
    this.focusNode,
    required this.onFocused,
    required this.onTap,
  });

  @override
  State<_RecordingCard> createState() => _RecordingCardState();
}

const Size _thumbSize = Size(200, 112);

// Each card of a show's stack sits this far from the one behind it. The whole
// stack takes a thumbnail's space, so nothing clips when the card grows.
const Offset _stackStep = Offset(8, 4.5);
const Size _stackCardSize = Size(184, 103);

class _RecordingCardState extends State<_RecordingCard> with FocusStateMixin {

  @override
  Widget build(BuildContext context) {
    final cardExpansion =
        GetIt.instance<UserPreferences>().get(UserPreferences.cardFocusExpansion);
    final scale = cardExpansion && showFocusBorder ? 1.08 : 1.0;
    final alpha = showFocusBorder ? 1.0 : 0.75;
    final focusColor = Color(
      GetIt.instance<UserPreferences>().get(UserPreferences.focusColor).colorValue,
    );

    final card = MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setHovered(true),
      onExit: (_) => setHovered(false),
      child: Focus(
        focusNode: widget.focusNode,
        onFocusChange: (focused) {
          setFocused(focused);
          if (focused) widget.onFocused();
        },
        onKeyEvent: (_, event) {
          if (isActivateKey(event)) {
            widget.onTap();
            return KeyEventResult.handled;
          }
          return KeyEventResult.ignored;
        },
        child: GestureDetector(
          onTap: widget.onTap,
          child: AnimatedScale(
            scale: scale,
            duration: const Duration(milliseconds: 150),
            child: Opacity(
              opacity: alpha,
              child: _buildFace(focusColor),
            ),
          ),
        ),
      ),
    );
    // Read as one button. Every card has this, since a card that turns into a
    // show would lose focus if the widgets above its Focus changed.
    return MergeSemantics(child: Semantics(button: true, child: card));
  }

  /// The artwork on top of two blank cards, piled toward the top start corner.
  Widget _buildStack(Color focusColor) {
    Widget place(int depth, Widget card) => PositionedDirectional(
      start: _stackStep.dx * (2 - depth),
      top: _stackStep.dy * (2 - depth),
      child: card,
    );
    return SizedBox.fromSize(
      size: _thumbSize,
      child: Stack(
        children: [
          place(2, _buildCardBehind(0.22)),
          place(1, _buildCardBehind(0.38)),
          place(0, _buildThumb(_stackCardSize, focusColor)),
        ],
      ),
    );
  }

  // Blank, since repeated artwork runs into the picture in front. Mixed from
  // the theme's own text and surface colours, so it shows in every theme.
  Widget _buildCardBehind(double tint) {
    return SizedBox.fromSize(
      size: _stackCardSize,
      child: DecoratedBox(
        decoration: _stackCardDecoration(
          color: Color.alphaBlend(
            AppColorScheme.onBackground.withValues(alpha: tint),
            AppColorScheme.surface.withValues(alpha: 1),
          ),
        ),
      ),
    );
  }

  BoxDecoration _stackCardDecoration({
    required Color color,
    BoxBorder? border,
  }) => BoxDecoration(
    color: color,
    borderRadius: AppRadius.circular(4),
    border: border,
    boxShadow: const [
      BoxShadow(
        color: Color(0x73000000),
        blurRadius: 4,
        offset: Offset(-1, -1),
      ),
    ],
  );

  Widget _buildFace(Color focusColor) {
    return SizedBox(
      width: 200,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          widget.isShow
              ? _buildStack(focusColor)
              : _buildThumb(_thumbSize, focusColor),
          const SizedBox(height: 5),
          Text(
            widget.title,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: Colors.white,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          if (widget.subtitle.isNotEmpty)
            Text(
              widget.subtitle,
              style: TextStyle(
                fontSize: 11,
                color: Colors.white.withValues(alpha: 0.5),
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
        ],
      ),
    );
  }

  Widget _buildThumb(Size size, Color focusColor) {
    final focusBorder = showFocusBorder
        ? Border.fromBorderSide(
            ThemeRegistry.active.borders.focusBorder.copyWith(
              color: focusColor,
            ),
          )
        : null;
    return Container(
      width: size.width,
      height: size.height,
      decoration: widget.isShow
          ? _stackCardDecoration(
              color: AppColorScheme.surface.withValues(alpha: 1),
              border: focusBorder,
            )
          : BoxDecoration(
              color: Colors.white.withValues(alpha: 0.06),
              borderRadius: AppRadius.circular(4),
              border: focusBorder,
            ),
      clipBehavior: Clip.antiAlias,
      child: _withOwnerBadge(
        owners: widget.owners,
        highlightCurrentUser: widget.highlightCurrentUser,
        child: Stack(
          fit: StackFit.expand,
          children: [
            _buildImage(size),
            Positioned(
              top: 6,
              left: 6,
              child: IncompleteRecordingBadge(itemId: widget.incompleteItemId),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImage(Size size) {
    if (widget.imageUrl != null) {
      return OfflineAwareImage(
        imageUrl: widget.imageUrl!,
        fit: BoxFit.cover,
        width: size.width,
        height: size.height,
      );
    }
    return Center(
      child: Icon(
        Icons.fiber_dvr,
        size: 48,
        color: Colors.white.withValues(alpha: 0.2),
      ),
    );
  }
}
