import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:archive/archive.dart';
import 'package:archive_extract/archive_extract.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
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
import '../../util/error_message.dart';
import '../../../l10n/current_app_localizations.dart';
import '../../../util/system_ui.dart';
import '../../widgets/adaptive/sf_symbol.dart';
import '../../widgets/overlay_sheet.dart';
import '../../widgets/reader/epub_js_view.dart';
import '../../widgets/reader/reader_chrome_bar.dart';
import '../../widgets/reader/reader_contents_hub.dart';
import '../../widgets/reader/reader_settings_sheet.dart';

class BookReaderScreen extends StatefulWidget {
  final String itemId;
  final String? serverId;
  final int? initialPosition;
  final String? initialMode;

  const BookReaderScreen({
    super.key,
    required this.itemId,
    this.serverId,
    this.initialPosition,
    this.initialMode,
  });

  @override
  State<BookReaderScreen> createState() => _BookReaderScreenState();
}

enum _ReaderMode { web, comic, pdf, epub, fallback }

enum _ComicLayout { single, double, vertical }

enum _ComicDirection { ltr, rtl }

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
  int _currentComicPage = 0;
  double _comicZoom = 1.0;
  _ComicLayout _comicLayout = _ComicLayout.single;
  _ComicDirection _comicDirection = _ComicDirection.ltr;
  bool _filmstripVisible = false;

  PdfTextSearcher? _pdfSearcher;
  final TextEditingController _pdfSearchField = TextEditingController();
  bool _pdfSearchVisible = false;
  int _webLoadProgress = 0;
  String? _fallbackMessage;
  Uri? _fallbackExternalUri;
  bool _overlayVisible = true;
  bool _overlayAutoHide = true;
  Timer? _overlayHideTimer;
  bool _overlayHovered = false;
  final FocusNode _comicFocusNode = FocusNode(debugLabel: 'comic reader');
  final Map<_ComicLayout, FocusNode> _comicLayoutFocusNodes = {
    for (final layout in _ComicLayout.values) layout: FocusNode(),
  };
  Uint8List? _pdfBytes;
  int _currentPdfPage = 1;
  int _pdfPageCount = 0;
  List<String> _epubChapterHtml = const [];
  int _currentEpubChapter = 0;
  Uint8List? _epubBytes;
  final Map<String, List<String>> _epubThemeCache = {};
  final ScrollController _epubScrollController = ScrollController();
  bool _epubScrollToBottomOnLoad = false;
  final EpubJsController _epubJs = EpubJsController();
  bool _epubJsFailed = false;
  int _epubSectionCount = 0;
  bool _epubBookRtl = false;
  String? _epubStartCfi;
  double? _epubStartFraction;
  int _epubStartSection = 0;
  String? _epubCfi;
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
  List<({String title, int chapterIndex, int depth})> _epubTocEntries =
      const [];
  List<({String title, int page, int depth})> _pdfOutline = const [];
  static const double _defaultComicAspect = 0.66;
  static const String _fixedLayoutInvertPrefKey =
      'book_reader_fixed_layout_invert';
  static const String _comicLayoutPrefKey = 'book_reader_comic_layout';
  static const String _comicDirectionPrefKey = 'book_reader_comic_direction';
  static const String _comicAutoHidePrefKey = 'book_reader_comic_auto_hide';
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
      return (_comicPageCount + 1) ~/ 2;
    }

    return _comicPageCount;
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
    for (final node in _comicLayoutFocusNodes.values) {
      node.dispose();
    }
    _pageController.dispose();
    _comicTransformController.dispose();
    _comicVerticalController.dispose();
    _epubScrollController.dispose();
    _pdfSearcher?.dispose();
    _pdfSearchField.dispose();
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

  void _onEpubRelocated(EpubJsLocation location) {
    setState(() {
      _currentEpubChapter = location.sectionIndex;
      _epubFraction = location.fraction;
      _epubMinutesLeft = location.minutesLeftInSection;
    });
    _epubCfi = location.cfi;
    _epubAtEnd = location.atEnd;
    _epubSaveDebounce?.cancel();
    _epubSaveDebounce = Timer(const Duration(seconds: 2), _saveEpubPlace);
  }

  ({String cfi, int? ticks, DateTime savedAt})? _readEpubJsPlace(
    SharedPreferences prefs,
    int bookBytes,
  ) {
    try {
      final raw = jsonDecode(prefs.getString(_epubJsPlacePrefKey) ?? '');
      // A changed file size means the server has a different copy of the
      // book, where the saved CFI may point anywhere.
      if (raw is! Map || raw['bytes'] != bookBytes) return null;
      return (
        cfi: raw['cfi'] as String,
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
    if (item == null || cfi == null || bytes == null) return;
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
    String place(int? reported) => jsonEncode({
      'cfi': cfi,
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
        _lastSpreadActive == true && _comicLayout == _ComicLayout.double;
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
            _currentComicPage + (spread ? 1 : 0),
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
      _currentPdfPage = 1;
      _pdfPageCount = 0;
      _epubChapterHtml = const [];
      _currentEpubChapter = 0;
      _epubBytes = null;
      _epubThemeCache.clear();
      _epubSectionCount = 0;
      _epubCfi = null;
      _epubFraction = null;
      _epubAtEnd = false;
      _epubMinutesLeft = null;
    });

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

      if (ext == 'cbz' ||
          ext == 'zip' ||
          ext == 'cbt' ||
          ext == 'cbr' ||
          ext == 'cb7') {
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

        await _restoreComicState();
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) {
            _precacheComicNeighbors(_currentComicPage);
          }
        });
      } else if (ext == 'pdf') {
        final bytes = await BookDocumentService.downloadBytes(uris, headers);
        if (!mounted) return;
        setState(() {
          _mode = _ReaderMode.pdf;
          _pdfBytes = bytes;
          _currentPdfPage = 1;
          _pdfPageCount = 0;
        });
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
    final chapterRequested =
        widget.initialMode == 'epub' && widget.initialPosition != null;
    final initialChapter = chapterRequested
        ? widget.initialPosition!
        : (prefs.getInt(_epubProgressPrefKey) ?? 0);

    if (_useEpubJs) {
      final item = _item;
      final local = chapterRequested
          ? null
          : _readEpubJsPlace(prefs, bytes.length);
      final serverFraction =
          chapterRequested || item == null || !_reportsEpubProgress
          ? null
          : BookReaderService.newerServerEpubFraction(
              item,
              localTicks: local?.ticks,
              localSavedAt: local?.savedAt,
            );
      if (!mounted) return;
      setState(() {
        _mode = _ReaderMode.epub;
        _webController = null;
        _epubBytes = bytes;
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

    final chapterHtml = _resolveEpubChapterHtml(bytes, _currentEpubTheme);
    final savedChapter = initialChapter.clamp(0, chapterHtml.length - 1);

    if (!mounted) {
      return;
    }

    setState(() {
      _mode = _ReaderMode.epub;
      _webController = null;
      _epubBytes = bytes;
      _epubChapterHtml = chapterHtml;
      _currentEpubChapter = savedChapter;
      _webLoadProgress = _useNativeHtmlEpub ? 100 : 0;
    });
    await prefs.setInt(_epubProgressPrefKey, savedChapter);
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
      _webLoadProgress = controller == null ? 100 : 0;
    });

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
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted || !_epubScrollController.hasClients) {
          return;
        }
        _epubScrollController.jumpTo(
          _epubScrollController.position.maxScrollExtent,
        );
      });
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

  KeyEventResult _onEpubKey(FocusNode _, KeyEvent event) {
    if (event is! KeyDownEvent || _mode != _ReaderMode.epub) {
      return KeyEventResult.ignored;
    }
    if (!_desktopInputEnabled && !PlatformDetection.isTV) {
      return KeyEventResult.ignored;
    }

    final key = event.logicalKey;
    final rtl = _epubIsRtl;
    final shift = HardwareKeyboard.instance.isShiftPressed;
    final isSelect =
        key == LogicalKeyboardKey.select || key == LogicalKeyboardKey.enter;

    // On TV, Select toggles the chrome, and while it is showing the D-pad is
    // left free to move between the chrome buttons.
    if (PlatformDetection.isTV) {
      if (isSelect) {
        _toggleOverlay();
        return KeyEventResult.handled;
      }
      if (_overlayVisible) {
        return KeyEventResult.ignored;
      }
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
    await _pdfController.goToPage(pageNumber: clamped);
    if (!mounted) {
      return;
    }

    setState(() {
      _currentPdfPage = clamped;
    });
  }

  Future<void> _nextPdfPage() => _goToPdfPage(_currentPdfPage + 1);

  Future<void> _previousPdfPage() => _goToPdfPage(_currentPdfPage - 1);

  void _toggleOverlay() => _setOverlayVisible(!_overlayVisible);

  void _setOverlayVisible(bool visible) {
    setState(() {
      _overlayVisible = visible;
    });
    setImmersive(!visible);
    if (visible) {
      _scheduleOverlayHide();
      if (PlatformDetection.isTV && _mode == _ReaderMode.comic) {
        _focusComicBars();
      }
      return;
    }
    _overlayHideTimer?.cancel();
    // Take focus out of the hidden bars, so the remote's next press reaches
    // [_onComicTvKey].
    if (PlatformDetection.isTV && _mode == _ReaderMode.comic) {
      _comicFocusNode.requestFocus();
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

  /// The comic reader's bars hide after a few seconds, like the photo
  /// player's, so they don't cover the bottom of the page. They stay while the
  /// mouse is over them or a finger is down on them, and the eye button in the
  /// controls bar keeps them up for good.
  void _scheduleOverlayHide() {
    _overlayHideTimer?.cancel();
    if (_mode != _ReaderMode.comic ||
        !_overlayAutoHide ||
        !_overlayVisible ||
        _overlayHovered) {
      return;
    }
    _overlayHideTimer = Timer(const Duration(seconds: 4), () {
      if (!mounted || !_overlayVisible || !_overlayAutoHide) return;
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

  /// Any press on a TV remote keeps the bars up, wherever focus is in them.
  /// This runs ahead of the focus tree and never claims the key.
  bool _onAnyKey(KeyEvent event) {
    if (PlatformDetection.isTV && _overlayVisible) {
      _scheduleOverlayHide();
    }
    return false;
  }

  /// On TV, Back hides the comic reader's bars, whether or not they'd hide by
  /// themselves, and only leaves the reader once they're hidden or fading.
  /// Back pops this route before the focus tree sees the key, so the bars
  /// claim it through the interceptor while they're up.
  bool _hideOverlayFromBack() {
    if (_mode != _ReaderMode.comic ||
        _loading ||
        _loadingContent ||
        _comicPages.isEmpty ||
        !_overlayVisible ||
        ModalRoute.of(context)?.isCurrent == false) {
      return false;
    }
    _setOverlayVisible(false);
    return true;
  }

  /// Puts the remote on the current layout's button, where a stray OK
  /// changes nothing. The D-pad can't find the bars from the page, which
  /// covers the whole screen.
  void _focusComicBars() {
    _comicLayoutFocusNodes[_comicLayout]!.requestFocus();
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
    final rtl = _comicDirection == _ComicDirection.rtl;
    final vertical = _comicLayout == _ComicLayout.vertical;
    final forward = vertical
        ? key.isDownKey
        : (rtl ? key.isLeftKey : key.isRightKey);
    final back = vertical
        ? key.isUpKey
        : (rtl ? key.isRightKey : key.isLeftKey);
    if (forward || back) {
      if (vertical) {
        _scrollComicVertical(forward ? 1 : -1);
      } else {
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
    final archiveFile = File('${workspace.path}/archive.cb7');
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
    final files = [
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
    ].where((e) => BookReaderService.isComicPageName(e.name)).toList()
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
      return pageIndex ~/ 2;
    }

    return pageIndex;
  }

  int _pageIndexFromViewport(int viewportIndex) {
    if (_twoPageSpreadActive) {
      return viewportIndex * 2;
    }

    return viewportIndex;
  }

  String _currentComicPageLabel() {
    if (_comicPageCount == 0) {
      return '0/0';
    }

    if (_twoPageSpreadActive) {
      final first = _currentComicPage + 1;
      final second = (_currentComicPage + 2).clamp(1, _comicPageCount);
      if (first == second) {
        return '$first/$_comicPageCount';
      }

      return '$first-$second/$_comicPageCount';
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

  Future<void> _addHighlight(String rawText) async {
    final text = rawText.trim().replaceAll(RegExp(r'\s+'), ' ');
    if (text.isEmpty || _mode != _ReaderMode.epub) {
      return;
    }
    final snippet = text.length > 280 ? '${text.substring(0, 280)}…' : text;
    if (_highlights.any(
      (h) => h.chapterIndex == _currentEpubChapter && h.text == snippet,
    )) {
      return;
    }
    setState(() {
      _highlights = [
        _HighlightEntry(
          chapterIndex: _currentEpubChapter,
          text: snippet,
          createdAt: DateTime.now(),
        ),
        ..._highlights,
      ];
    });
    await _saveHighlights();
    if (mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Highlight saved')));
    }
  }

  Future<void> _deleteHighlight(int index) async {
    if (index < 0 || index >= _highlights.length) return;
    setState(() {
      _highlights = [..._highlights]..removeAt(index);
    });
    await _saveHighlights();
  }

  String _currentPositionLabel() {
    final l10n = AppLocalizations.of(context);
    return switch (_mode) {
      _ReaderMode.epub => l10n.chapterNumber(_currentEpubChapter + 1),
      _ReaderMode.pdf => l10n.pageLabel(_currentPdfPage),
      _ReaderMode.comic => l10n.pageLabel(_currentComicPage + 1),
      _ => l10n.position,
    };
  }

  int _currentPositionIndex() {
    return switch (_mode) {
      _ReaderMode.epub => _currentEpubChapter,
      _ReaderMode.pdf => _currentPdfPage,
      _ReaderMode.comic => _currentComicPage,
      _ => 0,
    };
  }

  Future<void> _addCurrentBookmark() async {
    final label = _currentPositionLabel();
    final position = _currentPositionIndex();
    final mode = _mode;

    if (_bookmarks.any((b) => b.mode == mode && b.position == position)) {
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

  Future<void> _deleteBookmark(int index) async {
    final updated = List<_BookmarkEntry>.from(_bookmarks)..removeAt(index);
    setState(() {
      _bookmarks = updated;
    });
    await _saveBookmarks();
  }

  Future<void> _jumpToBookmarkPosition(_BookmarkEntry bookmark) async {
    switch (bookmark.mode) {
      case _ReaderMode.epub:
        await _loadEpubChapter(bookmark.position);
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
        if (_useEpubJs) return _epubFraction ?? 0;
        final count = _epubChapterHtml.length;
        if (count <= 1) return 0;
        return ((_currentEpubChapter + 1) / count).clamp(0.0, 1.0);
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
        _currentEpubChapter >= _epubChapterHtml.length) {
      return 0;
    }
    final text = _epubChapterHtml[_currentEpubChapter]
        .replaceAll(RegExp(r'<[^>]*>'), ' ')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
    if (text.isEmpty) return 0;
    final words = text.split(' ').length;
    return (words / 200).ceil().clamp(1, 600);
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
  /// or off. A spread starts on an even page.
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
      final page = _pageIndexFromViewport(
        _viewportFromPageIndex(_currentComicPage),
      );
      if (page != _currentComicPage) {
        setState(() => _currentComicPage = page);
      }
      if (_pageController.hasClients) {
        _pageController.jumpToPage(_viewportFromPageIndex(page));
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

  int get _comicNavigationStep => _twoPageSpreadActive ? 2 : 1;

  Future<void> _nextComicPage() =>
      _goToComicPage(_currentComicPage + _comicNavigationStep);

  Future<void> _previousComicPage() =>
      _goToComicPage(_currentComicPage - _comicNavigationStep);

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
      for (final e in _epubTocEntries) {
        chapters.add(
          ReaderHubEntry(
            title: e.title,
            trailing: l10n.chapterNumber(e.chapterIndex + 1),
            depth: e.depth,
            isCurrent: e.chapterIndex == _currentEpubChapter,
            onTap: () => _loadEpubChapter(e.chapterIndex),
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
      for (final entry in _bookmarks.asMap().entries)
        ReaderHubEntry(
          title: entry.value.label,
          trailing: _formatBookmarkDate(entry.value.createdAt, l10n),
          onTap: () => _jumpToBookmarkPosition(entry.value),
          onDelete: () => _deleteBookmark(entry.key),
        ),
    ];

    final highlights = <ReaderHubEntry>[
      for (final entry in _highlights.asMap().entries)
        ReaderHubEntry(
          title: entry.value.text,
          trailing: l10n.chapterNumber(entry.value.chapterIndex + 1),
          onTap: () => _loadEpubChapter(entry.value.chapterIndex),
          onDelete: () => _deleteHighlight(entry.key),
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
      _comicDirection = direction;
      _overlayAutoHide = autoHide;
    });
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
    if (bytes == null || _mode != _ReaderMode.epub || _useEpubJs) {
      return;
    }

    final currentIndex = _epubChapterHtml.isEmpty
        ? 0
        : _currentEpubChapter.clamp(0, _epubChapterHtml.length - 1);
    final themed = _resolveEpubChapterHtml(bytes, _currentEpubTheme);

    if (!mounted) {
      return;
    }

    setState(() {
      _epubChapterHtml = themed;
      _currentEpubChapter = currentIndex;
    });

    await _webController?.loadData(data: themed[currentIndex]);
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

  List<String> _resolveEpubChapterHtml(
    Uint8List bytes,
    BookDocumentTheme theme,
  ) {
    final key = _settings.epubStyleKey;
    final cached = _epubThemeCache[key];
    if (cached != null) {
      return cached;
    }

    final chapters = BookDocumentService.extractEpubChapterHtml(
      bytes,
      theme: theme,
      style: _epubStyle(),
    );
    _epubThemeCache[key] = chapters;
    return chapters;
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

  String _formatDuration(Duration? value) {
    if (value == null) {
      return 'Unknown';
    }

    if (value.inHours > 0) {
      final minutes = (value.inMinutes % 60).toString().padLeft(2, '0');
      return '${value.inHours}:$minutes';
    }

    final minutes = value.inMinutes;
    final seconds = (value.inSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    if (PlatformDetection.isAppleTV) {
      return const Scaffold(
        body: Center(
          child: Padding(
            padding: EdgeInsets.all(48),
            child: Text(
              'Reading books is not supported on Apple TV.',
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
      if (_mode != _ReaderMode.comic) {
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
    final playbackPosition = item?.playbackPosition;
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
                                '${l10n.percentRead(playedPercentage!.toStringAsFixed(0))}'
                                '${playbackPosition != null ? ' (${_formatDuration(playbackPosition)})' : ''}',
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

  Widget _buildComicScaffold() {
    final item = _item;
    final l10n = AppLocalizations.of(context);
    final title = item?.name ?? l10n.bookReader;

    return Scaffold(
      backgroundColor: Colors.black,
      body: _loadingContent
          ? const Center(child: CircularProgressIndicator())
          : _comicPages.isEmpty
          ? Center(
              child: Text(
                l10n.noPagesFound,
                style: const TextStyle(color: Colors.white),
              ),
            )
          : Stack(
              fit: StackFit.expand,
              children: [
                Positioned.fill(child: _buildComicContent(l10n)),

                _readerDimWarmthOverlay(),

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
                        child: ReaderTopBar(
                          title: title,
                          pageColors: _fixedLayoutChromeColors,
                          onBack: () => Navigator.of(context).pop(),
                          onContents: _openContentsHub,
                          onSettings: () {},
                          showSettings: false,
                          onBookmark: _addCurrentBookmark,
                          hasBookmarks: _bookmarks.isNotEmpty,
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
                            ReaderBottomBar(
                              pageColors: _fixedLayoutChromeColors,
                              accent: _readerAccent,
                              leftLabel: _currentComicPageLabel(),
                              captionLabel: _readerProgressCaption(),
                              value:
                                  (_viewportFromPageIndex(_currentComicPage) +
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
          itemCount: _comicViewportCount,
          onPageChanged: (viewportIndex) {
            final pageIndex = _pageIndexFromViewport(viewportIndex);
            _resetComicZoom();
            _precacheComicNeighbors(pageIndex);
            setState(() {
              _currentComicPage = pageIndex;
            });
            _schedulePageSave();
          },
          itemBuilder: (context, viewportIndex) {
            final leftIndex = _pageIndexFromViewport(viewportIndex);
            if (leftIndex >= _comicPageCount) {
              return Center(
                child: Text(
                  l10n.failedToDecodePageImage,
                  style: const TextStyle(color: Colors.white),
                ),
              );
            }
            final rightIndex = leftIndex + 1;

            final pages = <Widget>[
              Expanded(child: _ComicPageImage(image: _comicImage(leftIndex))),
              if (spread) ...[
                const SizedBox(width: 8),
                Expanded(
                  child: rightIndex < _comicPageCount
                      ? _ComicPageImage(image: _comicImage(rightIndex))
                      : const SizedBox.shrink(),
                ),
              ],
            ];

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
                child: _maybeInvertFixedLayout(
                  SizedBox.expand(
                    child: spread
                        ? Row(
                            textDirection:
                                _comicDirection == _ComicDirection.rtl
                                ? TextDirection.rtl
                                : TextDirection.ltr,
                            children: pages,
                          )
                        : _ComicPageImage(image: _comicImage(leftIndex)),
                  ),
                ),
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
              final width = constraints.maxWidth.isFinite
                  ? constraints.maxWidth
                  : MediaQuery.sizeOf(context).width;
              _comicVerticalWidth = width;
              return ListView.builder(
                controller: _comicVerticalController,
                itemCount: _comicPageCount,
                itemBuilder: (context, index) {
                  final aspect =
                      _comicAspectRatios[index] ??
                      _comicMeasuredAspect ??
                      _defaultComicAspect;
                  return _maybeInvertFixedLayout(
                    _ComicVerticalPage(
                      key: ValueKey<int>(index),
                      image: _comicImage(index),
                      width: width,
                      initialAspect: aspect,
                      onAspect: (value) {
                        _comicAspectRatios[index] = value;
                        _comicMeasuredAspect ??= value;
                      },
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
    return Container(
      height: 92,
      color: Colors.black.withValues(alpha: 0.55),
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _comicPageCount,
        itemBuilder: (context, index) {
          final selected = index == _currentComicPage;
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 3),
            child: _comicPressable(
              () => _goToComicPage(index),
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
                child: Image(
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
    final paged = _comicLayout != _ComicLayout.vertical;

    Widget pill(String label, _ComicLayout layout) {
      final selected = _comicLayout == layout;
      return Padding(
        padding: const EdgeInsets.only(right: 6),
        child: _comicPressable(
          () => _setComicLayout(layout),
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
                  pill(l10n.readerLayoutTwoPage, _ComicLayout.double),
                  pill(l10n.readerLayoutVertical, _ComicLayout.vertical),
                ],
              ),
            ),
          ),
          if (paged)
            iconToggle(
              _comicDirection == _ComicDirection.rtl
                  ? Icons.format_textdirection_r_to_l
                  : Icons.format_textdirection_l_to_r,
              _comicDirection == _ComicDirection.rtl,
              _comicDirection == _ComicDirection.rtl
                  ? l10n.readerRightToLeft
                  : l10n.readerLeftToRight,
              () => _setComicDirection(
                _comicDirection == _ComicDirection.rtl
                    ? _ComicDirection.ltr
                    : _ComicDirection.rtl,
              ),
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

    return Scaffold(
      backgroundColor: _readerBackgroundColor,
      body: Focus(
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
              child: IgnorePointer(
                ignoring: !_overlayVisible,
                child: AnimatedOpacity(
                  opacity: _overlayVisible ? 1.0 : 0.0,
                  duration: const Duration(milliseconds: 250),
                  child: ReaderTopBar(
                    title: title,
                    subtitle: chapterCount > 1
                        ? l10n.chapterNumber(_currentEpubChapter + 1)
                        : null,
                    pageColors: chromeColors,
                    onBack: () => Navigator.of(context).pop(),
                    onContents: _openContentsHub,
                    onSettings: _openReaderSettings,
                    onBookmark: _addCurrentBookmark,
                    hasBookmarks: _bookmarks.isNotEmpty,
                    showSettings: true,
                  ),
                ),
              ),
            ),
            if (chapterCount > 1)
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: IgnorePointer(
                  ignoring: !_overlayVisible,
                  child: AnimatedOpacity(
                    opacity: _overlayVisible ? 1.0 : 0.0,
                    duration: const Duration(milliseconds: 250),
                    child: ReaderBottomBar(
                      pageColors: chromeColors,
                      accent: _readerAccent,
                      leftLabel: '${_currentEpubChapter + 1} / $chapterCount',
                      rightLabel: epubMinutes > 0 ? '~$epubMinutes min' : null,
                      captionLabel: _readerProgressCaption(),
                      value: (_currentEpubChapter + 1).toDouble(),
                      min: 1,
                      max: chapterCount.toDouble(),
                      divisions: chapterCount > 1 ? chapterCount - 1 : null,
                      onPrev: _currentEpubChapter > 0
                          ? () => _loadEpubChapter(_currentEpubChapter - 1)
                          : null,
                      onNext: _currentEpubChapter < chapterCount - 1
                          ? () => _loadEpubChapter(_currentEpubChapter + 1)
                          : null,
                      onChanged: (value) => _loadEpubChapter(value.round() - 1),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildDocumentFullscreen() {
    if (_mode == _ReaderMode.epub) {
      return _buildEpubFullscreen();
    }
    final l10n = AppLocalizations.of(context);
    final title = _item?.name ?? l10n.bookReader;
    final isPdf = _mode == _ReaderMode.pdf;
    final pdfPageCount = _pdfPageCount;

    final chromeColors = isPdf ? _fixedLayoutChromeColors : _pageColors;

    return Scaffold(
      backgroundColor: _readerBackgroundColor,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ReaderTopBar(
            title: title,
            pageColors: chromeColors,
            onBack: () => Navigator.of(context).pop(),
            onContents: _openContentsHub,
            onSettings: _openReaderSettings,
            onBookmark: _addCurrentBookmark,
            hasBookmarks: _bookmarks.isNotEmpty,
            showSettings: false,
            onSearch: isPdf ? _togglePdfSearch : null,
          ),
          if (isPdf && _pdfSearchVisible) _buildPdfSearchBar(chromeColors),
          Expanded(
            child: Stack(
              children: [
                Positioned.fill(child: _buildReaderSurface()),
                _readerDimWarmthOverlay(),
                if (isPdf) _buildPdfZoomControls(),
              ],
            ),
          ),
          if (isPdf && pdfPageCount > 1)
            ReaderBottomBar(
              pageColors: chromeColors,
              accent: _readerAccent,
              leftLabel: '$_currentPdfPage / $pdfPageCount',
              captionLabel: _readerProgressCaption(),
              value: _currentPdfPage.toDouble(),
              min: 1,
              max: pdfPageCount.toDouble(),
              divisions: pdfPageCount > 1 ? pdfPageCount - 1 : null,
              onPrev: _currentPdfPage > 1 ? _previousPdfPage : null,
              onNext: _currentPdfPage < pdfPageCount ? _nextPdfPage : null,
              onChanged: (value) => _goToPdfPage(value.round()),
            ),
        ],
      ),
    );
  }

  void _togglePdfSearch() {
    setState(() => _pdfSearchVisible = !_pdfSearchVisible);
    if (!_pdfSearchVisible) {
      _pdfSearchField.clear();
      _pdfSearcher?.resetTextSearch();
    }
  }

  void _runPdfSearch(String query) {
    if (query.trim().isEmpty) {
      _pdfSearcher?.resetTextSearch();
      return;
    }
    _pdfSearcher?.startTextSearch(query, caseInsensitive: true);
  }

  Widget _buildPdfSearchBar(ReaderThemeColors colors) {
    final accent = _readerAccent;
    return Material(
      color: colors.background,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 4, 8, 8),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: _pdfSearchField,
                autofocus: true,
                style: TextStyle(color: colors.foreground),
                textInputAction: TextInputAction.search,
                decoration: InputDecoration(
                  isDense: true,
                  hintText: AppLocalizations.of(context).readerSearchInDocument,
                  hintStyle: TextStyle(
                    color: colors.foreground.withValues(alpha: 0.5),
                  ),
                  prefixIcon: AdaptiveIcon(
                    Icons.search,
                    color: accent,
                    size: 20,
                  ),
                  border: const OutlineInputBorder(),
                ),
                onChanged: _runPdfSearch,
                onSubmitted: (_) => _pdfSearcher?.goToNextMatch(),
              ),
            ),

            if (_pdfSearcher != null)
              ListenableBuilder(
                listenable: _pdfSearcher!,
                builder: (context, _) {
                  final searcher = _pdfSearcher!;
                  final total = searcher.matches.length;
                  final current = searcher.currentIndex;
                  final label = total == 0
                      ? '0'
                      : '${(current ?? 0) + 1}/$total';
                  return Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        child: Text(
                          label,
                          style: TextStyle(
                            color: colors.foreground.withValues(alpha: 0.7),
                            fontSize: 12,
                          ),
                        ),
                      ),
                      IconButton(
                        icon: AdaptiveIcon(
                          Icons.keyboard_arrow_up,
                          color: colors.foreground,
                        ),
                        onPressed: total == 0 ? null : searcher.goToPrevMatch,
                      ),
                      IconButton(
                        icon: AdaptiveIcon(
                          Icons.keyboard_arrow_down,
                          color: colors.foreground,
                        ),
                        onPressed: total == 0 ? null : searcher.goToNextMatch,
                      ),
                    ],
                  );
                },
              ),
            IconButton(
              icon: AdaptiveIcon(Icons.close, color: colors.foreground),
              onPressed: _togglePdfSearch,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPdfZoomControls() {
    return Positioned(
      right: 12,
      bottom: 12,
      child: IgnorePointer(
        ignoring: !_overlayVisible,
        child: AnimatedOpacity(
          opacity: _overlayVisible ? 1.0 : 0.0,
          duration: const Duration(milliseconds: 250),
          child: Column(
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
      if (bytes == null) {
        return Center(
          child: Text(AppLocalizations.of(context).pdfDataNotAvailable),
        );
      }
      return ColoredBox(
        color: _readerBackgroundColor,
        child: _maybeInvertFixedLayout(
          PdfViewer.data(
            bytes,
            sourceName: 'book.pdf',
            controller: _pdfController,
            params: PdfViewerParams(
              pagePaintCallbacks: [
                (canvas, pageRect, page) => _pdfSearcher
                    ?.pageTextMatchPaintCallback(canvas, pageRect, page),
              ],
              onViewerReady: (document, controller) async {
                _pdfSearcher ??= PdfTextSearcher(controller)
                  ..addListener(() {
                    if (mounted) setState(() {});
                  });
                if (!mounted) {
                  return;
                }
                final pageCount = controller.pageCount;
                final prefs = await SharedPreferences.getInstance();
                final serverPageIndex = _newerServerPageIndex(
                  prefs,
                  _pdfSavedAtPrefKey,
                );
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
                if (mounted && savedPage > 1) {
                  await controller.goToPage(pageNumber: savedPage);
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
            ),
          ),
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

      return GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTapUp: _handleEpubTap,
        child: ColoredBox(
          color: colors.background,
          child: SingleChildScrollView(
            controller: _epubScrollController,
            key: ValueKey<String>(
              'epub-native-${_settings.epubStyleKey}-$_currentEpubChapter',
            ),
            padding: EdgeInsets.symmetric(
              horizontal: _settings.marginPx.toDouble(),
              vertical: 20,
            ),

            child: SelectionArea(
              child: HtmlWidget(
                chapter,
                textStyle: TextStyle(
                  color: colors.foreground,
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
      );
    }

    if (_mode == _ReaderMode.epub && _useEpubJs) {
      final bytes = _epubBytes;
      if (bytes == null) {
        return const Center(child: CircularProgressIndicator());
      }
      return SafeArea(
        child: EpubJsView(
          bytes: bytes,
          controller: _epubJs,
          style: _epubStyle(),
          scrolled: _settings.scrolled,
          startCfi: _epubStartCfi,
          startFraction: _epubStartFraction,
          startSection: _epubStartSection,
          // macOS and Windows don't build custom menu items.
          contextMenu: PlatformDetection.isAndroid || PlatformDetection.isIOS
              ? ContextMenu(
                  menuItems: [
                    ContextMenuItem(
                      id: 1,
                      title: 'Highlight',
                      action: () async {
                        final selected = await _epubJs.selectedText();
                        if (selected.trim().isNotEmpty) {
                          await _addHighlight(selected);
                        }
                      },
                    ),
                  ],
                )
              : null,
          onReady: (sections, rtl) => setState(() {
            _epubSectionCount = sections;
            _epubBookRtl = rtl;
          }),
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
                  title: 'Highlight',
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

  const _BookmarkEntry({
    required this.mode,
    required this.position,
    required this.label,
    required this.createdAt,
  });

  String toJson() {
    return '{"mode":"${mode.name}","position":$position,"label":${_jsonString(label)},"createdAt":"${createdAt.toIso8601String()}"}';
  }

  static String _jsonString(String s) =>
      '"${s.replaceAll(r'\', r'\\').replaceAll('"', r'\"')}"';

  factory _BookmarkEntry.fromJson(String raw) {
    final map = <String, dynamic>{};

    final clean = raw.trim();
    final pairs = RegExp(
      r'"(\w+)"\s*:\s*(?:"([^"]*)"|([\d]+))',
    ).allMatches(clean);
    for (final m in pairs) {
      final key = m.group(1)!;
      final strVal = m.group(2);
      final numVal = m.group(3);
      map[key] = strVal ?? int.parse(numVal!);
    }
    final modeName = map['mode'] as String? ?? 'epub';
    final mode = _ReaderMode.values.firstWhere(
      (e) => e.name == modeName,
      orElse: () => _ReaderMode.epub,
    );
    return _BookmarkEntry(
      mode: mode,
      position: map['position'] as int? ?? 0,
      label: map['label'] as String? ?? '',
      createdAt:
          DateTime.tryParse(map['createdAt'] as String? ?? '') ??
          DateTime.now(),
    );
  }
}

class _HighlightEntry {
  final int chapterIndex;
  final String text;
  final DateTime createdAt;

  const _HighlightEntry({
    required this.chapterIndex,
    required this.text,
    required this.createdAt,
  });

  String toJson() => jsonEncode({
    'chapterIndex': chapterIndex,
    'text': text,
    'createdAt': createdAt.toIso8601String(),
  });

  factory _HighlightEntry.fromJson(String raw) {
    final map = jsonDecode(raw) as Map<String, dynamic>;
    return _HighlightEntry(
      chapterIndex: (map['chapterIndex'] as num?)?.toInt() ?? 0,
      text: map['text'] as String? ?? '',
      createdAt:
          DateTime.tryParse(map['createdAt'] as String? ?? '') ??
          DateTime.now(),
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

  const _ComicPageImage({required this.image});

  @override
  Widget build(BuildContext context) {
    return Center(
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
