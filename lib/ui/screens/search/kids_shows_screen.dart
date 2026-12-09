import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:server_core/server_core.dart';

import '../../../data/models/aggregated_item.dart';
import '../../../data/services/voice_search_controller.dart';
import '../../../data/utils/kids_shows.dart';
import '../../../l10n/app_localizations.dart';
import '../../../preference/preference_constants.dart';
import '../../../preference/user_preferences.dart';
import '../../../util/platform_detection.dart';
import '../../navigation/destinations.dart';
import '../../widgets/focus/focusable_wrapper.dart';
import '../../widgets/focus/request_initial_focus.dart';
import '../../widgets/game/game_poster_card.dart';
import '../../widgets/game/retro_artwork_shape.dart';
import '../../widgets/navigation_layout.dart';
import '../../widgets/offline_aware_image.dart';

/// My Shows or My Movies in Kids Mode: everything the child may watch as a big
/// round picture, most watched first, since a young child knows the characters
/// long before they can spell a name. Typing and voice are one tap away.
class KidsShowsScreen extends StatefulWidget {
  const KidsShowsScreen({
    super.key,
    this.movies = false,
    this.activeRoute = Destinations.search,
  });

  final bool movies;

  /// The nav entry to light up, since this also stands in for search.
  final String activeRoute;

  @override
  State<KidsShowsScreen> createState() => _KidsShowsScreenState();
}

class _KidsShowsScreenState extends State<KidsShowsScreen> {
  static const _rings = [
    Color(0xFF7DB9FF),
    Color(0xFFFF8A65),
    Color(0xFFFFC933),
    Color(0xFFFF9CC6),
    Color(0xFFB79CFF),
    Color(0xFF5FD3A8),
  ];

  final _client = GetIt.instance<MediaServerClient>();
  final _prefs = GetIt.instance<UserPreferences>();
  final _firstShow = FocusNode(debugLabel: 'kids_first_show');
  late final Future<List<AggregatedItem>> _shows = (widget.movies
      ? loadKidsMovies
      : loadKidsShows)(
    _client,
    _ids(
      _prefs.get(
        widget.movies
            ? UserPreferences.kidsModeMovieIds
            : UserPreferences.kidsModeShowIds,
      ),
    ),
  );

  @override
  void dispose() {
    _firstShow.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tv = PlatformDetection.isTV;
    final hPad = _KidsPage.sidePadding;
    return _KidsPage(
      title: widget.movies ? l10n.kidsMoviesTitle : l10n.kidsShowsTitle,
      activeRoute: widget.activeRoute,
      header: Padding(
        padding: EdgeInsets.fromLTRB(hPad, 12, hPad, 0),
        child: Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            if (VoiceSearchController.isSupported)
              _Pill(
                icon: Icons.mic,
                label: l10n.kidsShowsSayIt,
                onTap: () => context.push(Destinations.searchVoice),
              ),
            _Pill(
              icon: Icons.keyboard,
              label: l10n.kidsShowsSpellIt,
              onTap: () => context.push(Destinations.searchTyping),
            ),
          ],
        ),
      ),
      body: _buildShows(l10n, hPad, tv),
    );
  }

  Widget _buildShows(AppLocalizations l10n, double hPad, bool tv) {
    return FutureBuilder<List<AggregatedItem>>(
      future: _shows,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Center(child: CircularProgressIndicator());
        }
        final shows = snapshot.data ?? const <AggregatedItem>[];
        if (shows.isEmpty) {
          return _KidsPage.empty(
            widget.movies ? l10n.kidsMoviesEmpty : l10n.kidsShowsEmpty,
          );
        }
        final size = tv ? 150.0 : 104.0;
        // Here rather than around the screen, since a big library can take
        // longer to load than the focus request waits for its target.
        return RequestInitialFocus(
          targetNode: _firstShow,
          child: GridView.builder(
            padding: EdgeInsets.fromLTRB(hPad, 28, hPad, 40),
            gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: size + (tv ? 40 : 24),
              mainAxisExtent: size + (tv ? 64 : 48),
              mainAxisSpacing: tv ? 24 : 16,
              crossAxisSpacing: tv ? 24 : 12,
            ),
            itemCount: shows.length,
            itemBuilder: (context, index) => _ShowFace(
              show: shows[index],
              imageApi: _client.imageApi,
              size: size,
              ring: _rings[index % _rings.length],
              placeholder: widget.movies ? Icons.movie : Icons.tv,
              focusNode: index == 0 ? _firstShow : null,
              fontSize: tv ? 19 : 15,
            ),
          ),
        );
      },
    );
  }
}

/// My Games in Kids Mode: the games a child may play, as box art.
class KidsGamesScreen extends StatefulWidget {
  const KidsGamesScreen({super.key});

  @override
  State<KidsGamesScreen> createState() => _KidsGamesScreenState();
}

class _KidsGamesScreenState extends State<KidsGamesScreen> {
  final _gamesApi = GetIt.instance<MediaServerClient>().gamesApi;
  final _prefs = GetIt.instance<UserPreferences>();
  final _firstGame = FocusNode(debugLabel: 'kids_first_game');
  late final Future<List<KidsGame>> _games = _gamesApi == null
      ? Future.value(const [])
      : loadKidsGames(
          _gamesApi,
          _ids(_prefs.get(UserPreferences.kidsModeGameIds)),
        ).catchError((Object _) => <KidsGame>[]);

  @override
  void dispose() {
    _firstGame.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return _KidsPage(
      title: l10n.kidsGamesTitle,
      activeRoute: Destinations.home,
      body: FutureBuilder<List<KidsGame>>(
        future: _games,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          final games = snapshot.data ?? const <KidsGame>[];
          if (games.isEmpty) return _KidsPage.empty(l10n.kidsGamesEmpty);
          final tv = PlatformDetection.isTV;
          final width = tv ? 150.0 : 108.0;
          final focusColor = Color(
            _prefs.get(UserPreferences.focusColor).colorValue,
          );
          final expand = _prefs.get(UserPreferences.cardFocusExpansion);
          return RequestInitialFocus(
            targetNode: _firstGame,
            child: GridView.builder(
              padding: EdgeInsets.fromLTRB(
                _KidsPage.sidePadding,
                28,
                _KidsPage.sidePadding,
                40,
              ),
              gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: width + (tv ? 40 : 24),
                // The art, then a gap and two lines of title.
                mainAxisExtent:
                    width * RetroArtworkShape.portraitHeightRatio + 52,
                mainAxisSpacing: tv ? 24 : 16,
                crossAxisSpacing: tv ? 24 : 12,
              ),
              itemCount: games.length,
              itemBuilder: (context, index) {
                final entry = games[index];
                void open() => context.push(
                  Destinations.gameDetailOf(entry.libraryId, entry.game.id),
                );
                return Align(
                  alignment: Alignment.topCenter,
                  child: GamePosterCard(
                    imageUrl: _gamesApi!.thumbUrl(
                      libraryId: entry.libraryId,
                      gameId: entry.game.id,
                    ),
                    title: entry.game.title,
                    fileName: entry.game.fileName,
                    seed: entry.game.id,
                    width: width,
                    focusNode: index == 0 ? _firstGame : null,
                    focusColor: focusColor,
                    cardFocusExpansion: expand,
                    suppressFocusGlow: AppColorScheme.edgeGlow,
                    onTap: open,
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

List<String> _ids(String csv) =>
    csv.split(',').where((id) => id.isNotEmpty).toList();

/// The frame My Shows, My Movies and My Games share: the nav, a big title and
/// whatever sits under it.
class _KidsPage extends StatelessWidget {
  final String title;
  final String activeRoute;
  final Widget? header;
  final Widget body;

  const _KidsPage({
    required this.title,
    required this.activeRoute,
    required this.body,
    this.header,
  });

  static double get sidePadding => PlatformDetection.isTV ? 48.0 : 16.0;

  static Widget empty(String text) => Center(
    child: Text(
      text,
      style: TextStyle(
        fontSize: PlatformDetection.isTV ? 24 : 18,
        color: AppColorScheme.onSurface.withValues(alpha: 0.7),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final tv = PlatformDetection.isTV;
    final topbar =
        GetIt.instance<UserPreferences>().get(UserPreferences.navbarPosition) ==
        NavbarPosition.top;
    return Scaffold(
      backgroundColor: AppColorScheme.background,
      body: NavigationLayout(
        activeRoute: activeRoute,
        showBackButton: true,
        pinTopToolbar: true,
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: topbar || !tv ? 80 : 30),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: sidePadding),
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: tv ? 34 : 26,
                    fontWeight: FontWeight.w700,
                    color: AppColorScheme.onSurface,
                  ),
                ),
              ),
              ?header,
              Expanded(child: body),
            ],
          ),
        ),
      ),
    );
  }
}

class _ShowFace extends StatefulWidget {
  final AggregatedItem show;
  final ImageApi imageApi;
  final double size;
  final Color ring;
  final IconData placeholder;
  final FocusNode? focusNode;
  final double fontSize;

  const _ShowFace({
    required this.show,
    required this.imageApi,
    required this.size,
    required this.ring,
    required this.placeholder,
    required this.focusNode,
    required this.fontSize,
  });

  @override
  State<_ShowFace> createState() => _ShowFaceState();
}

class _ShowFaceState extends State<_ShowFace> {
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    final show = widget.show;
    final size = widget.size;
    final tag = show.primaryImageTag;
    void open() => context.push(Destinations.item(show.id));

    return GestureDetector(
      onTap: open,
      child: Column(
        children: [
          // The theme's thin focus line gets lost against the colored rings,
          // so the focused face also turns its ring white and grows.
          AnimatedScale(
            scale: _focused ? 1.1 : 1,
            duration: const Duration(milliseconds: 150),
            child: FocusableWrapper(
              focusNode: widget.focusNode,
              onSelect: open,
              onFocusChange: (focused) => setState(() => _focused = focused),
              borderRadius: size / 2,
              disableScale: true,
              focusColor: Colors.white,
              autoScroll: true,
              semanticLabel: show.name,
              child: Container(
                width: size,
                height: size,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: _focused ? Colors.white : widget.ring,
                    width: _focused ? 7 : 5,
                  ),
                  color: AppColorScheme.surface,
                ),
                child: ClipOval(
                  child: tag == null
                      ? Icon(
                          widget.placeholder,
                          size: size * 0.4,
                          color: AppColorScheme.onSurface.withValues(
                            alpha: 0.4,
                          ),
                        )
                      : OfflineAwareImage(
                          imageUrl: widget.imageApi.getPrimaryImageUrl(
                            show.id,
                            maxHeight: (size * 2).round(),
                            tag: tag,
                          ),
                          fit: BoxFit.cover,
                        ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            show.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: widget.fontSize,
              fontWeight: FontWeight.w800,
              color: AppColorScheme.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _Pill({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return FocusableWrapper(
      onSelect: onTap,
      borderRadius: 28,
      disableScale: true,
      highlightOnHover: true,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          color: AppColorScheme.surface,
          borderRadius: BorderRadius.circular(28),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: AppColorScheme.onSurface, size: 22),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: AppColorScheme.onSurface,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
