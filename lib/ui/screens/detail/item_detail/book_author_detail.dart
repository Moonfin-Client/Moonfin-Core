part of '../item_detail_screen.dart';

class _BookAuthorDetailScreen extends StatefulWidget {
  final String authorName;
  final String? authorPersonId;
  final String? serverId;

  const _BookAuthorDetailScreen({
    required this.authorName,
    this.authorPersonId,
    this.serverId,
  });

  @override
  State<_BookAuthorDetailScreen> createState() =>
      _BookAuthorDetailScreenState();
}

class _BookAuthorDetailScreenState extends State<_BookAuthorDetailScreen> {
  _BookAuthorDetailData? _data;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final client = _resolveClient();
    final libraryBooks = await _loadLibraryBooks(client);
    if (!mounted) return;

    final books = _dedupeAuthorBooks(libraryBooks);
    books.sort((a, b) {
      final ay = a.year ?? -1;
      final by = b.year ?? -1;
      return by.compareTo(ay);
    });
    final profile = await _loadAuthorProfile(client, books);

    setState(() {
      _data = _BookAuthorDetailData(
        authorName: widget.authorName,
        biography: profile.biography,
        photoUrl: profile.photoUrl,
        books: books,
      );
      _loading = false;
    });
  }

  MediaServerClient _resolveClient() {
    final clientFactory = GetIt.instance<MediaServerClientFactory>();
    final defaultClient = GetIt.instance<MediaServerClient>();
    return widget.serverId != null
        ? clientFactory.getClientIfExists(widget.serverId!) ?? defaultClient
        : defaultClient;
  }

  Future<List<_AuthorBookEntry>> _loadLibraryBooks(
    MediaServerClient client,
  ) async {
    try {
      final itemsApi = client.itemsApi;
      final rawItems = await _fetchBookItemsFromServer(itemsApi);

      final mapped = rawItems
          .map(
            (raw) => AggregatedItem(
              id: raw['Id']?.toString() ?? '',
              serverId: widget.serverId ?? client.baseUrl,
              rawData: raw,
            ),
          )
          .toList();

      final filtered =
          widget.authorPersonId != null &&
              widget.authorPersonId!.trim().isNotEmpty
          ? mapped
          : mapped.where((item) => _bookMatchesAuthor(item)).toList();

      return _dedupeAuthorBooks(
        filtered
            .map(
              (item) => _AuthorBookEntry.fromLibraryItem(item, client.imageApi),
            )
            .toList(),
      );
    } catch (_) {
      return const [];
    }
  }

  Future<({String? biography, String? photoUrl})> _loadAuthorProfile(
    MediaServerClient client,
    List<_AuthorBookEntry> books,
  ) async {
    String? biography;
    String? photoUrl;

    if (widget.authorPersonId != null &&
        widget.authorPersonId!.trim().isNotEmpty) {
      try {
        final personId = widget.authorPersonId!.trim();
        final person = await client.itemsApi.getItem(personId);
        final overview = (person['Overview'] as String?)?.trim();
        if (overview != null && overview.isNotEmpty) {
          biography = overview;
        }

        final imageTag = (person['PrimaryImageTag'] as String?)?.trim();
        photoUrl = client.imageApi.getPrimaryImageUrl(
          personId,
          tag: imageTag != null && imageTag.isNotEmpty ? imageTag : null,
          maxHeight: 300,
        );
      } catch (_) {}
    }

    if (photoUrl?.isEmpty ?? true) {
      try {
        final peopleData = await client.itemsApi.getItems(
          includeItemTypes: const ['Person'],
          recursive: true,
          searchTerm: widget.authorName,
          limit: 12,
        );
        final items =
            (peopleData['Items'] as List?)
                ?.whereType<Map>()
                .map((m) => m.cast<String, dynamic>())
                .toList() ??
            const <Map<String, dynamic>>[];

        final target = widget.authorName.trim().toLowerCase();
        final person = items.firstWhere(
          (item) =>
              ((item['Name'] as String?) ?? '').trim().toLowerCase() == target,
          orElse: () =>
              items.isNotEmpty ? items.first : const <String, dynamic>{},
        );
        final personId = person['Id']?.toString().trim();
        if (personId != null && personId.isNotEmpty) {
          final imageTag = (person['PrimaryImageTag'] as String?)?.trim();
          photoUrl = client.imageApi.getPrimaryImageUrl(
            personId,
            tag: imageTag != null && imageTag.isNotEmpty ? imageTag : null,
            maxHeight: 300,
          );
        }
      } catch (_) {}
    }

    if (biography == null || biography.isEmpty) {
      for (final book in books) {
        final overview = book.overview?.trim();
        if (overview != null && overview.isNotEmpty) {
          biography = overview;
          break;
        }
      }
    }

    return (biography: biography, photoUrl: photoUrl);
  }

  Future<List<Map<String, dynamic>>> _fetchBookItemsFromServer(
    ItemsApi itemsApi,
  ) async {
    final books = <Map<String, dynamic>>[];
    var startIndex = 0;
    const pageSize = 200;
    const maxItems = 2000;

    while (books.length < maxItems) {
      final data = await itemsApi.getItems(
        includeItemTypes: const ['Book'],
        recursive: true,
        sortBy: 'ProductionYear,SortName',
        sortOrder: 'Descending',
        startIndex: startIndex,
        limit: pageSize,
        searchTerm:
            widget.authorPersonId == null ||
                widget.authorPersonId!.trim().isEmpty
            ? widget.authorName
            : null,
        personIds:
            widget.authorPersonId != null &&
                widget.authorPersonId!.trim().isNotEmpty
            ? [widget.authorPersonId!.trim()]
            : null,
        enableTotalRecordCount: true,
      );

      final pageItems =
          (data['Items'] as List?)
              ?.whereType<Map>()
              .map((m) => m.cast<String, dynamic>())
              .toList() ??
          const <Map<String, dynamic>>[];
      if (pageItems.isEmpty) {
        break;
      }

      books.addAll(pageItems);
      startIndex += pageItems.length;

      final total = (data['TotalRecordCount'] as num?)?.toInt();
      if (pageItems.length < pageSize) break;
      if (total != null && startIndex >= total) break;
    }

    return books;
  }

  bool _bookMatchesAuthor(AggregatedItem item) {
    final target = widget.authorName.trim().toLowerCase();
    if (target.isEmpty) return false;

    final direct = (item.rawData['Author'] as String?)?.trim().toLowerCase();
    if (direct == target) return true;

    final authors =
        (item.rawData['Authors'] as List?)
            ?.whereType<String>()
            .map((name) => name.trim().toLowerCase())
            .toList() ??
        const <String>[];
    if (authors.any((name) => name == target)) {
      return true;
    }

    final peopleAuthor = item.people.any((person) {
      final type = (person['Type'] as String?)?.toLowerCase();
      if (type != 'author' && type != 'writer') return false;
      final name = (person['Name'] as String?)?.trim().toLowerCase();
      return name == target;
    });
    if (peopleAuthor) return true;

    return item.artists.map((a) => a.trim().toLowerCase()).contains(target);
  }

  String _bookIdentity(_AuthorBookEntry book) {
    final canonicalTitle = _canonicalBookTitle(book.title);
    final yearBucket = book.year != null
        ? (book.year! ~/ 5).toString()
        : 'unknown';
    return 'title:$canonicalTitle|year:$yearBucket';
  }

  List<_AuthorBookEntry> _dedupeAuthorBooks(List<_AuthorBookEntry> books) {
    final deduped = <String, _AuthorBookEntry>{};
    for (final book in books) {
      final key = _bookIdentity(book);
      final existing = deduped[key];
      deduped[key] = existing == null
          ? book
          : _preferAuthorBook(existing, book);
    }
    return deduped.values.toList();
  }

  _AuthorBookEntry _preferAuthorBook(
    _AuthorBookEntry left,
    _AuthorBookEntry right,
  ) {
    final leftScore = _authorBookScore(left);
    final rightScore = _authorBookScore(right);
    if (rightScore > leftScore) return right;
    return left;
  }

  int _authorBookScore(_AuthorBookEntry book) {
    var score = 0;
    if (book.inLibrary) score += 100;
    if (book.coverUrl != null && book.coverUrl!.isNotEmpty) score += 10;
    if (book.year != null) score += 1;
    return score;
  }

  String _canonicalBookTitle(String title) {
    var value = title.toLowerCase().trim();
    value = value.replaceAll(RegExp(r'\[[^\]]*\]|\([^\)]*\)'), ' ');
    value = value.replaceAll(RegExp(r'[:\-–].*$'), ' ');
    value = value.replaceAll(RegExp(r'\b(a|an|the)\b'), ' ');
    value = value.replaceAll(RegExp(r'[^a-z0-9]+'), '');
    return value;
  }

  @override
  Widget build(BuildContext context) {
    final horizontalPadding = _isCompact(context) ? 16.0 : 48.0;
    final width = MediaQuery.sizeOf(context).width;
    final crossAxisCount = width >= 1500
        ? 7
        : width >= 1200
        ? 6
        : width >= 900
        ? 5
        : width >= 700
        ? 4
        : 3;
    const gridSpacing = 10.0;
    final data = _data;

    return Scaffold(
      backgroundColor: ThemeRegistry.active.book.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(AppLocalizations.of(context).authorDetails),
      ),
      body: SafeArea(
        child: _loading && data == null
            ? _buildSkeleton(
                context,
                horizontalPadding,
                crossAxisCount,
                gridSpacing,
              )
            : data == null
            ? Center(
                child: Text(
                  AppLocalizations.of(context).unableToLoadAuthorDetails,
                  style: const TextStyle(color: Color(0xFFD7E8F6)),
                ),
              )
            : SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(
                  horizontalPadding,
                  8,
                  horizontalPadding,
                  24,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _AuthorHeader(
                      name: data.authorName,
                      photoUrl: data.photoUrl,
                    ),
                    const SizedBox(height: 20),
                    _SectionHeader(
                      title: AppLocalizations.of(context).biography,
                    ),
                    const SizedBox(height: 8),
                    if (data.biography != null &&
                        data.biography!.trim().isNotEmpty)
                      ExpandableBiography(
                        text: data.biography!,
                        onCollapse: () => setState(() {}),
                      )
                    else
                      Text(
                        AppLocalizations.of(context).noBiographyAvailable,
                        style: const TextStyle(
                          color: Color(0xFFD7E8F6),
                          fontSize: 14,
                          height: 1.5,
                        ),
                      ),
                    const SizedBox(height: 28),
                    _SectionHeader(title: AppLocalizations.of(context).books),
                    const SizedBox(height: 8),
                    if (data.books.isEmpty)
                      Text(
                        AppLocalizations.of(context).noBooksFound,
                        style: const TextStyle(
                          color: Color(0xFFD7E8F6),
                          fontSize: 14,
                          height: 1.5,
                        ),
                      )
                    else
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: data.books.length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: crossAxisCount,
                          mainAxisSpacing: gridSpacing,
                          crossAxisSpacing: gridSpacing,
                          childAspectRatio: 0.72,
                        ),
                        itemBuilder: (context, index) {
                          final book = data.books[index];
                          return _AuthorBookTile(
                            book: book,
                            onTap: book.inLibrary && book.itemId != null
                                ? () => context.push(
                                    Destinations.item(
                                      book.itemId!,
                                      serverId: widget.serverId,
                                    ),
                                  )
                                : null,
                          );
                        },
                      ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
      ),
    );
  }

  Widget _buildSkeleton(
    BuildContext context,
    double horizontalPadding,
    int crossAxisCount,
    double gridSpacing,
  ) {
    return SkeletonShimmer(
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          horizontalPadding,
          8,
          horizontalPadding,
          24,
        ),
        physics: const NeverScrollableScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                SkeletonBox(
                  width: 84,
                  height: 84,
                  borderRadius: BorderRadius.circular(42),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      SkeletonBox(
                        width: 200,
                        height: 24,
                        borderRadius: BorderRadius.all(Radius.circular(4)),
                      ),
                      SizedBox(height: 8),
                      SkeletonBox(
                        width: 110,
                        height: 14,
                        borderRadius: BorderRadius.all(Radius.circular(4)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            const SkeletonBox(
              width: 100,
              height: 18,
              borderRadius: BorderRadius.all(Radius.circular(4)),
            ),
            const SizedBox(height: 10),
            const SkeletonBox(
              width: double.infinity,
              height: 13,
              borderRadius: BorderRadius.all(Radius.circular(4)),
            ),
            const SizedBox(height: 6),
            const SkeletonBox(
              width: double.infinity,
              height: 13,
              borderRadius: BorderRadius.all(Radius.circular(4)),
            ),
            const SizedBox(height: 6),
            const SkeletonBox(
              width: 240,
              height: 13,
              borderRadius: BorderRadius.all(Radius.circular(4)),
            ),
            const SizedBox(height: 32),
            const SkeletonBox(
              width: 80,
              height: 18,
              borderRadius: BorderRadius.all(Radius.circular(4)),
            ),
            const SizedBox(height: 12),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount,
                crossAxisSpacing: gridSpacing,
                mainAxisSpacing: gridSpacing,
                childAspectRatio: 2 / 3,
              ),
              itemCount: crossAxisCount * 2,
              itemBuilder: (_, _) => const SkeletonBox(
                width: double.infinity,
                height: double.infinity,
                borderRadius: BorderRadius.all(Radius.circular(8)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AuthorHeader extends StatelessWidget {
  final String name;
  final String? photoUrl;

  const _AuthorHeader({required this.name, this.photoUrl});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        CircleAvatar(
          radius: 42,
          backgroundColor: const Color(0xFF1E3A5F),
          child: ClipOval(
            child: SizedBox(
              width: 84,
              height: 84,
              child: photoUrl == null
                  ? const AdaptiveIcon(
                      Icons.person,
                      size: 36,
                      color: Color(0xFFE4F0FA),
                    )
                  : OfflineAwareImage(
                      imageUrl: photoUrl!,
                      memCacheWidth: BoundedNetworkImage.cacheWidthFor(
                        84,
                        MediaQuery.devicePixelRatioOf(context),
                      ),
                      fit: BoxFit.cover,
                      errorWidget: (_, _, _) => const AdaptiveIcon(
                        Icons.person,
                        size: 36,
                        color: Color(0xFFE4F0FA),
                      ),
                    ),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Text(
            name,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 26,
              fontWeight: FontWeight.w700,
              height: 1.1,
            ),
          ),
        ),
      ],
    );
  }
}

class _AuthorBookTile extends StatelessWidget {
  final _AuthorBookEntry book;
  final VoidCallback? onTap;

  const _AuthorBookTile({required this.book, this.onTap});

  @override
  Widget build(BuildContext context) {
    final placeholder = ThemeRegistry.active.book.placeholder;
    final content = Column(
      mainAxisSize: MainAxisSize.max,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 8,
          child: Stack(
            fit: StackFit.expand,
            children: [
              ClipRRect(
                borderRadius: AppRadius.circular(12),
                child: Container(
                  color: placeholder,
                  child: book.coverUrl == null
                      ? const Center(
                          child: AdaptiveIcon(
                            Icons.auto_stories_rounded,
                            color: Colors.white,
                            size: 28,
                          ),
                        )
                      : OfflineAwareImage(
                          imageUrl: book.coverUrl!,
                          fit: BoxFit.contain,
                          alignment: Alignment.center,
                          errorWidget: (_, _, _) => Container(
                            color: placeholder,
                            alignment: Alignment.center,
                            child: const AdaptiveIcon(
                              Icons.auto_stories_rounded,
                              color: Colors.white,
                              size: 28,
                            ),
                          ),
                        ),
                ),
              ),
              if (book.inLibrary)
                const Positioned(
                  top: 6,
                  right: 6,
                  child: CircleAvatar(
                    radius: 12,
                    backgroundColor: Color(0xFF2FA74B),
                    child: AdaptiveIcon(
                      Icons.check,
                      size: 15,
                      color: Colors.white,
                    ),
                  ),
                ),
            ],
          ),
        ),
        Expanded(
          flex: 3,
          child: Padding(
            padding: const EdgeInsets.only(left: 4, top: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _CardMarqueeText(
                  book.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  book.year != null
                      ? AppLocalizations.of(context).published(book.year!)
                      : AppLocalizations.of(context).publicationDateUnknown,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Color(0xFFB9D4E8),
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );

    if (onTap == null) {
      return content;
    }
    return InkWell(
      onTap: onTap,
      borderRadius: AppRadius.circular(12),
      child: content,
    );
  }
}

class _CardMarqueeText extends StatefulWidget {
  final String text;
  final TextStyle style;

  const _CardMarqueeText(this.text, {required this.style});

  @override
  State<_CardMarqueeText> createState() => _CardMarqueeTextState();
}

class _CardMarqueeTextState extends State<_CardMarqueeText>
    with SingleTickerProviderStateMixin {
  late final ScrollController _controller;
  late final AnimationController _animation;
  bool _started = false;
  bool _hovered = false;

  @override
  void initState() {
    super.initState();
    _controller = ScrollController();
    _animation = AnimationController(vsync: this);
    WidgetsBinding.instance.addPostFrameCallback((_) => _startIfNeeded());
  }

  void _startIfNeeded() {
    if (!mounted || !_controller.hasClients || _started || !_hovered) return;
    final maxScroll = _controller.position.maxScrollExtent;
    if (maxScroll <= 0) return;

    _started = true;
    _animation.duration = Duration(
      milliseconds: (maxScroll * 34).round().clamp(1800, 8000),
    );
    _animation.addListener(_onTick);
    _animation.repeat(reverse: true);
  }

  void _onTick() {
    if (!_controller.hasClients) return;
    _controller.jumpTo(_animation.value * _controller.position.maxScrollExtent);
  }

  void _stopScroll() {
    _started = false;
    _animation.removeListener(_onTick);
    _animation.stop();
    if (_controller.hasClients) {
      _controller.jumpTo(0);
    }
  }

  @override
  void didUpdateWidget(covariant _CardMarqueeText oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.text != widget.text) {
      _stopScroll();
      WidgetsBinding.instance.addPostFrameCallback((_) => _startIfNeeded());
    }
  }

  @override
  void dispose() {
    _stopScroll();
    _animation.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) {
        _hovered = true;
        WidgetsBinding.instance.addPostFrameCallback((_) => _startIfNeeded());
      },
      onExit: (_) {
        _hovered = false;
        _stopScroll();
      },
      child: SizedBox(
        height: 20,
        child: SingleChildScrollView(
          controller: _controller,
          scrollDirection: Axis.horizontal,
          physics: const NeverScrollableScrollPhysics(),
          child: Text(
            widget.text,
            maxLines: 1,
            overflow: _hovered ? TextOverflow.visible : TextOverflow.ellipsis,
            style: widget.style,
          ),
        ),
      ),
    );
  }
}

class _BookAuthorDetailData {
  final String authorName;
  final String? biography;
  final String? photoUrl;
  final List<_AuthorBookEntry> books;

  const _BookAuthorDetailData({
    required this.authorName,
    required this.biography,
    required this.photoUrl,
    required this.books,
  });
}

class _AuthorBookEntry {
  final String title;
  final int? year;
  final String? overview;
  final String? coverUrl;
  final String? sourceKey;
  final bool inLibrary;
  final String? itemId;

  const _AuthorBookEntry({
    required this.title,
    required this.year,
    required this.overview,
    required this.coverUrl,
    required this.sourceKey,
    required this.inLibrary,
    required this.itemId,
  });

  factory _AuthorBookEntry.fromLibraryItem(
    AggregatedItem item,
    ImageApi imageApi,
  ) {
    final tag = item.primaryImageTag;
    final coverUrl = tag == null
        ? null
        : imageApi.getPrimaryImageUrl(item.id, maxHeight: 300, tag: tag);

    return _AuthorBookEntry(
      title: item.name,
      year: item.productionYear,
      overview: item.overview,
      coverUrl: coverUrl,
      sourceKey: item.providerIds['OpenLibrary'],
      inLibrary: true,
      itemId: item.id,
    );
  }
}
