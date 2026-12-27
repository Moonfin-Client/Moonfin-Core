import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../data/models/aggregated_item.dart';
import '../../../auth/repositories/user_repository.dart';
import '../../../data/services/log_service.dart';
import '../../../data/services/media_server_client_factory.dart';
import '../../../data/utils/genre_browse_utils.dart';
import '../../../preference/preference_constants.dart';
import '../../../preference/user_preferences.dart';
import '../../../util/artwork_request_size.dart';
import '../../../util/platform_detection.dart';
import '../../../util/safe_side_padding.dart';
import '../../navigation/destinations.dart';
import '../../widgets/bottom_nav/bottom_navbar.dart';
import '../../widgets/focus/request_initial_focus.dart';
import '../../widgets/genre_grid_card.dart';
import '../../widgets/focus/context_menu_sheet.dart';
import '../../widgets/skeleton/skeleton_library_grid.dart';
import '../../../l10n/app_localizations.dart';
import 'browse_backdrop.dart';
import 'library_page_state.dart';

Color get _navyBackground => AppColorScheme.background;
const _horizontalPadding = 60.0;
const _mobileHorizontalPadding = 16.0;
const _kCompactBreakpoint = 600.0;
const _initialArtworkBatch = 12;
const _backgroundArtworkConcurrency = 4;

bool _isCompact(BuildContext context) =>
    !PlatformDetection.isTV &&
    (PlatformDetection.useMobileUi ||
        MediaQuery.sizeOf(context).width < _kCompactBreakpoint);

class LibraryGenresScreen extends StatefulWidget {
  final String libraryId;

  /// The server the library is on, or the active one when null.
  final String? serverId;

  const LibraryGenresScreen({
    super.key,
    required this.libraryId,
    this.serverId,
  });

  @override
  State<LibraryGenresScreen> createState() => _LibraryGenresScreenState();
}

class _LibraryGenresScreenState extends State<LibraryGenresScreen>
    with KeptNavbarFocus<LibraryGenresScreen> {
  late final _client = GetIt.instance<MediaServerClientFactory>()
      .clientForServerOrActive(widget.serverId);

  /// Whether these genres are on the active server, the only one the menu
  /// that changes their artwork works on.
  bool get _onActiveServer {
    final factory = GetIt.instance<MediaServerClientFactory>();
    return factory.serverIdOf(_client) ==
        factory.serverIdOf(factory.clientForServerOrActive(null));
  }
  final _prefs = GetIt.instance<UserPreferences>();
  final _backdrop = BrowseBackdropController();

  List<GenreCardData> _genres = [];
  bool _isLoading = true;
  String _libraryName = '';
  String? _collectionType;
  bool _lastGroupCollections = false;
  final Set<String> _usedArtworkIds = {};

  /// A grouping toggle starts a second load, so the first stops writing.
  int _loadToken = 0;

  bool _disposed = false;

  ImageType get _imageType =>
      _prefs.get(UserPreferences.libraryImageType(widget.libraryId));

  PosterSize get _posterSize => _prefs.resolveLibraryPosterSize();

  void _onChanged() {
    if (!mounted) return;
    final currentGroup =
        _prefs.get(UserPreferences.groupItemsIntoCollections);
    if (_lastGroupCollections != currentGroup) {
      _lastGroupCollections = currentGroup;
      _load();
    } else {
      setState(() {});
    }
  }

  @override
  void initState() {
    super.initState();
    _lastGroupCollections =
        _prefs.get(UserPreferences.groupItemsIntoCollections);
    _backdrop.share();
    _prefs.addListener(_onChanged);
    _load();
  }

  @override
  void dispose() {
    _disposed = true;
    _backdrop.dispose();
    _prefs.removeListener(_onChanged);
    super.dispose();
  }

  Future<void> _load() async {
    final token = ++_loadToken;
    try {
      _usedArtworkIds.clear();
      final parentData = await _client.itemsApi.getItem(widget.libraryId);
      _libraryName = parentData['Name'] as String? ?? '';
      _collectionType = (parentData['CollectionType'] as String?)
          ?.toLowerCase();

      final response = await _client.itemsApi.getGenres(
        parentId: widget.libraryId,
        userId: _client.userId,
        sortBy: 'SortName',
        sortOrder: 'Ascending',
        recursive: true,
        fields: 'ItemCounts,PrimaryImageTag,ImageTags,BackdropImageTags,PrimaryImageAspectRatio',
      );

      final items = (response['Items'] as List?) ?? [];
      final temp = items.map((g) {
        final data = g as Map<String, dynamic>;
        final count = data['ChildCount'] as int? ??
            (data['MovieCount'] as int? ?? 0) +
                (data['SeriesCount'] as int? ?? 0) +
                (data['AlbumCount'] as int? ?? 0) +
                (data['SongCount'] as int? ?? 0) +
                (data['ArtistCount'] as int? ?? 0) +
                (data['MusicVideoCount'] as int? ?? 0);
        return (
          data: data,
          itemCount: count,
        );
      }).where((genre) {
        if (_collectionType == 'music') return true;
        return genre.itemCount > 0 || !genreReportsCounts(genre.data);
      }).toList();

      _genres = temp.map((x) {
        final data = x.data;
        final (imageUrl, backdropUrl, hasOwnArtwork) = resolveGenreOwnArtwork(
          genreData: data,
          imageApi: _client.imageApi,
          maxWidth: _genreCardRequestMaxWidth(),
        );

        return GenreCardData(
          id: data['Id']?.toString() ?? '',
          name: data['Name'] as String? ?? '',
          itemCount: x.itemCount,
          imageUrl: imageUrl,
          backdropUrl: backdropUrl,
          isGenreFallback: !hasOwnArtwork,
        );
      }).toList();
    } catch (e) {
      // The empty state looks the same as a library with no genres, so a
      // refused request is logged.
      if (GetIt.instance.isRegistered<LogService>()) {
        GetIt.instance<LogService>().log(
          LogCategory.network,
          'Loading genres failed',
          level: LogLevel.warning,
          error: e,
        );
      }
    }

    if (token != _loadToken) return;
    _isLoading = false;
    if (!_disposed && mounted) setState(() {});
    if (!_disposed) landOnContent();

    _loadArtwork(token);
  }

  Future<void> _loadArtwork(int token) async {
    final includeType = _includeType;
    final groupCollections = _lastGroupCollections;
    final isVideo = includeType == 'Movie' || includeType == 'Series';

    // A genre with its own artwork only needs a query when grouping changes
    // what its count means, or when the server sent no count at all. Music
    // tiles always need one, since they take their picture from the first
    // album.
    final needsWork = _genres
        .where(
          (genre) =>
              _collectionType == 'music' ||
              genre.isGenreFallback ||
              (groupCollections && isVideo) ||
              genre.itemCount == 0,
        )
        .toList();

    if (needsWork.isEmpty) return;

    final toLoad = needsWork.take(_initialArtworkBatch).toList();
    await Future.wait(
      toLoad.map(
        (genre) =>
            _loadGenreArtwork(genre, includeType, groupCollections, token),
      ),
    );

    if (!_disposed && needsWork.length > _initialArtworkBatch) {
      final remaining = needsWork.skip(_initialArtworkBatch).toList();
      for (
        var i = 0;
        i < remaining.length && !_disposed && token == _loadToken;
        i += _backgroundArtworkConcurrency
      ) {
        final batch = remaining.skip(i).take(_backgroundArtworkConcurrency);
        await Future.wait(
          batch.map(
            (genre) =>
                _loadGenreArtwork(genre, includeType, groupCollections, token),
          ),
        );
      }
    }
  }

  Future<void> _loadGenreArtwork(
    GenreCardData genre,
    String? includeType,
    bool groupCollections,
    int token,
  ) async {
    if (_disposed || token != _loadToken) return;
    try {
      final isVideo = includeType == 'Movie' || includeType == 'Series';
      final includeItemTypes = isVideo && groupCollections
          ? [includeType!, 'BoxSet']
          : (includeType != null ? [includeType] : const ['Movie', 'Series']);

      // This genre has art of its own, so the count is all that is missing.
      if (!genre.isGenreFallback && _collectionType != 'music') {
        final response = await _client.itemsApi.getItems(
          parentId: widget.libraryId,
          genreIds: [genre.id],
          includeItemTypes: includeItemTypes,
          excludeItemTypes: kNonRootBrowseItemTypes,
          collapseBoxSetItems: groupCollections,
          recursive: true,
          limit: 0,
          enableTotalRecordCount: true,
        );

        final rawTotalCount = response['TotalRecordCount'];
        final totalCount = rawTotalCount is num ? rawTotalCount.toInt() : 0;
        if (totalCount <= 0) {
          if (_genres.remove(genre) && !_disposed && mounted) {
            setState(() {});
          }
          return;
        }

        genre.itemCount = totalCount;
        if (!_disposed && mounted) setState(() {});
        return;
      }

      final response = await _client.itemsApi.getItems(
        parentId: widget.libraryId,
        genreIds: [genre.id],
        includeItemTypes: includeItemTypes,
        excludeItemTypes: kNonRootBrowseItemTypes,
        sortBy: 'Random',
        sortOrder: 'Ascending',
        collapseBoxSetItems: isVideo ? groupCollections : null,
        recursive: true,
        limit: 4,
        fields: 'PrimaryImageTag,ImageTags,BackdropImageTags,PrimaryImageAspectRatio',
        enableImageTypes: 'Primary,Backdrop,Thumb',
        imageTypeLimit: 1,
      );
      final items = (response['Items'] as List?) ?? [];

      final rawTotalCount = response['TotalRecordCount'];
      final totalCount =
          rawTotalCount is num ? rawTotalCount.toInt() : items.length;
      if (totalCount <= 0 || items.isEmpty) {
        if (_genres.remove(genre) && !_disposed && mounted) {
          setState(() {});
        }
        return;
      }

      genre.itemCount = totalCount;

      if (_collectionType == 'music') {
        for (final raw in items) {
          final item = raw as Map<String, dynamic>;
          final imageTags = item['ImageTags'];
          final primaryTag =
              item['PrimaryImageTag']?.toString() ??
              (imageTags is Map ? imageTags['Primary']?.toString() : null);
          if (primaryTag != null) {
            final primaryUrl = _client.imageApi.getPrimaryImageUrl(
              item['Id']?.toString() ?? '',
              maxWidth: _genreCardRequestMaxWidth(),
              tag: primaryTag,
            );
            genre.imageUrl = primaryUrl;
            genre.backdropUrl ??= primaryUrl;
            if (!_disposed && mounted) setState(() {});
            return;
          }
        }

        if (items.isNotEmpty) {
          final first = items.first as Map<String, dynamic>;
          final primaryUrl = _client.imageApi.getPrimaryImageUrl(
            first['Id']?.toString() ?? '',
            maxWidth: _genreCardRequestMaxWidth(),
          );
          genre.imageUrl = primaryUrl;
          genre.backdropUrl ??= primaryUrl;
          if (!_disposed && mounted) setState(() {});
          return;
        }
      } else {
        if (genre.isGenreFallback) {
          final maps = List<Map<String, dynamic>>.from(
            items.whereType<Map>().map((item) => item.cast<String, dynamic>()),
          );
          maps.shuffle();

          final (imageUrl, backdropUrl, usedId) = resolveGenreFallbackArtwork(
            items: maps,
            imageApi: _client.imageApi,
            maxWidth: _genreCardRequestMaxWidth(),
            avoidIds: _usedArtworkIds,
          );

          genre.imageUrl = imageUrl;
          genre.backdropUrl = backdropUrl;
          if (usedId != null) _usedArtworkIds.add(usedId);
        }
      }
      if (!_disposed && mounted) setState(() {});
    } catch (_) {}
  }

  int _genreCardRequestMaxWidth() {
    final dpr = MediaQuery.devicePixelRatioOf(context);
    final requestScale = artworkDevicePixelRatio(dpr);
    final widthPx = (_cardWidth() * requestScale).round();
    // 720 up to 2x; grows only on a display denser than that (a 4K TV).
    final maxPx = artworkCeiling(genreArtworkRequestCeilingAt2x, dpr);
    if (widthPx < 160) return 160;
    if (widthPx > maxPx) return maxPx;
    return widthPx;
  }

  double _cardWidth() {
    final desktopScale = _desktopUiScaleFactor();
    if (_collectionType == 'music') {
      return _posterSize.portraitHeight.toDouble() * desktopScale;
    }

    final posterSize = _posterSize;
    final baseWidth = switch (_imageType) {
      ImageType.thumb => posterSize.landscapeHeight * (16 / 9),
      ImageType.banner => kBannerCardHeight * kBannerAspectRatio,
      ImageType.poster => posterSize.portraitHeight * (2 / 3),
    };
    return baseWidth * desktopScale;
  }

  double _cardAspectRatio() {
    if (_collectionType == 'music') {
      return 1.0;
    }

    return switch (_imageType) {
      ImageType.thumb => 16 / 9,
      ImageType.banner => kBannerAspectRatio,
      ImageType.poster => 2 / 3,
    };
  }

  String? get _includeType {
    switch (_collectionType) {
      case 'movies':
        return 'Movie';
      case 'tvshows':
        return 'Series';
      case 'music':
        return 'MusicAlbum';
      default:
        return null;
    }
  }

  double _desktopUiScaleFactor() {
    return _prefs.get(UserPreferences.desktopUiScale).scaleFactor;
  }

  @override
  Widget build(BuildContext context) => RequestInitialFocus(
    targetNode: landsFocusOnContent
        ? initialContentNode
        : null,
    child: _buildContent(context),
  );

  /// [page] beside the app's navbar when the library pages keep it.
  Widget _besideNavbar(BuildContext context, Widget page) =>
      keepsNavbarInLibraries(context)
      ? keptNavbarLayer(
          context,
          activeRoute: Destinations.libraryGenresOf(widget.libraryId),
          builder: (_) => page,
        )
      : page;

  Widget _buildContent(BuildContext context) {
    final isMobile = _isCompact(context);
    final hideBackdrops = _prefs.get(UserPreferences.hideBackdropsInLibraries);
    final keepsNavbar = keepsNavbarInLibraries(context);
    return Scaffold(
      backgroundColor: _navyBackground,
      body: Stack(
        children: [
          Positioned.fill(
            child: BrowseBackdrop(
              url: _backdrop,
              enabled: !isMobile && !hideBackdrops,
              shadeAlpha: 140,
            ),
          ),
          _besideNavbar(context, Column(
            children: [
              _GenresHeader(
                libraryName: _libraryName,
                isMusic: _collectionType == 'music',
                // Moving around in the navbar can leave nothing to pop, and
                // on TV the bar has Home, or off TV the top bar has Back.
                showHome: headerShowsHome(context),
                onBack: () => PlatformDetection.isWeb || keepsNavbar
                    ? context.popOrHome()
                    : context.pop(),
              ),
              Expanded(child: keptBody(_buildBody())),
            ],
          )),
        ],
      ),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return SkeletonLibraryGrid(
        aspectRatio: 16 / 9,
        clearsSidebar:
            !keepsNavbarInLibraries(context) || PlatformDetection.useMobileUi,
      );
    }

    if (_genres.isEmpty) {
      return Center(
        child: Text(
          AppLocalizations.of(context).noGenresFound,
          style: TextStyle(
            color: AppColorScheme.onSurface.withValues(alpha: 0.7),
          ),
        ),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = _isCompact(context);
        final isMusic = _collectionType == 'music';
        final desktopScale = _desktopUiScaleFactor();
        final horizontalPadding = isMobile
            ? _mobileHorizontalPadding
            : _horizontalPadding * desktopScale;
        final spacing = 16.0 * desktopScale;
        final minColumns = _imageType == ImageType.banner
            ? (constraints.maxWidth < 600 ? 1 : 2)
            : (isMobile ? 1 : 2);
        final maxColumns = isMobile ? 4 : 8;
        final crossAxisCount =
            ((constraints.maxWidth - horizontalPadding * 2 + spacing) /
                    (_cardWidth() + spacing))
                .floor()
                .clamp(minColumns, maxColumns);

        return GridView.builder(
          padding: withSafeSides(
            context,
            EdgeInsets.fromLTRB(
              horizontalPadding,
              20,
              horizontalPadding,
              bottomNavContentPadding(context, 32),
            ),
          ),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            mainAxisSpacing: spacing,
            crossAxisSpacing: spacing,
            childAspectRatio: _cardAspectRatio(),
          ),
          itemCount: _genres.length,
          itemBuilder: (context, index) {
            final genre = _genres[index];
            return GenreGridCard(
              genre: genre,
              cardFocusExpansion: _prefs.get(
                UserPreferences.cardFocusExpansion,
              ),
              centerTitle: isMusic,
              onTap: () {
                context.push(
                  Destinations.genre(
                    genre.name,
                    genreId: genre.id,
                    parentId: widget.libraryId,
                    includeType: _includeType,
                    serverId: widget.serverId,
                  ),
                );
              },
              onLongPress: !_onActiveServer ? null : () {
                final serverId = GetIt.instance<UserRepository>().currentUser?.serverId ?? '';
                final aggregatedItem = AggregatedItem(
                  id: genre.id,
                  serverId: serverId,
                  rawData: {
                    'Type': 'Genre',
                    'Name': genre.name,
                    'Id': genre.id,
                  },
                );
                showContextMenu(context, aggregatedItem, onChanged: () => setState(() {}));
              },
              onHighlight: isMobile
                  ? null
                  : () {
                      final url = genre.backdropUrl ?? genre.imageUrl;
                      if (url != null) _backdrop.showUrl(url);
                    },
            );
          },
        );
      },
    );
  }
}

class _GenresHeader extends StatelessWidget {
  final String libraryName;
  final bool isMusic;
  final VoidCallback onBack;

  /// Whether the header draws Home on TV or Back elsewhere, which a page that
  /// keeps the navbar leaves to it on TV and to the top bar elsewhere.
  final bool showHome;

  const _GenresHeader({
    required this.libraryName,
    this.isMusic = false,
    required this.onBack,
    this.showHome = true,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = _isCompact(context);
    final desktopScale = GetIt.instance<UserPreferences>()
        .get(UserPreferences.desktopUiScale)
        .scaleFactor;
    final topPadding = isMobile ? MediaQuery.of(context).padding.top : 8.0;
    final horizontalPadding = isMobile
        ? _mobileHorizontalPadding
        : _horizontalPadding * desktopScale;
    return Padding(
      padding: withSafeSides(
        context,
        EdgeInsets.fromLTRB(
          horizontalPadding,
          topPadding,
          horizontalPadding,
          8,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (PlatformDetection.isTV && showHome)
            IconButton(
              icon: Icon(
                Icons.home,
                color: AppColorScheme.onSurface.withValues(alpha: 0.7),
                size: 22 * desktopScale,
              ),
              onPressed: () => context.go(Destinations.home),
              tooltip: AppLocalizations.of(context).home,
            )
          else if (!PlatformDetection.isTV && showHome)
            IconButton(
              icon: Icon(
                Icons.arrow_back,
                color: AppColorScheme.onSurface.withValues(alpha: 0.7),
                size: 22 * desktopScale,
              ),
              onPressed: onBack,
              tooltip: AppLocalizations.of(context).back,
            ),
          if (showHome) SizedBox(width: 12 * desktopScale),
          Text(
            isMusic
                ? AppLocalizations.of(context).genres
                : AppLocalizations.of(context).libraryGenresTitle(libraryName),
            style: TextStyle(
              fontSize: 26 * desktopScale,
              fontWeight: FontWeight.w300,
              color: AppColorScheme.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}
