import '../../../preference/preference_constants.dart';

/// The page that draws an item's details.
enum DetailScreen {
  /// The theme's details tree.
  detailsTree,

  /// The theme's person tree.
  personTree,

  /// Kids Mode's own page for shows and movies.
  kids,
  classic,
  modern,
  spotlight,
  nouveau,
  minimalist,
  stage,
  premiere,
  quickLook,
  frost,
  marquee,

  /// Quick Look's drawer for an item it can't draw. The full page replaces
  /// it right away.
  none;

  /// The style whose loading skeleton stands in for this page. A tree draws
  /// Stage's parts, so it loads as Stage does.
  DetailScreenStyle get skeletonStyle => switch (this) {
    detailsTree || personTree || stage => DetailScreenStyle.stage,
    kids || minimalist => DetailScreenStyle.minimalist,
    classic => DetailScreenStyle.classic,
    modern => DetailScreenStyle.modern,
    spotlight => DetailScreenStyle.spotlight,
    nouveau => DetailScreenStyle.nouveau,
    premiere => DetailScreenStyle.premiere,
    quickLook || none => DetailScreenStyle.quickLook,
    frost => DetailScreenStyle.frost,
    marquee => DetailScreenStyle.marquee,
  };
}

/// The types Stage, Premiere, Quick Look, Frost and Minimalist draw, and the
/// ones a theme's details tree lays out.
const detailPageTypes = {
  'Movie',
  'Series',
  'Season',
  'Episode',
  'Video',
  'MusicVideo',
  'BoxSet',
};

/// Whether Stage, Premiere, Quick Look and Frost draw this item type. A type
/// that isn't known yet counts, so a page opened by id loads as the title it
/// most likely is.
bool detailPageDraws(String? type) =>
    type == null || detailPageTypes.contains(type);

/// Which page draws an item of [type], from the library or from Seerr. Every
/// way onto a details page asks this.
///
/// - Kids Mode keeps its own pages and never takes a theme's trees.
/// - Quick Look's drawer ([quickLook]) draws only what Stage does.
/// - A person takes the theme's person tree when there's one
///   ([personTree]), and anything [detailPageTypes] holds takes its details
///   tree ([detailsTree]).
/// - Everything else goes to the picked [style], or to the style that style
///   hands that type to.
DetailScreen pickDetailScreen({
  required String? type,
  required DetailScreenStyle style,
  bool kidsMode = false,
  bool quickLook = false,
  bool detailsTree = false,
  bool personTree = false,
}) {
  if (kidsMode) {
    if (type == 'Series' || type == 'Movie') return DetailScreen.kids;
    return _styleScreen(DetailScreenStyle.minimalist, type);
  }
  if (quickLook) {
    return detailPageDraws(type) ? DetailScreen.quickLook : DetailScreen.none;
  }
  if (personTree && type == 'Person') return DetailScreen.personTree;
  if (detailsTree && detailPageDraws(type)) return DetailScreen.detailsTree;
  return _styleScreen(style, type);
}

const _nouveauHandsOn = {'MusicAlbum', 'MusicArtist', 'AudioBook', 'Book'};

/// Each style's own page, or the one it hands [type] to. A playlist goes to
/// Modern everywhere but Classic and Marquee, since the others draw it as a
/// single card or not at all. Nouveau has no track list or book content, so
/// albums, artists and books go to Modern too. Minimalist hands what it
/// doesn't draw to Spotlight, which knows a person or an album. Quick Look's
/// full page is Modern.
DetailScreen _styleScreen(DetailScreenStyle style, String? type) {
  final page = detailPageDraws(type);
  final playlist = type == 'Playlist';
  return switch (style) {
    DetailScreenStyle.classic => DetailScreen.classic,
    DetailScreenStyle.marquee => DetailScreen.marquee,
    DetailScreenStyle.modern || DetailScreenStyle.quickLook =>
      DetailScreen.modern,
    DetailScreenStyle.spotlight =>
      playlist ? DetailScreen.modern : DetailScreen.spotlight,
    DetailScreenStyle.nouveau =>
      playlist || _nouveauHandsOn.contains(type)
          ? DetailScreen.modern
          : DetailScreen.nouveau,
    DetailScreenStyle.minimalist =>
      page
          ? DetailScreen.minimalist
          : playlist
          ? DetailScreen.modern
          : DetailScreen.spotlight,
    DetailScreenStyle.stage => page ? DetailScreen.stage : DetailScreen.modern,
    DetailScreenStyle.premiere =>
      page ? DetailScreen.premiere : DetailScreen.modern,
    DetailScreenStyle.frost => page ? DetailScreen.frost : DetailScreen.modern,
  };
}
