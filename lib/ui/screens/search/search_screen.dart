import 'dart:async';

import 'package:custom_tv_text_field/custom_tv_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:server_core/server_core.dart';

import '../../../data/models/aggregated_item.dart';
import '../../../data/offline/connectivity_aware_media_server_client.dart';
import '../../../data/repositories/multi_server_repository.dart';
import '../../../data/repositories/search_repository.dart';
import '../../../data/repositories/seerr_repository.dart';
import '../../../data/services/plugin_sync_service.dart';
import '../../../data/services/recent_searches_store.dart';
import '../../../data/services/remote_search_session.dart';
import '../../../data/services/seerr/seerr_api_models.dart';
import '../../../data/services/voice_search_controller.dart';
import '../../../data/utils/merged_copies.dart';
import '../../../data/viewmodels/search_view_model.dart';
import '../../../preference/preference_constants.dart';
import '../../../preference/user_preferences.dart';
import '../../../preference/seerr_preferences.dart';
import '../../navigation/destinations.dart';
import '../../navigation/route_lifecycle_observer.dart';
import '../../../util/artwork_request_size.dart';
import '../../../util/platform_detection.dart';
import '../../../util/game_library.dart';
import '../../../util/focus/dpad_keys.dart';
import '../../../l10n/app_localizations.dart';
import '../../util/error_message.dart';
import '../../util/search_group_title_localizer.dart';
import '../../../util/focus/grid_focus_node_mixin.dart';
import '../../../util/focus/row_focus_coordinator.dart';
import '../../widgets/bottom_nav/bottom_navbar.dart';
import '../../widgets/library_row.dart';
import '../../widgets/media_card.dart';
import '../../widgets/merged_copy_picker.dart';
import '../../widgets/navigation_layout.dart';
import '../../widgets/focus/context_action.dart';
import '../../widgets/focus/context_menu_sheet.dart';
import '../../widgets/focus/request_initial_focus.dart';
import '../../widgets/scroll_gutter.dart';
import '../../widgets/sliding_pill_tabs.dart';
import '../../widgets/skeleton/skeleton_library_grid.dart';
import 'recent_searches_list.dart';

class SearchScreen extends StatefulWidget {
  final String? initialQuery;
  final String? scopedLibraryId;
  final RemoteSearchSession? remoteSearch;

  /// Opened from the request screens: a search lands on the Requests tab
  /// when it has request results.
  final bool preferRequests;

  /// Starts listening as soon as the screen opens, for Kids Mode's Say it.
  final bool startVoice;

  const SearchScreen({
    super.key,
    this.initialQuery,
    this.scopedLibraryId,
    this.remoteSearch,
    this.preferRequests = false,
    this.startVoice = false,
  });

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen>
    with GridFocusNodeMixin, RouteAware {
  final _searchController = TextEditingController();
  final _voiceFocus = FocusNode();
  final _searchFocus = FocusNode();
  final _searchInputFocus = FocusNode();
  final _recentSearchesKey = GlobalKey<RecentSearchesListState>();
  final _searchTvFieldKey = GlobalKey<CustomTVTextFieldState>();
  final _resultsScrollController = ScrollController();
  // Per-card focus nodes for the All tab's row layout, keyed 'row:col'.
  final Map<String, FocusNode> _allRowNodes = <String, FocusNode>{};
  // Per-row keys so focusing a card can scroll its whole row (title included)
  // into view rather than just the card.
  final Map<String, GlobalKey> _allRowKeys = <String, GlobalKey>{};
  // What each All tab row shows, top to bottom, as of the last build. Nodes
  // and keys go by this rather than the row's position, so a row that arrives
  // late doesn't take focus or scroll position from the rows below it.
  List<String> _allRowIds = const [];
  // The results tab pill is a single focus stop.
  final _tabsFocusNode = FocusNode(debugLabel: 'search_tabs');
  // Vertical focus model: search field, then the tabs pill. Rebuilt each build.
  final _coordinator = RowFocusCoordinator();
  final _voiceController = VoiceSearchController();
  late final SearchViewModel _vm;
  late final SearchRepository _searchRepository;
  late final RecentSearchesStore _recentSearchesStore;
  late final UserPreferences _userPreferences;
  List<String> _recentSearches = const [];
  static const _tmdbPosterBase = 'https://image.tmdb.org/t/p/w342';
  int _selectedTab = 0;
  String? _tabSelectionQuery;
  // Whether the user picked a tab for the current query.
  bool _tabPicked = false;
  // The tabs as of the last results, so the selection stays on its tab when a
  // group arrives late.
  List<String> _shownTabKeys = const [];
  bool _focusTabsAfterResults = false;
  bool _applyingRemoteSearch = false;
  String _lastSearchText = '';

  // Tracks the current grid tab's content so async refreshes can restore focus
  // without stealing it from the search field.
  int _lastGridCount = -1;
  Object? _lastGridFirstId;

  /// The focus node that owns the search field on this platform.
  FocusNode get _fieldNode =>
      PlatformDetection.isTV ? _searchFocus : _searchInputFocus;

  @override
  void initState() {
    super.initState();
    final getIt = GetIt.instance;
    _searchRepository = getIt<SearchRepository>();
    _recentSearchesStore = getIt<RecentSearchesStore>();
    _userPreferences = getIt<UserPreferences>();
    _recentSearches = _recentSearchesStore.recent;
    _vm = SearchViewModel(
      _searchRepository,
      getIt<MediaServerClient>(),
      scopedParentId: widget.scopedLibraryId,
      multiServerRepository: widget.scopedLibraryId == null &&
              _userPreferences.get(UserPreferences.enableMultiServerLibraries) &&
              !shouldUseOfflineCatalog()
          ? getIt<MultiServerRepository>()
          : null,
      pluginSync: getIt.isRegistered<PluginSyncService>()
          ? getIt<PluginSyncService>()
          : null,
    );
    _vm.addListener(_onViewModelChanged);
    _initSeerr();

    if (widget.initialQuery != null && widget.initialQuery!.isNotEmpty) {
      _searchController.text = widget.initialQuery!;
      _vm.searchImmediate(widget.initialQuery!);
    }

    _searchController.addListener(_onSearchTextChanged);
    _voiceFocus.addListener(_onFocusChanged);
    _searchFocus.addListener(_onFocusChanged);
    _fieldNode.addListener(_onFieldLeft);
    _searchInputFocus.addListener(_onFocusChanged);
    _voiceController.addListener(_onVoiceControllerChanged);

    if (widget.startVoice) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _toggleVoiceSearch();
      });
    }

    if (widget.remoteSearch != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        widget.remoteSearch!.attach(_applyRemoteSearch);
        _fieldNode.requestFocus();
      });
    }

    // Let keyboard/remote arrows leave the normal-layout search field.
    if (!PlatformDetection.isTV) {
      _searchInputFocus.onKeyEvent = _onSearchInputKey;
    }
    // Initial focus is granted by the RequestInitialFocus wrapper in build().
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final route = ModalRoute.of(context);
    if (widget.remoteSearch != null && route is PageRoute<dynamic>) {
      pageRouteLifecycleObserver.subscribe(this, route);
    }
  }

  @override
  void didPushNext() => widget.remoteSearch?.close();

  Future<void> _initSeerr() async {
    try {
      final repo = await GetIt.instance.getAsync<SeerrRepository>();
      await repo.ensureInitialized();
      if (repo.isAvailable && mounted) {
        _vm.setSeerrRepository(repo);
        if (_vm.query.isNotEmpty) {
          _vm.searchImmediate(_vm.query);
        }
      }
    } catch (_) {}
  }

  void _onViewModelChanged() {
    final query = _searchController.text.trim();
    final tabKeys = _tabKeys;
    final keptTab = _selectedTab < _shownTabKeys.length
        ? tabKeys.indexOf(_shownTabKeys[_selectedTab])
        : -1;
    final requestsArrived =
        _hasSeerr && !_shownTabKeys.contains('seerr');
    _shownTabKeys = tabKeys;
    if (_tabCount > 0 && query != _tabSelectionQuery) {
      _tabSelectionQuery = query;
      _tabPicked = false;
      _selectedTab = _defaultTab;
    } else if (widget.preferRequests &&
        requestsArrived &&
        !_tabPicked &&
        !_allRowNodes.containsValue(FocusManager.instance.primaryFocus)) {
      // The request results came after the library's. Someone already on a
      // result card stays there.
      _selectedTab = _defaultTab;
    } else if (keptTab >= 0) {
      _selectedTab = keptTab;
    } else if (_selectedTab >= _tabCount) {
      _selectedTab = _tabCount == 0 ? 0 : _defaultTab;
    }
    if (_focusTabsAfterResults && _tabCount > 0) {
      _focusTabsAfterResults = false;
      _selectedTab = _defaultTab;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && _tabsFocusNode.canRequestFocus) {
          _tabsFocusNode.requestFocus();
        }
      });
    }
    _maybeBumpGridVersion();
    _keepFocusedAllCardInView();
    if (mounted) setState(() {});
  }

  // A row that arrives late pushes the rows below it down, which can leave the
  // focused card off screen.
  void _keepFocusedAllCardInView() {
    final focused = FocusManager.instance.primaryFocus;
    if (focused == null || !_allRowNodes.containsValue(focused)) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final cardContext = focused.context;
      if (!mounted || cardContext == null) return;
      unawaited(
        Scrollable.ensureVisible(
          cardContext,
          alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtEnd,
        ),
      );
    });
  }

  // Detect when the current grid tab's content changed (async results arriving)
  // and restore focus into the grid, mirroring library_browse_screen. The guard
  // keeps a debounced refresh from yanking focus off the search field while the
  // user is still typing.
  void _maybeBumpGridVersion() {
    final count = _currentTabItemCount();
    final firstId = _currentGridFirstId();
    if (count == _lastGridCount && firstId == _lastGridFirstId) return;
    _lastGridCount = count;
    _lastGridFirstId = firstId;
    gridContentVersion++;
    cleanupGridFocusNodes(count);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final primary = FocusManager.instance.primaryFocus;
      final inGrid =
          primary != null &&
          gridItemFocusNodes.values.any((n) => identical(n, primary));
      if (primary == null || inGrid) {
        restoreGridFocusIfNeeded();
      }
    });
  }

  Object? _currentGridFirstId() {
    if (_tabIsAll(_selectedTab)) return null;
    if (_tabIsSeerr(_selectedTab)) {
      return _vm.seerrResults.isEmpty ? null : _vm.seerrResults.first.id;
    }
    if (_tabIsGames(_selectedTab)) {
      return _vm.gameResults.isEmpty ? null : _vm.gameResults.first.game.id;
    }
    final gi = _groupIndex(_selectedTab);
    if (gi >= 0 && gi < _vm.results.length) {
      final items = _vm.results[gi].items;
      return items.isEmpty ? null : items.first.id;
    }
    return null;
  }

  void _onSearchTextChanged() {
    if (!_applyingRemoteSearch && _searchController.text != _lastSearchText) {
      widget.remoteSearch?.close();
    }
    _lastSearchText = _searchController.text;
    // An emptied field starts another search.
    if (_lastSearchText.trim().isEmpty) {
      _keptQuery = null;
      _unfinishedSearch = null;
    }
    _vm.searchDebounced(_searchController.text);
    if (mounted) setState(() {});
  }

  Future<List<String>> _fetchKeyboardSuggestions(String query) {
    return _searchRepository.suggest(
      query,
      parentId: widget.scopedLibraryId,
      limit: 5,
    );
  }

  void _applyRemoteSearch(String text) {
    if (!mounted) return;
    _applyingRemoteSearch = true;
    try {
      // A native editor has its own snapshot. Dismiss it before applying phone
      // text so a later native completion can't replace the newer query.
      _searchTvFieldKey.currentState?.closeKeyboard(submit: false);
      _searchController.value = TextEditingValue(
        text: text,
        selection: TextSelection.collapsed(offset: text.length),
      );
    } finally {
      _applyingRemoteSearch = false;
    }
  }

  Future<void> _saveRecentSearch(String query, {String? replacing}) async {
    await _recentSearchesStore.add(query, replacing: replacing);
    if (!mounted) return;
    setState(() {
      _recentSearches = _recentSearchesStore.recent;
    });
  }

  /// Results show while typing, so most searches end by opening one after a
  /// few letters. Its title is what the viewer will recognize later, so that's
  /// kept in place of what they typed.
  void _rememberOpened(String title) => _keepSearch(title);

  /// The text in the field that's already in the recent searches, as typed or
  /// as the title it led to.
  String? _keptQuery;

  /// The line this search added for text that may still be the start of it.
  /// Finishing the search replaces that line, and never one that was there
  /// before.
  String? _unfinishedSearch;

  /// Whether [_unfinishedSearch] is only there because focus left the field.
  bool _keptOnLeaving = false;

  /// Keeps [entry], the text in the field or the title it led to.
  void _keepSearch(String entry, {bool onLeaving = false}) {
    final typed = _searchController.text.trim();
    final unfinished = _unfinishedSearch;
    final finishes =
        unfinished != null &&
        typed.toLowerCase().startsWith(unfinished.toLowerCase());
    final isNew =
        typed == unfinished || !_recentSearchesStore.contains(typed);
    _keptQuery = typed;
    _unfinishedSearch = entry == typed && isNew ? typed : null;
    _keptOnLeaving = onLeaving;
    unawaited(
      _saveRecentSearch(entry, replacing: finishes ? unfinished : null),
    );
  }

  /// Leaving the field keeps what was typed, as submitting it does.
  void _onFieldLeft() {
    if (_fieldNode.hasFocus) return;
    final query = _searchController.text.trim();
    if (query.isEmpty || query == _keptQuery) return;
    _keepSearch(query, onLeaving: true);
  }

  /// The field's X gives up on what was typed. Tab reaches it by leaving the
  /// field, so what that kept goes too.
  void _clearField() {
    final unfinished = _keptOnLeaving ? _unfinishedSearch : null;
    _searchController.clear();
    if (unfinished != null) unawaited(_removeRecentSearch(unfinished));
  }

  Future<void> _removeRecentSearch(String query) async {
    await _recentSearchesStore.remove(query);
    if (!mounted) return;
    setState(() => _recentSearches = _recentSearchesStore.recent);
    if (_recentSearches.isEmpty) _fieldNode.requestFocus();
  }

  Future<void> _clearRecentSearches() async {
    await _recentSearchesStore.clear();
    if (!mounted) return;
    setState(() => _recentSearches = const []);
    _fieldNode.requestFocus();
  }

  void _pickRecentSearch(String query) {
    // The picked row goes away with the list, so focus moves first. A touch
    // screen drops it instead, to keep the keyboard off the results.
    if (PlatformDetection.isMobile) {
      _searchInputFocus.unfocus();
    } else {
      _fieldNode.requestFocus();
    }
    _onSearchSubmitted(query);
  }

  /// Kids Mode leaves them out, here and on the TV keyboard, since they can be
  /// a grown-up's.
  List<String> get _shownRecentSearches =>
      _userPreferences.get(UserPreferences.kidsModeEnabled)
      ? const []
      : _recentSearches;

  bool get _showsRecentSearches =>
      _shownRecentSearches.isNotEmpty &&
      _searchController.text.trim().isEmpty &&
      _vm.state == SearchState.idle;

  bool _focusRecentSearches() =>
      _showsRecentSearches &&
      (_recentSearchesKey.currentState?.focusFirst() ?? false);

  void _onSearchSubmitted(String query) {
    final trimmed = query.trim();
    if (trimmed.isEmpty) return;

    _searchController.text = trimmed;
    _searchController.selection = TextSelection.collapsed(
      offset: trimmed.length,
    );
    _vm.searchImmediate(trimmed);
    _keepSearch(trimmed);

    if (PlatformDetection.isTV) {
      _focusTabsAfterResults = true;
    }
  }

  void _onVoiceControllerChanged() {
    if (mounted) setState(() {});
  }

  void _onFocusChanged() {
    if (_searchFocus.hasFocus || _searchInputFocus.hasFocus) {
      _restoreNavbarToNormalPosition();
    }
    if (mounted) setState(() {});
  }

  void _restoreNavbarToNormalPosition() {
    if (!_resultsScrollController.hasClients ||
        _resultsScrollController.offset <= 0) {
      return;
    }
    _resultsScrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 140),
      curve: Curves.easeOut,
    );
  }

  // Seerr and Games are leading special tabs (when they have results), then the
  // All tab, then the group tabs.
  bool get _hasSeerr => _vm.seerrResults.isNotEmpty;
  bool get _hasGames => _vm.gameResults.isNotEmpty;
  bool get _hasSmart => !_vm.smartResults.isEmpty;

  int get _tabCount {
    final hasContent =
        _vm.results.isNotEmpty || _hasSeerr || _hasGames || _hasSmart;
    return hasContent ? _leadingTabCount + 1 + _vm.results.length : 0;
  }

  // Names the tabs in the order _buildResults labels them.
  List<String> get _tabKeys => _tabCount == 0
      ? const []
      : [
          if (_hasSeerr) 'seerr',
          if (_hasGames) 'games',
          'all',
          for (final group in _vm.results) group.itemTypes.first,
        ];

  // How many special tabs sit before the All tab. This is also the All index.
  int get _leadingTabCount => (_hasSeerr ? 1 : 0) + (_hasGames ? 1 : 0);

  bool _tabIsSeerr(int index) => _hasSeerr && index == 0;

  bool _tabIsGames(int index) => _hasGames && index == (_hasSeerr ? 1 : 0);

  bool _tabIsAll(int index) => index == _leadingTabCount;

  /// The tab a new search lands on: All, or Requests when asked for.
  int get _defaultTab =>
      widget.preferRequests && _hasSeerr ? 0 : _leadingTabCount;

  // The _vm.results index for a group tab, which follow the All tab.
  int _groupIndex(int tab) => tab - _leadingTabCount - 1;

  void _selectTab(int index) {
    if (index == _selectedTab) return;
    _tabPicked = true;
    setState(() => _selectedTab = index);
    cleanupGridFocusNodes(_currentTabItemCount());
    _lastGridCount = -1;
    _lastGridFirstId = null;
    if (_resultsScrollController.hasClients) {
      _resultsScrollController.jumpTo(0);
    }
  }

  // Moves focus up/down between the search field and the tabs pill, falling
  // back to the navbar at the top edge. Mirrors book_browse_screen.
  bool _moveVertical(int fromIndex, bool isUp) {
    if (_coordinator.moveVertical(fromIndex: fromIndex, isUp: isUp)) {
      return true;
    }
    if (isUp) {
      final focusNavbar = NavigationLayout.focusNavbarNotifier.value;
      if (focusNavbar != null) {
        focusNavbar();
        return true;
      }
    }
    return false;
  }

  void _focusFirstResult() {
    if (_tabIsAll(_selectedTab)) {
      _focusAllCard(0, 0);
    } else {
      _focusGridCell(0);
    }
  }

  void _ensureVisibleNode(FocusNode node) {
    final nodeContext = node.context;
    if (nodeContext == null) return;
    unawaited(
      Scrollable.ensureVisible(
        nodeContext,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        alignment: 0.2,
        alignmentPolicy: ScrollPositionAlignmentPolicy.explicit,
      ),
    );
  }

  void _focusGridCell(int index) {
    final node = getGridItemFocusNode(index);
    if (node.context != null) {
      node.requestFocus();
      _ensureVisibleNode(node);
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final target = getGridItemFocusNode(index);
      if (target.canRequestFocus) {
        target.requestFocus();
        _ensureVisibleNode(target);
      }
    });
  }

  KeyEventResult _onGridKey({
    required int index,
    required int columns,
    required int count,
    required KeyEvent event,
  }) {
    if (!event.isActionable) return KeyEventResult.ignored;
    final key = event.logicalKey;
    final column = index % columns;

    if (key.isLeftKey) {
      if (column == 0) {
        if (event is KeyDownEvent) {
          return _tryFocusSidebar()
              ? KeyEventResult.handled
              : KeyEventResult.ignored;
        }
        return KeyEventResult.ignored;
      }
      _focusGridCell(index - 1);
      return KeyEventResult.handled;
    }
    if (key.isRightKey) {
      if (column == columns - 1 || index >= count - 1) {
        return KeyEventResult.handled;
      }
      _focusGridCell(index + 1);
      return KeyEventResult.handled;
    }
    if (key.isUpKey) {
      if (index < columns) {
        _tabsFocusNode.requestFocus();
        return KeyEventResult.handled;
      }
      _focusGridCell(index - columns);
      return KeyEventResult.handled;
    }
    if (key.isDownKey) {
      final target = index + columns;
      if (target >= count) return KeyEventResult.handled;
      _focusGridCell(target);
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  bool _tryFocusSidebar() {
    if (_userPreferences.get(UserPreferences.navbarPosition) !=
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

  bool _tryFocusNavbar() {
    final focusNavbar = NavigationLayout.focusNavbarNotifier.value;
    if (focusNavbar != null) {
      focusNavbar();
      return true;
    }
    return FocusScope.of(context).previousFocus();
  }

  void _applyVoiceSearchResult(String result, {required bool isFinal}) {
    final query = result.trim();
    _searchController.text = query;
    _searchController.selection = TextSelection.collapsed(offset: query.length);

    if (query.isEmpty) {
      _vm.searchDebounced('');
    } else if (isFinal) {
      _vm.searchImmediate(query);
    } else {
      _vm.searchDebounced(query);
    }

    if (!isFinal) return;

    if (query.isNotEmpty) {
      _keepSearch(query);
    }

    if (mounted) {
      if (PlatformDetection.isTV) {
        _searchFocus.requestFocus();
      } else {
        _searchInputFocus.requestFocus();
      }
    }
    if (mounted) {
      setState(() {});
    }
  }

  String _voiceLocaleCode(BuildContext context) {
    final appLocale = Localizations.localeOf(context);
    final deviceLocale = WidgetsBinding.instance.platformDispatcher.locale;
    // Recognizers pick their language pack by region, so a bare app language
    // like en borrows the device's region when the languages match.
    final locale =
        (appLocale.countryCode ?? '').isEmpty &&
            deviceLocale.languageCode == appLocale.languageCode
        ? deviceLocale
        : appLocale;
    final languageCode = locale.languageCode.trim();
    final countryCode = locale.countryCode?.trim();

    if (languageCode.isEmpty) {
      return 'en_US';
    }
    if (countryCode == null || countryCode.isEmpty) {
      return languageCode;
    }
    return '${languageCode}_$countryCode';
  }

  @override
  void dispose() {
    pageRouteLifecycleObserver.unsubscribe(this);
    widget.remoteSearch?.close();
    _vm.removeListener(_onViewModelChanged);
    _searchController.removeListener(_onSearchTextChanged);
    _voiceFocus.removeListener(_onFocusChanged);
    _searchFocus.removeListener(_onFocusChanged);
    _fieldNode.removeListener(_onFieldLeft);
    _searchInputFocus.removeListener(_onFocusChanged);
    _voiceController.removeListener(_onVoiceControllerChanged);
    _voiceController.dispose();
    _voiceFocus.dispose();
    _searchFocus.dispose();
    _searchInputFocus.dispose();
    _resultsScrollController.dispose();
    _tabsFocusNode.dispose();
    for (final node in _allRowNodes.values) {
      node.dispose();
    }
    _allRowNodes.clear();
    disposeGridFocusNodes();
    _vm.dispose();
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _toggleVoiceSearch() async {
    final l10n = AppLocalizations.of(context);

    if (_voiceController.isListening) {
      await _voiceController.stopListening();
      return;
    }

    FocusManager.instance.primaryFocus?.unfocus();

    final startResult = await _voiceController.startListening(
      localeCode: _voiceLocaleCode(context),
      onText: (text, {required isFinal}) {
        _applyVoiceSearchResult(text, isFinal: isFinal);
      },
      onError: () => _showVoiceSearchError(_voiceErrorMessage(l10n)),
    );

    if (!mounted) return;

    switch (startResult) {
      case VoiceSearchStartResult.listeningStarted:
        return;
      case VoiceSearchStartResult.permissionDeniedPermanently:
        _showVoiceSearchError(
          _voiceErrorMessage(l10n),
          showSettingsAction: true,
        );
        return;
      case VoiceSearchStartResult.permissionDenied:
      case VoiceSearchStartResult.unavailable:
      case VoiceSearchStartResult.failed:
        _showVoiceSearchError(_voiceErrorMessage(l10n));
        return;
    }
  }

  String _voiceErrorMessage(AppLocalizations l10n) {
    final code = (_voiceController.lastErrorCode ?? '').toLowerCase();
    if (_voiceController.permissionPermanentlyDenied ||
        code.contains('permission_permanently_denied')) {
      return l10n.voiceSearchPermissionPermanentlyDenied;
    }
    if (_voiceController.permissionDenied ||
        code.contains('permission_denied')) {
      return l10n.voiceSearchPermissionRequired;
    }
    if (code.contains('error_no_match')) {
      return l10n.voiceSearchNoMatch;
    }
    if (code.contains('error_speech_timeout')) {
      return l10n.voiceSearchNoSpeechDetected;
    }
    if (code.contains('error_audio')) {
      return l10n.voiceSearchMicrophoneError;
    }
    if (code.contains('error_network')) {
      return l10n.voiceSearchNeedsInternet;
    }
    if (code.contains('error_busy') || code.contains('error_client')) {
      return l10n.voiceSearchServiceBusy;
    }
    if (code == 'speech_unavailable') {
      return l10n.speechRecognitionUnavailable;
    }
    return l10n.voiceSearchUnavailable;
  }

  /// Starting voice search takes focus from everything and only a result gives
  /// it back, so on TV a failed start or a recognizer error would leave the
  /// D-pad with nothing focused. Hands it back to the mic button unless
  /// something else took it or another screen covers this one.
  void _restoreFocusAfterVoiceFailure() {
    if (!mounted || !PlatformDetection.isTV) return;
    if (ModalRoute.of(context)?.isCurrent == false) return;
    final current = FocusManager.instance.primaryFocus;
    if (current != null && current is! FocusScopeNode) return;
    _voiceFocus.requestFocus();
  }

  void _showVoiceSearchError(
    String message, {
    bool showSettingsAction = false,
  }) async {
    if (!mounted) return;
    _restoreFocusAfterVoiceFailure();

    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    final controller = messenger.showSnackBar(
      SnackBar(
        content: Text(message),
        action: showSettingsAction
            ? SnackBarAction(
                label: AppLocalizations.of(context).settings,
                onPressed: () {
                  openAppSettings();
                },
              )
            : null,
      ),
    );

    // A screen reader can keep the snackbar from auto-dismissing, so close this
    // specific snackbar if it's still up after a delay rather than whatever is
    // current then.
    await controller.closed.timeout(
      const Duration(seconds: 5),
      onTimeout: () {
        controller.close();
        return SnackBarClosedReason.hide;
      },
    );
  }

  KeyEventResult _onVoiceKey(FocusNode node, KeyEvent event) {
    if (!PlatformDetection.isTV) {
      if (isActivateKey(event)) {
        _toggleVoiceSearch();
        return KeyEventResult.handled;
      }
      return KeyEventResult.ignored;
    }
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
      return KeyEventResult.ignored;
    }
    if (event.logicalKey.isUpKey) {
      if (_userPreferences.get(UserPreferences.navbarPosition) ==
          NavbarPosition.top) {
        return _tryFocusNavbar()
            ? KeyEventResult.handled
            : KeyEventResult.ignored;
      }
      return KeyEventResult.handled;
    }
    if (event.logicalKey == LogicalKeyboardKey.arrowLeft) {
      _searchFocus.requestFocus();
      return KeyEventResult.handled;
    }
    if (event.logicalKey == LogicalKeyboardKey.enter ||
        event.logicalKey == LogicalKeyboardKey.select) {
      _toggleVoiceSearch();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  KeyEventResult _onSearchKey(FocusNode node, KeyEvent event) {
    if (!PlatformDetection.isTV) return KeyEventResult.ignored;
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
      return KeyEventResult.ignored;
    }
    if (event.logicalKey.isUpKey) {
      if (_userPreferences.get(UserPreferences.navbarPosition) ==
          NavbarPosition.top) {
        return _tryFocusNavbar()
            ? KeyEventResult.handled
            : KeyEventResult.ignored;
      }
      return KeyEventResult.handled;
    }
    if (event.logicalKey.isDownKey) {
      if (_tabCount == 0) {
        return _focusRecentSearches()
            ? KeyEventResult.handled
            : KeyEventResult.ignored;
      }
      _tabsFocusNode.requestFocus();
      return KeyEventResult.handled;
    }
    if (event.logicalKey == LogicalKeyboardKey.arrowLeft) {
      return _tryFocusSidebar()
          ? KeyEventResult.handled
          : KeyEventResult.ignored;
    }
    if (event.logicalKey == LogicalKeyboardKey.arrowRight &&
        VoiceSearchController.isSupported) {
      _voiceFocus.requestFocus();
      return KeyEventResult.handled;
    }
    if (event.logicalKey == LogicalKeyboardKey.enter ||
        event.logicalKey == LogicalKeyboardKey.select) {
      if (!_searchFocus.hasFocus) _searchFocus.requestFocus();
      _searchTvFieldKey.currentState?.openKeyboard();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  // Desktop key handling for the plain TextField, attached directly to
  // _searchInputFocus (the login-screen pattern) so it fires before the field
  // consumes the key. Only Up/Down leave the field; Left/Right stay caret moves.
  KeyEventResult _onSearchInputKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
      return KeyEventResult.ignored;
    }
    if (event.logicalKey.isDownKey) {
      if (_tabCount == 0) {
        return _focusRecentSearches()
            ? KeyEventResult.handled
            : KeyEventResult.ignored;
      }
      _tabsFocusNode.requestFocus();
      return KeyEventResult.handled;
    }
    if (event.logicalKey.isUpKey) {
      if (_userPreferences.get(UserPreferences.navbarPosition) ==
          NavbarPosition.top) {
        return _tryFocusNavbar()
            ? KeyEventResult.handled
            : KeyEventResult.ignored;
      }
      return KeyEventResult.ignored;
    }
    return KeyEventResult.ignored;
  }

  String? _imageUrl(AggregatedItem item, {int? maxWidth, int? maxHeight}) {
    final api = _vm.imageApiFor(item);
    final type = item.type;
    if (type == 'Episode' || type == 'Program' || type == 'Recording') {
      if (item.backdropImageTags.isNotEmpty) {
        return api.getBackdropImageUrl(
          item.id,
          maxWidth: maxWidth,
          tag: item.backdropImageTags.first,
        );
      }
      final parentId = item.parentBackdropItemId;
      final parentTags = item.parentBackdropImageTags;
      if (parentId != null && parentTags.isNotEmpty) {
        return api.getBackdropImageUrl(
          parentId,
          maxWidth: maxWidth,
          tag: parentTags.first,
        );
      }
    }
    if (item.primaryImageTag != null) {
      return api.getPrimaryImageUrl(
        item.id,
        maxWidth: maxWidth,
        maxHeight: maxHeight,
        tag: item.primaryImageTag,
      );
    }
    return null;
  }

  String? _subtitle(AggregatedItem item) {
    if (item.type == 'Audio') return item.albumArtist ?? item.album;
    return item.subtitle;
  }

  Widget _buildVoiceActivation(Color idleColor) {
    final hasFocus = _voiceFocus.hasFocus;
    final isListening = _voiceController.isListening;
    final isInitializing = _voiceController.isInitializing;
    final size = PlatformDetection.isTV ? 52.0 : 40.0;
    final backgroundColor = isListening
        ? const Color(0xFF8B1A1A)
        : (hasFocus ? AppColorScheme.buttonFocused : Colors.transparent);
    final iconColor = isListening
        ? AppColorScheme.onAccent
        : (hasFocus ? AppColorScheme.onButtonFocused : idleColor);

    Widget button = GestureDetector(
      onTap: isInitializing ? null : _toggleVoiceSearch,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: backgroundColor,
          shape: BoxShape.circle,
        ),
        child: Center(
          child: isInitializing
              ? SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(iconColor),
                  ),
                )
              : Icon(
                  isListening ? Icons.mic : Icons.mic_none,
                  color: iconColor,
                  size: PlatformDetection.isTV ? 28 : 24,
                ),
        ),
      ),
    );

    // TV handles directional focus itself. Other layouts use normal traversal
    // and also take activation from a connected remote.
    return Focus(
      focusNode: _voiceFocus,
      onKeyEvent: _onVoiceKey,
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          if (isListening && !MediaQuery.disableAnimationsOf(context))
            _ListeningPulse(size: size),
          button,
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    // On TV the mic lives inside the field's focus scope, so the field should
    // not light up while the mic has focus.
    final searchHasFocus = PlatformDetection.isTV
        ? _searchFocus.hasFocus && !_voiceFocus.hasFocus
        : _searchInputFocus.hasFocus;
    final searchBorders = ThemeRegistry.active.borders;
    final searchHintColor = AppColorScheme.onSurface.withAlpha(128);
    final searchIconColor = searchHasFocus
        ? AppColorScheme.accent
        : AppColorScheme.onSurface.withValues(alpha: 0.7);
    final searchFontSize = PlatformDetection.isTV ? 22.0 : 16.0;
    final searchHeight = PlatformDetection.isTV ? 64.0 : 52.0;
    final searchIcon = Icon(
      Icons.search,
      color: searchIconColor,
      size: PlatformDetection.isTV ? 30 : 24,
    );
    final searchHint =
        widget.scopedLibraryId != null && widget.scopedLibraryId!.isNotEmpty
        ? l10n.searchThisLibrary
        : l10n.searchEllipsis;
    OutlineInputBorder searchBorder(BorderSide side) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(searchHeight / 2),
      borderSide: side,
    );

    // Vertical focus order: search field, then the tabs pill when results exist.
    // Results themselves are a 2D grid handled by their own key handlers.
    _coordinator.entries = [
      RowFocusEntry.node(_fieldNode),
      if (_tabCount > 0) RowFocusEntry.node(_tabsFocusNode),
    ];

    final topbar =
        _userPreferences.get(UserPreferences.navbarPosition) ==
        NavbarPosition.top;

    final scaffold = Scaffold(
      backgroundColor: AppColorScheme.background,
      body: NavigationLayout(
        activeRoute: Destinations.search,
        showBackButton: true,
        pinTopToolbar: true,
        child: ScrollGutterSafeArea(
          child: Column(
            children: [
              const SizedBox(height: 30),
              if (topbar || !PlatformDetection.isTV)
                const SizedBox(height: 50),
              Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: PlatformDetection.isTV ? 820 : 640,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: PlatformDetection.isTV
                        ? Focus(
                            focusNode: _searchFocus,
                            onKeyEvent: _onSearchKey,
                            child: SizedBox(
                              height: searchHeight,
                              child: CustomTVTextField(
                                key: _searchTvFieldKey,
                                controller: _searchController,
                                isFocused: searchHasFocus,
                                inputPurpose: InputPurpose.search,
                                suggestionsBuilder: _fetchKeyboardSuggestions,
                                recentSuggestions: _shownRecentSearches,
                                keyboardStyle: _userPreferences.get(
                                  UserPreferences.keyboardStyle,
                                ),
                                hint: searchHint,
                                textStyle: TextStyle(
                                  color: AppColorScheme.onSurface,
                                  fontSize: searchFontSize,
                                ),
                                hintStyle: TextStyle(
                                  color: searchHintColor,
                                  fontSize: searchFontSize,
                                ),
                                prefixIcon: searchIcon,
                                suffixIcon: VoiceSearchController.isSupported
                                    ? _buildVoiceActivation(searchIconColor)
                                    : null,
                                filled: true,
                                fillColor: AppColorScheme.surfaceVariant,
                                borderRadius: searchHeight / 2,
                                borderColor: searchBorders.chipBorder.color,
                                focusedBorderColor:
                                    searchBorders.focusBorder.color,
                                borderWidth: searchBorders.chipBorder.width,
                                focusedBorderWidth:
                                    searchBorders.focusBorder.width,
                                // Leaves room for the 52 px mic inside the
                                // 2 px focus border.
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 18,
                                  vertical: 4,
                                ),
                                popParentOnKeyboardClose: false,
                                onFieldSubmitted: _onSearchSubmitted,
                              ),
                            ),
                          )
                        : TextField(
                            controller: _searchController,
                            focusNode: _searchInputFocus,
                            autofocus: true,
                            textInputAction: TextInputAction.search,
                            onSubmitted: _onSearchSubmitted,
                            style: TextStyle(
                              color: AppColorScheme.onSurface,
                              fontSize: searchFontSize,
                            ),
                            decoration: InputDecoration(
                              hintText: searchHint,
                              hintStyle: TextStyle(color: searchHintColor),
                              filled: true,
                              fillColor: AppColorScheme.surfaceVariant,
                              enabledBorder: searchBorder(
                                searchBorders.chipBorder,
                              ),
                              focusedBorder: searchBorder(
                                searchBorders.focusBorder,
                              ),
                              border: searchBorder(searchBorders.chipBorder),
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 16,
                              ),
                              prefixIcon: searchIcon,
                              prefixIconConstraints: const BoxConstraints(
                                minWidth: 48,
                                minHeight: 48,
                              ),
                              suffixIcon: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  if (_searchController.text.isNotEmpty)
                                    IconButton(
                                      icon: Icon(
                                        Icons.close,
                                        color: searchIconColor,
                                        size: 20,
                                      ),
                                      onPressed: _clearField,
                                      visualDensity: VisualDensity.compact,
                                    ),
                                  if (VoiceSearchController.isSupported)
                                    _buildVoiceActivation(searchIconColor),
                                  const SizedBox(width: 6),
                                ],
                              ),
                            ),
                          ),
                  ),
                ),
              ),
              Expanded(child: _buildBody()),
            ],
          ),
        ),
      ),
    );

    // Listening from the start lands on the mic, so no keyboard comes up.
    return RequestInitialFocus(
      targetNode: widget.startVoice ? _voiceFocus : _fieldNode,
      child: scaffold,
    );
  }

  Widget _buildBody() {
    switch (_vm.state) {
      case SearchState.idle:
        if (!_showsRecentSearches) return const SizedBox.shrink();
        return RecentSearchesList(
          key: _recentSearchesKey,
          searches: _shownRecentSearches,
          onPick: _pickRecentSearch,
          onRemove: _removeRecentSearch,
          onClear: _clearRecentSearches,
          onExitUp: _fieldNode.requestFocus,
          onExitLeft: _tryFocusSidebar,
        );
      case SearchState.loading:
        if (_vm.results.isEmpty) {
          return const SkeletonLibraryGrid(
            aspectRatio: 2 / 3,
            itemCount: 18,
          );
        }
        return _buildResults();
      case SearchState.ready
          when _vm.results.isEmpty &&
              _vm.seerrResults.isEmpty &&
              !_hasGames &&
              !_hasSmart &&
              _pendingSources.isNotEmpty:
        return Center(child: _buildStillSearching());
      case SearchState.ready
          when _vm.results.isEmpty &&
              _vm.seerrResults.isEmpty &&
              !_hasGames &&
              !_hasSmart:
        return Center(
          child: Text(
            AppLocalizations.of(context).noResultsForQuery(_vm.query),
            style: TextStyle(
              color: AppColorScheme.onSurface.withAlpha(179),
              fontSize: 16,
            ),
          ),
        );
      case SearchState.ready:
        return _buildResults();
      case SearchState.error:
        final l10n = AppLocalizations.of(context);
        return Center(
          child: Text(
            l10n.searchFailedError(describeError(_vm.error!, l10n)),
            style: const TextStyle(color: Colors.redAccent),
          ),
        );
    }
  }

  // The result sections the plugin hasn't answered for yet, by their names.
  List<String> get _pendingSources {
    final l10n = AppLocalizations.of(context);
    return [
      if (_vm.seerrPending)
        GetIt.instance<SeerrPreferences>().labelOrDefault(l10n.seerr),
      if (_vm.gamesPending) l10n.games,
    ];
  }

  Widget _buildStillSearching() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(
          width: 14,
          height: 14,
          child: CircularProgressIndicator(strokeWidth: 2),
        ),
        const SizedBox(width: 8),
        Flexible(
          child: Text(
            AppLocalizations.of(
              context,
            ).searchStillSearching(_pendingSources.join(' · ')),
            style: TextStyle(
              color: AppColorScheme.onSurface.withAlpha(179),
              fontSize: 13,
            ),
          ),
        ),
      ],
    );
  }

  int _currentTabItemCount() {
    if (_tabIsAll(_selectedTab)) return 0;
    if (_tabIsSeerr(_selectedTab)) return _vm.seerrResults.length;
    if (_tabIsGames(_selectedTab)) return _vm.gameResults.length;
    final gi = _groupIndex(_selectedTab);
    if (gi >= 0 && gi < _vm.results.length) {
      return _vm.results[gi].items.length;
    }
    return 0;
  }

  Widget _buildResults() {
    final tabCount = _tabCount;
    if (tabCount == 0) return const SizedBox.shrink();
    if (_selectedTab >= tabCount) _selectedTab = tabCount - 1;

    final l10n = AppLocalizations.of(context);
    final seerrLabel = GetIt.instance<SeerrPreferences>().labelOrDefault(
      l10n.seerr,
    );
    final totalCount =
        _vm.results.fold<int>(0, (s, g) => s + g.items.length) +
        _vm.seerrResults.length +
        _vm.gameResults.length +
        _vm.smartResults.items.length +
        _vm.smartResults.seerr.length;
    final labels = <String>[
      if (_hasSeerr) '$seerrLabel: ${_vm.seerrResults.length}',
      if (_hasGames) '${l10n.games}: ${_vm.gameResults.length}',
      '${l10n.all}: $totalCount',
      for (final group in _vm.results)
        '${localizeSearchGroupTitle(group.title, l10n)}: ${group.items.length}',
    ];

    final isMobile = PlatformDetection.useMobileUi;
    final horizontalPadding = isMobile ? 20.0 : 48.0;
    // Index of the tabs pill in the coordinator's entries (field is 0).
    const tabsIndex = 1;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(
            horizontalPadding,
            12,
            horizontalPadding,
            4,
          ),
          child: SlidingPillTabs(
            labels: labels,
            selectedIndex: _selectedTab,
            onChanged: _selectTab,
            focusNode: _tabsFocusNode,
            onExitLeft: _tryFocusSidebar,
            onVerticalNavigation: (isUp) {
              if (_moveVertical(tabsIndex, isUp)) return true;
              if (!isUp) {
                _focusFirstResult();
                return true;
              }
              return false;
            },
          ),
        ),
        if (_pendingSources.isNotEmpty)
          Padding(
            padding: EdgeInsets.fromLTRB(
              horizontalPadding,
              4,
              horizontalPadding,
              4,
            ),
            child: Align(
              alignment: Alignment.centerLeft,
              child: _buildStillSearching(),
            ),
          ),
        Expanded(
          // Close the keyboard on any drag of the results, even when they fit
          // and can't scroll. Trackpads drag too, so desktop is left alone.
          child: NotificationListener<ScrollNotification>(
            onNotification: (notification) {
              final drag = switch (notification) {
                ScrollUpdateNotification n => n.dragDetails,
                OverscrollNotification n => n.dragDetails,
                _ => null,
              };
              if (drag != null && PlatformDetection.isMobile) {
                _searchInputFocus.unfocus();
              }
              return false;
            },
            child: _tabIsAll(_selectedTab)
                ? _buildAllRows(horizontalPadding)
                : _buildGrid(horizontalPadding),
          ),
        ),
      ],
    );
  }

  FocusNode _allCardNode(int row, int col) {
    final id = '${_allRowIds[row]}:$col';
    return _allRowNodes.putIfAbsent(
      id,
      () => FocusNode(debugLabel: 'search_all_$id'),
    );
  }

  GlobalKey _allRowKey(int row) =>
      _allRowKeys.putIfAbsent(_allRowIds[row], () => GlobalKey());

  void _focusAllCard(int row, int col, {bool changedRow = true}) {
    if (row >= _allRowIds.length) return;
    final node = _allCardNode(row, col);
    final rowKey = _allRowKey(row);
    if (node.context != null) {
      node.requestFocus();
      _ensureAllCardVisible(rowKey, node, changedRow: changedRow);
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (node.canRequestFocus) {
        node.requestFocus();
        _ensureAllCardVisible(rowKey, node, changedRow: changedRow);
      }
    });
  }

  // Bring the focused card into view horizontally within its row. Only nudge the
  // outer list vertically when the row actually changed. Scrolling vertically on
  // every left/right press is what makes the page bounce up and down.
  void _ensureAllCardVisible(
    GlobalKey rowKey,
    FocusNode node, {
    required bool changedRow,
  }) {
    final cardContext = node.context;
    if (cardContext != null) {
      _revealInNearestScrollable(cardContext, alignment: 0.5);
    }
    if (!changedRow) return;
    final rowContext = rowKey.currentContext;
    if (rowContext != null) {
      unawaited(
        Scrollable.ensureVisible(
          rowContext,
          alignment: 0.05,
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
        ),
      );
    }
  }

  // Reveal a widget inside its nearest scrollable only, leaving any enclosing
  // scrollable on the other axis alone. Scrollable.ensureVisible walks up every
  // ancestor viewport, so on the horizontal row it would also tug the vertical
  // list.
  void _revealInNearestScrollable(
    BuildContext context, {
    required double alignment,
  }) {
    final scrollable = Scrollable.maybeOf(context);
    final renderObject = context.findRenderObject();
    if (scrollable == null || renderObject == null) return;
    final position = scrollable.position;
    final target = RenderAbstractViewport.of(renderObject)
        .getOffsetToReveal(renderObject, alignment)
        .offset
        .clamp(position.minScrollExtent, position.maxScrollExtent);
    unawaited(
      position.animateTo(
        target,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
      ),
    );
  }

  KeyEventResult _onAllCardKey(
    int row,
    int col,
    List<int> rowLens,
    KeyEvent event,
  ) {
    if (!event.isActionable) return KeyEventResult.ignored;
    final key = event.logicalKey;
    if (key.isLeftKey) {
      if (col == 0) {
        if (event is KeyDownEvent) {
          return _tryFocusSidebar()
              ? KeyEventResult.handled
              : KeyEventResult.ignored;
        }
        return KeyEventResult.ignored;
      }
      _focusAllCard(row, col - 1, changedRow: false);
      return KeyEventResult.handled;
    }
    if (key.isRightKey) {
      if (col < rowLens[row] - 1) {
        _focusAllCard(row, col + 1, changedRow: false);
      }
      return KeyEventResult.handled;
    }
    if (key.isUpKey) {
      if (row == 0) {
        _tabsFocusNode.requestFocus();
      } else {
        _focusAllCard(row - 1, col.clamp(0, rowLens[row - 1] - 1));
      }
      return KeyEventResult.handled;
    }
    if (key.isDownKey) {
      if (row < rowLens.length - 1) {
        _focusAllCard(row + 1, col.clamp(0, rowLens[row + 1] - 1));
      }
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  Widget _buildAllRows(double horizontalPadding) {
    final prefs = _userPreferences;
    final focusColor = Color(prefs.get(UserPreferences.focusColor).colorValue);
    final cardFocusExpansion = prefs.get(UserPreferences.cardFocusExpansion);
    final l10n = AppLocalizations.of(context);

    final groups = _vm.results;

    final hasSeerr = _vm.seerrResults.isNotEmpty;
    final hasGames = _vm.gameResults.isNotEmpty;
    final smartItems = _vm.smartResults.items;
    final smartSeerr = _vm.smartResults.seerr;
    _allRowIds = [
      if (smartItems.isNotEmpty) 'smart',
      if (smartSeerr.isNotEmpty) 'smart_seerr',
      for (final g in groups) g.itemTypes.first,
      if (hasSeerr) 'seerr',
      if (hasGames) 'games',
    ];
    // Smart search rows come first, then the library groups, then the Seerr
    // and Games rows when present.
    final rowLens = <int>[
      if (smartItems.isNotEmpty) smartItems.length,
      if (smartSeerr.isNotEmpty) smartSeerr.length,
      for (final g in groups) g.items.length,
      if (hasSeerr) _vm.seerrResults.length,
      if (hasGames) _vm.gameResults.length,
    ];

    final rows = <Widget>[];
    if (smartItems.isNotEmpty) {
      final row = rows.length;
      // Types are mixed here, so each card keeps its own shape and the row
      // fits the tallest.
      final ratios = [
        for (final item in smartItems) MediaCard.aspectRatioForType(item.type),
      ];
      double widthFor(double ar) => ar == 2 / 3 ? 108.0 : 150.0;
      rows.add(
        LibraryRow(
          key: _allRowKey(row),
          title: l10n.smartSearch,
          rowHeight: ratios
              .map((ar) => widthFor(ar) / ar + 56)
              .reduce((a, b) => a > b ? a : b),
          children: [
            for (var c = 0; c < smartItems.length; c++)
              _resultItemCard(
                item: smartItems[c],
                width: widthFor(ratios[c]),
                ar: ratios[c],
                focusColor: focusColor,
                cardFocusExpansion: cardFocusExpansion,
                focusNode: _allCardNode(row, c),
                onNavKey: (node, event) =>
                    _onAllCardKey(row, c, rowLens, event),
              ),
          ],
        ),
      );
    }
    if (smartSeerr.isNotEmpty) {
      final row = rows.length;
      const cardWidth = 108.0;
      rows.add(
        LibraryRow(
          key: _allRowKey(row),
          title: l10n.smartSearchOnSeerr(
            GetIt.instance<SeerrPreferences>().labelOrDefault(l10n.seerr),
          ),
          rowHeight: cardWidth / (2 / 3) + 56,
          children: [
            for (var c = 0; c < smartSeerr.length; c++)
              _seerrResultCard(
                item: smartSeerr[c],
                width: cardWidth,
                focusColor: focusColor,
                cardFocusExpansion: cardFocusExpansion,
                focusNode: _allCardNode(row, c),
                onNavKey: (node, event) =>
                    _onAllCardKey(row, c, rowLens, event),
              ),
          ],
        ),
      );
    }
    final groupRowOffset = rows.length;
    for (var g = 0; g < groups.length; g++) {
      final group = groups[g];
      final r = groupRowOffset + g;
      final ar = MediaCard.aspectRatioForType(group.items.first.type);
      final cardWidth = (ar == 2/3) ? 108.0 : 150.0;
      rows.add(
        LibraryRow(
          key: _allRowKey(r),
          title: localizeSearchGroupTitle(group.title, l10n),
          rowHeight: cardWidth / ar + 56,
          children: [
            for (var c = 0; c < group.items.length; c++)
              _buildAllItemCard(
                r,
                g,
                c,
                cardWidth,
                ar,
                rowLens,
                focusColor,
                cardFocusExpansion,
              ),
          ],
        ),
      );
    }
    if (hasSeerr) {
      final seerrRow = rows.length;
      final cardWidth = 108.0;
      final seerrLabel = GetIt.instance<SeerrPreferences>().labelOrDefault(
        l10n.seerr,
      );
      rows.add(
        LibraryRow(
          key: _allRowKey(seerrRow),
          title: seerrLabel,
          rowHeight: cardWidth / (2 / 3) + 56,
          children: [
            for (var c = 0; c < _vm.seerrResults.length; c++)
              _buildAllSeerrCard(
                seerrRow,
                c,
                cardWidth,
                rowLens,
                focusColor,
                cardFocusExpansion,
              ),
          ],
        ),
      );
    }
    if (hasGames) {
      final gamesRow = rows.length;
      final cardWidth = 108.0;
      rows.add(
        LibraryRow(
          key: _allRowKey(gamesRow),
          title: l10n.games,
          rowHeight: cardWidth / (2 / 3) + 56,
          children: [
            for (var c = 0; c < _vm.gameResults.length; c++)
              _buildAllGameCard(
                gamesRow,
                c,
                cardWidth,
                rowLens,
                focusColor,
                cardFocusExpansion,
              ),
          ],
        ),
      );
    }

    return BottomNavPadded(
      fallback: 32,
      builder: (context, bottom) => ListView(
        controller: _resultsScrollController,
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.fromLTRB(horizontalPadding, 8, 0, bottom),
        children: rows,
      ),
    );
  }

  Widget _buildAllItemCard(
    int row,
    int groupIndex,
    int col,
    double cardWidth,
    double ar,
    List<int> rowLens,
    Color focusColor,
    bool cardFocusExpansion,
  ) {
    return _resultItemCard(
      item: _vm.results[groupIndex].items[col],
      width: cardWidth,
      ar: ar,
      focusColor: focusColor,
      cardFocusExpansion: cardFocusExpansion,
      focusNode: _allCardNode(row, col),
      onNavKey: (node, event) => _onAllCardKey(row, col, rowLens, event),
    );
  }

  Widget _buildAllSeerrCard(
    int row,
    int col,
    double cardWidth,
    List<int> rowLens,
    Color focusColor,
    bool cardFocusExpansion,
  ) {
    return _seerrResultCard(
      item: _vm.seerrResults[col],
      width: cardWidth,
      focusColor: focusColor,
      cardFocusExpansion: cardFocusExpansion,
      focusNode: _allCardNode(row, col),
      onNavKey: (node, event) => _onAllCardKey(row, col, rowLens, event),
    );
  }

  Widget _buildAllGameCard(
    int row,
    int col,
    double cardWidth,
    List<int> rowLens,
    Color focusColor,
    bool cardFocusExpansion,
  ) {
    return _gameResultCard(
      index: col,
      width: cardWidth,
      focusColor: focusColor,
      cardFocusExpansion: cardFocusExpansion,
      focusNode: _allCardNode(row, col),
      onNavKey: (node, event) => _onAllCardKey(row, col, rowLens, event),
    );
  }

  // Shared card body for a library result, used by both the grid and the
  // All-tab rows; only the width, focus node, and directional handler differ.
  Widget _resultItemCard({
    required AggregatedItem item,
    required double width,
    required double ar,
    required Color focusColor,
    required bool cardFocusExpansion,
    required FocusNode? focusNode,
    required KeyEventResult Function(FocusNode, KeyEvent)? onNavKey,
  }) {
    // The same stepped width library browse asks for at this card size, so a
    // poster seen there is the file already on disk here.
    final requestWidth = artworkRequestWidth(
      width,
      MediaQuery.devicePixelRatioOf(context),
      ArtworkShape.forAspectRatio(ar),
    );
    // A result several servers hold shows how many instead of one's name.
    final serverName = serverCountOf(item) > 1 ? null : _vm.serverNameFor(item);
    // A person's round portrait would clip the badge, so their server goes on
    // the line under the name instead.
    final serverOnSubtitle = serverName != null && item.type == 'Person';
    return MediaCard(
      // A person has no file to read labels from.
      posterBadgeItemId: item.type == 'Person' ? null : item.id,
      title: item.name,
      subtitle: serverOnSubtitle ? serverName : _subtitle(item),
      imageUrl: _imageUrl(item, maxWidth: requestWidth),
      bottomBadge: serverBadge(context, item, serverName: serverName),
      width: width,
      aspectRatio: ar,
      isFavorite: item.isFavorite,
      isPlayed: item.isPlayed,
      unplayedCount: item.unplayedItemCount,
      playedPercentage: item.playedPercentage,
      itemType: item.type,
      focusColor: focusColor,
      cardFocusExpansion: cardFocusExpansion,
      focusNode: focusNode,
      onKeyEvent: onNavKey == null
          ? null
          : (node, event) {
              if (event.isActionable && event.logicalKey.isPlayKey) {
                if (event is KeyDownEvent) playOnDetails(context, item);
                return KeyEventResult.handled;
              }
              return onNavKey(node, event);
            },
      onTap: () => openPickedCopy(
        context,
        item,
        (copy) {
          _rememberOpened(copy.name);
          context.push(
            Destinations.itemOrPhoto(
              copy.id,
              serverId: copy.serverId,
              type: copy.type,
              channelId: copy.channelId,
            ),
            extra: copy,
          );
        },
      ),
      onLongPress: () => showContextMenu(
        context,
        item,
        onChanged: () {
          if (mounted) setState(() {});
        },
      ),
    );
  }

  // Shared Seerr card body, used by both the grid and the All-tab rows.
  Widget _seerrResultCard({
    required SeerrDiscoverItem item,
    required double width,
    required Color focusColor,
    required bool cardFocusExpansion,
    required FocusNode? focusNode,
    required KeyEventResult Function(FocusNode, KeyEvent)? onNavKey,
  }) {
    final year = item.releaseDate ?? item.firstAirDate;
    final yearStr = (year != null && year.length >= 4)
        ? year.substring(0, 4)
        : null;
    return MediaCard(
      title: item.displayTitle,
      subtitle: yearStr,
      imageUrl: item.posterPath != null
          ? '$_tmdbPosterBase${item.posterPath}'
          : null,
      width: width,
      aspectRatio: 2 / 3,
      itemType: item.mediaType == 'tv' ? 'Series' : 'Movie',
      focusColor: focusColor,
      cardFocusExpansion: cardFocusExpansion,
      focusNode: focusNode,
      onKeyEvent: onNavKey,
      onTap: () {
        _rememberOpened(item.displayTitle);
        context.push(switch (item.mediaType) {
          'person' => Destinations.seerrPerson(item.id.toString()),
          'collection' => Destinations.seerrCollection(item.id.toString()),
          _ => Destinations.seerrMedia(
            item.id.toString(),
            mediaType: item.mediaType ?? 'movie',
          ),
        });
      },
    );
  }

  Widget _buildGrid(double horizontalPadding) {
    final prefs = _userPreferences;
    final focusColor = Color(prefs.get(UserPreferences.focusColor).colorValue);
    final cardFocusExpansion = prefs.get(UserPreferences.cardFocusExpansion);
    final isSeerr = _tabIsSeerr(_selectedTab);
    final isGames = _tabIsGames(_selectedTab);
    final count = _currentTabItemCount();
    if (count == 0) return const SizedBox.shrink();

    final imageAspect = (isSeerr || isGames)
        ? 2 / 3
        : MediaCard.aspectRatioForType(
            _vm.results[_groupIndex(_selectedTab)].items.first.type,
          );

    return LayoutBuilder(
      builder: (context, constraints) {
        const spacing = 12.0;
        final targetWidth = (imageAspect == 2/3) ? 108.0 : 150.0;
        final available = constraints.maxWidth - horizontalPadding * 2;
        final columns = ((available + spacing) / (targetWidth + spacing))
            .floor()
            .clamp(3, 20);
        final cellWidth = (available - (columns - 1) * spacing) / columns;
        final imageHeight = cellWidth / imageAspect;
        final childAspectRatio = cellWidth / (imageHeight + 48);

        return GridView.builder(
          controller: _resultsScrollController,
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.fromLTRB(
            horizontalPadding,
            12,
            horizontalPadding,
            32,
          ),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            mainAxisSpacing: spacing,
            crossAxisSpacing: spacing,
            childAspectRatio: childAspectRatio,
          ),
          itemCount: count,
          itemBuilder: (context, index) => isSeerr
              ? _buildSeerrCell(
                  index,
                  columns,
                  count,
                  cellWidth,
                  focusColor,
                  cardFocusExpansion,
                )
              : isGames
              ? _buildGameCell(
                  index,
                  columns,
                  count,
                  cellWidth,
                  focusColor,
                  cardFocusExpansion,
                )
              : _buildItemCell(
                  index,
                  columns,
                  count,
                  cellWidth,
                  focusColor,
                  cardFocusExpansion,
                ),
        );
      },
    );
  }

  Widget _buildItemCell(
    int index,
    int columns,
    int count,
    double cellWidth,
    Color focusColor,
    bool cardFocusExpansion,
  ) {
    final item = _vm.results[_groupIndex(_selectedTab)].items[index];
    final ar = MediaCard.aspectRatioForType(item.type);
    return _resultItemCard(
      item: item,
      width: cellWidth,
      ar: ar,
      focusColor: focusColor,
      cardFocusExpansion: cardFocusExpansion,
      focusNode: getGridItemFocusNode(index),
      onNavKey: (node, event) => _onGridKey(
        index: index,
        columns: columns,
        count: count,
        event: event,
      ),
    );
  }

  Widget _buildSeerrCell(
    int index,
    int columns,
    int count,
    double cellWidth,
    Color focusColor,
    bool cardFocusExpansion,
  ) {
    return _seerrResultCard(
      item: _vm.seerrResults[index],
      width: cellWidth,
      focusColor: focusColor,
      cardFocusExpansion: cardFocusExpansion,
      focusNode: getGridItemFocusNode(index),
      onNavKey: (node, event) => _onGridKey(
        index: index,
        columns: columns,
        count: count,
        event: event,
      ),
    );
  }

  // Shared game card body, used by both the grid and the All-tab rows.
  Widget _gameResultCard({
    required int index,
    required double width,
    required Color focusColor,
    required bool cardFocusExpansion,
    required FocusNode? focusNode,
    required KeyEventResult Function(FocusNode, KeyEvent)? onNavKey,
  }) {
    final result = _vm.gameResults[index];
    final game = result.game;
    return MediaCard(
      title: gameDisplayTitle(game.title, game.fileName),
      subtitle: game.system,
      imageUrl: gameThumbUrl(result.libraryId, game.id),
      width: width,
      aspectRatio: 2 / 3,
      itemType: 'Game',
      focusColor: focusColor,
      cardFocusExpansion: cardFocusExpansion,
      focusNode: focusNode,
      onKeyEvent: onNavKey,
      onTap: () {
        _rememberOpened(gameDisplayTitle(game.title, game.fileName));
        context.push(Destinations.gameDetailOf(result.libraryId, game.id));
      },
    );
  }

  Widget _buildGameCell(
    int index,
    int columns,
    int count,
    double cellWidth,
    Color focusColor,
    bool cardFocusExpansion,
  ) {
    return _gameResultCard(
      index: index,
      width: cellWidth,
      focusColor: focusColor,
      cardFocusExpansion: cardFocusExpansion,
      focusNode: getGridItemFocusNode(index),
      onNavKey: (node, event) => _onGridKey(
        index: index,
        columns: columns,
        count: count,
        event: event,
      ),
    );
  }
}

/// A red ring that keeps growing out of the mic while it listens.
class _ListeningPulse extends StatefulWidget {
  const _ListeningPulse({required this.size});

  final double size;

  @override
  State<_ListeningPulse> createState() => _ListeningPulseState();
}

class _ListeningPulseState extends State<_ListeningPulse>
    with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1200),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (_, _) {
        final t = _controller.value;
        // Scaling at paint time keeps the mic's layout size fixed, so the
        // ring doesn't push the search field around as it grows.
        return Transform.scale(
          scale: 1 + 0.6 * t,
          child: Container(
            width: widget.size,
            height: widget.size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.red.withValues(alpha: 0.5 * (1 - t)),
            ),
          ),
        );
      },
    );
  }
}
