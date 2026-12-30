import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:archive/archive.dart';
import 'package:archive_extract/archive_extract.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:path_provider/path_provider.dart';
import 'package:rar/rar.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pdfrx/pdfrx.dart';

import '../../../util/relative_time_label.dart';
import '../../../util/webview_environment.dart';

import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';

import 'package:moonfin_design/moonfin_design.dart';

import '../../../data/models/aggregated_item.dart';
import '../../../data/models/reader_settings.dart';
import '../../../data/repositories/offline_repository.dart';
import '../../../data/services/book_document_service.dart';
import '../../../data/services/book_reader_service.dart';
import '../../../data/services/media_server_client_factory.dart';
import '../../../data/services/reader_settings_store.dart';
import '../../../util/focus/dpad_keys.dart';
import '../../../util/platform_detection.dart';
import '../../../util/webview_client_cert.dart';
import '../../../l10n/app_localizations.dart';
import '../../navigation/destinations.dart';
import '../../util/error_message.dart';
import '../../../l10n/current_app_localizations.dart';
import '../../../util/system_ui.dart';
import '../../widgets/adaptive/sf_symbol.dart';
import '../../widgets/overlay_sheet.dart';
import '../../widgets/reader/epub_js_view.dart';
import '../../widgets/reader/reader_chrome_bar.dart';
import '../../widgets/reader/reader_contents_hub.dart';
import '../../widgets/reader/reader_search_bar.dart';
import '../../widgets/reader/reader_settings_sheet.dart';

class BookReaderScreen extends StatefulWidget {
  final String itemId;
  final String? serverId;

  const BookReaderScreen({super.key, required this.itemId, this.serverId});

  @override
  State<BookReaderScreen> createState() => _BookReaderScreenState();
}

enum _ReaderMode { web, comic, pdf, epub, fallback }

enum _ComicLayout { single, double, vertical }

enum _ComicDirection { ltr, rtl }

enum _ComicFit { page, width, height }

class _BookReaderScreenState extends State<BookReaderScreen>
    with WidgetsBindingObserver, ImmersiveSystemUi {
  AggregatedItem? _item;
  String? _extension;
  String? _error;
  bool _loading = true;
  bool _loadingContent = false;
  bool _markingPlayed = false;
  _ReaderMode _mode = _ReaderMode.web;
  InAppWebViewController? _webController;
  Uri? _webUri;
  Map<String, String> _webHeaders = const {};
  final PdfViewerController _pdfController = PdfViewerController();
  final PageController _pageController = PageController();
  final TransformationController _comicTransformController =
      TransformationController();
  final ScrollController _comicVerticalController = ScrollController();
  List<_ComicPage> _comicPages = const [];
  // A RAR or 7z comic is read from the folder it was extracted to.
  Directory? _comicWorkspace;
  final Map<int, double> _comicAspectRatios = {};
  double _comicVerticalWidth = 0;
  bool? _lastSpreadActive;
  Offset? _comicDoubleTapAt;
  int _lastComicWheelMs = 0;
  double? _comicMeasuredAspect;
  int _comicDecodeWidth = 1080;
  int _comicDecodeHeight = 1920;
  int _currentComicPage = 0;
  double _comicZoom = 1.0;
  _ComicLayout _comicLayout = _ComicLayout.single;
  _ComicDirection _comicDirection = _ComicDirection.ltr;
  _ComicFit _comicFit = _ComicFit.page;
  // Scrolls the page being read while it's fitted to its width or height.
  final ScrollController _comicFitScroll = ScrollController();
  double _comicFitOverscroll = 0;
  ComicInfo? _comicInfo;
  List<(int, int?)>? _comicSpreadCache;
  AggregatedItem? _nextIssue;
  bool _filmstripVisible = false;

  PdfTextSearcher? _pdfSearcher;
  final TextEditingController _searchField = TextEditingController();
  bool _searchVisible = false;
  // EPUB search results. PDF keeps its own in [_pdfSearcher].
  List<_TextHit> _textHits = const [];
  bool _textSearched = false;
  int? _textHitIndex;
  bool _textSearching = false;
  int _textSearchId = 0;
  int _webLoadProgress = 0;
  String? _fallbackMessage;
  Uri? _fallbackExternalUri;
  bool _overlayVisible = true;
  bool _overlayAutoHide = true;
  bool _screenReaderOn = WidgetsBinding
      .instance
      .platformDispatcher
      .accessibilityFeatures
      .accessibleNavigation;
  Timer? _overlayHideTimer;
  bool _overlayHovered = false;
  final FocusNode _comicFocusNode = FocusNode(debugLabel: 'comic reader');
  final FocusNode _epubFocusNode = FocusNode(debugLabel: 'epub reader');
  final FocusNode _epubContentsFocusNode = FocusNode();
  final Map<_ComicLayout, FocusNode> _comicLayoutFocusNodes = {
    for (final layout in _ComicLayout.values) layout: FocusNode(),
  };
  Uint8List? _pdfBytes;
  // Streamed from the server, or read from the download.
  Uri? _pdfUri;
  Map<String, String> _pdfHeaders = const {};
  // Page mode shows one page at a time and turns them like a comic.
  bool _pdfPaged = false;
  bool _pdfRtl = false;
  Size? _pdfViewSize;
  int? _pdfPanStartPage;
  int _pdfSnapId = 0;
  int _pdfPasswordTries = 0;
  String? _pdfPassword;
  bool _pdfPasswordReplayed = false;
  int _lastPdfWheelMs = 0;
  int _currentPdfPage = 1;
  int _pdfPageCount = 0;
  List<String> _epubChapterHtml = const [];
  // Text length per chapter, how the chapter reader works out its share of
  // the book.
  List<int> _epubChapterChars = const [];
  String? _epubChapterStyleKey;
  // How far down the current chapter the chapter reader is, 0 to 1.
  double _epubChapterOffset = 0;
  int _epubOffsetJumpId = 0;
  String? _nativeEpubSelection;
  EdgeInsets _epubInsets = EdgeInsets.zero;
  Size? _epubInsetsSize;
  double? _epubScrubFraction;
  int _currentEpubChapter = 0;
  Uint8List? _epubBytes;
  final ScrollController _epubScrollController = ScrollController();
  bool _epubScrollToBottomOnLoad = false;
  final EpubJsController _epubJs = EpubJsController();
  bool _epubJsFailed = false;
  int _epubSectionCount = 0;
  bool _epubBookRtl = false;
  String? _epubStartCfi;
  // The location index epub.js built on an earlier open of this book.
  String? _epubLocations;
  // Bumped to build a new epub.js view after the old one's web process died.
  int _epubViewGeneration = 0;
  double? _epubStartFraction;
  int _epubStartSection = 0;
  String? _epubCfi;
  String? _epubTocAnchor;
  double? _epubFraction;
  bool _epubAtEnd = false;
  int? _epubMinutesLeft;
  int? _reportedEpubTicks;
  Timer? _epubSaveDebounce;
  Future<void> _epubSaveChain = Future.value();
  Timer? _pageSaveDebounce;
  Future<void> _pageSaveChain = Future.value();
  int? _reportedPageIndex;
  List<_BookmarkEntry> _bookmarks = const [];
  List<_HighlightEntry> _highlights = const [];
  List<EpubTocEntry> _epubTocEntries = const [];
  List<({String title, int page, int depth})> _pdfOutline = const [];
  static const double _defaultComicAspect = 0.66;
  static const String _fixedLayoutInvertPrefKey =
      'book_reader_fixed_layout_invert';
  static const String _comicLayoutPrefKey = 'book_reader_comic_layout';
  static const String _comicDirectionPrefKey = 'book_reader_comic_direction';
  static const String _comicAutoHidePrefKey = 'book_reader_comic_auto_hide';
  static const String _comicFitPrefKey = 'book_reader_comic_fit';
  static const String _pdfPagedPrefKey = 'book_reader_pdf_paged';
  static const String _pdfRtlPrefKey = 'book_reader_pdf_rtl';
  ReaderSettings _settings = ReaderSettings.defaults;
  bool _invertFixedLayout = false;

  ReaderThemeColors get _pageColors =>
      _settings.resolveColors(Theme.of(context).brightness);

  Color get _readerAccent => AppColorScheme.accent;

  bool get _useNativeHtmlEpub =>
      !_useEpubJs &&
      !kIsWeb &&
      (PlatformDetection.isMacOS ||
          PlatformDetection.isLinux ||
          PlatformDetection.isWindows);

  /// Build with --dart-define=MOONFIN_EPUBJS=false to go back to the chapter
  /// HTML reader everywhere.
  static const bool _epubJsEnabled = bool.fromEnvironment(
    'MOONFIN_EPUBJS',
    defaultValue: true,
  );

  // Linux has no embeddable web view, so it keeps the chapter reader. Web has
  // no flutter_inappwebview JavaScript handlers for the bridge.
  bool get _useEpubJs =>
      _epubJsEnabled &&
      !_epubJsFailed &&
      (PlatformDetection.isAndroid ||
          PlatformDetection.isIOS ||
          PlatformDetection.isMacOS ||
          PlatformDetection.isWindows);

  bool get _epubIsRtl => _useEpubJs
      ? _epubBookRtl
      : Directionality.of(context) == TextDirection.rtl;

  static const _fixedLayoutChromeColors = ReaderThemeColors(
    background: Color(0xFF0A0A0A),
    foreground: Colors.white,
    link: Color(0xFF6FA8FF),
    isDark: true,
  );

  Widget _readerDimWarmthOverlay() {
    final dim = 1.0 - _settings.brightness;
    final warmth = _settings.warmth;
    if (dim <= 0.001 && warmth <= 0.001) {
      return const SizedBox.shrink();
    }
    return Positioned.fill(
      child: IgnorePointer(
        child: Stack(
          children: [
            if (dim > 0.001)
              Positioned.fill(
                child: ColoredBox(
                  color: Colors.black.withValues(alpha: dim * 0.7),
                ),
              ),
            if (warmth > 0.001)
              Positioned.fill(
                child: ColoredBox(
                  color: const Color(
                    0xFFFF9B2E,
                  ).withValues(alpha: warmth * 0.28),
                ),
              ),
          ],
        ),
      ),
    );
  }

  BookDocumentStyle _epubStyle() {
    final colors = _pageColors;
    return BookDocumentStyle(
      fontFamilyCss: _settings.fontFamilyCss,
      fontSizePx: _settings.fontSizePx,
      lineHeight: _settings.lineHeight,
      marginPx: _settings.marginPx,
      maxWidthPx: _settings.maxWidthPx,
      justify: _settings.justify,
      bold: _settings.bold,
      publisher: _settings.fontFamily == ReaderFontFamily.publisher,
      backgroundCss: colors.backgroundCss,
      foregroundCss: colors.foregroundCss,
      linkCss: colors.linkCss,
    );
  }

  bool get _supportsEmbeddedWebView {
    if (kIsWeb) {
      return false;
    }

    return PlatformDetection.isAndroid ||
        PlatformDetection.isIOS ||
        PlatformDetection.isMacOS;
  }

  bool get _supportsInAppEpub {
    if (_supportsEmbeddedWebView) {
      return true;
    }

    return !kIsWeb &&
        (PlatformDetection.isLinux || PlatformDetection.isWindows);
  }

  bool get _supportsRarExtraction {
    if (kIsWeb) {
      return false;
    }

    return PlatformDetection.isAndroid ||
        PlatformDetection.isIOS ||
        PlatformDetection.isMacOS;
  }

  bool get _supportsCb7Extraction {
    if (kIsWeb) {
      return false;
    }

    return PlatformDetection.isAndroid ||
        PlatformDetection.isIOS ||
        PlatformDetection.isMacOS ||
        PlatformDetection.isLinux;
  }

  // A keyboard or mouse on a phone or tablet works the reader too. TV has its
  // own remote handling.
  bool get _desktopInputEnabled => !PlatformDetection.isTV;

  int get _comicPageCount => _comicPages.length;

  bool get _comicVerticalActive =>
      _mode == _ReaderMode.comic && _comicLayout == _ComicLayout.vertical;

  bool get _twoPageSpreadActive {
    if (_mode != _ReaderMode.comic || _comicLayout != _ComicLayout.double) {
      return false;
    }

    final size = MediaQuery.maybeOf(context)?.size;
    if (size == null) {
      return false;
    }

    return size.width > size.height && size.width >= 700;
  }

  int get _comicViewportCount {
    if (_twoPageSpreadActive) {
      return _comicSpreads.length;
    }

    return _comicPageCount;
  }

  /// The two-page spreads, worked out again whenever a page's shape or the
  /// ComicInfo flags change. Pages wider than tall stand alone.
  List<(int, int?)> get _comicSpreads =>
      _comicSpreadCache ??= BookReaderService.comicSpreads(
        _comicPageCount,
        (i) =>
            (_comicInfo?.doublePages.contains(i) ?? false) ||
            (_comicAspectRatios[i] ?? 0) > 1,
      );

  int _comicSpreadOf(int pageIndex) {
    final spreads = _comicSpreads;
    for (var i = 0; i < spreads.length; i++) {
      final (first, second) = spreads[i];
      if (pageIndex <= (second ?? first)) return i;
    }
    return spreads.isEmpty ? 0 : spreads.length - 1;
  }

  String get _comicProgressKeyPrefix {
    final item = _item;
    if (item == null) {
      return 'book_reader_comic_unknown';
    }

    return 'book_reader_comic_${item.serverId}_${item.id}';
  }

  String get _twoPageSpreadPrefKey => 'book_reader_comic_two_page_spread';

  String get _epubProgressPrefKey {
    final item = _item;
    if (item == null) return 'book_reader_epub_unknown_chapter';
    return 'book_reader_epub_${item.serverId}_${item.id}_chapter';
  }

  String get _epubJsPlacePrefKey {
    final item = _item;
    if (item == null) return 'book_reader_epubjs_unknown_place';
    return 'book_reader_epubjs_${item.serverId}_${item.id}_place';
  }

  bool get _reportsEpubProgress =>
      _resolveClient().features.supportsBookProgressReports;

  String get _pdfProgressPrefKey {
    final item = _item;
    if (item == null) return 'book_reader_pdf_unknown_page';
    return 'book_reader_pdf_${item.serverId}_${item.id}_page';
  }

  String get _pdfSavedAtPrefKey => '${_pdfProgressPrefKey}_saved_at';

  String get _comicSavedAtPrefKey => '${_comicProgressKeyPrefix}_saved_at';

  String get _bookmarkPrefKey {
    final item = _item;
    if (item == null) return 'book_reader_bookmarks_unknown';
    return 'book_reader_bookmarks_${item.serverId}_${item.id}';
  }

  String get _highlightPrefKey {
    final item = _item;
    if (item == null) return 'book_reader_highlights_unknown';
    return 'book_reader_highlights_${item.serverId}_${item.id}';
  }

  MediaServerClient _resolveClient() {
    final factory = GetIt.instance<MediaServerClientFactory>();
    if (widget.serverId == null) {
      return GetIt.instance<MediaServerClient>();
    }

    return factory.getClientIfExists(widget.serverId!) ??
        GetIt.instance<MediaServerClient>();
  }

  int? _newerServerPageIndex(SharedPreferences prefs, String savedAtKey) {
    final item = _item;
    if (item == null) return null;
    final savedAtMs = prefs.getInt(savedAtKey);
    return BookReaderService.newerServerPageIndex(
      item,
      localSavedAt: savedAtMs == null
          ? null
          : DateTime.fromMillisecondsSinceEpoch(savedAtMs),
    );
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    HardwareKeyboard.instance.addHandler(_onAnyKey);
    if (PlatformDetection.isTV) {
      InlineBackInterceptor.push(_hideOverlayFromBack);
    }
    unawaited(_loadDisplayPreferences());
    _loadAndPrepare();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    HardwareKeyboard.instance.removeHandler(_onAnyKey);
    InlineBackInterceptor.remove(_hideOverlayFromBack);
    if (_epubSaveDebounce != null) _saveEpubPlace();
    if (_pageSaveDebounce != null) _savePageProgress();
    _releaseComicWorkspace();
    _overlayHideTimer?.cancel();
    _comicFocusNode.dispose();
    _epubFocusNode.dispose();
    _epubContentsFocusNode.dispose();
    for (final node in _comicLayoutFocusNodes.values) {
      node.dispose();
    }
    _pageController.dispose();
    _comicTransformController.dispose();
    _comicFitScroll.dispose();
    _comicVerticalController.dispose();
    _epubScrollController.dispose();
    _pdfSearcher?.dispose();
    _searchField.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused) {
      if (_epubSaveDebounce != null) _saveEpubPlace();
      if (_pageSaveDebounce != null) _savePageProgress();
    }
    if (state == AppLifecycleState.resumed && !_loading && !_loadingContent) {
      _refreshItem();
    }
  }

  /// A screen reader turned on mid-book gets the bars back, and turned off
  /// lets them hide again.
  @override
  void didChangeAccessibilityFeatures() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final reading = MediaQuery.accessibleNavigationOf(context);
      if (reading == _screenReaderOn) return;
      _screenReaderOn = reading;
      if (reading && !_overlayVisible) {
        _setOverlayVisible(true);
      } else {
        _scheduleOverlayHide();
      }
    });
    WidgetsBinding.instance.ensureVisualUpdate();
  }

  void _onEpubRelocated(EpubJsLocation location) {
    setState(() {
      _currentEpubChapter = location.sectionIndex;
      _epubFraction = location.fraction;
      _epubMinutesLeft = location.minutesLeftInSection;
      _epubTocAnchor = location.tocAnchor;
    });
    _epubCfi = location.cfi;
    _epubAtEnd = location.atEnd;
    _epubSaveDebounce?.cancel();
    _epubSaveDebounce = Timer(const Duration(seconds: 2), _saveEpubPlace);
  }

  /// The place saved on this device: a CFI from epub.js, or a chapter and
  /// how far down it from the chapter reader.
  ({String? cfi, int? chapter, double offset, int? ticks, DateTime savedAt})?
  _readEpubPlace(SharedPreferences prefs, int bookBytes) {
    try {
      final raw = jsonDecode(prefs.getString(_epubJsPlacePrefKey) ?? '');
      // A changed file size means the server has a different copy of the
      // book, where the saved CFI may point anywhere.
      if (raw is! Map || raw['bytes'] != bookBytes) return null;
      return (
        cfi: raw['cfi'] as String?,
        chapter: raw['chapter'] as int?,
        offset: (raw['offset'] as num?)?.toDouble() ?? 0,
        ticks: raw['ticks'] as int?,
        savedAt: DateTime.fromMillisecondsSinceEpoch(raw['savedAt'] as int),
      );
    } catch (_) {
      return null;
    }
  }

  /// Saves the exact place on this device and reports the Jellyfin position.
  /// Saves run one after another so an older one can't land last.
  void _saveEpubPlace() {
    _epubSaveDebounce?.cancel();
    _epubSaveDebounce = null;
    final item = _item;
    final cfi = _epubCfi;
    final bytes = _epubBytes;
    if (item == null || bytes == null || (cfi == null && !_useNativeHtmlEpub)) {
      return;
    }
    final fraction = _epubFraction;
    final ticks = fraction != null && _reportsEpubProgress
        ? BookReaderService.epubTicks(fraction)
        : null;
    final atEnd = _epubAtEnd;
    final chapter = _currentEpubChapter;
    final placeKey = _epubJsPlacePrefKey;
    final chapterKey = _epubProgressPrefKey;
    final api = _resolveClient().userLibraryApi;
    final savedAt = DateTime.now().millisecondsSinceEpoch;
    // The ticks kept with the place are the last ones the server took, which
    // is how the next open knows the server position is this one.
    final spot = cfi != null
        ? {'cfi': cfi}
        : {'chapter': chapter, 'offset': _epubChapterOffset};
    String place(int? reported) => jsonEncode({
      ...spot,
      'ticks': reported,
      'bytes': bytes.length,
      'savedAt': savedAt,
    });

    _epubSaveChain = _epubSaveChain.then((_) async {
      try {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString(placeKey, place(_reportedEpubTicks));
        await prefs.setInt(chapterKey, chapter);
        if (ticks == null || ticks == _reportedEpubTicks) return;
        await api.updatePlayedPosition(item.id, positionTicks: ticks);
        _reportedEpubTicks = ticks;
        await prefs.setString(placeKey, place(ticks));
        if (atEnd) await api.markPlayed(item.id);
      } catch (_) {}
    });
  }

  void _onEpubJsError() {
    if (!mounted) return;
    setState(() => _epubJsFailed = true);
    _prepareReaderContent();
  }

  // A scrubber drag settles into one save.
  void _schedulePageSave() {
    _pageSaveDebounce?.cancel();
    _pageSaveDebounce = Timer(
      const Duration(milliseconds: 400),
      _savePageProgress,
    );
  }

  /// Saves the comic or PDF page on this device and reports it to the
  /// server. Saves run one after another so an older one can't land last.
  /// It reads nothing from [context] since it also runs from [dispose].
  void _savePageProgress() {
    _pageSaveDebounce?.cancel();
    _pageSaveDebounce = null;
    final item = _item;
    if (item == null) return;
    final spread =
        _lastSpreadActive == true &&
        _comicLayout == _ComicLayout.double &&
        _comicPageCount > 0;
    final (pageIndex, lastVisibleIndex, pageCount, pageKey, savedAtKey) =
        switch (_mode) {
          _ReaderMode.pdf => (
            _currentPdfPage - 1,
            _currentPdfPage - 1,
            _pdfPageCount,
            _pdfProgressPrefKey,
            _pdfSavedAtPrefKey,
          ),
          _ReaderMode.comic => (
            _currentComicPage,
            spread
                ? _comicSpreads[_comicSpreadOf(_currentComicPage)].$2 ??
                      _currentComicPage
                : _currentComicPage,
            _comicPageCount,
            '${_comicProgressKeyPrefix}_page',
            _comicSavedAtPrefKey,
          ),
          _ => (0, 0, 0, '', ''),
        };
    if (pageCount <= 0) return;
    // The PDF reader keeps its page one based.
    final stored = _mode == _ReaderMode.pdf ? pageIndex + 1 : pageIndex;
    final api = _resolveClient().userLibraryApi;

    _pageSaveChain = _pageSaveChain.then((_) async {
      try {
        final prefs = await SharedPreferences.getInstance();
        // Only a page change updates the save time, so reopening can't
        // outrank a newer page from another device.
        if (prefs.getInt(pageKey) != stored) {
          await prefs.setInt(savedAtKey, DateTime.now().millisecondsSinceEpoch);
        }
        await prefs.setInt(pageKey, stored);
        if (pageIndex == _reportedPageIndex) return;
        // The position goes first so it still saves offline, where
        // markPlayed throws.
        await api.updatePlayedPosition(
          item.id,
          positionTicks: pageIndex * BookReaderService.ticksPerPage,
        );
        _reportedPageIndex = pageIndex;
        if ((lastVisibleIndex + 1) / pageCount >= 0.98) {
          await api.markPlayed(item.id);
        }
      } catch (_) {}
    });
  }

  Future<void> _loadAndPrepare() async {
    await _loadItem();
    if (_item != null && _error == null) {
      await Future.wait([
        _loadBookmarks(),
        _loadHighlights(),
        _prepareReaderContent(),
      ]);
    }
  }

  Future<void> _refreshItem() async {
    await _loadItem(isRefreshing: true);
  }

  Future<void> _loadItem({bool isRefreshing = false}) async {
    final client = _resolveClient();

    if (!isRefreshing) {
      setState(() {
        _loading = true;
        _error = null;
      });
    }

    try {
      final raw = await client.itemsApi.getItem(widget.itemId);
      final item = AggregatedItem(
        id: widget.itemId,
        serverId: widget.serverId ?? client.baseUrl,
        rawData: raw,
      );
      final extension = BookReaderService.detectExtension(item);

      if (extension != null &&
          !BookReaderService.isSupportedExtension(extension)) {
        if (!mounted) return;
        final l10n = AppLocalizations.of(context);
        setState(() {
          _item = item;
          _extension = extension;
          _loading = false;
          _error = l10n.unsupportedBookFormat(extension);
        });
        return;
      }

      if (!mounted) return;
      setState(() {
        _item = item;
        _extension = extension;
        _loading = false;
        if (!isRefreshing) {
          _error = null;
        }
      });
    } catch (e) {
      if (!mounted) return;
      final l10n = AppLocalizations.of(context);
      setState(() {
        _loading = false;
        _error = l10n.failedToLoadBookDetails(describeError(e, l10n));
      });
    }
  }

  Future<void> _prepareReaderContent() async {
    final item = _item;
    if (item == null) {
      return;
    }

    Uri? fallbackUriCandidate;

    if (_epubSaveDebounce != null) _saveEpubPlace();
    if (_pageSaveDebounce != null) _savePageProgress();
    _releaseComicWorkspace();
    setState(() {
      _loadingContent = true;
      _error = null;
      _fallbackMessage = null;
      _comicPages = const [];
      _comicInfo = null;
      _comicSpreadCache = null;
      _nextIssue = null;
      _lastSpreadActive = null;
      _comicAspectRatios.clear();
      _comicMeasuredAspect = null;
      _currentComicPage = 0;
      _comicZoom = 1.0;
      _webLoadProgress = 0;
      _webController = null;
      _fallbackExternalUri = null;
      _overlayVisible = true;
      _overlayHideTimer?.cancel();
      _pdfBytes = null;
      _pdfUri = null;
      _currentPdfPage = 1;
      _pdfPageCount = 0;
      _epubChapterHtml = const [];
      _currentEpubChapter = 0;
      _epubBytes = null;
      _epubChapterChars = const [];
      _epubChapterStyleKey = null;
      _epubChapterOffset = 0;
      _epubSectionCount = 0;
      _epubCfi = null;
      _epubFraction = null;
      _epubAtEnd = false;
      _epubMinutesLeft = null;
      _epubLocations = null;
      _searchVisible = false;
      _clearTextHits();
    });
    _searchField.clear();

    setImmersive(false);
    _resetComicZoom();

    try {
      final offlineRepo = GetIt.instance<OfflineRepository>();
      final offlineItem = await offlineRepo.getItem(item.id);
      final localFilePath = offlineItem?.downloadStatus == 2
          ? offlineItem?.localFilePath
          : null;

      final List<Uri> uris;
      final Map<String, String> headers;
      if (localFilePath != null && await File(localFilePath).exists()) {
        final localUri = File(localFilePath).uri;
        uris = [localUri];
        headers = const {};
        fallbackUriCandidate = localUri;
      } else {
        final client = _resolveClient();
        uris = BookReaderService.buildDownloadUris(client, item);
        fallbackUriCandidate = uris.isNotEmpty ? uris.first : null;
        headers = BookReaderService.buildAuthHeaders(client);
      }

      var ext = _extension ?? '';
      if (ext.isEmpty && localFilePath != null) {
        ext =
            BookReaderService.extractExtensionFromFileName(localFilePath) ?? '';
      }
      if (ext.isEmpty) {
        final probedExt = await BookDocumentService.probeExtensionFromResponse(
          uris,
          headers,
        );
        if (probedExt != null) {
          ext = probedExt;
          if (mounted) {
            setState(() {
              _extension = probedExt;
            });
          }
        }
      }

      if (BookReaderService.comicExtensions.contains(ext)) {
        final pages = await _extractComicPagesForExtension(
          uris,
          headers,
          ext,
        );
        if (pages.isEmpty) {
          throw StateError(
            currentAppLocalizations().noImagePagesFoundInArchive(ext),
          );
        }

        if (!mounted) {
          return;
        }

        setState(() {
          _mode = _ReaderMode.comic;
          _comicPages = pages;
        });

        await _applyComicInfo();
        await _restoreComicState();
        unawaited(_loadNextIssue());
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) {
            _precacheComicNeighbors(_currentComicPage);
          }
        });
      } else if (ext == 'pdf') {
        // Streamed, so a long PDF shows its first pages before the rest has
        // arrived. A browser can't stream it with the sign-in headers.
        final bytes = kIsWeb
            ? await BookDocumentService.downloadBytes(uris, headers)
            : null;
        final uri = bytes == null
            ? await _resolveReadableUri(uris, headers)
            : null;
        if (!mounted) return;
        setState(() {
          _mode = _ReaderMode.pdf;
          _pdfBytes = bytes;
          _pdfUri = uri;
          // pdfrx streams with its own client, which would send Dart's
          // user agent.
          _pdfHeaders = {...headers, 'User-Agent': serverUserAgent};
          _pdfPasswordTries = 0;
          _pdfPassword = null;
          _currentPdfPage = 1;
          _pdfPageCount = 0;
        });
        _scheduleOverlayHide();
      } else if (ext == 'epub') {
        if (!_supportsInAppEpub) {
          if (!mounted) {
            return;
          }

          final l10n = AppLocalizations.of(context);
          setState(() {
            _mode = _ReaderMode.fallback;
            _fallbackMessage = l10n.epubUnavailableOnPlatform;
            _fallbackExternalUri = fallbackUriCandidate;
          });
          return;
        }

        await _prepareEpubReader(uris, headers);
      } else if (ext == 'mobi' || ext == 'azw' || ext == 'azw3') {
        if (!_supportsInAppEpub) {
          if (!mounted) return;
          final l10n = AppLocalizations.of(context);
          setState(() {
            _mode = _ReaderMode.fallback;
            _fallbackMessage = l10n.epubUnavailableOnPlatform;
            _fallbackExternalUri = fallbackUriCandidate;
          });
          return;
        }

        try {
          await _prepareEpubReader(uris, headers, kindleFormat: true);
        } catch (_) {
          // Most likely a DRM protected or unsupported Kindle variant, which
          // we can't unpack. Offer the external viewer instead.
          if (!mounted) return;
          final l10n = AppLocalizations.of(context);
          setState(() {
            _mode = _ReaderMode.fallback;
            _fallbackMessage = l10n.formatCannotRenderInApp(ext);
            _fallbackExternalUri = fallbackUriCandidate;
          });
        }
      } else {
        if (!_supportsEmbeddedWebView) {
          if (!mounted) return;
          final l10n = AppLocalizations.of(context);
          setState(() {
            _mode = _ReaderMode.fallback;
            _fallbackMessage = l10n.embeddedRenderingUnavailable;
          });
          return;
        }

        final uri = await _resolveReadableUri(uris, headers);

        if (!mounted) return;
        setState(() {
          _mode = _ReaderMode.web;
          _webController = null;
          _webUri = uri;
          _webHeaders = headers;
          _webLoadProgress = 0;
        });
      }
    } catch (e) {
      if (!mounted) {
        return;
      }

      final l10n = AppLocalizations.of(context);
      setState(() {
        _mode = _ReaderMode.fallback;
        _fallbackMessage = l10n.failedToOpenInAppReader(describeError(e, l10n));
        _fallbackExternalUri = fallbackUriCandidate;
        _error = l10n.failedToOpenInAppReader(describeError(e, l10n));
      });
    } finally {
      if (mounted) {
        setState(() {
          _loadingContent = false;
        });
        _scheduleOverlayHide();
      }
    }
  }

  Future<void> _openFallbackExternally() async {
    final uri = _fallbackExternalUri;
    if (uri == null) {
      return;
    }

    final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!ok && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            AppLocalizations.of(context).couldNotOpenExternalViewer,
          ),
        ),
      );
    }
  }

  Future<void> _prepareEpubReader(
    List<Uri> uris,
    Map<String, String> headers, {
    bool kindleFormat = false,
  }) async {
    var bytes = await BookDocumentService.downloadBytes(uris, headers);
    if (kindleFormat) {
      bytes = await compute(BookDocumentService.convertKindleToEpub, bytes);
    }
    final tocEntries = await compute(
      BookDocumentService.extractEpubTocEntries,
      bytes,
    );
    if (mounted && tocEntries.isNotEmpty) {
      setState(() => _epubTocEntries = tocEntries);
    }

    final prefs = await SharedPreferences.getInstance();
    final initialChapter = prefs.getInt(_epubProgressPrefKey) ?? 0;
    final item = _item;
    final local = _readEpubPlace(prefs, bytes.length);
    final serverFraction = item == null || !_reportsEpubProgress
        ? null
        : BookReaderService.newerServerEpubFraction(
            item,
            localTicks: local?.ticks,
            localSavedAt: local?.savedAt,
          );

    if (_useEpubJs) {
      final locations = await _readEpubLocations(bytes.length);
      if (!mounted) return;
      setState(() {
        _mode = _ReaderMode.epub;
        _webController = null;
        _epubBytes = bytes;
        _epubLocations = locations;
        _epubChapterHtml = const [];
        _epubStartFraction = serverFraction;
        _epubStartCfi = serverFraction == null ? local?.cfi : null;
        _epubStartSection = initialChapter < 0 ? 0 : initialChapter;
        _currentEpubChapter = _epubStartSection;
        _reportedEpubTicks = local?.ticks;
        _webLoadProgress = 100;
      });
      return;
    }

    final chapters = await _buildEpubChapters(bytes);
    if (!mounted || chapters.html.isEmpty) return;
    _epubChapterChars = chapters.chars;
    final (chapter, offset) = serverFraction != null
        ? _epubChapterAtFraction(serverFraction)
        : (local?.chapter ?? initialChapter, local?.offset ?? 0.0);
    final savedChapter = chapter.clamp(0, chapters.html.length - 1);

    setState(() {
      _mode = _ReaderMode.epub;
      _webController = null;
      _epubBytes = bytes;
      _epubChapterHtml = chapters.html;
      _currentEpubChapter = savedChapter;
      _epubChapterOffset = offset;
      _reportedEpubTicks = local?.ticks;
      _epubFraction = _epubChapterFraction();
      _webLoadProgress = _useNativeHtmlEpub ? 100 : 0;
    });
    if (_useNativeHtmlEpub) _jumpToEpubChapterOffset(offset);
    await prefs.setInt(_epubProgressPrefKey, savedChapter);
  }

  Future<File?> _epubLocationsFile(int bookBytes) async {
    final item = _item;
    if (item == null || kIsWeb) return null;
    final dir = await getApplicationCacheDirectory();
    final name = base64Url.encode(
      utf8.encode('${item.serverId}|${item.id}|$bookBytes'),
    );
    return File('${dir.path}/epub_locations/$name.json');
  }

  Future<String?> _readEpubLocations(int bookBytes) async {
    try {
      final file = await _epubLocationsFile(bookBytes);
      if (file == null || !await file.exists()) return null;
      return await file.readAsString();
    } catch (_) {
      return null;
    }
  }

  Future<void> _saveEpubLocations(int bookBytes, String data) async {
    _epubLocations = data;
    try {
      final file = await _epubLocationsFile(bookBytes);
      if (file == null) return;
      await file.parent.create(recursive: true);
      await file.writeAsString(data);
    } catch (_) {}
  }

  /// Builds a new epub.js view where the reader was after the old one's web
  /// process died, which Android and iOS do to a page in the background.
  void _recoverEpubView() {
    if (!mounted) return;
    setState(() {
      final cfi = _epubCfi;
      if (cfi != null) {
        _epubStartCfi = cfi;
        _epubStartFraction = null;
      }
      _clearTextHits();
      _epubViewGeneration++;
    });
  }

  Future<void> _openBookLink(String href) async {
    final uri = Uri.tryParse(href);
    var opened = false;
    if (uri != null && const {'http', 'https', 'mailto'}.contains(uri.scheme)) {
      try {
        opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
      } catch (_) {}
    }
    if (opened || !mounted) return;
    final l10n = AppLocalizations.of(context);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(l10n.readerLinkFailed)));
  }

  void _showEpubNote(String text) {
    if (!mounted) return;
    final colors = _pageColors;
    final l10n = AppLocalizations.of(context);
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: colors.background,
      showDragHandle: true,
      isScrollControlled: true,
      constraints: BoxConstraints(
        maxWidth: 720,
        maxHeight: MediaQuery.sizeOf(context).height * 0.6,
      ),
      builder: (context) => SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.note,
                style: TextStyle(
                  color: _readerAccent,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              SelectableText(
                text,
                style: TextStyle(
                  color: colors.foreground,
                  fontSize: 16,
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// The chapter reader's HTML for the current style, built on another
  /// isolate since it parses the whole book and inlines its images.
  Future<({List<String> html, List<int> chars})> _buildEpubChapters(
    Uint8List bytes,
  ) async {
    final styleKey = _settings.epubStyleKey;
    final chapters = await compute(
      _epubChaptersOf,
      (bytes, _currentEpubTheme, _epubStyle()),
    );
    _epubChapterStyleKey = styleKey;
    return chapters;
  }

  static ({List<String> html, List<int> chars}) _epubChaptersOf(
    (Uint8List, BookDocumentTheme, BookDocumentStyle) args,
  ) {
    final html = BookDocumentService.extractEpubChapterHtml(
      args.$1,
      theme: args.$2,
      style: args.$3,
    );
    return (html: html, chars: [for (final h in html) _visibleTextLength(h)]);
  }

  static int _visibleTextLength(String html) => _visibleText(html).length;

  static String _visibleText(String html) => html
      .replaceAll(RegExp(r'<style[^>]*>.*?</style>', dotAll: true), ' ')
      .replaceAll(RegExp(r'<[^>]*>'), ' ')
      .replaceAll(RegExp(r'\s+'), ' ')
      .trim();

  /// The chapter reader's share of the book, counted in characters like
  /// epub.js counts its locations, so a place read here lands close by on
  /// other devices.
  double? _epubChapterFraction() {
    final chars = _epubChapterChars;
    if (chars.isEmpty) return null;
    final total = chars.fold<int>(0, (a, b) => a + b);
    if (total <= 0) return null;
    final chapter = _currentEpubChapter.clamp(0, chars.length - 1);
    final before = chars.take(chapter).fold<int>(0, (a, b) => a + b);
    return ((before + chars[chapter] * _epubChapterOffset) / total)
        .clamp(0.0, 1.0);
  }

  /// The chapter, and how far down it, that [fraction] of the book falls in.
  (int, double) _epubChapterAtFraction(double fraction) {
    final chars = _epubChapterChars;
    final total = chars.fold<int>(0, (a, b) => a + b);
    if (total <= 0) return (0, 0);
    var target = fraction.clamp(0.0, 1.0) * total;
    for (var i = 0; i < chars.length; i++) {
      if (target < chars[i] || i == chars.length - 1) {
        return (i, chars[i] > 0 ? (target / chars[i]).clamp(0.0, 1.0) : 0);
      }
      target -= chars[i];
    }
    return (0, 0);
  }

  /// Scrolls the chapter reader [offset] of the way down its chapter. A long
  /// chapter takes a few frames to lay out, and a restyled one shows its old
  /// text until the new one is ready, so the jump repeats until the height
  /// has held still for a few frames, or the reader scrolls. [lead] stops
  /// that share of the screen short of the place.
  void _jumpToEpubChapterOffset(double offset, {double lead = 0}) {
    final jump = ++_epubOffsetJumpId;
    double? lastMax;
    double? jumpedTo;
    var stableFrames = 0;
    var frames = 0;
    void attempt() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted || jump != _epubOffsetJumpId || ++frames > 240) return;
        final controller = _epubScrollController;
        if (controller.hasClients) {
          final position = controller.position;
          final max = position.maxScrollExtent;
          if (max == lastMax) {
            if (jumpedTo != null && (position.pixels - jumpedTo!).abs() > 1) {
              return;
            }
            if (max > 0 && ++stableFrames >= 8) return;
          } else {
            stableFrames = 0;
            lastMax = max;
            if (max > 0) {
              controller.jumpTo(
                jumpedTo = (max * offset - lead * position.viewportDimension)
                    .clamp(0.0, max),
              );
            }
          }
        }
        attempt();
        WidgetsBinding.instance.scheduleFrame();
      });
    }

    attempt();
  }

  /// Keeps the chapter reader's place after it scrolled or changed chapter.
  void _onEpubChapterMoved() {
    setState(() => _epubFraction = _epubChapterFraction());
    _epubAtEnd =
        _currentEpubChapter >= _epubChapterHtml.length - 1 &&
        _epubChapterOffset >= 0.98;
    _epubSaveDebounce?.cancel();
    _epubSaveDebounce = Timer(const Duration(seconds: 2), _saveEpubPlace);
  }

  bool _shouldAllowEpubNavigation(String url, {required bool isMainFrame}) {
    if (!isMainFrame) {
      return true;
    }

    final uri = Uri.tryParse(url);
    if (uri == null) {
      return false;
    }
    if (!uri.hasScheme) {
      return false;
    }

    const allowedSchemes = {'about', 'data', 'http', 'https', 'file'};
    return allowedSchemes.contains(uri.scheme.toLowerCase());
  }

  Future<void> _loadEpubChapter(int index) async {
    if (_useEpubJs) {
      if (_epubSectionCount > 0) {
        await _epubJs.displaySection(index.clamp(0, _epubSectionCount - 1));
      }
      return;
    }
    if (_epubChapterHtml.isEmpty) {
      return;
    }

    final clamped = index.clamp(0, _epubChapterHtml.length - 1);

    final controller = _webController;
    if (controller != null) {
      await controller.loadData(data: _epubChapterHtml[clamped]);
    }

    if (!mounted) {
      return;
    }

    setState(() {
      _currentEpubChapter = clamped;
      _epubChapterOffset = 0;
      _webLoadProgress = controller == null ? 100 : 0;
    });
    _onEpubChapterMoved();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_epubProgressPrefKey, clamped);
  }

  /// Load an EPUB chapter for screenful paging. When [landAtBottom] is set the
  /// new chapter opens scrolled to its end, so paging back from the top of a
  /// chapter lands at the bottom of the previous one.
  Future<void> _epubGoToChapter(int index, {bool landAtBottom = false}) async {
    if (index < 0 || index >= _epubChapterHtml.length) {
      return;
    }
    // Set on every navigation so a stale value can't carry into a forward jump.
    _epubScrollToBottomOnLoad = landAtBottom;
    await _loadEpubChapter(index);

    if (_useNativeHtmlEpub && landAtBottom) {
      _epubChapterOffset = 1;
      _jumpToEpubChapterOffset(1);
    }
  }

  /// Turn one screenful in [dir] (1 forward, -1 back), scrolling within the
  /// current chapter and crossing into the neighbour once its edge is reached.
  Future<void> _epubPage(int dir) async {
    final forward = dir > 0;
    if (_useEpubJs) {
      await (forward ? _epubJs.next() : _epubJs.prev());
      return;
    }
    if (_useNativeHtmlEpub) {
      if (!_epubScrollController.hasClients) {
        return;
      }
      final pos = _epubScrollController.position;
      final atEdge = forward
          ? pos.pixels >= pos.maxScrollExtent - 8
          : pos.pixels <= 8;
      if (atEdge) {
        await _epubGoToChapter(
          _currentEpubChapter + dir,
          landAtBottom: !forward,
        );
      } else {
        await _epubScrollByFraction(0.9 * dir);
      }
      return;
    }

    final result = await _webController?.evaluateJavascript(
      source: 'window.__moonfinPage ? window.__moonfinPage($dir) : null',
    );
    if (result?.toString() == 'edge') {
      await _epubGoToChapter(_currentEpubChapter + dir, landAtBottom: !forward);
    }
  }

  Future<void> _epubPageForward() => _epubPage(1);

  Future<void> _epubPageBack() => _epubPage(-1);

  void _handleEpubTap(TapUpDetails details) {
    final width = MediaQuery.sizeOf(context).width;
    final edge = width * 0.3;
    final x = details.localPosition.dx;
    final rtl = _epubIsRtl;
    if (x < edge) {
      rtl ? _epubPageForward() : _epubPageBack();
    } else if (x > width - edge) {
      rtl ? _epubPageBack() : _epubPageForward();
    } else {
      _toggleOverlay();
    }
  }

  KeyEventResult _onEpubKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent || _mode != _ReaderMode.epub) {
      return KeyEventResult.ignored;
    }
    if (!_desktopInputEnabled && !PlatformDetection.isTV) {
      return KeyEventResult.ignored;
    }
    // Keys typed into a text field, like the search bar, belong to it.
    final focused = FocusManager.instance.primaryFocus?.context;
    if (focused?.findAncestorStateOfType<EditableTextState>() != null) {
      return KeyEventResult.ignored;
    }

    final key = event.logicalKey;
    final rtl = _epubIsRtl;
    final shift = HardwareKeyboard.instance.isShiftPressed;
    final isSelect =
        key == LogicalKeyboardKey.select || key == LogicalKeyboardKey.enter;

    // On TV, Select toggles the chrome, and while it's showing the D-pad
    // moves between the chrome buttons. The page covers the whole screen, so
    // the D-pad can't find the buttons from it and is put on Contents.
    if (PlatformDetection.isTV) {
      if (isSelect) {
        _toggleOverlay();
        return KeyEventResult.handled;
      }
      if (_overlayVisible) {
        if (node.hasPrimaryFocus && key.isDirectional) {
          _epubContentsFocusNode.requestFocus();
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      }
    } else if (isSelect && _useEpubJs && !_keyboardIsOnBars) {
      // Enter does the same on a keyboard, except on the bars, where it
      // presses the button it's on.
      _toggleOverlay();
      return KeyEventResult.handled;
    }

    if (key == LogicalKeyboardKey.arrowRight) {
      rtl ? _epubPageBack() : _epubPageForward();
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowLeft) {
      rtl ? _epubPageForward() : _epubPageBack();
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.pageDown ||
        (key == LogicalKeyboardKey.space && !shift)) {
      _epubPageForward();
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.pageUp ||
        (key == LogicalKeyboardKey.space && shift)) {
      _epubPageBack();
      return KeyEventResult.handled;
    }

    // Fine scrolling and chapter-edge jumps only apply to the native scroll
    // view; the WebView handles these keys itself.
    if (_useNativeHtmlEpub) {
      if (key == LogicalKeyboardKey.arrowDown) {
        _epubScrollByFraction(0.4);
        return KeyEventResult.handled;
      }
      if (key == LogicalKeyboardKey.arrowUp) {
        _epubScrollByFraction(-0.4);
        return KeyEventResult.handled;
      }
      if (key == LogicalKeyboardKey.home && _epubScrollController.hasClients) {
        _epubScrollController.jumpTo(0);
        return KeyEventResult.handled;
      }
      if (key == LogicalKeyboardKey.end && _epubScrollController.hasClients) {
        _epubScrollController.jumpTo(
          _epubScrollController.position.maxScrollExtent,
        );
        return KeyEventResult.handled;
      }
    }

    return KeyEventResult.ignored;
  }

  Future<void> _epubScrollByFraction(double fraction) async {
    if (!_epubScrollController.hasClients) {
      return;
    }
    final pos = _epubScrollController.position;
    await _epubScrollController.animateTo(
      (pos.pixels + pos.viewportDimension * fraction).clamp(
        0.0,
        pos.maxScrollExtent,
      ),
      duration: const Duration(milliseconds: 150),
      curve: Curves.easeOut,
    );
  }

  /// JS injected into the EPUB WebView: installs tap-zone, keyboard and
  /// programmatic screenful paging. Idempotent per document.
  static String _epubNavScript({required bool rtl}) {
    return '''
(function () {
  if (window.__moonfinNavInstalled) return;
  window.__moonfinNavInstalled = true;
  var RTL = $rtl;
  function atBottom() {
    return window.innerHeight + window.scrollY >=
      document.documentElement.scrollHeight - 8;
  }
  function atTop() { return window.scrollY <= 8; }
  window.__moonfinPage = function (dir) {
    if (dir > 0 ? atBottom() : atTop()) return 'edge';
    window.scrollBy(0, (dir > 0 ? 1 : -1) * window.innerHeight * 0.9);
    return 'paged';
  };
  function page(dir) {
    if (window.__moonfinPage(dir) === 'edge' && window.flutter_inappwebview) {
      window.flutter_inappwebview.callHandler(
        'moonfinReaderNav', dir > 0 ? 'nextChapter' : 'prevChapter');
    }
  }
  document.addEventListener('click', function (e) {
    if (e.target && e.target.closest && e.target.closest('a')) return;
    var sel = window.getSelection();
    if (sel && sel.toString().length > 0) return;
    var w = window.innerWidth, edge = w * 0.3;
    if (e.clientX < edge) page(RTL ? 1 : -1);
    else if (e.clientX > w - edge) page(RTL ? -1 : 1);
    else if (window.flutter_inappwebview) {
      window.flutter_inappwebview.callHandler('moonfinReaderNav', 'toggle');
    }
  });
  document.addEventListener('keydown', function (e) {
    var k = e.key;
    if (k === 'ArrowRight') page(RTL ? -1 : 1);
    else if (k === 'ArrowLeft') page(RTL ? 1 : -1);
    else if (k === 'PageDown') page(1);
    else if (k === 'PageUp') page(-1);
    else if (k === ' ') page(e.shiftKey ? -1 : 1);
    else return;
    e.preventDefault();
  });
})();
''';
  }

  Future<void> _goToPdfPage(int targetPage) async {
    final count = _pdfPageCount;
    if (count <= 0) {
      return;
    }

    final clamped = targetPage.clamp(1, count);
    await _pdfController.goToPage(
      pageNumber: clamped,
      anchor: _pdfPaged ? PdfPageAnchor.all : null,
    );
    if (!mounted) {
      return;
    }

    setState(() {
      _currentPdfPage = clamped;
    });
  }

  PdfViewerParams _pdfViewerParams() => PdfViewerParams(
    layoutPages: _pdfPaged ? _layoutPdfPages : null,
    // The viewer's own guess expects pages laid out in reading order, which
    // a right to left layout isn't, so page mode picks the page showing most.
    calculateCurrentPageNumber: _pdfPaged ? _pdfPageShowingMost : null,
    // A page mode swipe barely glides, so it can settle on a page.
    interactionEndFrictionCoefficient: _pdfPaged ? 1e-30 : 0.0000135,
    // In page mode the wheel turns pages in _handlePdfPointerSignal. Null
    // would make pdfrx zoom instead and snap back to the old page.
    scrollByMouseWheel: _pdfPaged ? 0 : 0.2,
    keyHandlerParams: PdfViewerKeyHandlerParams(
      autofocus: !PlatformDetection.isTV,
      // On TV the reader's own focus takes the remote, see [_onComicTvKey].
      canRequestFocus: !PlatformDetection.isTV,
    ),
    onKey: _onPdfKey,
    onGeneralTap: _onPdfTap,
    onInteractionStart: (_) {
      _pdfPanStartPage = _currentPdfPage;
      _pdfSnapId++;
    },
    onInteractionEnd: _snapPdfPage,
    onViewSizeChanged: (viewSize, oldViewSize, controller) {
      _pdfViewSize = viewSize;
      if (_pdfPaged && oldViewSize != null && controller.isReady) {
        controller.invalidate();
        WidgetsBinding.instance.addPostFrameCallback(
          (_) => _goToPdfPage(_currentPdfPage),
        );
      }
    },
    pagePaintCallbacks: [
      (canvas, pageRect, page) =>
          _pdfSearcher?.pageTextMatchPaintCallback(canvas, pageRect, page),
    ],
    onViewerReady: (document, controller) async {
      _pdfPasswordReplayed = false;
      _pdfSearcher ??= PdfTextSearcher(controller)
        ..addListener(() {
          if (!mounted) return;
          setState(() {});
          final searcher = _pdfSearcher!;
          if (_pdfPaged &&
              searcher.currentIndex == null &&
              searcher.matches.isNotEmpty) {
            _showPdfMatch(next: true);
          }
        });
      if (!mounted) {
        return;
      }
      final pageCount = controller.pageCount;
      // The viewer was built again for a new layout and keeps its page.
      if (_pdfPageCount > 0) {
        await _goToPdfPage(_currentPdfPage);
        return;
      }
      final prefs = await SharedPreferences.getInstance();
      final serverPageIndex = _newerServerPageIndex(prefs, _pdfSavedAtPrefKey);
      final initialPage = serverPageIndex != null
          ? serverPageIndex + 1
          : (prefs.getInt(_pdfProgressPrefKey) ?? 1);
      final savedPage = initialPage.clamp(1, pageCount);
      _reportedPageIndex = savedPage - 1;
      final outline = await document.loadOutline();
      if (mounted) {
        final flat = _flattenPdfOutline(outline, 0);
        setState(() {
          _pdfPageCount = pageCount;
          _currentPdfPage = savedPage;
          if (flat.isNotEmpty) _pdfOutline = flat;
        });
      }
      if (mounted && (savedPage > 1 || _pdfPaged)) {
        await _goToPdfPage(savedPage);
      }
    },
    onPageChanged: (pageNumber) {
      if (!mounted || pageNumber == null) {
        return;
      }
      setState(() {
        _currentPdfPage = pageNumber;
      });
      _schedulePageSave();
    },
  );

  /// Page mode lays the pages out side by side at one height, each in a
  /// slot at least as wide as the screen at that height, so a page fitted to
  /// the screen shows none of its neighbors. Right to left books start at
  /// the right.
  PdfPageLayout _layoutPdfPages(List<PdfPage> pages, PdfViewerParams params) {
    final view = _pdfViewSize;
    final height = pages.fold(0.0, (h, page) => math.max(h, page.height));
    final slotMin = view == null || view.height <= 0
        ? 0.0
        : height * view.width / view.height;
    final rects = List<Rect>.filled(pages.length, Rect.zero);
    var x = 0.0;
    for (var n = 0; n < pages.length; n++) {
      final i = _pdfRtl ? pages.length - 1 - n : n;
      final page = pages[i];
      final width = page.height > 0 ? page.width * height / page.height : 0.0;
      final slot = math.max(width, slotMin);
      rects[i] = Rect.fromLTWH(x + (slot - width) / 2, 0, width, height);
      x += slot;
    }
    return PdfPageLayout(
      pageLayouts: rects,
      documentSize: Size(x, height),
    );
  }

  int? _pdfPageShowingMost(
    Rect visible,
    List<Rect> pages,
    PdfViewerController controller,
  ) {
    int? best;
    var bestArea = 0.0;
    for (var i = 0; i < pages.length; i++) {
      final overlap = pages[i].intersect(visible);
      if (overlap.width <= 0 || overlap.height <= 0) continue;
      final area = overlap.width * overlap.height;
      if (area > bestArea) {
        bestArea = area;
        best = i + 1;
      }
    }
    return best;
  }

  /// Ends a page mode swipe on a page: the next one after a quick swipe,
  /// otherwise the one that fills most of the screen. A zoomed page pans
  /// freely instead.
  void _snapPdfPage(ScaleEndDetails details) {
    final start = _pdfPanStartPage;
    _pdfPanStartPage = null;
    final controller = _pdfController;
    if (!_pdfPaged || start == null || !controller.isReady) return;
    final fit = controller.calcMatrixForFit(pageNumber: start);
    if (fit != null &&
        controller.currentZoom > fit.getMaxScaleOnAxis() * 1.05) {
      return;
    }
    final vx = details.velocity.pixelsPerSecond.dx;
    final forward = _pdfRtl ? vx > 0 : vx < 0;
    final target = vx.abs() > 250
        ? start + (forward ? 1 : -1)
        : (controller.pageNumber ?? start);
    // The viewer's own glide starts after this and would undo a jump made
    // now, so the page settles once it has stopped.
    final snap = ++_pdfSnapId;
    Future.delayed(const Duration(milliseconds: 180), () {
      if (mounted && snap == _pdfSnapId) _goToPdfPage(target);
    });
  }

  /// The comic reader's tap zones: the sides turn the page in page mode and
  /// the middle shows or hides the bars.
  bool _onPdfTap(
    BuildContext context,
    PdfViewerController controller,
    PdfViewerGeneralTapHandlerDetails details,
  ) {
    if (details.type != PdfViewerGeneralTapType.tap ||
        details.tapOn == PdfViewerPart.selectedText) {
      return false;
    }
    final width = _pdfViewSize?.width ?? MediaQuery.sizeOf(context).width;
    final x = width > 0 ? details.localPosition.dx / width : 0.5;
    if (_pdfPaged && x < 0.3) {
      _pdfRtl ? _nextPdfPage() : _previousPdfPage();
    } else if (_pdfPaged && x > 0.7) {
      _pdfRtl ? _previousPdfPage() : _nextPdfPage();
    } else {
      _toggleOverlay();
    }
    return true;
  }

  /// In page mode the arrows follow the reading direction and turn pages.
  /// Scrolling keeps the viewer's own keys.
  bool? _onPdfKey(
    PdfViewerKeyHandlerParams params,
    LogicalKeyboardKey key,
    bool isRealKeyPress,
  ) {
    if (!_pdfPaged) return null;
    final forward = _pdfRtl
        ? LogicalKeyboardKey.arrowLeft
        : LogicalKeyboardKey.arrowRight;
    final back = _pdfRtl
        ? LogicalKeyboardKey.arrowRight
        : LogicalKeyboardKey.arrowLeft;
    if (key == forward ||
        key == LogicalKeyboardKey.pageDown ||
        key == LogicalKeyboardKey.arrowDown ||
        key == LogicalKeyboardKey.space) {
      _nextPdfPage();
      return true;
    }
    if (key == back ||
        key == LogicalKeyboardKey.pageUp ||
        key == LogicalKeyboardKey.arrowUp) {
      _previousPdfPage();
      return true;
    }
    return null;
  }

  /// The wheel turns one page per burst in page mode, like the comic reader.
  void _handlePdfPointerSignal(PointerSignalEvent event) {
    if (!_pdfPaged || event is! PointerScrollEvent) return;
    final keys = HardwareKeyboard.instance.logicalKeysPressed;
    if (keys.contains(LogicalKeyboardKey.controlLeft) ||
        keys.contains(LogicalKeyboardKey.controlRight) ||
        keys.contains(LogicalKeyboardKey.metaLeft) ||
        keys.contains(LogicalKeyboardKey.metaRight)) {
      return;
    }
    final now = DateTime.now().millisecondsSinceEpoch;
    final burstStart = now - _lastPdfWheelMs > 250;
    _lastPdfWheelMs = now;
    if (!burstStart) return;
    final delta = event.scrollDelta.dy != 0
        ? event.scrollDelta.dy
        : event.scrollDelta.dx;
    if (delta > 0) {
      _nextPdfPage();
    } else if (delta < 0) {
      _previousPdfPage();
    }
  }

  /// Scrolls most of a screen, for a remote in scroll mode.
  void _scrollPdf(int dir) {
    final controller = _pdfController;
    if (!controller.isReady) return;
    final view = controller.visibleRect;
    controller.goToPosition(
      documentOffset: view.center.translate(0, dir * view.height * 0.85),
      duration: const Duration(milliseconds: 200),
    );
  }

  Future<String?> _askPdfPassword() async {
    if (!mounted) return null;
    // A viewer rebuilt for another layout opens the document again, so it
    // gets the password that worked instead of a new prompt.
    final known = _pdfPassword;
    if (known != null && !_pdfPasswordReplayed) {
      _pdfPasswordReplayed = true;
      return known;
    }
    final wrong = _pdfPasswordTries++ > 0;
    final field = TextEditingController();
    final l10n = AppLocalizations.of(context);
    final password = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.passwordRequired),
        content: TextField(
          controller: field,
          autofocus: true,
          obscureText: true,
          decoration: InputDecoration(
            labelText: l10n.password,
            errorText: wrong ? l10n.readerPdfWrongPassword : null,
            errorMaxLines: 3,
          ),
          onSubmitted: (value) => Navigator.of(context).pop(value),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(field.text),
            child: Text(l10n.ok),
          ),
        ],
      ),
    );
    // Without a password pdfrx shows a raw error and stack trace, so Cancel
    // leaves the reader.
    if (password == null && mounted) Navigator.of(context).maybePop();
    _pdfPassword = password;
    _pdfPasswordReplayed = true;
    return password;
  }

  Future<void> _setPdfPaged(bool paged) async {
    if (_pdfPaged == paged) return;
    setState(() => _pdfPaged = paged);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_pdfPagedPrefKey, paged);
  }

  Future<void> _setPdfRtl(bool rtl) async {
    if (_pdfRtl == rtl) return;
    setState(() => _pdfRtl = rtl);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_pdfRtlPrefKey, rtl);
  }

  Future<void> _nextPdfPage() => _goToPdfPage(_currentPdfPage + 1);

  Future<void> _previousPdfPage() => _goToPdfPage(_currentPdfPage - 1);

  void _toggleOverlay() => _setOverlayVisible(!_overlayVisible);

  void _setOverlayVisible(bool visible) {
    setState(() {
      _overlayVisible = visible;
    });
    setImmersive(!visible);
    final fixedLayout =
        _mode == _ReaderMode.comic || _mode == _ReaderMode.pdf;
    if (visible) {
      _scheduleOverlayHide();
      if (PlatformDetection.isTV && fixedLayout) {
        _focusComicBars();
      }
      return;
    }
    _overlayHideTimer?.cancel();
    // Take focus out of the hidden bars, so the remote's next press reaches
    // [_onComicTvKey] or [_onEpubKey].
    if (PlatformDetection.isTV && fixedLayout) {
      _comicFocusNode.requestFocus();
    }
    if (PlatformDetection.isTV && _mode == _ReaderMode.epub) {
      _epubFocusNode.requestFocus();
    }
  }

  /// Shows the bars, or keeps them up a little longer if they're showing.
  void _revealOverlay() {
    if (_overlayVisible) {
      _scheduleOverlayHide();
    } else {
      _setOverlayVisible(true);
    }
  }

  /// The eye button that keeps the bars up is only in the comic and PDF
  /// controls, so books don't follow it. epub.js shows the page a while after
  /// the bars, which wait for it. The chapter reader keeps its bars, since on
  /// desktop a tap on its text can't bring them back.
  ///
  /// None of them hide while a screen reader is on, since it can't find
  /// controls that are gone or the spot that brings them back.
  bool get _overlayHidesItself =>
      !MediaQuery.accessibleNavigationOf(context) &&
      switch (_mode) {
        _ReaderMode.epub => _useEpubJs && _epubSectionCount > 0,
        _ReaderMode.comic || _ReaderMode.pdf => _overlayAutoHide,
        _ => false,
      };

  /// The reader's bars hide after a few seconds, like the photo player's, so
  /// they don't cover the top and bottom of the page. They stay while the
  /// mouse is over them or a finger is down on them, and the eye button in the
  /// comic and PDF controls keeps them up for good.
  void _scheduleOverlayHide() {
    _overlayHideTimer?.cancel();
    if (!_overlayHidesItself ||
        !_overlayVisible ||
        _overlayHovered ||
        _searchVisible) {
      return;
    }
    _overlayHideTimer = Timer(const Duration(seconds: 4), () {
      if (!mounted || !_overlayVisible || !_overlayHidesItself) return;
      // Leave the bars up under the contents sheet, and try again later.
      if (ModalRoute.of(context)?.isCurrent == false) {
        _scheduleOverlayHide();
        return;
      }
      _setOverlayVisible(false);
    });
  }

  Future<void> _setOverlayAutoHide(bool value) async {
    setState(() => _overlayAutoHide = value);
    _scheduleOverlayHide();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_comicAutoHidePrefKey, value);
  }

  /// While the bars hide by themselves, moving the mouse brings them up, so a
  /// click on the page only toggles them for touch. With hiding turned off, a
  /// click toggles them too.
  void _toggleOverlayFromTap(PointerDeviceKind kind) {
    if (kind != PointerDeviceKind.mouse || !_overlayAutoHide) {
      _toggleOverlay();
    }
  }

  /// Any press on a TV remote keeps the bars up, wherever focus is in them. On
  /// a keyboard only Tab and the keys used on a book's bars do, since the rest
  /// turn pages. This runs ahead of the focus tree and never claims the key.
  bool _onAnyKey(KeyEvent event) {
    if (_overlayVisible &&
        (PlatformDetection.isTV ||
            (_mode == _ReaderMode.epub &&
                (event.logicalKey == LogicalKeyboardKey.tab ||
                    _keyboardIsOnBars)))) {
      _scheduleOverlayHide();
    }
    return false;
  }

  bool get _keyboardIsOnBars {
    final focused = FocusManager.instance.primaryFocus?.context;
    return focused?.findAncestorWidgetOfExactType<ReaderTopBar>() != null ||
        focused?.findAncestorWidgetOfExactType<ReaderSearchBar>() != null ||
        focused?.findAncestorWidgetOfExactType<ReaderBottomBar>() != null;
  }

  /// On TV, Back hides the comic reader's bars, whether or not they'd hide by
  /// themselves, and only leaves the reader once they're hidden or fading.
  /// Back pops this route before the focus tree sees the key, so the bars
  /// claim it through the interceptor while they're up.
  bool _hideOverlayFromBack() {
    final hasBars = _mode == _ReaderMode.comic
        ? _comicPages.isNotEmpty
        : _mode == _ReaderMode.epub || _mode == _ReaderMode.pdf;
    if (!hasBars ||
        _loading ||
        _loadingContent ||
        ModalRoute.of(context)?.isCurrent == false) {
      return false;
    }
    if (_overlayVisible) {
      _setOverlayVisible(false);
      return true;
    }
    // A zoomed page comes back to the whole page before Back leaves.
    if (_mode == _ReaderMode.comic && _comicZoomed) {
      _resetComicZoom();
      return true;
    }
    return false;
  }

  /// Puts the remote on the current layout's button, where a stray OK
  /// changes nothing. The D-pad can't find the bars from the page, which
  /// covers the whole screen.
  void _focusComicBars() {
    final layout = _mode != _ReaderMode.pdf
        ? _comicLayout
        : (_pdfPaged ? _ComicLayout.single : _ComicLayout.vertical);
    _comicLayoutFocusNodes[layout]!.requestFocus();
  }

  /// On TV, while the comic reader's bars are hidden, the D-pad turns the page
  /// and Select or the rest of the D-pad brings the bars back. While they're
  /// up the remote moves through them. Back is handled by
  /// [_hideOverlayFromBack], and other buttons like volume are left for the
  /// system.
  KeyEventResult _onComicTvKey(FocusNode node, KeyEvent event) {
    final key = event.logicalKey;
    if (!PlatformDetection.isTV ||
        !event.isActionable ||
        !(key.isSelectKey || key.isDirectional)) {
      return KeyEventResult.ignored;
    }
    if (_overlayVisible) {
      if (!node.hasPrimaryFocus) return KeyEventResult.ignored;
      if (event is KeyDownEvent) _focusComicBars();
      return KeyEventResult.handled;
    }
    if (_mode == _ReaderMode.pdf) {
      if (key.isLeftKey || key.isRightKey) {
        final forward = _pdfPaged && _pdfRtl ? key.isLeftKey : key.isRightKey;
        forward ? _nextPdfPage() : _previousPdfPage();
        return KeyEventResult.handled;
      }
      if (key.isUpKey || key.isDownKey) {
        if (_pdfPaged) {
          key.isDownKey ? _nextPdfPage() : _previousPdfPage();
        } else {
          _scrollPdf(key.isDownKey ? 1 : -1);
        }
        return KeyEventResult.handled;
      }
      if (event is KeyDownEvent) _setOverlayVisible(true);
      return KeyEventResult.handled;
    }
    if (key.isSelectKey && _onNextIssueCard) {
      if (event is KeyDownEvent) _openNextIssue();
      return KeyEventResult.handled;
    }
    if (_comicZoomed && key.isDirectional) {
      _panComic(
        key.isLeftKey ? -1 : (key.isRightKey ? 1 : 0),
        key.isUpKey ? -1 : (key.isDownKey ? 1 : 0),
      );
      return KeyEventResult.handled;
    }
    final rtl = _comicDirection == _ComicDirection.rtl;
    final vertical = _comicLayout == _ComicLayout.vertical;
    // A page fitted to its width scrolls with up and down before the next
    // press turns it.
    if (!vertical &&
        _comicFit == _ComicFit.width &&
        (key.isDownKey || key.isUpKey)) {
      final dir = key.isDownKey ? 1 : -1;
      if (!_scrollComicFit(dir)) {
        dir > 0 ? _nextComicPage() : _previousComicPage();
      }
      return KeyEventResult.handled;
    }
    final forward = vertical
        ? key.isDownKey
        : (rtl ? key.isLeftKey : key.isRightKey);
    final back = vertical
        ? key.isUpKey
        : (rtl ? key.isRightKey : key.isLeftKey);
    if (forward || back) {
      if (vertical) {
        _scrollComicVertical(forward ? 1 : -1);
      } else if (!(_comicFit == _ComicFit.height &&
          _scrollComicFit(forward ? 1 : -1))) {
        forward ? _nextComicPage() : _previousComicPage();
      }
      return KeyEventResult.handled;
    }
    if (event is KeyDownEvent) _setOverlayVisible(true);
    return KeyEventResult.handled;
  }

  Widget _holdOverlayWhileUsed(Widget child) {
    // A see-through region would also hand a tap on the bars to the page
    // below, whose double tap holds every press back.
    return MouseRegion(
      hitTestBehavior: HitTestBehavior.deferToChild,
      onEnter: (_) {
        _overlayHovered = true;
        _overlayHideTimer?.cancel();
      },
      onExit: (_) {
        _overlayHovered = false;
        _scheduleOverlayHide();
      },
      child: Listener(
        onPointerDown: (_) => _overlayHideTimer?.cancel(),
        onPointerUp: (_) => _scheduleOverlayHide(),
        onPointerCancel: (_) => _scheduleOverlayHide(),
        child: child,
      ),
    );
  }

  Future<Uri> _resolveReadableUri(
    List<Uri> uris,
    Map<String, String> headers,
  ) async {
    final client = HttpClient()..userAgent = serverUserAgent;
    final l10n = AppLocalizations.of(context);
    try {
      HttpException? lastError;

      for (final uri in uris) {
        if (uri.scheme == 'file') {
          final file = File.fromUri(uri);
          if (await file.exists()) {
            return uri;
          }

          lastError = HttpException(l10n.missingLocalFileForReader('$uri'));
          continue;
        }

        var request = await client.openUrl('HEAD', uri);
        headers.forEach(request.headers.add);
        var response = await request.close();

        if (response.statusCode == HttpStatus.methodNotAllowed ||
            response.statusCode == HttpStatus.notImplemented) {
          await response.drain<void>();
          request = await client.getUrl(uri);
          headers.forEach(request.headers.add);
          request.headers.set(HttpHeaders.rangeHeader, 'bytes=0-0');
          response = await request.close();
        }

        if (response.statusCode >= 200 && response.statusCode < 400) {
          await response.drain<void>();
          return uri;
        }

        await response.drain<void>();
        lastError = HttpException(
          l10n.httpStatusWhileOpeningBookData(response.statusCode, '$uri'),
        );
      }

      throw lastError ?? HttpException(l10n.noReadableBookEndpointAvailable);
    } finally {
      client.close(force: true);
    }
  }

  Future<List<_ComicPage>> _extractComicPagesForExtension(
    List<Uri> uris,
    Map<String, String> headers,
    String extension,
  ) async {
    final bytes = await BookDocumentService.downloadBytes(uris, headers);

    switch (extension) {
      case 'cbz':
      case 'zip':
      case 'cbt':
        return _extractComicPages(bytes, extension);
      case 'cbr':
        return _extractCbrPages(bytes);
      case 'cb7':
        return _extractCb7Pages(bytes);
      default:
        throw UnsupportedError(
          currentAppLocalizations().unsupportedComicArchiveFormat(extension),
        );
    }
  }

  Future<List<_ComicPage>> _extractCbrPages(Uint8List bytes) async {
    // A browser has no temp folder to extract into.
    if (kIsWeb) {
      throw UnsupportedError(
        currentAppLocalizations().cbrExtractionPluginUnavailable,
      );
    }
    await _sweepComicWorkspaces();
    final workspace = await Directory.systemTemp.createTemp('moonfin_cbr_');
    final archiveFile = File('${workspace.path}/archive.cbr');
    var pages = const <_ComicPage>[];
    try {
      await archiveFile.writeAsBytes(bytes, flush: true);

      final outputDir = Directory('${workspace.path}/out');
      await outputDir.create(recursive: true);

      try {
        await ArchiveExtract.extract7z(
          archivePath: archiveFile.path,
          destinationPath: outputDir.path,
        );
        pages = _readExtractedComicPages(outputDir);
        if (pages.isNotEmpty) {
          return pages;
        }
      } catch (_) {}

      if (!_supportsRarExtraction) {
        throw UnsupportedError(
          currentAppLocalizations().cbrExtractionPluginUnavailable,
        );
      }

      if (await outputDir.exists()) {
        await outputDir.delete(recursive: true);
      }
      await outputDir.create(recursive: true);

      final Map<dynamic, dynamic> result;
      try {
        result = await Rar.extractRarFile(
          rarFilePath: archiveFile.path,
          destinationPath: outputDir.path,
        );
      } on MissingPluginException {
        throw UnsupportedError(
          currentAppLocalizations().cbrExtractionPluginUnavailable,
        );
      }

      if (result['success'] != true) {
        final message =
            result['message']?.toString() ??
            currentAppLocalizations().failedToExtractCbrArchive;
        throw StateError(message);
      }

      return pages = _readExtractedComicPages(outputDir);
    } finally {
      await _keepComicWorkspace(workspace, archiveFile, keep: pages.isNotEmpty);
    }
  }

  Future<List<_ComicPage>> _extractCb7Pages(Uint8List bytes) async {
    if (!_supportsCb7Extraction) {
      throw UnsupportedError(
        currentAppLocalizations().cb7ExtractionUnavailable,
      );
    }

    await _sweepComicWorkspaces();
    final workspace = await Directory.systemTemp.createTemp('moonfin_cb7_');
    // LzmaSDK on iOS and macOS picks the archive type from the extension and
    // doesn't know .cb7.
    final archiveFile = File('${workspace.path}/archive.7z');
    var pages = const <_ComicPage>[];
    try {
      await archiveFile.writeAsBytes(bytes, flush: true);

      final outputDir = Directory('${workspace.path}/out');
      await outputDir.create(recursive: true);

      await ArchiveExtract.extract7z(
        archivePath: archiveFile.path,
        destinationPath: outputDir.path,
      );

      return pages = _readExtractedComicPages(outputDir);
    } on MissingPluginException {
      throw UnsupportedError(
        currentAppLocalizations().cb7ExtractionPluginUnavailable,
      );
    } finally {
      await _keepComicWorkspace(workspace, archiveFile, keep: pages.isNotEmpty);
    }
  }

  /// Pages extracted to [outputDir], read from disk each time one is drawn.
  List<_ComicPage> _readExtractedComicPages(Directory outputDir) {
    final all = [
      for (final file
          in outputDir
              .listSync(recursive: true, followLinks: false)
              .whereType<File>())
        (
          file: file,
          name: file.path
              .substring(outputDir.path.length + 1)
              .replaceAll('\\', '/'),
        ),
    ];
    for (final e in all) {
      if (e.name.toLowerCase().split('/').last == 'comicinfo.xml') {
        try {
          _comicInfo = BookReaderService.parseComicInfo(
            e.file.readAsStringSync(),
          );
        } catch (_) {}
      }
    }
    final files = all
        .where((e) => BookReaderService.isComicPageName(e.name))
        .toList()
      ..sort((a, b) => BookReaderService.compareComicPageNames(a.name, b.name));
    return [for (final e in files) _ComicPage(e.file.readAsBytesSync)];
  }

  /// Keeps an extracted comic for as long as it's open, or deletes it.
  Future<void> _keepComicWorkspace(
    Directory workspace,
    File archive, {
    required bool keep,
  }) async {
    if (!keep || !mounted) {
      await workspace.delete(recursive: true).catchError((_) => workspace);
      return;
    }
    await archive.delete().catchError((_) => archive);
    _releaseComicWorkspace();
    _comicWorkspace = workspace;
  }

  void _releaseComicWorkspace() {
    final workspace = _comicWorkspace;
    _comicWorkspace = null;
    workspace?.delete(recursive: true).catchError((_) => workspace);
  }

  /// A reader that was closed by the system with a RAR or 7z comic open
  /// leaves its extracted pages behind. A folder a day old is no longer
  /// read, while a newer one may belong to another window.
  static Future<void> _sweepComicWorkspaces() async {
    try {
      final stale = DateTime.now().subtract(const Duration(days: 1));
      await for (final entry in Directory.systemTemp.list()) {
        final name = entry.uri.pathSegments.lastWhere((s) => s.isNotEmpty);
        if (entry is Directory &&
            (name.startsWith('moonfin_cbr_') ||
                name.startsWith('moonfin_cb7_')) &&
            (await entry.stat()).modified.isBefore(stale)) {
          await entry.delete(recursive: true);
        }
      }
    } catch (_) {}
  }

  List<_ComicPage> _extractComicPages(Uint8List bytes, String extension) {
    final archive = extension == 'cbt'
        ? TarDecoder().decodeBytes(bytes)
        : ZipDecoder().decodeBytes(bytes);

    final info = archive.files.where(
      (f) =>
          f.isFile && f.name.toLowerCase().split('/').last == 'comicinfo.xml',
    );
    if (info.isNotEmpty) {
      try {
        final out = OutputMemoryStream();
        info.first.writeContent(out);
        _comicInfo = BookReaderService.parseComicInfo(
          utf8.decode(out.getBytes(), allowMalformed: true),
        );
      } catch (_) {}
    }

    final files =
        archive.files
            .where(
              (file) =>
                  file.isFile && BookReaderService.isComicPageName(file.name),
            )
            .toList()
          ..sort(
            (a, b) => BookReaderService.compareComicPageNames(a.name, b.name),
          );
    return [
      for (final file in files)
        _ComicPage(() {
          // ArchiveFile.content would keep every page it ever unpacked, so
          // each read unpacks into a buffer only the image decoder holds.
          final out = OutputMemoryStream(size: file.size);
          file.writeContent(out);
          return out.getBytes();
        }),
    ];
  }

  ImageProvider _comicImage(int index, [int? width]) => ResizeImage(
    _ComicPageImageProvider(_comicPages[index]),
    width: width ?? _comicDecodeWidth,
  );

  /// A page decoded to the screen's height, for pages fitted to the height,
  /// which are wider than the screen.
  ImageProvider _comicImageByHeight(int index) => ResizeImage(
    _ComicPageImageProvider(_comicPages[index]),
    height: _comicDecodeHeight,
  );

  void _precacheComicNeighbors(int centerIndex) {
    if (!mounted) {
      return;
    }
    for (final i in [centerIndex + 1, centerIndex + 2, centerIndex - 1]) {
      if (i >= 0 && i < _comicPageCount) {
        precacheImage(_comicImage(i), context);
      }
    }
  }

  int _viewportFromPageIndex(int pageIndex) {
    if (_twoPageSpreadActive) {
      return _comicSpreadOf(pageIndex);
    }

    return pageIndex;
  }

  int _pageIndexFromViewport(int viewportIndex) {
    if (_twoPageSpreadActive) {
      final spreads = _comicSpreads;
      if (spreads.isEmpty) return 0;
      return spreads[viewportIndex.clamp(0, spreads.length - 1)].$1;
    }

    return viewportIndex;
  }

  String _currentComicPageLabel() {
    if (_comicPageCount == 0) {
      return '0/0';
    }

    if (_twoPageSpreadActive) {
      final (first, second) = _comicSpreads[_comicSpreadOf(_currentComicPage)];
      return second == null
          ? '${first + 1}/$_comicPageCount'
          : '${first + 1}-${second + 1}/$_comicPageCount';
    }

    return '${_currentComicPage + 1}/$_comicPageCount';
  }

  Future<void> _loadBookmarks() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_bookmarkPrefKey) ?? const [];
    final entries = raw
        .map((s) {
          try {
            return _BookmarkEntry.fromJson(s);
          } catch (_) {
            return null;
          }
        })
        .whereType<_BookmarkEntry>()
        .toList();
    if (mounted) {
      setState(() {
        _bookmarks = entries;
      });
    }
  }

  Future<void> _saveBookmarks() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      _bookmarkPrefKey,
      _bookmarks.map((b) => b.toJson()).toList(),
    );
  }

  Future<void> _loadHighlights() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_highlightPrefKey) ?? const [];
    final entries = raw
        .map((s) {
          try {
            return _HighlightEntry.fromJson(s);
          } catch (_) {
            return null;
          }
        })
        .whereType<_HighlightEntry>()
        .toList();
    if (mounted) {
      setState(() => _highlights = entries);
    }
  }

  Future<void> _saveHighlights() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      _highlightPrefKey,
      _highlights.map((h) => h.toJson()).toList(),
    );
  }

  Future<void> _addHighlight(String rawText, {String? cfi}) async {
    final text = rawText.trim().replaceAll(RegExp(r'\s+'), ' ');
    if (text.isEmpty || _mode != _ReaderMode.epub) {
      return;
    }
    final snippet = text.length > 280 ? '${text.substring(0, 280)}…' : text;
    if (_highlights.any(
      (h) => cfi != null
          ? h.cfi == cfi
          : h.chapterIndex == _currentEpubChapter && h.text == snippet,
    )) {
      return;
    }
    setState(() {
      _highlights = [
        _HighlightEntry(
          chapterIndex: _currentEpubChapter,
          text: snippet,
          createdAt: DateTime.now(),
          cfi: cfi,
        ),
        ..._highlights,
      ];
    });
    _showEpubMarks();
    await _saveHighlights();
    if (mounted) {
      final l10n = AppLocalizations.of(context);
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(l10n.readerHighlightSaved)));
    }
  }

  Future<void> _highlightEpubSelection() async {
    final selected = await _epubJs.selection();
    if (selected.text.trim().isNotEmpty) {
      await _addHighlight(selected.text, cfi: selected.cfi);
    }
  }

  /// macOS and Windows can't add Highlight to the text menu, so a selection
  /// offers it below the page instead.
  void _offerEpubHighlight() {
    if (!mounted) return;
    final l10n = AppLocalizations.of(context);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(l10n.readerTextSelected),
          action: SnackBarAction(
            label: l10n.readerHighlight,
            onPressed: _highlightEpubSelection,
          ),
        ),
      );
  }

  void _showEpubMarks() {
    if (!_useEpubJs) return;
    _epubJs.showMarks([
      for (final h in _highlights)
        if (h.cfi != null) h.cfi!,
    ]);
  }

  Future<void> _deleteHighlight(_HighlightEntry entry) async {
    setState(() {
      _highlights = [..._highlights]..remove(entry);
    });
    _showEpubMarks();
    await _saveHighlights();
  }

  Future<void> _jumpToHighlight(_HighlightEntry entry) async {
    final cfi = entry.cfi;
    if (cfi != null && _useEpubJs) {
      await _epubJs.displayCfi(cfi);
    } else {
      await _loadEpubChapter(entry.chapterIndex);
    }
  }

  /// The table of contents entry the reader is in: the one for the anchor
  /// epub.js says the page reached, else the first one in the current
  /// chapter file, or the last one before it when a chapter spans several
  /// files.
  int? _currentTocIndex() {
    final section = _currentEpubChapter;
    int? before;
    int? first;
    for (var i = 0; i < _epubTocEntries.length; i++) {
      final entry = _epubTocEntries[i];
      if (entry.chapterIndex == section) {
        if (_epubTocAnchor != null && entry.anchor == _epubTocAnchor) return i;
        first ??= i;
      } else if (entry.chapterIndex < section) {
        before = i;
      }
    }
    return first ?? before;
  }

  String? _currentEpubTitle() {
    final i = _currentTocIndex();
    return i == null ? null : _epubTocEntries[i].title;
  }

  String _currentPositionLabel() {
    final l10n = AppLocalizations.of(context);
    return switch (_mode) {
      _ReaderMode.epub => [
        ?_currentEpubTitle(),
        if (_epubFraction != null) '${(_epubFraction! * 100).round()}%',
      ].join(' · '),
      _ReaderMode.pdf => l10n.pageLabel(_currentPdfPage),
      _ReaderMode.comic => l10n.pageLabel(_currentComicPage + 1),
      _ => l10n.position,
    };
  }

  /// Where a bookmark sorts. An EPUB one sorts by its share of the book,
  /// which is also how it's told apart from the others.
  int _currentPositionIndex() {
    return switch (_mode) {
      _ReaderMode.epub when _epubFraction != null =>
        (_epubFraction! * 100000).round(),
      _ReaderMode.epub => _currentEpubChapter,
      _ReaderMode.pdf => _currentPdfPage,
      _ReaderMode.comic => _currentComicPage,
      _ => 0,
    };
  }

  Future<void> _addCurrentBookmark() async {
    var label = _currentPositionLabel();
    if (label.isEmpty) {
      label = AppLocalizations.of(context).chapterNumber(_currentEpubChapter + 1);
    }
    final position = _currentPositionIndex();
    final mode = _mode;
    final cfi = mode == _ReaderMode.epub && _useEpubJs ? _epubCfi : null;

    if (_bookmarks.any(
      (b) =>
          b.mode == mode &&
          (cfi != null ? b.cfi == cfi : b.position == position),
    )) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              AppLocalizations.of(context).bookmarkAlreadySaved(label),
            ),
          ),
        );
      }
      return;
    }

    final entry = _BookmarkEntry(
      mode: mode,
      position: position,
      label: label,
      createdAt: DateTime.now(),
      cfi: cfi,
      chapter: mode == _ReaderMode.epub ? _currentEpubChapter : null,
      offset: mode == _ReaderMode.epub && cfi == null
          ? _epubChapterOffset
          : null,
    );

    setState(() {
      _bookmarks = [..._bookmarks, entry]
        ..sort((a, b) => a.position.compareTo(b.position));
    });
    await _saveBookmarks();

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context).bookmarkAdded(label)),
        ),
      );
    }
  }

  Future<void> _deleteBookmark(_BookmarkEntry bookmark) async {
    setState(() {
      _bookmarks = [..._bookmarks]..remove(bookmark);
    });
    await _saveBookmarks();
  }

  Future<void> _jumpToBookmarkPosition(_BookmarkEntry bookmark) async {
    switch (bookmark.mode) {
      case _ReaderMode.epub:
        final cfi = bookmark.cfi;
        if (cfi != null && _useEpubJs) {
          await _epubJs.displayCfi(cfi);
          return;
        }
        // Older bookmarks keep their chapter in the position.
        await _loadEpubChapter(bookmark.chapter ?? bookmark.position);
        final offset = bookmark.offset;
        if (offset != null && _useNativeHtmlEpub) {
          _epubChapterOffset = offset;
          _jumpToEpubChapterOffset(offset);
        }
      case _ReaderMode.pdf:
        await _goToPdfPage(bookmark.position);
      case _ReaderMode.comic:
        await _goToComicPage(bookmark.position);
      default:
        break;
    }
  }

  double _readerProgressFraction() {
    switch (_mode) {
      case _ReaderMode.epub:
        return _epubFraction ?? 0;
      case _ReaderMode.pdf:
        if (_pdfPageCount <= 1) return 0;
        return (_currentPdfPage / _pdfPageCount).clamp(0.0, 1.0);
      case _ReaderMode.comic:
        if (_comicPageCount <= 1) return 0;
        return ((_currentComicPage + 1) / _comicPageCount).clamp(0.0, 1.0);
      default:
        return 0;
    }
  }

  String _readerProgressCaption() {
    final pct = (_readerProgressFraction() * 100).round();
    return '$pct%';
  }

  int _estimateEpubChapterMinutes() {
    if (_useEpubJs) return _epubMinutesLeft ?? 0;
    if (_currentEpubChapter < 0 ||
        _currentEpubChapter >= _epubChapterChars.length) {
      return 0;
    }
    final charsLeft =
        _epubChapterChars[_currentEpubChapter] * (1 - _epubChapterOffset);
    if (charsLeft < 1) return 0;
    // About six characters to a word, read at 200 words a minute.
    return (charsLeft / 6 / 200).ceil().clamp(1, 600);
  }

  String _formatBookmarkDate(DateTime dt, AppLocalizations l10n) {
    if (DateTime.now().difference(dt).inDays < 7) {
      return relativeTimeLabel(l10n, dt);
    }
    return '${dt.year}-${dt.month.toString().padLeft(2, '0')}-${dt.day.toString().padLeft(2, '0')}';
  }

  Future<void> _restoreComicState() async {
    final prefs = await SharedPreferences.getInstance();
    final savedPage =
        _newerServerPageIndex(prefs, _comicSavedAtPrefKey) ??
        prefs.getInt('${_comicProgressKeyPrefix}_page') ??
        0;
    final clampedPage = savedPage.clamp(0, _comicPageCount - 1);

    if (!mounted) {
      return;
    }

    setState(() {
      _currentComicPage = clampedPage;
    });
    _reportedPageIndex = clampedPage;
    _resetComicZoom();
    _scheduleComicViewportSync();
  }

  /// Puts the page view, or the vertical strip, on [_currentComicPage] after
  /// opening, switching layout, or a resize that turns two-page spreads on
  /// or off. With spreads that's the spread holding the page.
  void _scheduleComicViewportSync() {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted || _mode != _ReaderMode.comic || _comicPageCount == 0) {
        return;
      }
      if (_comicVerticalActive) {
        final page = _currentComicPage;
        await _measureComicPages(page);
        if (mounted && _comicVerticalController.hasClients) {
          _comicVerticalController.jumpTo(_comicVerticalOffsetOf(page));
        }
        return;
      }
      // Which pages pair up depends on which are wide, so every page's
      // shape is read before the page view is placed.
      if (_twoPageSpreadActive) await _measureComicPages(_comicPageCount);
      if (!mounted) return;
      if (_pageController.hasClients) {
        _pageController.jumpToPage(_viewportFromPageIndex(_currentComicPage));
      }
    });
  }

  /// Reads the shape of the pages before [end] from their image headers,
  /// without decoding them, so a jump down the vertical strip knows how tall
  /// the pages above its target are.
  Future<void> _measureComicPages(int end) async {
    final pages = _comicPages;
    var changed = false;
    for (var i = 0; i < end && i < pages.length; i++) {
      if (_comicAspectRatios.containsKey(i)) continue;
      try {
        final buffer = await ui.ImmutableBuffer.fromUint8List(pages[i].read());
        final descriptor = await ui.ImageDescriptor.encoded(buffer);
        if (descriptor.height > 0) {
          _comicAspectRatios[i] = descriptor.width / descriptor.height;
          _comicMeasuredAspect ??= _comicAspectRatios[i];
          _comicSpreadCache = null;
          changed = true;
        }
        descriptor.dispose();
        buffer.dispose();
      } catch (_) {}
      if (!mounted || !identical(pages, _comicPages)) return;
    }
    if (changed) setState(() {});
  }

  double _comicVerticalExtent(int index) {
    final aspect =
        _comicAspectRatios[index] ??
        _comicMeasuredAspect ??
        _defaultComicAspect;
    final width = _comicVerticalWidth > 0
        ? _comicVerticalWidth
        : MediaQuery.sizeOf(context).width;
    return aspect > 0 ? width / aspect : width;
  }

  double _comicVerticalOffsetOf(int page) {
    var offset = 0.0;
    for (var i = 0; i < page && i < _comicPageCount; i++) {
      offset += _comicVerticalExtent(i);
    }
    return offset;
  }

  /// The page a quarter of the way down the screen, the one being read.
  int _comicPageAtVerticalOffset(ScrollMetrics metrics) {
    if (metrics.pixels >= metrics.maxScrollExtent - 1) {
      return _comicPageCount - 1;
    }
    final probe = metrics.pixels + metrics.viewportDimension * 0.25;
    var end = 0.0;
    for (var i = 0; i < _comicPageCount; i++) {
      end += _comicVerticalExtent(i);
      if (probe < end) return i;
    }
    return _comicPageCount - 1;
  }

  /// Scrolls the vertical strip most of a screen, so a long webtoon page is
  /// read through instead of skipped.
  void _scrollComicVertical(int dir) {
    if (!_comicVerticalController.hasClients) return;
    final position = _comicVerticalController.position;
    _comicVerticalController.animateTo(
      (position.pixels + dir * position.viewportDimension * 0.85).clamp(
        0.0,
        position.maxScrollExtent,
      ),
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeOut,
    );
  }

  Future<void> _loadNextIssue() async {
    final item = _item;
    final parent = item?.parentId;
    if (item == null || parent == null) return;
    try {
      final page = await _resolveClient().itemsApi.getItems(
        parentId: parent,
        includeItemTypes: const ['Book'],
        sortBy: 'SortName',
        sortOrder: 'Ascending',
        limit: 1000,
        fields: 'Path,SortName',
      );
      final raw = page['Items'];
      final siblings = [
        for (final e in raw is List ? raw : const [])
          if (e is Map<String, dynamic> && e['Id'] != null)
            AggregatedItem(
              id: '${e['Id']}',
              serverId: item.serverId,
              rawData: e,
            ),
      ];
      final next = BookReaderService.nextIssue(item, siblings);
      if (mounted && _item?.id == item.id && _mode == _ReaderMode.comic) {
        setState(() => _nextIssue = next);
      }
    } catch (_) {}
  }

  bool get _onNextIssueCard {
    if (_nextIssue == null) return false;
    if (_comicVerticalActive) {
      final strip = _comicVerticalController;
      return strip.hasClients &&
          strip.position.pixels >= strip.position.maxScrollExtent - 1;
    }
    return _pageController.hasClients &&
        (_pageController.page ?? 0).round() >= _comicViewportCount;
  }

  void _showNextIssueCard() {
    if (_comicVerticalActive) {
      final strip = _comicVerticalController;
      if (strip.hasClients) {
        strip.animateTo(
          strip.position.maxScrollExtent,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      }
      return;
    }
    if (_pageController.hasClients) {
      _pageController.animateToPage(
        _comicViewportCount,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    }
  }

  void _openNextIssue() {
    final next = _nextIssue;
    if (next == null) return;
    if (_pageSaveDebounce != null) _savePageProgress();
    GoRouter.of(
      context,
    ).pushReplacement(Destinations.book(next.id, serverId: widget.serverId));
  }

  Widget _buildNextIssueCard() {
    final l10n = AppLocalizations.of(context);
    final next = _nextIssue!;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: _openNextIssue,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                l10n.upNext,
                style: const TextStyle(color: Colors.white70, fontSize: 14),
              ),
              const SizedBox(height: 8),
              Text(
                next.name,
                textAlign: TextAlign.center,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 20),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 20,
                runSpacing: 20,
                children: [
                  FilledButton.icon(
                    onPressed: _openNextIssue,
                    icon: const Icon(Icons.menu_book),
                    label: Text(l10n.readerReadNextIssue),
                  ),
                  // The remote can't reach it, and Back already leaves on TV.
                  if (!PlatformDetection.isTV)
                    FilledButton.icon(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.close),
                      label: Text(l10n.exit),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// A page fitted to its width scrolls down, and one fitted to its height
  /// scrolls across, in the reading direction.
  Widget _comicFitted(int index, {required bool current}) {
    final controller = current ? _comicFitScroll : null;
    return LayoutBuilder(
      builder: (context, box) {
        if (_comicFit == _ComicFit.width) {
          return SingleChildScrollView(
            controller: controller,
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: box.maxHeight),
              child: Center(
                child: Image(
                  image: _comicImage(index),
                  width: box.maxWidth,
                  fit: BoxFit.fitWidth,
                  gaplessPlayback: true,
                  filterQuality: FilterQuality.medium,
                  errorBuilder: _comicImageError,
                ),
              ),
            ),
          );
        }
        return NotificationListener<ScrollNotification>(
          onNotification: _onComicFitScroll,
          child: SingleChildScrollView(
            controller: controller,
            scrollDirection: Axis.horizontal,
            reverse: _comicDirection == _ComicDirection.rtl,
            physics: const ClampingScrollPhysics(),
            child: ConstrainedBox(
              constraints: BoxConstraints(minWidth: box.maxWidth),
              child: Center(
                child: Image(
                  image: _comicImageByHeight(index),
                  height: box.maxHeight,
                  fit: BoxFit.fitHeight,
                  gaplessPlayback: true,
                  filterQuality: FilterQuality.medium,
                  errorBuilder: _comicImageError,
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  /// A page fitted to its height takes sideways swipes itself, so a swipe
  /// that runs on past its edge turns the page, once per swipe.
  bool _onComicFitScroll(ScrollNotification notification) {
    if (notification is ScrollStartNotification) _comicFitOverscroll = 0;
    if (notification is OverscrollNotification &&
        notification.dragDetails != null &&
        _comicFitOverscroll.isFinite) {
      _comicFitOverscroll += notification.overscroll;
      if (_comicFitOverscroll.abs() > 48) {
        final forward = _comicFitOverscroll > 0;
        _comicFitOverscroll = double.infinity;
        forward ? _nextComicPage() : _previousComicPage();
      }
    }
    return false;
  }

  /// Scrolls a page fitted to its width or height most of a screen. False
  /// at the page's end, where the key turns the page instead.
  bool _scrollComicFit(int dir) {
    if (_comicFit == _ComicFit.page ||
        _twoPageSpreadActive ||
        _comicVerticalActive ||
        !_comicFitScroll.hasClients) {
      return false;
    }
    final position = _comicFitScroll.positions.last;
    final target = (position.pixels + dir * position.viewportDimension * 0.85)
        .clamp(position.minScrollExtent, position.maxScrollExtent);
    if ((target - position.pixels).abs() < 1) return false;
    position.animateTo(
      target,
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeOut,
    );
    return true;
  }

  /// Moves a zoomed page a third of the screen, for a remote with no touch.
  void _panComic(double dx, double dy) {
    final size = MediaQuery.sizeOf(context);
    final matrix = _comicTransformController.value;
    final scale = matrix.getMaxScaleOnAxis();
    final move = matrix.getTranslation();
    final x = (move.x - dx * size.width / 3).clamp(
      size.width * (1 - scale),
      0.0,
    );
    final y = (move.y - dy * size.height / 3).clamp(
      size.height * (1 - scale),
      0.0,
    );
    _comicTransformController.value = Matrix4.identity()
      ..translateByDouble(x, y, 0, 1)
      ..scaleByDouble(scale, scale, 1, 1);
  }

  Future<void> _goToComicPage(int target) async {
    if (_comicPageCount == 0) {
      return;
    }

    final clamped = target.clamp(0, _comicPageCount - 1);

    if (_comicVerticalActive) {
      if (mounted) {
        setState(() => _currentComicPage = clamped);
      }
      _schedulePageSave();
      await _measureComicPages(clamped);
      if (mounted && _comicVerticalController.hasClients) {
        await _comicVerticalController.animateTo(
          _comicVerticalOffsetOf(clamped),
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
        );
      }
      return;
    }

    final normalized = _pageIndexFromViewport(_viewportFromPageIndex(clamped));
    if (normalized == _currentComicPage) {
      return;
    }

    if (_pageController.hasClients) {
      await _pageController.animateToPage(
        _viewportFromPageIndex(clamped),
        duration: const Duration(milliseconds: 160),
        curve: Curves.easeOut,
      );
    }

    if (mounted) {
      setState(() {
        _currentComicPage = normalized;
      });
    }

    _schedulePageSave();
  }

  Future<void> _nextComicPage() => _turnComicPage(1);

  Future<void> _previousComicPage() => _turnComicPage(-1);

  Future<void> _turnComicPage(int dir) async {
    if (_comicVerticalActive || !_twoPageSpreadActive) {
      final target = _currentComicPage + dir;
      if (target >= _comicPageCount &&
          _nextIssue != null &&
          !_comicVerticalActive) {
        _showNextIssueCard();
        return;
      }
      return _goToComicPage(target);
    }
    final viewport = _viewportFromPageIndex(_currentComicPage) + dir;
    if (viewport >= _comicViewportCount && _nextIssue != null) {
      _showNextIssueCard();
      return;
    }
    if (viewport < 0 || viewport >= _comicViewportCount) return;
    return _goToComicPage(_pageIndexFromViewport(viewport));
  }

  /// Anything above a whisker over 1 counts as zoomed, since a pinch rarely
  /// lands exactly back on 1.
  bool get _comicZoomed => _comicZoom > 1.01;

  void _handleComicTap(TapUpDetails details) {
    if (_comicZoomed) {
      _toggleOverlayFromTap(details.kind);
      return;
    }
    final width = MediaQuery.sizeOf(context).width;
    final edge = width * 0.3;
    final x = details.localPosition.dx;
    final rtl = _comicDirection == _ComicDirection.rtl;
    if (x < edge) {
      rtl ? _nextComicPage() : _previousComicPage();
    } else if (x > width - edge) {
      rtl ? _previousComicPage() : _nextComicPage();
    } else {
      _toggleOverlayFromTap(details.kind);
    }
  }

  void _resetComicZoom() {
    _setComicZoom(1.0);
  }

  /// Zooms around [focal], a point on screen that stays put, or the middle of
  /// the screen. The page fills the screen, so the pan is kept to where it
  /// still covers it.
  void _setComicZoom(double value, {Offset? focal}) {
    final scale = value.clamp(1.0, 5.0).toDouble();
    final matrix = _comicTransformController.value;
    final oldScale = matrix.getMaxScaleOnAxis();
    final size = MediaQuery.maybeSizeOf(context) ?? Size.zero;
    final at = focal ?? size.center(Offset.zero);
    final move = matrix.getTranslation();
    final dx = (at.dx - (at.dx - move.x) * scale / oldScale).clamp(
      size.width * (1 - scale),
      0.0,
    );
    final dy = (at.dy - (at.dy - move.y) * scale / oldScale).clamp(
      size.height * (1 - scale),
      0.0,
    );
    _comicTransformController.value = Matrix4.identity()
      ..translateByDouble(dx, dy, 0, 1)
      ..scaleByDouble(scale, scale, 1, 1);
    if (mounted) {
      setState(() {
        _comicZoom = scale;
      });
    }
  }

  void _zoomComicIn() {
    _setComicZoom(_comicZoom + 0.2);
  }

  void _zoomComicOut() {
    _setComicZoom(_comicZoom - 0.2);
  }

  void _toggleComicZoom() {
    if (_comicZoomed) {
      _resetComicZoom();
    } else {
      _setComicZoom(2.2, focal: _comicDoubleTapAt);
    }
  }

  void _handleComicPointerSignal(PointerSignalEvent event) {
    if (!_desktopInputEnabled || event is! PointerScrollEvent) {
      return;
    }

    final keys = HardwareKeyboard.instance.logicalKeysPressed;
    final zoomGesture =
        keys.contains(LogicalKeyboardKey.controlLeft) ||
        keys.contains(LogicalKeyboardKey.controlRight) ||
        keys.contains(LogicalKeyboardKey.metaLeft) ||
        keys.contains(LogicalKeyboardKey.metaRight);

    if (zoomGesture) {
      if (event.scrollDelta.dy > 0) {
        _zoomComicOut();
      } else {
        _setComicZoom(_comicZoom + 0.2, focal: event.localPosition);
      }
      return;
    }

    // A page fitted to its width scrolls under the wheel, and the wheel
    // turns it only from its end.
    final fit = _comicFitScroll;
    if (_comicFit == _ComicFit.width &&
        !_twoPageSpreadActive &&
        fit.hasClients) {
      final position = fit.positions.last;
      final down = event.scrollDelta.dy > 0;
      if (down
          ? position.pixels < position.maxScrollExtent - 1
          : position.pixels > position.minScrollExtent + 1) {
        _lastComicWheelMs = DateTime.now().millisecondsSinceEpoch;
        return;
      }
    }

    // A wheel flick or a touchpad swipe sends a burst of events, so a burst
    // turns one page, like the EPUB reader.
    final now = DateTime.now().millisecondsSinceEpoch;
    final burstStart = now - _lastComicWheelMs > 250;
    _lastComicWheelMs = now;
    if (!burstStart) return;

    if (event.scrollDelta.dy > 0) {
      _nextComicPage();
    } else if (event.scrollDelta.dy < 0) {
      _previousComicPage();
    }
  }

  KeyEventResult _onComicKey(FocusNode _, KeyEvent event) {
    if (!_desktopInputEnabled ||
        event is! KeyDownEvent ||
        _mode != _ReaderMode.comic) {
      return KeyEventResult.ignored;
    }

    final key = event.logicalKey;
    if (_comicVerticalActive) {
      final shift = HardwareKeyboard.instance.isShiftPressed;
      if (key == LogicalKeyboardKey.arrowDown ||
          key == LogicalKeyboardKey.pageDown ||
          (key == LogicalKeyboardKey.space && !shift)) {
        _scrollComicVertical(1);
        return KeyEventResult.handled;
      }
      if (key == LogicalKeyboardKey.arrowUp ||
          key == LogicalKeyboardKey.pageUp ||
          (key == LogicalKeyboardKey.space && shift)) {
        _scrollComicVertical(-1);
        return KeyEventResult.handled;
      }
    }
    // The arrows follow the reading direction, like the tap zones do.
    final rtl = _comicDirection == _ComicDirection.rtl;
    final forwardArrow =
        rtl ? LogicalKeyboardKey.arrowLeft : LogicalKeyboardKey.arrowRight;
    final backArrow =
        rtl ? LogicalKeyboardKey.arrowRight : LogicalKeyboardKey.arrowLeft;
    // A fitted page scrolls first, and the key turns it once it's at the end.
    final shift = HardwareKeyboard.instance.isShiftPressed;
    final scrollKey = switch (_comicFit) {
      _ComicFit.width =>
        key == LogicalKeyboardKey.arrowDown ||
                key == LogicalKeyboardKey.pageDown ||
                (key == LogicalKeyboardKey.space && !shift)
            ? 1
            : key == LogicalKeyboardKey.arrowUp ||
                  key == LogicalKeyboardKey.pageUp ||
                  (key == LogicalKeyboardKey.space && shift)
            ? -1
            : 0,
      _ComicFit.height =>
        key == forwardArrow ? 1 : (key == backArrow ? -1 : 0),
      _ComicFit.page => 0,
    };
    if (scrollKey != 0) {
      if (!_scrollComicFit(scrollKey)) {
        scrollKey > 0 ? _nextComicPage() : _previousComicPage();
      }
      return KeyEventResult.handled;
    }
    if (key == forwardArrow ||
        key == LogicalKeyboardKey.pageDown ||
        key == LogicalKeyboardKey.space) {
      _nextComicPage();
      return KeyEventResult.handled;
    }
    if (key == backArrow ||
        key == LogicalKeyboardKey.pageUp) {
      _previousComicPage();
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.home) {
      _goToComicPage(0);
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.end) {
      _goToComicPage(_comicPageCount - 1);
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.equal ||
        key == LogicalKeyboardKey.numpadAdd) {
      _zoomComicIn();
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.minus ||
        key == LogicalKeyboardKey.numpadSubtract) {
      _zoomComicOut();
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.digit0 || key == LogicalKeyboardKey.numpad0) {
      _resetComicZoom();
      return KeyEventResult.handled;
    }

    return KeyEventResult.ignored;
  }

  void _openContentsHub() {
    final l10n = AppLocalizations.of(context);
    final isPlayed = _item?.isPlayed ?? false;
    final isFixedLayout =
        _mode == _ReaderMode.pdf || _mode == _ReaderMode.comic;

    final chapters = <ReaderHubEntry>[];
    if (_mode == _ReaderMode.epub) {
      final current = _currentTocIndex();
      for (final (i, e) in _epubTocEntries.indexed) {
        chapters.add(
          ReaderHubEntry(
            title: e.title,
            depth: e.depth,
            isCurrent: i == current,
            onTap: () => _useEpubJs
                ? _epubJs.displayAnchor(e.chapterIndex, e.anchor)
                : _loadEpubChapter(e.chapterIndex),
          ),
        );
      }
    } else if (_mode == _ReaderMode.pdf) {
      for (final e in _pdfOutline) {
        chapters.add(
          ReaderHubEntry(
            title: e.title,
            trailing: l10n.pageLabel(e.page),
            depth: e.depth,
            isCurrent: e.page == _currentPdfPage,
            onTap: () => _goToPdfPage(e.page),
          ),
        );
      }
    }

    final bookmarks = <ReaderHubEntry>[
      for (final bookmark in _bookmarks)
        ReaderHubEntry(
          title: bookmark.label,
          trailing: _formatBookmarkDate(bookmark.createdAt, l10n),
          onTap: () => _jumpToBookmarkPosition(bookmark),
          onDelete: () => _deleteBookmark(bookmark),
        ),
    ];

    final highlights = <ReaderHubEntry>[
      for (final highlight in _highlights)
        ReaderHubEntry(
          title: highlight.text,
          trailing: _formatBookmarkDate(highlight.createdAt, l10n),
          onTap: () => _jumpToHighlight(highlight),
          onDelete: () => _deleteHighlight(highlight),
        ),
    ];

    showReaderContentsHub(
      context: context,
      accent: _readerAccent,
      pageColors: _pageColors,
      chapters: chapters,
      bookmarks: bookmarks,
      highlights: highlights,
      isPlayed: isPlayed,
      onToggleRead: () => _setPlayed(!isPlayed),
      onReload: _prepareReaderContent,
      progressLabel: _readerProgressCaption(),
      extraActionLabel: isFixedLayout ? l10n.invertColorsFixedLayout : null,
      extraActionIcon: isFixedLayout ? Icons.invert_colors : null,
      onExtraAction: isFixedLayout
          ? () => _setFixedLayoutInvert(!_invertFixedLayout)
          : null,
    );
  }

  BookDocumentTheme get _currentEpubTheme =>
      _pageColors.isDark ? BookDocumentTheme.dark : BookDocumentTheme.light;

  Color get _readerBackgroundColor => _pageColors.background;

  Future<void> _loadDisplayPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    final invert = prefs.getBool(_fixedLayoutInvertPrefKey) ?? false;
    final settings = await ReaderSettingsStore.load();

    final layoutName = prefs.getString(_comicLayoutPrefKey);
    final legacyTwoPage = prefs.getBool(_twoPageSpreadPrefKey) ?? false;
    final layout = layoutName != null
        ? _ComicLayout.values.firstWhere(
            (e) => e.name == layoutName,
            orElse: () => _ComicLayout.single,
          )
        : (legacyTwoPage ? _ComicLayout.double : _ComicLayout.single);
    final directionName = prefs.getString(_comicDirectionPrefKey);
    final autoHide = prefs.getBool(_comicAutoHidePrefKey) ?? true;
    final fitName = prefs.getString(_comicFitPrefKey);
    final pdfPaged = prefs.getBool(_pdfPagedPrefKey) ?? false;
    final pdfRtl = prefs.getBool(_pdfRtlPrefKey) ?? false;
    final direction = _ComicDirection.values.firstWhere(
      (e) => e.name == directionName,
      orElse: () => _ComicDirection.ltr,
    );

    if (!mounted) {
      return;
    }

    setState(() {
      _settings = settings;
      _invertFixedLayout = invert;
      _comicLayout = layout;
      if (_comicPages.isEmpty) _comicDirection = direction;
      _overlayAutoHide = autoHide;
      _comicFit = _ComicFit.values.firstWhere(
        (e) => e.name == fitName,
        orElse: () => _ComicFit.page,
      );
      _pdfPaged = pdfPaged;
      _pdfRtl = pdfRtl;
    });
  }

  Future<void> _setComicFit(_ComicFit fit) async {
    _resetComicZoom();
    setState(() => _comicFit = fit);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_comicFitPrefKey, fit.name);
  }

  /// A direction picked for this comic wins, then the ComicInfo.xml manga
  /// flag, then the direction picked last for any comic.
  Future<void> _applyComicInfo() async {
    final info = _comicInfo;
    if (info != null) _comicAspectRatios.addAll(info.aspects);
    _comicSpreadCache = null;
    final prefs = await SharedPreferences.getInstance();
    final picked = prefs.getString('${_comicProgressKeyPrefix}_direction');
    final direction = picked != null
        ? _ComicDirection.values.firstWhere(
            (e) => e.name == picked,
            orElse: () => _comicDirection,
          )
        : info?.rightToLeft == true
        ? _ComicDirection.rtl
        : null;
    if (mounted && direction != null && direction != _comicDirection) {
      setState(() => _comicDirection = direction);
    }
  }

  Future<void> _setComicLayout(_ComicLayout layout) async {
    if (_comicLayout == layout) return;
    _resetComicZoom();
    setState(() => _comicLayout = layout);
    _scheduleComicViewportSync();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_comicLayoutPrefKey, layout.name);
  }

  Future<void> _setComicDirection(_ComicDirection direction) async {
    if (_comicDirection == direction) return;
    setState(() => _comicDirection = direction);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_comicDirectionPrefKey, direction.name);
    await prefs.setString(
      '${_comicProgressKeyPrefix}_direction',
      direction.name,
    );
  }

  void _openReaderSettings() {
    showReaderSettingsSheet(
      context: context,
      settings: _settings,
      accent: _readerAccent,
      pageColors: _pageColors,
      onChanged: _applyReaderSettings,
      showScroll: _useEpubJs,
    );
  }

  Future<void> _applyReaderSettings(ReaderSettings next) async {
    final epubAffecting = next.epubStyleKey != _settings.epubStyleKey;
    setState(() {
      _settings = next;
    });
    if (epubAffecting && _mode == _ReaderMode.epub) {
      await _refreshEpubTheme();
    }
    await ReaderSettingsStore.save(next);
  }

  Future<void> _setFixedLayoutInvert(bool value) async {
    setState(() {
      _invertFixedLayout = value;
    });

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_fixedLayoutInvertPrefKey, value);
  }

  Future<void> _refreshEpubTheme() async {
    final bytes = _epubBytes;
    // epub.js gets the new style when the reader rebuilds.
    if (bytes == null ||
        _mode != _ReaderMode.epub ||
        _useEpubJs ||
        _epubChapterStyleKey == _settings.epubStyleKey) {
      return;
    }

    final chapters = await _buildEpubChapters(bytes);
    if (!mounted || chapters.html.isEmpty) {
      return;
    }
    final currentIndex = _currentEpubChapter.clamp(
      0,
      chapters.html.length - 1,
    );

    setState(() {
      _epubChapterHtml = chapters.html;
      _epubChapterChars = chapters.chars;
      _currentEpubChapter = currentIndex;
    });
    // The new text reflows the chapter, so keep the share of it read.
    if (_useNativeHtmlEpub) _jumpToEpubChapterOffset(_epubChapterOffset);

    await _webController?.loadData(data: chapters.html[currentIndex]);
  }

  List<({String title, int page, int depth})> _flattenPdfOutline(
    List<PdfOutlineNode> nodes,
    int depth,
  ) {
    final result = <({String title, int page, int depth})>[];
    for (final node in nodes) {
      final page = node.dest?.pageNumber;
      if (page != null && page > 0) {
        result.add((title: node.title, page: page, depth: depth));
      }
      result.addAll(_flattenPdfOutline(node.children, depth + 1));
    }
    return result;
  }

  static const _fixedLayoutInvertMatrix = <double>[
    -1, 0, 0, 0, 255,
    0, -1, 0, 0, 255,
    0, 0, -1, 0, 255,
    0, 0, 0, 1, 0,
  ];

  Widget _maybeInvertFixedLayout(Widget child) {
    if (!_invertFixedLayout) {
      return child;
    }

    return ColorFiltered(
      colorFilter: const ColorFilter.matrix(_fixedLayoutInvertMatrix),
      child: child,
    );
  }

  Future<void> _setPlayed(bool isPlayed) async {
    final item = _item;
    if (item == null || _markingPlayed) {
      return;
    }

    setState(() {
      _markingPlayed = true;
      _error = null;
    });

    final client = _resolveClient();
    final l10n = AppLocalizations.of(context);

    try {
      if (isPlayed) {
        await client.userLibraryApi.markPlayed(item.id);
      } else {
        await client.userLibraryApi.unmarkPlayed(item.id);
      }

      await _refreshItem();

      if (!mounted) {
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(isPlayed ? l10n.markedAsRead : l10n.markedAsUnread),
        ),
      );
    } catch (e) {
      if (!mounted) {
        return;
      }

      setState(() {
        _error = l10n.failedToUpdateReadState(describeError(e, l10n));
      });
    } finally {
      if (mounted) {
        setState(() {
          _markingPlayed = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (PlatformDetection.isAppleTV) {
      return Scaffold(
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(48),
            child: Text(
              AppLocalizations.of(context).bookReadingUnavailableTitle,
              textAlign: TextAlign.center,
            ),
          ),
        ),
      );
    }
    final fullscreenReader =
        _mode == _ReaderMode.comic ||
        _mode == _ReaderMode.pdf ||
        _mode == _ReaderMode.web ||
        _mode == _ReaderMode.epub;

    if (!_loading && fullscreenReader) {
      if (_mode != _ReaderMode.comic && _mode != _ReaderMode.pdf) {
        return _buildDocumentFullscreen();
      }
      return _buildComicFullscreen();
    }

    final item = _item;
    final l10n = AppLocalizations.of(context);
    final title = item?.name ?? l10n.bookReader;
    final canOpen =
        item != null &&
        (_extension == null ||
            BookReaderService.isSupportedExtension(_extension));
    final playedPercentage = item?.playedPercentage;
    final hasProgress = (playedPercentage ?? 0) > 0;
    final isPlayed = item?.isPlayed ?? false;

    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const AdaptiveIcon(Icons.menu_book),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              title,
                              style: Theme.of(context).textTheme.titleMedium,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          if (_extension != null)
                            Chip(
                              label: Text(l10n.formatExtension(_extension!)),
                            ),
                          if (hasProgress)
                            Chip(
                              label: Text(
                                l10n.percentRead(
                                  playedPercentage!.toStringAsFixed(0),
                                ),
                              ),
                            )
                          else if (isPlayed)
                            Chip(label: Text(l10n.finished)),
                          OutlinedButton.icon(
                            onPressed: _markingPlayed
                                ? null
                                : () => _setPlayed(!isPlayed),
                            icon: _markingPlayed
                                ? const SizedBox(
                                    width: 14,
                                    height: 14,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                    ),
                                  )
                                : AdaptiveIcon(
                                    isPlayed
                                        ? Icons.check_circle
                                        : Icons.check_circle_outline,
                                  ),
                            label: Text(
                              _markingPlayed
                                  ? l10n.updating
                                  : (isPlayed
                                        ? l10n.markUnread
                                        : l10n.markAsRead),
                            ),
                          ),
                          FilledButton.icon(
                            onPressed: _loadingContent || !canOpen
                                ? null
                                : _prepareReaderContent,
                            icon: _loadingContent
                                ? const SizedBox(
                                    width: 14,
                                    height: 14,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                    ),
                                  )
                                : const AdaptiveIcon(Icons.refresh),
                            label: Text(l10n.reloadReader),
                          ),
                        ],
                      ),
                      if (_error != null) ...[
                        const SizedBox(height: 8),
                        Text(
                          _error!,
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.error,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const Divider(height: 1),
                Expanded(child: _buildReaderSurface()),
              ],
            ),
    );
  }

  /// Moving the mouse brings the comic reader's bars back while they hide by
  /// themselves, and the remote works the page and the bars on TV.
  Widget _buildComicFullscreen() {
    return Focus(
      focusNode: _comicFocusNode,
      autofocus: PlatformDetection.isTV,
      skipTraversal: true,
      onKeyEvent: _onComicTvKey,
      child: Listener(
        onPointerHover: (_) {
          if (_overlayAutoHide) _revealOverlay();
        },
        child: _buildComicScaffold(),
      ),
    );
  }

  /// The comic reader's screen, which PDF uses too: the page fills the
  /// screen and the bars float over it and hide by themselves.
  Widget _buildComicScaffold() {
    final item = _item;
    final l10n = AppLocalizations.of(context);
    final title = item?.name ?? l10n.bookReader;
    final pdf = _mode == _ReaderMode.pdf;

    return Scaffold(
      backgroundColor: Colors.black,
      resizeToAvoidBottomInset: false,
      body: _loadingContent
          ? const Center(child: CircularProgressIndicator())
          : !pdf && _comicPages.isEmpty
          ? Center(
              child: Text(
                l10n.noPagesFound,
                style: const TextStyle(color: Colors.white),
              ),
            )
          : Stack(
              fit: StackFit.expand,
              children: [
                Positioned.fill(
                  child: pdf
                      ? _buildReaderSurface()
                      : _buildComicContent(l10n),
                ),

                _readerDimWarmthOverlay(),
                if (pdf) _buildPdfZoomControls(),

                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: _holdOverlayWhileUsed(
                    IgnorePointer(
                      ignoring: !_overlayVisible,
                      child: AnimatedOpacity(
                        opacity: _overlayVisible ? 1.0 : 0.0,
                        duration: const Duration(milliseconds: 250),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            ReaderTopBar(
                              title: title,
                              pageColors: _fixedLayoutChromeColors,
                              onBack: () => Navigator.of(context).pop(),
                              onContents: _openContentsHub,
                              onSettings: () {},
                              showSettings: false,
                              onBookmark: _addCurrentBookmark,
                              hasBookmarks: _bookmarks.isNotEmpty,
                              onSearch: pdf ? _toggleSearch : null,
                            ),
                            if (pdf && _searchVisible)
                              _buildSearchBar(_fixedLayoutChromeColors),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: _holdOverlayWhileUsed(
                    IgnorePointer(
                      ignoring: !_overlayVisible,
                      child: AnimatedOpacity(
                        opacity: _overlayVisible ? 1.0 : 0.0,
                        duration: const Duration(milliseconds: 250),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            _buildComicControlsBar(),
                            if (_filmstripVisible) _buildComicFilmstrip(),
                            if (pdf)
                              ReaderBottomBar(
                                pageColors: _fixedLayoutChromeColors,
                                accent: _readerAccent,
                                leftLabel: '$_currentPdfPage / $_pdfPageCount',
                                captionLabel: _readerProgressCaption(),
                                value: _currentPdfPage.toDouble(),
                                min: 1,
                                max: math.max(_pdfPageCount, 1).toDouble(),
                                divisions: _pdfPageCount > 1
                                    ? _pdfPageCount - 1
                                    : null,
                                onPrev: _currentPdfPage > 1
                                    ? _previousPdfPage
                                    : null,
                                onNext: _currentPdfPage < _pdfPageCount
                                    ? _nextPdfPage
                                    : null,
                                onChanged: (value) =>
                                    _goToPdfPage(value.round()),
                              )
                            else
                              ReaderBottomBar(
                                pageColors: _fixedLayoutChromeColors,
                                accent: _readerAccent,
                                leftLabel: _currentComicPageLabel(),
                                captionLabel: _readerProgressCaption(),
                                value:
                                    (_viewportFromPageIndex(
                                              _currentComicPage,
                                            ) +
                                            1)
                                        .toDouble(),
                                min: 1,
                                max: _comicViewportCount > 0
                                    ? _comicViewportCount.toDouble()
                                    : 1,
                                divisions: _comicViewportCount > 1
                                    ? _comicViewportCount - 1
                                    : null,
                                onPrev: _currentComicPage > 0
                                    ? _previousComicPage
                                    : null,
                                onNext: _currentComicPage < _comicPageCount - 1
                                    ? _nextComicPage
                                    : null,
                                onChanged: (value) {
                                  final viewport = value.round() - 1;
                                  _goToComicPage(
                                    _pageIndexFromViewport(viewport),
                                  );
                                },
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
    );
  }

  Widget _buildComicContent(AppLocalizations l10n) {
    final mq = MediaQuery.of(context);
    _comicDecodeWidth = (mq.size.width * mq.devicePixelRatio)
        .clamp(1, 2048)
        .round();
    _comicDecodeHeight = (mq.size.height * mq.devicePixelRatio)
        .clamp(1, 2048)
        .round();
    if (_comicVerticalActive) {
      return _buildComicVertical(l10n);
    }
    return _buildComicPaged(l10n);
  }

  Widget _buildComicPaged(AppLocalizations l10n) {
    // Turning the screen or resizing the window can start or end two-page
    // spreads, which moves every page to another place in the page view.
    final spread = _twoPageSpreadActive;
    if (_lastSpreadActive != null && _lastSpreadActive != spread) {
      _scheduleComicViewportSync();
    }
    _lastSpreadActive = spread;
    return Focus(
      // On TV focus starts on [_comicFocusNode] instead, and the D-pad must
      // never land here, where it couldn't find its way back to the bars.
      autofocus: !PlatformDetection.isTV,
      skipTraversal: PlatformDetection.isTV,
      onKeyEvent: _onComicKey,
      child: Listener(
        onPointerSignal: _handleComicPointerSignal,
        child: PageView.builder(
          controller: _pageController,
          reverse: _comicDirection == _ComicDirection.rtl,
          // A page view that keeps its scrolling wins the drag, so a zoomed
          // page never moves. Giving the gesture up while zoomed lets the
          // drag pan the page, and normal zoom brings paging back.
          physics: _comicZoomed ? const NeverScrollableScrollPhysics() : null,
          itemCount: _comicViewportCount + (_nextIssue != null ? 1 : 0),
          onPageChanged: (viewportIndex) {
            // Placing the view on the spread that holds the page keeps the
            // page, so going back to single pages lands on it again.
            if (viewportIndex >= _comicViewportCount ||
                viewportIndex == _viewportFromPageIndex(_currentComicPage)) {
              return;
            }
            final pageIndex = _pageIndexFromViewport(viewportIndex);
            _resetComicZoom();
            _precacheComicNeighbors(pageIndex);
            setState(() {
              _currentComicPage = pageIndex;
            });
            _schedulePageSave();
          },
          itemBuilder: (context, viewportIndex) {
            if (viewportIndex >= _comicViewportCount) {
              return _buildNextIssueCard();
            }
            final (leftIndex, rightIndex) = spread
                ? _comicSpreads[viewportIndex]
                : (viewportIndex, null);
            if (leftIndex >= _comicPageCount) {
              return Center(
                child: Text(
                  l10n.failedToDecodePageImage,
                  style: const TextStyle(color: Colors.white),
                ),
              );
            }

            // A spread's two pages meet in the middle, like an open book.
            final rtl = _comicDirection == _ComicDirection.rtl;
            final Widget content;
            if (rightIndex != null) {
              content = Row(
                textDirection: rtl ? TextDirection.rtl : TextDirection.ltr,
                children: [
                  Expanded(
                    child: _ComicPageImage(
                      image: _comicImage(leftIndex),
                      alignment: rtl
                          ? Alignment.centerLeft
                          : Alignment.centerRight,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: _ComicPageImage(
                      image: _comicImage(rightIndex),
                      alignment: rtl
                          ? Alignment.centerRight
                          : Alignment.centerLeft,
                    ),
                  ),
                ],
              );
            } else if (spread || _comicFit == _ComicFit.page) {
              content = _ComicPageImage(image: _comicImage(leftIndex));
            } else {
              content = _comicFitted(
                leftIndex,
                current: leftIndex == _currentComicPage,
              );
            }

            return GestureDetector(
              onTapUp: _handleComicTap,
              onDoubleTapDown: (details) =>
                  _comicDoubleTapAt = details.localPosition,
              onDoubleTap: _toggleComicZoom,
              child: InteractiveViewer(
                transformationController: _comicTransformController,
                minScale: 1,
                maxScale: 5,
                onInteractionEnd: (_) {
                  final zoom = _comicTransformController.value
                      .getMaxScaleOnAxis();
                  if (mounted) {
                    setState(() {
                      _comicZoom = zoom;
                    });
                  }
                },
                child: _maybeInvertFixedLayout(SizedBox.expand(child: content)),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildComicVertical(AppLocalizations l10n) {
    return Focus(
      autofocus: !PlatformDetection.isTV,
      skipTraversal: PlatformDetection.isTV,
      onKeyEvent: _onComicKey,
      child: NotificationListener<ScrollNotification>(
        onNotification: (notification) {
          final metrics = notification.metrics;
          if (notification.depth == 0 && _comicPageCount > 0) {
            final page = _comicPageAtVerticalOffset(metrics);
            if (page != _currentComicPage) {
              _currentComicPage = page;
              _precacheComicNeighbors(page);
            }
          }
          if (notification is ScrollEndNotification) {
            if (mounted) {
              setState(() {});
            }
            _schedulePageSave();
          }
          return false;
        },
        child: GestureDetector(
          onTapUp: (details) => _toggleOverlayFromTap(details.kind),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final full = constraints.maxWidth.isFinite
                  ? constraints.maxWidth
                  : MediaQuery.sizeOf(context).width;
              // On a wide screen a strip as wide as the window makes every
              // page several screens tall.
              final width =
                  (PlatformDetection.useDesktopUi || PlatformDetection.isTV) &&
                      full > constraints.maxHeight
                  ? math.min(full, 800.0)
                  : full;
              _comicVerticalWidth = width;
              return ListView.builder(
                controller: _comicVerticalController,
                itemCount: _comicPageCount + (_nextIssue != null ? 1 : 0),
                itemBuilder: (context, index) {
                  if (index >= _comicPageCount) {
                    // Taller when its buttons wrap on a narrow window.
                    return ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight * 0.6,
                      ),
                      child: _buildNextIssueCard(),
                    );
                  }
                  final aspect =
                      _comicAspectRatios[index] ??
                      _comicMeasuredAspect ??
                      _defaultComicAspect;
                  return Center(
                    child: _maybeInvertFixedLayout(
                      _ComicVerticalPage(
                        key: ValueKey<int>(index),
                        image: _comicImage(index),
                        width: width,
                        initialAspect: aspect,
                        onAspect: (value) {
                          _comicAspectRatios[index] = value;
                          _comicMeasuredAspect ??= value;
                          _comicSpreadCache = null;
                        },
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildComicFilmstrip() {
    final pdf = _mode == _ReaderMode.pdf;
    final document = pdf && _pdfController.isReady
        ? _pdfController.document
        : null;
    return Container(
      height: 92,
      color: Colors.black.withValues(alpha: 0.55),
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: pdf ? _pdfPageCount : _comicPageCount,
        itemBuilder: (context, index) {
          final selected = pdf
              ? index + 1 == _currentPdfPage
              : index == _currentComicPage;
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 3),
            child: _comicPressable(
              () => pdf ? _goToPdfPage(index + 1) : _goToComicPage(index),
              Container(
                width: 54,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: selected ? _readerAccent : Colors.white24,
                    width: selected ? 2 : 1,
                  ),
                  borderRadius: AppRadius.circular(4),
                ),
                clipBehavior: Clip.antiAlias,
                child: pdf
                    ? (document == null
                          ? const ColoredBox(color: Colors.white10)
                          : PdfPageView(
                              document: document,
                              pageNumber: index + 1,
                              maximumDpi: 72,
                            ))
                    : Image(
                        image: _comicImage(index, 110),
                        fit: BoxFit.cover,
                        gaplessPlayback: true,
                        errorBuilder: (context, error, stack) =>
                            const ColoredBox(color: Colors.white10),
                      ),
              ),
              radius: 4,
            ),
          );
        },
      ),
    );
  }

  /// On TV the remote reaches the comic's controls and thumbnails through
  /// focus, and OK presses them.
  Widget _comicPressable(
    VoidCallback onTap,
    Widget child, {
    required double radius,
    FocusNode? focusNode,
  }) => readerPressable(
    onTap: onTap,
    radius: radius,
    focusNode: focusNode,
    focusColor: Colors.white,
    child: child,
  );

  Widget _buildComicControlsBar() {
    final l10n = AppLocalizations.of(context);
    final accent = _readerAccent;
    const double controlHeight = 36;
    // PDF uses the Single pill for page mode and Vertical for scrolling.
    final pdf = _mode == _ReaderMode.pdf;
    final paged = pdf ? _pdfPaged : _comicLayout != _ComicLayout.vertical;
    final rtl = pdf ? _pdfRtl : _comicDirection == _ComicDirection.rtl;

    Widget pill(String label, _ComicLayout layout) {
      final selected = pdf
          ? (layout == _ComicLayout.single) == _pdfPaged
          : _comicLayout == layout;
      return Padding(
        padding: const EdgeInsets.only(right: 6),
        child: _comicPressable(
          () => pdf
              ? _setPdfPaged(layout == _ComicLayout.single)
              : _setComicLayout(layout),
          Container(
            height: controlHeight,
            alignment: Alignment.center,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: selected ? accent : Colors.white.withValues(alpha: 0.14),
              borderRadius: AppRadius.circular(controlHeight / 2),
            ),
            child: Text(
              label,
              style: TextStyle(
                color: selected ? Colors.white : Colors.white70,
                fontSize: 13,
                fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ),
          radius: controlHeight / 2,
          focusNode: _comicLayoutFocusNodes[layout],
        ),
      );
    }

    Widget iconToggle(
      IconData icon,
      bool active,
      String tooltip,
      VoidCallback onTap,
    ) {
      return Padding(
        padding: const EdgeInsets.only(left: 6),
        child: Tooltip(
          message: tooltip,
          child: _comicPressable(
            onTap,
            Container(
              width: controlHeight,
              height: controlHeight,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: active ? accent : Colors.white.withValues(alpha: 0.14),
                shape: BoxShape.circle,
              ),
              child: AdaptiveIcon(
                icon,
                size: 18,
                color: active ? Colors.white : Colors.white70,
              ),
            ),
            radius: controlHeight / 2,
          ),
        ),
      );
    }

    return Container(
      color: Colors.black.withValues(alpha: 0.55),
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 6),
      child: Row(
        children: [
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  pill(l10n.readerLayoutSingle, _ComicLayout.single),
                  if (!pdf)
                    pill(l10n.readerLayoutTwoPage, _ComicLayout.double),
                  pill(
                    pdf ? l10n.readerScroll : l10n.readerLayoutVertical,
                    _ComicLayout.vertical,
                  ),
                ],
              ),
            ),
          ),
          if (!pdf && paged && !_twoPageSpreadActive)
            iconToggle(
              switch (_comicFit) {
                _ComicFit.page => Icons.fit_screen,
                _ComicFit.width => Icons.width_normal,
                _ComicFit.height => Icons.height,
              },
              _comicFit != _ComicFit.page,
              switch (_comicFit) {
                _ComicFit.page => l10n.readerFitPage,
                _ComicFit.width => l10n.readerFitWidth,
                _ComicFit.height => l10n.readerFitHeight,
              },
              () => _setComicFit(
                _ComicFit.values[(_comicFit.index + 1) %
                    _ComicFit.values.length],
              ),
            ),
          if (paged)
            iconToggle(
              rtl
                  ? Icons.format_textdirection_r_to_l
                  : Icons.format_textdirection_l_to_r,
              rtl,
              rtl ? l10n.readerRightToLeft : l10n.readerLeftToRight,
              () => pdf
                  ? _setPdfRtl(!rtl)
                  : _setComicDirection(
                      rtl ? _ComicDirection.ltr : _ComicDirection.rtl,
                    ),
            ),
          // A remote can't pinch, so TV zooms from here and pans with the
          // D-pad once the bars are hidden.
          if (!pdf && paged && PlatformDetection.isTV)
            iconToggle(
              Icons.zoom_in,
              _comicZoomed,
              l10n.readerZoom,
              () => _comicZoomed ? _resetComicZoom() : _setComicZoom(2),
            ),
          iconToggle(
            Icons.view_carousel_outlined,
            _filmstripVisible,
            l10n.readerThumbnails,
            () => setState(() => _filmstripVisible = !_filmstripVisible),
          ),
          iconToggle(
            Icons.invert_colors,
            _invertFixedLayout,
            l10n.readerInvertColors,
            () => _setFixedLayoutInvert(!_invertFixedLayout),
          ),
          iconToggle(
            _overlayAutoHide ? Icons.visibility_off : Icons.visibility,
            _overlayAutoHide,
            _overlayAutoHide
                ? l10n.bookReaderControlsAutoHide
                : l10n.bookReaderControlsStayVisible,
            () => _setOverlayAutoHide(!_overlayAutoHide),
          ),
        ],
      ),
    );
  }

  Widget _buildEpubFullscreen() {
    final l10n = AppLocalizations.of(context);
    final title = _item?.name ?? l10n.bookReader;
    final chapterCount = _useEpubJs
        ? _epubSectionCount
        : _epubChapterHtml.length;
    final chromeColors = _pageColors;
    final epubMinutes = _estimateEpubChapterMinutes();
    final fraction = _epubScrubFraction ?? _epubFraction;

    return Scaffold(
      backgroundColor: _readerBackgroundColor,
      // The keyboard for search would shrink the page, and epub.js would lay
      // the chapter out again where it was, undoing the jump to a match.
      resizeToAvoidBottomInset: false,
      body: Focus(
        focusNode: _epubFocusNode,
        autofocus: true,
        onKeyEvent: _onEpubKey,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Positioned.fill(child: _buildReaderSurface()),
            _readerDimWarmthOverlay(),
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: _holdOverlayWhileUsed(
                // Hidden bars would keep the keyboard, and the slider would
                // take the arrow keys that turn pages.
                ExcludeFocus(
                  excluding: !_overlayVisible,
                  child: IgnorePointer(
                    ignoring: !_overlayVisible,
                    child: AnimatedOpacity(
                      opacity: _overlayVisible ? 1.0 : 0.0,
                      duration: const Duration(milliseconds: 250),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          ReaderTopBar(
                            title: title,
                            subtitle: _currentEpubTitle(),
                            contentsFocusNode: _epubContentsFocusNode,
                            pageColors: chromeColors,
                            onBack: () => Navigator.of(context).pop(),
                            onContents: _openContentsHub,
                            onSettings: _openReaderSettings,
                            onBookmark: _addCurrentBookmark,
                            hasBookmarks: _bookmarks.isNotEmpty,
                            showSettings: true,
                            onSearch: _toggleSearch,
                          ),
                          if (_searchVisible) _buildSearchBar(chromeColors),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
            if (chapterCount > 0)
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: _holdOverlayWhileUsed(
                  ExcludeFocus(
                    excluding: !_overlayVisible,
                    child: IgnorePointer(
                      ignoring: !_overlayVisible,
                      child: AnimatedOpacity(
                        opacity: _overlayVisible ? 1.0 : 0.0,
                        duration: const Duration(milliseconds: 250),
                        // The slider runs through the whole book, so a book that
                        // is one long chapter gets one too.
                        child: ReaderBottomBar(
                          pageColors: chromeColors,
                          accent: _readerAccent,
                          leftLabel: _currentEpubTitle() ?? '',
                          rightLabel: epubMinutes > 0
                              ? '~${l10n.minutesShort(epubMinutes)}'
                              : null,
                          captionLabel: fraction == null
                              ? null
                              : '${(fraction * 100).round()}%',
                          value: (fraction ?? 0) * 100,
                          min: 0,
                          max: 100,
                          onPrev: _currentEpubChapter > 0
                              ? () => _loadEpubChapter(_currentEpubChapter - 1)
                              : null,
                          onNext: _currentEpubChapter < chapterCount - 1
                              ? () => _loadEpubChapter(_currentEpubChapter + 1)
                              : null,
                          onChanged: fraction == null
                              ? null
                              : (value) => setState(
                                  () => _epubScrubFraction = value / 100,
                                ),
                          onChangeEnd: fraction == null
                              ? null
                              : (value) => _goToEpubFraction(value / 100),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Future<void> _goToEpubFraction(double fraction) async {
    if (_useEpubJs) {
      await _epubJs.displayFraction(fraction);
    } else {
      final (chapter, offset) = _epubChapterAtFraction(fraction);
      await _loadEpubChapter(chapter);
      _epubChapterOffset = offset;
      _jumpToEpubChapterOffset(offset);
      _onEpubChapterMoved();
    }
    if (mounted) setState(() => _epubScrubFraction = null);
  }

  Widget _buildDocumentFullscreen() {
    if (_mode == _ReaderMode.epub) {
      return _buildEpubFullscreen();
    }
    final l10n = AppLocalizations.of(context);
    final title = _item?.name ?? l10n.bookReader;

    return Scaffold(
      backgroundColor: _readerBackgroundColor,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ReaderTopBar(
            title: title,
            pageColors: _pageColors,
            onBack: () => Navigator.of(context).pop(),
            onContents: _openContentsHub,
            onSettings: _openReaderSettings,
            onBookmark: _addCurrentBookmark,
            hasBookmarks: _bookmarks.isNotEmpty,
            showSettings: false,
          ),
          Expanded(
            child: Stack(
              children: [
                Positioned.fill(child: _buildReaderSurface()),
                _readerDimWarmthOverlay(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _clearTextHits() {
    _textHits = const [];
    _textSearched = false;
    _textHitIndex = null;
    _textSearching = false;
  }

  void _toggleSearch() {
    final visible = !_searchVisible;
    setState(() {
      _searchVisible = visible;
      if (!visible) _clearTextHits();
    });
    if (!visible) {
      // A search still running would jump to its first hit after closing.
      _textSearchId++;
      _searchField.clear();
      _pdfSearcher?.resetTextSearch();
      if (_useEpubJs) _epubJs.clearHit();
    }
    // Opening search stops the timer that the press on its button started.
    _scheduleOverlayHide();
  }

  void _runPdfSearch(String query) {
    if (query.trim().isEmpty) {
      _pdfSearcher?.resetTextSearch();
      return;
    }
    // In page mode the viewer's own jump centers the first match and leaves
    // its page half off screen, so the searcher's listener goes to it instead.
    _pdfSearcher?.startTextSearch(
      query,
      caseInsensitive: true,
      goToFirstMatch: !_pdfPaged,
    );
  }

  /// Steps through the PDF's matches. The viewer centers a match, which in
  /// page mode leaves its page half out of place, so the page settles after.
  Future<void> _showPdfMatch({required bool next}) async {
    final searcher = _pdfSearcher;
    if (searcher == null) return;
    await (next ? searcher.goToNextMatch() : searcher.goToPrevMatch());
    final i = searcher.currentIndex;
    if (_pdfPaged && i != null && i < searcher.matches.length) {
      await _goToPdfPage(searcher.matches[i].pageNumber);
    }
  }

  /// Searches the whole EPUB, which reads every chapter, so it runs when the
  /// search is sent rather than on every letter.
  Future<void> _runTextSearch(String query) async {
    final q = query.trim();
    final id = ++_textSearchId;
    if (q.isEmpty) {
      setState(_clearTextHits);
      return;
    }
    setState(() => _textSearching = true);
    final List<_TextHit> hits;
    if (_useEpubJs) {
      hits = [
        for (final cfi in await _epubJs.search(q))
          (cfi: cfi, section: 0, offset: 0.0),
      ];
    } else {
      hits = await compute(_searchChapterText, (_epubChapterHtml, q));
    }
    if (!mounted || id != _textSearchId) return;
    setState(() {
      _textHits = hits;
      _textSearched = true;
      _textHitIndex = null;
      _textSearching = false;
    });
    if (hits.isNotEmpty) _showTextHit(0);
  }

  Future<void> _showTextHit(int index) async {
    final hits = _textHits;
    if (hits.isEmpty) return;
    final i = index % hits.length;
    setState(() => _textHitIndex = i);
    final hit = hits[i];
    final cfi = hit.cfi;
    if (cfi != null) {
      await _epubJs.showHit(cfi);
      return;
    }
    if (hit.section != _currentEpubChapter) await _loadEpubChapter(hit.section);
    _epubChapterOffset = hit.offset;
    // Its place in the text only roughly gives its place on screen, so the
    // match lands a third of the way down, clear of the bars.
    _jumpToEpubChapterOffset(hit.offset, lead: 0.33);
  }

  /// Where [query] appears in the chapter reader's text, as the chapter and
  /// how far into its text, which lands close to the match on screen.
  static List<_TextHit> _searchChapterText((List<String>, String) args) {
    final (chapters, query) = args;
    const maxHits = 300;
    final q = query.toLowerCase();
    final hits = <_TextHit>[];
    for (var c = 0; c < chapters.length && hits.length < maxHits; c++) {
      final text = _visibleText(chapters[c]).toLowerCase();
      for (
        var at = text.indexOf(q);
        at >= 0 && hits.length < maxHits;
        at = text.indexOf(q, at + q.length)
      ) {
        hits.add((cfi: null, section: c, offset: at / text.length));
      }
    }
    return hits;
  }

  Widget _buildSearchBar(ReaderThemeColors colors) {
    final searcher = _pdfSearcher;
    if (_mode == _ReaderMode.pdf && searcher != null) {
      return ListenableBuilder(
        listenable: searcher,
        builder: (context, _) {
          final total = searcher.matches.length;
          return ReaderSearchBar(
            controller: _searchField,
            colors: colors,
            accent: _readerAccent,
            countLabel: total == 0
                ? '0'
                : '${(searcher.currentIndex ?? 0) + 1}/$total',
            onChanged: _runPdfSearch,
            onSubmitted: (_) => _showPdfMatch(next: true),
            onPrevious: total == 0 ? null : () => _showPdfMatch(next: false),
            onNext: total == 0 ? null : () => _showPdfMatch(next: true),
            onClose: _toggleSearch,
          );
        },
      );
    }
    final total = _textHits.length;
    final current = _textHitIndex;
    return ReaderSearchBar(
      controller: _searchField,
      colors: colors,
      accent: _readerAccent,
      busy: _textSearching,
      countLabel: !_textSearched
          ? null
          : total == 0
          ? '0'
          : '${(current ?? 0) + 1}/$total',
      onSubmitted: _runTextSearch,
      onPrevious: total == 0 ? null : () => _showTextHit((current ?? 0) - 1),
      onNext: total == 0 ? null : () => _showTextHit((current ?? -1) + 1),
      onClose: _toggleSearch,
    );
  }

  Widget _buildPdfZoomControls() {
    return Positioned(
      right: 12,
      top: 0,
      bottom: 0,
      child: IgnorePointer(
        ignoring: !_overlayVisible,
        child: AnimatedOpacity(
          opacity: _overlayVisible ? 1.0 : 0.0,
          duration: const Duration(milliseconds: 250),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              _PdfRoundButton(
                icon: Icons.add,
                onPressed: () => _pdfController.zoomUp(),
              ),
              const SizedBox(height: 8),
              _PdfRoundButton(
                icon: Icons.remove,
                onPressed: () => _pdfController.zoomDown(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// The room the system bars take while they show. Hiding the reader's bars
  /// hides the system bars too, and a page that grew into their room would
  /// have epub.js lay the chapter out again, which lands a little earlier
  /// every time. The reader's bars sit over the page, so it keeps the room.
  EdgeInsets _steadyEpubInsets() {
    final size = MediaQuery.sizeOf(context);
    final padding = MediaQuery.paddingOf(context);
    final kept = size == _epubInsetsSize ? _epubInsets : EdgeInsets.zero;
    _epubInsetsSize = size;
    return _epubInsets = EdgeInsets.fromLTRB(
      math.max(kept.left, padding.left),
      math.max(kept.top, padding.top),
      math.max(kept.right, padding.right),
      math.max(kept.bottom, padding.bottom),
    );
  }

  Widget _buildReaderSurface() {
    if (_loadingContent) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(),
            const SizedBox(height: 12),
            Text(
              AppLocalizations.of(context).preparingInAppReader,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      );
    }

    if (_mode == _ReaderMode.pdf) {
      final bytes = _pdfBytes;
      final uri = _pdfUri;
      if (bytes == null && uri == null) {
        return Center(
          child: Text(AppLocalizations.of(context).pdfDataNotAvailable),
        );
      }
      final params = _pdfViewerParams();
      // A new layout needs a new viewer, which comes back to the same page.
      final key = ValueKey((_pdfPaged, _pdfRtl));
      final viewer = bytes != null
          ? PdfViewer.data(
              bytes,
              key: key,
              sourceName: 'book.pdf',
              controller: _pdfController,
              passwordProvider: _askPdfPassword,
              params: params,
            )
          : uri!.scheme == 'file'
          ? PdfViewer.file(
              uri.toFilePath(),
              key: key,
              controller: _pdfController,
              passwordProvider: _askPdfPassword,
              params: params,
            )
          : PdfViewer.uri(
              uri,
              key: key,
              controller: _pdfController,
              passwordProvider: _askPdfPassword,
              preferRangeAccess: true,
              headers: _pdfHeaders,
              params: params,
            );
      return ColoredBox(
        color: _readerBackgroundColor,
        child: Listener(
          onPointerSignal: _handlePdfPointerSignal,
          child: _maybeInvertFixedLayout(viewer),
        ),
      );
    }

    if (_mode == _ReaderMode.fallback) {
      final l10n = AppLocalizations.of(context);
      final ext = _extension == null ? '' : '.$_extension';
      return Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const AdaptiveIcon(Icons.desktop_windows_outlined, size: 56),
                const SizedBox(height: 12),
                Text(
                  l10n.readerFallbackModeActive,
                  style: Theme.of(context).textTheme.titleMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  _fallbackMessage ??
                      l10n.platformCannotHostDocumentEngine(ext),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.reloadReaderPlatformHint,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                if (_fallbackExternalUri != null) ...[
                  const SizedBox(height: 16),
                  FilledButton.icon(
                    onPressed: _openFallbackExternally,
                    icon: const AdaptiveIcon(Icons.open_in_new),
                    label: Text(l10n.openExternally),
                  ),
                ],
              ],
            ),
          ),
        ),
      );
    }

    if (_mode == _ReaderMode.epub && _useNativeHtmlEpub) {
      if (_epubChapterHtml.isEmpty) {
        return Center(
          child: Text(AppLocalizations.of(context).noEpubChaptersFound),
        );
      }

      final chapter =
          _epubChapterHtml[_currentEpubChapter.clamp(
            0,
            _epubChapterHtml.length - 1,
          )];
      final colors = _pageColors;

      final l10n = AppLocalizations.of(context);
      return GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTapUp: _handleEpubTap,
        child: ColoredBox(
          color: colors.background,
          child: NotificationListener<ScrollEndNotification>(
            onNotification: (notification) {
              final metrics = notification.metrics;
              if (notification.depth == 0) {
                _epubChapterOffset = metrics.maxScrollExtent > 0
                    ? (metrics.pixels / metrics.maxScrollExtent).clamp(0.0, 1.0)
                    : 0;
                _onEpubChapterMoved();
              }
              return false;
            },
            child: SingleChildScrollView(
            controller: _epubScrollController,
            // Restyling keeps the scroll view, and the place in the chapter
            // is put back once the new text has laid out.
            key: ValueKey<String>('epub-native-$_currentEpubChapter'),
            padding: EdgeInsets.symmetric(
              horizontal: _settings.marginPx.toDouble(),
              vertical: 20,
            ),

            child: SelectionArea(
              onSelectionChanged: (content) =>
                  _nativeEpubSelection = content?.plainText,
              contextMenuBuilder: (context, state) =>
                  AdaptiveTextSelectionToolbar.buttonItems(
                    anchors: state.contextMenuAnchors,
                    buttonItems: [
                      ...state.contextMenuButtonItems,
                      ContextMenuButtonItem(
                        label: l10n.readerHighlight,
                        onPressed: () {
                          final text = _nativeEpubSelection;
                          ContextMenuController.removeAny();
                          if (text != null) _addHighlight(text);
                        },
                      ),
                    ],
                  ),
              child: HtmlWidget(
                chapter,
                textStyle: _settings.fontFamily == ReaderFontFamily.publisher
                    ? TextStyle(
                        color: colors.foreground,
                        fontSize: _settings.fontSizePx.toDouble(),
                      )
                    : TextStyle(
                        color: colors.foreground,
                        // The widget skips the chapter's style sheet, so the
                        // font comes through here.
                        fontFamily: switch (_settings.fontFamily) {
                          ReaderFontFamily.serif => 'Literata',
                          ReaderFontFamily.mono => 'monospace',
                          _ => null,
                        },
                        fontSize: _settings.fontSizePx.toDouble(),
                        height: _settings.lineHeight,
                        fontWeight: _settings.bold
                            ? FontWeight.w600
                            : FontWeight.w400,
                      ),
              ),
            ),
          ),
          ),
        ),
      );
    }

    if (_mode == _ReaderMode.epub && _useEpubJs) {
      final bytes = _epubBytes;
      if (bytes == null) {
        return const Center(child: CircularProgressIndicator());
      }
      return Padding(
        padding: _steadyEpubInsets(),
        child: EpubJsView(
          key: ValueKey(_epubViewGeneration),
          bytes: bytes,
          controller: _epubJs,
          style: _epubStyle(),
          scrolled: _settings.scrolled,
          locations: _epubLocations,
          onLocations: (data) => _saveEpubLocations(bytes.length, data),
          onLink: _openBookLink,
          onNote: _showEpubNote,
          onCrashed: _recoverEpubView,
          startCfi: _epubStartCfi,
          startFraction: _epubStartFraction,
          startSection: _epubStartSection,
          // macOS and Windows don't build custom menu items, so they offer
          // Highlight when text is selected.
          contextMenu: PlatformDetection.isAndroid || PlatformDetection.isIOS
              ? ContextMenu(
                  menuItems: [
                    ContextMenuItem(
                      id: 1,
                      title: AppLocalizations.of(context).readerHighlight,
                      action: _highlightEpubSelection,
                    ),
                  ],
                )
              : null,
          onSelected: PlatformDetection.isAndroid || PlatformDetection.isIOS
              ? null
              : _offerEpubHighlight,
          onReady: (sections, rtl) {
            setState(() {
              _epubSectionCount = sections;
              _epubBookRtl = rtl;
            });
            _scheduleOverlayHide();
            _showEpubMarks();
          },
          onRelocated: _onEpubRelocated,
          onToggleChrome: _toggleOverlay,
          onError: _onEpubJsError,
        ),
      );
    }

    final l10n = AppLocalizations.of(context);
    final isEpub = _mode == _ReaderMode.epub;

    if (isEpub && _epubChapterHtml.isEmpty) {
      return Center(child: Text(l10n.noEpubChaptersFound));
    }
    if (!isEpub && _webUri == null) {
      return Center(child: Text(_error ?? l10n.readerNotReady));
    }

    final settings = InAppWebViewSettings(
      javaScriptEnabled: true,
      transparentBackground: true,
      supportZoom: false,
      useShouldOverrideUrlLoading: true,

      mediaPlaybackRequiresUserGesture: true,
    );

    final webView = InAppWebView(
      key: ValueKey<String>(isEpub ? 'epub-web' : 'reader-web'),
      webViewEnvironment: gWebViewEnvironment,
      initialData: isEpub
          ? InAppWebViewInitialData(
              data:
                  _epubChapterHtml[_currentEpubChapter.clamp(
                    0,
                    _epubChapterHtml.length - 1,
                  )],
            )
          : null,
      initialUrlRequest: isEpub
          ? null
          : URLRequest(url: WebUri.uri(_webUri!), headers: _webHeaders),
      initialSettings: settings,

      contextMenu: isEpub
          ? ContextMenu(
              menuItems: [
                ContextMenuItem(
                  id: 1,
                  title: AppLocalizations.of(context).readerHighlight,
                  action: () async {
                    final selected = await _webController?.getSelectedText();
                    if (selected != null && selected.trim().isNotEmpty) {
                      await _addHighlight(selected);
                    }
                  },
                ),
              ],
            )
          : null,
      onWebViewCreated: (controller) {
        _webController = controller;
        if (isEpub) {
          controller.addJavaScriptHandler(
            handlerName: 'moonfinReaderNav',
            callback: (args) {
              switch (args.isNotEmpty ? args.first as String? : null) {
                case 'nextChapter':
                  _epubGoToChapter(_currentEpubChapter + 1);
                case 'prevChapter':
                  _epubGoToChapter(_currentEpubChapter - 1, landAtBottom: true);
                case 'toggle':
                  _toggleOverlay();
              }
              return null;
            },
          );
        }
      },
      onReceivedServerTrustAuthRequest: gAllowSelfSignedCertificates
          ? (controller, challenge) async => ServerTrustAuthResponse(
              action:
                  acceptsUntrustedCertificate(challenge.protectionSpace.host)
                  ? ServerTrustAuthResponseAction.PROCEED
                  : ServerTrustAuthResponseAction.CANCEL,
            )
          : null,
      onReceivedClientCertRequest: clientCertificateResponse,
      onProgressChanged: (controller, progress) {
        if (!mounted) return;
        setState(() => _webLoadProgress = progress);
      },
      onLoadStop: (controller, url) async {
        if (!mounted) return;
        setState(() => _webLoadProgress = 100);
        if (isEpub) {
          await controller.evaluateJavascript(
            source: _epubNavScript(rtl: _epubIsRtl),
          );
          if (_epubScrollToBottomOnLoad) {
            _epubScrollToBottomOnLoad = false;
            await controller.evaluateJavascript(
              source:
                  'window.scrollTo(0, document.documentElement.scrollHeight);',
            );
          }
        }
      },
      shouldOverrideUrlLoading: (controller, action) async {
        if (!isEpub) {
          return NavigationActionPolicy.ALLOW;
        }
        final url = action.request.url?.toString() ?? '';
        final isMainFrame = action.isForMainFrame;
        return _shouldAllowEpubNavigation(url, isMainFrame: isMainFrame)
            ? NavigationActionPolicy.ALLOW
            : NavigationActionPolicy.CANCEL;
      },
      onReceivedError: (controller, request, error) {
        final isMainFrame = request.isForMainFrame ?? true;
        if (!isMainFrame || !mounted) return;
        final l10n = AppLocalizations.of(context);
        final description = '${error.type}: ${error.description}';
        setState(() {
          _mode = _ReaderMode.fallback;
          _fallbackMessage = isEpub
              ? l10n.epubRendererFailed(0, description)
              : l10n.embeddedRendererFailed(0, description);
        });
      },
    );

    return Stack(
      children: [
        Positioned.fill(child: webView),
        if (_webLoadProgress < 100)
          Align(
            alignment: Alignment.topCenter,
            child: LinearProgressIndicator(value: _webLoadProgress / 100),
          ),
      ],
    );
  }
}

class _BookmarkEntry {
  final _ReaderMode mode;
  final int position;
  final String label;
  final DateTime createdAt;

  /// The exact place in an EPUB read with epub.js.
  final String? cfi;

  /// The chapter, and how far down it, in the chapter reader.
  final int? chapter;
  final double? offset;

  const _BookmarkEntry({
    required this.mode,
    required this.position,
    required this.label,
    required this.createdAt,
    this.cfi,
    this.chapter,
    this.offset,
  });

  String toJson() => jsonEncode({
    'mode': mode.name,
    'position': position,
    'label': label,
    'createdAt': createdAt.toIso8601String(),
    'cfi': ?cfi,
    'chapter': ?chapter,
    'offset': ?offset,
  });

  factory _BookmarkEntry.fromJson(String raw) {
    final map = jsonDecode(raw) as Map<String, dynamic>;
    final modeName = map['mode'] as String? ?? 'epub';
    final mode = _ReaderMode.values.firstWhere(
      (e) => e.name == modeName,
      orElse: () => _ReaderMode.epub,
    );
    return _BookmarkEntry(
      mode: mode,
      position: (map['position'] as num?)?.toInt() ?? 0,
      label: map['label'] as String? ?? '',
      createdAt:
          DateTime.tryParse(map['createdAt'] as String? ?? '') ??
          DateTime.now(),
      cfi: map['cfi'] as String?,
      chapter: (map['chapter'] as num?)?.toInt(),
      offset: (map['offset'] as num?)?.toDouble(),
    );
  }
}

class _HighlightEntry {
  final int chapterIndex;
  final String text;
  final DateTime createdAt;

  /// The range epub.js draws the highlight over.
  final String? cfi;

  const _HighlightEntry({
    required this.chapterIndex,
    required this.text,
    required this.createdAt,
    this.cfi,
  });

  String toJson() => jsonEncode({
    'chapterIndex': chapterIndex,
    'text': text,
    'createdAt': createdAt.toIso8601String(),
    'cfi': ?cfi,
  });

  factory _HighlightEntry.fromJson(String raw) {
    final map = jsonDecode(raw) as Map<String, dynamic>;
    return _HighlightEntry(
      chapterIndex: (map['chapterIndex'] as num?)?.toInt() ?? 0,
      text: map['text'] as String? ?? '',
      createdAt:
          DateTime.tryParse(map['createdAt'] as String? ?? '') ??
          DateTime.now(),
      cfi: map['cfi'] as String?,
    );
  }
}

class _PdfRoundButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;

  const _PdfRoundButton({required this.icon, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.black.withValues(alpha: 0.55),
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onPressed,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: AdaptiveIcon(icon, color: Colors.white, size: 22),
        ),
      ),
    );
  }
}

Widget _comicImageError(
  BuildContext context,
  Object error,
  StackTrace? stack,
) => const Center(
  child: AdaptiveIcon(
    Icons.broken_image_outlined,
    color: Colors.white38,
    size: 64,
  ),
);

/// A search match. epub.js gives a [cfi]. The chapter reader gives the
/// chapter and how far into its text.
typedef _TextHit = ({String? cfi, int section, double offset});

/// One comic page, read from the archive or disk each time it's decoded, so
/// only the image cache keeps pages in memory.
class _ComicPage {
  final Uint8List Function() read;

  const _ComicPage(this.read);
}

/// A comic page as an image. Its key is the page itself, so the image cache
/// knows a page again on every rebuild.
class _ComicPageImageProvider extends ImageProvider<_ComicPageImageProvider> {
  final _ComicPage page;

  const _ComicPageImageProvider(this.page);

  @override
  Future<_ComicPageImageProvider> obtainKey(ImageConfiguration configuration) =>
      SynchronousFuture(this);

  @override
  ImageStreamCompleter loadImage(
    _ComicPageImageProvider key,
    ImageDecoderCallback decode,
  ) => MultiFrameImageStreamCompleter(codec: _decode(decode), scale: 1);

  Future<ui.Codec> _decode(ImageDecoderCallback decode) async =>
      decode(await ui.ImmutableBuffer.fromUint8List(page.read()));

  @override
  bool operator ==(Object other) =>
      other is _ComicPageImageProvider && identical(other.page, page);

  @override
  int get hashCode => identityHashCode(page);
}

class _ComicPageImage extends StatelessWidget {
  final ImageProvider image;
  final Alignment alignment;

  const _ComicPageImage({
    required this.image,
    this.alignment = Alignment.center,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: alignment,
      child: Image(
        image: image,
        fit: BoxFit.contain,
        gaplessPlayback: true,
        filterQuality: FilterQuality.medium,
        errorBuilder: _comicImageError,
      ),
    );
  }
}

class _ComicVerticalPage extends StatefulWidget {
  final ImageProvider image;
  final double width;
  final double initialAspect;
  final ValueChanged<double> onAspect;

  const _ComicVerticalPage({
    super.key,
    required this.image,
    required this.width,
    required this.initialAspect,
    required this.onAspect,
  });

  @override
  State<_ComicVerticalPage> createState() => _ComicVerticalPageState();
}

class _ComicVerticalPageState extends State<_ComicVerticalPage> {
  ImageStream? _stream;
  ImageStreamListener? _listener;
  double? _aspect;

  @override
  void initState() {
    super.initState();
    final stream = widget.image.resolve(ImageConfiguration.empty);
    final listener = ImageStreamListener((info, _) {
      final h = info.image.height;
      if (h <= 0) {
        return;
      }
      final aspect = info.image.width / h;
      widget.onAspect(aspect);
      if (mounted && (_aspect == null || (_aspect! - aspect).abs() > 0.001)) {
        setState(() => _aspect = aspect);
      }
    }, onError: (_, _) {});
    stream.addListener(listener);
    _stream = stream;
    _listener = listener;
  }

  @override
  void dispose() {
    if (_stream != null && _listener != null) {
      _stream!.removeListener(_listener!);
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final aspect = _aspect ?? widget.initialAspect;
    final height = aspect > 0 ? widget.width / aspect : widget.width;
    return SizedBox(
      width: widget.width,
      height: height,
      child: Image(
        image: widget.image,
        fit: BoxFit.fitWidth,
        gaplessPlayback: true,
        filterQuality: FilterQuality.medium,
        errorBuilder: _comicImageError,
      ),
    );
  }
}
