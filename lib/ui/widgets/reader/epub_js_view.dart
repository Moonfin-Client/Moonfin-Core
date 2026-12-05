import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_inappwebview/flutter_inappwebview.dart';

import '../../../data/services/book_document_service.dart';
import '../../../util/webview_environment.dart';

@immutable
class EpubJsLocation {
  final String cfi;
  final int sectionIndex;

  /// The share of the book before [cfi] on the 1024 character location index,
  /// the same number jellyfin-web saves. Null until the index is built.
  final double? fraction;
  final bool atEnd;
  final int? minutesLeftInSection;

  /// The last table of contents anchor in the section the page has reached.
  final String? tocAnchor;

  const EpubJsLocation({
    required this.cfi,
    required this.sectionIndex,
    this.fraction,
    this.atEnd = false,
    this.minutesLeftInSection,
    this.tocAnchor,
  });

  static EpubJsLocation? tryParse(Object? raw) {
    if (raw is! Map) return null;
    final cfi = raw['cfi'];
    final index = raw['index'];
    final percentage = raw['percentage'];
    final minutes = raw['minutesLeft'];
    if (cfi is! String ||
        !cfi.startsWith('epubcfi(') ||
        index is! int ||
        index < 0) {
      return null;
    }
    return EpubJsLocation(
      cfi: cfi,
      sectionIndex: index,
      fraction: percentage is num && percentage.isFinite
          ? percentage.toDouble().clamp(0.0, 1.0)
          : null,
      atEnd: raw['atEnd'] == true,
      minutesLeftInSection: minutes is int && minutes > 0 ? minutes : null,
      tocAnchor: raw['anchor'] is String ? raw['anchor'] as String : null,
    );
  }
}

class EpubJsController {
  InAppWebViewController? _web;
  final Map<int, Completer<List<String>>> _searches = {};
  int _nextSearch = 0;

  Future<void> _run(String call) async {
    await _web?.evaluateJavascript(
      source: 'window.__moonfin && __moonfin.$call',
    );
  }

  Future<void> next() => _run('next()');

  Future<void> prev() => _run('prev()');

  Future<void> displaySection(int index) => _run('display($index)');

  Future<void> displayCfi(String cfi) => _run('display(${jsonEncode(cfi)})');

  Future<void> displayAnchor(int index, String? anchor) =>
      _run('displayAnchor($index, ${jsonEncode(anchor)})');

  Future<void> displayFraction(double fraction) =>
      _run('displayFraction($fraction)');

  /// Draws [cfis], the saved highlights, in place of the ones shown before.
  Future<void> showMarks(List<String> cfis) =>
      _run('marks(${jsonEncode(cfis)})');

  /// The CFI of every place [query] appears, in reading order. It reads the
  /// whole book, so a long book takes a moment.
  Future<List<String>> search(String query) {
    final web = _web;
    if (web == null) return Future.value(const []);
    final id = _nextSearch++;
    final done = _searches[id] = Completer<List<String>>();
    web.evaluateJavascript(
      source:
          'window.__moonfin && __moonfin.search($id, ${jsonEncode(query)})',
    );
    return done.future;
  }

  void _finishSearch(Object? id, Object? hits) {
    final done = _searches.remove(id);
    if (done == null) return;
    done.complete([
      if (hits is List)
        for (final cfi in hits)
          if (cfi is String && cfi.startsWith('epubcfi(')) cfi,
    ]);
  }

  /// Shows a search hit and marks it until the next one.
  Future<void> showHit(String cfi) => _run('showHit(${jsonEncode(cfi)})');

  Future<void> clearHit() => _run('clearHit()');

  Future<({String text, String? cfi})> selection() async {
    final raw = await _web?.evaluateJavascript(
      source: 'window.__moonfin ? __moonfin.selection() : null',
    );
    if (raw is! Map) return (text: '', cfi: null);
    final text = raw['text'];
    final cfi = raw['cfi'];
    return (
      text: text is String ? text : '',
      cfi: cfi is String && cfi.startsWith('epubcfi(') ? cfi : null,
    );
  }
}

void registerEpubJsLicenses() {
  LicenseRegistry.addLicense(() async* {
    yield LicenseEntryWithLineBreaks([
      'epub.js',
    ], await rootBundle.loadString('assets/reader/epubjs-LICENSE.txt'));
    yield LicenseEntryWithLineBreaks([
      'JSZip',
    ], await rootBundle.loadString('assets/reader/jszip-LICENSE.txt'));
  });
}

/// An EPUB rendered by epub.js 0.3.93, the version jellyfin-web 12 ships, so
/// both clients agree on what a saved percentage points at.
class EpubJsView extends StatefulWidget {
  final Uint8List bytes;
  final EpubJsController controller;
  final BookDocumentStyle style;
  final bool scrolled;
  final String? startCfi;
  final double? startFraction;
  final int startSection;
  final ContextMenu? contextMenu;

  /// Called when text is selected, for platforms that can't add a
  /// highlight item to the text menu.
  final VoidCallback? onSelected;

  /// The location index saved from an earlier open of this book, which
  /// spares epub.js reading the whole book again to build it.
  final String? locations;
  final ValueChanged<String>? onLocations;

  /// A web or mail link in the book.
  final ValueChanged<String>? onLink;

  /// The text of a footnote the reader tapped.
  final ValueChanged<String>? onNote;

  /// The page's web process died. The view can't come back, so it has to be
  /// built again.
  final VoidCallback? onCrashed;
  final void Function(int sectionCount, bool rtl) onReady;
  final ValueChanged<EpubJsLocation> onRelocated;
  final VoidCallback onToggleChrome;
  final VoidCallback onError;

  const EpubJsView({
    super.key,
    required this.bytes,
    required this.controller,
    required this.style,
    required this.scrolled,
    required this.onReady,
    required this.onRelocated,
    required this.onToggleChrome,
    required this.onError,
    this.startCfi,
    this.startFraction,
    this.startSection = 0,
    this.contextMenu,
    this.onSelected,
    this.locations,
    this.onLocations,
    this.onLink,
    this.onNote,
    this.onCrashed,
  });

  @override
  State<EpubJsView> createState() => _EpubJsViewState();
}

class _EpubJsViewState extends State<EpubJsView> {
  // A made up origin that never resolves, so the page has a real origin for
  // its blob URLs and same origin chapter frames.
  static const _baseUrl = 'https://moonfin-reader.invalid/';
  static const _chunkBytes = 512 * 1024;

  // Android has no Georgia, so the serif choice brings its own face.
  static const _fonts = [
    {'family': 'Literata', 'weight': 400, 'name': 'Literata-Regular'},
    {'family': 'Literata', 'weight': 600, 'name': 'Literata-SemiBold'},
  ];

  static Future<List<String>>? _host;

  String? _html;
  bool _ready = false;
  InAppWebViewController? _web;

  @override
  void initState() {
    super.initState();
    (_host ??= _loadHost()).then(
      (files) {
        if (mounted) setState(() => _html = _page(files));
      },
      onError: (Object _) {
        _host = null;
        if (mounted) widget.onError();
      },
    );
  }

  @override
  void didUpdateWidget(covariant EpubJsView oldWidget) {
    super.didUpdateWidget(oldWidget);
    final style = _styleJson(widget.style);
    if (!mapEquals(_styleJson(oldWidget.style), style)) {
      widget.controller._run('style(${jsonEncode(style)})');
    }
    if (oldWidget.scrolled != widget.scrolled) {
      widget.controller._run('flow(${widget.scrolled})');
    }
  }

  @override
  void dispose() {
    if (widget.controller._web == _web) widget.controller._web = null;
    super.dispose();
  }

  static Future<List<String>> _loadHost() => Future.wait([
    for (final name in const [
      'epub_host.html',
      'jszip.min.js',
      'epub.legacy.min.js',
      'epub_host.js',
    ])
      rootBundle.loadString('assets/reader/$name'),
  ]);

  /// The reader page with a nonce made for this view, so no book can know the
  /// one that would let its own scripts run.
  static String _page(List<String> files) {
    final random = math.Random.secure();
    final nonce = base64Url.encode([
      for (var i = 0; i < 18; i++) random.nextInt(256),
    ]);
    final scripts = files
        .skip(1)
        .map((s) => '<script nonce="$nonce">$s</script>')
        .join('\n');
    return files.first
        .replaceFirst('{{nonce}}', nonce)
        .replaceFirst('<!--scripts-->', scripts);
  }

  static Map<String, Object?> _styleJson(BookDocumentStyle s) => {
    'font': s.fontFamilyCss,
    'size': s.fontSizePx,
    'lineHeight': s.lineHeight,
    'margin': s.marginPx,
    'maxWidth': s.maxWidthPx,
    'justify': s.justify,
    'bold': s.bold,
    'publisher': s.publisher,
    'bg': s.backgroundCss ?? '#fafafa',
    'fg': s.foregroundCss ?? '#222222',
    'link': s.linkCss ?? '#1b4f9c',
  };

  Object? _onChunk(List<dynamic> args) {
    final offset = args.isNotEmpty ? args.first : null;
    final bytes = widget.bytes;
    if (offset is! int || offset < 0 || offset >= bytes.length) return '';
    final end = math.min(offset + _chunkBytes, bytes.length);
    return base64Encode(Uint8List.sublistView(bytes, offset, end));
  }

  Future<String> _onFont(List<dynamic> args) async {
    final name = args.isNotEmpty ? args.first : null;
    if (!_fonts.any((f) => f['name'] == name)) return '';
    final data = await rootBundle.load('assets/fonts/$name.ttf');
    return base64Encode(
      data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes),
    );
  }

  Object? _onMessage(List<dynamic> args) {
    final msg = args.isNotEmpty ? args.first : null;
    if (!mounted || msg is! Map) return null;
    switch (msg['type']) {
      case 'ready':
        final sections = msg['sections'];
        setState(() => _ready = true);
        widget.onReady(
          sections is int && sections > 0 ? sections : 1,
          msg['rtl'] == true,
        );
      case 'relocated':
        final location = EpubJsLocation.tryParse(msg);
        if (location != null) widget.onRelocated(location);
      case 'toggle':
        widget.onToggleChrome();
      case 'selected':
        widget.onSelected?.call();
      case 'locations':
        final data = msg['data'];
        if (data is String && data.length > 2) widget.onLocations?.call(data);
      case 'link':
        final href = msg['href'];
        if (href is String) widget.onLink?.call(href);
      case 'note':
        final text = msg['text'];
        if (text is String && text.isNotEmpty) widget.onNote?.call(text);
      case 'search':
        widget.controller._finishSearch(msg['id'], msg['hits']);
      case 'error':
        widget.onError();
    }
    return null;
  }

  void _crashed() {
    if (widget.controller._web == _web) widget.controller._web = null;
    for (final search in widget.controller._searches.values) {
      search.complete(const []);
    }
    widget.controller._searches.clear();
    if (mounted) widget.onCrashed?.call();
  }

  @override
  Widget build(BuildContext context) {
    final html = _html;
    if (html == null) {
      return const Center(child: CircularProgressIndicator());
    }

    final webView = InAppWebView(
      webViewEnvironment: gWebViewEnvironment,
      initialData: InAppWebViewInitialData(
        data: html,
        baseUrl: WebUri(_baseUrl),
      ),
      initialSettings: InAppWebViewSettings(
        javaScriptEnabled: true,
        transparentBackground: true,
        supportZoom: false,
        useShouldOverrideUrlLoading: true,
        mediaPlaybackRequiresUserGesture: true,
        allowFileAccess: false,
        allowContentAccess: false,
        useOnRenderProcessGone: true,
      ),
      contextMenu: widget.contextMenu,
      onWebViewCreated: (controller) {
        _web = controller;
        widget.controller._web = controller;
        controller.addJavaScriptHandler(
          handlerName: 'moonfinEpubChunk',
          callback: _onChunk,
        );
        controller.addJavaScriptHandler(
          handlerName: 'moonfinFont',
          callback: _onFont,
        );
        controller.addJavaScriptHandler(
          handlerName: 'moonfinEpub',
          callback: _onMessage,
        );
      },
      onLoadStop: (controller, url) async {
        final open = {
          'size': widget.bytes.length,
          'cfi': widget.startCfi,
          'fraction': widget.startFraction ?? 0,
          'section': widget.startSection,
          'scrolled': widget.scrolled,
          'select': widget.onSelected != null,
          'style': _styleJson(widget.style),
          'locations': widget.locations,
          'fonts': _fonts,
        };
        await controller.evaluateJavascript(
          source: '__moonfin.open(${jsonEncode(open)})',
        );
      },
      shouldOverrideUrlLoading: (controller, action) async {
        final url = action.request.url;
        // WebView2 can't take a base URL, so on Windows the page itself loads
        // as about:blank. Chapter frames are sandboxed and can't navigate it.
        final allowed =
            url?.toString() == _baseUrl ||
            const {'about', 'blob', 'data'}.contains(url?.scheme);
        return allowed
            ? NavigationActionPolicy.ALLOW
            : NavigationActionPolicy.CANCEL;
      },
      onReceivedError: (controller, request, error) {
        if (request.isForMainFrame ?? true) widget.onError();
      },
      onRenderProcessGone: (controller, detail) => _crashed(),
      onWebContentProcessDidTerminate: (controller) => _crashed(),
    );

    return Stack(
      fit: StackFit.expand,
      children: [
        webView,
        if (!_ready) const Center(child: CircularProgressIndicator()),
      ],
    );
  }
}
