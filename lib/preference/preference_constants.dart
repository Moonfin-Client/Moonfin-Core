import 'package:moonfin_design/moonfin_design.dart' show ThemeRegistry;

enum SubtitleMode {
  flagged,
  always,
  foreign,
  forced,
  none,
}

/// What the server re-encodes audio to when it has no choice. TrueHD isn't an
/// option, since Jellyfin can't repackage it into a streaming container and the
/// track lands silent.
enum AudioFallbackCodec {
  auto,
  aac,
  ac3,
  eac3,
  mp3,
  opus,
  flac,
}

/// How compressed surround audio reaches the output device.
/// - [disabled]: never bitstream, every codec decodes locally.
/// - [auto]: bitstream whatever the platform reports the route can take.
/// - [manual]: bitstream only the codecs the user toggled on.
enum AudioPassthroughMode {
  disabled,
  auto,
  manual,
}

/// How a bitstream reaches the AudioTrack on the Media3 engine, while
/// [AudioPassthroughMode] decides whether a codec may bitstream at all.
/// - [platform]: raw codec encodings, the Android HAL packs the IEC frames.
///   The default.
/// - [iecPacker]: the app packs IEC 61937 itself and plays through an
///   ENCODING_IEC61937 track, bypassing buggy vendor packers. Under this mode
///   an eligible codec either rides the IEC path or decodes locally.
/// - [iecTrueHd]: the app packs only TrueHD, every other codec takes the
///   [platform] path. For devices whose HAL loses Atmos on raw TrueHD but
///   can't play other IEC bitstreams.
enum AudioPassthroughOutput {
  platform('platform'),
  iecPacker('iec'),
  iecTrueHd('iec-truehd');

  const AudioPassthroughOutput(this.wireName);

  /// The token shared with the native Media3 bridge.
  final String wireName;
}

/// Passthrough-controllable base codecs. Variants ride inside the base
/// bitstream: Atmos (JOC) in eac3, DTS:X in dtsHd, Atmos in trueHd.
enum PassthroughCodec {
  ac3('ac3'),
  eac3('eac3'),
  dtsCore('dts'),
  dtsHd('dtshd'),
  trueHd('truehd');

  const PassthroughCodec(this.wireName);

  /// The codec token shared with the native player and mpv synthesis.
  final String wireName;
}

enum PlaybackEnginePreference {
  media3,
  mpv,
}

/// Which player plays video on iPhone and iPad. Native is the player the
/// Apple TV app uses.
enum ApplePlayerUi {
  flutter,
  native,
}

/// When Siri Remote clicks and swipes may seek on Apple TV. The stricter modes
/// bring up hidden controls first, and pausedOnly also needs playback paused.
enum AppleTvClickpadSeekMode {
  always,
  controlsVisible,
  pausedOnly;

  bool allowsSeek({required bool controlsVisible, required bool playing}) =>
      switch (this) {
        always => true,
        AppleTvClickpadSeekMode.controlsVisible => controlsVisible,
        pausedOnly => controlsVisible && !playing,
      };
}

/// Where the play, skip and seek buttons sit on phones, tablets and desktop.
/// TVs always dock them, since the remote walks the bottom row.
enum PlayerTransportPosition {
  onScreen,
  docked,
}

enum DolbyVisionFallbackBehavior {
  ask,
  hdr10Fallback,
  transcode,
}

enum DolbyVisionProfile7DirectPlayBehavior {
  auto,
  enabled,
  disabled,
}

enum ClockBehavior {
  always,
  inMenus,
  never,
}

enum MaxVideoResolution {
  auto(width: 0, height: 0),
  res480p(width: 720, height: 480),
  res720p(width: 1280, height: 720),
  res1080p(width: 1920, height: 1080),
  res2160p(width: 3840, height: 2160);

  const MaxVideoResolution({required this.width, required this.height});
  final int width;
  final int height;
}

enum NavbarPosition {
  top,
  left,
  bottom,
}

/// How the mobile bottom navbar is drawn. Only read while [NavbarPosition.bottom]
/// is in effect, which is phones and tablets only.
enum BottomNavbarStyle {
  dock,
  split,
  strip,
}

/// How the top bar is drawn while [NavbarPosition.top] is in effect.
enum TopNavbarStyle {
  classic,
  tabline,
  atlas,
}

/// How the sidebar is drawn while [NavbarPosition.left] is in effect.
enum SidebarStyle {
  classic,
  reel,
  mosaic,
}

enum NextUpBehavior {
  extended,
  minimal,
  disabled;

  static const nextUpTimerDisabled = 0;
}

enum PosterSize {
  small(portraitHeight: 120, landscapeHeight: 88),
  medium(portraitHeight: 150, landscapeHeight: 110),
  large(portraitHeight: 180, landscapeHeight: 132),
  extraLarge(portraitHeight: 210, landscapeHeight: 154),
  grandparents(portraitHeight: 300, landscapeHeight: 220);

  const PosterSize({required this.portraitHeight, required this.landscapeHeight});
  final int portraitHeight;
  final int landscapeHeight;

  /// Every size but Grandparents, which only the home rows draw.
  static const gridValues = [small, medium, large, extraLarge];

  PosterSize get upToExtraLarge => this == grandparents ? extraLarge : this;
}

enum FavoritesViewStyle {
  home,
  library,
}

enum HomeRowsStyle {
  v1,
  v2,
  carousel;

  /// Carousel rows are Modern rows with a details panel under the cards.
  bool get usesModernCards => this != v1;
}

enum DesktopUiScale {
  small(0.9),
  medium(1.0),
  large(1.15),
  extraLarge(1.3),
  grandparents(1.45),
  greatGrandparents(1.6);

  const DesktopUiScale(this.scaleFactor);
  final double scaleFactor;
}

/// How much finger travel on the Siri Remote touchpad moves focus one item,
/// in normalized pad units where the pad is 2.0 across. A full slow drag moves
/// about two items on low, three on medium and five on high.
enum SiriRemoteSwipeSensitivity {
  low(0.6, 0.9),
  medium(0.45, 0.6),
  high(0.28, 0.36);

  const SiriRemoteSwipeSensitivity(this.firstStepTravel, this.stepTravel);

  final double firstStepTravel;
  final double stepTravel;
}

/// What the Apple TV home screen shows above the Moonfin icon.
enum TopShelfContent {
  /// A carousel of the newest items from the home's Latest rows.
  latestMedia,

  /// The static Moonfin banner from the brand assets, with nothing from the
  /// library on it.
  appBanner,
}

enum RefreshRateSwitchingBehavior {
  disabled,
  scaleOnTv,
  scaleOnDevice,
}

enum AutoHdrSwitchingBehavior {
  disabled,
  whenFullscreen,
  always,
}

/// What a Jellyfin user starts from Watch Parties. Synced as the plain name.
enum WatchPartyServiceChoice { moonbase, syncplay }

/// How phones and tablets are held while a game plays. [auto] follows the
/// device, so the system rotation lock applies.
enum GamePlaybackOrientation {
  landscape,
  portrait,
  auto,
}

/// Where mpv draws video on Windows: its own D3D11 window, or media_kit's
/// texture inside the app.
enum VideoRenderer {
  nativeWindow,
  nativeHdrOnly,
  inApp;

  bool usesNativeWindow({required bool isHdr}) => switch (this) {
    nativeWindow => true,
    nativeHdrOnly => isHdr,
    inApp => false,
  };
}

enum StillWatchingBehavior {
  short_(episodes: 2, hours: 1.0),
  medium(episodes: 3, hours: 1.5),
  long_(episodes: 5, hours: 2.5),
  veryLong(episodes: 8, hours: 4.0),
  disabled(episodes: 0, hours: 0);

  const StillWatchingBehavior({required this.episodes, required this.hours});
  final int episodes;
  final double hours;
}

enum WatchedIndicatorBehavior {
  always,
  hideUnwatched,
  episodesOnly,
  never,
}

enum ZoomMode {
  fit,

  /// Shown as Zoom to Fill. The name stays autoCrop because it's the value
  /// saved and synced to the server.
  autoCrop,
  stretch,
}

/// What a trailing time label next to a progress bar shows.
enum PlaybackTimeDisplay {
  /// Total runtime of the item, e.g. `1:58:33`.
  totalDuration,

  /// Time left until the item ends, e.g. `-1:16:23`.
  timeRemaining,

  /// Wall-clock time the item will finish at, e.g. `Ends at 21:45`.
  endsAt,
}

/// What one of the six configurable slots around the video progress bar shows.
enum PlaybackTimeSlot {
  /// Nothing is rendered and the slot collapses.
  none,

  /// How far into the item playback is, e.g. `42:10`.
  elapsed,

  /// Total runtime of the item, e.g. `1:58:33`.
  totalDuration,

  /// Time left until the item ends, e.g. `-1:16:23`.
  timeRemaining,

  /// Wall-clock time the item will finish at, e.g. `Ends at 21:45`.
  endsAt,

  /// The current time
  time,
}

enum DesktopScrollWheelAction {
  off,
  seek,
  volume,
}

/// Where brightness and volume swipe gesture indicators are placed on the screen.
/// [same] places the indicator on the side being swiped (brightness left, volume right).
/// [inverted] places the indicator on the opposite side (brightness right, volume left).
enum GestureIndicatorPlacement {
  same,
  inverted,
}

/// Glass rendering budget. `auto` picks per-device (real blur on capable
/// hardware, zero-blur sheen on TV boxes/web); `full` forces real blur;
/// `reduced` forces the zero-blur sheen everywhere.
enum GlassQualityMode { auto, full, reduced }

/// How much this device is asked to spend on decoded images and inline video.
/// [DevicePerformanceMode.auto] measures the device, the other two pin it.
enum DevicePerformanceMode { auto, standard, reduced }

/// Which renderer an Android TV box draws with. [RendererMode.auto] lets the
/// app pick Impeller where it runs on Vulkan, [RendererMode.skia] pins Skia.
enum RendererMode { auto, skia }

/// Persisted settled quality of the adaptive glass renderer, mirroring the
/// package's GlassQuality tiers. `unset` means no benchmark has settled yet,
/// so the adaptive scope runs its warm-up pass on next launch. Kept as a
/// Moonfin enum so the preference layer doesn't depend on
/// liquid_glass_widgets.
enum GlassSettledQuality { unset, minimal, standard, premium }

/// Layered on top of whichever theme is active. `subtle` and `vivid` crush
/// chrome toward pure black so OLED pixels switch off, and boost artwork
/// saturation/contrast. `off` leaves every theme exactly as authored.
enum OledMode { off, subtle, vivid }

enum AppTheme {
  /// Follows the active theme's focus border. Carried as `''` on the wire.
  themeDefault(null),
  white(0xFFFFFFFF),
  black(0xFF000000),
  gray(0xFF808080),
  darkBlue(0xFF003366),
  purple(0xFF6A0DAD),
  teal(0xFF008080),
  navy(0xFF000080),
  charcoal(0xFF36454F),
  brown(0xFF8B4513),
  darkRed(0xFF8B0000),
  darkGreen(0xFF006400),
  slate(0xFF708090),
  indigo(0xFF4B0082),
  moonfinCyan(0xFF00A4DC),
  neonPulseMagenta(0xFFFF2E92),
  eightBitGold(0xFFFFCD75);

  const AppTheme(this._colorValue);
  final int? _colorValue;

  int get colorValue =>
      _colorValue ?? ThemeRegistry.active.borders.focusBorder.color.toARGB32();
}

enum VisualThemeId {
  moonfin,
  neonPulse,
  glass,
  eightbitHero,
}

/// Selectable structural style for the media detail screen.
///
/// [classic] is the original centered-stack layout. [modern] is the responsive
/// cinematic layout (landscape two-pane / portrait stack) and is the default.
/// [spotlight] is the hero-first layout: Play plus at most three action
/// buttons with the rest behind an ellipsis menu, and summary cards that open
/// sectioned grid modals. [nouveau] is the full-screen layout, with every
/// section stacked down the page rather than behind tabs or cards.
/// [minimalist] strips the screen back to artwork, one play button and the
/// episodes, and is what Kids Mode always shows. [stage] leads with the poster,
/// with play under it and the details beside it. [premiere] centers the title
/// over a backdrop that fills the screen, with every section down the page
/// under it. [quickLook] opens a drawer over the screen the title was picked
/// on, with Modern a press away for the full page. [frost] floats the title in
/// a glass window over a blurred copy of its art, with tabs under its buttons.
/// [marquee] puts every part of the page behind a tab ringed with bulbs, over
/// the title and a ticket-shaped Play button.
/// Stored per server and user.
enum DetailScreenStyle {
  classic,
  modern,
  spotlight,
  nouveau,
  minimalist,
  stage,
  premiere,
  quickLook,
  frost,
  marquee;
}

/// How an item's original title is shown when it differs from its localized
/// title. Details screens support all four modes; libraries offer [off],
/// [replace], and [parentheses]. Stored per server and user.
enum OriginalTitleDisplay {
  off,
  replace,
  subtitle,
  parentheses;
}

/// Selectable header layout for the library browse screen.
///
/// [classic] is the original centered title with a row of icon buttons and is
/// the default. [modern] puts Home, search and labeled Sort, Group and Show
/// pills in one bar. [docked] moves the controls and the letters into a side
/// panel on TV and desktop and a floating bottom bar on phones. Stored per
/// server and user.
enum LibraryStyle {
  classic,
  modern,
  docked;
}

/// Selectable layout for book and audiobook libraries.
///
/// [classic] is the original shelves under a featured title. [readingRoom]
/// leads with large Continue cards over a few shelves. [bookstore] is the
/// default, a rail or tiles of browse entries over a paged title grid. Stored
/// per server and user.
enum BookLibraryStyle {
  classic,
  readingRoom,
  bookstore;
}

/// Selectable layout for music libraries.
///
/// [classic] is the original rows under a Jump Back In card. [quickAccess]
/// leads with a grid of recent albums and playlists. [immersive] is the
/// default, the album being listened to on a full-width hero over the rest.
/// Stored per server and user.
enum MusicLibraryStyle {
  classic,
  quickAccess,
  immersive;
}

/// Selectable algorithm source for similarity recommendation system. Hybrid
/// leads with the server's picks and tops them up from Moonfin's own.
enum RecommendationSystemSource {
  local,
  server,
  online,
  hybrid;
}

/// Default mobile (portrait phone) view for the Live TV guide: a Now/Next
/// channel card list or the compact time grid.
enum EpgMobileView {
  list,
  grid,
}

enum RatingType {
  tomatoes,
  rtAudience,
  stars,
  imdb,
  tmdb,
  metacritic,
  metacriticUser,
  trakt,
  letterboxd,
  myAnimeList,
  aniList,
  hidden,
}

enum PersonalRatingStyle {
  thumbs,
  stars,
  numeric,
}

enum MediaSegmentAction {
  nothing,
  skip,
  askToSkip,
}

enum MediaSegmentCountdown {
  progressBar,
  timer,
  both,
  none,
}

/// How long the skip intro and outro button stays up before it hides itself.
/// Off is zero, which means no timer runs.
enum MediaSegmentAutoHide {
  s5(5),
  s10(10),
  off(0);

  const MediaSegmentAutoHide(this.seconds);
  final int seconds;
}

/// Banner artwork is authored at 1000x185. Card geometry and image requests
/// both use this so the artwork that comes back matches what gets drawn.
const double kBannerAspectRatio = 1000 / 185;

/// Card height for banner mode. Banner mode hides the poster size control, so
/// it reads this instead of PosterSize.landscapeHeight, which would otherwise
/// keep resizing banners with no way to change them.
const double kBannerCardHeight = 110;

/// [strip] shows a Netflix-style filmstrip spanning the scrub position.
/// [full] temporarily replaces the video with the trickplay image while
/// scrubbing.
enum TrickplayMode {
  disabled,
  single,
  strip,
  full,
}

enum ImageType {
  poster,
  thumb,
  banner,
}

enum UserSelectBehavior {
  disabled,
  lastUser,
  currentUser,
}

/// How long the app has to be away (in the background, or under the
/// screensaver) before coming back opens Who's watching? again.
enum WhosWatchingTimeout {
  off(0),
  m15(15),
  m30(30),
  h1(60),
  h2(120),
  h4(240),
  h8(480);

  const WhosWatchingTimeout(this.minutes);
  final int minutes;
}

enum HomeSectionType {
  mediaBar('mediabar'),
  latestMedia('latestmedia'),
  recentlyReleased('recentlyreleased'),
  libraryTilesSmall('smalllibrarytiles'),
  libraryButtons('librarybuttons'),
  resume('resume'),
  resumeAudio('resumeaudio'),
  resumeBook('resumebook'),
  activeRecordings('activerecordings'),
  nextUp('nextup'),
  playlists('playlists'),
  audioArtists('audioartists'),
  audioAlbums('audioalbums'),
  audioPlaylists('audioplaylists'),
  favoriteMovies('favoritemovies'),
  favoriteSeries('favoriteseries'),
  favoriteEpisodes('favoriteepisodes'),
  favoritePeople('favoritepeople'),
  favoriteArtists('favoriteartists'),
  favoriteMusicVideos('favoritemusicvideos'),
  favoriteAlbums('favoritealbums'),
  favoriteSongs('favoritesongs'),
  collections('collections'),
  genres('genres'),
  studios('studios'),
  liveTv('livetv'),
  onNow('onnow'),
  seerrShortcuts('seerr_shortcuts'),
  seerrRecentRequests('seerr_recent_requests'),
  seerrWatchlist('seerr_watchlist'),
  seerrRecentlyAdded('seerr_recently_added'),
  seerrPopularMovies('seerr_popular_movies'),
  seerrUpcomingMovies('seerr_upcoming_movies'),
  seerrPopularSeries('seerr_popular_series'),
  seerrUpcomingSeries('seerr_upcoming_series'),
  seerrTrending('seerr_trending'),
  seerrMovieGenres('seerr_movie_genres'),
  seerrStudios('seerr_studios'),
  seerrSeriesGenres('seerr_series_genres'),
  seerrNetworks('seerr_networks'),
  imdbTop250Movies('imdb_top_250_movies'),
  imdbTop250TvShows('imdb_top_250_tv_shows'),
  imdbMostPopularMovies('imdb_most_popular_movies'),
  imdbMostPopularTvShows('imdb_most_popular_tv_shows'),
  imdbLowestRatedMovies('imdb_lowest_rated_movies'),
  tmdbPopularMovies('tmdb_popular_movies'),
  tmdbTopRatedMovies('tmdb_top_rated_movies'),
  tmdbNowPlayingMovies('tmdb_now_playing_movies'),
  tmdbUpcomingMovies('tmdb_upcoming_movies'),
  tmdbPopularTv('tmdb_popular_tv'),
  tmdbTopRatedTv('tmdb_top_rated_tv'),
  tmdbAiringTodayTv('tmdb_airing_today_tv'),
  tmdbOnTheAirTv('tmdb_on_the_air_tv'),
  tmdbTrendingMovieDaily('tmdb_trending_movie_daily'),
  tmdbTrendingMovieWeekly('tmdb_trending_movie_weekly'),
  tmdbTrendingTvDaily('tmdb_trending_tv_daily'),
  tmdbTrendingTvWeekly('tmdb_trending_tv_weekly'),
  tmdbTrendingAllWeekly('tmdb_trending_all_weekly'),
  mdblistWatchingNow('mdblist_watching_now'),
  mdblistMostWatchedWeekMovies('mdblist_most_watched_week_movies'),
  mdblistMostWatchedWeekShows('mdblist_most_watched_week_shows'),
  mdblistMostWatchedYearMovies('mdblist_most_watched_year_movies'),
  mdblistMostWatchedYearShows('mdblist_most_watched_year_shows'),
  mdblistAnticipatedMovies('mdblist_anticipated_movies'),
  mdblistAnticipatedShows('mdblist_anticipated_shows'),
  mdblistStreamingChartsMovies('mdblist_streaming_charts_movies'),
  mdblistStreamingChartsShows('mdblist_streaming_charts_shows'),
  justwatchTopMovies('justwatch_top_movies'),
  justwatchTopShows('justwatch_top_shows'),
  tmdbTrendingAllDaily('tmdb_trending_all_daily'),
  tmdbKoreanDramas('tmdb_korean_dramas'),
  tmdbAnime('tmdb_anime'),
  tmdbNewDigitalMovies('tmdb_new_digital_movies'),
  tmdbHiddenGems('tmdb_hidden_gems'),
  tmdbNetflix('tmdb_netflix'),
  tmdbPrimeVideo('tmdb_prime_video'),
  tmdbDisneyPlus('tmdb_disney_plus'),
  tmdbHboMax('tmdb_hbo_max'),
  tmdbAppleTv('tmdb_apple_tv'),
  tmdbParamountPlus('tmdb_paramount_plus'),
  radarrCalendar('radarr_calendar'),
  sonarrCalendar('sonarr_calendar'),
  sinceYouWatched1('sinceyouwatched1'),
  sinceYouWatched2('sinceyouwatched2'),
  sinceYouWatched3('sinceyouwatched3'),
  sinceYouWatched4('sinceyouwatched4'),
  sinceYouWatched5('sinceyouwatched5'),
  rewatch('rewatch'),
  seasonal('seasonal'),
  none('none');

  const HomeSectionType(this.serializedName);
  final String serializedName;

  /// Which Since You Watched row this is, counting from one, or zero for
  /// anything else. Those rows render only up to the configured count, so the
  /// position is what decides whether a row falls inside it.
  int get sinceYouWatchedRow => switch (this) {
    HomeSectionType.sinceYouWatched1 => 1,
    HomeSectionType.sinceYouWatched2 => 2,
    HomeSectionType.sinceYouWatched3 => 3,
    HomeSectionType.sinceYouWatched4 => 4,
    HomeSectionType.sinceYouWatched5 => 5,
    _ => 0,
  };

  static HomeSectionType fromSerialized(String name) {
    if (name == 'watchlist') return HomeSectionType.playlists;
    return HomeSectionType.values.firstWhere(
      (e) => e.serializedName == name,
      orElse: () => HomeSectionType.none,
    );
  }
}

/// The IMDb charts Moonbase serves, each asked for by its own serialized name.
const imdbChartSections = [
  HomeSectionType.imdbTop250Movies,
  HomeSectionType.imdbTop250TvShows,
  HomeSectionType.imdbMostPopularMovies,
  HomeSectionType.imdbMostPopularTvShows,
  HomeSectionType.imdbLowestRatedMovies,
];

/// The TMDB chart behind each TMDB section, as the path Moonbase asks TMDB for.
const tmdbChartPaths = {
  HomeSectionType.tmdbPopularMovies: 'movie/popular',
  HomeSectionType.tmdbTopRatedMovies: 'movie/top_rated',
  HomeSectionType.tmdbNowPlayingMovies: 'movie/now_playing',
  HomeSectionType.tmdbUpcomingMovies: 'movie/upcoming',
  HomeSectionType.tmdbPopularTv: 'tv/popular',
  HomeSectionType.tmdbTopRatedTv: 'tv/top_rated',
  HomeSectionType.tmdbAiringTodayTv: 'tv/airing_today',
  HomeSectionType.tmdbOnTheAirTv: 'tv/on_the_air',
  HomeSectionType.tmdbTrendingMovieDaily: 'trending/movie/day',
  HomeSectionType.tmdbTrendingMovieWeekly: 'trending/movie/week',
  HomeSectionType.tmdbTrendingTvDaily: 'trending/tv/day',
  HomeSectionType.tmdbTrendingTvWeekly: 'trending/tv/week',
  HomeSectionType.tmdbTrendingAllWeekly: 'trending/all/week',
};

/// A Home row Moonbase fills from an outside chart through its custom rows
/// endpoint, asked for by [source], [type] and [params].
class ExternalChart {
  const ExternalChart(
    this.title,
    this.label,
    this.source,
    this.type, {
    this.params = const {},
    this.regional = false,
  });

  final String title;

  /// Where the row comes from, shown under its name in the row picker.
  final String label;
  final String source;
  final String type;
  final Map<String, String> params;

  /// Whether the chart depends on the viewer's country, which goes along as
  /// the `region` param.
  final bool regional;

  /// Whether MDBList fills the row, so it needs an MDBList key rather than a
  /// TMDB one.
  bool get usesMdblist => source == 'mdblist' || source == 'justwatch';

  /// Whether the row needs a Moonbase that announces `discoverChartsSupported`.
  /// MDBList's official lists and plain TMDB charts work on any Moonbase.
  bool get needsDiscoverCharts =>
      source == 'justwatch' || source == 'tmdb_discover';
}

const _mdblistLabel = 'MDBList Lists';
const _tmdbLabel = 'TMDB Lists';

ExternalChart _official(String title, String list, String mediaType) =>
    ExternalChart(
      title,
      _mdblistLabel,
      'mdblist',
      'list',
      params: {'username': 'official', 'listname': list, 'mediatype': mediaType},
    );

ExternalChart _service(String name, String type) => ExternalChart(
  'Popular on $name',
  _tmdbLabel,
  'tmdb_discover',
  type,
  regional: true,
);

/// The outside chart rows, by section.
final externalCharts = <HomeSectionType, ExternalChart>{
  HomeSectionType.mdblistMostWatchedWeekMovies:
      _official('Most Watched Movies This Week', 'most-watched-week', 'movie'),
  HomeSectionType.mdblistMostWatchedWeekShows:
      _official('Most Watched Shows This Week', 'most-watched-week', 'show'),
  HomeSectionType.mdblistMostWatchedYearMovies:
      _official('Most Watched Movies This Year', 'most-watched', 'movie'),
  HomeSectionType.mdblistMostWatchedYearShows:
      _official('Most Watched Shows This Year', 'most-watched', 'show'),
  HomeSectionType.mdblistAnticipatedMovies:
      _official('Most Anticipated Movies', 'anticipated', 'movie'),
  HomeSectionType.mdblistAnticipatedShows:
      _official('Most Anticipated Shows', 'anticipated', 'show'),
  HomeSectionType.mdblistStreamingChartsMovies:
      _official('Streaming Chart Movies', 'streaming-charts', 'movie'),
  HomeSectionType.mdblistStreamingChartsShows:
      _official('Streaming Chart Shows', 'streaming-charts', 'show'),
  HomeSectionType.justwatchTopMovies: const ExternalChart(
    'Top Streaming Movies Today',
    'JustWatch',
    'justwatch',
    'movie',
    regional: true,
  ),
  HomeSectionType.justwatchTopShows: const ExternalChart(
    'Top Streaming Shows Today',
    'JustWatch',
    'justwatch',
    'show',
    regional: true,
  ),
  HomeSectionType.tmdbTrendingAllDaily: const ExternalChart(
    'Trending All (Daily)',
    _tmdbLabel,
    'tmdb_chart',
    'trending/all/day',
  ),
  HomeSectionType.tmdbKoreanDramas: const ExternalChart(
    'Korean Dramas',
    _tmdbLabel,
    'tmdb_discover',
    'korean_dramas',
  ),
  HomeSectionType.tmdbAnime: const ExternalChart(
    'Popular Anime',
    _tmdbLabel,
    'tmdb_discover',
    'anime',
  ),
  HomeSectionType.tmdbNewDigitalMovies: const ExternalChart(
    'New Digital Releases',
    _tmdbLabel,
    'tmdb_discover',
    'new_digital_movies',
    regional: true,
  ),
  HomeSectionType.tmdbHiddenGems: const ExternalChart(
    'Hidden Gems',
    _tmdbLabel,
    'tmdb_discover',
    'hidden_gems',
  ),
  HomeSectionType.tmdbNetflix: _service('Netflix', 'provider_netflix'),
  HomeSectionType.tmdbPrimeVideo: _service('Prime Video', 'provider_prime_video'),
  HomeSectionType.tmdbDisneyPlus: _service('Disney+', 'provider_disney_plus'),
  HomeSectionType.tmdbHboMax: _service('HBO Max', 'provider_hbo_max'),
  HomeSectionType.tmdbAppleTv: _service('Apple TV', 'provider_apple_tv'),
  HomeSectionType.tmdbParamountPlus: _service('Paramount+', 'provider_paramount_plus'),
};

/// Every sort ends on SortName so items the server ranks equally keep a stable
/// order between pages, which a bare key leaves to whatever the database
/// returns.
enum LibrarySortBy {
  playlistOrder('SortName', 'Playlist Order', usesDedicatedEndpoint: true),
  name('SortName', 'Name'),
  dateAdded('DateCreated,SortName', 'Date Added'),
  dateEpisodeAdded('DateLastContentAdded,SortName', 'Date Episode Added'),
  premiereDate('PremiereDate,SortName', 'Premiere Date'),
  rating('OfficialRating,SortName', 'Rating'),
  runtime('Runtime,SortName', 'Runtime'),
  random('Random', 'Random'),
  criticRating('CriticRating,SortName', 'Critic Rating'),
  communityRating('CommunityRating,SortName', 'Community Rating'),

  /// Served by the Moonfin plugin rather than the Items API, since neither
  /// server sorts on the user's own rating. The api value is the fallback for
  /// consumers without the dedicated path.
  myRating('SortName', 'My Rating', usesDedicatedEndpoint: true),
  datePlayed('DatePlayed,SortName', 'Last Played'),
  playCount('PlayCount,SortName', 'Play Count'),
  albumArtist('AlbumArtist,Album,SortName', 'Album Artist'),
  album('Album,SortName', 'Album'),
  artist('Artist,Album,SortName', 'Artist'),
  trackNumber('IndexNumber,SortName', 'Number'),
  genre('Genre,SortName', 'Genre'),
  foldersFirst('IsFolder,SortName', 'Folders First');

  const LibrarySortBy(
    this.apiValue,
    this.displayName, {
    this.usesDedicatedEndpoint = false,
  });

  /// Always a value the Items API accepts, so any caller can pass it through.
  final String apiValue;
  final String displayName;

  /// Whether the row this option belongs to reads from its own endpoint rather
  /// than sorting through the Items API. Rows that know about the endpoint act
  /// on this, and everything else falls back to [apiValue].
  final bool usesDedicatedEndpoint;

  /// The options a row can offer when it only ever sorts through the Items API.
  static List<LibrarySortBy> get itemsApiValues =>
      values.where((v) => !v.usesDedicatedEndpoint).toList();

  /// What a library offers, since a sort is only worth showing when the items
  /// carry the field it reads. Album and track ordering belong to music,
  /// episode dates to series, and folders to the libraries that show them.
  static List<LibrarySortBy> optionsFor({
    bool isSongsBrowse = false,
    bool isMusicBrowse = false,
    bool isSeriesLibrary = false,
    bool isBookLibrary = false,
    bool isFolderyLibrary = false,
    bool isMovieOrSeriesLibrary = false,
    bool supportsMyRating = false,
  }) {
    if (isFolderyLibrary) {
      return const [
        name,
        dateAdded,
        premiereDate,
        rating,
        datePlayed,
        playCount,
        criticRating,
        communityRating,
        runtime,
        random,
        foldersFirst,
      ];
    }

    if (isSongsBrowse) {
      return const [
        name,
        dateAdded,
        albumArtist,
        album,
        artist,
        trackNumber,
        premiereDate,
        datePlayed,
        playCount,
        runtime,
        random,
      ];
    }

    return [
      if (supportsMyRating) myRating,
      name,
      dateAdded,
      if (isSeriesLibrary) dateEpisodeAdded,
      premiereDate,
      // Group By covers parental rating better than a sort does, so the
      // libraries offering it drop the duplicate.
      if (!isMovieOrSeriesLibrary && !isMusicBrowse) rating,
      datePlayed,
      if (!isMusicBrowse) playCount,
      if (isBookLibrary) trackNumber,
      if (!isMusicBrowse) criticRating,
      if (!isMusicBrowse) communityRating,
      if (isMusicBrowse) albumArtist,
      if (isMusicBrowse) album,
      if (isMusicBrowse) genre,
      runtime,
      random,
    ];
  }
}

enum LibraryGroupBy {
  none,
  genres,
  parentalRatings,
  decade,
  studio,
}

enum ChannelSortBy {
  number('Channel Number'),
  name('Name'),
  favoritesFirst('Favorites First');

  const ChannelSortBy(this.displayName);
  final String displayName;
}

enum GenresRowItemFilter {
  movies(['Movie'], 'Movies'),
  series(['Series'], 'Series'),
  both(['Movie', 'Series'], 'Both');

  const GenresRowItemFilter(this.includeItemTypes, this.displayName);
  final List<String> includeItemTypes;
  final String displayName;
}

enum SortDirection {
  ascending('Ascending'),
  descending('Descending');

  const SortDirection(this.apiValue);

  final String apiValue;
}

/// How a poster shows its Seerr status: [badge] is Seerr's own dot in a corner
/// and [banner] runs the status across the top. Stored per server and user.
enum SeerrBadgeStyle { badge, banner }

enum ExternalRowSortBy {
  none('Default (List Order)'),
  name('Name'),
  releaseDate('Release Date'),
  rating('Rating'),
  popularity('Popularity'),
  shuffle('Shuffle');

  const ExternalRowSortBy(this.displayName);

  final String displayName;
}

enum PlayedStatusFilter {
  all,
  watched,
  unwatched,
  inProgress,
}

/// Filters a library on the viewer's own like or dislike, which both server
/// types expose as the Likes and Dislikes item filters.
enum LikedStatusFilter {
  all,
  liked,
  disliked,
}

enum SeriesStatusFilter {
  all,
  continuing,
  ended,
  unreleased,
}

/// Extras an item can carry, each its own flag on the items query rather than
/// a value in the shared Filters list.
enum LibraryFeatureFilter {
  subtitles,
  trailer,
  extras,
  themeSong,
  themeVideo,
}

/// Picture qualities, which the servers answer with a plain flag each. SD is
/// the same flag as HD asked the other way round, so the two cancel out and
/// selecting both is the same as selecting neither.
enum LibraryVideoQualityFilter {
  sd,
  hd,
  uhd,
  threeD,
}

/// What the file was ripped from, passed through as the server's VideoType.
enum LibraryVideoSourceFilter {
  dvd('Dvd', 'DVD'),
  bluray('BluRay', 'Blu-ray'),
  iso('Iso', 'ISO');

  const LibraryVideoSourceFilter(this.apiValue, this.displayName);

  final String apiValue;
  final String displayName;
}

enum LibraryScrollDirection {
  vertical,
  horizontal,
}

enum FavoriteTypeFilter {
  all,
  movie,
  series,
  episode,
  person,
  musicVideo,
  musicAlbum,
  musicArtist,
  audio,
  collection,
  watchlist;

  String get displayName => switch (this) {
    all => 'All',
    movie => 'Movies',
    series => 'Series',
    episode => 'Episodes',
    person => 'People',
    musicVideo => 'Music Videos',
    musicAlbum => 'Albums',
    musicArtist => 'Artists',
    audio => 'Songs',
    collection => 'Collections',
    watchlist => 'Watchlist',
  };

  List<String>? get itemTypes => switch (this) {
    all => null,
    movie => ['Movie'],
    series => ['Series'],
    episode => ['Episode'],
    person => ['Person'],
    musicVideo => ['MusicVideo'],
    musicAlbum => ['MusicAlbum'],
    musicArtist => ['MusicArtist'],
    audio => ['Audio'],
    collection => ['BoxSet'],
    watchlist => null,
  };

  static FavoriteTypeFilter fromRowId(String id) {
    return switch (id) {
      'favorites_movies' => FavoriteTypeFilter.movie,
      'favorites_series' => FavoriteTypeFilter.series,
      'favorites_episodes' => FavoriteTypeFilter.episode,
      'favorites_people' => FavoriteTypeFilter.person,
      'favorites_artists' => FavoriteTypeFilter.musicArtist,
      'favorites_musicvideos' => FavoriteTypeFilter.musicVideo,
      'favorites_albums' => FavoriteTypeFilter.musicAlbum,
      'favorites_songs' => FavoriteTypeFilter.audio,
      'favorites_collections' => FavoriteTypeFilter.collection,
      _ => FavoriteTypeFilter.all,
    };
  }
}

enum SeerrFetchLimit {
  small(25),
  medium(50),
  large(75);

  const SeerrFetchLimit(this.limit);
  final int limit;
}

enum SeerrRowType {
  shortcuts('shortcuts'),
  recentRequests('recent_requests'),
  yourWatchlist('watchlist'),
  recentlyAdded('recently_added'),
  trending('trending'),
  popularMovies('popular_movies'),
  movieGenres('movie_genres'),
  upcomingMovies('upcoming_movies'),
  studios('studios'),
  popularSeries('popular_series'),
  seriesGenres('series_genres'),
  upcomingSeries('upcoming_series'),
  networks('networks');

  const SeerrRowType(this.serializedName);
  final String serializedName;

  static SeerrRowType fromSerialized(String name) =>
      SeerrRowType.values.firstWhere(
        (e) => e.serializedName == name,
        orElse: () => SeerrRowType.trending,
      );
}

extension SeerrRowTypeHomeSection on SeerrRowType {
  HomeSectionType get homeSectionType => switch (this) {
        SeerrRowType.shortcuts => HomeSectionType.seerrShortcuts,
        SeerrRowType.recentRequests => HomeSectionType.seerrRecentRequests,
        SeerrRowType.yourWatchlist => HomeSectionType.seerrWatchlist,
        SeerrRowType.recentlyAdded => HomeSectionType.seerrRecentlyAdded,
        SeerrRowType.trending => HomeSectionType.seerrTrending,
        SeerrRowType.popularMovies => HomeSectionType.seerrPopularMovies,
        SeerrRowType.movieGenres => HomeSectionType.seerrMovieGenres,
        SeerrRowType.upcomingMovies => HomeSectionType.seerrUpcomingMovies,
        SeerrRowType.studios => HomeSectionType.seerrStudios,
        SeerrRowType.popularSeries => HomeSectionType.seerrPopularSeries,
        SeerrRowType.seriesGenres => HomeSectionType.seerrSeriesGenres,
        SeerrRowType.upcomingSeries => HomeSectionType.seerrUpcomingSeries,
        SeerrRowType.networks => HomeSectionType.seerrNetworks,
      };
}

extension HomeSectionTypeSeerrRow on HomeSectionType {
  SeerrRowType? get seerrRowType => switch (this) {
        HomeSectionType.seerrShortcuts => SeerrRowType.shortcuts,
        HomeSectionType.seerrRecentRequests => SeerrRowType.recentRequests,
        HomeSectionType.seerrWatchlist => SeerrRowType.yourWatchlist,
        HomeSectionType.seerrRecentlyAdded => SeerrRowType.recentlyAdded,
        HomeSectionType.seerrTrending => SeerrRowType.trending,
        HomeSectionType.seerrPopularMovies => SeerrRowType.popularMovies,
        HomeSectionType.seerrMovieGenres => SeerrRowType.movieGenres,
        HomeSectionType.seerrUpcomingMovies => SeerrRowType.upcomingMovies,
        HomeSectionType.seerrStudios => SeerrRowType.studios,
        HomeSectionType.seerrPopularSeries => SeerrRowType.popularSeries,
        HomeSectionType.seerrSeriesGenres => SeerrRowType.seriesGenres,
        HomeSectionType.seerrUpcomingSeries => SeerrRowType.upcomingSeries,
        HomeSectionType.seerrNetworks => SeerrRowType.networks,
        _ => null,
      };
}

enum ScreensaverMode { library, logo }

enum ScreensaverBackdrop {
  library,
  black,
  moonfin,
  calm,
  neonPulse,
  aurora,
}

enum ScreensaverPosition {
  topLeft,
  topCenter,
  topRight,
  middleLeft,
  middle,
  middleRight,
  bottomLeft,
  bottomCenter,
  bottomRight,
}

enum ScreensaverSize {
  thumbnail,
  small,
  medium,
  large,
}

enum ScreensaverComponent {
  none,
  moonfinLogo,
  clock,
  runner,
}

enum ScreensaverMovement {
  staticCorner,
  slow,
  moderate,
  fast,
  ultra,
}

extension ScreensaverMovementX on ScreensaverMovement {
  bool get isBouncing => this != ScreensaverMovement.staticCorner;

  double get speedMultiplier => switch (this) {
        ScreensaverMovement.staticCorner => 0.0,
        ScreensaverMovement.slow => 0.45,
        ScreensaverMovement.moderate => 0.70,
        ScreensaverMovement.fast => 1.0,
        ScreensaverMovement.ultra => 1.60,
      };

  LoadingAnimationSpeed get loadingSpeed => switch (this) {
        ScreensaverMovement.staticCorner => LoadingAnimationSpeed.fast,
        ScreensaverMovement.slow => LoadingAnimationSpeed.slow,
        ScreensaverMovement.moderate => LoadingAnimationSpeed.moderate,
        ScreensaverMovement.fast => LoadingAnimationSpeed.fast,
        ScreensaverMovement.ultra => LoadingAnimationSpeed.ultra,
      };
}

enum ScreensaverClockMode { off, staticCorner, bouncing }

enum ScreensaverTimeout {
  m1(1),
  m2(2),
  m3(3),
  m5(5),
  m10(10),
  m15(15),
  m30(30);

  const ScreensaverTimeout(this.minutes);
  final int minutes;
}

enum SinceYouWatchedSource {
  local,
  server,
  online,
}

enum SinceYouWatchedSourceType {
  movies,
  shows,
  both,
}

enum SinceYouWatchedSourceItem {
  recentlyWatched,
  favorites,
  random,
}

enum SinceYouWatchedNumRows {
  one(1),
  two(2),
  three(3),
  four(4),
  five(5);

  const SinceYouWatchedNumRows(this.value);
  final int value;

  String get displayName => value.toString();
}

enum RewatchSortBy {
  recentlyWatched,
  random;

  String get displayName => this == recentlyWatched ? 'Recently Watched' : 'Random';
}

/// Which record dates a show in the recently released row of a TV library. A
/// series carries its first episode's date, so a long running show stops
/// surfacing. The row shows series cards whichever of these is picked.
enum RecentlyReleasedSeriesType { series, season, episode }

/// What single-clicking on a Continue Watching or Next Up home card does.
enum ContinueWatchingDefaultAction { details, play }

/// When a home row card shows its MOVIE or SERIES label. Only external rows
/// carry a media type, so the rest are unaffected either way.
enum MediaTypeBadgeBehavior { always, mixedRowsOnly, never }

enum LoadingAnimationImage {
  none,
  moonfinLogo,
  spinner,
  runner,
  moonPhases,
  moonfinPhases,
  neonfinPhases,
}

enum LoadingAnimationSize {
  thumbnail,
  small,
  medium,
  large,
}

enum LoadingAnimationPosition {
  topLeft,
  topCenter,
  topRight,
  middleLeft,
  middle,
  middleRight,
  bottomLeft,
  bottomCenter,
  bottomRight,
  bouncing,
}

enum LoadingAnimationSpeed {
  slow,
  moderate,
  fast,
  ultra,
}

enum PageTransitionSpeed {
  slow(Duration(milliseconds: 450)),
  medium(Duration(milliseconds: 300)),
  fast(Duration(milliseconds: 150)),
  off(Duration.zero);

  const PageTransitionSpeed(this.duration);
  final Duration duration;
}

enum NavigationAnimationSpeed {
  extraSlow(Duration(milliseconds: 400)),
  slow(Duration(milliseconds: 250)),
  medium(Duration(milliseconds: 150)),
  fast(Duration(milliseconds: 80));

  const NavigationAnimationSpeed(this.duration);
  final Duration duration;
}

enum ModernCardTransitionSpeed {
  extraSlow(Duration(milliseconds: 450)),
  slow(Duration(milliseconds: 300)),
  medium(Duration(milliseconds: 180)),
  fast(Duration(milliseconds: 90)),
  off(Duration.zero);

  const ModernCardTransitionSpeed(this.duration);
  final Duration duration;
}

/// What the Calendar button opens. The month grid sits behind both styles.
enum CalendarStyle { agenda, countdown }

enum CalendarWeekStart { locale, sunday, monday }

/// [myShows] keeps episodes of series the user favorited or has watched.
enum CalendarScope { everything, myShows }

enum CalendarColorBy { type, status }

enum CalendarImageType { poster, thumb }

enum CalendarSelectAction { details, play }

enum DateFormatSetting {
  system,
  monthDay,
  dayMonth,
}
