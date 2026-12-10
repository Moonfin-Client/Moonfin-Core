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
import '../../widgets/focus/focus_theme.dart';
import '../../widgets/focus/focusable_wrapper.dart';
import '../../widgets/focus/request_initial_focus.dart';
import '../../widgets/game/game_poster_card.dart';
import '../../widgets/game/retro_artwork_shape.dart';
import '../../widgets/kids/kids_pieces.dart';
import '../../widgets/nav_styles/nav_back_guard.dart';
import '../../widgets/navigation_layout.dart';

/// My Shows or My Movies in Kids Mode: everything the child may watch as a big
/// round picture, most watched first, since a young child knows the characters
/// long before they can spell a name. Spell it opens a big ABC pad right on
/// the wall that narrows the faces as letters go in, and voice is one tap away.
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
  final _client = GetIt.instance<MediaServerClient>();
  final _prefs = GetIt.instance<UserPreferences>();
  final _firstShow = FocusNode(debugLabel: 'kids_first_show');
  final _firstKey = FocusNode(debugLabel: 'kids_first_key');
  final _spellPill = FocusNode(debugLabel: 'kids_spell_it');
  bool _spelling = false;
  String _typed = '';
  late final Future<List<AggregatedItem>> _shows = (widget.movies
      ? loadKidsMovies
      : loadKidsShows)(
    _client,
    kidsPickedIds(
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
    _firstKey.dispose();
    _spellPill.dispose();
    super.dispose();
  }

  void _openSpelling() {
    setState(() => _spelling = true);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _firstKey.context != null) _firstKey.requestFocus();
    });
  }

  void _closeSpelling() {
    setState(() {
      _spelling = false;
      _typed = '';
    });
    _spellPill.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tv = PlatformDetection.isTV;
    final hPad = _KidsPage.sidePadding;
    final page = _KidsPage(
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
              icon: Icons.abc,
              label: l10n.kidsShowsSpellIt,
              onTap: _spelling ? _closeSpelling : _openSpelling,
              focusNode: _spellPill,
              selected: _spelling,
            ),
          ],
        ),
      ),
      body: _buildShows(l10n, hPad, tv),
    );
    return NavBackGuard(open: _spelling, onClose: _closeSpelling, child: page);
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
        final matches = _spelling ? kidsSpellMatches(shows, _typed) : shows;
        final faces = [
          if (matches.isEmpty) ...[
            SliverPadding(
              padding: EdgeInsets.fromLTRB(hPad, 28, hPad, 0),
              sliver: SliverToBoxAdapter(
                child: _NoMatch(letters: _typed.trim().toUpperCase(), tv: tv),
              ),
            ),
            _faceGrid(shows.take(6).toList(), size, hPad, tv),
          ] else
            _faceGrid(matches, size, hPad, tv),
        ];
        Widget body = CustomScrollView(slivers: faces);
        if (_spelling) {
          Widget pad({double? fitHeight}) => _LetterPad(
            typed: _typed,
            firstKey: _firstKey,
            tv: tv,
            fitHeight: fitHeight,
            onChanged: (typed) => setState(() => _typed = typed),
          );
          body = LayoutBuilder(
            builder: (context, constraints) {
              if (constraints.maxWidth >= 840) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: hPad + (tv ? 456 : 400),
                      child: SingleChildScrollView(
                        padding: EdgeInsets.fromLTRB(hPad, 28, 0, 28),
                        child: pad(fitHeight: constraints.maxHeight - 56),
                      ),
                    ),
                    Expanded(child: CustomScrollView(slivers: faces)),
                  ],
                );
              }
              return CustomScrollView(
                slivers: [
                  SliverPadding(
                    padding: EdgeInsets.fromLTRB(hPad, 16, hPad, 0),
                    sliver: SliverToBoxAdapter(child: pad()),
                  ),
                  ...faces,
                ],
              );
            },
          );
        }
        // Here rather than around the screen, since a big library can take
        // longer to load than the focus request waits for its target.
        return RequestInitialFocus(targetNode: _firstShow, child: body);
      },
    );
  }

  Widget _faceGrid(
    List<AggregatedItem> shows,
    double size,
    double hPad,
    bool tv,
  ) {
    return SliverPadding(
      padding: EdgeInsets.fromLTRB(hPad, 28, hPad, 40),
      sliver: SliverGrid.builder(
        gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: size + (tv ? 40 : 24),
          mainAxisExtent: size + (tv ? 64 : 48),
          mainAxisSpacing: tv ? 24 : 16,
          crossAxisSpacing: tv ? 24 : 12,
        ),
        itemCount: shows.length,
        itemBuilder: (context, index) => KidsFace(
          show: shows[index],
          imageApi: _client.imageApi,
          size: size,
          ring: KidsColors.rings[index % KidsColors.rings.length],
          placeholder: widget.movies ? Icons.movie : Icons.tv,
          focusNode: index == 0 ? _firstShow : null,
          fontSize: tv ? 19 : 15,
        ),
      ),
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
          kidsPickedIds(_prefs.get(UserPreferences.kidsModeGameIds)),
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
          final gap = tv ? 40.0 : 24.0;
          final cells = [
            for (final entry in games)
              RetroArtworkShape.cellFor(entry.boxartAspect),
          ];
          Widget card(int index) {
            final entry = games[index];
            return GamePosterCard(
              imageUrl: _gamesApi!.thumbUrl(
                libraryId: entry.libraryId,
                gameId: entry.game.id,
              ),
              title: entry.game.title,
              fileName: entry.game.fileName,
              seed: entry.game.id,
              width: width * cells[index].width,
              imageHeight: width * cells[index].height,
              artworkSlotHeight: width * RetroArtworkShape.portraitHeightRatio,
              focusNode: index == 0 ? _firstGame : null,
              focusColor: focusColor,
              cardFocusExpansion: expand,
              suppressFocusGlow: AppColorScheme.edgeGlow,
              onTap: () => context.push(
                Destinations.gameDetailOf(entry.libraryId, entry.game.id),
              ),
            );
          }

          return LayoutBuilder(
            builder: (context, constraints) {
              // Covers keep their own shape, so each row takes as many as fit.
              final room = constraints.maxWidth - _KidsPage.sidePadding * 2;
              final rows = <List<int>>[];
              var used = double.infinity;
              for (var i = 0; i < games.length; i++) {
                final cardWidth = width * cells[i].width;
                if (used + gap + cardWidth > room) {
                  rows.add([i]);
                  used = cardWidth;
                } else {
                  rows.last.add(i);
                  used += gap + cardWidth;
                }
              }
              return RequestInitialFocus(
                targetNode: _firstGame,
                child: ListView.separated(
                  padding: EdgeInsets.fromLTRB(
                    _KidsPage.sidePadding,
                    28,
                    _KidsPage.sidePadding,
                    40,
                  ),
                  itemCount: rows.length,
                  separatorBuilder: (_, _) => SizedBox(height: tv ? 24 : 16),
                  itemBuilder: (context, row) => Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      for (final index in rows[row]) ...[
                        if (index != rows[row].first) SizedBox(width: gap),
                        card(index),
                      ],
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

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
        color: KidsColors.muted,
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final tv = PlatformDetection.isTV;
    final prefs = GetIt.instance<UserPreferences>();
    final topbar =
        prefs.get(UserPreferences.navbarPosition) == NavbarPosition.top;
    return Scaffold(
      backgroundColor: KidsColors.background,
      body: NavigationLayout(
        activeRoute: activeRoute,
        showBackButton: true,
        pinTopToolbar: true,
        child: SafeArea(
          minimum: EdgeInsets.only(left: kidsNavRoom(context, prefs).left),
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
                    color: KidsColors.text,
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

class _Pill extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final FocusNode? focusNode;
  final bool selected;

  const _Pill({
    required this.icon,
    required this.label,
    required this.onTap,
    this.focusNode,
    this.selected = false,
  });

  @override
  Widget build(BuildContext context) {
    final fg = selected ? KidsColors.onAccent : KidsColors.text;
    return FocusableWrapper(
      onSelect: onTap,
      focusNode: focusNode,
      borderRadius: 28,
      disableScale: true,
      highlightOnHover: true,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          color: selected ? KidsColors.accent : KidsColors.panel,
          borderRadius: BorderRadius.circular(28),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: fg, size: 22),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: fg,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A big A to Z pad in letter order rather than QWERTY, since a child learning
/// letters knows them in that order, with what's spelled so far above it.
class _LetterPad extends StatelessWidget {
  final String typed;
  final FocusNode firstKey;
  final bool tv;
  final ValueChanged<String> onChanged;

  /// The height to fit in when the pad sits beside the faces. The keys shrink
  /// to keep the bottom row on screen under a top toolbar.
  final double? fitHeight;

  const _LetterPad({
    required this.typed,
    required this.firstKey,
    required this.tv,
    required this.onChanged,
    this.fitHeight,
  });

  static const _maxLetters = 14;

  void _add(String letter) {
    if (typed.length >= _maxLetters) return;
    if (letter == ' ' && (typed.isEmpty || typed.endsWith(' '))) return;
    onChanged(typed + letter);
  }

  void _deleteLast() {
    if (typed.isNotEmpty) onChanged(typed.substring(0, typed.length - 1));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final gap = tv ? 14.0 : 8.0;
    final boxHeight = tv ? 76.0 : 56.0;
    final fullKey = tv ? 62.0 : 48.0;
    final fit = fitHeight;
    final keyHeight = fit == null
        ? fullKey
        : ((fit - boxHeight - 5 * gap) / 5).clamp(40.0, fullKey);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: gap,
      children: [
        Container(
          height: boxHeight,
          padding: EdgeInsets.only(left: tv ? 22 : 16, right: 8),
          decoration: BoxDecoration(
            color: KidsColors.panel,
            borderRadius: BorderRadius.circular(tv ? 24 : 18),
          ),
          child: Row(
            spacing: tv ? 14 : 10,
            children: [
              Icon(Icons.search, size: tv ? 30 : 24, color: KidsColors.muted),
              Expanded(
                child: Semantics(
                  liveRegion: true,
                  child: typed.isEmpty
                      ? Text(
                          l10n.kidsSpellPickLetter,
                          style: TextStyle(
                            fontSize: tv ? 24 : 18,
                            fontWeight: FontWeight.w700,
                            color: KidsColors.muted,
                          ),
                        )
                      : FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: Alignment.centerLeft,
                          child: Text(
                            typed.toUpperCase(),
                            style: TextStyle(
                              fontSize: tv ? 38 : 28,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 4,
                              color: KidsColors.text,
                            ),
                          ),
                        ),
                ),
              ),
              if (typed.isNotEmpty)
                _PadKey(
                  label: l10n.startOver,
                  icon: Icons.close,
                  height: tv ? 56 : 44,
                  round: true,
                  onSelect: () {
                    onChanged('');
                    firstKey.requestFocus();
                  },
                ),
            ],
          ),
        ),
        LayoutBuilder(
          builder: (context, constraints) {
            // Space and Delete each cover two letter cells and the gap
            // between them, so the last row lines up with the rows above.
            final cell = (constraints.maxWidth - 5 * gap) / 6;
            Widget key(
              String label,
              VoidCallback onSelect, {
              int cells = 1,
              IconData? icon,
            }) => SizedBox(
              width: cell * cells + gap * (cells - 1),
              child: _PadKey(
                label: label,
                icon: icon,
                height: keyHeight,
                fontSize: tv ? 30 : 24,
                focusNode: label == 'A' ? firstKey : null,
                onSelect: onSelect,
              ),
            );

            return Column(
              spacing: gap,
              children: [
                for (final row in const [
                  'ABCDEF',
                  'GHIJKL',
                  'MNOPQR',
                  'STUVWX',
                ])
                  Row(
                    spacing: gap,
                    children: [
                      for (final letter in row.split(''))
                        key(letter, () => _add(letter)),
                    ],
                  ),
                Row(
                  spacing: gap,
                  children: [
                    key('Y', () => _add('Y')),
                    key('Z', () => _add('Z')),
                    key(
                      l10n.keyboardSpace,
                      () => _add(' '),
                      cells: 2,
                      icon: Icons.space_bar,
                    ),
                    key(
                      l10n.delete,
                      _deleteLast,
                      cells: 2,
                      icon: Icons.backspace_outlined,
                    ),
                  ],
                ),
              ],
            );
          },
        ),
      ],
    );
  }
}

/// One key on the letter pad. [label] is drawn when there's no [icon] and is
/// what a screen reader says when there is one.
class _PadKey extends StatelessWidget {
  final String label;
  final IconData? icon;
  final double height;
  final double fontSize;
  final bool round;
  final FocusNode? focusNode;
  final VoidCallback onSelect;

  const _PadKey({
    required this.label,
    required this.height,
    required this.onSelect,
    this.icon,
    this.fontSize = 24,
    this.round = false,
    this.focusNode,
  });

  @override
  Widget build(BuildContext context) {
    final radius = round ? height / 2 : 18.0;
    return FocusableWrapper(
      onSelect: onSelect,
      focusNode: focusNode,
      borderRadius: radius,
      disableScale: true,
      useBackgroundFocus: true,
      semanticLabel: icon == null ? null : label,
      child: Builder(
        builder: (context) {
          final highlighted = FocusableWrapper.isHighlighted(context);
          final fg = highlighted
              ? FocusTheme.solidFocusForeground
              : KidsColors.text;
          return Container(
            width: round ? height : null,
            height: height,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: highlighted ? Colors.transparent : KidsColors.key,
              borderRadius: BorderRadius.circular(radius),
            ),
            child: icon == null
                ? Text(
                    label,
                    style: TextStyle(
                      fontSize: fontSize,
                      fontWeight: FontWeight.w700,
                      color: fg,
                    ),
                  )
                : Icon(icon, color: fg, size: height * 0.46),
          );
        },
      ),
    );
  }
}

class _NoMatch extends StatelessWidget {
  final String letters;
  final bool tv;

  const _NoMatch({required this.letters, required this.tv});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.kidsSpellNoMatch(letters),
          style: TextStyle(
            fontSize: tv ? 30 : 22,
            fontWeight: FontWeight.w700,
            color: KidsColors.text,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          l10n.kidsSpellTryAnother,
          style: TextStyle(
            fontSize: tv ? 22 : 16,
            fontWeight: FontWeight.w600,
            color: KidsColors.muted,
          ),
        ),
      ],
    );
  }
}
