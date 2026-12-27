/// TMDB image bases for the artwork Seerr hands back as bare paths. The widths
/// are picked per slot, so a poster never downloads at backdrop size.
const seerrPosterBase = 'https://image.tmdb.org/t/p/w342';
const seerrBackdropBase = 'https://image.tmdb.org/t/p/w1280';
const seerrProfileBase = 'https://image.tmdb.org/t/p/w185';

/// Portrait size for slots that show a person at card size (200 to 355px
/// wide), where w185 would upscale.
const seerrProfileLargeBase = 'https://image.tmdb.org/t/p/w500';

/// Poster size for the larger cards, where w342 upscales visibly.
const seerrPosterLargeBase = 'https://image.tmdb.org/t/p/w500';

/// Backdrop size for slots that show one inside a card rather than behind the
/// whole page, where w1280 is far more than the space needs.
const seerrBackdropSmallBase = 'https://image.tmdb.org/t/p/w780';

/// Streaming service logos, which never show bigger than a small tile.
const seerrLogoBase = 'https://image.tmdb.org/t/p/w92';

/// Studio and network logos for the browse tiles, turned white by TMDB so a
/// dark logo still shows on a dark tile.
const seerrTintedLogoBase =
    'https://image.tmdb.org/t/p/w780_filter(duotone,ffffff,bababa)';

/// A Seerr image path as a URL on [base]. A path that is already a URL is
/// kept: on Silo a person's credits are library titles with their own poster.
String seerrImageUrl(String base, String path) =>
    path.startsWith('http') ? path : '$base$path';
