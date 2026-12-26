// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Moonfin';

  @override
  String get animeMarkerFiller => 'Filler';

  @override
  String get animeMarkerMixed => 'Mixed';

  @override
  String get animeMarkerAnimeCanon => 'Anime Canon';

  @override
  String get animeMarkerMangaCanon => 'Manga Canon';

  @override
  String get animeMarkerSubbed => 'Subbed';

  @override
  String get animeMarkerDubbed => 'Dubbed';

  @override
  String get animeMarkerSubbedAndDubbed => 'Subbed/Dubbed';

  @override
  String get animeMarkerSubbedShort => 'Sub';

  @override
  String get animeMarkerDubbedShort => 'Dub';

  @override
  String get animeMarkerSubbedAndDubbedShort => 'Sub/Dub';

  @override
  String get animeMarkerPending => 'Pending';

  @override
  String get animeMarkerRecap => 'Recap';

  @override
  String get interfaceLanguage => 'Interface Language';

  @override
  String get systemLanguageDefault => 'System Default';

  @override
  String get signIn => 'Sign In';

  @override
  String get signingIn => 'Signing in...';

  @override
  String get empty => 'Empty';

  @override
  String connectingToServer(String serverName) {
    return 'Connecting to $serverName';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'Password';

  @override
  String get username => 'Username';

  @override
  String get email => 'Email';

  @override
  String get quickConnectInstruction =>
      'Enter this code on your server\'s web dashboard:';

  @override
  String get quickConnectScanHint =>
      'Or scan this with a phone that\'s signed in to your server';

  @override
  String get quickConnectTapOrScanHint =>
      'Tap to approve in your browser, or scan this with another device';

  @override
  String get timesUpTitle => 'Time\'s up';

  @override
  String get timesUpMessage => 'This account isn\'t available right now.';

  @override
  String timesUpMessageNamed(String name) {
    return '$name\'s account isn\'t available right now.';
  }

  @override
  String timesUpBackIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Back in $minutes minutes',
      one: 'Back in 1 minute',
    );
    return '$_temp0';
  }

  @override
  String timesUpResumesToday(String time) {
    return 'You can use it again today at $time.';
  }

  @override
  String timesUpResumesTomorrow(String time) {
    return 'You can use it again tomorrow at $time.';
  }

  @override
  String timesUpResumesOn(String day, String time) {
    return 'You can use it again on $day at $time.';
  }

  @override
  String get waitingForAuthorization => 'Waiting for authorization...';

  @override
  String get back => 'Back';

  @override
  String get serverUnavailable => 'Server is unavailable';

  @override
  String get loginFailed => 'Login failed';

  @override
  String get loginForbidden =>
      'This account can\'t sign in right now. It may be outside its allowed hours, locked or disabled. Try again later or ask an administrator.';

  @override
  String quickConnectUnavailable(String detail) {
    return 'QuickConnect unavailable: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'QuickConnect unavailable ($status): $detail';
  }

  @override
  String get whosWatching => 'Who\'s watching?';

  @override
  String get signedInOnThisDevice => 'Signed in on this device';

  @override
  String get pinRequired => 'PIN required';

  @override
  String get passwordRequired => 'Password required';

  @override
  String continueAsUser(String name) {
    return 'Continue as $name';
  }

  @override
  String switchToUser(String name) {
    return 'Switch to $name';
  }

  @override
  String signedInAsOnServer(String user, String server) {
    return 'Signed in as $user on $server';
  }

  @override
  String get accountActive => 'Active';

  @override
  String get profilePictureChange => 'Change picture';

  @override
  String get profilePictureRemove => 'Remove picture';

  @override
  String get profilePictureEditHint => 'Change profile picture';

  @override
  String profilePictureUnsupported(String server) {
    return 'This image can\'t be used as a profile picture on $server';
  }

  @override
  String get profilePictureFailed => 'Couldn\'t update the profile picture';

  @override
  String get avatarPickerTitle => 'Choose an avatar';

  @override
  String get avatarPickerSubtitle =>
      'This becomes your profile picture on this server.';

  @override
  String get avatarPickerPeople => 'People';

  @override
  String get avatarPickerAnimals => 'Animals';

  @override
  String get avatarPickerUse => 'Use this avatar';

  @override
  String get avatarPickerUpdated => 'Profile picture updated';

  @override
  String get avatarPickerUploadPhoto => 'Upload a photo';

  @override
  String get avatarPickerNow => 'Now';

  @override
  String get avatarPickerNew => 'New';

  @override
  String get avatarPickerYourPicture => 'Your picture now';

  @override
  String get avatarPickerKeepCurrent => 'Keep your current picture';

  @override
  String get addUser => 'Add User';

  @override
  String get selectServer => 'Select Server';

  @override
  String appVersionFooter(String version) {
    return 'Moonfin version $version';
  }

  @override
  String get savedServers => 'Saved Servers';

  @override
  String get discoveredServers => 'Discovered Servers';

  @override
  String get noneFound => 'None found';

  @override
  String get unableToConnectToServer => 'Unable to connect to server';

  @override
  String get addServer => 'Add Server';

  @override
  String get embyConnect => 'Emby Connect';

  @override
  String get removeServer => 'Remove Server';

  @override
  String removeServerConfirmation(String serverName) {
    return 'Remove \"$serverName\" from your servers?';
  }

  @override
  String get cancel => 'Cancel';

  @override
  String get remove => 'Remove';

  @override
  String get connectToServer => 'Connect to Server';

  @override
  String get serverAddress => 'Server Address';

  @override
  String get serverAddressHint => 'https://your-server.example.com';

  @override
  String get connect => 'Connect';

  @override
  String get secureStorageUnavailable => 'Secure Storage Unavailable';

  @override
  String get secureStorageUnavailableMessage =>
      'Moonfin could not access your system keyring. Login can continue, but secure token storage may be unavailable until the keyring is unlocked.';

  @override
  String get ok => 'OK';

  @override
  String get settingsAppearanceTheme => 'App Theme';

  @override
  String get detailScreenStyle => 'Details Screen Style';

  @override
  String get detailScreenStyleSubtitle =>
      'How a movie or show looks when you open it.';

  @override
  String detailScreenStyleTreeDescription(String themeName) {
    return 'Used for music, books and playlists while $themeName\'s layout is on';
  }

  @override
  String get detailScreenStyleMoonfin => 'Classic';

  @override
  String get detailScreenStyleModern => 'Modern';

  @override
  String get detailScreenStyleSpotlight => 'Spotlight';

  @override
  String get spotlightMoreActions => 'More Actions';

  @override
  String get spotlightCastCrewStudios => 'Cast, Crew, and Studios';

  @override
  String get spotlightChaptersExtras => 'Chapters and Extras';

  @override
  String get spotlightFileDetails => 'File Details';

  @override
  String get spotlightSimilarRecommendations => 'Similar and Recommendations';

  @override
  String get spotlightSeasonsEpisodes => 'Seasons and Episodes';

  @override
  String get spotlightMoreEpisodes => 'More Episodes';

  @override
  String get spotlightFilmography => 'Filmography';

  @override
  String get spotlightCollectionsCard => 'Collections';

  @override
  String get spotlightPlaylistOrder => 'Playlist Order';

  @override
  String get spotlightMoviesAndShows => 'Movies & Shows';

  @override
  String get spotlightSimilarSeerr => 'Similar (Seerr)';

  @override
  String get spotlightRecommendationsSeerr => 'Recommendations (Seerr)';

  @override
  String spotlightPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count people',
      one: '1 person',
    );
    return '$_temp0';
  }

  @override
  String spotlightFactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count facts',
      one: '1 fact',
    );
    return '$_temp0';
  }

  @override
  String spotlightTagsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tags',
      one: '1 tag',
    );
    return '$_temp0';
  }

  @override
  String spotlightStudiosCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count studios',
      one: '1 studio',
    );
    return '$_temp0';
  }

  @override
  String spotlightChaptersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count chapters',
      one: '1 chapter',
    );
    return '$_temp0';
  }

  @override
  String spotlightExtrasCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count extras',
      one: '1 extra',
    );
    return '$_temp0';
  }

  @override
  String spotlightSeasonsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count seasons',
      one: '1 season',
    );
    return '$_temp0';
  }

  @override
  String spotlightEpisodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count episodes',
      one: '1 episode',
    );
    return '$_temp0';
  }

  @override
  String spotlightMoviesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count movies',
      one: '1 movie',
    );
    return '$_temp0';
  }

  @override
  String spotlightShowsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count shows',
      one: '1 show',
    );
    return '$_temp0';
  }

  @override
  String spotlightTracksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tracks',
      one: '1 track',
    );
    return '$_temp0';
  }

  @override
  String spotlightItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String spotlightAlbumsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count albums',
      one: '1 album',
    );
    return '$_temp0';
  }

  @override
  String spotlightCollectionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count collections',
      one: '1 collection',
    );
    return '$_temp0';
  }

  @override
  String spotlightTitlesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count titles',
      one: '1 title',
    );
    return '$_temp0';
  }

  @override
  String get detailScreenStyleNouveau => 'Nouveau';

  @override
  String get detailScreenStyleMinimalist => 'Minimalist';

  @override
  String get detailScreenStyleStage => 'Stage';

  @override
  String get detailScreenStylePremiere => 'Premiere';

  @override
  String get detailScreenStyleQuickLook => 'Quick Look';

  @override
  String get detailScreenStyleFrost => 'Frost';

  @override
  String get detailScreenStyleMarquee => 'Marquee';

  @override
  String get quickLookOpenFullPage => 'Open full page';

  @override
  String get quickLookBackToClose => 'Back to close';

  @override
  String quickLookSeasonPlayed(int played, int total) {
    return '$played of $total';
  }

  @override
  String get expandedTabs => 'Expanded Tabs';

  @override
  String get expandedTabsSubtitle =>
      'Automatically show tab content while browsing tabs. Turn off to open and close each tab manually.';

  @override
  String get showTechnicalDetails => 'Show Technical Details';

  @override
  String get showTechnicalDetailsSubtitle =>
      'Show codec, resolution, and stream information in banner summary';

  @override
  String get detailShowFullDate => 'Show Full Date';

  @override
  String get detailShowFullDateSubtitle =>
      'Show the full release or air date instead of only the year on details pages';

  @override
  String get recommendationSystem => 'Recommendation System';

  @override
  String get recommendationSystemSubtitle =>
      'Use the Moonfin Recommends local-library algorithm, Server Recommends from your media server, or the online TMDb\'s Similarity Metrics. Note: Online recommendations require Seerr integration.';

  @override
  String get recommendationSystemMoonfin => 'Moonfin Recommends';

  @override
  String get recommendationSystemJellyfin => 'Server Recommends';

  @override
  String get recommendationSystemTmdb => 'TMDb Similarity';

  @override
  String get recommendationSystemHybrid => 'Hybrid';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'Apply Rating Limit to Recommendations';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'Limit Moonfin Recommends suggestions by parental rating of target media';

  @override
  String get interfaceStyle => 'Interface Style';

  @override
  String get interfaceStyleSubtitle =>
      'Automatic matches your device. Choose Apple or Material to force a look.';

  @override
  String get appIcon => 'App Icon';

  @override
  String get appIconClassic => 'Classic';

  @override
  String get appIconDeepSea => 'Deep Sea';

  @override
  String get appIconPearl => 'Pearl';

  @override
  String get appIconAurora => 'Aurora';

  @override
  String get appIconDusk => 'Dusk';

  @override
  String get appIconEmber => 'Ember';

  @override
  String get appIconLagoon => 'Lagoon';

  @override
  String get appIconGilded => 'Gilded';

  @override
  String get appIconNeon => 'Neon';

  @override
  String get appIconGraphite => 'Graphite';

  @override
  String get appIconBlossom => 'Blossom';

  @override
  String get appIconStarlight => 'Starlight';

  @override
  String get appIconAndroidCloses =>
      'Moonfin will close to change its icon. Open it again from the new icon.';

  @override
  String get interfaceStyleAutomatic => 'Automatic';

  @override
  String get interfaceStyleApple => 'Apple';

  @override
  String get interfaceStyleMaterial => 'Material';

  @override
  String get interfaceLayout => 'Interface Layout';

  @override
  String get interfaceLayoutSubtitle =>
      'Override the detected layout when this device is read wrong. Restart Moonfin for changes to take effect.';

  @override
  String get interfaceLayoutAutomatic => 'Automatic';

  @override
  String get interfaceLayoutTv => 'TV';

  @override
  String get interfaceLayoutDesktop => 'Desktop';

  @override
  String get interfaceLayoutPhone => 'Phone';

  @override
  String get glassQuality => 'Glass Quality';

  @override
  String get oledMode => 'OLED Mode';

  @override
  String get oledModeSubtitle =>
      'Deepen blacks and enrich artwork. Best on OLED displays.';

  @override
  String get oledModeSubtle => 'Subtle';

  @override
  String get oledModeVivid => 'Vivid';

  @override
  String get glassQualitySubtitle =>
      'Auto picks the best glass effect for this device. Full forces real blur; Reduced uses a lightweight glass that saves GPU power.';

  @override
  String get glassQualityAuto => 'Auto';

  @override
  String get glassQualityFull => 'Full';

  @override
  String get glassQualityReduced => 'Reduced';

  @override
  String get performanceMode => 'Performance';

  @override
  String get performanceModeSubtitle =>
      'Auto measures this device and holds back on the ones short on memory, which keeps fewer images in memory and leaves trailers as still images. Takes full effect on the next launch.';

  @override
  String get performanceModeAuto => 'Auto';

  @override
  String get performanceModeStandard => 'Standard';

  @override
  String get performanceModeReduced => 'Reduced';

  @override
  String get rendererMode => 'Renderer';

  @override
  String get rendererModeSubtitle =>
      'Auto uses Impeller on boxes whose graphics run it smoothly and Skia everywhere else. Pick Skia if animations or video look wrong. Takes effect on the next launch.';

  @override
  String get rendererModeAuto => 'Auto';

  @override
  String get rendererModeSkia => 'Skia';

  @override
  String get trailerPreviewHeldBack =>
      'Off because Performance is set to Reduced for this device';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'Apply a fully custom theme and switch between an Apple or Material inspired user interface.';

  @override
  String get customThemeTitle => 'Custom Theme';

  @override
  String get customThemeSubtitle =>
      'Custom themes alter visual elements across Moonfin. Choose one of these options to suit your style.';

  @override
  String get keyboardStyle => 'Keyboard Style';

  @override
  String get keyboardStyleDescription =>
      'Native uses your TV\'s own keyboard. Classic is the original Moonfin keyboard. Glass is a frosted panel with larger keys. Docked fills the bottom of the screen and shows what you type above the keys.';

  @override
  String get keyboardStyleNative => 'Native';

  @override
  String get keyboardStyleClassic => 'Classic';

  @override
  String get keyboardStyleGlass => 'Glass';

  @override
  String get keyboardStyleDocked => 'Docked';

  @override
  String get keyboardSpace => 'space';

  @override
  String get keyboardHoldForAccents => 'hold for accents';

  @override
  String get keyboardClose => 'close';

  @override
  String get controller => 'Controller';

  @override
  String get gamepadNavigation => 'Gamepad Navigation';

  @override
  String get gamepadNavigationDescription =>
      'Let a connected game controller move focus and select items';

  @override
  String get themeMoonfin => 'Moonfin';

  @override
  String get themeMoonfinSubtitle => 'The original clean Moonfin default.';

  @override
  String get themeNeonPulse => 'Neon Pulse';

  @override
  String get themeNeonPulseSubtitle =>
      'Synthwave styling with magenta glow, cyan text, and stronger chrome contrast';

  @override
  String get themeGlass => 'Glass';

  @override
  String get themeGlassSubtitle =>
      'Liquid-glass styling with a drifting gradient backdrop, frosted surfaces, and Apple-blue accent';

  @override
  String get theme8BitHero => '8-bit Hero';

  @override
  String get theme8BitHeroSubtitle =>
      'Retro pixel-art styling with a chunky palette, blocky borders, hard drop-shadows, and a pixel font';

  @override
  String get embyConnectSignInSubtitle =>
      'Sign in with your Emby Connect account';

  @override
  String get emailOrUsername => 'Email or Username';

  @override
  String get selectAServer => 'Select a Server';

  @override
  String get tryAgain => 'Try Again';

  @override
  String get noLinkedServers =>
      'No servers linked to this Emby Connect account';

  @override
  String get invalidEmbyConnectCredentials =>
      'Invalid Emby Connect credentials';

  @override
  String get invalidEmbyConnectLogin =>
      'Invalid Emby Connect username or password';

  @override
  String get embyConnectExchangeNotSupported =>
      'Server does not support Emby Connect exchange';

  @override
  String get embyConnectNetworkError =>
      'Network error while contacting Emby Connect or the selected server';

  @override
  String get signInWithPlex => 'Sign in with Plex';

  @override
  String get plexLinkInstructions =>
      'Go to plex.tv/link on any device and enter this code';

  @override
  String get plexOpenLink => 'Open plex.tv/link';

  @override
  String get plexWaitingForApproval => 'Waiting for you to approve the code...';

  @override
  String get plexSignInWithPassword => 'Sign in with a password';

  @override
  String get plexVerificationCode => 'Verification code';

  @override
  String get plexNoServers => 'No Plex servers found on this account';

  @override
  String get loadingLinkedServers => 'Loading linked servers...';

  @override
  String get connectingToServerEllipsis => 'Connecting to server...';

  @override
  String get noReachableAddress => 'No reachable address provided';

  @override
  String get invalidServerExchangeResponse =>
      'Invalid response from server exchange endpoint';

  @override
  String unableToConnectTo(String target) {
    return 'Unable to connect to $target';
  }

  @override
  String get exitApp => 'Exit Moonfin?';

  @override
  String get exitAppConfirmation => 'Are you sure you want to exit?';

  @override
  String get exit => 'Exit';

  @override
  String get gameMenu => 'Menu';

  @override
  String get gamePaused => 'Paused';

  @override
  String get gameSaveState => 'Save state';

  @override
  String get games => 'Games';

  @override
  String get gameLoadState => 'Load state';

  @override
  String get gameFastForward => 'Fast-forward';

  @override
  String get gameOrientation => 'Game orientation';

  @override
  String get gameOrientationSubtitle =>
      'Screen orientation while playing games';

  @override
  String get landscape => 'Landscape';

  @override
  String get portrait => 'Portrait';

  @override
  String get gameEmulatorSettings => 'Emulator settings';

  @override
  String get gameNoCoreOptions => 'This core has no adjustable options.';

  @override
  String get gameHoldToOpenMenu => 'Hold to open menu';

  @override
  String get gameKeepPlaying => 'Keep playing';

  @override
  String get gameSaveAndExit => 'Save & exit';

  @override
  String get gameExitGame => 'Exit game';

  @override
  String get gameSavingBeforeExit => 'Saving…';

  @override
  String get gameSaveFailedStillPlaying =>
      'Could not save state. Still playing.';

  @override
  String get gamePlaybackUnsupported =>
      'Game playback is not supported on this device yet.';

  @override
  String get noHomeRowsLoaded => 'No home rows could be loaded';

  @override
  String get noHomeRowsHint =>
      'Try refreshing or reducing active home sections.';

  @override
  String get retryHomeRows => 'Retry Home Rows';

  @override
  String get guide => 'Guide';

  @override
  String get recordings => 'Recordings';

  @override
  String get schedule => 'Schedule';

  @override
  String get series => 'Series';

  @override
  String get noItemsFound => 'No items found';

  @override
  String get home => 'Home';

  @override
  String get browseAll => 'Browse All';

  @override
  String get genres => 'Genres';

  @override
  String get collectionPlaceholder => 'Collection items will appear here';

  @override
  String get browseByLetter => 'Browse by Letter';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'Alphabetical browse will appear here';

  @override
  String get suggestions => 'Suggestions';

  @override
  String get suggestionsPlaceholder => 'Suggested items will appear here';

  @override
  String get failedToLoadLibraries => 'Failed to load libraries';

  @override
  String get noLibrariesFound => 'No libraries found';

  @override
  String get library => 'Library';

  @override
  String get displaySettings => 'Display Settings';

  @override
  String get allGenres => 'All Genres';

  @override
  String get noGenresFound => 'No genres found';

  @override
  String failedToLoadFolderError(String error) {
    return 'Failed to load folder: $error';
  }

  @override
  String get thisFolderIsEmpty => 'This folder is empty';

  @override
  String itemCountLabel(int count) {
    return '$count items';
  }

  @override
  String get failedToLoadFavorites => 'Failed to load favorites';

  @override
  String get retry => 'Retry';

  @override
  String get noFavoritesYet => 'No favorites yet';

  @override
  String get favorites => 'Favorites';

  @override
  String totalCountItems(int count) {
    return '$count Items';
  }

  @override
  String get continuing => 'Continuing';

  @override
  String get ended => 'Ended';

  @override
  String get seriesStatusUnreleased => 'Unreleased';

  @override
  String get sortAndFilter => 'Sort & Filter';

  @override
  String get type => 'Type';

  @override
  String get sortBy => 'Sort By';

  @override
  String get display => 'Display';

  @override
  String get imageType => 'Image Type';

  @override
  String get posterSize => 'Poster Size';

  @override
  String get small => 'Small';

  @override
  String get medium => 'Medium';

  @override
  String get large => 'Large';

  @override
  String get extraLarge => 'Extra Large';

  @override
  String get uiScaleGrandparents => 'Grandparents';

  @override
  String get uiScaleGreatGrandparents => 'Great-Grandparents';

  @override
  String get scrollDirection => 'Scroll Direction';

  @override
  String get scrollDirectionVertical => 'Vertical';

  @override
  String get scrollDirectionHorizontal => 'Horizontal';

  @override
  String libraryGenresTitle(String name) {
    return '$name — Genres';
  }

  @override
  String get views => 'Views';

  @override
  String get albums => 'Albums';

  @override
  String get albumArtists => 'Album Artists';

  @override
  String get artists => 'Artists';

  @override
  String get bookmarks => 'Bookmarks';

  @override
  String get noSavedBookmarks => 'No saved bookmarks for this title yet.';

  @override
  String get openBook => 'Open Book';

  @override
  String get chapter => 'Chapter';

  @override
  String get page => 'Page';

  @override
  String get bookmark => 'Bookmark';

  @override
  String get justNow => 'Just now';

  @override
  String minutesAgo(int count) {
    return '${count}m ago';
  }

  @override
  String hoursAgo(int count) {
    return '${count}h ago';
  }

  @override
  String daysAgo(int count) {
    return '${count}d ago';
  }

  @override
  String get discoverySubjects => 'Discovery Subjects';

  @override
  String get apply => 'Apply';

  @override
  String get openLink => 'Open Link';

  @override
  String get scanWithYourPhone => 'Scan with your phone';

  @override
  String get audiobookGenres => 'Audiobook Genres';

  @override
  String get scrollLeft => 'Scroll left';

  @override
  String get scrollRight => 'Scroll right';

  @override
  String get scrollToTop => 'Scroll to top';

  @override
  String get couldNotLoadGenre => 'Could not load this genre right now.';

  @override
  String get continueReading => 'Continue Reading';

  @override
  String get savedHighlights => 'Saved Highlights';

  @override
  String get continueListening => 'Continue Listening';

  @override
  String get listen => 'Listen';

  @override
  String get resume => 'Resume';

  @override
  String get failedToLoadLibrary => 'Failed to load library';

  @override
  String get popularNow => 'Popular Now';

  @override
  String get savedForLater => 'Saved For Later';

  @override
  String get topListens => 'Top Listens';

  @override
  String get unreadDiscoveries => 'Unread Discoveries';

  @override
  String get pickUpAgain => 'Pick Up Again';

  @override
  String get bookHighlightsDescription =>
      'Your books with highlights, favorites, or reading progress.';

  @override
  String get handPickedFromLibrary => 'Hand-picked from your library.';

  @override
  String get handPickedFromListeningQueue =>
      'Hand-picked from your listening queue.';

  @override
  String get booksWithHighlights =>
      'Books with highlights, favorites, or reading progress.';

  @override
  String get jumpBackNarration =>
      'Jump back into narration without hunting for your place.';

  @override
  String get unreadBooksReady => 'Unread books ready for the next quiet hour.';

  @override
  String get quickAccessFavorites =>
      'Quick access to the books you keep coming back to.';

  @override
  String get searchAudiobooks => 'Search audiobooks';

  @override
  String get searchYourLibrary => 'Search your library';

  @override
  String get pickUpStory => 'Pick up the story where you left off';

  @override
  String get savedPlacesChapters => 'Your saved places and unfinished chapters';

  @override
  String authorsCount(int count) {
    return '$count authors';
  }

  @override
  String genresCount(int count) {
    return '$count genres';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent% completed';
  }

  @override
  String get readyWhenYouAre => 'Ready when you are';

  @override
  String get details => 'Details';

  @override
  String get listeningRoom => 'Listening Room';

  @override
  String get bookmarksAndProgress => 'Bookmarks & Progress';

  @override
  String titlesArrangedForBrowsing(int count) {
    return '$count titles arranged for reading-first browsing.';
  }

  @override
  String get titles => 'Titles';

  @override
  String get allTitles => 'All Titles';

  @override
  String get authors => 'Authors';

  @override
  String get browseByAuthor => 'Browse By Author';

  @override
  String get browseByGenre => 'Browse By Genre';

  @override
  String get discover => 'Discover';

  @override
  String get noBookmarkedItems => 'No bookmarked items yet';

  @override
  String get nothingMatchesSection =>
      'Nothing matches this section yet. Try another tab or come back after the library sync finishes.';

  @override
  String get audiobooks => 'Audiobooks';

  @override
  String noLabelFound(String label) {
    return 'No $label found';
  }

  @override
  String get folder => 'Folder';

  @override
  String get filters => 'Filters';

  @override
  String get readingStatus => 'Reading Status';

  @override
  String get playedStatus => 'Played Status';

  @override
  String get readStatus => 'Read';

  @override
  String get watched => 'Watched';

  @override
  String get unread => 'Unread';

  @override
  String get unwatched => 'Unwatched';

  @override
  String get seriesStatus => 'Series Status';

  @override
  String get allLibraries => 'All Libraries';

  @override
  String get books => 'Books';

  @override
  String get latestBooks => 'Latest Books';

  @override
  String get latestAudiobooks => 'Latest Audiobooks';

  @override
  String get latestComics => 'Latest Comics';

  @override
  String get comics => 'Comics';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count books',
      one: '1 book',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'Book';

  @override
  String get bookFormatAudiobook => 'Audiobook';

  @override
  String get bookFormatComic => 'Comic';

  @override
  String get noBooksFound => 'No Books Found';

  @override
  String get noBooksFoundDescription =>
      'This library does not contain any books, audiobooks, or comics yet.';

  @override
  String bookPercentRead(int percent) {
    return '$percent% read';
  }

  @override
  String bookTimeLeft(String time) {
    return '$time left';
  }

  @override
  String get bookHeroRead => 'Read';

  @override
  String get bookHeroListen => 'Listen';

  @override
  String get author => 'Author';

  @override
  String get unknownAuthor => 'Unknown Author';

  @override
  String get uncategorized => 'Uncategorized';

  @override
  String get overview => 'Overview';

  @override
  String get noLibrivoxDescription =>
      'No description provided by LibriVox for this title yet.';

  @override
  String get readers => 'Readers';

  @override
  String get openLinks => 'Open Links';

  @override
  String get librivoxPage => 'LibriVox Page';

  @override
  String get internetArchive => 'Internet Archive';

  @override
  String get rssFeed => 'RSS Feed';

  @override
  String get downloadZip => 'Download Zip';

  @override
  String sectionCountLabel(int count) {
    return '$count sections';
  }

  @override
  String firstPublished(int year) {
    return 'First published $year';
  }

  @override
  String get noOpenLibraryOverview =>
      'No overview available from Open Library for this title yet.';

  @override
  String get subjects => 'Subjects';

  @override
  String get all => 'All';

  @override
  String booksCount(int count) {
    return '$count books';
  }

  @override
  String get couldNotLoadSubject => 'Could not load this subject right now.';

  @override
  String get audiobookDetails => 'Audiobook Details';

  @override
  String authorsCountTitle(int count) {
    return '$count Authors';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count audiobooks',
      one: '1 audiobook',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'Track List';

  @override
  String get itemListPlaceholder => 'Item list will appear here';

  @override
  String get failedToLoad => 'Failed to load';

  @override
  String get delete => 'Delete';

  @override
  String get save => 'Save';

  @override
  String get moreLikeThis => 'More Like This';

  @override
  String get castAndCrew => 'Cast & Crew';

  @override
  String get collection => 'Collection';

  @override
  String get episodes => 'Episodes';

  @override
  String get nextUp => 'Next Up';

  @override
  String get seasons => 'Seasons';

  @override
  String get chapters => 'Chapters';

  @override
  String get features => 'Features';

  @override
  String get movies => 'Movies';

  @override
  String get musicVideos => 'Music Videos';

  @override
  String get other => 'Other';

  @override
  String get discography => 'Discography';

  @override
  String get similarArtists => 'Similar Artists';

  @override
  String get tableOfContents => 'Table of Contents';

  @override
  String get tracklist => 'Tracklist';

  @override
  String discNumber(int number) {
    return 'Disc $number';
  }

  @override
  String get biography => 'Biography';

  @override
  String get authorDetails => 'Author Details';

  @override
  String get noOverviewAvailable => 'No overview available for this title yet.';

  @override
  String get noBiographyAvailable => 'No biography available for this author.';

  @override
  String get unableToLoadAuthorDetails =>
      'Unable to load author details right now.';

  @override
  String published(int year) {
    return 'Published $year';
  }

  @override
  String get publicationDateUnknown => 'Publication date unknown';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Seasons',
      one: '1 Season',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return 'Ends at $time';
  }

  @override
  String get items => 'Items';

  @override
  String get extras => 'Extras';

  @override
  String get additionalParts => 'Additional Parts';

  @override
  String get behindTheScenes => 'Behind the Scenes';

  @override
  String get deletedScenes => 'Deleted Scenes';

  @override
  String get featurettes => 'Featurettes';

  @override
  String get interviews => 'Interviews';

  @override
  String get scenes => 'Scenes';

  @override
  String get shorts => 'Shorts';

  @override
  String get trailers => 'Trailers';

  @override
  String timeRemaining(String time) {
    return '$time remaining';
  }

  @override
  String endsIn(String time) {
    return 'Ends in $time';
  }

  @override
  String get view => 'View';

  @override
  String get resumeReading => 'Resume Reading';

  @override
  String get read => 'Read';

  @override
  String resumeFrom(String position) {
    return 'Resume from $position';
  }

  @override
  String get play => 'Play';

  @override
  String get startOver => 'Start Over';

  @override
  String get restart => 'Restart';

  @override
  String get readOffline => 'Read Offline';

  @override
  String get playOffline => 'Play Offline';

  @override
  String get audio => 'Audio';

  @override
  String get subtitles => 'Subtitles';

  @override
  String get version => 'Version';

  @override
  String get cast => 'Cast';

  @override
  String get castMembers => 'Cast';

  @override
  String get trailer => 'Trailer';

  @override
  String get finished => 'Finished';

  @override
  String get favorited => 'Favorited';

  @override
  String get favorite => 'Favorite';

  @override
  String get playlist => 'Playlist';

  @override
  String get downloaded => 'Downloaded';

  @override
  String get finalizingDownload => 'Finalizing…';

  @override
  String get queuedDownload => 'Queued';

  @override
  String queuedMoreCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count more queued',
      one: '1 more queued',
    );
    return '$_temp0';
  }

  @override
  String get downloadAll => 'Download All';

  @override
  String get download => 'Download';

  @override
  String get deleteDownloaded => 'Delete Downloaded';

  @override
  String get goToSeries => 'Go to Series';

  @override
  String get goToAlbum => 'Go to Album';

  @override
  String get goToArtist => 'Go to Artist';

  @override
  String get goToAlbumOrArtist => 'Go to Album or Artist';

  @override
  String get editMetadata => 'Edit Metadata';

  @override
  String get less => 'Less';

  @override
  String get more => 'More';

  @override
  String get deleteItem => 'Delete Item';

  @override
  String get deletePlaylist => 'Delete Playlist';

  @override
  String get deletePlaylistMessage => 'Delete this playlist from the server?';

  @override
  String get deleteItemMessage => 'Delete this item from the server?';

  @override
  String get failedToDeletePlaylist => 'Failed to delete playlist';

  @override
  String get failedToDeleteItem => 'Failed to delete item';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'Deletion operation failed with the following error: $error';
  }

  @override
  String get renamePlaylist => 'Rename Playlist';

  @override
  String get playlistName => 'Playlist name';

  @override
  String get deleteDownloadedAlbum => 'Delete Downloaded Album';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return 'Delete downloaded tracks for \"$title\"?';
  }

  @override
  String get downloadedTracksDeleted => 'Downloaded tracks deleted';

  @override
  String get downloadedTracksDeleteFailed =>
      'Some downloaded tracks could not be deleted';

  @override
  String get noTracksLoaded => 'No tracks loaded';

  @override
  String noItemsLoaded(String itemLabel) {
    return 'No $itemLabel loaded';
  }

  @override
  String downloadingTitle(String title, int count) {
    return 'Downloading $title ($count items)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'Are you sure you want to delete \"$name\" from the server? This action cannot be undone.';
  }

  @override
  String get itemDeleted => 'Item deleted';

  @override
  String get noPlayableTrailerFound => 'No playable trailer found.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'Unsupported book format: .$extension';
  }

  @override
  String get audioTrack => 'Audio Track';

  @override
  String get noOtherAudioTracks => 'No other audio tracks';

  @override
  String get subtitleTrack => 'Subtitle Track';

  @override
  String get none => 'None';

  @override
  String get downloadSubtitlesLabel => 'Download subtitles...';

  @override
  String get searchOpenSubtitlesPlugin => 'Search using OpenSubtitles';

  @override
  String get downloadSubtitles => 'Download Subtitles';

  @override
  String get searchingSubtitles => 'Searching for subtitles…';

  @override
  String get fetchingSubtitles => 'Fetching subtitles';

  @override
  String get downloadingSubtitle => 'Downloading subtitle…';

  @override
  String get selectedSubtitleInvalid => 'The selected subtitle is invalid.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'Subtitle downloaded and selected: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'Subtitle downloaded. It may take a moment to appear while Jellyfin refreshes the item.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return 'No remote subtitles found for $language.';
  }

  @override
  String get selectVersion => 'Select Version';

  @override
  String versionNumber(int number) {
    return 'Version $number';
  }

  @override
  String get downloadAllQuality => 'Download All — Quality';

  @override
  String get downloadQuality => 'Download Quality';

  @override
  String get downloadQualityHigh => 'High';

  @override
  String get downloadQualityMedium => 'Medium';

  @override
  String get downloadQualityLow => 'Low';

  @override
  String get downloadQualityMobile => 'Mobile';

  @override
  String get originalFileNoReencoding => 'Original file, no re-encoding';

  @override
  String get originalFilesNoReencoding => 'Original files, no re-encoding';

  @override
  String get noEpisodesLoaded => 'No episodes loaded';

  @override
  String get downloadScopeTitle => 'What to download';

  @override
  String get downloadAllEpisodes => 'All episodes';

  @override
  String get downloadUnwatchedEpisodes => 'All unwatched episodes';

  @override
  String get downloadAllMovies => 'All movies';

  @override
  String get downloadUnwatchedMovies => 'All unwatched movies';

  @override
  String get downloadAllItems => 'All items';

  @override
  String get downloadUnwatchedItems => 'All unwatched items';

  @override
  String get downloadScopeLoading => 'Loading items...';

  @override
  String get downloadScopeLoadFailed => 'Could not load items to download';

  @override
  String downloadEstimateTotal(String size) {
    return '~$size total';
  }

  @override
  String downloadBytesOfTotal(String received, String total) {
    return '$received of $total';
  }

  @override
  String downloadSpeed(String speed) {
    return '$speed/s';
  }

  @override
  String downloadSizeTotal(String size) {
    return '$size total';
  }

  @override
  String downloadEstimateUnknownCount(int count) {
    return '$count unknown';
  }

  @override
  String downloadingItem(String name, String quality) {
    return 'Downloading $name ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'Delete Downloaded Files';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return 'Delete local files for $typeLabel?\n\nThis will free up storage space. You can re-download later.';
  }

  @override
  String get downloadedFilesDeleted => 'Downloaded files deleted';

  @override
  String get failedToDeleteFiles => 'Failed to delete files';

  @override
  String get deleteFiles => 'Delete Files';

  @override
  String get director => 'DIRECTOR';

  @override
  String get starring => 'STARRING';

  @override
  String get directors => 'DIRECTORS';

  @override
  String get writer => 'WRITER';

  @override
  String get writers => 'WRITERS';

  @override
  String get episodeDirector => 'Episode Director';

  @override
  String episodeDirectorWithRole(String role) {
    return '$role (Episode Director)';
  }

  @override
  String get episodeWriter => 'Episode Writer';

  @override
  String episodeWriterWithRole(String role) {
    return '$role (Episode Writer)';
  }

  @override
  String get guestStar => 'Guest Star';

  @override
  String guestStarWithRole(String role) {
    return '$role (Guest Star)';
  }

  @override
  String get studio => 'STUDIO';

  @override
  String studioMoreCount(int count) {
    return '+$count more';
  }

  @override
  String totalEpisodes(int count) {
    return '$count Episodes';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return 'Episode $number';
  }

  @override
  String chapterNumber(int number) {
    return 'Chapter $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tracks',
      one: '1 track',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count chapters',
      one: '1 chapter',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'Born $date';
  }

  @override
  String died(String date) {
    return 'Died $date';
  }

  @override
  String age(int age) {
    return 'Age $age';
  }

  @override
  String get showLess => 'Show Less';

  @override
  String get readMore => 'Read More';

  @override
  String get shuffle => 'Shuffle';

  @override
  String get shuffleAll => 'Shuffle All';

  @override
  String get shuffleAllMusic => 'Shuffle all music';

  @override
  String get carSignInPrompt => 'Sign in to Moonfin on your phone';

  @override
  String get carServerUnreachable => 'Can\'t reach your server';

  @override
  String get carListenNow => 'Listen Now';

  @override
  String get carRecentlyPlayed => 'Recently Played';

  @override
  String get carInstantMix => 'Instant Mix';

  @override
  String downloadsCount(int count) {
    return '$count downloads';
  }

  @override
  String get perfectMatch => 'Perfect match';

  @override
  String get aiTranslated => 'AI Translated';

  @override
  String get machineTranslated => 'Machine Translated';

  @override
  String get hearingImpaired => 'SDH';

  @override
  String framerateFps(String rate) {
    return '$rate fps';
  }

  @override
  String get mono => 'Mono';

  @override
  String get stereo => 'Stereo';

  @override
  String remoteSubtitlePermissionError(String action) {
    return 'Remote subtitle $action requires the Jellyfin subtitle management permission for this user.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'This item could not be found on the server for remote subtitle $action.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'Remote subtitle $action failed: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'Remote subtitle $action failed (HTTP $status).';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'Failed to $action remote subtitles.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return 'all downloaded episodes for \"$name\"';
  }

  @override
  String get deleteSeasonFiles => 'all downloaded episodes in this season';

  @override
  String get stillWatching => 'Still Watching?';

  @override
  String get unableToLoadTrailerStream => 'Unable to load trailer stream.';

  @override
  String get trailerTimedOut => 'Trailer timed out while loading.';

  @override
  String get playbackFailedForTrailer => 'Playback failed for this trailer.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'Casting is unavailable during offline playback.';

  @override
  String castActionFailed(String label, String error) {
    return '$label action failed: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'Failed to set cast volume: $error';
  }

  @override
  String castControlsTitle(String label) {
    return '$label Controls';
  }

  @override
  String get deviceVolume => 'Device Volume';

  @override
  String get unavailable => 'Unavailable';

  @override
  String get pause => 'Pause';

  @override
  String get syncPosition => 'Sync Position';

  @override
  String stopCast(String label) {
    return 'Stop $label';
  }

  @override
  String get playerQueue => 'Playback queue';

  @override
  String get playerPreviousQueueItem => 'Previous queue item';

  @override
  String get playerNextQueueItem => 'Next queue item';

  @override
  String get queueIsEmpty => 'Queue is empty';

  @override
  String trackNumber(int number) {
    return 'Track $number';
  }

  @override
  String get remotePlayback => 'Remote Playback';

  @override
  String get castingToGoogleCast => 'Casting to Google Cast';

  @override
  String get castingViaAirPlay => 'Casting via AirPlay';

  @override
  String get castingViaDlna => 'Casting via DLNA';

  @override
  String secondsCount(int seconds) {
    return '$seconds seconds';
  }

  @override
  String get longPressToUnlock => 'Long press to unlock';

  @override
  String get off => 'Off';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'Auto';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps Mbps';
  }

  @override
  String bitrateValueKbps(int kbps) {
    return '$kbps kbps';
  }

  @override
  String get audioDelay => 'Audio Delay';

  @override
  String delayMinusMs(int value) {
    return '-${value}ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+${value}ms';
  }

  @override
  String get subtitleDelay => 'Subtitle Delay';

  @override
  String get reset => 'Reset';

  @override
  String get unknown => 'Unknown';

  @override
  String get unknownSize => 'Unknown Size';

  @override
  String get unknownCodec => 'Unknown Codec';

  @override
  String get playbackInformation => 'Playback Information';

  @override
  String get showMpvStats => 'Show mpv Statistics (Shift+I)';

  @override
  String get hideMpvStats => 'Hide mpv Statistics (Shift+I)';

  @override
  String get showPlaybackStats => 'Show Playback Stats';

  @override
  String get hidePlaybackStats => 'Hide Playback Stats';

  @override
  String get playbackStatsNetworkActivity => 'Network Activity';

  @override
  String get playbackStatsBufferHealth => 'Buffer Health';

  @override
  String get playbackStatsBufferMemory => 'Buffer Memory';

  @override
  String get playbackStatsRebuffers => 'Rebuffers';

  @override
  String get keyboardShortcutsTitle => 'Keyboard shortcuts';

  @override
  String get keyboardShortcutsSubtitle =>
      'Keys for the app, video player and reader';

  @override
  String get keyboardShortcutsPlayerHint =>
      'Press ? or F1 while a video plays to see this list without leaving the player.';

  @override
  String get keyboardShortcutsSectionApp => 'Everywhere';

  @override
  String get keyboardShortcutsSectionAppScope => 'On any screen';

  @override
  String get keyboardShortcutsSectionPlayer => 'Video player';

  @override
  String get keyboardShortcutsSectionPlayerScope =>
      'While a video is open, playing or paused';

  @override
  String get keyboardShortcutsSectionReader => 'Book and comic reader';

  @override
  String get keyboardShortcutsSectionReaderScope =>
      'While reading a book or comic';

  @override
  String get keyNameArrowKeys => 'Arrow keys';

  @override
  String get keyNameSpace => 'Space';

  @override
  String get keyNameEnter => 'Enter';

  @override
  String get keyNameEsc => 'Esc';

  @override
  String get keyNameBackspace => 'Backspace';

  @override
  String get keyNameDelete => 'Delete';

  @override
  String get keyNamePageUp => 'Page Up';

  @override
  String get keyNamePageDown => 'Page Down';

  @override
  String get keyNameHome => 'Home';

  @override
  String get keyNameEnd => 'End';

  @override
  String get keyNameShift => 'Shift';

  @override
  String get keyNameCtrl => 'Ctrl';

  @override
  String get keyNameAlt => 'Alt';

  @override
  String get keyNameScrollWheel => 'Scroll wheel';

  @override
  String get shortcutMoveFocus => 'Move between items';

  @override
  String get shortcutActivate => 'Open the selected item';

  @override
  String get shortcutGoBack => 'Go back';

  @override
  String get shortcutToggleFullscreen => 'Fullscreen on or off';

  @override
  String get shortcutQuit => 'Quit Moonfin';

  @override
  String get shortcutPlayPause => 'Play or pause';

  @override
  String get shortcutShowControlsOrPlayPause =>
      'Show controls, or play/pause if shown';

  @override
  String get shortcutSeekBack => 'Seek back (hold for bigger jumps)';

  @override
  String get shortcutSeekForward => 'Seek forward (hold for bigger jumps)';

  @override
  String get shortcutVolumeUp => 'Volume up';

  @override
  String get shortcutVolumeDown => 'Volume down';

  @override
  String get shortcutMute => 'Mute or unmute';

  @override
  String get shortcutToggleSubtitles => 'Subtitles on or off';

  @override
  String get shortcutSlower => 'Slow down';

  @override
  String get shortcutFaster => 'Speed up';

  @override
  String get shortcutPlaybackInfo => 'Show playback information';

  @override
  String get shortcutMpvStats => 'mpv statistics on or off';

  @override
  String get shortcutRecropBlackBars => 'Recrop black bars';

  @override
  String get shortcutLeaveFullscreenOrStop =>
      'Exit fullscreen, or stop if not fullscreen';

  @override
  String get shortcutHideControls => 'Hide controls';

  @override
  String get shortcutStopPlayback => 'Stop playback';

  @override
  String get shortcutNextItem => 'Next item';

  @override
  String get shortcutPreviousItem => 'Previous item';

  @override
  String get shortcutSkipSegment => 'Skip intro or credits when offered';

  @override
  String get shortcutShowShortcuts => 'Show this list';

  @override
  String get shortcutNextPage => 'Next page';

  @override
  String get shortcutPreviousPage => 'Previous page';

  @override
  String get shortcutScrollPage => 'Scroll the page (ebooks)';

  @override
  String get shortcutFirstPage => 'First page, or start of chapter';

  @override
  String get shortcutLastPage => 'Last page, or end of chapter';

  @override
  String get shortcutZoom => 'Zoom in or out (comics)';

  @override
  String get shortcutResetZoom => 'Reset zoom (comics)';

  @override
  String get playback => 'Playback';

  @override
  String get playMethod => 'Play Method';

  @override
  String get directPlay => 'Direct Play';

  @override
  String get directStream => 'Direct Stream';

  @override
  String get transcoding => 'Transcoding';

  @override
  String get transcodeReasons => 'Transcode Reasons';

  @override
  String get player => 'Player';

  @override
  String get container => 'Container';

  @override
  String get bitrate => 'Bitrate';

  @override
  String get video => 'Video';

  @override
  String get resolution => 'Resolution';

  @override
  String get hdr => 'HDR';

  @override
  String get videoRenderer => 'Video Renderer';

  @override
  String get videoRendererDescription =>
      'Native window gives the smoothest motion and sends HDR to the display untouched. Try another option if video misbehaves.';

  @override
  String get videoRendererNativeWindow => 'Native window (recommended)';

  @override
  String get videoRendererNativeHdrOnly => 'Native window for HDR only';

  @override
  String get videoRendererInApp => 'In-app (legacy)';

  @override
  String get track => 'Track';

  @override
  String get channels => 'Channels';

  @override
  String get format => 'Format';

  @override
  String get external => 'External';

  @override
  String get embedded => 'Embedded';

  @override
  String castSessionError(String protocol) {
    return '$protocol session error';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'Failed to load book details: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'EPUB rendering in-app is not available on this platform yet.';

  @override
  String get bookReadingUnavailableTitle => 'Books can\'t be read on Apple TV';

  @override
  String get bookReadingUnavailableMessage =>
      'Open it in Moonfin on a phone, tablet or computer to read it. Audiobooks still play here.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'This format (.$extension) cannot be rendered in-app yet.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'Embedded document rendering is unavailable on this platform.';

  @override
  String get couldNotOpenExternalViewer => 'Could not open external viewer.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'Failed to open in-app reader: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'Bookmark already saved at $label.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'Bookmark added: $label';
  }

  @override
  String get noBookmarksYet =>
      'No bookmarks yet.\nTap the bookmark icon while reading to save your position.';

  @override
  String get noTableOfContentsAvailable => 'No table of contents available';

  @override
  String pageLabel(int number) {
    return 'Page $number';
  }

  @override
  String get position => 'Position';

  @override
  String get bookReader => 'Book Reader';

  @override
  String formatExtension(String extension) {
    return 'Format: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent% read';
  }

  @override
  String get updating => 'Updating...';

  @override
  String get markUnread => 'Mark Unread';

  @override
  String get markAsRead => 'Mark as Read';

  @override
  String get reloadReader => 'Reload Reader';

  @override
  String get noPagesFound => 'No pages found.';

  @override
  String get failedToDecodePageImage => 'Failed to decode page image.';

  @override
  String resetZoom(String zoom) {
    return 'Reset Zoom (${zoom}x)';
  }

  @override
  String get singlePage => 'Single Page';

  @override
  String get twoPageSpread => 'Two-Page Spread';

  @override
  String get addBookmark => 'Add Bookmark';

  @override
  String get bookmarksEllipsis => 'Bookmarks...';

  @override
  String get markedAsRead => 'Marked as read';

  @override
  String get markedAsUnread => 'Marked as unread';

  @override
  String failedToUpdateReadState(String error) {
    return 'Failed to update read state: $error';
  }

  @override
  String get themeSystem => 'Theme: System';

  @override
  String get themeLight => 'Theme: Light';

  @override
  String get themeDark => 'Theme: Dark';

  @override
  String get themeSepia => 'Theme: Sepia';

  @override
  String get invertColorsFixedLayout => 'Invert Colors (fixed layout)';

  @override
  String get invertColorsPdf => 'Invert Colors (PDF)';

  @override
  String get preparingInAppReader => 'Preparing in-app reader...';

  @override
  String get pdfDataNotAvailable => 'PDF data not available.';

  @override
  String get readerFallbackModeActive => 'Reader fallback mode active';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'This platform cannot host the embedded document engine for $extension files.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'Use Reload Reader after switching to a supported platform target (Android, iOS, macOS).';

  @override
  String get openExternally => 'Open Externally';

  @override
  String get noEpubChaptersFound => 'No EPUB chapters found.';

  @override
  String get readerNotReady => 'Reader not ready.';

  @override
  String get seriesRecordings => 'Series Recordings';

  @override
  String get now => 'Now';

  @override
  String get sports => 'Sports';

  @override
  String get news => 'News';

  @override
  String get kids => 'Kids';

  @override
  String get premiere => 'Premiere';

  @override
  String get guideRepeatBadge => 'Repeat';

  @override
  String get guideTimeline => 'Guide Timeline';

  @override
  String failedToLoadGuide(String error) {
    return 'Failed to load guide: $error';
  }

  @override
  String get noChannelsFound => 'No channels found';

  @override
  String get noProgramData => 'No program data';

  @override
  String get liveBadge => 'LIVE';

  @override
  String get liveTvJumpToLive => 'Jump to Live';

  @override
  String guideNextProgram(String time, String title) {
    return 'Next: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return '${minutes}m left';
  }

  @override
  String guideHoursLeft(int hours) {
    return '${hours}h left';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return '${hours}h ${minutes}m left';
  }

  @override
  String get movie => 'Movie';

  @override
  String get removedFromFavoriteChannels => 'Removed from favorite channels';

  @override
  String get addedToFavoriteChannels => 'Added to favorite channels';

  @override
  String get failedToUpdateFavoriteChannel =>
      'Failed to update favorite channel';

  @override
  String get unfavoriteChannel => 'Unfavorite Channel';

  @override
  String get favoriteChannel => 'Favorite Channel';

  @override
  String get record => 'Record';

  @override
  String nextSeriesRecording(String dateTime) {
    return 'Next series recording: $dateTime';
  }

  @override
  String get noUpcomingSeriesRecording =>
      'Series recording is scheduled, but the guide has no upcoming episodes';

  @override
  String get seriesRecordingSkipsShowing =>
      'The series recording will skip this showing';

  @override
  String get seriesRecordingEpisodesQuestion =>
      'Which episodes should be recorded?';

  @override
  String get seriesRecordingAllEpisodes => 'All Episodes';

  @override
  String get seriesRecordingAllEpisodesDescription =>
      'Every showing, including repeats';

  @override
  String get seriesRecordingNotRecordedEpisodes =>
      'Episodes Not Already Recorded';

  @override
  String get seriesRecordingNotRecordedEpisodesDescription =>
      'Skips episodes already in your library and records each episode once';

  @override
  String get seriesRecordingNewEpisodesOnly => 'New Episodes Only';

  @override
  String get seriesRecordingNewEpisodesOnlyDescription =>
      'First airings only, no repeats';

  @override
  String get seriesRecordingSettings => 'Series Settings';

  @override
  String get seriesRecordingUpdated => 'Series recording updated';

  @override
  String get failedToUpdateSeriesRecording =>
      'Unable to update series recording';

  @override
  String get recordCurrentEpisode => 'Record This Episode';

  @override
  String get recordCurrentProgram => 'Record This Program';

  @override
  String get cancelCurrentRecording => 'Cancel This Recording';

  @override
  String get cancelRecordingAction => 'Cancel Recording';

  @override
  String get programSetToRecord => 'Program set to record';

  @override
  String get recordingCancelled => 'Recording cancelled';

  @override
  String get unableToCreateRecording => 'Unable to create recording';

  @override
  String get recordSeries => 'Record Series';

  @override
  String get seriesSetToRecord => 'Series set to record';

  @override
  String get seriesRecordingCancelled => 'Series recording cancelled';

  @override
  String get unableToCreateSeriesRecording =>
      'Unable to create series recording';

  @override
  String get watch => 'Watch';

  @override
  String get watchChannelLive => 'Watch channel live';

  @override
  String get liveTvWatchFromStart => 'Watch from the start';

  @override
  String get liveTvRecordingFromStartPrompt =>
      'This program is being recorded, so you can watch it from the beginning.';

  @override
  String get close => 'Close';

  @override
  String failedToPlayChannel(String name) {
    return 'Failed to play $name';
  }

  @override
  String get playbackStreamLost =>
      'Playback stopped and could not be recovered.';

  @override
  String get playbackVideoUnsupported =>
      'This device can\'t play this video\'s format. Try an external player.';

  @override
  String liveReconnecting(int attempt, int total) {
    return 'Reconnecting… ($attempt of $total)';
  }

  @override
  String playerMatchingDisplayRate(String fps) {
    return 'Matching display to $fps fps…';
  }

  @override
  String get playerLoadingStream => 'Loading Stream...';

  @override
  String get playerStoppingPrevious => 'Stopping previous playback...';

  @override
  String get playerRestoringPosition => 'Restoring position...';

  @override
  String get failedToLoadRecordings => 'Failed to load recordings';

  @override
  String get scheduledInNext24Hours => 'Scheduled in Next 24 Hours';

  @override
  String get recentRecordings => 'Recent Recordings';

  @override
  String get tvSeries => 'TV Series';

  @override
  String get failedToLoadSchedule => 'Failed to load schedule';

  @override
  String get noScheduledRecordings => 'No scheduled recordings';

  @override
  String get cancelRecording => 'Cancel Recording?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return 'Cancel scheduled recording of \"$name\"?';
  }

  @override
  String get no => 'No';

  @override
  String get yesCancel => 'Yes, Cancel';

  @override
  String get failedToCancelRecording => 'Failed to cancel recording';

  @override
  String get failedToLoadSeriesRecordings => 'Failed to load series recordings';

  @override
  String get noSeriesRecordings => 'No series recordings';

  @override
  String get cancelSeriesRecording => 'Cancel Series Recording';

  @override
  String get cancelSeriesRecordingQuestion => 'Cancel Series Recording?';

  @override
  String stopRecordingName(String name) {
    return 'Stop recording \"$name\"?';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'Failed to cancel series recording';

  @override
  String get searchThisLibrary => 'Search this library...';

  @override
  String get searchEllipsis => 'Search...';

  @override
  String noResultsForQuery(String query) {
    return 'No results for \"$query\"';
  }

  @override
  String searchFailedError(String error) {
    return 'Search failed: $error';
  }

  @override
  String searchStillSearching(String sources) {
    return 'Still searching $sources';
  }

  @override
  String get seerr => 'Seerr';

  @override
  String get seerrAccountType => 'Seerr Account Type';

  @override
  String get jellyfinAccount => 'Jellyfin';

  @override
  String get localAccount => 'Local';

  @override
  String get savedMedia => 'Downloads';

  @override
  String get tvShows => 'TV Shows';

  @override
  String get music => 'Music';

  @override
  String get musicAlbums => 'Music Albums';

  @override
  String get noMediaInFilter => 'No media in this filter';

  @override
  String get noDownloadedMediaYet => 'No downloaded media yet';

  @override
  String get browseLibrary => 'Browse Library';

  @override
  String get deleteDownload => 'Delete Download';

  @override
  String removeItemAndFiles(String name) {
    return 'Remove \"$name\" and its files?';
  }

  @override
  String tracksCount(int count) {
    return '$count tracks';
  }

  @override
  String get album => 'Album';

  @override
  String get playAlbum => 'Play Album';

  @override
  String failedToLoadAlbum(String error) {
    return 'Failed to load album: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return 'No downloaded tracks found for $name.';
  }

  @override
  String get season => 'Season';

  @override
  String get errorLoadingEpisodes => 'Error loading episodes';

  @override
  String get noDownloadedEpisodes => 'No downloaded episodes';

  @override
  String get deleteEpisode => 'Delete Episode';

  @override
  String removeName(String name) {
    return 'Remove \"$name\"?';
  }

  @override
  String durationMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String seasonEpisodeLabel(int season, int episode) {
    return 'S$season:E$episode';
  }

  @override
  String seasonEpisodeRangeLabel(int season, int first, int last) {
    return 'S$season:E$first-$last';
  }

  @override
  String episodeNumber(int number) {
    return 'Episode $number';
  }

  @override
  String episodeRangeLabel(int first, int last) {
    return 'Episode $first-$last';
  }

  @override
  String get seriesNotFound => 'Series not found';

  @override
  String get errorLoadingSeries => 'Error loading series';

  @override
  String get downloadedEpisodes => 'Downloaded Episodes';

  @override
  String seasonNumber(int number) {
    return 'Season $number';
  }

  @override
  String seasonChip(int number) {
    return 'S$number';
  }

  @override
  String get specials => 'Specials';

  @override
  String get deleteSeason => 'Delete Season';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return 'Delete all downloaded episodes in $season?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count episodes',
      one: '1 episode',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'Storage Management';

  @override
  String get storageBreakdown => 'Storage Breakdown';

  @override
  String get downloadedItems => 'Downloaded Items';

  @override
  String get activeDownloads => 'Active Downloads';

  @override
  String savedMediaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String savedMediaOfLimit(String used, String limit) {
    return '$used of $limit';
  }

  @override
  String get savedMediaSelectItems => 'Select items';

  @override
  String get savedMediaNoDownloads => 'Nothing saved yet';

  @override
  String get savedMediaNoDownloadsDetail =>
      'Downloads you start appear here and play without a connection.';

  @override
  String get savedMediaNoActiveDownloads => 'Nothing downloading right now';

  @override
  String get savedMediaNoResults => 'No downloads match that search';

  @override
  String get savedMediaPlayFromStart => 'Play from start';

  @override
  String get savedMediaGoToDetails => 'Go to details';

  @override
  String get savedMediaDeleteDownload => 'Delete download';

  @override
  String savedMediaDeleteSeason(String season) {
    return 'Delete $season';
  }

  @override
  String savedMediaDeleteEpisodes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Delete $count episodes',
      one: 'Delete 1 episode',
    );
    return '$_temp0';
  }

  @override
  String get savedMediaOpenShow => 'Open show';

  @override
  String get savedMediaPlayNextUnwatched => 'Play next unwatched';

  @override
  String get savedMediaRead => 'Read';

  @override
  String get savedMediaCancelDownload => 'Cancel download';

  @override
  String get sortBySize => 'Size';

  @override
  String get sortByName => 'Name';

  @override
  String get sortByDateAdded => 'Date added';

  @override
  String get storageLimit => 'Storage Limit';

  @override
  String get noLimit => 'No limit';

  @override
  String get deleteAllDownloads => 'Delete All Downloads';

  @override
  String get deleteAllDownloadsWarning =>
      'This will remove all downloaded media files and cannot be undone.';

  @override
  String get deleteAll => 'Delete All';

  @override
  String get deleteSelected => 'Delete Selected';

  @override
  String deleteSelectedCount(int count) {
    return 'Delete $count downloaded items?';
  }

  @override
  String get musicAndAudiobooks => 'Music & Audiobooks';

  @override
  String get images => 'Images';

  @override
  String get database => 'Database';

  @override
  String ofStorageLimit(String limit) {
    return 'of $limit limit';
  }

  @override
  String get settings => 'Settings';

  @override
  String get settingsSearchHint => 'Search settings';

  @override
  String get authentication => 'Authentication';

  @override
  String get autoLoginServerManagement => 'Auto login, server management';

  @override
  String get pinCode => 'PIN Code';

  @override
  String get setUpPinCodeProtection => 'Set up PIN code protection';

  @override
  String get parentalControls => 'Parental Controls';

  @override
  String get contentRatingRestrictions => 'Content rating restrictions';

  @override
  String get bitRateResolutionBehavior => 'Bitrate, resolution, behavior';

  @override
  String get languageSizeAppearance => 'Language, size, appearance';

  @override
  String get qualityStorage => 'Quality, storage';

  @override
  String get mediaRequestIntegration => 'Media request integration';

  @override
  String get switchServer => 'Switch Server';

  @override
  String get signOut => 'Sign Out';

  @override
  String get versionLicenses => 'Version, licenses';

  @override
  String get account => 'Account';

  @override
  String get signInAndSecurity => 'Sign-in and security';

  @override
  String get administration => 'Administration';

  @override
  String get serverSettingsUsersLibraries =>
      'Server settings, users, libraries';

  @override
  String get customization => 'Customization';

  @override
  String get themeAndLayout => 'Theme and layout';

  @override
  String get videoAndSubtitles => 'Video and subtitles';

  @override
  String get pluginAndRequests => 'Plugin and requests';

  @override
  String get customizeAccountPlaybackInterface =>
      'Customize account, playback, and interface behavior';

  @override
  String optionsCount(int count) {
    return '$count options';
  }

  @override
  String get themeAndAppearance => 'Theme & Appearance';

  @override
  String get focusBorderColor => 'Focus Border Color';

  @override
  String get focusColorThemeDefault => 'Theme Default';

  @override
  String get watchedIndicators => 'Watched Indicators';

  @override
  String get showPosterLabels => 'Poster Labels';

  @override
  String get showPosterLabelsSubtitle =>
      'Show the labels on posters, such as 4K or HDR.';

  @override
  String get always => 'Always';

  @override
  String get mixedRowsOnly => 'Mixed rows only';

  @override
  String get hideUnwatched => 'Hide Unwatched';

  @override
  String get episodesOnly => 'Episodes Only';

  @override
  String get never => 'Never';

  @override
  String get focusExpansionAnimation => 'Focus Expansion Animation';

  @override
  String get desktopUiScale => 'UI Scaling';

  @override
  String get scaleFocusedCards => 'Scale focused or hovered cards and tiles';

  @override
  String get seriesThumbnails => 'Display Series Thumbnails';

  @override
  String get seriesThumbnailsDescription =>
      'For TV series, use the main series artwork instead of the episode thumbnail.';

  @override
  String get homeRowInfoOverlay => 'Home Row Info Overlay';

  @override
  String get showTitleMetadataOnHomeRows =>
      'Show title and metadata when browsing home rows';

  @override
  String get clockDisplay => 'Clock Display';

  @override
  String get inMenus => 'In Menus';

  @override
  String get inVideo => 'In Video';

  @override
  String get seasonalEffects => 'Seasonal Effects';

  @override
  String get seasonalEffectsDescription =>
      'Visual effects and seasonal decorations';

  @override
  String get loadingAnimation => 'Loading Animation';

  @override
  String get loadingAnimationDescription =>
      'Customize the loading animations used throughout Moonfin';

  @override
  String get loadingAnimationConfiguration => 'Loading Animation Configuration';

  @override
  String get loadingAnimationImage => 'Image';

  @override
  String get loadingAnimationImageMoonfinLogo => 'Moonfin Logo';

  @override
  String get loadingAnimationImageSpinner => 'Spinner';

  @override
  String get loadingAnimationImageRunner => 'Runner';

  @override
  String get loadingAnimationImageMoonPhases => 'Moon Phases';

  @override
  String get loadingAnimationImageMoonfinPhases => 'Moonfin Phases';

  @override
  String get loadingAnimationImageNeonfinPhases => 'Neonfin Phases';

  @override
  String get loadingAnimationSize => 'Animation Size';

  @override
  String get loadingAnimationSizeThumbnail => 'Thumbnail';

  @override
  String get loadingAnimationSizeSmall => 'Small';

  @override
  String get loadingAnimationSizeMedium => 'Medium';

  @override
  String get loadingAnimationSizeLarge => 'Large';

  @override
  String get loadingAnimationPosition => 'Animation Position';

  @override
  String get loadingAnimationPositionTopLeft => 'Top-Left';

  @override
  String get loadingAnimationPositionTopCenter => 'Top-Center';

  @override
  String get loadingAnimationPositionTopRight => 'Top-Right';

  @override
  String get loadingAnimationPositionMiddleLeft => 'Middle-Left';

  @override
  String get loadingAnimationPositionMiddle => 'Middle';

  @override
  String get loadingAnimationPositionMiddleRight => 'Middle-Right';

  @override
  String get loadingAnimationPositionBottomLeft => 'Bottom-Left';

  @override
  String get loadingAnimationPositionBottomCenter => 'Bottom-Center';

  @override
  String get loadingAnimationPositionBottomRight => 'Bottom-Right';

  @override
  String get loadingAnimationPositionBouncing => 'Bouncing';

  @override
  String get loadingAnimationSpeed => 'Animation Speed';

  @override
  String get loadingAnimationSpeedSlow => 'Slow';

  @override
  String get loadingAnimationSpeedModerate => 'Moderate';

  @override
  String get loadingAnimationSpeedFast => 'Fast';

  @override
  String get loadingAnimationSpeedUltra => 'Ultra';

  @override
  String get showLoadingAnimationText => 'Show Text';

  @override
  String get loadingAnimationPreview => 'Preview';

  @override
  String get snow => 'Snow';

  @override
  String get fireworks => 'Fireworks';

  @override
  String get confetti => 'Confetti';

  @override
  String get fallingLeaves => 'Falling Leaves';

  @override
  String get seasonalChristmas => 'Christmas';

  @override
  String get seasonalPetals => 'Spring Petals';

  @override
  String get seasonalFireflies => 'Fireflies';

  @override
  String get seasonalHalloween => 'Halloween';

  @override
  String get seasonalDensity => 'Density';

  @override
  String get seasonalDensityLight => 'Light';

  @override
  String get seasonalDensityNormal => 'Normal';

  @override
  String get seasonalDensityHeavy => 'Heavy';

  @override
  String get seasonalFollower => 'Focus Follower';

  @override
  String get seasonalFollowerDescription =>
      'A holiday piece, like Halloween\'s planchette, follows what you select on Home';

  @override
  String get seasonalFollowerPointerDescription =>
      'A holiday piece, like Halloween\'s planchette, replaces the mouse pointer on Home';

  @override
  String get seasonalRow => 'Seasonal Row';

  @override
  String get seasonalRowDescription =>
      'Show a row of holiday movies from your library, with Seerr suggestions when available.';

  @override
  String get seasonalRowSubtitle => 'Seasonal';

  @override
  String get seasonalRowCountry => 'Country';

  @override
  String get seasonalRowCountryAuto => 'Automatic';

  @override
  String get countryUnitedStates => 'United States';

  @override
  String get countryCanada => 'Canada';

  @override
  String get seasonalRowCountryOther => 'Other';

  @override
  String get seasonalRowHolidays => 'Holidays';

  @override
  String get seasonalRowHolidaysHint => 'Untick a holiday to hide its row.';

  @override
  String get seasonalRowAllYear => 'Show All Year';

  @override
  String get seasonalRowAllYearDescription =>
      'Show a holiday row outside the holiday dates too, a different ticked holiday each day.';

  @override
  String get holidayNewYear => 'New Year\'s';

  @override
  String get holidayValentines => 'Valentine\'s Day';

  @override
  String get holidayEaster => 'Easter';

  @override
  String get holidayPride => 'Pride';

  @override
  String get holidayHalloween => 'Halloween';

  @override
  String get holidayThanksgiving => 'Thanksgiving';

  @override
  String get holidayChristmas => 'Christmas Movies';

  @override
  String get holidayLunarNewYear => 'Lunar New Year';

  @override
  String get holidayDiwali => 'Diwali';

  @override
  String get themeMusic => 'Theme Music';

  @override
  String get playThemeMusicOnDetailPages => 'Play theme music on detail pages';

  @override
  String get themeMusicVolume => 'Theme Music Volume';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'Theme Music on Home Rows';

  @override
  String get playWhenBrowsingHomeScreen => 'Play when browsing home screen';

  @override
  String get loopThemeMusic => 'Loop Theme Music';

  @override
  String get loopThemeMusicSubtitle =>
      'Repeat the track instead of playing it once';

  @override
  String get detailsBackgroundBlur => 'Background Blur';

  @override
  String get detailsBackgroundOpacity => 'Background Opacity';

  @override
  String pixelValue(int value) {
    return '${value}px';
  }

  @override
  String get browsingBackgroundBlur => 'Browsing Background Blur';

  @override
  String get maxStreamingBitrate => 'Max Streaming Bitrate';

  @override
  String get maxResolution => 'Max Resolution';

  @override
  String get playerZoomMode => 'Player Zoom Mode';

  @override
  String get settingsScrollWheelAction => 'Mouse Scroll Wheel';

  @override
  String get settingsScrollWheelActionDescription =>
      'Choose what scrolling the mouse wheel over the video does during playback.';

  @override
  String get scrollWheelActionOff => 'Off';

  @override
  String get scrollWheelActionSeek => 'Seek (forward / back)';

  @override
  String get scrollWheelActionVolume => 'Volume';

  @override
  String get playerTooltipVolume => 'Volume';

  @override
  String get fit => 'Fit';

  @override
  String get autoCrop => 'Zoom to Fill';

  @override
  String get cropBlackBars => 'Crop Black Bars';

  @override
  String get settingsCropBlackBarsDescription =>
      'Detect encoded letterbox bars after playback starts, crop them, then fill the screen. Recrop from the player zoom button.';

  @override
  String get cropBlackBarsRecropInterval => 'Recrop Interval';

  @override
  String get cropBlackBarsOnce => 'Once at start';

  @override
  String get cropBlackBarsEverySecond => 'Every second';

  @override
  String get settingsCropBlackBarsIntervalDescription =>
      'Follow aspect ratio changes during playback.';

  @override
  String get playerRecroppingBlackBars => 'Recropping black bars';

  @override
  String get playerBlackBarsCropped => 'Black bars cropped';

  @override
  String get playerNoBlackBarsFound => 'No black bars found';

  @override
  String get playerBlackBarsNotDetected =>
      'Couldn\'t detect black bars. Try again in a brighter scene';

  @override
  String get stretch => 'Stretch';

  @override
  String get refreshRateSwitching => 'Refresh Rate Switching';

  @override
  String get disabled => 'Disabled';

  @override
  String get manual => 'Manual';

  @override
  String get autoDetect => 'Auto Detect';

  @override
  String get scaleOnTv => 'Scale on TV';

  @override
  String get scaleOnDevice => 'Scale on Device';

  @override
  String get trickPlay => 'Trick Play';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'Show preview thumbnails when seeking';

  @override
  String get trickplayDisplayStyleSingle => 'Single Thumbnail';

  @override
  String get trickplayDisplayStyleStrip => 'Filmstrip';

  @override
  String get trickplayModeFull => 'Full Screen';

  @override
  String get trickplaySettingsPreviewHint =>
      'Drag the slider to preview scrubbing';

  @override
  String get trickplayPreviewScale => 'Preview Size';

  @override
  String get trickplayVerticalOffset => 'Distance From Seekbar';

  @override
  String get trickplayFollowScrubPosition => 'Follow Scrub Position';

  @override
  String get trickplayFollowScrubPositionSubtitle =>
      'Preview slides along the seekbar as you scrub, instead of staying centered';

  @override
  String get trickplayPauseWhileScrubbing => 'Pause While Scrubbing';

  @override
  String get trickplayPauseWhileScrubbingSubtitle =>
      'Playback pauses while you seek and resumes when you press play. Turn this off to keep playing and jump straight to the new spot';

  @override
  String get showDescriptionOnPause => 'Show Description on Pause';

  @override
  String get dimVideoShowOverview =>
      'Dim video and show overview text while paused';

  @override
  String get showChapterMarkers => 'Chapter Marks';

  @override
  String get showChapterMarkersDescription =>
      'Mark where each chapter starts on the seek bar';

  @override
  String get osdLockButton => 'OSD Lock Button';

  @override
  String get osdLockButtonDescription =>
      'Show a lock button that blocks touch input until long-pressed';

  @override
  String get playerSwipeGestures => 'Volume and Brightness Swipes';

  @override
  String get playerSwipeGesturesDescription =>
      'Slide up or down on the player to change brightness on the left and volume on the right';

  @override
  String get playerSwipeSeek => 'Swipe to Seek';

  @override
  String get playerSwipeSeekDescription =>
      'Slide left or right on the player to go back or ahead while the controls are hidden';

  @override
  String get invertGestureIndicators => 'Invert Gesture Indicators';

  @override
  String get invertGestureIndicatorsDescription =>
      'Place brightness and volume visual indicators on same or opposite side of screen from swipe';

  @override
  String get gestureIndicatorSame => 'Same';

  @override
  String get gestureIndicatorInverted => 'Inverted';

  @override
  String get osdButtons => 'Player Buttons';

  @override
  String get osdButtonsDescription => 'Choose which buttons the player shows';

  @override
  String get osdButtonsSectionDescription =>
      'Playback controls are always shown. Everything below is up to you, and each kind of device keeps its own list.';

  @override
  String get detailButtons => 'Action Buttons';

  @override
  String get detailButtonsDescription =>
      'Choose which buttons the details screen shows';

  @override
  String get detailButtonsSectionDescription =>
      'Play is always first and the locked buttons are always shown. Everything else is up to you, and each kind of device keeps its own list.';

  @override
  String get actionButtonsOnScreen => 'Action Buttons on Screen';

  @override
  String get actionButtonsOnScreenDescription =>
      'Customize how many action buttons appear before folding into the More Actions menu.';

  @override
  String get actionButtonsOnScreenCappedDescription =>
      'Stage shows at most 5 buttons, Quick Look 6, and Frost 5 or 6 depending on the screen. The rest are under More.';

  @override
  String get actionButtonsOnScreenAuto => 'Auto (Theme Default)';

  @override
  String get actionButtonsOnScreenPlayOnly => '1 (Play only)';

  @override
  String get actionButtonsOnScreenAll => 'All (Horizontal Scroll)';

  @override
  String get detailMetadata => 'Metadata Row';

  @override
  String get detailMetadataDescription =>
      'Choose and reorder what metadata the details screen shows';

  @override
  String get detailMetadataSectionDescription =>
      'Turn metadata items on or off, and arrange the order they appear on the details screen. Each kind of device keeps its own list.';

  @override
  String get detailMetadataYear => 'Release Year';

  @override
  String get detailMetadataParentalRating => 'Parental Rating';

  @override
  String get detailMetadataRuntimeAndSeasons => 'Runtime & Seasons';

  @override
  String get detailMetadataStatus => 'Series Status';

  @override
  String get detailMetadataStatusSubtitle =>
      'Shows whether the series is continuing, ended, or returning';

  @override
  String get detailMetadataGenres => 'Genres';

  @override
  String get detailMetadataSeerrAvailability => 'Seerr Availability';

  @override
  String get detailMetadataSeerrAvailabilitySubtitle =>
      'Shows request and media availability status from Seerr';

  @override
  String get detailMetadataUpcomingEpisodeDate => 'Upcoming Episodes';

  @override
  String get detailMetadataUpcomingEpisodeDateSubtitle =>
      'Uses Sonarr and TMDB to show upcoming release dates';

  @override
  String get detailSections => 'Sections';

  @override
  String get detailSectionsDescription =>
      'Choose which parts of the Details screen to show';

  @override
  String get detailSectionsScreenDescription =>
      'Only the sections the current Details screen style can show are listed. Hiding one hides it in every style that has it.';

  @override
  String get detailSectionGroupHeader => 'Header';

  @override
  String get detailSectionGroupSections => 'Sections';

  @override
  String get detailSectionGroupPerson => 'Person pages';

  @override
  String get detailSectionGroupCollection => 'Collection pages';

  @override
  String get detailSectionGroupOther => 'Other';

  @override
  String get detailSectionLogo => 'Logo';

  @override
  String get detailSectionLogoSubtitle => 'Shows the title as text when off';

  @override
  String get detailSectionTagline => 'Tagline';

  @override
  String get detailSectionPoster => 'Poster';

  @override
  String get detailSectionVersionBadge => 'Version badge';

  @override
  String get detailSectionUpNext => 'Next Up';

  @override
  String get detailSectionLyrics => 'Lyrics';

  @override
  String get detailSectionCast => 'Cast';

  @override
  String get detailSectionCastSubtitle => 'Also on collection pages';

  @override
  String get detailSectionCrew => 'Directors & writers';

  @override
  String get detailSectionStudios => 'Studios';

  @override
  String get detailSectionChapters => 'Chapters';

  @override
  String get detailSectionExtras => 'Extras';

  @override
  String get detailSectionCollections => 'Collections';

  @override
  String get detailSectionMoreLikeThis => 'More Like This';

  @override
  String get detailSectionMoreLikeThisSubtitle =>
      'Also similar albums and artists';

  @override
  String get detailSectionMoreEpisodes => 'More episodes';

  @override
  String get detailSectionMoreEpisodesSubtitle => 'On episode pages';

  @override
  String get detailSectionMediaInfo => 'Media info';

  @override
  String get detailSectionMediaInfoSubtitle =>
      'File, streams and Direct Play check';

  @override
  String get detailSectionSeerrGenresTags => 'Genres & tags';

  @override
  String get detailSectionSeerrStats => 'Stats';

  @override
  String get detailSectionSeerrStreaming => 'Streaming services';

  @override
  String get seerrStreamingOn => 'Streaming on';

  @override
  String get detailSectionSeerrRecommendations => 'Recommendations';

  @override
  String get detailSectionSeerrSimilar => 'Similar titles';

  @override
  String get detailSectionSeerrCollection => 'Collection banner';

  @override
  String get detailSectionSeerrPersonAppearances => 'Appearances';

  @override
  String get detailSectionSeerrPersonCrew => 'Crew credits';

  @override
  String get detailSectionPersonPagesSubtitle => 'On person pages';

  @override
  String get detailSectionBiography => 'Biography';

  @override
  String get detailSectionBirthplace => 'Birthplace';

  @override
  String get detailSectionPersonLinks => 'Links';

  @override
  String get detailSectionPersonLinksSubtitle => 'IMDb, TMDB and social media';

  @override
  String get detailSectionMinimalistFallbackSubtitle =>
      'Shown on pages Minimalist hands to Spotlight';

  @override
  String get detailSectionGuestAppearances => 'Guest appearances';

  @override
  String get detailSectionMusicVideos => 'Music videos';

  @override
  String get detailSectionPlaylistOrder => 'Playlist order';

  @override
  String get detailSectionBookGenres => 'Book genres';

  @override
  String get detailSectionPhotoExif => 'Photo details';

  @override
  String upcomingEpisodeNext(String date, int season, int episode) {
    return 'Next: $date (S$season:E$episode)';
  }

  @override
  String get upcomingEpisodeToday => 'Today';

  @override
  String get upcomingEpisodeTomorrow => 'Tomorrow';

  @override
  String get radarrCalendarRow => 'Upcoming Movies (Radarr)';

  @override
  String get sonarrCalendarRow => 'Upcoming TV Shows (Sonarr)';

  @override
  String get mergedCalendarRow => 'Upcoming Releases';

  @override
  String get arrCalendarsRowSubtitle => 'Radarr and Sonarr Calendars';

  @override
  String get radarrCalendarRowSubtitle => 'Radarr Calendar';

  @override
  String get sonarrCalendarRowSubtitle => 'Sonarr Calendar';

  @override
  String calendarReleaseIn(int days, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'In $days days',
      one: 'Tomorrow',
      zero: 'Today',
    );
    return '$_temp0 ($date)';
  }

  @override
  String get calendarReleaseCinema => 'Cinema';

  @override
  String get calendarReleaseDigital => 'Digital';

  @override
  String get calendarReleasePhysical => 'Physical';

  @override
  String get upcomingCalendars => 'Upcoming Calendars';

  @override
  String get upcomingCalendarsDescription =>
      'Choose what the Radarr and Sonarr rows show.';

  @override
  String get radarrCalendarShowCinema => 'Show Upcoming Cinema Releases';

  @override
  String get radarrCalendarShowDigital => 'Show Upcoming Digital Releases';

  @override
  String get radarrCalendarShowPhysical => 'Show Upcoming Physical Releases';

  @override
  String get calendarShowReleaseDate => 'Show Release Date on Home Screen';

  @override
  String get radarrCalendarHideDownloaded =>
      'Hide Movies Already on the Server';

  @override
  String get sonarrCalendarShowEpisodeInfo => 'Display Episode Information';

  @override
  String get sonarrCalendarHideDownloaded =>
      'Hide Episodes Already on the Server';

  @override
  String get mergeRadarrSonarrCalendars => 'Merge Sonarr and Radarr Calendars';

  @override
  String get moveUp => 'Move Up';

  @override
  String get moveDown => 'Move Down';

  @override
  String get buttonOrderHint =>
      'Use the arrows to change the order. On a remote, left and right move the highlighted button. Switching one off drops it below the rest.';

  @override
  String get buttonShownInSyncPlayGroup =>
      'Only shows while you\'re in a watch party';

  @override
  String get orientationLock => 'Orientation Lock';

  @override
  String get fullscreen => 'Fullscreen';

  @override
  String get audioBehavior => 'Audio Behavior';

  @override
  String get downmixToStereo => 'Downmix to Stereo';

  @override
  String get defaultAudioLanguage => 'Default Audio Language';

  @override
  String get fallbackAudioLanguage => 'Fallback Audio Language';

  @override
  String get preferDefaultAudioTrack => 'Prefer Default Audio Track';

  @override
  String get preferFileDefaultAudioTrackDescription =>
      'Pick the track the file marks as default before matching languages.';

  @override
  String get preferAudioDescription => 'Prefer Audio Description Tracks';

  @override
  String get preferAudioDescriptionDescription =>
      'Prefer audio description tracks over normal tracks.';

  @override
  String get autoServerDefault => 'Auto (Server Default)';

  @override
  String get english => 'English';

  @override
  String get spanish => 'Spanish';

  @override
  String get french => 'French';

  @override
  String get german => 'German';

  @override
  String get italian => 'Italian';

  @override
  String get portuguese => 'Portuguese';

  @override
  String get japanese => 'Japanese';

  @override
  String get korean => 'Korean';

  @override
  String get chinese => 'Chinese';

  @override
  String get russian => 'Russian';

  @override
  String get arabic => 'Arabic';

  @override
  String get hindi => 'Hindi';

  @override
  String get dutch => 'Dutch';

  @override
  String get swedish => 'Swedish';

  @override
  String get norwegian => 'Norwegian';

  @override
  String get danish => 'Danish';

  @override
  String get finnish => 'Finnish';

  @override
  String get polish => 'Polish';

  @override
  String get ac3Passthrough => 'AC3 Passthrough';

  @override
  String get dtsPassthrough => 'DTS Passthrough';

  @override
  String get trueHdSupport => 'TrueHD Support';

  @override
  String get enableDtsPassthrough =>
      'Bitstream DTS audio to AVR only; requires receiver support and DTS source track';

  @override
  String get settingsAudioFallbackCodec => 'Audio Fallback Codec';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'Select the target format to transcode multi-channel audio when the source stream cannot be direct-played or passed through.';

  @override
  String get transcodeAudioCodecs => 'Transcode Audio Codecs';

  @override
  String get transcodeAudioCodecsDescription =>
      'The server converts audio in these formats instead of sending it as is.';

  @override
  String get settingsAudioFallbackCodecAuto => 'Auto Detect\n(Recommended)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(Default)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(Stereo Only)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(Efficient)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(Lossless)';

  @override
  String get settingsMaxAudioChannels => 'Max Audio Channels';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'Configure the maximum channels of your audio setup. Multichannel streams exceeding this limit will downmix or transcode.';

  @override
  String get settingsMaxAudioChannelsAuto => 'Auto Detect\n(Hardware Default)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 Mono';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 Stereo';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 Surround';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 Quadraphonic';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 Surround';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 Surround';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 Surround';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 Surround';

  @override
  String get settingsAudioPassthroughAdvanced => 'Passthrough (Advanced)';

  @override
  String get settingsAudioCodecPassthrough => 'Codec Passthrough';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'Enable only formats your AVR or HDMI sink supports.';

  @override
  String get settingsAudioEac3Passthrough => 'EAC3 Passthrough';

  @override
  String get settingsAudioDtsCorePassthrough => 'DTS Core Passthrough';

  @override
  String get settingsAudioDtsHdPassthrough => 'DTS-HD MA Passthrough';

  @override
  String get settingsAudioPassthroughMode => 'Passthrough';

  @override
  String get settingsAudioPassthroughModeDescription =>
      'How compressed surround sound reaches your TV or receiver.';

  @override
  String get settingsAudioDelayDecoded => 'Audio Delay (Decoded)';

  @override
  String get settingsAudioDelayDecodedDescription =>
      'Applied to every video when this device decodes the audio. Negative plays the sound earlier.';

  @override
  String get settingsAudioDelayPassthrough => 'Audio Delay (Passthrough)';

  @override
  String get settingsAudioDelayPassthroughDescription =>
      'Applied to every video when the audio is passed through to your TV or receiver. Negative plays the sound earlier.';

  @override
  String get settingsAudioPassthroughModeDisabled =>
      'Disabled (always decode on this device)';

  @override
  String get settingsAudioPassthroughModeAuto =>
      'Auto (match detected device support)';

  @override
  String get settingsAudioPassthroughModeManual =>
      'Manual (choose formats below)';

  @override
  String get settingsAudioPassthroughSystemNote =>
      'Your Apple device decides on its own which audio reaches your receiver untouched. DTS and TrueHD are always decoded on the device first.';

  @override
  String get settingsAudioPassthroughOutput => 'Passthrough Output';

  @override
  String get settingsAudioPassthroughOutputDescription =>
      'Who packs bitstreams for the HDMI link. Try the app packer if passthrough is silent or glitchy on this device.';

  @override
  String get settingsAudioPassthroughOutputPlatform =>
      'Automatic, system packer (AudioTrack RAW)';

  @override
  String get settingsAudioPassthroughOutputIec => 'App packer (AudioTrack IEC)';

  @override
  String get settingsAudioPassthroughOutputIecLabel => 'App (IEC)';

  @override
  String get settingsAudioPassthroughOutputIecTrueHd =>
      'App packer for TrueHD only';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdLabel =>
      'App (TrueHD only)';

  @override
  String get settingsAudioPassthroughOutputPlatformHint =>
      'Works with most TVs and receivers. Start here.';

  @override
  String get settingsAudioPassthroughOutputIecHint =>
      'Try this if passthrough is silent or glitchy with Automatic.';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdHint =>
      'Try this if TrueHD plays without Atmos on Automatic, but other formats won\'t start with the app packer.';

  @override
  String get settingsAudioPassthroughFallback => 'Decode Silent Passthrough';

  @override
  String get settingsAudioPassthroughFallbackDescription =>
      'If the output can\'t play a passthrough track and stays silent, decode it on this device instead.';

  @override
  String get settingsDownmixToStereoDescription =>
      'Mix all decoded audio down to two channels.';

  @override
  String get settingsAudioEac3IncludesAtmos =>
      'Bitstream E-AC-3, including Dolby Atmos (JOC).';

  @override
  String get settingsAudioDtsHdIncludesDtsX =>
      'Bitstream DTS-HD, including DTS:X.';

  @override
  String get settingsAudioTrueHdIncludesAtmos =>
      'Bitstream TrueHD, including Dolby Atmos.';

  @override
  String get settingsAudioTrueHdPassthrough => 'TrueHD Passthrough';

  @override
  String get settingsDetectedAudioCapabilities => 'Detected Audio Capabilities';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'No runtime capability snapshot available yet.';

  @override
  String get settingsAudioRouteLabel => 'Route';

  @override
  String get settingsAudioDecodeLabel => 'Decode';

  @override
  String get settingsAudioPassthroughLabel => 'Passthrough';

  @override
  String get settingsAudioHdRoute => 'HD audio route';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'Speaker';

  @override
  String get settingsAudioRouteHeadphones => 'Headphones';

  @override
  String settingsAudioPcmChannels(int count) {
    return '${count}ch PCM';
  }

  @override
  String get nightMode => 'Night Mode';

  @override
  String get compressDynamicRange => 'Compress dynamic range';

  @override
  String get advancedMpv => 'Advanced mpv';

  @override
  String get enableCustomMpvConf => 'Enable Custom mpv.conf';

  @override
  String get applyMpvConfBeforePlayback =>
      'Apply a user-specified mpv.conf before playback starts';

  @override
  String get unsafeAdvancedMpvOptions => 'Unsafe Advanced mpv Options';

  @override
  String get unsafeMpvOptionsDescription =>
      'Allow a wider set of mpv options. May break playback behavior.';

  @override
  String get hardwareDecoding => 'Hardware Decoding';

  @override
  String get hardwareDecodingSubtitle =>
      'May improve performance but can cause playback issues on some devices.';

  @override
  String get nextUpAndQueuing => 'Next Up & Queuing';

  @override
  String get nextUpDisplay => 'Next Up Display';

  @override
  String get extended => 'Extended';

  @override
  String get minimal => 'Minimal';

  @override
  String get nextUpTimeout => 'Next Up Timeout';

  @override
  String secondsValue(int value) {
    return '${value}s';
  }

  @override
  String get mediaQueuing => 'Media Queuing';

  @override
  String get autoQueueNextEpisodes => 'Auto-queue next episodes';

  @override
  String get stillWatchingPrompt => 'Still Watching Prompt';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return 'After $episodes episodes / ${hours}h';
  }

  @override
  String get resumeAndSkip => 'Resume & Skip';

  @override
  String get resumeRewind => 'Resume Rewind';

  @override
  String get unpauseRewind => 'Unpause Rewind';

  @override
  String get fiveSeconds => '5 seconds';

  @override
  String get tenSeconds => '10 seconds';

  @override
  String get fifteenSeconds => '15 seconds';

  @override
  String get thirtySeconds => '30 seconds';

  @override
  String get skipBackLength => 'Skip Back Length';

  @override
  String get skipForwardLength => 'Skip Forward Length';

  @override
  String get customMpvConfPath => 'Custom mpv.conf Path';

  @override
  String get notSetMpvConf =>
      'Not set. Moonfin will try a default mpv.conf in app/data folders.';

  @override
  String get selectMpvConf => 'Select mpv.conf';

  @override
  String get pathToMpvConf => '/path/to/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'Style settings (size, color, offset) apply to text-based subtitles (SRT, VTT, TTML). ASS/SSA subtitles use their own embedded styling unless \"ASS/SSA Direct Play\" is turned off. Bitmap subtitles (PGS, DVB, VobSub) cannot be restyled.';

  @override
  String get defaultSubtitleLanguage => 'Default Subtitle Language';

  @override
  String get subtitleDownloadLanguages => 'Subtitle Download Languages';

  @override
  String get subtitleDownloadLanguagesDescription =>
      'Languages to search when downloading subtitles, up to 5. Auto searches one language picked from your default subtitle language or the video.';

  @override
  String get preferredSecondarySubtitleLanguage =>
      'Preferred Secondary Subtitle Language';

  @override
  String get secondarySubtitlesEnabledSubtitle =>
      'Show a second subtitle track at the same time. The subtitle menu then asks for the primary or secondary track first';

  @override
  String get defaultToNoSubtitles => 'Default to No Subtitles';

  @override
  String get turnOffSubtitlesByDefault => 'Turn off subtitles by default';

  @override
  String get subtitleSize => 'Subtitle Size';

  @override
  String get primarySubtitleSlot => 'Primary Track';

  @override
  String get secondarySubtitleSlot => 'Secondary Track';

  @override
  String get secondarySubtitleTrack => 'Secondary Subtitles';

  @override
  String get secondaryDelayAdjustment => 'Secondary Delay Adjustment';

  @override
  String decreaseValue(String setting) {
    return 'Decrease $setting';
  }

  @override
  String increaseValue(String setting) {
    return 'Increase $setting';
  }

  @override
  String get textFillColor => 'Text Fill Color';

  @override
  String get backgroundColor => 'Background Color';

  @override
  String get textStrokeColor => 'Text Stroke Color';

  @override
  String get subtitleCustomization => 'Subtitle Customization';

  @override
  String get subtitleCustomizationDescription =>
      'Customize subtitle appearance';

  @override
  String get subtitleMode => 'Subtitle Mode';

  @override
  String get subtitleModeFlagged => 'Flagged';

  @override
  String get subtitleModeAlways => 'Always';

  @override
  String get subtitleModeForeign => 'Foreign';

  @override
  String get subtitleModeForced => 'Forced';

  @override
  String get subtitleModeFlaggedDescription =>
      'Plays tracks internally flagged in the media file\'s metadata as \"default\" or \"forced\".';

  @override
  String get subtitleModeAlwaysDescription =>
      'Automatically loads and displays subtitles every time a video starts.';

  @override
  String get subtitleModeForeignDescription =>
      'Automatically turns on subtitles if the default audio track is in a foreign language.';

  @override
  String get subtitleModeForcedDescription =>
      'Only loads subtitles explicitly tagged with the forced metadata flag.';

  @override
  String get subtitleModeNoneDescription =>
      'Completely disables automatic subtitle loading.';

  @override
  String get fallbackSubtitleLanguage => 'Fallback Subtitle Language';

  @override
  String get subtitleStream => 'Subtitle Stream';

  @override
  String get subtitlePreviewText =>
      'The quick brown fox jumps over the lazy dog';

  @override
  String get verticalOffset => 'Vertical Offset';

  @override
  String get pgsDirectPlay => 'PGS Direct Play';

  @override
  String get directPlayPgsSubtitles => 'Direct play PGS subtitles';

  @override
  String get assSsaDirectPlay => 'ASS/SSA Direct Play';

  @override
  String get directPlayAssSsaSubtitles => 'Direct play ASS/SSA subtitles';

  @override
  String get white => 'White';

  @override
  String get black => 'Black';

  @override
  String get yellow => 'Yellow';

  @override
  String get green => 'Green';

  @override
  String get cyan => 'Cyan';

  @override
  String get red => 'Red';

  @override
  String get transparent => 'Transparent';

  @override
  String get semiTransparentBlack => 'Semi-transparent Black';

  @override
  String get semiTransparentWhite => 'Semi-transparent White';

  @override
  String get lightGray => 'Light Gray';

  @override
  String get darkGray => 'Dark Gray';

  @override
  String get blue => 'Blue';

  @override
  String get magenta => 'Magenta';

  @override
  String get global => 'Global';

  @override
  String get desktop => 'Desktop';

  @override
  String get mobile => 'Mobile';

  @override
  String get tv => 'TV';

  @override
  String loadedProfileSettings(String profile) {
    return 'Loaded $profile profile settings.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return 'Failed to load $profile profile settings.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'Synced local settings to $profile profile.';
  }

  @override
  String get syncing => 'Syncing...';

  @override
  String resetProfileTitle(String profile) {
    return 'Reset $profile?';
  }

  @override
  String resetProfileDescription(String profile) {
    return 'This deletes the $profile profile from the server and puts every synced setting on this device back to its default.';
  }

  @override
  String get resetGlobalProfileDescription =>
      'This deletes every saved profile from the server and puts every synced setting on this device back to its default.';

  @override
  String profileReset(String profile) {
    return 'Reset $profile profile to defaults.';
  }

  @override
  String get resetRatingsTitle => 'Reset ratings?';

  @override
  String get resetRatingsDescription =>
      'This puts every ratings setting back to its default, including which sources show and the order they appear in.';

  @override
  String get ratingsReset => 'Reset ratings to defaults.';

  @override
  String failedToResetProfile(String profile) {
    return 'Failed to reset $profile profile.';
  }

  @override
  String get profileSyncHidden => 'Profile Sync Hidden';

  @override
  String get enablePluginSyncDescription =>
      'Enable Server Plugin Sync in Plugin settings to show profile controls here.';

  @override
  String get quality => 'Quality';

  @override
  String get defaultDownloadQuality => 'Default Download Quality';

  @override
  String get network => 'Network';

  @override
  String get wifiOnlyDownloads => 'WiFi-Only Downloads';

  @override
  String get tvOfflineDownloads => 'Enable Offline Downloads';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Show download actions on item pages';

  @override
  String get reportDownloadsActivity => 'Show Downloads on the Server';

  @override
  String get reportDownloadsActivitySubtitle =>
      'Let the server admin see your transcoded downloads in the dashboard';

  @override
  String get onlyDownloadOnWifi => 'Only download when connected to WiFi';

  @override
  String get storage => 'Storage';

  @override
  String get storageUsed => 'Storage Used';

  @override
  String get manage => 'Manage';

  @override
  String get calculating => 'Calculating...';

  @override
  String get downloadLocation => 'Download Location';

  @override
  String get defaultLabel => 'Default';

  @override
  String get sdCard => 'SD card';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android only lets Moonfin write to the folders it owns, and this device has no removable storage. Turn on Save to Downloads folder above to keep downloads somewhere other apps can reach.';

  @override
  String get saveToDownloadsFolder => 'Save to Downloads Folder';

  @override
  String get downloadsVisibleToOtherApps =>
      'Downloads/Moonfin — visible to other apps';

  @override
  String get dangerZone => 'Danger Zone';

  @override
  String get clearAllDownloads => 'Clear All Downloads';

  @override
  String get original => 'Original';

  @override
  String get changeDownloadLocation => 'Change Download Location';

  @override
  String get changeDownloadLocationDescription =>
      'New downloads will be saved to the selected folder. Existing downloads will remain in their current location and can be managed from Storage settings.';

  @override
  String get confirm => 'Confirm';

  @override
  String get cannotWriteToFolder =>
      'Cannot write to selected folder. Please choose a different location or grant storage permissions.';

  @override
  String get saveToDownloadsFolderQuestion => 'Save to Downloads folder?';

  @override
  String get saveToDownloadsFolderDescription =>
      'Downloaded media will be saved to Downloads/Moonfin on your device. These files will be visible to other apps such as your gallery or music player.\n\nExisting downloads will remain in their current location.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Transcoding: Time Remaining Unavailable';

  @override
  String get enable => 'Enable';

  @override
  String get clearAllDownloadsWarning =>
      'This will delete all downloaded media and cannot be undone.';

  @override
  String get clearAll => 'Clear All';

  @override
  String get navigationStyle => 'Navigation Style';

  @override
  String get topBar => 'Top Bar';

  @override
  String get leftSidebar => 'Left Sidebar';

  @override
  String get showShuffleButton => 'Show Surprise Me Button';

  @override
  String get showGenresButton => 'Show Genres Button';

  @override
  String get showFavoritesButton => 'Show Favorites Button';

  @override
  String get showLiveTvButton => 'Show Live TV Button';

  @override
  String get showDownloadsButton => 'Show Downloads Button';

  @override
  String get showLibrariesInButton => 'Show Libraries Button';

  @override
  String get showLibrariesIndividually => 'Show Libraries Individually';

  @override
  String get showLibrariesIndividuallySubtitle =>
      'Show each library as its own button in the navigation bar instead of in the Libraries menu';

  @override
  String get navbarAlwaysExpanded => 'Always Expand Navbar Labels';

  @override
  String get showSeerrButton => 'Show Seerr Button';

  @override
  String get navbarOpacity => 'Navbar Opacity';

  @override
  String get navbarColor => 'Navbar Color';

  @override
  String get mediaBarOverlayColor => 'Overlay Color';

  @override
  String get mediaBarOverlayOpacity => 'Overlay Opacity';

  @override
  String get gray => 'Gray';

  @override
  String get darkBlue => 'Dark Blue';

  @override
  String get purple => 'Purple';

  @override
  String get teal => 'Teal';

  @override
  String get navy => 'Navy';

  @override
  String get charcoal => 'Charcoal';

  @override
  String get brown => 'Brown';

  @override
  String get darkRed => 'Dark Red';

  @override
  String get darkGreen => 'Dark Green';

  @override
  String get slate => 'Slate';

  @override
  String get indigo => 'Indigo';

  @override
  String get libraryDisplay => 'Library Display';

  @override
  String get posterLabel => 'Poster';

  @override
  String get thumbnailLabel => 'Thumbnail';

  @override
  String get bannerLabel => 'Banner';

  @override
  String get overridePerLibrarySettings => 'Override Per-Library Settings';

  @override
  String get applyImageTypeToAllLibraries =>
      'Apply image type to all libraries';

  @override
  String get multiServerLibraries => 'Multi-Server Libraries';

  @override
  String get showLibrariesFromAllServers =>
      'Show libraries from all connected servers';

  @override
  String get mergeLibrariesByType => 'Merge Movie and TV Show Libraries';

  @override
  String get mergeLibrariesByTypeDescription =>
      'With multi-server libraries on, show one Movies library and one TV Shows library for all servers. A title several servers hold is listed once.';

  @override
  String mergedServerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'On $count servers',
    );
    return '$_temp0';
  }

  @override
  String mergedCopiesNotChanged(String servers) {
    return 'Not changed on $servers';
  }

  @override
  String get recentlyAddedAndReleased => 'Recently Added and Released';

  @override
  String get hideWatchedInRecentRows => 'Hide Watched';

  @override
  String get hideWatchedInRecentRowsDescription =>
      'Hide watched content from Recently Added and Recently Released home rows.';

  @override
  String get mergeRecentRowsByType => 'Merge Recent Rows by Type';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Combine separate libraries of the same type for Recently Added and Recently Released home rows.';

  @override
  String get libraryView => 'Library View';

  @override
  String get libraryStyle => 'Video Library Style';

  @override
  String get libraryStyleDescription =>
      'Classic is the original header with icon buttons. Modern puts search and labeled sort, group and filter buttons in one bar. Docked moves the controls and the letters into a side panel.';

  @override
  String get libraryStyleDescriptionPhone =>
      'Classic is the original header with icon buttons. Modern adds labeled sort, group and filter chips under the search. Docked keeps the controls in a bar at the bottom of the screen.';

  @override
  String get libraryStyleClassic => 'Classic';

  @override
  String get libraryStyleModern => 'Modern';

  @override
  String get libraryStyleDocked => 'Docked';

  @override
  String get bookLibraryStyle => 'Book Library Style';

  @override
  String get bookLibraryStyleDescription =>
      'Classic is the original shelves under a featured title. Reading Room leads with what you\'re reading on large cards. Bookstore browses the whole library in a grid.';

  @override
  String get bookLibraryStyleClassic => 'Classic';

  @override
  String get bookLibraryStyleReadingRoom => 'Reading Room';

  @override
  String get bookLibraryStyleBookstore => 'Bookstore';

  @override
  String get musicLibraryStyle => 'Music Library Style';

  @override
  String get musicLibraryStyleDescription =>
      'Classic is the original rows under a Jump Back In card. Quick Access starts with a grid of your recent albums and playlists. Immersive leads with the album you\'re listening to.';

  @override
  String get musicLibraryStyleClassic => 'Classic';

  @override
  String get musicLibraryStyleQuickAccess => 'Quick Access';

  @override
  String get musicLibraryStyleImmersive => 'Immersive';

  @override
  String get jumpBackIn => 'Jump Back In';

  @override
  String get yourPlaylists => 'Your Playlists';

  @override
  String get fromThisAlbum => 'From This Album';

  @override
  String get searchMusic => 'Search Music';

  @override
  String bookSeriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count series',
      one: '1 series',
    );
    return '$_temp0';
  }

  @override
  String bookInProgressCount(int count) {
    return '$count in progress';
  }

  @override
  String bookBrowseAllTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Browse all $count titles',
      one: 'Browse 1 title',
    );
    return '$_temp0';
  }

  @override
  String get searchBooks => 'Search books';

  @override
  String get libraryShowLabel => 'Show';

  @override
  String get libraryAToZ => 'A to Z';

  @override
  String get libraryJumpToLetter => 'Jump to letter';

  @override
  String get groupItemsIntoCollections => 'Group Items into Collections';

  @override
  String get hideCollectionAssociatedItems =>
      'Hide Collection associated library items when browsing libraries';

  @override
  String get groupItemsIntoCollectionsDialogTitle => 'Library Grouping Notice';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'To use this setting, please ensure the \"Group movies into collections\" and/or \"Group shows into collections\" Library settings are enabled under your library\'s Display settings on your Jellyfin or Emby server.';

  @override
  String get libraryVisibility => 'Library Visibility';

  @override
  String get libraryVisibilityDescription =>
      'Toggle home page visibility per library. Restart Moonfin for changes to take effect.';

  @override
  String get showInNavigation => 'Show in navigation';

  @override
  String get showInLatestMedia => 'Show in recently added/released media';

  @override
  String get libraryOrder => 'Library Order';

  @override
  String get libraryOrderSubtitle => 'Choose the order of your libraries';

  @override
  String get libraryOrderDescription =>
      'Your libraries appear in this order on My Media, the recently added rows and the navigation bar. The order is saved to your server account, so other apps you sign in to use it too.';

  @override
  String get libraryOrderTvHint =>
      'Press left or right to move the highlighted library.';

  @override
  String get libraryOrderSaveFailed => 'Couldn\'t save the library order';

  @override
  String get sourceLibraries => 'Source Libraries';

  @override
  String get sourceCollections => 'Source Collections';

  @override
  String get excludedGenres => 'Excluded Genres';

  @override
  String get selectAll => 'Select All';

  @override
  String itemsSelected(int count) {
    return '$count selected';
  }

  @override
  String get mediaBar => 'Media Bar';

  @override
  String get mediaSources => 'Media Sources';

  @override
  String get behavior => 'Behavior';

  @override
  String get seconds => 'seconds';

  @override
  String get mediaBarMode => 'Media Bar Style';

  @override
  String get mediaBarModeDescription =>
      'Choose between various media bar styles, or turn the media bar off';

  @override
  String get peekHomeRows => 'Peek Home Rows';

  @override
  String get peekHomeRowsDescription =>
      'Show the top half of the first row along the bottom of the media bar';

  @override
  String get mediaBarModeMoonfin => 'Moonfin';

  @override
  String get mediaBarModeMakd => 'MakD';

  @override
  String get mediaBarModeOff => 'Off';

  @override
  String get mediaBarModeBookshelf => 'Bookshelf';

  @override
  String get mediaBarModeGallery => 'Gallery';

  @override
  String get mediaBarModeBanner => 'Banner';

  @override
  String get mediaBarModeAya => 'Aya';

  @override
  String get enableMediaBar => 'Enable Media Bar';

  @override
  String get showFeaturedContentSlideshow =>
      'Show featured content slideshow on home';

  @override
  String get contentType => 'Content Type';

  @override
  String get mediaBarSourceType => 'Source';

  @override
  String get mediaBarSourceRandom => 'Random';

  @override
  String get mediaBarSortOrder => 'Sort Order';

  @override
  String get mediaBarSortOrderDescription =>
      'Order in which selected media bar slides are displayed';

  @override
  String get mediaBarSortDefault => 'Source Default';

  @override
  String get mediaBarSortRandom => 'Random';

  @override
  String get mediaBarSortDateAddedNewest => 'Date Added (Newest First)';

  @override
  String get mediaBarSortDateAddedOldest => 'Date Added (Oldest First)';

  @override
  String get mediaBarSortReleaseDateNewest => 'Release Date (Newest First)';

  @override
  String get mediaBarSortReleaseDateOldest => 'Release Date (Oldest First)';

  @override
  String get mediaBarNewReleaseBanner => 'New Release Banner';

  @override
  String get mediaBarNewReleaseDaysDescription =>
      'How long after an episode airs it still counts as new.';

  @override
  String get mediaBarNewSeries => 'New Series';

  @override
  String get mediaBarNewSeason => 'New Season';

  @override
  String get mediaBarNewEpisode => 'New Episode';

  @override
  String get mediaBarNewEpisodes => 'New Episodes';

  @override
  String get mediaBarNewMovie => 'New Movie';

  @override
  String get mediaBarNewReleasesSection => 'New Releases';

  @override
  String get mediaBarSourceNewReleasesAll => 'New Releases';

  @override
  String get mediaBarNewReleaseBannerAllDescription =>
      'Flag new series, seasons, episodes and movies.';

  @override
  String get mediaBarNewReleaseKinds => 'Labels';

  @override
  String get mediaBarNewEpisodeDays => 'New Episode Window';

  @override
  String get mediaBarNewMovieDays => 'New Movie Window';

  @override
  String get mediaBarNewMovieDaysDescription =>
      'How long a movie stays new after it comes out. Theatrical movies often reach servers a while after their release, so give it longer than for episodes.';

  @override
  String get mediaBarNewMovieDetail => 'Show Tagline';

  @override
  String get mediaBarNewMovieDetailDescription =>
      'Under New Movie, show the movie\'s tagline. With none, the label stays on its own.';

  @override
  String get mediaBarFollowedFirst => 'Followed Series First';

  @override
  String get mediaBarFollowedFirstDescription =>
      'Series you\'ve started or marked as favorite come first.';

  @override
  String get moviesAndTvShows => 'Movies & TV Shows';

  @override
  String get moviesOnly => 'Movies Only';

  @override
  String get tvShowsOnly => 'TV Shows Only';

  @override
  String get itemCount => 'Item Count';

  @override
  String get noneSelected => 'None selected';

  @override
  String get noneExcluded => 'None excluded';

  @override
  String get autoAdvance => 'Auto Advance';

  @override
  String get autoAdvanceSlides => 'Automatically advance to next slide';

  @override
  String get autoAdvanceInterval => 'Auto Advance Interval';

  @override
  String get trailerPreview => 'Trailer Preview';

  @override
  String get autoPlayTrailers =>
      'Auto-play trailers in the media bar after 3 seconds';

  @override
  String get trailerAudio => 'Trailer Audio';

  @override
  String get enableTrailerAudio => 'Enable audio for trailers in media bar';

  @override
  String get trailerVolume => 'Trailer Volume';

  @override
  String get trailerVolumeDescription => 'How loud media bar trailers play';

  @override
  String get trailerCaptions => 'Trailer Captions';

  @override
  String get trailerCaptionsDescription => 'Show captions on YouTube trailers';

  @override
  String get episodePreview => 'Episode Preview';

  @override
  String get mediaPreview => 'Media Preview';

  @override
  String get episodePreviewDescription =>
      'Play a 30-second inline preview on focused, hovered, or long-pressed cards';

  @override
  String get mediaPreviewDescription =>
      'Play a 30-second inline preview on focused, hovered, or long-pressed cards';

  @override
  String get previewAudio => 'Preview Audio';

  @override
  String get enablePreviewAudio => 'Enable audio for media previews';

  @override
  String get previewVolume => 'Preview Volume';

  @override
  String get previewVolumeDescription =>
      'How loud media previews on cards play';

  @override
  String get latestMedia => 'Recently Added Media';

  @override
  String get recentlyReleased => 'Recently Released';

  @override
  String get recentlyReleasedSeriesType => 'Recently Released Series Sort By';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Sort Recently Released Series home rows by series, latest season, or latest episode air date';

  @override
  String get myMedia => 'My Media';

  @override
  String get myMediaSmall => 'My Media (Small)';

  @override
  String get continueWatching => 'Continue Watching';

  @override
  String get resumeAudio => 'Resume Audio';

  @override
  String get resumeBooks => 'Resume Books';

  @override
  String get activeRecordings => 'Active Recordings';

  @override
  String get playlists => 'Playlists';

  @override
  String get liveTV => 'Live TV';

  @override
  String get favoriteChannels => 'Favorite Channels';

  @override
  String get resetToDefaults => 'Reset to defaults';

  @override
  String get homeRowPosterSize => 'Home Row Poster Size';

  @override
  String get configureImageTypeForEachRow =>
      'Configure image type for each enabled home row';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'Merge Continue Watching and Next Up';

  @override
  String get combineBothRows => 'Combine both rows into a single home section';

  @override
  String get continueWatchingDefaultAction => 'Default Action';

  @override
  String get continueWatchingDefaultActionDescription =>
      'What selecting a Continue Watching or Next Up item does';

  @override
  String get goToDetailsScreen => 'Go to Details';

  @override
  String get playImmediately => 'Play immediately';

  @override
  String get nextUpMaxDays => 'Max days in Next Up';

  @override
  String get nextUpMaxDaysDescription =>
      'How long a show stays in Next Up after you last watched it';

  @override
  String daysValue(int days) {
    return '$days days';
  }

  @override
  String get fullScreenRows => 'Expanded Rows';

  @override
  String get fullScreenRowsDescription => 'Limit home rows to 1 row per screen';

  @override
  String get homeRowsPadding => 'Row Padding';

  @override
  String get homeRowsPaddingDescription =>
      'Customize padding between home rows';

  @override
  String get homeRowsPaddingClassic => 'Classic Row Padding';

  @override
  String get homeRowsPaddingModern => 'Modern Row Padding';

  @override
  String get homeRowsGenresAndStudios => 'Genres and Studios';

  @override
  String get homeRowsExternalLists => 'External Lists';

  @override
  String get homeRowsStreamingServices => 'Streaming Services';

  @override
  String get perRowSettings => 'Per-Row Settings';

  @override
  String get autoLogin => 'Auto Login';

  @override
  String get lastUser => 'Last User';

  @override
  String get currentUser => 'Current User';

  @override
  String get alwaysAuthenticate => 'Always Authenticate';

  @override
  String get requirePasswordWithToken =>
      'Require password even with stored token';

  @override
  String get confirmExit => 'Confirm Exit';

  @override
  String get showConfirmationBeforeExiting =>
      'Show confirmation before exiting';

  @override
  String get blockContentWithRatings =>
      'Block content with the following ratings:';

  @override
  String get noContentRatingsFound =>
      'No content ratings were found on this server yet.';

  @override
  String get couldNotLoadServerRatings =>
      'Could not load server ratings. Showing saved ratings only.';

  @override
  String get couldNotRefreshRatings =>
      'Could not refresh ratings from server. Showing saved ratings.';

  @override
  String get enablePinCode => 'Enable PIN Code';

  @override
  String get pinSynced => 'PIN synced';

  @override
  String get pinResetFailed =>
      'The PIN on the server could not be cleared. If it is still set, ask a server administrator to remove it.';

  @override
  String get requirePinToAccess => 'Require a PIN to access your account';

  @override
  String get changePin => 'Change PIN';

  @override
  String get setNewPinCode => 'Set a new PIN code';

  @override
  String get removePin => 'Remove PIN';

  @override
  String get removePinProtection => 'Remove PIN code protection';

  @override
  String get screensaver => 'Screensaver';

  @override
  String get inAppScreensaver => 'In-App Screensaver';

  @override
  String get enableBuiltInScreensaver => 'Enable the built-in screensaver';

  @override
  String get mode => 'Mode';

  @override
  String get libraryArt => 'Library Art';

  @override
  String get logo => 'Logo';

  @override
  String get clock => 'Clock';

  @override
  String get timeout => 'Timeout';

  @override
  String minutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get dimmingLevel => 'Dimming Level';

  @override
  String get screensaverDuringAudio => 'Show During Music and Audiobooks';

  @override
  String get screensaverDuringAudioDescription =>
      'Let the screensaver start while audio plays, so cover art doesn\'t sit on screen for hours.';

  @override
  String get sleepAfterIdle => 'Let TV Sleep After';

  @override
  String get sleepAfterIdleDescriptionAndroid =>
      'Close Moonfin after this long without a button press so your TV\'s own screensaver and sleep timer can take over. Anything paused is stopped first, so it keeps its resume point.';

  @override
  String get sleepAfterIdleDescriptionAppleTv =>
      'After this long without a button press, hand the screen back to your Apple TV\'s own screensaver and sleep setting. Moonfin stays open, so you pick up right where you left off.';

  @override
  String get maxAgeRating => 'Max Age Rating';

  @override
  String get any => 'Any';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'Require Age Rating';

  @override
  String get onlyShowRatedContent => 'Only show rated content';

  @override
  String get displayClockDuringScreensaver =>
      'Display clock during screensaver';

  @override
  String get clockModeStatic => 'Static';

  @override
  String get clockModeBouncing => 'Bouncing';

  @override
  String get screensaverGeneralSettings => 'General Settings';

  @override
  String get screensaverVisualComponents => 'Visual Components';

  @override
  String get screensaverLibraryContent => 'Library Content';

  @override
  String get screensaverBackdrop => 'Backdrop';

  @override
  String get screensaverBackdropBlack => 'Black';

  @override
  String get screensaverBackdropMoonfin => 'Moonfin';

  @override
  String get screensaverBackdropCalm => 'Calm';

  @override
  String get screensaverBackdropNeonPulse => 'Neon Pulse';

  @override
  String get screensaverBackdropAurora => 'Aurora';

  @override
  String get screensaverAdditionalComponent => 'Additional Component';

  @override
  String get screensaverComponentMoonfinLogo => 'Moonfin Logo';

  @override
  String get screensaverComponentRunner => 'Runner';

  @override
  String get screensaverComponentMovement => 'Component Movement';

  @override
  String get screensaverComponentPosition => 'Component Position';

  @override
  String get screensaverComponentSize => 'Component Size';

  @override
  String get screensaverSourceLibrariesDefault => 'All (Default)';

  @override
  String get rottenTomatoesCritics => 'Rotten Tomatoes (Critics)';

  @override
  String get rottenTomatoesAudience => 'Rotten Tomatoes (Audience)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'Metacritic';

  @override
  String get metacriticUser => 'Metacritic (User)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'Letterboxd';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'AniList';

  @override
  String get communityRating => 'Community Rating';

  @override
  String get ratings => 'Ratings';

  @override
  String get additionalRatings => 'Additional Ratings';

  @override
  String get mdblistWatchingNow => 'Watching on MDBList';

  @override
  String watchingNowWatchersCount(int count) {
    return '$count watching';
  }

  @override
  String watchingNowLiveSummary(String users, String movies, String shows) {
    return '$users watching now · $movies movies · $shows shows';
  }

  @override
  String watchingNowLiveSummaryToday(
    String users,
    String movies,
    String shows,
  ) {
    return '$users watched today · $movies movies · $shows shows';
  }

  @override
  String get showMdbListAndTmdbRatings => 'Show MDBList and TMDB ratings';

  @override
  String get ratingLabels => 'Rating Labels';

  @override
  String get showLabelsNextToIcons => 'Show labels next to rating icons';

  @override
  String get ratingBadges => 'Rating Badges';

  @override
  String get showDecorativeBadges => 'Show decorative badges behind ratings';

  @override
  String get episodeRatings => 'Episode Ratings';

  @override
  String get showRatingsOnEpisodes => 'Show ratings on individual episodes';

  @override
  String get ratingSources => 'Rating Sources';

  @override
  String get ratingSourcesDescription =>
      'Enable and reorder the rating sources shown throughout the app';

  @override
  String get pluginDetected => 'Plugin Detected';

  @override
  String get pluginNotDetected => 'Plugin Not Detected';

  @override
  String get pluginNotDetectedDescription =>
      'Server plugin is not currently detected. Local settings still use their saved values or built-in defaults.';

  @override
  String get moonbaseAddress => 'Moonbase Address';

  @override
  String get pluginConnected => 'Connected';

  @override
  String pluginConnectedVersion(String version) {
    return 'Connected, version $version';
  }

  @override
  String get pluginSyncOn => 'Sync on';

  @override
  String get pluginSyncOff => 'Sync off';

  @override
  String get syncProfileDescription =>
      'This device syncs with the profile you pick until you pick another.';

  @override
  String get profileAppliesEverywhere => 'Applies everywhere';

  @override
  String get profileOverridesGlobal => 'Overrides Global';

  @override
  String get profileThisDevice => 'This device';

  @override
  String get profileLoad => 'Load';

  @override
  String get profileLoadSubtitle => 'Server to this device';

  @override
  String get profileSaveSubtitle => 'This device to server';

  @override
  String resetNamedProfile(String profile) {
    return 'Reset $profile Profile';
  }

  @override
  String get recentRequests => 'Recent Requests';

  @override
  String get recentlyAdded => 'Recently Added';

  @override
  String get trending => 'Trending';

  @override
  String get popularMovies => 'Popular Movies';

  @override
  String get movieGenres => 'Movie Genres';

  @override
  String get upcomingMovies => 'Upcoming Movies';

  @override
  String get studios => 'Studios';

  @override
  String get popularSeries => 'Popular Series';

  @override
  String get seriesGenres => 'Series Genres';

  @override
  String get upcomingSeries => 'Upcoming Series';

  @override
  String get networks => 'Networks';

  @override
  String get tags => 'Tags';

  @override
  String get genresAndTags => 'Genres and Tags';

  @override
  String get seerrDiscoveryRows => 'Seerr Discovery Rows';

  @override
  String get seerrDiscoverSliders => 'Seerr Discover Sliders';

  @override
  String get yourWatchlist => 'Your Watchlist';

  @override
  String get resetRowsToDefaults => 'Reset rows to defaults';

  @override
  String get enableSeerr => 'Enable Seerr';

  @override
  String get showSeerrInNavigation =>
      'Show Seerr in navigation (requires server plugin)';

  @override
  String get seerrUnavailable =>
      'Unavailable because server plugin Seerr support is disabled.';

  @override
  String get nsfwFilter => 'NSFW Filter';

  @override
  String get hideAdultContent => 'Hide adult content in results';

  @override
  String get showMissingCollectionItems => 'Show Missing Collection Items';

  @override
  String get showMissingCollectionItemsDesc =>
      'Include missing items on Collection pages';

  @override
  String get showSeerrAvailabilityBadges => 'Show Seerr Availability Badges';

  @override
  String get showSeerrAvailabilityBadgesDescription =>
      'Show the Seerr status on posters and seasons across the app';

  @override
  String get seerrBadgeStyle => 'Badge Style';

  @override
  String get seerrBadgeStyleDescription =>
      'Badge puts Seerr\'s dot in a corner. Banner runs the status across the top of the poster.';

  @override
  String get seerrBadgeStyleBadge => 'Badge';

  @override
  String get seerrNotificationsSection => 'Notifications';

  @override
  String get seerrNotifyNewRequestsTitle => 'New Request Notifications';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'Alert me when someone submits a request';

  @override
  String get seerrNotifyLibraryAddedTitle => 'Request Updates';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'Approved, declined, and added to your library';

  @override
  String get seerrNotifyIssuesTitle => 'Issue Updates';

  @override
  String get seerrNotifyIssuesSubtitle =>
      'New issues, replies, and resolutions';

  @override
  String get seerrNotifyNewMediaTitle => 'New Media Added';

  @override
  String get seerrNotifyNewMediaSubtitle =>
      'Anything new added to the server library';

  @override
  String get seerrTestNotification => 'Send Test Notification';

  @override
  String get seerrTestNotificationDesc =>
      'Verify in-app and background push delivery';

  @override
  String seerrTestNotificationSentBody(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString devices',
      one: '1 device',
    );
    return 'Dispatched to $_temp0.';
  }

  @override
  String get seerrTestNotificationPushDisabled =>
      'In-app notification sent. Server push is not enabled.';

  @override
  String get seerrTestNotificationFailed => 'Failed to send test notification';

  @override
  String get seerrPushServerStatus => 'Server Push';

  @override
  String get seerrPushDeviceStatus => 'Device Push';

  @override
  String get seerrPushDeviceRegistered => 'Registered';

  @override
  String get seerrPushDeviceNotRegistered => 'Not registered';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get notificationsSettingsSubtitle =>
      'Alerts from your server, quiet hours, and history';

  @override
  String get notificationsSeerrLink =>
      'Choose which request, issue, and library alerts you get';

  @override
  String get notificationsLibrarySection => 'Library';

  @override
  String get notificationsNewEpisodes => 'New Episodes';

  @override
  String get notificationsNewEpisodesDescription =>
      'Movies always notify. Shows you watch are ones you favorited or have started.';

  @override
  String get notificationsNewEpisodesAll => 'All shows';

  @override
  String get notificationsNewEpisodesWatching => 'Only shows I watch';

  @override
  String get notificationsRecordings => 'Recordings';

  @override
  String get notificationsRecordingsSubtitle =>
      'When a recording you scheduled finishes or fails';

  @override
  String get notificationsOtherSection => 'Other';

  @override
  String get quietHours => 'Quiet Hours';

  @override
  String get quietHoursSubtitle =>
      'Hold phone notifications and send one summary when they end';

  @override
  String get quietHoursStart => 'Starts';

  @override
  String get quietHoursEnd => 'Ends';

  @override
  String get notificationHistory => 'Notification History';

  @override
  String notificationHistoryUnread(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString unread',
      one: '1 unread',
      zero: 'Nothing unread',
    );
    return '$_temp0';
  }

  @override
  String get notificationHistoryEmpty => 'No notifications yet';

  @override
  String testNotificationSent(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString devices',
      one: '1 device',
    );
    return 'Sent to $_temp0.';
  }

  @override
  String testNotificationRemoved(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString devices are no longer registered and were removed.',
      one: '1 device is no longer registered and was removed.',
    );
    return '$_temp0';
  }

  @override
  String testNotificationUnreachable(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString devices couldn\'t be reached.',
      one: '1 device couldn\'t be reached.',
    );
    return '$_temp0';
  }

  @override
  String get testNotificationNoDevices =>
      'In-app notification sent. No devices are registered for push.';

  @override
  String get notificationChannelGeneral => 'General';

  @override
  String get notificationChannelRequests => 'New requests';

  @override
  String get notificationChannelRequestUpdates => 'Request updates';

  @override
  String get notificationChannelIssues => 'Issues';

  @override
  String get notificationChannelNewMedia => 'New media';

  @override
  String get notificationChannelReminders => 'Reminders';

  @override
  String get notificationChannelMessages => 'Server messages';

  @override
  String get notificationChannelWatchParty => 'Watch parties';

  @override
  String get notificationChannelRecordings => 'Recordings';

  @override
  String loggedInAs(String username) {
    return 'Logged in as: $username';
  }

  @override
  String get discoverRows => 'Seerr Discovery Page';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Enable rows to see on Seerr mainpage. Drag to reorder. Custom order syncs with Moonbase.';

  @override
  String get discoverRowsDescription =>
      'Enable rows to see on Seerr mainpage. Drag to reorder. Custom order syncs with Moonbase.';

  @override
  String get enabled => 'Enabled';

  @override
  String get hidden => 'Hidden';

  @override
  String get aboutTitle => 'About';

  @override
  String versionValue(String version) {
    return 'Version $version';
  }

  @override
  String get openSourceLicenses => 'Open Source Licenses';

  @override
  String get sourceCode => 'Source Code';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'Check for Updates Now';

  @override
  String get checksLatestDesktopRelease =>
      'Checks latest desktop release for this platform';

  @override
  String get youAreUpToDate => 'You are up to date.';

  @override
  String get couldNotCheckForUpdates =>
      'Could not check for updates right now.';

  @override
  String get noCompatibleUpdate =>
      'No compatible update package found for this platform.';

  @override
  String get updateChecksNotSupported =>
      'Update checks are not supported on this platform.';

  @override
  String get updateNotificationsDisabled =>
      'Update notifications are disabled.';

  @override
  String get pleaseWaitBeforeChecking => 'Please wait before checking again.';

  @override
  String get latestUpdateAlreadyShown => 'Latest update was already shown.';

  @override
  String get updateAvailable => 'Update available.';

  @override
  String updateAvailableVersion(String version) {
    return 'Update available: v$version';
  }

  @override
  String get updateNotifications => 'Update Notifications';

  @override
  String get showWhenUpdatesAvailable => 'Show when updates are available';

  @override
  String updateAvailableTitle(String version) {
    return 'v$version Available';
  }

  @override
  String get readReleaseNotes => 'Read Release Notes';

  @override
  String get downloadingUpdate => 'Downloading update...';

  @override
  String get updateDownloadFailed =>
      'Update download failed. Please try again.';

  @override
  String get openReleasesPage => 'Open Releases Page';

  @override
  String get navigation => 'Navigation';

  @override
  String get watchedIndicatorsBackdrops => 'Watched indicators, backdrops';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'Focus color, watched indicators, backdrops';

  @override
  String get navbarStyleToolbarAppearance =>
      'Navbar style, toolbar buttons, appearance';

  @override
  String get featuredContentAppearance => 'Featured content, appearance';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'Image Cache Limit';

  @override
  String get clearImageCache => 'Clear Image Cache';

  @override
  String get imageCacheCleared => 'Image cache cleared';

  @override
  String get clear => 'Clear';

  @override
  String get browse => 'Browse';

  @override
  String get noResults => 'No results';

  @override
  String get seerrAvailableStatus => 'Available';

  @override
  String get seerrRequestedStatus => 'Requested';

  @override
  String get seerrDownloading => 'Downloading';

  @override
  String seerrDownloadingSize(String done, String total) {
    return 'Downloading · $done / $total';
  }

  @override
  String seerrDownloadedOfTotal(String done, String total) {
    return '$done / $total';
  }

  @override
  String seerrPercentValue(int percent) {
    return '$percent%';
  }

  @override
  String seerrDownloadingPercent(int percent) {
    return 'Downloading · $percent%';
  }

  @override
  String get seerrImportingStatus => 'Importing';

  @override
  String get seerrWaitingForImport => 'Downloaded, waiting for import';

  @override
  String get seerrDownloadStalled => 'Stalled';

  @override
  String get seerrDownloadFailed => 'Download failed';

  @override
  String get seerrImportBlocked => 'Import blocked';

  @override
  String get seerrNotFoundYet => 'Not found yet';

  @override
  String get seerrSearchingIndexers => 'Searching indexers';

  @override
  String seerrNotFoundYetSearched(String when) {
    return 'Not found yet · searched $when';
  }

  @override
  String get seerrNotAvailableYet => 'Not available yet';

  @override
  String seerrAvailableOn(String date) {
    return 'Available $date';
  }

  @override
  String seerrNextEpisodeOn(String date) {
    return 'Next episode $date';
  }

  @override
  String get seerrGetDifferentRelease => 'Get a different release';

  @override
  String seerrGetDifferentReleaseConfirm(String service, String release) {
    return '$service will remove $release from the download client, block it so it isn\'t grabbed again, and search for another release.';
  }

  @override
  String seerrGetDifferentReleaseDone(String service) {
    return 'Removed. $service is searching for another release.';
  }

  @override
  String get seerrGetDifferentReleaseFailed => 'Couldn\'t remove the download';

  @override
  String itemsCount(int count) {
    return '$count Items';
  }

  @override
  String get seerrSettings => 'Seerr Settings';

  @override
  String get requestMore => 'Request More';

  @override
  String get requestMore4k => 'Request More in 4K';

  @override
  String get request => 'Request';

  @override
  String get request4k => 'Request 4K';

  @override
  String get requested4k => '4K Requested';

  @override
  String get cancelRequest => 'Cancel Request';

  @override
  String get cancelRequest4k => 'Cancel 4K Request';

  @override
  String get playInMoonfin => 'Play in Moonfin';

  @override
  String get requestedByLabel => 'Requested by';

  @override
  String requestedByName(String name) {
    return 'Requested by $name';
  }

  @override
  String get manageRequests => 'Manage Requests';

  @override
  String get watchlist => 'Watchlist';

  @override
  String get onWatchlist => 'On Watchlist';

  @override
  String get approve => 'Approve';

  @override
  String get declineAction => 'Decline';

  @override
  String get similar => 'Similar';

  @override
  String get recommendations => 'Recommendations';

  @override
  String cancelRequestForTitle(String title) {
    return 'Cancel request for \"$title\"?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return 'Cancel $count requests for \"$title\"?';
  }

  @override
  String get keep => 'Keep';

  @override
  String get removeRequest => 'Remove Request';

  @override
  String removeFailedRequestForTitle(String title) {
    return 'Your failed request for \"$title\" will be deleted. You can request it again later.';
  }

  @override
  String get removeFailedRequestRefused =>
      'The request wasn\'t removed. It was retried, or part of it arrived.';

  @override
  String removeOthersFailedRequestForTitle(String title, String name) {
    return 'The failed request for \"$title\" by $name will be deleted. They can request it again later.';
  }

  @override
  String get removeFailedRequestError =>
      'Couldn\'t remove the request. Try again.';

  @override
  String get itemNotFoundInLibrary => 'Item not found in your Moonfin library';

  @override
  String get errorSearchingLibrary => 'Error searching library';

  @override
  String budgetAmount(String amount) {
    return 'Budget: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'Revenue: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return 'Request $type';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Request 4K $type';
  }

  @override
  String get submitRequest => 'Submit Request';

  @override
  String get allSeasons => 'All Seasons';

  @override
  String get seerrSeriesContinuing =>
      'Series Continuing · Future Seasons Can Be Requested';

  @override
  String get seerrSeriesMatchDescription =>
      'We couldn\'t match this series automatically. Pick the right one below.';

  @override
  String get seerrSeriesNoMatch =>
      'We couldn\'t find a match for this series, so it can\'t be requested.';

  @override
  String get seerrSeriesMatchFailed =>
      'Sonarr couldn\'t find a match for this series, or couldn\'t be reached. Try again, or check the series on Seerr.';

  @override
  String get advancedOptions => 'Advanced Options';

  @override
  String get noServiceServersConfigured => 'No service servers configured';

  @override
  String get server => 'Server';

  @override
  String get qualityProfile => 'Quality Profile';

  @override
  String get rootFolder => 'Root Folder';

  @override
  String get showMore => 'Show More';

  @override
  String get appearances => 'Appearances';

  @override
  String get crewSection => 'Crew';

  @override
  String get noRequests => 'No requests';

  @override
  String get pendingStatus => 'Pending';

  @override
  String get declinedStatus => 'Declined';

  @override
  String get partiallyAvailable => 'Partially Available';

  @override
  String get downloadingStatus => 'Downloading';

  @override
  String get approvedStatus => 'Approved';

  @override
  String get notRequestedStatus => 'Not Requested';

  @override
  String get blocklistedStatus => 'Blocklisted';

  @override
  String get deletedStatus => 'Deleted';

  @override
  String get failedStatus => 'Failed';

  @override
  String get processingStatus => 'Processing';

  @override
  String modifiedByName(String name) {
    return 'Modified by $name';
  }

  @override
  String get completedStatus => 'Completed';

  @override
  String get requestErrorDuplicate => 'This title was already requested';

  @override
  String get requestErrorQuota => 'Request limit reached';

  @override
  String get requestErrorBlocklisted => 'This title is blocklisted';

  @override
  String get requestErrorNoSeasons => 'No seasons left to request';

  @override
  String get requestErrorPermission =>
      'You don\'t have permission to make this request';

  @override
  String get seerrRequestsTitle => 'Requests';

  @override
  String get seerrIssuesTitle => 'Issues';

  @override
  String get sortNewest => 'Newest';

  @override
  String get sortLastModified => 'Last Modified';

  @override
  String get noIssues => 'No issues';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return '$remaining of $limit movie requests remaining';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return '$remaining of $limit season requests remaining';
  }

  @override
  String partOfCollectionName(String name) {
    return 'Part of $name';
  }

  @override
  String get viewCollection => 'View Collection';

  @override
  String get requestCollection => 'Request Collection';

  @override
  String requestMoviesCount(int count) {
    return 'Request $count movies';
  }

  @override
  String requestingProgress(int current, int total) {
    return 'Requesting $current of $total...';
  }

  @override
  String requestedMoviesCount(int count) {
    return 'Requested $count movies';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return 'Requested $ok of $total movies';
  }

  @override
  String get reportIssue => 'Report Issue';

  @override
  String get issueTypeVideo => 'Video';

  @override
  String get issueTypeAudio => 'Audio';

  @override
  String get issueTypeMetadata => 'Details or artwork';

  @override
  String get issueTypeVersion => 'Wrong version or edition';

  @override
  String get issueDetailsOptional => 'Details (optional)';

  @override
  String get issueDetailsRequiredHint =>
      'Describe the issue to report it under Other.';

  @override
  String issueDetailsTooLong(int max) {
    return 'Use $max characters or fewer.';
  }

  @override
  String get issueReportPrivate =>
      'Only you and the admins can see your report.';

  @override
  String get issueReportSharedWithTracker =>
      'Only you and the admins can see your report in Silo. It\'s also sent, with your name, to the issue tracker the admins use.';

  @override
  String get issueReported => 'Issue reported';

  @override
  String get issueStatusDismissed => 'Dismissed';

  @override
  String issueReportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reports',
      one: '1 report',
    );
    return '$_temp0';
  }

  @override
  String reportedByNameAndOthers(String name, int count) {
    return 'Reported by $name and $count more';
  }

  @override
  String get issueCommentSharedWithTracker =>
      'Comments also go to the issue tracker your server\'s admins use.';

  @override
  String get withdrawIssueAction => 'Withdraw issue';

  @override
  String get withdrawIssueConfirm =>
      'Withdraw this issue? Your report and comments will be deleted.';

  @override
  String get deleteSiloIssueConfirm =>
      'Delete this issue? Its reports and timeline will be deleted. Any copy in the issue tracker stays.';

  @override
  String get issueReportDisabled => 'Issues are turned off on this server.';

  @override
  String get issueReportUnavailable =>
      'This title isn\'t available to you anymore.';

  @override
  String get issueReportQuota =>
      'You have too many open issues. You can report more once some are resolved.';

  @override
  String get issueReportLater =>
      'You can\'t report more issues right now. Try again later.';

  @override
  String get issueReportFailed => 'Couldn\'t report this issue. Try again.';

  @override
  String get issueActionFailed => 'Couldn\'t update this issue. Try again.';

  @override
  String get whatsWrong => 'What\'s wrong?';

  @override
  String get allEpisodes => 'All Episodes';

  @override
  String get episode => 'Episode';

  @override
  String get openStatus => 'Open';

  @override
  String get resolvedStatus => 'Resolved';

  @override
  String get resolveAction => 'Resolve';

  @override
  String get reopenAction => 'Reopen';

  @override
  String reportedByName(String name) {
    return 'Reported by $name';
  }

  @override
  String commentsCount(int count) {
    return '$count comments';
  }

  @override
  String get addComment => 'Add a comment';

  @override
  String get deleteIssueConfirm => 'Delete this issue?';

  @override
  String get submitReport => 'Submit Report';

  @override
  String get tmdbScore => 'TMDB Score';

  @override
  String get releaseDateLabel => 'Release Date';

  @override
  String get firstAirDateLabel => 'First Air Date';

  @override
  String get revenueLabel => 'Revenue';

  @override
  String get runtimeLabel => 'Runtime';

  @override
  String get budgetLabel => 'Budget';

  @override
  String get originalLanguageLabel => 'Original Language';

  @override
  String get seasonsLabel => 'Seasons';

  @override
  String get episodesLabel => 'Episodes';

  @override
  String get access => 'Access';

  @override
  String get add => 'Add';

  @override
  String get address => 'Address';

  @override
  String get analytics => 'Analytics';

  @override
  String get catalog => 'Catalog';

  @override
  String get content => 'Content';

  @override
  String get copy => 'Copy';

  @override
  String get create => 'Create';

  @override
  String get disable => 'Disable';

  @override
  String get done => 'Done';

  @override
  String get edit => 'Edit';

  @override
  String get encoding => 'Encoding';

  @override
  String get error => 'Error';

  @override
  String get forward => 'Forward';

  @override
  String get general => 'General';

  @override
  String get go => 'Go';

  @override
  String get install => 'Install';

  @override
  String get installed => 'Installed';

  @override
  String get interval => 'Interval';

  @override
  String get name => 'Name';

  @override
  String get networking => 'Networking';

  @override
  String get next => 'Next';

  @override
  String get path => 'Path';

  @override
  String get paused => 'Paused';

  @override
  String get permissions => 'Permissions';

  @override
  String get processing => 'Processing';

  @override
  String get profile => 'Profile';

  @override
  String get provider => 'Provider';

  @override
  String get refresh => 'Refresh';

  @override
  String get remote => 'Remote';

  @override
  String get rename => 'Rename';

  @override
  String get revoke => 'Revoke';

  @override
  String get role => 'Role';

  @override
  String get root => 'Root';

  @override
  String get run => 'Run';

  @override
  String get search => 'Search';

  @override
  String get select => 'Select';

  @override
  String get send => 'Send';

  @override
  String get sessions => 'Sessions';

  @override
  String get set => 'Set';

  @override
  String get status => 'Status';

  @override
  String get stop => 'Stop';

  @override
  String get streaming => 'Streaming';

  @override
  String get time => 'Time';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'Uninstall';

  @override
  String get up => 'Up';

  @override
  String get update => 'Update';

  @override
  String get upload => 'Upload';

  @override
  String get unmute => 'Unmute';

  @override
  String get mute => 'Mute';

  @override
  String get branding => 'Branding';

  @override
  String get adminDrawerDashboard => 'Dashboard';

  @override
  String get adminDrawerAnalytics => 'Analytics';

  @override
  String get adminDrawerSettings => 'Settings';

  @override
  String get adminDrawerBranding => 'Branding';

  @override
  String get adminDrawerUsers => 'Users';

  @override
  String get adminDrawerLibraries => 'Libraries';

  @override
  String get adminDrawerDisplay => 'Display';

  @override
  String get adminDrawerMetadata => 'Metadata';

  @override
  String get adminDrawerNfo => 'NFO Settings';

  @override
  String get adminDrawerTranscoding => 'Transcoding';

  @override
  String get adminDrawerResume => 'Resume';

  @override
  String get adminDrawerStreaming => 'Streaming';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'Devices';

  @override
  String get adminDrawerActivity => 'Activity';

  @override
  String get adminDrawerNetworking => 'Networking';

  @override
  String get adminDrawerApiKeys => 'API Keys';

  @override
  String get adminDrawerBackups => 'Backups';

  @override
  String get adminDrawerLogs => 'Logs';

  @override
  String get adminDrawerScheduledTasks => 'Scheduled Tasks';

  @override
  String get adminDrawerPlugins => 'Plugins';

  @override
  String get adminDrawerRepositories => 'Repositories';

  @override
  String get adminDrawerLiveTv => 'Live TV';

  @override
  String get adminExitTooltip => 'Exit Admin';

  @override
  String get adminPremiereNoteLiveTv =>
      'Live TV needs Emby Premiere. Without it the server doesn\'t import channels or record anything.';

  @override
  String get adminPremiereNoteBackups =>
      'Backup & Restore needs Emby Premiere once its trial ends.';

  @override
  String get adminGeneralRunAtStartup => 'Run the server at startup';

  @override
  String get adminGeneralLaunchWebApp =>
      'Open the web app in a browser when the server starts';

  @override
  String get adminGeneralBannerText => 'Home screen banner text';

  @override
  String get adminGeneralBannerTextHelp =>
      'Shown to every user on their home screen';

  @override
  String get adminGeneralSectionMaintenance => 'Maintenance mode';

  @override
  String get adminGeneralMaintenanceMode =>
      'Put the server into maintenance mode';

  @override
  String get adminGeneralMaintenanceModeHelp =>
      'Users only see the maintenance message.';

  @override
  String get adminGeneralMaintenanceMessage => 'Maintenance message';

  @override
  String get adminGeneralMaintenanceMessageHelp =>
      'Leave it blank for a general message in each user\'s language.';

  @override
  String get adminGeneralSectionUpdates => 'Automatic updates';

  @override
  String get adminGeneralAutoUpdate => 'Update the server automatically';

  @override
  String get adminGeneralAutoRestart =>
      'Restart automatically to apply updates';

  @override
  String get adminGeneralAutoRestartHelp =>
      'The server only restarts while no users are active.';

  @override
  String adminTaskTriggerSystemEvent(String event) {
    return 'After a system event ($event)';
  }

  @override
  String get adminPluginNeedsPremiere =>
      'Needs Emby Premiere after a 14-day free trial';

  @override
  String get adminEmbyBackupsHelp =>
      'Emby backs up through its Backup & Restore plugin.';

  @override
  String get adminEmbyBackupsNoPlugin =>
      'The Backup & Restore plugin isn\'t installed. Install it from the plugin catalog to back up this server.';

  @override
  String get adminEmbyBackupNow => 'Back up now';

  @override
  String get adminEmbyFullBackup => 'Full backup';

  @override
  String get adminEmbyLightBackups => 'Database backups';

  @override
  String adminEmbyBackupServerVersion(String version) {
    return 'Emby $version';
  }

  @override
  String adminEmbyRestoreConfirm(String name) {
    return 'Restore $name? It replaces this server\'s libraries, settings, users and passwords, and the server shuts down when it\'s done. You may need to start it again yourself.';
  }

  @override
  String get adminEmbyRestoreServerId => 'Restore the server ID';

  @override
  String get adminEmbyRestoreServerIdHelp =>
      'Turn this off when you restore the same backup onto more than one server.';

  @override
  String get adminEmbyRestoreShuttingDown =>
      'The restore is done and the server is shutting down. Start it again if it doesn\'t restart by itself.';

  @override
  String get adminHiddenRemotely =>
      'Hide from login screens when connected remotely';

  @override
  String get adminHiddenFromUnusedDevices =>
      'Hide from login screens on devices they\'ve never signed in on';

  @override
  String get adminSimultaneousStreamLimitHelp =>
      'Limits how many videos this user can play at once.';

  @override
  String get adminUnlimited => 'Unlimited';

  @override
  String get adminAutoRemoteQuality => 'Auto remote quality (Mbps)';

  @override
  String get adminAutoRemoteQualityHelp =>
      'Used remotely when the player is set to auto quality. Leave empty to detect it.';

  @override
  String get adminAllowCameraUpload => 'Allow camera upload';

  @override
  String get adminAllowSubtitleDownloading => 'Allow subtitle downloading';

  @override
  String get adminAllowMediaConversion => 'Allow media conversion';

  @override
  String get adminAllowSyncTranscoding =>
      'Allow downloads that need transcoding';

  @override
  String get adminAllowSharingPersonalItems =>
      'Allow sharing playlists with other users';

  @override
  String get adminAllowPreferenceAccess =>
      'Allow changing their own password and profile image';

  @override
  String get adminTagMode => 'Tag mode';

  @override
  String get adminEmbyConnect => 'Emby Connect';

  @override
  String get adminEmbyConnectUser => 'Emby Connect username or email';

  @override
  String get adminEmbyConnectHelp =>
      'Lets this user sign in from any Emby app without knowing the server address.';

  @override
  String get adminEmbyConnectLink => 'Link';

  @override
  String get adminEmbyConnectUnlink => 'Unlink';

  @override
  String get adminEmbyConnectLinked => 'Linked to Emby Connect';

  @override
  String get adminEmbyConnectPending =>
      'Invitation sent. The link is made once they accept it.';

  @override
  String get adminEmbyConnectUnlinked => 'Emby Connect link removed';

  @override
  String get adminEmbyConnectNotFound =>
      'No Emby Connect account has that username or email.';

  @override
  String get adminLibImportPlaylists => 'Import playlist files';

  @override
  String get adminLibExcludeFromSearch => 'Exclude from global search';

  @override
  String get adminLibForcedSubtitlesOnly => 'Download forced subtitles only';

  @override
  String get adminLibImportCollections =>
      'Import collections from metadata downloaders';

  @override
  String get adminLibThumbnailInterval => 'Preview thumbnail interval';

  @override
  String adminLibThumbnailEverySeconds(int count) {
    return 'Every $count seconds';
  }

  @override
  String get adminLibThumbnailAtChapters => 'At chapter markers';

  @override
  String get adminLibSaveThumbnailsWithMedia =>
      'Save preview thumbnails into media folders';

  @override
  String get adminLibrarySectionMarkers => 'Intro markers';

  @override
  String get adminLibIntroDetection => 'Detect intros';

  @override
  String get adminLibIntroDetectionDuringScan =>
      'Detect intros during the library scan';

  @override
  String get adminProviderEmbyGuide => 'Emby Guide Data';

  @override
  String get adminLiveTvEmbyGuideSelectLineup =>
      'Select a lineup. If none are listed, check the postal code. Lineups need Emby Premiere.';

  @override
  String get adminLiveTvWakeServer => 'Wake the server for recordings';

  @override
  String get adminDrawerLiveTvChannels => 'Live TV Channels';

  @override
  String get adminPageDescLiveTvChannels =>
      'Turn channels on and off and set their order';

  @override
  String get adminLiveTvChannelsEmpty =>
      'No channels yet. They show up here once a tuner is set up and the server has imported its channels.';

  @override
  String get adminTranscodingHwaAdvanced => 'Advanced';

  @override
  String get adminTranscodingHwaHelp =>
      'Advanced lets you pick and order the hardware codecs.';

  @override
  String get adminTranscodingHwDecoders => 'Preferred hardware decoders';

  @override
  String get adminTranscodingHwEncoders => 'Preferred hardware encoders';

  @override
  String get adminTranscodingTempPathHelp =>
      'Where the transcoder keeps its working files. Leave it empty to use the server\'s data folder.';

  @override
  String get adminTranscodingThrottleHelp =>
      'Slows transcoding down once enough is buffered, to lower CPU use.';

  @override
  String get adminTranscodingDownmixHelp =>
      'Raises the volume when audio is downmixed. 1 keeps the original volume.';

  @override
  String get adminTranscodingFontExtraction =>
      'Allow font extraction on the fly';

  @override
  String get adminTranscodingMaxResolution => 'Max transcoding resolution';

  @override
  String get adminTranscodingMaxResolutionHelp =>
      'A limit on every transcode, whatever quality the app asks for.';

  @override
  String get adminTranscodingToneMapSoftware =>
      'Tone mapping in software transcodes';

  @override
  String get adminTranscodingToneMapHardware =>
      'Tone mapping in hardware transcodes';

  @override
  String get adminTranscodingToneMapHelp =>
      'Keeps HDR video from looking dim and washed out when it\'s transcoded.';

  @override
  String get adminNetworkingLocalAddress => 'Local IP address';

  @override
  String get adminNetworkingLocalAddressHelp =>
      'The local address the server gives to apps. Leave it empty to detect it automatically.';

  @override
  String get adminNetworkingBehindProxy =>
      'HTTPS is handled by a reverse proxy';

  @override
  String get adminNetworkingExternalDomain => 'External domain';

  @override
  String get adminNetworkingExternalDomainHelp =>
      'A domain or dynamic DNS name for remote connections, without the protocol or port. A custom certificate needs it.';

  @override
  String get adminNetworkingUpnp => 'Enable automatic port mapping';

  @override
  String get adminNetworkingUpnpHelp =>
      'Tries to map the public port to the local port with UPnP. Some routers don\'t support it.';

  @override
  String get adminNetworkingProxyHeaders =>
      'Read proxy headers for client addresses';

  @override
  String get adminNetworkingProxyHeadersHelp =>
      'Uses headers like X-Forwarded-For to find each client\'s address. Only turn this on behind a reverse proxy.';

  @override
  String get adminNetworkingProxyHeadersRemote =>
      'Only when they hold remote addresses';

  @override
  String get adminNetworkingIpv4Only => 'Use IPv4 for outgoing requests';

  @override
  String get adminNetworkingIpv4OnlyHelp =>
      'For when metadata providers and other services can\'t be reached over IPv6.';

  @override
  String get adminOnePerLine => 'One per line';

  @override
  String get adminStreamingStreamLimit => 'Max simultaneous video streams';

  @override
  String get adminStreamingStreamLimitHelp =>
      'How many videos can play at once across the server. 0 means no limit.';

  @override
  String get adminSyncJobsConversions => 'Conversion jobs';

  @override
  String get adminSyncJobsDownloads => 'Download jobs';

  @override
  String get adminSyncJobsEmpty => 'No jobs';

  @override
  String get adminSyncJobCancel => 'Cancel job';

  @override
  String adminSyncJobCancelConfirm(String name) {
    return 'Cancel $name and remove it from the list?';
  }

  @override
  String get adminSyncJobConverting => 'Converting';

  @override
  String get adminSyncJobReady => 'Ready to transfer';

  @override
  String get adminSyncJobTransferring => 'Transferring';

  @override
  String get adminSyncJobCompletedWithError => 'Completed with errors';

  @override
  String adminSyncJobItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String get adminDrawerDatabase => 'Database';

  @override
  String get adminPageDescDatabase => 'Cache size and upkeep';

  @override
  String get adminDatabaseWarning =>
      'These are advanced options. Leave them at their defaults unless you have a reason to change them.';

  @override
  String get adminDatabaseCacheSize => 'Database cache size (MB)';

  @override
  String get adminDatabaseCacheSizeHelp =>
      'How much of each database file the server keeps in memory. More can make the server faster. Takes effect after a restart.';

  @override
  String get adminDatabaseOptimize =>
      'Optimize the database when the server shuts down';

  @override
  String get adminDatabaseOptimizeHelp =>
      'Usually this does nothing, but now and then it runs an analysis that helps the server\'s queries. Shutdowns can take longer.';

  @override
  String get adminDatabaseAnalysisLimit => 'Analysis row limit';

  @override
  String get adminDatabaseAnalysisLimitHelp =>
      'About how many rows of each index the optimize step reads. More rows work better but can slow shutdowns.';

  @override
  String get adminDatabaseVacuum => 'Vacuum the database on the next startup';

  @override
  String get adminDatabaseVacuumHelp =>
      'Rebuilds the database file so it takes up the least space, which can help performance. The server can\'t be used while it runs and shows no progress, so don\'t force it closed. It turns itself back off after that startup.';

  @override
  String get adminDrawerCinemaIntros => 'Cinema Intros';

  @override
  String get adminPageDescCinemaIntros => 'Trailers and intros before playback';

  @override
  String get adminCinemaIntrosPlayBefore => 'Play intros before';

  @override
  String get adminCinemaIntrosUpcoming =>
      'Include trailers from new and upcoming movies';

  @override
  String get adminCinemaIntrosOlder => 'Include trailers from older movies';

  @override
  String get adminCinemaIntrosLibrary =>
      'Include trailers from movies in my libraries';

  @override
  String get adminCinemaIntrosLibraryHelp => 'Needs local trailers set up.';

  @override
  String get adminCinemaIntrosCount => 'Number of trailers to play';

  @override
  String get adminCinemaIntrosParental => 'Smart parental control';

  @override
  String get adminCinemaIntrosParentalHelp =>
      'Only picks trailers rated the same as or lower than what\'s being watched.';

  @override
  String get adminCinemaIntrosUnwatchedOnly =>
      'Only play intros before unwatched content';

  @override
  String get adminCinemaIntrosSimilarOnly =>
      'Only play trailers similar to what\'s being watched';

  @override
  String get adminCinemaIntrosSimilarOnlyHelp =>
      'Based on shared genres, tags, studios and so on.';

  @override
  String get adminCinemaIntrosCustom => 'Custom intros';

  @override
  String get adminCinemaIntrosCustomPath => 'Custom intros folder';

  @override
  String get adminCinemaIntrosCustomPathHelp =>
      'A folder of videos. One is picked at random and plays after the trailers.';

  @override
  String get adminCinemaIntrosCodecPath => 'Codec intros folder';

  @override
  String get adminCinemaIntrosCodecPathHelp =>
      'A folder of videos. One whose file name matches the video codec, audio codec, audio profile or a tag plays before the main feature.';

  @override
  String get adminDrawerDlna => 'DLNA';

  @override
  String get adminPageDescDlna => 'Play To and the DLNA server';

  @override
  String get adminDlnaPlayTo => 'Enable DLNA Play To';

  @override
  String get adminDlnaPlayToHelp =>
      'Emby can find devices on your network and control them remotely.';

  @override
  String get adminDlnaServer => 'Enable the DLNA server';

  @override
  String get adminDlnaServerHelp =>
      'Lets the server stream media to DLNA devices.';

  @override
  String get adminDlnaDefaultUser => 'Default user';

  @override
  String get adminDlnaDefaultUserHelp =>
      'Whose libraries connected devices see. A device profile can override it.';

  @override
  String get adminDlnaDebugLog => 'Enable DLNA debug logging';

  @override
  String get adminDlnaDebugLogHelp =>
      'Makes large log files. Only turn it on while troubleshooting.';

  @override
  String get adminDrawerCameraUpload => 'Camera Upload';

  @override
  String get adminPageDescCameraUpload => 'Where photos from phones are saved';

  @override
  String get adminCameraUploadPath => 'Camera upload folder';

  @override
  String get adminCameraUploadPathHelp =>
      'Leave it blank to use the default folder. A custom folder also has to be added as a library.';

  @override
  String get adminCameraUploadSubfolders => 'Make a subfolder for each device';

  @override
  String get adminDrawerConversions => 'Conversions';

  @override
  String get adminPageDescConversions => 'Converted media and downloads';

  @override
  String get adminConversionsTempPath => 'Temporary file folder';

  @override
  String get adminConversionsTempPathHelp =>
      'Where media is kept while it\'s being converted.';

  @override
  String get adminConversionsFullSpeed => 'Convert at full speed';

  @override
  String get adminConversionsFullSpeedHelp =>
      'Conversions run slowly by default to keep the load down.';

  @override
  String get adminDrawerPremiere => 'Emby Premiere';

  @override
  String get adminPageDescPremiere => 'License status and key';

  @override
  String get adminPremiereActive => 'Premiere is active on this server.';

  @override
  String get adminPremiereInactive => 'This server has no Premiere key.';

  @override
  String get adminPremiereKeyInvalid =>
      'A key is set but isn\'t active. It may be mistyped or expired.';

  @override
  String get adminPremiereCurrentKey => 'Current key';

  @override
  String get adminPremiereNewKey => 'New key';

  @override
  String get adminPremiereNewKeyHint =>
      'Paste the key from your Emby Premiere email.';

  @override
  String get adminPremiereSaveKey => 'Save key';

  @override
  String get adminPremiereRemoveKey => 'Remove key';

  @override
  String get adminPremiereKeyRejected =>
      'Emby saved the key but didn\'t accept it.';

  @override
  String get adminPremiereLoadFailed => 'Couldn\'t load the Premiere status';

  @override
  String get embyPremiereRequiredTitle => 'Emby Premiere required';

  @override
  String get embyPremiereRequiredBody =>
      'This needs an active Emby Premiere subscription on the server.';

  @override
  String get embyPremiereRequiredSaveBody =>
      'This needs an active Emby Premiere subscription. Emby keeps the setting but won\'t use it until Premiere is active.';

  @override
  String get embyPremiereLearnMore => 'Learn more';

  @override
  String get embyPremiereSaveAnyway => 'Save anyway';

  @override
  String get embyPremiereEnterKey => 'Enter key';

  @override
  String get adminPremiereNote =>
      'Needs Emby Premiere. The server keeps this setting but won\'t use it until Premiere is active.';

  @override
  String adminExternalIdLabel(String name) {
    return '$name Id';
  }

  @override
  String get adminExternalIdTypePerson => 'Person';

  @override
  String get adminExternalIdTypeArtist => 'Artist';

  @override
  String get adminExternalIdTypeAlbumArtist => 'Album Artist';

  @override
  String get adminExternalIdTypeOtherArtist => 'Other Artist';

  @override
  String get adminExternalIdTypeReleaseGroup => 'Release Group';

  @override
  String get adminExternalIdTypeBook => 'Book';

  @override
  String get adminPlaybackHwAccelWarning =>
      'Hardware acceleration can be unstable on some systems. Keep the operating system and video drivers up to date, and set this back to None if video stops playing.';

  @override
  String get adminLibMetadataChangeHelp =>
      'Changes to metadata settings apply to new content. To update existing content, refresh it from its detail page or refresh the library.';

  @override
  String get adminLibFetcherSettings => 'Fetcher settings';

  @override
  String adminLibImageOptionsTitle(String type) {
    return 'Image options for $type';
  }

  @override
  String get adminLibFetchImages => 'Fetch images';

  @override
  String get adminLibMaxBackdrops => 'Maximum number of backdrops per item';

  @override
  String get adminLibMinBackdropWidth => 'Minimum backdrop download width';

  @override
  String get adminImageTypeArt => 'Clearart';

  @override
  String get adminImageTypeBox => 'Box';

  @override
  String get adminImageTypeBoxRear => 'Box (back)';

  @override
  String get adminImageTypeDisc => 'Disc';

  @override
  String get adminImageTypeMenu => 'Menu';

  @override
  String get adminActivityMediaDetails => 'Media details';

  @override
  String get adminNetworkingOtherPublishedUriHint =>
      'e.g. 192.168.1.0/24=http://192.168.1.5:8096';

  @override
  String get adminMetadataFieldOriginalLanguage => 'Original language';

  @override
  String get adminMetadataFieldDateAdded => 'Date added';

  @override
  String get adminMetadataFieldArtists => 'Artists';

  @override
  String get adminMetadataFieldAlbumArtists => 'Album artists';

  @override
  String get adminMetadataFieldAlbum => 'Album';

  @override
  String get adminMetadataFieldSeriesName => 'Series name';

  @override
  String get adminMetadataFieldEpisodeNumber => 'Episode number';

  @override
  String get adminMetadataFieldSeasonNumber => 'Season number';

  @override
  String get adminMetadataFieldTrackNumber => 'Track number';

  @override
  String get adminMetadataFieldDiscNumber => 'Disc number';

  @override
  String get adminMetadataFieldAirTime => 'Air time';

  @override
  String get adminMetadataFieldRuntime => 'Runtime in minutes';

  @override
  String get adminMetadataFieldPlaceOfBirth => 'Place of birth';

  @override
  String get adminMetadataFieldBirthDate => 'Birth date';

  @override
  String get adminMetadataFieldBirthYear => 'Birth year';

  @override
  String get adminMetadataFieldDeathDate => 'Death date';

  @override
  String get adminMetadataFieldAspectRatio => 'Original aspect ratio';

  @override
  String get adminMetadataFieldAirsBeforeSeason => 'Airs before season';

  @override
  String get adminMetadataFieldAirsAfterSeason => 'Airs after season';

  @override
  String get adminMetadataFieldAirsBeforeEpisode => 'Airs before episode';

  @override
  String get adminMetadataNamesHelp =>
      'Separate several names with a semicolon.';

  @override
  String get adminMetadataSectionRatings => 'Ratings';

  @override
  String get adminMetadataItemLocked =>
      'This item\'s metadata is locked. Unlock it before you identify it.';

  @override
  String get adminMetadataNameOrIdRequired => 'Enter a name or an external ID.';

  @override
  String get adminLibMetadataReaders => 'Metadata readers';

  @override
  String adminLibSimilarProvidersFor(String type) {
    return 'Similar item providers: $type';
  }

  @override
  String get adminLibMediaSegmentProviders => 'Media segment providers';

  @override
  String get adminLibEnableLibrary => 'Enable the library';

  @override
  String get adminLibEnableLibraryHelp =>
      'Disabling the library hides it from all user views.';

  @override
  String get adminLibSaveLyricsWithMedia => 'Save lyrics into media folders';

  @override
  String get adminLibUseCustomTagDelimiters => 'Use custom tag delimiter';

  @override
  String get adminLibCustomTagDelimiters => 'Custom tag delimiter';

  @override
  String get adminLibCustomTagDelimitersHelp =>
      'Characters to treat as delimiters that separate tags.';

  @override
  String get adminLibDelimiterWhitelist => 'Delimiter whitelist';

  @override
  String get adminLibDelimiterWhitelistHelp =>
      'Items to leave out of tag splitting, one per line.';

  @override
  String get adminLibDownloadLanguages => 'Download languages';

  @override
  String get adminLibraryFolderRequired =>
      'Add at least one folder to this library.';

  @override
  String get adminRenameLibraryWarning =>
      'Renaming a library loses all of its metadata. Proceed with caution.';

  @override
  String adminDeleteLibraryConfirm(String name) {
    return 'Remove the library \"$name\"? Files on disk are not deleted.';
  }

  @override
  String get adminDeleteLibraryLocations =>
      'These media locations will be removed from the library:';

  @override
  String get adminRefreshMode => 'Refresh mode';

  @override
  String get adminRefreshModeScan => 'Scan for new and updated files';

  @override
  String get adminRefreshModeMissing => 'Search for missing metadata';

  @override
  String get adminReplaceTrickplayImages => 'Replace existing trickplay images';

  @override
  String get adminRefreshDialogHelp =>
      'Metadata is refreshed based on the settings and internet services enabled in the dashboard.';

  @override
  String adminActivityCount(String shown, String total) {
    return '$shown of $total';
  }

  @override
  String get adminLiveTvTabSources => 'Tuners and guide';

  @override
  String get adminLiveTvTabRecordings => 'Recordings';

  @override
  String get adminLiveTvAddTuner => 'Add tuner device';

  @override
  String get adminLiveTvEditTuner => 'Edit tuner device';

  @override
  String get adminLiveTvTunerType => 'Tuner type';

  @override
  String get adminLiveTvDetectDevices => 'Detect my devices';

  @override
  String get adminLiveTvNoNewDevices => 'No new devices found';

  @override
  String get adminLiveTvDrmNote => 'Channels with DRM will not be imported.';

  @override
  String get adminLiveTvTunerSaved => 'Tuner saved';

  @override
  String get adminLiveTvDeleteTuner => 'Delete tuner device';

  @override
  String get adminLiveTvDeleteTunerConfirm =>
      'Are you sure you want to delete this tuner device?';

  @override
  String get adminLiveTvDeleteProvider => 'Delete guide provider';

  @override
  String get adminLiveTvDeleteProviderConfirm =>
      'Are you sure you want to delete this guide provider?';

  @override
  String get adminLiveTvProviderSaved => 'Guide provider saved';

  @override
  String get adminLiveTvAddProvider => 'Add provider';

  @override
  String get adminLiveTvRefreshGuide => 'Refresh guide data';

  @override
  String get adminLiveTvMapChannels => 'Map channels';

  @override
  String get adminLiveTvNoTunerChannels => 'No tuner channels found';

  @override
  String get adminLiveTvXmltvPathHelp =>
      'A path or URL to an XMLTV file. The server reads it and checks it for updates. You are responsible for creating and updating the file.';

  @override
  String adminLiveTvSdCreateAccount(String url) {
    return 'Create an account at $url';
  }

  @override
  String get adminLiveTvSdSignIn => 'Sign in';

  @override
  String get adminLiveTvSdLineup => 'Lineup';

  @override
  String get adminLiveTvSdSelectLineup =>
      'Select a lineup. If none are listed, check your username, password and postal code.';

  @override
  String get adminLiveTvGuideDays => 'Number of days of guide data to download';

  @override
  String get adminLiveTvGuideDaysHelp =>
      'More days let you schedule further ahead and see more listings, but the download takes longer. Automatic picks a value from the number of channels.';

  @override
  String get adminLiveTvRecordingPath => 'Default recording path';

  @override
  String get adminLiveTvRecordingPathHelp =>
      'Where recordings are saved. If empty, the server\'s program data folder is used.';

  @override
  String get adminLiveTvStartWhenPossible => 'Start when possible';

  @override
  String get adminLiveTvStopWhenPossible => 'Stop when possible';

  @override
  String get adminLiveTvMinutesBefore => 'minutes before';

  @override
  String get adminLiveTvMinutesAfter => 'minutes after';

  @override
  String get adminLiveTvSectionGuide => 'Guide data';

  @override
  String get adminLiveTvSectionDefaultRecording => 'Default recording settings';

  @override
  String get adminLiveTvSectionMetadata => 'Recording metadata';

  @override
  String adminUserLastActivity(String time) {
    return 'Last activity $time';
  }

  @override
  String get adminCurrentPassword => 'Current password';

  @override
  String get adminChannelAccess => 'Channel access';

  @override
  String get adminDeviceAccess => 'Device access';

  @override
  String get adminDeleteFromAllLibraries => 'All libraries';

  @override
  String get adminUserDisabledBanner =>
      'This user is disabled. Turn off Disabled under Permissions to let them sign in again.';

  @override
  String get adminNewPasswordEmpty => 'New password cannot be empty';

  @override
  String get adminScheduleStartBeforeEnd =>
      'The start time must be before the end time';

  @override
  String get adminDashboardAlerts => 'Alerts';

  @override
  String get adminSessionGoHome => 'Go to home screen';

  @override
  String get adminPlayMethodRemux => 'Remuxing';

  @override
  String get adminPlayMethodDirectStream => 'Direct streaming';

  @override
  String get adminPlayMethodDirectPlay => 'Direct playing';

  @override
  String get adminLogLevelTrace => 'Trace';

  @override
  String get adminLogLevelDebug => 'Debug';

  @override
  String get adminLogLevelInformation => 'Information';

  @override
  String get adminLogLevelWarning => 'Warning';

  @override
  String get adminLogLevelError => 'Error';

  @override
  String get adminLogLevelCritical => 'Critical';

  @override
  String get adminLogLevelNone => 'None';

  @override
  String get adminActivityAllUsers => 'All users';

  @override
  String adminTaskLastRan(String time, String duration) {
    return 'Last ran $time, taking $duration.';
  }

  @override
  String get adminTaskResultFailed => 'Failed';

  @override
  String get adminTaskResultCancelled => 'Cancelled';

  @override
  String get adminTaskResultAborted => 'Aborted by server shutdown';

  @override
  String adminDurationSecondsShort(String seconds) {
    return '${seconds}s';
  }

  @override
  String get adminDeleteTaskTrigger => 'Delete task trigger';

  @override
  String get adminDeleteTaskTriggerConfirm =>
      'Are you sure you want to delete this task trigger?';

  @override
  String adminTaskTriggerEveryMinutes(String minutes) {
    return 'Every $minutes minutes';
  }

  @override
  String adminTaskTriggerEveryHours(String hours) {
    return 'Every $hours hours';
  }

  @override
  String adminTaskMinutesValue(String minutes) {
    return '$minutes minutes';
  }

  @override
  String adminTaskHoursValue(String hours) {
    return '$hours hours';
  }

  @override
  String get adminTimeLimitHours => 'Time limit (hours)';

  @override
  String get adminTranscodingDecodingFor => 'Enable hardware decoding for';

  @override
  String get adminTranscodingThreadCountHelp =>
      'The most threads a transcode can use. Fewer threads lower CPU use but may be too slow for smooth playback.';

  @override
  String get adminTranscodingThreadMax => 'Max';

  @override
  String get adminTranscodingFfmpegPath => 'FFmpeg path';

  @override
  String get adminTranscodingFfmpegPathHelp =>
      'The FFmpeg the server runs. It is set on the server, not here.';

  @override
  String get adminTranscodingAudioSeek => 'Audio seek strategy';

  @override
  String get adminTranscodingAudioSeekHelp =>
      'How the server handles audio when you seek in an HLS stream.';

  @override
  String get adminTranscodingTrimCopiedAudio => 'Trim copied audio';

  @override
  String get adminTranscodingTranscodeAudio => 'Transcode audio';

  @override
  String get adminResumeMinAudiobookMinutes =>
      'Minimum audiobook resume (minutes)';

  @override
  String get adminResumeMinAudiobookHelp =>
      'Audiobooks stopped before this time count as unplayed.';

  @override
  String get adminResumeAudiobookRemaining =>
      'Audiobook remaining minutes to resume';

  @override
  String get adminResumeAudiobookRemainingHelp =>
      'Audiobooks stopped with less than this many minutes left count as played.';

  @override
  String get adminBrandingSplashSection => 'Splash screen';

  @override
  String get adminBrandingSectionWebClient => 'Web client';

  @override
  String get adminBrandingSplashSizeHint =>
      'Custom images should be in a 16x9 aspect ratio at a minimum size of 1920x1080.';

  @override
  String get adminNetworkingSectionServerAddress => 'Server address settings';

  @override
  String get adminNetworkingSectionHttps => 'HTTPS settings';

  @override
  String get adminNetworkingSectionRemoteAccess => 'Remote access settings';

  @override
  String get adminNetworkingSectionIpProtocols => 'IP protocols';

  @override
  String get adminNetworkingSectionDiscovery => 'Network discovery';

  @override
  String get adminNetworkingSectionFirewall => 'Firewall and proxy settings';

  @override
  String get adminNetworkingLocalHttpPort => 'Local HTTP port number';

  @override
  String get adminNetworkingLocalHttpPortHelp =>
      'The TCP port number for the HTTP server.';

  @override
  String get adminNetworkingEnableHttpsHelp =>
      'Listen on the HTTPS port. A valid certificate must also be set for this to take effect.';

  @override
  String get adminNetworkingLocalHttpsPort => 'Local HTTPS port number';

  @override
  String get adminNetworkingLocalHttpsPortHelp =>
      'The TCP port number for the HTTPS server.';

  @override
  String get adminNetworkingBaseUrlHelp =>
      'Adds a subdirectory to the server URL, for example https://example.com/jellyfin.';

  @override
  String get adminNetworkingBindAddress => 'Bind to local network address';

  @override
  String get adminNetworkingBindAddressHelp =>
      'Overrides the local IP address of the HTTP server. Leave it empty to bind to all addresses. A change needs a restart.';

  @override
  String get adminNetworkingLanNetworksHelp =>
      'IP addresses or IP/netmask entries of networks treated as local for bandwidth and remote access limits. Leave it empty to treat all RFC1918 addresses as local.';

  @override
  String get adminNetworkingKnownProxiesHelp =>
      'IP addresses or host names of the proxies in front of this server. Needed to read X-Forwarded-For headers. A change needs a restart.';

  @override
  String get adminNetworkingCustomCertPath => 'Custom SSL certificate path';

  @override
  String get adminNetworkingCertPathHelp =>
      'Path to a PKCS #12 file with a certificate and private key, for TLS on a custom domain.';

  @override
  String get adminNetworkingCertPasswordHelp =>
      'Enter the password if your certificate needs one.';

  @override
  String get adminNetworkingAllowRemote =>
      'Allow remote connections to this server';

  @override
  String get adminNetworkingAllowRemoteHelp =>
      'When off, all remote connections are blocked.';

  @override
  String get adminNetworkingRemoteIpFilterHelp =>
      'IP addresses or IP/netmask entries of remote networks. Leave it empty to allow every remote address.';

  @override
  String get adminNetworkingRemoteIpFilterMode =>
      'Remote IP address filter mode';

  @override
  String get adminNetworkingPublicHttpPortHelp =>
      'The public port mapped to the local HTTP port.';

  @override
  String get adminNetworkingPublicHttpsPortHelp =>
      'The public port mapped to the local HTTPS port.';

  @override
  String get adminNetworkingAutoDiscoveryLabel => 'Enable auto discovery';

  @override
  String get adminNetworkingAutoDiscoveryHelp =>
      'Lets apps find this server on UDP port 7359.';

  @override
  String get adminNetworkingSamePublishedUri =>
      'Use the same published server URI for internal and external access';

  @override
  String get adminNetworkingPublishedUri => 'Published server URI';

  @override
  String get adminNetworkingPublishedUriHelp =>
      'Overrides the URI the server gives out, based on the interface or the client IP address.';

  @override
  String get adminNetworkingInternalUri => 'Internal URI';

  @override
  String get adminNetworkingInternalUriHelp =>
      'Published server URI for internal access.';

  @override
  String get adminNetworkingExternalUri => 'External URI';

  @override
  String get adminNetworkingExternalUriHelp =>
      'Published server URI for external access.';

  @override
  String get adminNetworkingOtherPublishedUris => 'Other published URIs';

  @override
  String get adminNetworkingOtherPublishedUrisHelp =>
      'URIs for one subnet or interface, written as subnet=URI.';

  @override
  String get adminBackupsHelp =>
      'Create and restore snapshots of your server. They can include the database, metadata, subtitles and trickplay images.';

  @override
  String get adminBackupDisclaimer =>
      'Depending on the size of your library, the backup can take a while.';

  @override
  String get adminBackupTasksWarningTitle => 'Scheduled tasks are running';

  @override
  String get adminBackupTasksWarning =>
      'Stop these tasks or wait for them to finish before you create a backup.';

  @override
  String get adminBackupArchiveNotFound =>
      'The server could not find this backup archive.';

  @override
  String get adminRestoreInProgress => 'Restore in progress';

  @override
  String get adminRestoreWaitingForServer =>
      'Waiting for the server to come back.';

  @override
  String get adminRestoreSucceeded => 'Restore completed';

  @override
  String get adminLogWatch => 'Watch';

  @override
  String get adminLogStopWatching => 'Stop watching';

  @override
  String get adminPluginInstallConfirmTitle => 'Confirm plugin installation';

  @override
  String get adminPluginInstallDisclaimer =>
      'Installing a third party plugin carries risks. It may contain unstable or malicious code, and it can change at any time. Only install plugins from authors you trust, and know what they can do, such as query outside services, slow down library scans or add background work.';

  @override
  String get adminGroupOverview => 'Overview';

  @override
  String get adminGroupLibrary => 'Library';

  @override
  String get adminGroupPlayback => 'Playback';

  @override
  String get adminGroupPeople => 'People';

  @override
  String get adminGroupSystem => 'System';

  @override
  String get adminAreasLabel => 'Admin areas';

  @override
  String get adminPagesLabel => 'Pages';

  @override
  String get adminPageDescDashboard =>
      'Server health, sessions and recent activity';

  @override
  String get adminPageDescAnalytics => 'Library sizes, codecs and formats';

  @override
  String get adminPageDescActivity => 'Everything that happened on the server';

  @override
  String get adminPageDescTasks => 'Scans, cleanups and their triggers';

  @override
  String get adminPageDescLibraries =>
      'Folders, scanners and metadata fetchers';

  @override
  String get adminPageDescDisplay => 'How libraries show to users';

  @override
  String get adminPageDescMetadata => 'Default language, country and images';

  @override
  String get adminPageDescNfo => 'Kodi NFO reading and saving';

  @override
  String get adminPageDescLiveTv => 'Tuners, guide data and recordings';

  @override
  String get adminPageDescTranscoding =>
      'Hardware acceleration, encoders, tone mapping';

  @override
  String get adminPageDescResume => 'When items count as started or played';

  @override
  String get adminPageDescStreaming => 'Remote bitrate limit';

  @override
  String get adminPageDescTrickplay => 'Seek preview thumbnails';

  @override
  String get adminPageDescUsers => 'Accounts, access and parental control';

  @override
  String get adminPageDescDevices => 'Signed in devices and their names';

  @override
  String get adminPageDescApiKeys => 'Keys for apps and scripts';

  @override
  String get adminPageDescSettings =>
      'Server name, language, paths, performance';

  @override
  String get adminPageDescBranding =>
      'Login message, custom CSS, splash screen';

  @override
  String get adminPageDescNetworking => 'Ports, HTTPS, LAN and remote access';

  @override
  String get adminPageDescPlugins => 'Installed plugins and the catalog';

  @override
  String get adminPageDescRepositories => 'Where plugins come from';

  @override
  String get adminPageDescBackups => 'Create and restore server backups';

  @override
  String get adminPageDescLogs => 'Server log files';

  @override
  String adminSearchSettingsHint(int count) {
    return 'Search $count settings';
  }

  @override
  String get adminSearchNoResults => 'No settings match';

  @override
  String get adminSearchClear => 'Clear search';

  @override
  String get adminUnsavedChanges => 'Unsaved changes';

  @override
  String get adminDiscard => 'Discard';

  @override
  String get adminLeaveTitle => 'Discard unsaved changes?';

  @override
  String get adminLeaveMessage =>
      'The changes on this page haven\'t been saved yet.';

  @override
  String get adminKeepEditing => 'Keep editing';

  @override
  String get adminDashboardLoadFailed => 'Failed to load dashboard';

  @override
  String get adminMediaOverview => 'Media Overview';

  @override
  String get adminMediaTotalsError => 'Could not load server media totals.';

  @override
  String get adminMediaOverviewSubtitle =>
      'A quick read on how much content is on this server.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'Plugin updates available: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'Plugins requiring restart: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'Failed scheduled tasks: $count';
  }

  @override
  String get analyticsMediaDistribution => 'Media Distribution';

  @override
  String get analyticsVideoCodecs => 'Video Codecs';

  @override
  String get analyticsAudioCodecs => 'Audio Codecs';

  @override
  String get analyticsContainers => 'Containers';

  @override
  String get analyticsTopGenres => 'Top Genres';

  @override
  String get analyticsReleaseYears => 'Release Years';

  @override
  String get analyticsContentRatings => 'Content Ratings';

  @override
  String get analyticsRuntimeBuckets => 'Runtime Buckets';

  @override
  String get analyticsFileFormats => 'File Formats';

  @override
  String get analyticsNoData => 'No Data Available.';

  @override
  String get adminServerInfo => 'Server Info';

  @override
  String get adminRestartPending => 'Restart Pending';

  @override
  String get adminServerPaths => 'Server Paths';

  @override
  String get adminServerActions => 'Server Actions';

  @override
  String get adminRestartServer => 'Restart Server';

  @override
  String get adminShutdownServer => 'Shutdown Server';

  @override
  String get adminLibraryScanStarted => 'Library scan started';

  @override
  String errorGeneric(String error) {
    return 'Error: $error';
  }

  @override
  String get adminServerRebootInProgress => 'Server reboot in progress';

  @override
  String get adminServerRebootMessage =>
      'Server reboot in progress, please restart Moonfin';

  @override
  String get adminActiveSessions => 'Active Sessions';

  @override
  String get adminSessionsLoadFailed => 'Failed to load sessions';

  @override
  String get adminNoActiveSessions => 'No active sessions';

  @override
  String get adminRecentActivity => 'Recent Activity';

  @override
  String get adminNoRecentActivity => 'No recent activity';

  @override
  String adminCommandFailed(String error) {
    return 'Command failed: $error';
  }

  @override
  String get adminSendMessage => 'Send Message';

  @override
  String get adminMessageTextHint => 'Message text';

  @override
  String get adminSetVolume => 'Set Volume';

  @override
  String get sessionPrev => 'Prev';

  @override
  String get sessionRewind => 'Rewind';

  @override
  String get sessionForward => 'Forward';

  @override
  String get sessionNext => 'Next';

  @override
  String get sessionVolumeDown => 'Vol –';

  @override
  String get sessionVolumeUp => 'Vol +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'Now Playing';

  @override
  String get volume => 'Volume';

  @override
  String get actions => 'Actions';

  @override
  String get videoCodec => 'Video Codec';

  @override
  String get audioCodec => 'Audio Codec';

  @override
  String get hwAccel => 'HW Accel';

  @override
  String get completion => 'Completion';

  @override
  String get adminClearDates => 'Clear dates';

  @override
  String get adminActivitySeverityAll => 'All severities';

  @override
  String get adminActivityDateRange => 'Date range';

  @override
  String adminActivityLoadFailed(String error) {
    return 'Failed to load activity log: $error';
  }

  @override
  String get adminNoActivityEntries => 'No activity entries';

  @override
  String get adminEditDeviceName => 'Edit Device Name';

  @override
  String get adminCustomName => 'Custom Name';

  @override
  String get adminDeviceNameUpdated => 'Device name updated';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'Failed to update device: $error';
  }

  @override
  String get adminDeleteDevice => 'Delete Device';

  @override
  String get adminDeviceDeleted => 'Device deleted';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'Failed to delete device: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'Remove device \"$name\"? The user will need to sign in again on this device.';
  }

  @override
  String get adminDeleteAllDevices => 'Delete all devices';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return 'Remove $count devices? Affected users will need to sign in again. Your current device is not affected.';
  }

  @override
  String get adminDevicesDeletedAll => 'Devices removed';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'Removed some devices; $count could not be removed.';
  }

  @override
  String get adminDevicesLoadFailed => 'Failed to load devices';

  @override
  String get adminSearchDevices => 'Search devices';

  @override
  String get adminThisDevice => 'This Device';

  @override
  String get adminEditName => 'Edit Name';

  @override
  String get adminLibrariesLoadFailed => 'Failed to load libraries';

  @override
  String get adminNoLibraries => 'No libraries configured';

  @override
  String get adminScanAllLibraries => 'Scan All Libraries';

  @override
  String get adminAddLibrary => 'Add Library';

  @override
  String adminScanFailed(String error) {
    return 'Failed to start scan: $error';
  }

  @override
  String get adminRenameLibrary => 'Rename Library';

  @override
  String get adminNewName => 'New name';

  @override
  String adminLibraryRenamed(String name) {
    return 'Library renamed to \"$name\"';
  }

  @override
  String adminRenameFailed(String error) {
    return 'Failed to rename: $error';
  }

  @override
  String get adminDeleteLibrary => 'Delete Library';

  @override
  String adminLibraryDeleted(String name) {
    return 'Library \"$name\" deleted';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'Failed to delete library: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'Failed to add path: $error';
  }

  @override
  String get adminRemovePath => 'Remove Path';

  @override
  String adminRemovePathConfirm(String path) {
    return 'Remove \"$path\" from this library?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'Failed to remove path: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'Failed to load library';

  @override
  String get adminNoMediaPaths => 'No media paths configured';

  @override
  String get adminAddPath => 'Add Path';

  @override
  String get adminBrowseFilesystem => 'Browse server filesystem:';

  @override
  String get adminPreferredMetadataLanguage => 'Preferred metadata language';

  @override
  String get adminMetadataLanguageHint => 'e.g. en, de, fr';

  @override
  String get adminMetadataCountryCode => 'Metadata country code';

  @override
  String get adminMetadataCountryHint => 'e.g. US, DE, FR';

  @override
  String get adminLibraryTabPaths => 'Paths';

  @override
  String get adminLibraryTabOptions => 'Options';

  @override
  String get adminLibraryTabDownloaders => 'Downloaders';

  @override
  String get adminLibMetadataSavers => 'Metadata savers';

  @override
  String get adminLibSubtitleDownloaders => 'Subtitle downloaders';

  @override
  String get adminLibLyricDownloaders => 'Lyric downloaders';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'Metadata downloaders: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'Image fetchers: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'This server exposes no downloaders for this library type.';

  @override
  String get adminLibrarySectionGeneral => 'General';

  @override
  String get adminLibrarySectionMetadata => 'Metadata';

  @override
  String get adminLibrarySectionEmbedded => 'Embedded Info';

  @override
  String get adminLibrarySectionSubtitles => 'Subtitles';

  @override
  String get adminLibrarySectionImages => 'Images';

  @override
  String get adminLibrarySectionSeries => 'Series';

  @override
  String get adminLibrarySectionMusic => 'Music';

  @override
  String get adminLibrarySectionMovies => 'Movies';

  @override
  String get adminLibRealtimeMonitor => 'Enable real-time monitoring';

  @override
  String get adminLibRealtimeMonitorHint =>
      'Detect file changes and process them automatically.';

  @override
  String get adminLibEnablePhotos => 'Display photos';

  @override
  String get adminLibSaveLocalMetadata => 'Save artwork into media folders';

  @override
  String get adminLibRefreshInterval => 'Automatic metadata refresh';

  @override
  String get adminLibRefreshNever => 'Never';

  @override
  String get adminLibDefault => 'Default';

  @override
  String get adminLibDisplayTitle => 'Display';

  @override
  String get adminLibDisplaySection => 'Library display';

  @override
  String get adminLibFolderView =>
      'Display a folder view to show plain media folders';

  @override
  String get adminLibSpecialsInSeasons =>
      'Display specials within seasons they aired in';

  @override
  String get adminLibGroupMovies => 'Group movies into collections';

  @override
  String get adminLibGroupShows => 'Group shows into collections';

  @override
  String get adminLibExternalSuggestions =>
      'Show external content in suggestions';

  @override
  String get adminLibDateAddedSection => 'Date added behavior';

  @override
  String get adminLibDateAddedLabel => 'Use date added from';

  @override
  String get adminLibDateAddedImport => 'Date scanned into the library';

  @override
  String get adminLibDateAddedFile => 'Date the file was created';

  @override
  String get adminLibMetadataTitle => 'Metadata and Images';

  @override
  String get adminLibMetadataLangSection => 'Preferred metadata language';

  @override
  String get adminLibChaptersSection => 'Chapters';

  @override
  String get adminLibDummyChapterDuration => 'Dummy chapter duration (seconds)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'Length of chapters generated for media that has none. Set to 0 to disable.';

  @override
  String get adminLibChapterImageResolution => 'Chapter image resolution';

  @override
  String get adminLibNfoTitle => 'NFO Settings';

  @override
  String get adminLibNfoHelp =>
      'NFO metadata is compatible with Kodi and similar clients. Settings apply to all libraries that save NFO metadata.';

  @override
  String get adminLibKodiUser => 'User to store watch data for in NFO files';

  @override
  String get adminLibSaveImagePaths => 'Save image paths within NFO files';

  @override
  String get adminLibPathSubstitution =>
      'Enable path substitution for NFO image paths';

  @override
  String get adminLibExtraThumbs =>
      'Copy extrafanart images into an extrathumbs folder';

  @override
  String get adminLibNone => 'None';

  @override
  String adminLibRefreshDays(int days) {
    return '$days days';
  }

  @override
  String get adminLibEmbeddedTitles => 'Use embedded titles';

  @override
  String get adminLibEmbeddedExtrasTitles => 'Use embedded titles for extras';

  @override
  String get adminLibEmbeddedEpisodeInfos => 'Use embedded episode information';

  @override
  String get adminLibAllowEmbeddedSubtitles => 'Allow embedded subtitles';

  @override
  String get adminLibEmbeddedAllowAll => 'Allow all';

  @override
  String get adminLibEmbeddedAllowText => 'Text only';

  @override
  String get adminLibEmbeddedAllowImage => 'Image only';

  @override
  String get adminLibEmbeddedAllowNone => 'None';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'Skip download if embedded subtitles are present';

  @override
  String get adminLibSkipIfAudioMatches =>
      'Skip download if the audio track matches the download language';

  @override
  String get adminLibRequirePerfectMatch => 'Require a perfect subtitle match';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'Save subtitles into media folders';

  @override
  String get adminLibChapterImageExtraction => 'Extract chapter images';

  @override
  String get adminLibChapterImagesDuringScan =>
      'Extract chapter images during the library scan';

  @override
  String get adminLibTrickplayExtraction => 'Enable trickplay image extraction';

  @override
  String get adminLibTrickplayDuringScan =>
      'Extract trickplay images during the library scan';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'Save trickplay images into media folders';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'Automatically merge series that are spread across multiple folders';

  @override
  String get adminLibSeasonZeroName => 'Season zero display name';

  @override
  String get adminLibLufsScan => 'Enable LUFS scan for audio normalization';

  @override
  String get adminLibPreferNonstandardArtist =>
      'Prefer non-standard artists tag';

  @override
  String get adminLibAutoAddToCollection =>
      'Automatically add movies to collections';

  @override
  String get adminLibraryNameRequired => 'Library name is required';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'Failed to create library: $error';
  }

  @override
  String get adminLibraryName => 'Library Name';

  @override
  String get adminSelectedPaths => 'Selected Paths:';

  @override
  String get adminCreateLibrary => 'Create Library';

  @override
  String get paths => 'Paths:';

  @override
  String get adminDisableUser => 'Disable User';

  @override
  String get adminEnableUser => 'Enable User';

  @override
  String adminDisableUserConfirm(String name) {
    return 'Disable $name? They will not be able to sign in.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return 'Enable $name? They will be able to sign in again.';
  }

  @override
  String adminUserDisabled(String name) {
    return 'User \"$name\" disabled';
  }

  @override
  String adminUserEnabled(String name) {
    return 'User \"$name\" enabled';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'Failed to update user policy: $error';
  }

  @override
  String get adminUsersLoadFailed => 'Failed to load users';

  @override
  String get adminSearchUsers => 'Search users';

  @override
  String get adminEditUser => 'Edit User';

  @override
  String get adminAddUser => 'Add User';

  @override
  String adminUserCreateFailed(String error) {
    return 'Failed to create user: $error';
  }

  @override
  String get adminCreateUser => 'Create User';

  @override
  String get adminPasswordOptional => 'Password (optional)';

  @override
  String get adminUsernameRequired => 'Username cannot be empty';

  @override
  String adminSaveFailed(String error) {
    return 'Failed to save: $error';
  }

  @override
  String get adminPasswordsMismatch => 'Passwords do not match';

  @override
  String adminFailed(String error) {
    return 'Failed: $error';
  }

  @override
  String get adminUserLoadFailed => 'Failed to load user';

  @override
  String get adminDeleteUser => 'Delete User';

  @override
  String get admin => 'Admin';

  @override
  String get adminFullAccessWarning =>
      'Administrators have complete access to the server. Grant with caution.';

  @override
  String get administrator => 'Administrator';

  @override
  String get adminHiddenUser => 'Hidden user';

  @override
  String get adminAllowMediaPlayback => 'Allow media playback';

  @override
  String get adminAllowAudioTranscoding => 'Allow audio transcoding';

  @override
  String get adminAllowVideoTranscoding => 'Allow video transcoding';

  @override
  String get adminAllowRemuxing => 'Allow remuxing';

  @override
  String get adminForceRemoteTranscoding => 'Force remote source transcoding';

  @override
  String get adminAllowContentDownloading => 'Allow content downloading';

  @override
  String get adminAllowPublicSharing => 'Allow public sharing';

  @override
  String get adminAllowRemoteControl => 'Allow remote control of other users';

  @override
  String get adminAllowSharedDeviceControl => 'Allow shared device control';

  @override
  String get adminAllowRemoteAccess => 'Allow remote access';

  @override
  String get adminLeaveEmptyNoLimit => 'Leave empty for no limit';

  @override
  String get adminMaxActiveSessions => 'Max active sessions';

  @override
  String get adminAllowLiveTvAccess => 'Allow Live TV access';

  @override
  String get adminAllowLiveTvManagement => 'Allow Live TV management';

  @override
  String get adminAllowCollectionManagement => 'Allow collection management';

  @override
  String get adminAllowSubtitleManagement => 'Allow subtitle management';

  @override
  String get adminAllowLyricManagement => 'Allow lyric management';

  @override
  String get adminEnableAllLibraryAccess => 'Enable access to all libraries';

  @override
  String get adminChangePassword => 'Change Password';

  @override
  String get adminNewPassword => 'New Password';

  @override
  String get adminConfirmPassword => 'Confirm Password';

  @override
  String get adminSetPassword => 'Set Password';

  @override
  String get adminResetPassword => 'Reset Password';

  @override
  String get adminPasswordReset => 'Password reset';

  @override
  String get adminPasswordUpdated => 'Password updated';

  @override
  String get adminUserSettings => 'User Settings';

  @override
  String get adminLibraryAccess => 'Library Access';

  @override
  String get adminEnableAllDevices => 'Enable access to all devices';

  @override
  String get adminEnableAllChannels => 'Enable access to all channels';

  @override
  String get adminParentalControl => 'Parental Control';

  @override
  String get adminMaxParentalRating => 'Maximum allowed parental rating';

  @override
  String get adminMaxParentalRatingHint =>
      'Content with a higher rating will be hidden from this user.';

  @override
  String get adminParentalRatingNone => 'None';

  @override
  String get adminBlockUnratedItems =>
      'Block items with no or unrecognized rating information';

  @override
  String get adminUnratedBook => 'Books';

  @override
  String get adminUnratedChannelContent => 'Channels';

  @override
  String get adminUnratedLiveTvChannel => 'Live TV';

  @override
  String get adminUnratedMovie => 'Movies';

  @override
  String get adminUnratedMusic => 'Music';

  @override
  String get adminUnratedTrailer => 'Trailers';

  @override
  String get adminUnratedSeries => 'Shows';

  @override
  String get adminAccessSchedules => 'Access Schedules';

  @override
  String get adminAccessSchedulesHint =>
      'Allow access only during the scheduled times below. Access is allowed all day when no schedule is set.';

  @override
  String get adminAddSchedule => 'Add Schedule';

  @override
  String get adminScheduleDay => 'Day';

  @override
  String get adminScheduleStart => 'Start';

  @override
  String get adminScheduleEnd => 'End';

  @override
  String get adminDayEveryday => 'Every day';

  @override
  String get adminDayWeekday => 'Weekday';

  @override
  String get adminDayWeekend => 'Weekend';

  @override
  String get adminDaySunday => 'Sunday';

  @override
  String get adminDayMonday => 'Monday';

  @override
  String get adminDayTuesday => 'Tuesday';

  @override
  String get adminDayWednesday => 'Wednesday';

  @override
  String get adminDayThursday => 'Thursday';

  @override
  String get adminDayFriday => 'Friday';

  @override
  String get adminDaySaturday => 'Saturday';

  @override
  String get adminAllowedTags => 'Allowed tags';

  @override
  String get adminAllowedTagsHint =>
      'Only content with these tags is shown. Leave empty to allow all.';

  @override
  String get adminBlockedTags => 'Blocked tags';

  @override
  String get adminBlockedTagsHint =>
      'Content with these tags is hidden from this user.';

  @override
  String get adminAddTag => 'Add tag';

  @override
  String get adminAuthProvider => 'Authentication provider';

  @override
  String get adminPasswordResetProvider => 'Password reset provider';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'Maximum failed login attempts before lockout';

  @override
  String get adminLoginAttemptsHint =>
      'Set to 0 for the default, or -1 to disable lockout.';

  @override
  String get adminSyncPlayAccess => 'SyncPlay access';

  @override
  String get adminSyncPlayCreateAndJoin => 'Allow creating and joining groups';

  @override
  String get adminSyncPlayJoin => 'Allow joining groups';

  @override
  String get adminSyncPlayNone => 'No access';

  @override
  String get adminContentDeletionFolders => 'Allow content deletion from';

  @override
  String get adminResetPasswordWarning =>
      'This will remove the password. The user will be able to log in without a password.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'Server returned HTTP $status';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'Are you sure you want to delete $name?';
  }

  @override
  String adminUserDeleted(String name) {
    return 'User \"$name\" deleted';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'Failed to delete user: $error';
  }

  @override
  String get adminCreateApiKey => 'Create API Key';

  @override
  String get adminAppName => 'App name';

  @override
  String get adminApiKeyCreated => 'API Key Created';

  @override
  String get adminApiKeyCreatedNoToken =>
      'Key created successfully. The server did not return the token. Check server API keys.';

  @override
  String get adminKeyCopied => 'Key copied to clipboard';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'Failed to create key: $error';
  }

  @override
  String get adminKeyTokenMissing => 'Key token missing from server response';

  @override
  String get adminRevokeApiKey => 'Revoke API Key';

  @override
  String adminRevokeKeyConfirm(String name) {
    return 'Revoke key for $name?';
  }

  @override
  String get adminApiKeyRevoked => 'API key revoked';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'Failed to revoke key: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'Failed to load API keys';

  @override
  String get adminApiKeysTitle => 'API Keys';

  @override
  String get adminCreateKey => 'Create Key';

  @override
  String get adminNoApiKeys => 'No API keys found';

  @override
  String get adminUnknownApp => 'Unknown App';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'Token: $token\\nCreated: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'Create Backup';

  @override
  String get adminBackupDatabase => 'Database';

  @override
  String get adminBackupDatabaseAlways => 'Always included';

  @override
  String get adminBackupMetadata => 'Metadata';

  @override
  String get adminBackupSubtitles => 'Subtitles';

  @override
  String get adminBackupTrickplay => 'Trickplay images';

  @override
  String get adminCreatingBackup => 'Creating backup...';

  @override
  String get adminBackupCreated => 'Backup created successfully';

  @override
  String adminBackupCreateFailed(String error) {
    return 'Failed to create backup: $error';
  }

  @override
  String get adminBackupPathMissing => 'Backup path missing in server response';

  @override
  String adminBackupManifest(String name) {
    return 'Manifest: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'Failed to load manifest: $error';
  }

  @override
  String get adminConfirmRestore => 'Confirm Restore';

  @override
  String get adminRestoringBackup => 'Restoring backup...';

  @override
  String adminRestoreFailed(String error) {
    return 'Failed to restore backup: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'Failed to load backups';

  @override
  String get adminCreateBackup => 'Create Backup';

  @override
  String get adminNoBackups => 'No backups found';

  @override
  String get adminViewDetails => 'View Details';

  @override
  String get restore => 'Restore';

  @override
  String get adminLogsLoadFailed => 'Failed to load server logs';

  @override
  String get adminNoLogFiles => 'No log files found';

  @override
  String get adminLogCopied => 'Log copied to clipboard';

  @override
  String get adminSaveLogFile => 'Save log file';

  @override
  String adminSavedTo(String path) {
    return 'Saved to $path';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'Failed to save file: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return 'Failed to load $fileName';
  }

  @override
  String get adminSearchInLog => 'Search in log';

  @override
  String get adminNoMatchingLines => 'No matching lines';

  @override
  String adminTasksLoadFailed(String error) {
    return 'Failed to load tasks: $error';
  }

  @override
  String get adminNoScheduledTasks => 'No scheduled tasks found';

  @override
  String get adminNoTasksMatchFilter => 'No tasks match the current filter';

  @override
  String adminTaskStartFailed(String error) {
    return 'Failed to start task: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'Failed to stop task: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'Failed to load task: $error';
  }

  @override
  String get adminRunNow => 'Run Now';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'Failed to remove trigger: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'Failed to add trigger: $error';
  }

  @override
  String get adminLastExecution => 'Last Execution';

  @override
  String get adminTriggers => 'Triggers';

  @override
  String get adminAddTrigger => 'Add Trigger';

  @override
  String get adminNoTriggers => 'No triggers configured';

  @override
  String get adminTriggerType => 'Trigger Type';

  @override
  String get adminNoLimit => 'No limit';

  @override
  String adminHours(String hours) {
    return '$hours hour(s)';
  }

  @override
  String get adminDayOfWeek => 'Day of week';

  @override
  String get adminSearchPlugins => 'Search plugins...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'Failed to toggle plugin: $error';
  }

  @override
  String get adminUninstallPlugin => 'Uninstall Plugin';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'Are you sure you want to uninstall \"$name\"?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'Failed to uninstall plugin: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'Failed to install package: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'Failed to install update: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'Failed to load plugins: $error';
  }

  @override
  String get adminNoPluginsMatchSearch => 'No plugins match your search';

  @override
  String get adminNoPluginsInstalled => 'No plugins installed';

  @override
  String adminInstallUpdate(String version) {
    return 'Install update (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'Failed to load catalog: $error';
  }

  @override
  String get adminNoPackagesMatchSearch => 'No packages match your search';

  @override
  String get adminNoPackagesAvailable => 'No packages available';

  @override
  String get adminExperimentalIntegration => 'Experimental Integration';

  @override
  String get adminExperimentalWarning =>
      'Plugin settings integration is still experimental. Some settings pages may not render correctly.';

  @override
  String get continueAction => 'Continue';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return '\"$name\" will be removed after server restart';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'Failed to uninstall: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return 'Updating \"$name\" to v$version...';
  }

  @override
  String adminPluginLoadFailed(String error) {
    return 'Failed to load plugin: $error';
  }

  @override
  String get adminPluginNotFound => 'Plugin not found';

  @override
  String adminPluginVersion(String version) {
    return 'Version $version';
  }

  @override
  String get adminEnablePlugin => 'Enable Plugin';

  @override
  String get adminPluginSettingsPage => 'Plugin settings page';

  @override
  String get adminRevisionHistory => 'Revision History';

  @override
  String get adminNoChangelog => 'No changelog available.';

  @override
  String get adminRemoveRepository => 'Remove Repository';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'Are you sure you want to remove \"$name\"?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'Failed to save repositories: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'Failed to load repositories: $error';
  }

  @override
  String get adminRepositoryNameHint => 'e.g. Jellyfin Stable';

  @override
  String get adminRepositoryUrl => 'Repository URL';

  @override
  String get adminAddEntry => 'Add entry';

  @override
  String get adminInvalidUrl => 'Invalid URL';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'Unable to load plugin settings: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return 'Could not open $uri';
  }

  @override
  String get adminOpenInBrowser => 'Open in Browser';

  @override
  String get adminOpenExternally => 'Open externally';

  @override
  String get adminGeneralSettings => 'General Settings';

  @override
  String get adminServerName => 'Server name';

  @override
  String get adminPreferredMetadataCountry => 'Preferred metadata country';

  @override
  String get adminCachePath => 'Cache path';

  @override
  String get adminMetadataPath => 'Metadata path';

  @override
  String get adminLibraryScanConcurrency => 'Library scan concurrency';

  @override
  String get adminParallelImageEncodingLimit => 'Parallel image encoding limit';

  @override
  String get adminSlowResponseThreshold => 'Slow response threshold (ms)';

  @override
  String get adminBrandingLoadFailed => 'Failed to load branding settings';

  @override
  String get adminLoginDisclaimer => 'Login disclaimer';

  @override
  String get adminLoginDisclaimerHint => 'HTML displayed below the login form';

  @override
  String get adminCustomCss => 'Custom CSS';

  @override
  String get adminCustomCssHint => 'Custom CSS applied to the web interface';

  @override
  String get adminEnableSplashScreen => 'Enable splash screen';

  @override
  String get adminStreamingLoadFailed => 'Failed to load streaming settings';

  @override
  String get adminStreamingDescription =>
      'Set global streaming bitrate limits for remote connections.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'Remote client bitrate limit (Mbps)';

  @override
  String get adminLeaveEmptyForUnlimited => 'Leave empty or 0 for unlimited';

  @override
  String get adminPlaybackLoadFailed => 'Failed to load playback settings';

  @override
  String get adminHardwareAcceleration => 'Hardware acceleration';

  @override
  String get adminVaapiDevice => 'VA-API device';

  @override
  String get adminEnableHardwareEncoding => 'Enable hardware encoding';

  @override
  String get adminEnableHardwareDecoding => 'Enable hardware decoding for:';

  @override
  String get adminEncodingThreads => 'Encoding threads';

  @override
  String get adminAutomatic => '0 = automatic';

  @override
  String get adminTranscodingTempPath => 'Transcoding temp path';

  @override
  String get adminEnableFallbackFont => 'Enable fallback font';

  @override
  String get adminFallbackFontPath => 'Fallback font path';

  @override
  String get adminAllowSegmentDeletion => 'Allow segment deletion';

  @override
  String get adminSegmentKeepSeconds => 'Segment keep (seconds)';

  @override
  String get adminThrottleBuffering => 'Throttle buffering';

  @override
  String get adminTrickplayLoadFailed => 'Failed to load trickplay settings';

  @override
  String get adminEnableHardwareAcceleration => 'Enable hardware acceleration';

  @override
  String get adminEnableKeyFrameExtraction =>
      'Enable key frame only extraction';

  @override
  String get adminKeyFrameSubtitle => 'Faster but lower accuracy';

  @override
  String get adminScanBehavior => 'Scan behavior';

  @override
  String get adminProcessPriority => 'Process priority';

  @override
  String get adminImageSettings => 'Image Settings';

  @override
  String get adminIntervalMs => 'Interval (ms)';

  @override
  String get adminCaptureFrameSubtitle => 'How often to capture frames';

  @override
  String get adminWidthResolutions => 'Width resolutions';

  @override
  String get adminTileWidth => 'Tile width';

  @override
  String get adminTileHeight => 'Tile height';

  @override
  String get adminQualitySubtitle =>
      'Lower values = better quality, larger files';

  @override
  String get adminProcessThreads => 'Process threads';

  @override
  String get adminResumeLoadFailed => 'Failed to load resume settings';

  @override
  String get adminResumeDescription =>
      'Configure when content should be marked as partially played or fully played.';

  @override
  String get adminMinResumePercentage => 'Minimum resume percentage';

  @override
  String get adminMinResumeSubtitle =>
      'Content must be played past this percentage to save progress';

  @override
  String get adminMaxResumePercentage => 'Maximum resume percentage';

  @override
  String get adminMaxResumeSubtitle =>
      'Content is considered fully played after this percentage';

  @override
  String get adminMinResumeDuration => 'Minimum resume duration (seconds)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'Items shorter than this are not resumable';

  @override
  String get adminMinAudiobookResume => 'Minimum audiobook resume percentage';

  @override
  String get adminMaxAudiobookResume => 'Maximum audiobook resume percentage';

  @override
  String get adminNetworkingLoadFailed => 'Failed to load networking settings';

  @override
  String get adminNetworkingWarning =>
      'Changes to networking settings may require a server restart.';

  @override
  String get adminEnableRemoteAccess => 'Enable remote access';

  @override
  String get ports => 'Ports';

  @override
  String get adminHttpPort => 'HTTP port';

  @override
  String get adminHttpsPort => 'HTTPS port';

  @override
  String get adminPublicHttpsPort => 'Public HTTPS port';

  @override
  String get adminBaseUrl => 'Base URL';

  @override
  String get adminBaseUrlHint => 'e.g. /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'Enable HTTPS';

  @override
  String get adminLocalNetwork => 'Local Network';

  @override
  String get adminLocalNetworkAddresses => 'Local network addresses';

  @override
  String get adminKnownProxies => 'Known proxies';

  @override
  String get adminRemoteIpFilter => 'Remote IP Filter';

  @override
  String get adminRemoteIpFilterEntries => 'Remote IP filter';

  @override
  String get adminCertificatePath => 'Certificate path';

  @override
  String get whitelist => 'Whitelist';

  @override
  String get blacklist => 'Blacklist';

  @override
  String get notSet => 'Not set';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'Failed to load metadata: $error';
  }

  @override
  String get adminRefreshMetadata => 'Refresh Metadata';

  @override
  String get recursive => 'Recursive';

  @override
  String get adminReplaceAllMetadata => 'Replace all metadata';

  @override
  String get adminMetadataRefreshRequested => 'Metadata refresh requested';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'Failed to refresh metadata: $error';
  }

  @override
  String get adminNoRemoteMatches => 'No remote matches found';

  @override
  String get adminRemoteResults => 'Remote Results';

  @override
  String get adminRemoteMetadataApplied => 'Remote metadata applied';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'Remote search failed: $error';
  }

  @override
  String get adminUpdateContentType => 'Update Content Type';

  @override
  String get adminContentType => 'Content type';

  @override
  String get adminContentTypeUpdated => 'Content type updated';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'Failed to update content type: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed => 'Failed to load metadata editor';

  @override
  String get adminNoPeopleEntries => 'No people entries';

  @override
  String get adminNoExternalIds => 'No external IDs available';

  @override
  String adminImageUpdated(String imageType) {
    return '$imageType image updated';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'Failed to download image: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'Unsupported image format';

  @override
  String get adminImageReadFailed => 'Failed to read selected image';

  @override
  String adminImageUploaded(String imageType) {
    return '$imageType image uploaded';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'Failed to upload image: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return 'Delete $imageType image';
  }

  @override
  String adminImageDeleted(String imageType) {
    return '$imageType image deleted';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'Failed to delete image: $error';
  }

  @override
  String get adminAllProviders => 'All providers';

  @override
  String get adminNoRemoteImages => 'No remote images found';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'Tuner discovery failed: $error';
  }

  @override
  String get adminTunerTypeM3u => 'M3U Tuner';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'File or URL';

  @override
  String get adminTunerIpAddress => 'Tuner IP address';

  @override
  String get adminTunerFriendlyName => 'Friendly name';

  @override
  String get adminTunerUserAgent => 'User agent';

  @override
  String get adminTunerCount => 'Simultaneous connection limit';

  @override
  String get adminTunerCountHelp =>
      'The maximum number of streams the tuner allows at once. Set to 0 for unlimited.';

  @override
  String get adminTunerFallbackBitrate => 'Fallback max streaming bitrate';

  @override
  String get adminTunerImportFavoritesOnly => 'Import only favorite channels';

  @override
  String get adminTunerAllowHwTranscoding => 'Allow hardware transcoding';

  @override
  String get adminTunerAllowFmp4 => 'Allow fMP4 transcoding container';

  @override
  String get adminTunerAllowStreamSharing => 'Allow stream sharing';

  @override
  String get adminTunerEnableStreamLooping => 'Enable stream looping';

  @override
  String get adminTunerIgnoreDts => 'Ignore DTS';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'Read input at native frame rate';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'File or URL';

  @override
  String get adminXmltvMoviePrefix => 'Movie prefix';

  @override
  String get adminXmltvMovieCategories => 'Movie categories';

  @override
  String get adminXmltvCategoriesHelp =>
      'Separate multiple categories with a vertical bar.';

  @override
  String get adminXmltvKidsCategories => 'Kids categories';

  @override
  String get adminXmltvNewsCategories => 'News categories';

  @override
  String get adminXmltvSportsCategories => 'Sports categories';

  @override
  String get adminSdUsername => 'Username';

  @override
  String get adminSdPassword => 'Password';

  @override
  String get adminSdCountry => 'Country';

  @override
  String get adminSdCountrySelect => 'Select a country';

  @override
  String get adminSdPostalCode => 'Postal code';

  @override
  String get adminEnableAllTuners => 'Enable all tuners';

  @override
  String adminTunerRemoveFailed(String error) {
    return 'Failed to remove tuner: $error';
  }

  @override
  String adminProviderRemoveFailed(String error) {
    return 'Failed to remove provider: $error';
  }

  @override
  String get adminSeriesRecordingPath => 'Series recording path';

  @override
  String get adminMovieRecordingPath => 'Movie recording path';

  @override
  String get adminGuideDaysAuto => 'Automatic';

  @override
  String get adminRecordingPostProcessor => 'Post-processing application path';

  @override
  String get adminRecordingPostProcessorArgs => 'Post-processor arguments';

  @override
  String get adminSaveRecordingNfo => 'Save recording NFO metadata';

  @override
  String get adminSaveRecordingImages => 'Save recording images';

  @override
  String get adminLiveTvSectionPaths => 'Recording paths';

  @override
  String get adminLiveTvSectionPostProcessing => 'Post-processing';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'Failed to save settings: $error';
  }

  @override
  String get adminLiveTvLoadFailed => 'Failed to load Live TV administration';

  @override
  String get adminTunerDevices => 'Tuner Devices';

  @override
  String get adminNoTunerHosts => 'No tuner hosts configured';

  @override
  String get adminGuideProviders => 'Guide Providers';

  @override
  String get adminGuideRefreshStarted => 'Guide data refresh started';

  @override
  String get adminGuideRefreshUnavailable =>
      'Guide refresh task is not available on this server.';

  @override
  String get adminNoListingProviders => 'No listing providers configured';

  @override
  String get adminSettingsSaved => 'Settings saved';

  @override
  String get adminBackupsNotAvailable =>
      'Backups are not available on this server build.';

  @override
  String get adminRestoreWarning1 =>
      'Restoring will replace ALL current server data with the backup data.';

  @override
  String get adminRestoreWarning2 =>
      'Current server settings, users, and library data will be overwritten.';

  @override
  String get adminRestoreWarning3 =>
      'The server will restart after restoration.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'Restore backup $name now?';
  }

  @override
  String get adminBackupsTitle => 'Backups';

  @override
  String get adminUnknownDate => 'Unknown date';

  @override
  String get adminUnnamedBackup => 'Unnamed Backup';

  @override
  String get adminApply => 'Apply';

  @override
  String get adminLogsTitle => 'Server Logs';

  @override
  String get adminLogsNewestFirst => 'Newest First';

  @override
  String get adminLogsOldestFirst => 'Oldest First';

  @override
  String get adminLogsJustNow => 'Just now';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return '${minutes}m ago';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return '${hours}h ago';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return '${days}d ago';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return 'Failed to load $fileName';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count matches';
  }

  @override
  String get adminLogViewerNoMatches => 'No matching lines';

  @override
  String get adminMetadataEditorTitle => 'Metadata Editor';

  @override
  String get adminMetadataIdentify => 'Identify';

  @override
  String get adminMetadataType => 'Type';

  @override
  String get adminMetadataDetails => 'Details';

  @override
  String get adminMetadataExternalIds => 'External IDs';

  @override
  String get adminMetadataImages => 'Images';

  @override
  String get adminMetadataFieldTitle => 'Title';

  @override
  String get adminMetadataFieldSortTitle => 'Sort title';

  @override
  String get adminMetadataFieldOriginalTitle => 'Original title';

  @override
  String get adminMetadataFieldPremiereDate => 'Premiere date (YYYY-MM-DD)';

  @override
  String get adminMetadataFieldEndDate => 'End date (YYYY-MM-DD)';

  @override
  String get adminMetadataFieldProductionYear => 'Production year';

  @override
  String get adminMetadataFieldOfficialRating => 'Official rating';

  @override
  String get adminMetadataFieldCommunityRating => 'Community rating';

  @override
  String get adminMetadataFieldCriticRating => 'Critic rating';

  @override
  String get adminMetadataFieldCustomRating => 'Custom rating';

  @override
  String get adminMetadataFieldTagline => 'Tagline';

  @override
  String get adminMetadataFieldOverview => 'Overview';

  @override
  String get adminMetadataFieldDisplayOrder => 'Display order';

  @override
  String get adminMetadataDisplayOrderAired => 'Aired';

  @override
  String get adminMetadataDisplayOrderOriginalAirDate => 'Original air date';

  @override
  String get adminMetadataDisplayOrderAbsolute => 'Absolute';

  @override
  String get adminMetadataDisplayOrderDvd => 'DVD';

  @override
  String get adminMetadataDisplayOrderDigital => 'Digital';

  @override
  String get adminMetadataDisplayOrderStoryArc => 'Story arc';

  @override
  String get adminMetadataDisplayOrderProduction => 'Production';

  @override
  String get adminMetadataDisplayOrderTv => 'TV';

  @override
  String get adminMetadataDisplayOrderAlternate => 'Alternate';

  @override
  String get adminMetadataDisplayOrderRegional => 'Regional';

  @override
  String get adminMetadataDisplayOrderAlternateDvd => 'Alternate DVD';

  @override
  String get adminMetadataDisplayOrderDateModified => 'Date modified';

  @override
  String get adminMetadataDisplayOrderSortName => 'Sort name';

  @override
  String get adminMetadataDisplayOrderReleaseDate => 'Release date';

  @override
  String get adminMetadataSettings => 'Metadata Settings';

  @override
  String get adminMetadataDownloadLanguage => 'Preferred download language';

  @override
  String get adminMetadataCountryRegion => 'Country/Region';

  @override
  String get adminMetadataInheritHelp =>
      'Leave this on Default to inherit the setting from a parent item, or from the server default.';

  @override
  String get adminMetadataField3DFormat => '3D format';

  @override
  String get adminMetadataPersonKindActor => 'Actor';

  @override
  String get adminMetadataPersonKindDirector => 'Director';

  @override
  String get adminMetadataPersonKindComposer => 'Composer';

  @override
  String get adminMetadataPersonKindWriter => 'Writer';

  @override
  String get adminMetadataPersonKindGuestStar => 'Guest star';

  @override
  String get adminMetadataPersonKindProducer => 'Producer';

  @override
  String get adminMetadataPersonKindConductor => 'Conductor';

  @override
  String get adminMetadataPersonKindLyricist => 'Lyricist';

  @override
  String get adminMetadataPersonKindArranger => 'Arranger';

  @override
  String get adminMetadataPersonKindEngineer => 'Engineer';

  @override
  String get adminMetadataPersonKindMixer => 'Mixer';

  @override
  String get adminMetadataPersonKindRemixer => 'Remixer';

  @override
  String get adminMetadataPersonKindCreator => 'Creator';

  @override
  String get adminMetadataPersonKindArtist => 'Artist';

  @override
  String get adminMetadataPersonKindAlbumArtist => 'Album artist';

  @override
  String get adminMetadataPersonKindAuthor => 'Author';

  @override
  String get adminMetadataPersonKindIllustrator => 'Illustrator';

  @override
  String get adminMetadataPersonKindPenciller => 'Penciller';

  @override
  String get adminMetadataPersonKindInker => 'Inker';

  @override
  String get adminMetadataPersonKindColorist => 'Colorist';

  @override
  String get adminMetadataPersonKindLetterer => 'Letterer';

  @override
  String get adminMetadataPersonKindCoverArtist => 'Cover artist';

  @override
  String get adminMetadataPersonKindEditor => 'Editor';

  @override
  String get adminMetadataPersonKindTranslator => 'Translator';

  @override
  String get adminMetadataPersonKindNarrator => 'Narrator';

  @override
  String get adminMetadataAirDays => 'Air days';

  @override
  String get adminMetadataLockItem =>
      'Lock this item to prevent future metadata changes';

  @override
  String get adminMetadataEnabledFields => 'Enabled Fields';

  @override
  String get adminMetadataEnabledFieldsHelp =>
      'Uncheck a field to lock it and prevent its data from being changed.';

  @override
  String get adminMetadataLockFieldName => 'Name';

  @override
  String get adminMetadataLockFieldOverview => 'Overview';

  @override
  String get adminMetadataLockFieldGenres => 'Genres';

  @override
  String get adminMetadataLockFieldOfficialRating => 'Parental rating';

  @override
  String get adminMetadataLockFieldCast => 'People';

  @override
  String get adminMetadataLockFieldProductionLocations =>
      'Production locations';

  @override
  String get adminMetadataLockFieldBirthLocation => 'Birth location';

  @override
  String get adminMetadataLockFieldRuntime => 'Runtime';

  @override
  String get adminMetadataLockFieldStudios => 'Studios';

  @override
  String get adminMetadataLockFieldTags => 'Tags';

  @override
  String get adminMetadataGenres => 'Genres';

  @override
  String get adminMetadataTags => 'Tags';

  @override
  String get adminMetadataStudios => 'Studios';

  @override
  String get adminMetadataPeople => 'People';

  @override
  String get adminMetadataAddGenre => 'Add genre';

  @override
  String get adminMetadataAddTag => 'Add tag';

  @override
  String get adminMetadataAddStudio => 'Add studio';

  @override
  String get adminMetadataAddPerson => 'Add Person';

  @override
  String get adminMetadataEditPerson => 'Edit Person';

  @override
  String get adminMetadataRole => 'Role';

  @override
  String get adminMetadataImagePrimary => 'Primary';

  @override
  String get adminMetadataImageBackdrop => 'Backdrop';

  @override
  String get adminMetadataImageLogo => 'Logo';

  @override
  String get adminMetadataImageBanner => 'Banner';

  @override
  String get adminMetadataImageThumb => 'Thumb';

  @override
  String get adminMetadataProvider => 'Provider';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return '$imageType image updated';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return '$imageType image uploaded';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return '$imageType image deleted';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'Failed to download image: $error';
  }

  @override
  String get adminMetadataImageReadFailed => 'Failed to read selected image';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'Failed to upload image: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return 'Delete $imageType image';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'This removes the current image from the item.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'Failed to delete image: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return 'Choose $imageType image';
  }

  @override
  String get adminMetadataUpload => 'Upload';

  @override
  String get adminMetadataUpdate => 'Update';

  @override
  String get adminMetadataRemoteImage => 'Remote image';

  @override
  String get adminPluginsInstalled => 'Installed';

  @override
  String get adminPluginsCatalog => 'Catalog';

  @override
  String get adminPluginsActive => 'Active';

  @override
  String get adminPluginsRestart => 'Restart';

  @override
  String get adminPluginsRestartRequired => 'Restart required';

  @override
  String get adminPluginsNoSearchResults => 'No plugins match your search';

  @override
  String get adminPluginsNoneInstalled => 'No plugins installed';

  @override
  String get adminPluginsNoneActive => 'No active plugins';

  @override
  String get adminPluginsNoneRequireRestart =>
      'No plugins require a server restart';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'Update available: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'Update available';

  @override
  String get adminPluginsPendingRemoval => 'Pending removal after restart';

  @override
  String get adminPluginsChangesPending => 'Changes pending restart';

  @override
  String get adminPluginsEnable => 'Enable';

  @override
  String get adminPluginsDisable => 'Disable';

  @override
  String get adminPluginsInstallUpdate => 'Install update';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'Install update (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'No packages match your search';

  @override
  String get adminPluginsCatalogEmpty => 'No packages available';

  @override
  String adminPluginsInstalling(String name) {
    return '\"$name\" is being installed...';
  }

  @override
  String get adminPluginDetailExperimental => 'Experimental Integration';

  @override
  String get adminPluginDetailExperimentalContent =>
      'Plugin settings integration is still experimental. Some fields or layouts may not render correctly yet.';

  @override
  String get adminPluginDetailToggle404 =>
      'Failed to toggle plugin. The server could not find this plugin version. Try refreshing plugins, then retry.';

  @override
  String get adminPluginDetailToggleDioError =>
      'Failed to toggle plugin. Please check server logs for details.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return '$name Settings';
  }

  @override
  String get adminPluginDetailDetails => 'Details';

  @override
  String get adminPluginDetailDeveloper => 'Developer';

  @override
  String get adminPluginDetailRepository => 'Repository';

  @override
  String get adminPluginDetailBundled => 'Bundled';

  @override
  String get adminPluginDetailEnablePlugin => 'Enable Plugin';

  @override
  String get adminPluginDetailRestartRequired =>
      'A server restart is required for changes to take effect.';

  @override
  String get adminPluginDetailRemovalPending =>
      'This plugin will be removed after server restart.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'This plugin has malfunctioned and may not work correctly.';

  @override
  String get adminPluginDetailNotSupported =>
      'This plugin is not supported by the current server version.';

  @override
  String get adminPluginDetailSuperseded =>
      'This plugin has been superseded by a newer version.';

  @override
  String adminReposLoadFailed(String error) {
    return 'Failed to load repositories: $error';
  }

  @override
  String get adminReposRemoveTitle => 'Remove Repository';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'Are you sure you want to remove \"$name\"?';
  }

  @override
  String get adminReposRemove => 'Remove';

  @override
  String adminReposSaveFailed(String error) {
    return 'Failed to save repositories: $error';
  }

  @override
  String get adminReposEmpty => 'No repositories configured';

  @override
  String get adminReposEmptySubtitle =>
      'Add a repository to browse available plugins';

  @override
  String get adminReposUnnamed => '(unnamed)';

  @override
  String get adminReposEditTitle => 'Edit Repository';

  @override
  String get adminReposAddTitle => 'Add Repository';

  @override
  String get adminReposUrl => 'Repository URL';

  @override
  String get adminReposNameHint => 'e.g. Jellyfin Stable';

  @override
  String get adminPluginSettingsInvalidUrl => 'Invalid URL';

  @override
  String get adminGeneralSettingsTitle => 'General Settings';

  @override
  String get adminGeneralMetadataLanguage => 'Preferred metadata language';

  @override
  String get adminGeneralMetadataLanguageHint => 'e.g. en, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'Preferred metadata country';

  @override
  String get adminGeneralMetadataCountryHint => 'e.g. US, DE, FR';

  @override
  String get adminGeneralLibraryScanConcurrency => 'Library scan concurrency';

  @override
  String get adminGeneralImageEncodingLimit => 'Parallel image encoding limit';

  @override
  String get adminUnknownError => 'Unknown error';

  @override
  String get adminBrowse => 'Browse';

  @override
  String get adminCloseBrowser => 'Close browser';

  @override
  String get adminNetworkingTitle => 'Networking';

  @override
  String get adminNetworkingRestartWarning =>
      'Changes to networking settings may require a server restart.';

  @override
  String get adminNetworkingEnableHttps => 'Enable HTTPS';

  @override
  String get adminNetworkingAddressHint => 'e.g. 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'Known proxies';

  @override
  String get adminNetworkingProxyHint => 'e.g. 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'Whitelist';

  @override
  String get adminNetworkingBlacklist => 'Blacklist';

  @override
  String get adminNetworkingAddEntry => 'Add entry';

  @override
  String get adminBrandingTitle => 'Branding';

  @override
  String get adminBrandingLoginDisclaimer => 'Login disclaimer';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'HTML displayed below the login form';

  @override
  String get adminBrandingCustomCss => 'Custom CSS';

  @override
  String get adminBrandingCustomCssHint =>
      'Custom CSS applied to the web interface';

  @override
  String get adminBrandingEnableSplash => 'Enable splash screen';

  @override
  String get adminBrandingSplashUpload => 'Upload image';

  @override
  String get adminBrandingSplashUploaded => 'Splashscreen updated';

  @override
  String get adminBrandingSplashUploadFailed => 'Failed to upload splashscreen';

  @override
  String get adminBrandingSplashDeleted => 'Splashscreen removed';

  @override
  String get adminBrandingNoSplash => 'No custom splashscreen';

  @override
  String get adminPlaybackHwAccel => 'Hardware Acceleration';

  @override
  String get adminPlaybackHwAccelLabel => 'Hardware acceleration';

  @override
  String get adminPlaybackEnableHwEncoding => 'Enable hardware encoding';

  @override
  String get adminPlaybackQsvDevice => 'QSV device';

  @override
  String get adminPlaybackEnhancedNvdec => 'Enable enhanced NVDEC decoder';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'Prefer system native hardware decoder';

  @override
  String get adminPlaybackColorDepth10Hevc => '10-bit HEVC decoding';

  @override
  String get adminPlaybackColorDepth10Vp9 => '10-bit VP9 decoding';

  @override
  String get adminPlaybackColorDepth10HevcRext => 'HEVC RExt 8/10-bit decoding';

  @override
  String get adminPlaybackColorDepth12HevcRext => 'HEVC RExt 12-bit decoding';

  @override
  String get adminPlaybackHwEncodingSection => 'Hardware encoding';

  @override
  String get adminPlaybackAllowHevcEncoding => 'Allow HEVC encoding';

  @override
  String get adminPlaybackAllowAv1Encoding => 'Allow AV1 encoding';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Enable Intel low-power H.264 encoder';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Enable Intel low-power HEVC encoder';

  @override
  String get adminPlaybackToneMapping => 'Tone Mapping';

  @override
  String get adminPlaybackEnableTonemapping => 'Enable tone mapping';

  @override
  String get adminPlaybackEnableVppTonemapping => 'Enable VPP tone mapping';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'Enable VideoToolbox tone mapping';

  @override
  String get adminPlaybackTonemappingAlgorithm => 'Tone mapping algorithm';

  @override
  String get adminPlaybackTonemappingMode => 'Tone mapping mode';

  @override
  String get adminPlaybackTonemappingRange => 'Tone mapping range';

  @override
  String get adminPlaybackTonemappingDesat => 'Tone mapping desaturation';

  @override
  String get adminPlaybackTonemappingPeak => 'Tone mapping peak';

  @override
  String get adminPlaybackTonemappingParam => 'Tone mapping parameter';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'VPP tone mapping brightness';

  @override
  String get adminPlaybackVppTonemappingContrast => 'VPP tone mapping contrast';

  @override
  String get adminPlaybackEncoderPreset => 'Encoder preset';

  @override
  String get adminPlaybackH264Crf => 'H.264 encoding CRF';

  @override
  String get adminPlaybackH265Crf => 'H.265 (HEVC) encoding CRF';

  @override
  String get adminPlaybackDeinterlaceMethod => 'Deinterlace method';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'Double the frame rate when deinterlacing';

  @override
  String get adminPlaybackAudioSection => 'Audio';

  @override
  String get adminPlaybackEnableAudioVbr => 'Enable audio VBR encoding';

  @override
  String get adminPlaybackDownmixBoost => 'Audio downmix boost';

  @override
  String get adminPlaybackDownmixAlgorithm => 'Stereo downmix algorithm';

  @override
  String get adminPlaybackMaxMuxingQueue => 'Max muxing queue size';

  @override
  String get adminPlaybackAutoOption => 'Auto';

  @override
  String get adminPlaybackEncoding => 'Encoding';

  @override
  String get adminPlaybackEncodingThreads => 'Encoding threads';

  @override
  String get adminPlaybackFallbackFont => 'Enable fallback font';

  @override
  String get adminPlaybackFallbackFontPath => 'Fallback font path';

  @override
  String get adminPlaybackStreaming => 'Streaming';

  @override
  String get adminResumeVideo => 'Video';

  @override
  String get adminResumeAudiobooks => 'Audiobooks';

  @override
  String get adminStreamingBitrateLimit => 'Remote client bitrate limit (Mbps)';

  @override
  String get adminStreamingBitrateLimitHint => 'Leave empty or 0 for unlimited';

  @override
  String get adminTrickplayHwAccel => 'Enable hardware acceleration';

  @override
  String get adminTrickplayHwEncoding => 'Enable hardware encoding';

  @override
  String get adminTrickplayKeyFrameOnly => 'Enable key frame only extraction';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle => 'Faster but lower accuracy';

  @override
  String get adminTrickplayNonBlocking => 'Non-Blocking';

  @override
  String get adminTrickplayBlocking => 'Blocking';

  @override
  String get adminTrickplayPriorityHigh => 'High';

  @override
  String get adminTrickplayPriorityAboveNormal => 'Above Normal';

  @override
  String get adminTrickplayPriorityNormal => 'Normal';

  @override
  String get adminTrickplayPriorityBelowNormal => 'Below Normal';

  @override
  String get adminTrickplayPriorityIdle => 'Idle';

  @override
  String get adminTrickplayImageSettings => 'Image Settings';

  @override
  String get adminTrickplayInterval => 'Interval (ms)';

  @override
  String get adminTrickplayIntervalSubtitle => 'How often to capture frames';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'Comma-separated pixel widths (e.g. 320)';

  @override
  String get adminTrickplayQuality => 'Quality';

  @override
  String get adminTrickplayQScale => 'Quality scale';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'Lower values = better quality, larger files';

  @override
  String get adminTrickplayJpegQuality => 'JPEG quality';

  @override
  String get adminTrickplayProcessing => 'Processing';

  @override
  String get adminTasksEmpty => 'No scheduled tasks found';

  @override
  String get adminTasksNoFilterMatch => 'No tasks match the current filter';

  @override
  String get adminTaskCancelling => 'Cancelling...';

  @override
  String get adminTaskRunning => 'Running...';

  @override
  String get adminTaskNeverRun => 'Never run';

  @override
  String get adminTaskStop => 'Stop';

  @override
  String get adminRunningTasks => 'Running Tasks';

  @override
  String get adminTaskRun => 'Run';

  @override
  String get adminTaskDetailLastExecution => 'Last Execution';

  @override
  String get adminTaskDetailStarted => 'Started';

  @override
  String get adminTaskDetailEnded => 'Ended';

  @override
  String get adminTaskDetailDuration => 'Duration';

  @override
  String get adminTaskDetailErrorLabel => 'Error:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'Daily at $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'Every $day at $time';
  }

  @override
  String get adminTaskTriggerStartup => 'On application startup';

  @override
  String get adminTaskTriggerTypeDaily => 'Daily';

  @override
  String get adminTaskTriggerTypeWeekly => 'Weekly';

  @override
  String get adminTaskTriggerTypeInterval => 'On an interval';

  @override
  String get adminTaskTriggerIntervalLabel => 'Interval';

  @override
  String get adminTaskTriggerEveryHour => 'Every hour';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hours',
      one: '1 hour',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'Time';

  @override
  String get adminActivityJustNow => 'Just now';

  @override
  String get adminActivityLastHour => 'Last hour';

  @override
  String get adminActivityToday => 'Today';

  @override
  String get adminActivityYesterday => 'Yesterday';

  @override
  String get adminActivityOlder => 'Older';

  @override
  String adminActivityDaysAgo(int days) {
    return '${days}d ago';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return '${hours}h ago';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return '${minutes}m ago';
  }

  @override
  String get adminActivityNow => 'now';

  @override
  String adminActivityMinutesShort(int minutes) {
    return '${minutes}m';
  }

  @override
  String adminActivityHoursShort(int hours) {
    return '${hours}h';
  }

  @override
  String adminActivityDaysShort(int days) {
    return '${days}d';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$month/$day';
  }

  @override
  String get adminTrickplayDescription =>
      'Configure trickplay image generation for seek preview thumbnails.';

  @override
  String get adminNetworkingPublicHttpsPort => 'Public HTTPS port';

  @override
  String get adminNetworkingBaseUrl => 'Base URL';

  @override
  String get adminNetworkingBaseUrlHint => 'e.g. /jellyfin';

  @override
  String get adminNetworkingPublicHttpPort => 'Public HTTP port';

  @override
  String get adminNetworkingRequireHttps => 'Require HTTPS';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'Redirect all remote requests to HTTPS. Has no effect if the server has no valid certificate.';

  @override
  String get adminNetworkingCertPassword => 'Certificate password';

  @override
  String get adminNetworkingEnableIpv4 => 'Enable IPv4';

  @override
  String get adminNetworkingEnableIpv6 => 'Enable IPv6';

  @override
  String get adminNetworkingLocalSubnets => 'LAN networks';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'Remote IP filter';

  @override
  String get adminPlaybackVaapiDevice => 'VA-API device';

  @override
  String get adminPlaybackAutomatic => '0 = automatic';

  @override
  String get adminPlaybackTranscodeTempPath => 'Transcoding temp path';

  @override
  String get adminPlaybackSegmentDeletion => 'Allow segment deletion';

  @override
  String get adminPlaybackSegmentKeep => 'Segment keep (seconds)';

  @override
  String get adminPlaybackThrottleBuffering => 'Throttle buffering';

  @override
  String get adminPlaybackThrottleDelay => 'Throttle delay (seconds)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'Allow subtitle extraction on the fly';

  @override
  String get adminResumeMinPct => 'Minimum resume percentage';

  @override
  String get adminResumeMinPctSubtitle =>
      'Content must be played past this percentage to save progress';

  @override
  String get adminResumeMaxPct => 'Maximum resume percentage';

  @override
  String get adminResumeMaxPctSubtitle =>
      'Content is considered fully played after this percentage';

  @override
  String get adminResumeMinDuration => 'Minimum resume duration (seconds)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'Items shorter than this are not resumable';

  @override
  String get adminTrickplayScanBehavior => 'Scan behavior';

  @override
  String get adminTrickplayProcessPriority => 'Process priority';

  @override
  String get adminTrickplayTileWidth => 'Tile width';

  @override
  String get adminTrickplayTileHeight => 'Tile height';

  @override
  String get adminTrickplayProcessThreads => 'Process threads';

  @override
  String get adminTrickplayWidthResolutions => 'Width resolutions';

  @override
  String get adminMetadataDefault => 'Default';

  @override
  String get adminMetadataContentTypeUpdated => 'Content type updated';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'Failed to update content type: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold =>
      'Slow response threshold (ms)';

  @override
  String get adminGeneralEnableSlowResponse => 'Enable slow response warnings';

  @override
  String get adminGeneralQuickConnect => 'Enable Quick Connect';

  @override
  String get adminGeneralSectionServer => 'Server';

  @override
  String get adminGeneralSectionMetadata => 'Metadata';

  @override
  String get adminGeneralSectionPaths => 'Paths';

  @override
  String get adminGeneralSectionPerformance => 'Performance';

  @override
  String get adminGeneralCachePath => 'Cache path';

  @override
  String get adminGeneralMetadataPath => 'Metadata path';

  @override
  String get adminGeneralServerName => 'Server name';

  @override
  String get adminGeneralDisplayLanguage => 'Preferred display language';

  @override
  String get adminSettingsLoadFailed => 'Failed to load settings';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'Failed to update mappings: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'Time limit: $duration';
  }

  @override
  String get folders => 'Folders';

  @override
  String get libraries => 'Libraries';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay disabled';

  @override
  String get syncPlayDisabledMessage =>
      'Enable SyncPlay in Settings to use synchronized playback.';

  @override
  String get syncPlayServerUnsupportedTitle => 'Server unsupported';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'SyncPlay requires a Jellyfin server. The current server does not support it.';

  @override
  String get syncPlayGroupFallbackName => 'SyncPlay Group';

  @override
  String get syncPlayGroupTooltip => 'SyncPlay group';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count participants',
      one: '$count participant',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'Ignore wait';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'Don\'t hold the group up while this device buffers';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'Continue locally without waiting for slow members';

  @override
  String get syncPlayRepeat => 'Repeat';

  @override
  String get syncPlayRepeatSubtitle => 'Replay one item or the whole queue';

  @override
  String get syncPlayRepeatOne => 'One';

  @override
  String get syncPlayShuffleSubtitle => 'Play the queue in order or shuffled';

  @override
  String get syncPlayShuffleModeShuffled => 'Shuffled';

  @override
  String get syncPlayShuffleModeSorted => 'Sorted';

  @override
  String get syncPlayParticipantYou => 'You';

  @override
  String syncPlayGroupSubtitle(String participants, String detail) {
    return '$participants · $detail';
  }

  @override
  String get syncPlayNothingQueued => 'nothing queued yet';

  @override
  String get syncPlayOthersCanJoinHint =>
      'Others can join from their SyncPlay screen while this group exists.';

  @override
  String get syncPlaySyncCurrentQueue => 'Sync current playback queue';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'Replace the group queue with what is playing locally';

  @override
  String get syncPlayLeaveGroup => 'Leave group';

  @override
  String get syncPlayGroupQueue => 'Group queue';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'Item $index';
  }

  @override
  String get syncPlayPlayNow => 'Play now';

  @override
  String get syncPlayCreateNewGroup => 'Create a new group';

  @override
  String get syncPlayCreateGroupSubtitle =>
      'Watch together with everyone who joins';

  @override
  String get syncPlayGroupName => 'Group name';

  @override
  String get syncPlayDefaultGroupName => 'My SyncPlay Group';

  @override
  String get syncPlayCreateGroup => 'Create group';

  @override
  String get syncPlayAvailableGroups => 'Available groups';

  @override
  String syncPlayAvailableGroupsCount(int count) {
    return 'Available groups · $count';
  }

  @override
  String get syncPlayNoGroupsAvailable => 'No groups available';

  @override
  String get syncPlayNoGroupsAvailableHint =>
      'Groups other people create on this server will show up here.';

  @override
  String get syncPlayJoinGroupQuestion => 'Join SyncPlay group?';

  @override
  String get syncPlayJoinGroupWarning =>
      'Joining a SyncPlay group may replace your current playback queue. Continue?';

  @override
  String get syncPlayJoinReplacesQueueNote =>
      'Joining a group may replace your current playback queue.';

  @override
  String get syncPlayJoin => 'Join';

  @override
  String get syncPlayStateIdle => 'Idle';

  @override
  String get syncPlayStateWaiting => 'Waiting';

  @override
  String get syncPlayStatePaused => 'Paused';

  @override
  String get syncPlayStatePlaying => 'Playing';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName joined SyncPlay group';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName left SyncPlay group';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'SyncPlay access denied';

  @override
  String get syncPlayAccessDeniedMessage =>
      'You do not have access to one or more items in this SyncPlay group. Ask the group owner to verify library permissions or choose a different queue.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'Syncing playback to $groupName';
  }

  @override
  String get voiceSearchUnavailable => 'Voice search is unavailable.';

  @override
  String get dolbyVisionDirectPlayFailedTitle =>
      'Dolby Vision Direct Play Failed';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'Direct play failed to start for this Dolby Vision stream. Retry using server transcode?';

  @override
  String get retryWithTranscode => 'Retry with transcode';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Vision Not Supported';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'This device cannot decode Dolby Vision content directly. Use HDR10 fallback or request server transcoding.';

  @override
  String get rememberMyChoice => 'Remember my choice';

  @override
  String get playHdr10Fallback => 'Play HDR10 fallback';

  @override
  String get requestTranscode => 'Request transcode';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# rows discovered',
      one: '# row discovered',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'See All';

  @override
  String get noItems => 'No items';

  @override
  String get switchUser => 'Switch User';

  @override
  String get remoteControl => 'Remote Control';

  @override
  String get mediaBarLoading => 'Loading media bar...';

  @override
  String get mediaBarError => 'Media bar failed to load';

  @override
  String get offlineServerUnavailable =>
      'Connected to the internet, but the current server is unavailable.';

  @override
  String get offlineNoInternet =>
      'You are offline. Only downloaded content is available.';

  @override
  String get offlineFileNotAvailable => 'File not available';

  @override
  String get offlineSwitchServer => 'Switch Server';

  @override
  String get offlineSavedMedia => 'Downloads';

  @override
  String get offlineBannerTitle => 'You\'re offline';

  @override
  String get offlineBannerSubtitle => 'Showing your downloads';

  @override
  String get serverUnreachableBannerTitle => 'Can\'t reach your server';

  @override
  String get serverUnreachableBannerSubtitle =>
      'Playing from downloads until it\'s back';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'Remote Playback';

  @override
  String castControlFailed(String error) {
    return 'Cast control failed: $error';
  }

  @override
  String castKindControls(String kind) {
    return '$kind Controls';
  }

  @override
  String get castDeviceVolume => 'Device Volume';

  @override
  String get castVolumeUnavailable => 'Unavailable';

  @override
  String castStopKind(String kind) {
    return 'Stop $kind';
  }

  @override
  String get audioLabel => 'Audio';

  @override
  String get subtitlesLabel => 'Subtitles';

  @override
  String get pinConfirmTitle => 'Confirm PIN';

  @override
  String get pinSetTitle => 'Set PIN';

  @override
  String get pinEnterTitle => 'Enter PIN';

  @override
  String get pinReenterToConfirm => 'Re-enter your PIN to confirm';

  @override
  String pinEnterNDigit(int length) {
    return 'Enter a $length-digit PIN';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'Enter your $length-digit PIN';
  }

  @override
  String get kidsMode => 'Kids Mode';

  @override
  String get kidsModeSubtitle =>
      'Simplify the app and lock the way out with a PIN';

  @override
  String get kidsModeExit => 'Exit Kids Mode';

  @override
  String get kidsModeExitSubtitle => 'Enter your PIN to restore the full app';

  @override
  String get kidsModeNoPin =>
      'There\'s no Kids Mode PIN on this device, so Kids Mode stays on. Clearing the app\'s data turns it off.';

  @override
  String get kidsShowsTitle => 'My Shows';

  @override
  String get kidsShowsSayIt => 'Say it';

  @override
  String get kidsShowsSpellIt => 'Spell it';

  @override
  String get kidsShowsEmpty => 'No shows here yet';

  @override
  String get kidsSpellPickLetter => 'Pick a letter';

  @override
  String kidsSpellNoMatch(String letters) {
    return 'Nothing called “$letters”';
  }

  @override
  String get kidsSpellTryAnother => 'Try another letter, or pick one of these';

  @override
  String get kidsMoviesTitle => 'My Movies';

  @override
  String get kidsMoviesEmpty => 'No movies here yet';

  @override
  String get kidsGamesTitle => 'My Games';

  @override
  String get kidsGamesEmpty => 'No games here yet';

  @override
  String kidsHomeGreeting(String name) {
    return 'Hi, $name!';
  }

  @override
  String kidsModeAsk(String names) {
    return 'Ask $names';
  }

  @override
  String get kidsModeAskSubtitle =>
      'Sends them a message to turn off Kids Mode';

  @override
  String kidsModeAskOr(String first, String last) {
    return '$first or $last';
  }

  @override
  String kidsModeAskWaiting(String names) {
    return 'Waiting for $names to answer';
  }

  @override
  String kidsModeAskYes(String title) {
    return '$title said yes';
  }

  @override
  String kidsModeAskNo(String title) {
    return '$title said not now';
  }

  @override
  String get kidsModeAskEnded => 'Nobody answered. You can ask again later.';

  @override
  String get kidsModeAskFailed => 'The message didn\'t go through. Try again.';

  @override
  String kidsAskTitle(String name) {
    return '$name wants to leave Kids Mode';
  }

  @override
  String kidsAskBody(String name) {
    return 'Approving turns off Kids Mode on the device $name is using.';
  }

  @override
  String kidsAskApproved(String name) {
    return 'Kids Mode is turning off for $name';
  }

  @override
  String kidsAskDenied(String name) {
    return 'Kids Mode stays on for $name';
  }

  @override
  String kidsAskAlreadyAnswered(String title) {
    return '$title already answered';
  }

  @override
  String get kidsAskGone => 'This ask has ended';

  @override
  String get kidsAskInKidsMode =>
      'This device is in Kids Mode, so a grown-up has to answer on their own device.';

  @override
  String kidsModePinToSwitchUser(String name) {
    return 'Enter the Kids Mode PIN to switch to $name';
  }

  @override
  String get kidsPlayerWords => 'Words on screen';

  @override
  String get kidsPlayerAlmostDone => 'Almost done!';

  @override
  String get pinIncorrect => 'Incorrect PIN';

  @override
  String pinTryAgainIn(String wait) {
    return 'Too many attempts. Try again in $wait.';
  }

  @override
  String get pinMismatch => 'PINs do not match';

  @override
  String get pinForgot => 'Forgot PIN?';

  @override
  String get pinClear => 'Clear';

  @override
  String get pinBackspace => 'Backspace';

  @override
  String get quickConnectAuthorized => 'Quick Connect request authorized.';

  @override
  String get quickConnectInvalidOrExpired =>
      'Quick Connect code is invalid or expired.';

  @override
  String get quickConnectNotSupported =>
      'Quick Connect is not supported on this server.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Failed to authorize Quick Connect code.';

  @override
  String get quickConnectDisabled =>
      'Quick Connect is disabled on this server.';

  @override
  String get quickConnectForbidden =>
      'Your account cannot authorize this Quick Connect request.';

  @override
  String get quickConnectNotFound =>
      'Quick Connect code was not found. Try a new code.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Quick Connect failed: $message';
  }

  @override
  String get quickConnectEnterCode => 'Enter code';

  @override
  String get quickConnectAuthorize => 'Authorize';

  @override
  String remoteCommandFailed(String error) {
    return 'Command failed: $error';
  }

  @override
  String get remoteControlTitle => 'Remote Control';

  @override
  String get remoteFailedToLoadSessions => 'Failed to load sessions';

  @override
  String get remoteNoSessions => 'No controllable sessions';

  @override
  String get remoteStartPlayback => 'Start playback on another device';

  @override
  String get unknownUser => 'Unknown';

  @override
  String get unknownItem => 'Unknown';

  @override
  String get remoteNothingPlaying => 'Nothing playing on this session';

  @override
  String get castingStarted => 'Casting started on selected device';

  @override
  String castingFailed(String error) {
    return 'Failed to start casting: $error';
  }

  @override
  String get noRemoteDevices => 'No remote playback devices available.';

  @override
  String get noRemoteDevicesIos =>
      'No remote playback devices available.\n\nOn iOS, AirPlay targets may be unavailable in the simulator.';

  @override
  String get trackActionPlayNext => 'Play Next';

  @override
  String get trackActionViewDetails => 'View Details';

  @override
  String get trackActionAddToQueue => 'Add to Queue';

  @override
  String get trackActionAddToPlaylist => 'Add to Playlist';

  @override
  String get trackActionCancelDownload => 'Cancel Download';

  @override
  String get trackActionDeleteFromPlaylist => 'Delete from Playlist';

  @override
  String get trackActionMoveUp => 'Move Up';

  @override
  String get trackActionMoveDown => 'Move Down';

  @override
  String get trackActionRemoveFromFavorites => 'Remove from Favorites';

  @override
  String get trackActionAddToFavorites => 'Add to Favorites';

  @override
  String get trackActionGoToAlbum => 'Go to Album';

  @override
  String get trackActionGoToArtist => 'Go to Artist';

  @override
  String trackActionDownloading(String name) {
    return 'Downloading $name...';
  }

  @override
  String get trackActionDeletedFile => 'Deleted downloaded file';

  @override
  String get trackActionDeleteFileFailed => 'Could not delete downloaded file';

  @override
  String get shuffleBy => 'Shuffle By';

  @override
  String get shuffleLibrary => 'Library';

  @override
  String get shuffleGenre => 'Genre';

  @override
  String get posterDisplayTitle => 'Display';

  @override
  String get posterImageType => 'Image Type';

  @override
  String get imageTypePoster => 'Poster';

  @override
  String get imageTypeThumbnail => 'Thumbnail';

  @override
  String get imageTypeBanner => 'Banner';

  @override
  String get playlistAddFailed => 'Failed to add to playlist';

  @override
  String get playlistCreateFailed => 'Failed to create playlist';

  @override
  String get playlistNew => 'New Playlist';

  @override
  String get playlistCreate => 'Create';

  @override
  String get playlistCreateNew => 'Create New Playlist';

  @override
  String get playlistNoneFound => 'No playlists found';

  @override
  String get addToPlaylist => 'Add to Playlist';

  @override
  String get removeFromPlaylist => 'Remove from Playlist';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return 'Remove $item from $playlist?';
  }

  @override
  String get removeFromPlaylistFailed => 'Failed to remove from playlist';

  @override
  String get lyricsNotAvailable => 'No lyrics available';

  @override
  String get upNext => 'Up Next';

  @override
  String get playNext => 'Play Next';

  @override
  String get stillWatchingContent =>
      'Playback has been paused. Are you still watching?';

  @override
  String get stillWatchingStop => 'Stop';

  @override
  String get stillWatchingContinue => 'Continue';

  @override
  String skipSegment(String segment) {
    return 'Skip $segment';
  }

  @override
  String get liveTv => 'Live TV';

  @override
  String get continueWatchingAndNextUp => 'Continue Watching & Next Up';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'Downloading $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return 'Downloading $fileName';
  }

  @override
  String get nextEpisode => 'Next Episode';

  @override
  String get moreFromThisSeason => 'More From This Season';

  @override
  String get playerTooltipPlaybackSpeed => 'Playback speed';

  @override
  String get playerTooltipCastControls => 'Cast controls';

  @override
  String get playerTooltipPlaybackQuality => 'Bitrate';

  @override
  String get playerTooltipEnterFullscreen => 'Enter fullscreen';

  @override
  String get playerTooltipExitFullscreen => 'Exit fullscreen';

  @override
  String get playerTooltipFloatOnTop => 'Float on top';

  @override
  String get playerTooltipExitFloatOnTop => 'Disable float on top';

  @override
  String get playerTooltipPictureInPicture => 'Picture-in-picture';

  @override
  String get playerTooltipExitPictureInPicture => 'Exit picture-in-picture';

  @override
  String get playerPlayingInPictureInPicture => 'Playing in picture-in-picture';

  @override
  String get playerTooltipLockLandscape => 'Lock landscape';

  @override
  String get playerTooltipUnlockOrientation => 'Allow rotation';

  @override
  String get playerTooltipPrevious => 'Previous';

  @override
  String get playerTooltipSeekBack => 'Seek back';

  @override
  String get playerTooltipSeekForward => 'Seek forward';

  @override
  String get playerTooltipMinimize => 'Minimize player';

  @override
  String get miniPlayerOpenPlayer => 'Open player';

  @override
  String get contextMenuMarkWatched => 'Mark as Watched';

  @override
  String get contextMenuMarkUnwatched => 'Mark as Unwatched';

  @override
  String get contextMenuAddToFavorites => 'Add to Favorites';

  @override
  String get contextMenuRemoveFromFavorites => 'Remove from Favorites';

  @override
  String get contextMenuGoToSeason => 'Go to Season';

  @override
  String get contextMenuGoToSeries => 'Go to Series';

  @override
  String get contextMenuHideFromContinueWatching =>
      'Hide from Continue Watching';

  @override
  String get contextMenuHideFromNextUp => 'Hide from Next Up';

  @override
  String get contextMenuAddToCollection => 'Add to Collection';

  @override
  String get contextMenuRemoveFromCollection => 'Remove from Collection';

  @override
  String removeFromCollectionConfirm(String item, String collection) {
    return 'Remove $item from $collection? The item stays in your library.';
  }

  @override
  String get removeFromCollectionFailed => 'Failed to remove from collection';

  @override
  String get settingsAdministrationSubtitle =>
      'Access the server administration panel';

  @override
  String get settingsDynamicContent => 'Dynamic Content';

  @override
  String get settingsDynamicContentSubtitle => 'Media Bar and visual overlays';

  @override
  String get settingsAboutSubtitle =>
      'App version, legal information, and credits';

  @override
  String get settingsSortServersBy => 'Sort Servers By';

  @override
  String get settingsLastUsed => 'Last Used';

  @override
  String get settingsAlphabetical => 'Alphabetical';

  @override
  String get settingsAllowSelfSignedCerts => 'Allow Self-Signed Certificates';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'Trust servers using self-signed or private-CA TLS certificates. Only enable for servers you control. You\'ll be asked again if a server\'s certificate changes.';

  @override
  String get untrustedServerCertificate =>
      'This server\'s certificate isn\'t trusted. If it\'s your own server and uses a self-signed or private certificate, you can allow it here.';

  @override
  String get changedServerCertificateTitle =>
      'This server\'s certificate has changed';

  @override
  String changedServerCertificate(String server) {
    return '$server is using a different certificate than the one you allowed. That\'s normal if it was renewed or the server was set up again. If you don\'t know why it changed, someone on the network could be posing as your server.';
  }

  @override
  String get trustCertificate => 'Trust';

  @override
  String get clientCertTitle => 'Client certificate';

  @override
  String clientCertHost(String host) {
    return 'Certificate for $host';
  }

  @override
  String get clientCertChooseFile => 'Choose file';

  @override
  String get clientCertPassword => 'Certificate password';

  @override
  String get clientCertStartUpload => 'Send from phone';

  @override
  String get clientCertUploadHint =>
      'Scan this code with your phone, or open the address in its browser, then pick the file and enter its password.';

  @override
  String get clientCertStopUpload => 'Stop waiting';

  @override
  String get clientCertNoFileData => 'Couldn\'t read the file. Try again.';

  @override
  String get clientCertPickFailed => 'Couldn\'t open the file picker.';

  @override
  String get clientCertUploadFailed =>
      'Couldn\'t start the upload page. Try again.';

  @override
  String get clientCertNoSecureStorage =>
      'This device has no secure storage, so the certificate can\'t be saved. On Linux, install libsecret and try again.';

  @override
  String get clientCertDecodeFailed =>
      'Couldn\'t read that file as a certificate. Make sure it\'s a .p12 or .pfx.';

  @override
  String get clientCertWrongPassword =>
      'That password doesn\'t unlock this certificate.';

  @override
  String get clientCertRequired =>
      'This server needs a client certificate (mTLS). Add one for this host to continue.';

  @override
  String clientCertExpired(String date) {
    return 'The certificate for this server expired on $date. Replace it to continue.';
  }

  @override
  String get clientCertAddButton => 'Add client certificate';

  @override
  String get settingsClientCertificates => 'Client certificates';

  @override
  String get settingsClientCertificatesSubtitle =>
      'Certificates this app presents to servers that require one (mTLS)';

  @override
  String get clientCertSubject => 'Subject';

  @override
  String clientCertExpires(String date) {
    return 'Expires $date';
  }

  @override
  String get clientCertReplace => 'Replace';

  @override
  String get clientCertAdd => 'Add certificate';

  @override
  String get clientCertAddHostPrompt =>
      'Which server host needs a certificate?';

  @override
  String get itemBlockedByParentalControls => 'This isn\'t available';

  @override
  String get blockedRatingsCeilingHint =>
      'Blocking a rating also blocks everything stronger than it.';

  @override
  String get blockedRatingsUnrankedSection => 'Only blocks itself';

  @override
  String get settingsHomePage => 'Home Page';

  @override
  String get settingsTwentyFourHourClock => '24-Hour Clock';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Use 24-hour time formatting wherever the clock is shown';

  @override
  String get settingsDateFormat => 'Date Format';

  @override
  String get settingsDateFormatDescription =>
      'Choose between month-day, day-month, or locale default for calendar and release dates';

  @override
  String get dateFormatSystem => 'Locale Default';

  @override
  String get dateFormatMonthDay => 'Month / Day (Nov 10)';

  @override
  String get dateFormatDayMonth => 'Day / Month (10 Nov)';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'Show the Surprise me button in the navigation bar';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'Show the genres button in the navigation bar';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'Show the favorites button in the navigation bar';

  @override
  String get settingsShowLiveTvButtonInNavigation =>
      'Show the Live TV button in the navigation bar when the server has a Live TV library';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'Show the libraries button in the navigation bar';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'Show the Seerr button in the navigation bar';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'Always show text labels in the top navigation bar';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'Toggle home page visibility per library. Restart Moonfin for changes to take effect.';

  @override
  String get settingsMediaBarAndLocalPreviews => 'Media Bar & Local Previews';

  @override
  String get settingsVisualOverlays => 'Visual Overlays';

  @override
  String get settingsSeasonalSurprise => 'Seasonal Surprise';

  @override
  String get useNativeEmulator => 'Native Emulation';

  @override
  String get useNativeEmulatorSubtitle =>
      'Play games with native cores instead of the EmulatorJS web player';

  @override
  String get emulatorCores => 'Emulator Cores';

  @override
  String get emulatorCoresSubtitle => 'Download systems to play games natively';

  @override
  String get emulatorCoresDescription =>
      'Choose which systems to install. Cores are provided by the libretro project and let games run natively instead of in a browser view.';

  @override
  String get emulatorCoreDownloading => 'Downloading';

  @override
  String get emulatorCoreUnavailable => 'Not available for this device';

  @override
  String get emulatorCoreDownloadFailed =>
      'Could not download the core. Check your connection and try again.';

  @override
  String emulatorCoreResetSettings(String system) {
    return 'Reset $system settings to defaults';
  }

  @override
  String get emulatorCoreSettingsReset => 'Settings reset to defaults.';

  @override
  String get emulatorCoreResetSettingsFailed =>
      'Could not reset settings. Check your connection and try again.';

  @override
  String get downloadedGames => 'Downloaded Games';

  @override
  String get downloadedGamesSubtitle => 'Free up space used by game files';

  @override
  String get downloadedGamesDescription =>
      'Games are copied to this device before they play. Remove the ones you have finished to free up space. Saves are kept on the server and are not deleted.';

  @override
  String get downloadedGamesEmpty =>
      'No games have been downloaded to this device yet.';

  @override
  String downloadedGamesTotal(int count, String size) {
    return '$count games, $size';
  }

  @override
  String get removeAllDownloadedGames => 'Remove All';

  @override
  String removeDownloadedGameConfirm(String title) {
    return 'Remove $title from this device? It will download again the next time you play it.';
  }

  @override
  String get removeAllDownloadedGamesConfirm =>
      'Remove all downloaded games from this device? They will download again the next time you play them.';

  @override
  String get settingsHigh => 'High';

  @override
  String get settingsLow => 'Low';

  @override
  String get settingsCustomPath => 'Custom Path';

  @override
  String get settingsEnterDownloadFolderPath => 'Enter download folder path';

  @override
  String get settingsConcurrentDownloads => 'Concurrent Downloads';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'Maximum number of items to download at once.';

  @override
  String get settingsAppInfo => 'APP INFO';

  @override
  String get settingsReportAnIssue => 'Report an Issue';

  @override
  String get settingsReportAnIssueSubtitle =>
      'Open the issue tracker on GitHub';

  @override
  String get settingsJoinDiscord => 'Join Discord';

  @override
  String get settingsJoinDiscordSubtitle => 'Chat with the community';

  @override
  String get settingsJoinTheDiscord => 'Join the Discord';

  @override
  String get settingsSupportMoonfin => 'Support Moonfin';

  @override
  String get settingsSupportMoonfinSubtitle =>
      'Donate a coffee to the developer';

  @override
  String get settingsLegal => 'LEGAL';

  @override
  String get settingsLicenses => 'Licenses';

  @override
  String get settingsOpenSourceLicenseNotices => 'Open-source license notices';

  @override
  String get settingsPrivacyPolicy => 'Privacy Policy';

  @override
  String get settingsPrivacyPolicySubtitle => 'How Moonfin handles your data';

  @override
  String get settingsCheckForUpdates => 'Check for Updates';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'Check for the latest Moonfin release';

  @override
  String get settingsBoth => 'Both';

  @override
  String get settingsShuffleContentTypeFilter => 'Shuffle Content Type Filter';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'Audio tracks, processing, and passthrough options';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'Automated playback and sequencing';

  @override
  String get settingsSyncplaySubtitle =>
      'Watch with friends on this server, everyone in step';

  @override
  String get settingsSkipIntrosAndOutros => 'Skip Intros and Outros?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return '$segment Segments';
  }

  @override
  String get settingsMediaSegmentCountdown => 'Media Segment Countdown';

  @override
  String get settingsProgressBar => 'Progress Bar';

  @override
  String get settingsTimer => 'Timer';

  @override
  String get settingsNone => 'None';

  @override
  String get settingsSkipButtonAutoHide => 'Auto Hide Skip Button';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Automatically dismiss the skip intro and outro button after a few seconds.';

  @override
  String get settingsPromptUser => 'Prompt User';

  @override
  String get settingsSkip => 'Skip';

  @override
  String get settingsDoNothing => 'Do Nothing';

  @override
  String get settingsMaxBitrateDescription =>
      'Cap the streaming bitrate. Content above this threshold will be transcoded to fit.';

  @override
  String get settingsMaxResolutionDescription =>
      'Limit the maximum resolution the player will request. Higher-resolution content will be transcoded down.';

  @override
  String get settingsPlayerZoomDescription =>
      'How video is scaled to the screen. Zoom to Fill enlarges the picture until it fills the screen and cuts off the edges. It doesn\'t detect black bars.';

  @override
  String get settingsPlaybackEngineAndroidTv => 'Playback Engine (Android TV)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Choose the default playback engine on Android TV devices. Changes apply to the next playback session.';

  @override
  String get settingsPlaybackEngineMedia3Recommended => 'Media3 (recommended)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (legacy)';

  @override
  String get settingsPlaybackEngineLinux => 'Playback Engine';

  @override
  String get settingsPlaybackEnginePrismaticBeta => 'Prismatic Engine (Beta)';

  @override
  String get settingsPlaybackEnginePrismaticDescription =>
      'Play video with the Prismatic Engine, including HDR and Dolby Vision. Changes apply to the next playback session.';

  @override
  String get settingsRedetectDisplay => 'Re-detect display';

  @override
  String get settingsRedetectDisplayDescription =>
      'Ask the TV again what HDR formats it supports. Use this if Dolby Vision or HDR10 titles are being transcoded after the TV or receiver was powered on late.';

  @override
  String get settingsDisplayIsSdr => 'My TV is not HDR';

  @override
  String get settingsDisplayIsSdrDescription =>
      'Stop advertising HDR support for this display. Use this only if detection keeps reporting HDR your TV can\'t actually show.';

  @override
  String settingsDisplayRedetected(String formats) {
    return 'Display re-detected: $formats';
  }

  @override
  String get settingsDisplayNoHdrDetected => 'No HDR formats detected';

  @override
  String get settingsDisplayMarkedSdr => 'Display saved as SDR';

  @override
  String get settingsDolbyVisionFallback => 'Dolby Vision Fallback';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Behavior for Dolby Vision titles on devices without Dolby Vision decoding.';

  @override
  String get settingsAskEachTime => 'Ask each time';

  @override
  String get settingsPreferHdr10Fallback => 'Prefer HDR10 fallback';

  @override
  String get settingsPreferServerTranscode => 'Prefer server transcode';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision Profile 7 Direct Play';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Controls whether Dolby Vision profile 7 enhancement-layer streams should direct play.';

  @override
  String get settingsAutoAftkrtEnabled => 'Auto';

  @override
  String get settingsEnabledOnThisDevice => 'Enabled';

  @override
  String get settingsDisabledPreferTranscode => 'Off';

  @override
  String get settingsResumeRewindDescription =>
      'When resuming playback (from Continue Watching or a media item page), how many seconds should be rewound?';

  @override
  String get settingsUnpauseRewindDescription =>
      'When resuming playback after pressing the pause button, how many seconds should be rewound?';

  @override
  String get settingsSkipBackLengthDescription =>
      'How many seconds to jump back after pressing the rewind button.';

  @override
  String get settingsOneSecond => '1 second';

  @override
  String get settingsThreeSeconds => '3 seconds';

  @override
  String get settingsFortyFiveSeconds => '45 seconds';

  @override
  String get settingsSixtySeconds => '60 seconds';

  @override
  String get settingsSkipForwardLengthDescription =>
      'How many seconds to jump forward after pressing the fast forward button.';

  @override
  String get settingsHideControlsAfter => 'Hide Controls After';

  @override
  String get settingsHideControlsAfterDescription =>
      'How long the player controls stay on screen after your last button press, tap or mouse move.';

  @override
  String get settingsHdrControlsDimming => 'Dim Controls in HDR';

  @override
  String get settingsHdrControlsDimmingDescription =>
      'White looks far brighter next to HDR video, so the player controls dim by this much while it plays.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'Bitstream AC3 to external decoder';

  @override
  String get settingsCinemaMode => 'Cinema Mode';

  @override
  String get settingsCinemaModeSubtitle =>
      'Play trailers/prerolls before a main feature';

  @override
  String get settingsCinemaModeEpisodes => 'Cinema Mode for episodes';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Also play prerolls before TV episodes';

  @override
  String get settingsNextUpDisplayDescription =>
      'Extended shows a full card with episode artwork and description. Minimal shows a compact countdown overlay. Disabled hides the prompt entirely.';

  @override
  String get settingsShort => 'Short';

  @override
  String get settingsLong => 'Long';

  @override
  String get settingsVeryLong => 'Very Long';

  @override
  String get settingsVideoStartDelay => 'Video Start Delay';

  @override
  String settingsMillisecondsValue(int value) {
    return '$value ms';
  }

  @override
  String get settingsLiveTvDirect => 'Live TV Direct Play';

  @override
  String get settingsLiveTvDirectSubtitle => 'Enable direct play for Live TV';

  @override
  String get settingsOpenGroups => 'Open Watch Parties';

  @override
  String get settingsOpenGroupsSubtitle => 'Start one or join one in progress';

  @override
  String get settingsSyncplayEnabled => 'Watch Parties';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'Watch with friends on this server, everyone in step';

  @override
  String get settingsSyncplayButton => 'Show Watch Parties button';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'Show the Watch Parties button on the navigation bar';

  @override
  String get settingsSyncplayAdvancedCorrection => 'Advanced correction';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'Delays and extra offset';

  @override
  String get settingsSyncplaySyncCorrection => 'Sync correction';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'Keep this device in step with the room';

  @override
  String get settingsSyncplaySpeedToSync => 'Speed to sync';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'Play a little faster or slower to catch up';

  @override
  String get settingsSyncplaySkipToSync => 'Skip to sync';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'Jump ahead when it\'s too far off';

  @override
  String get settingsSyncplayMinimumSpeedDelay => 'Minimum Speed Delay';

  @override
  String get settingsSyncplayMaximumSpeedDelay => 'Maximum Speed Delay';

  @override
  String get settingsSyncplaySpeedDuration => 'Speed Duration';

  @override
  String get settingsSyncplayMinimumSkipDelay => 'Minimum Skip Delay';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay Extra Offset';

  @override
  String get onNow => 'On Now';

  @override
  String get collections => 'Collections';

  @override
  String get lastPlayed => 'Last Played';

  @override
  String libraryNameWithServer(String libraryName, String serverName) {
    return '$libraryName ($serverName)';
  }

  @override
  String latestLibraryName(String libraryName) {
    return 'Recently Added $libraryName';
  }

  @override
  String recentlyReleasedLibraryName(String libraryName) {
    return 'Recently Released $libraryName';
  }

  @override
  String get autoplayNextEpisode => 'Autoplay Next Episode';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'Automatically play the next episode when available.';

  @override
  String get skipSilenceTitle => 'Skip Silence';

  @override
  String get skipSilenceSubtitle =>
      'Automatically skip silent audio segments when supported by the stream.';

  @override
  String get allowExternalAudioEffectsTitle => 'Allow External Audio Effects';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'Allow equalizer and effects apps (e.g. Wavelet) to attach to Media3 playback sessions.';

  @override
  String get disableTunnelingTitle => 'Disable tunneling';

  @override
  String get disableTunnelingSubtitle =>
      'Force non-tunneled playback. Useful on devices with tunneling audio/video discontinuities.';

  @override
  String get enableTunnelingTitle => 'Enable Tunneling';

  @override
  String get enableTunnelingSubtitle =>
      'Advanced. Routes audio and video through a coupled hardware path. Off by default because it causes audio/video dropouts on some devices.';

  @override
  String get mapDolbyVisionP7Title =>
      'Always Play Dolby Vision Profile 7 as HDR10';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'Skip the profile 8 conversion and strip Dolby Vision profile 7 streams to HDR10-compatible HEVC. Use this if converted streams look wrong.';

  @override
  String get stripDolbyVisionHdr10PlusTitle =>
      'Play Dolby Vision with HDR10+ as HDR10+';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'Drop the Dolby Vision layer from videos that also have HDR10+. Turn this on if those videos play with sound but a black screen.';

  @override
  String get subtitlesUseEmbeddedStyles => 'Use Embedded Subtitle Styles';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'Apply colours, fonts, and positioning embedded in the subtitle track. Disable to use your caption style preferences instead.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'Use Embedded Subtitle Font Sizes';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'Apply font-size hints embedded in the subtitle track. Disable to use the subtitle size from your style preferences.';

  @override
  String get showMediaDetailsOnLibraryPage => 'Show Media Details';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'Show details of the selected item at the top of Library pages.';

  @override
  String get libraryCardTitles => 'Titles Under Posters';

  @override
  String get libraryCardTitlesDescription =>
      'Show each item\'s title and details below its artwork in library grids.';

  @override
  String get useDetailedSubHeadings => 'Use Detailed Sub-Headings';

  @override
  String get useDetailedSubHeadingsDescription =>
      'Show detailed or minimal subrow on Library pages.';

  @override
  String get savedThemesDeleteDialogTitle => 'Delete saved theme?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'Remove \"$themeName\" from this device cache?';
  }

  @override
  String get themeStore => 'Theme Store';

  @override
  String get themeStoreSubtitle => 'Browse and save community themes';

  @override
  String get themeStoreDescription =>
      'Save a theme to use it like your other saved themes.';

  @override
  String get themeStoreEmpty => 'No themes are available right now.';

  @override
  String get themeStoreLoadFailed =>
      'Couldn\'t load the Theme Store. Check your connection and try again.';

  @override
  String get themeStoreSave => 'Save';

  @override
  String get themeStoreSaveAndApply => 'Save & apply';

  @override
  String get themeStoreSaved => 'Saved';

  @override
  String get themeStoreInvalidMessage => 'This theme couldn\'t be loaded.';

  @override
  String get themeStoreNetworkErrorMessage =>
      'Couldn\'t download this theme. Check your connection and try again.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return 'Saved \"$themeName\".';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return 'Deleted \"$themeName\" from this device.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return 'Could not delete \"$themeName\".';
  }

  @override
  String get savedThemesTitle => 'Saved Themes';

  @override
  String get savedThemesEmpty => 'No saved themes were found for this server.';

  @override
  String get savedThemesListDescription =>
      'Themes from your server and the ones you saved from the Theme Store. Only Theme Store themes can be deleted here.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • Currently active';
  }

  @override
  String get savedThemesDeleteTooltip => 'Delete saved theme';

  @override
  String get savedThemesManageSubtitle =>
      'Manage downloaded plugin themes on this device';

  @override
  String get themePreview => 'Preview';

  @override
  String get themePreviewKeep => 'Keep';

  @override
  String get themePreviewRevert => 'Revert';

  @override
  String themeLayoutPromptTitle(String themeName) {
    return '$themeName has its own layout';
  }

  @override
  String themeLayoutPromptMessage(String settings) {
    return 'Use its layout on this device too? It changes: $settings.';
  }

  @override
  String get themeLayoutUse => 'Use its layout';

  @override
  String get themeLayoutKeepMine => 'Keep mine';

  @override
  String get themeLayoutRestore => 'Restore my previous layout';

  @override
  String get themeLayoutScreens => 'Details Page Layout';

  @override
  String get themeLayoutMediaBar => 'Media Bar Layout';

  @override
  String get themeScreenLayouts => 'Use the Theme\'s Layout';

  @override
  String themeMediaBarLayoutSubtitle(String themeName) {
    return '$themeName lays out the media bar its own way, in place of the mode above';
  }

  @override
  String themeScreenLayoutsSubtitle(String themeName) {
    return '$themeName lays out this page its own way, in place of the style above';
  }

  @override
  String get themeEditor => 'Theme Editor';

  @override
  String get themeEditorSubtitle =>
      'Open the Moonfin Theme Editor in your browser';

  @override
  String get homeScreen => 'Home Screen';

  @override
  String get bottomBar => 'Bottom Bar';

  @override
  String get homeRowsStyleClassic => 'Classic';

  @override
  String get homeRowsStyleModern => 'Modern';

  @override
  String get homeRowsStyleCarousel => 'Carousel';

  @override
  String get homeRowsSection => 'Home Rows';

  @override
  String get rowsType => 'Row Type';

  @override
  String get rowsTypeDescription =>
      'Classic keeps per-row image type and info overlay. Modern uses portrait-to-backdrop rows. Carousel adds a details panel under each row.';

  @override
  String get modernCardsOnMyMediaRow => 'Modern cards on My Media row';

  @override
  String get modernCardsOnMyMediaRowDescription =>
      'Display customizable posters that expand on focus. Disable to always show landscape thumbnail.';

  @override
  String get homeRowsAllRows => 'All rows';

  @override
  String get homeRowsAllRowsTypeDescription =>
      'Rows set to Follow All rows use this';

  @override
  String get homeRowsAllRowsImageTypeDescription =>
      'Card image for rows set to Follow All rows';

  @override
  String get homeRowTypeCarouselDescription => 'Details panel under the row';

  @override
  String get homeRowTypeModernDescription => 'Short info line under the card';

  @override
  String get homeRowTypeClassicDescription =>
      'Pick an image type, details at the top of Home';

  @override
  String get homeRowTypeClassicPlainDescription =>
      'Cards keep their shape, no details';

  @override
  String get homeRowFollowAllRows => 'Follow All rows';

  @override
  String homeRowFollowAllRowsNow(String type) {
    return '$type right now';
  }

  @override
  String homeRowFollowAllRowsLine(String type) {
    return 'Follow All rows ($type)';
  }

  @override
  String get homeRowDetailsOn => 'Details on';

  @override
  String get homeRowDetailsOff => 'Details off';

  @override
  String get homeRowDetailsCarouselDescription =>
      'Show the focused item\'s details in the panel under the row';

  @override
  String get homeRowDetailsModernDescription =>
      'Show the focused item\'s ratings and overview under its card';

  @override
  String get homeRowDetailsClassicDescription =>
      'Show the focused item\'s details at the top of Home';

  @override
  String get homeRowImageTypeDescription => 'Card image for this row';

  @override
  String get homeRowOptions => 'Options';

  @override
  String get homeRowShowOnHome => 'Show on Home';

  @override
  String get homeRowMusicNote =>
      'Music rows keep square covers and never show details, so Carousel, Image Type and Details aren\'t offered here.';

  @override
  String get homeRowMyMediaNote =>
      'My Media keeps its library tiles and never shows details, so Carousel, Image Type and Details aren\'t offered here.';

  @override
  String get homeRowMergedNextUpNote =>
      'Merged with Continue Watching, which sets this row\'s look.';

  @override
  String get sortOrder => 'Sort Order';

  @override
  String get ascending => 'Ascending';

  @override
  String get descending => 'Descending';

  @override
  String get displayFavoritesRows => 'Display Favorites Rows';

  @override
  String get displayFavoritesRowsSubtitle =>
      'Show Favorite Movies, Series, and other favorite rows in Home Sections.';

  @override
  String get favoritesRowSorting => 'Favorites Row Sorting';

  @override
  String get favoritesRowSortingDescription =>
      'Sort Favorites rows by date added, release date, alphabetically, and more.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Sort Favorites rows in ascending or descending order.';

  @override
  String get displayCollectionsRows => 'Display Collections Rows';

  @override
  String get displayCollectionsRowsSubtitle =>
      'Show Collections rows in Home Sections.';

  @override
  String get collectionsRowSorting => 'Collections Row Sorting';

  @override
  String get collectionsRowSortingDescription =>
      'Sort Collections rows by date added, release date, alphabetically, and more.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Sort Collections rows in ascending or descending order.';

  @override
  String get collectionsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayGenresRows => 'Display Genres Rows';

  @override
  String get displayGenresRowsSubtitle => 'Show Genres rows in Home Sections.';

  @override
  String get genresRowSorting => 'Genres Row Sorting';

  @override
  String get genresRowSortingDescription =>
      'Sort Genres rows by date added, release date, alphabetically, and more.';

  @override
  String get genresRowSortOrderDescription =>
      'Sort Genres rows in ascending or descending order.';

  @override
  String get genresRowItems => 'Genres Row Items';

  @override
  String get genresRowItemsDescription =>
      'Show Movies, Series, or both in Genres rows.';

  @override
  String get displayStudiosRows => 'Display Studio Row';

  @override
  String get displayStudiosRowsSubtitle => 'Show Studio row in Home Sections.';

  @override
  String get sinceYouWatched => 'Since You Watched';

  @override
  String get sinceYouWatchedRowTitle => 'Since you watched';

  @override
  String sinceYouWatchedItemRowTitle(String title) {
    return 'Since you watched \"$title\"';
  }

  @override
  String sinceYouWatchedRowNumber(int number) {
    return 'Since You Watched Row $number';
  }

  @override
  String get displaySinceYouWatchedRows => 'Display Since You Watched Rows';

  @override
  String get displaySinceYouWatchedRowsSubtitle =>
      'Show and customize Since You Watched rows in Home Sections.';

  @override
  String get sinceYouWatchedSource => 'Recommendation Source';

  @override
  String get sinceYouWatchedSourceDescription =>
      'Choose recommendation source (Moonfin Recommends custom local algorithm, Server Recommends from your media server, or TMDb\'s similarity metrics. Note: Online recommendations require Seerr integration).';

  @override
  String get sinceYouWatchedSourceLocal => 'Moonfin Recommends';

  @override
  String get sinceYouWatchedSourceServer => 'Server Recommends';

  @override
  String get sinceYouWatchedSourceOnline => 'TMDb Similarity';

  @override
  String get sinceYouWatchedSourceType => 'Source Type';

  @override
  String get sinceYouWatchedSourceTypeDescription =>
      'Choose type of items to recommend';

  @override
  String get sinceYouWatchedSourceItem => 'Source Item';

  @override
  String get sinceYouWatchedSourceItemDescription =>
      'Choose which source item to base recommendations on';

  @override
  String get sinceYouWatchedRecentlyWatched => 'Recently Watched';

  @override
  String get sinceYouWatchedNumRows => 'Number of Rows to Add';

  @override
  String get sinceYouWatchedNumRowsDescription =>
      'Choose how many Since You Watched rows to display (1-5)';

  @override
  String get sinceYouWatchedIncludeWatched => 'Include Previously Watched';

  @override
  String get sinceYouWatchedIncludeWatchedSubtitle =>
      'Include watched items in recommendations';

  @override
  String get studiosRowSorting => 'Studio Row Sorting';

  @override
  String get studiosRowSortingDescription =>
      'Studio row by name, recently added, and more.';

  @override
  String get studiosRowSortOrderDescription =>
      'Choose Ascending or Descending sort order.';

  @override
  String get selectStudiosToInclude => 'Select Studios to Include';

  @override
  String get selectStudiosToIncludeDescription =>
      'Select which studios should be included on the home row.';

  @override
  String get selectAllStudios => 'Select All';

  @override
  String get deselectAllStudios => 'Deselect All';

  @override
  String get tvStudiosFilter => 'TV Studios';

  @override
  String get movieStudiosFilter => 'Movie Studios';

  @override
  String get selectedStudiosFilter => 'Selected Studios';

  @override
  String get unselectedStudiosFilter => 'Unselected Studios';

  @override
  String get filtersHeader => 'Filters';

  @override
  String get showHeader => 'Show';

  @override
  String get displayPlaylistsRows => 'Display Playlist Rows';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'Show Playlist rows in Home Sections.';

  @override
  String get playlistsRowSorting => 'Playlist Row Sorting';

  @override
  String get playlistsRowSortingDescription =>
      'Sort Playlist rows by date added, release date, alphabetically, and more.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Sort Playlist rows in ascending or descending order.';

  @override
  String get playlistsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayAudioRows => 'Display Audio Rows';

  @override
  String get displayAudioRowsSubtitle => 'Show Audio rows in Home Sections.';

  @override
  String get audioRowsSorting => 'Audio Rows sorting';

  @override
  String get audioRowsSortingDescription =>
      'Sort Audio rows by date added, release date, alphabetically, and more.';

  @override
  String get audioRowsSortOrderDescription =>
      'Sort Audio rows in ascending or descending order.';

  @override
  String get sorting => 'Sorting';

  @override
  String get imdbRowsSorting => 'IMDb Row Sorting';

  @override
  String get imdbRowsSortingDescription =>
      'Sort IMDb rows by name, release date, rating, and more.';

  @override
  String get imdbRowsSortOrderDescription =>
      'Sort IMDb rows in ascending or descending order.';

  @override
  String get tmdbRowsSorting => 'TMDB Row Sorting';

  @override
  String get tmdbRowsSortingDescription =>
      'Sort TMDB rows by name, release date, rating, and more.';

  @override
  String get tmdbRowsSortOrderDescription =>
      'Sort TMDB rows in ascending or descending order.';

  @override
  String get seerrRowsSorting => 'Seerr Row Sorting';

  @override
  String get seerrRowsSortingDescription =>
      'Sort Seerr rows by name, release date, rating, and more.';

  @override
  String get seerrRowsSortOrderDescription =>
      'Sort Seerr rows in ascending or descending order.';

  @override
  String get externalRowSortDefault => 'Default (List Order)';

  @override
  String get externalRowSortName => 'Name';

  @override
  String get externalRowSortReleaseDate => 'Release Date';

  @override
  String get externalRowSortRating => 'Rating';

  @override
  String get externalRowSortPopularity => 'Popularity';

  @override
  String get externalRowSortShuffle => 'Shuffle';

  @override
  String get audioPlaylists => 'Audio Playlists';

  @override
  String get appearance => 'Appearance';

  @override
  String get layout => 'Layout';

  @override
  String get theme => 'Theme';

  @override
  String get keyboard => 'Keyboard';

  @override
  String get navButtons => 'Buttons';

  @override
  String get rendering => 'Rendering';

  @override
  String get mpvConfiguration => 'MPV configuration';

  @override
  String get cardSize => 'Card Size';

  @override
  String get externalPlayerApp => 'External Player App';

  @override
  String get externalPlayerAppDescription =>
      'Set external player to enable long-press play option';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'Show app chooser when playback starts.';

  @override
  String get loadingInstalledPlayers => 'Loading installed players...';

  @override
  String get connection => 'Connection';

  @override
  String get locallyDecodedCodecs => 'Locally Decoded Codecs';

  @override
  String get transcodeTargetCodecs => 'Transcode Target Codecs';

  @override
  String get passthrough => 'Passthrough';

  @override
  String get supportedOnThisDevice => 'Supported on this device';

  @override
  String get notSupportedOnThisDevice => 'Not Supported on this device';

  @override
  String get mediaPlayerBehavior => 'Media Player Behavior';

  @override
  String get playbackEnhancements => 'Playback Enhancements';

  @override
  String get alwaysOn => 'Always on.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'Replace Skip Outro with Next Up Display';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'Show the Next Up overlay instead of the Skip Outro button.';

  @override
  String get playerRouting => 'Player Routing';

  @override
  String get preferSoftwareDecoders => 'Prefer Software Decoders';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'Use FFmpeg (audio) and libgav1 (AV1) before hardware decoders. Disable if HDMI audio passthrough breaks.';

  @override
  String get hevcSoftwareDirectPlay => 'Direct Play HEVC (Software Decode)';

  @override
  String get hevcSoftwareDirectPlaySubtitle =>
      'Play HEVC up to 1080p from the original file instead of asking the server to transcode it. This Apple TV decodes it in software, so heavy 10-bit or high bitrate files may stutter.';

  @override
  String get av1SoftwareUhdDirectPlay => 'Direct Play 4K AV1 (Software Decode)';

  @override
  String get av1SoftwareUhdDirectPlaySubtitle =>
      'Play AV1 above 1080p, including HDR10, from the original file instead of asking the server to transcode it. This device decodes AV1 in software, so heavy 4K or high bitrate files may stutter.';

  @override
  String get cadenceSlowdown => 'Smooth 24 fps on a 60 Hz TV';

  @override
  String get cadenceSlowdownSubtitle =>
      'When Match Frame Rate is off, play 24 fps video 0.1% slower so it fits the TV without dropped frames. Not used when audio is passed through to a receiver.';

  @override
  String get upscaleLowResolutionVideo => 'Upscale video below 1080p';

  @override
  String get upscaleLowResolutionVideoSubtitle =>
      'Sharpens SD and 720p video to fit your screen. Needs iOS, tvOS or macOS 26 and uses more power. HDR and Dolby Vision play as usual.';

  @override
  String get upscaleFullHdVideo => 'Upscale 1080p video';

  @override
  String get upscaleFullHdVideoSubtitle =>
      'Sharpens 1080p video on screens above 1080p, like a 4K TV. Needs iOS, tvOS or macOS 26 and uses more power. On Apple TV, Dolby Atmos in Dolby Digital Plus plays as plain surround.';

  @override
  String get upscaleAnimationLineArt => 'Upscale anime with line art';

  @override
  String get upscaleAnimationLineArtSubtitle =>
      'Uses a scaler made for drawn animation on animated shows and anything in the Anime genre, up to 1080p. Needs iOS, tvOS or macOS 26 and uses more power.';

  @override
  String get hdrToneMapping => 'HDR tone mapping';

  @override
  String get hdrToneMappingDescription =>
      'Set this to your screen\'s peak brightness, and HDR10 titles mastered brighter get tone mapped to it in Moonfin instead of by the screen. Needs tvOS or macOS 26. Dolby Vision and HDR10+ play as usual. On Apple TV, Dolby Atmos in Dolby Digital Plus plays as plain surround.';

  @override
  String get binauralHeadphones => 'Binaural audio for headphones';

  @override
  String get binauralHeadphonesSubtitle =>
      'Plays 5.1 and 7.1 audio as 3D stereo, so surround sound comes from around you. Only used while headphones are connected.';

  @override
  String get atmosSpeakerLayout => 'Atmos speaker layout';

  @override
  String get atmosSpeakerLayoutDescription =>
      'Keeps Dolby Atmos on videos the Apple TV decodes itself, such as AV1. Pick the speaker layout of your receiver or soundbar, or leave it off if it has no Atmos.';

  @override
  String get loudnessTarget => 'Loudness target';

  @override
  String get loudnessTargetDescription =>
      'Raises quietly mixed movies and shows to an even loudness. It never turns anything down. While it\'s on, Atmos plays as plain surround and passthrough is off.';

  @override
  String get loudnessTargetStandard => 'Standard (-24 LUFS)';

  @override
  String get loudnessTargetLoud => 'Loud (-16 LUFS)';

  @override
  String get bufferAhead => 'Buffer Ahead';

  @override
  String get bufferAheadDescription =>
      'How far ahead a video loads while it plays. More helps on a weak connection but uses more storage. Live TV and transcoded videos aren\'t affected.';

  @override
  String get bufferAheadWholeVideo => 'Whole video';

  @override
  String get cadenceTipTitle => 'Turn On Match Frame Rate';

  @override
  String get cadenceTipMessage =>
      'This video can\'t play smoothly at your TV\'s current refresh rate. On your Apple TV, open Settings > Video and Audio > Match Content and turn on Match Frame Rate.';

  @override
  String get cadenceTipSlowdownHint =>
      'Or turn on Smooth 24 fps on a 60 Hz TV in Moonfin under Playback > Quality & Decoding.';

  @override
  String get useExternalPlayer => 'Always Use External Player';

  @override
  String get useExternalPlayerSubtitle =>
      'Open video playback in your selected external app on Android TV.';

  @override
  String get externalPlayerLiveTvOnly => 'Live TV Only';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'Use the external player for Live TV and keep everything else in the built-in player.';

  @override
  String get automaticQueuing => 'Automatic Queuing';

  @override
  String get preferSdhSubtitles => 'Prefer SDH Subtitles';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Prioritize SDH/CC subtitle tracks when auto-selecting.';

  @override
  String get preferTextSubtitles => 'Prefer Text Subtitles';

  @override
  String get preferTextSubtitlesSubtitle =>
      'Prioritize text-based subtitles (SRT, VTT) over image-based formats (PGS, VobSub).';

  @override
  String get preferExternalSubtitles => 'Prefer External Subtitles';

  @override
  String get preferExternalSubtitlesSubtitle =>
      'Prioritize external subtitle files over embedded tracks.';

  @override
  String get rewindSubtitles => 'Subtitles on Short Rewind';

  @override
  String get rewindSubtitlesDescription =>
      'With subtitles off, going back 30 seconds or less shows them until playback catches up.';

  @override
  String get quickSubtitleToggle => 'Quick Subtitle Toggle';

  @override
  String get quickSubtitleToggleDescriptionTv =>
      'Press Up while controls are hidden or short-press the CC remote button to toggle subtitles on and off. Long-press CC to pick a track.';

  @override
  String get quickSubtitleToggleDescriptionMobile =>
      'Tap the subtitle button to toggle subtitles on and off. Long-press it to pick a track.';

  @override
  String get quickSubtitleToggleDescriptionDesktop =>
      'Press C or click the subtitle button to toggle subtitles on and off. Long-press the button to pick a track.';

  @override
  String get quickSubtitleToggleToast => 'Subtitle Toggle Notification';

  @override
  String get quickSubtitleToggleToastDescription =>
      'Show a brief notification when quick-toggling subtitles.';

  @override
  String get playerSubtitlesOff => 'Subtitles: Off';

  @override
  String playerSubtitlesOn(String track) {
    return 'Subtitles: $track';
  }

  @override
  String get playerNoSubtitlesAvailable => 'No subtitles available';

  @override
  String get webDiagnostics => 'Web diagnostics';

  @override
  String get webDiagnosticsTitle => 'Moonfin Web Diagnostics';

  @override
  String get webDiagnosticsIntro =>
      'Use this page to diagnose browser connectivity issues (CORS, mixed content, and discovery settings).';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'Detected Mixed-Content Failure';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'Detected CORS/Preflight Failure';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Moonfin detected an HTTPS page trying to call an HTTP server URL. Browsers block this request before it reaches your server.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Moonfin detected a browser-level request failure that is commonly caused by missing CORS or preflight headers on the media server.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'Target URL: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'Detail: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext => 'Current Runtime Context';

  @override
  String get webDiagnosticsOrigin => 'Origin';

  @override
  String get webDiagnosticsScheme => 'Scheme';

  @override
  String get webDiagnosticsPluginMode => 'Plugin Mode';

  @override
  String get webDiagnosticsWebRtcScan => 'WebRTC Scan';

  @override
  String get webDiagnosticsForcedServerUrl => 'Forced Server URL';

  @override
  String get webDiagnosticsDefaultServerUrl => 'Default Server URL';

  @override
  String get webDiagnosticsDiscoveryProxyUrl => 'Discovery Proxy URL';

  @override
  String get notConfigured => 'not configured';

  @override
  String get webDiagnosticsMixedContent => 'Mixed Content';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'This page is loaded over HTTPS, but one or more configured URLs are HTTP. Browsers block HTTPS pages from calling HTTP APIs.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'Fix: serve your media server or proxy endpoint via HTTPS, or load Moonfin over HTTP on trusted local networks only.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'No obvious mixed-content configuration detected from current runtime settings.';

  @override
  String get webDiagnosticsCorsChecklist => 'CORS Checklist';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Allow the browser origin in Access-Control-Allow-Origin.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Include Authorization, X-Emby-Authorization, and X-Emby-Token in Access-Control-Allow-Headers.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• Expose Content-Range and Accept-Ranges for streaming and seek behavior.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• Return 204 to OPTIONS preflight requests.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'Example Header Snippet (nginx-style)';

  @override
  String get note => 'Note';

  @override
  String get webDiagnosticsNonWebNote =>
      'This diagnostics route is intended for web builds. If you are seeing this on another platform, these checks may not apply.';

  @override
  String get backToServerSelect => 'Back To Server Select';

  @override
  String get signOutAllUsers => 'Sign Out All Users';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'Microphone permission is permanently denied. Enable it in system settings.';

  @override
  String get voiceSearchPermissionRequired =>
      'Microphone permission is required for voice search.';

  @override
  String get voiceSearchNoMatch => 'Did not catch that. Try again.';

  @override
  String get voiceSearchNoSpeechDetected => 'No speech detected.';

  @override
  String get voiceSearchMicrophoneError => 'Microphone error.';

  @override
  String get voiceSearchNeedsInternet => 'Voice search needs internet.';

  @override
  String get voiceSearchServiceBusy => 'Voice service is busy. Try again.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'Microphone permission is permanently denied.';

  @override
  String get microphonePermissionDenied => 'Microphone permission is denied.';

  @override
  String get speechRecognitionUnavailable =>
      'Speech recognition is unavailable on this device.';

  @override
  String get openIosRoutePicker => 'Open iOS route picker';

  @override
  String get airPlayRoutePickerUnavailable =>
      'AirPlay route picker is unavailable on this device.';

  @override
  String get videos => 'Videos';

  @override
  String get programs => 'Programs';

  @override
  String get songs => 'Songs';

  @override
  String get photoAlbums => 'Photo Albums';

  @override
  String get photos => 'Photos';

  @override
  String get people => 'People';

  @override
  String get recentlyReleasedEpisodes => 'Recently Released Episodes';

  @override
  String get watchAgain => 'Watch Again';

  @override
  String get guestAppearances => 'Guest Appearances';

  @override
  String get appearancesSeerr => 'Appearances (Seerr)';

  @override
  String get crewContributionsSeerr => 'Crew Contributions (Seerr)';

  @override
  String get personWebsite => 'Official website';

  @override
  String get watchWithGroup => 'Watch with group';

  @override
  String get watchPartyGroupSubtitles => 'Subtitles for everyone';

  @override
  String get watchPartyOwnSubtitles => 'Each person\'s choice';

  @override
  String get watchPartyLobby => 'In the lobby';

  @override
  String get watchPartyUpNextLabel => 'Up next';

  @override
  String get watchPartyRoomSettings => 'Room settings';

  @override
  String get watchPartyCodeOrLink => 'Room code or invite link';

  @override
  String get watchPartyCopyInvite => 'Copy invite link';

  @override
  String get watchPartyInviteCopied => 'Invite link copied';

  @override
  String get watchPartyLetEveryoneVote => 'Let everyone vote on movies';

  @override
  String get watchPartyVoteHelp =>
      'Add movies for everyone to vote on, then play the one you want. TV episodes are still your pick.';

  @override
  String get watchPartyGuestVoteHelp =>
      'Vote for what you want to watch. The host plays one.';

  @override
  String get watchPartySearchMovies => 'Search movies';

  @override
  String get watchPartyNoSuggestions => 'No movies to vote on yet.';

  @override
  String get watchPartySuggested => 'Added to the Watch Party vote';

  @override
  String watchPartyVoteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count votes',
      one: '$count vote',
    );
    return '$_temp0';
  }

  @override
  String get watchParty => 'Watch Party';

  @override
  String get watchPartyUnavailable => 'This server doesn\'t offer Watch Party.';

  @override
  String get watchPartyRoomCode => 'Room code';

  @override
  String get watchPartyStart => 'Start a watch party';

  @override
  String get watchPartyPickTitle =>
      'Open a title and choose Watch with group to pick what everyone watches.';

  @override
  String get watchPartyWaitingForHost =>
      'Waiting for the host to pick something.';

  @override
  String get watchPartyShareCode =>
      'Others join with this code from their Watch Party screen.';

  @override
  String get watchPartyReconnecting => 'Reconnecting...';

  @override
  String get watchPartyOffline => 'offline';

  @override
  String get watchPartyStartForEveryone => 'Start for everyone';

  @override
  String watchPartyResumeAt(String time) {
    return 'Resume at $time';
  }

  @override
  String get watchPartyStartFromBeginning => 'Start from the beginning';

  @override
  String watchPartyResumeWhere(String name) {
    return 'Where $name left off, the earliest anyone here has reached.';
  }

  @override
  String get watchPartyResumeEarliest =>
      'The earliest point anyone here has reached.';

  @override
  String get watchPartyResumeYours =>
      'Where you left off. Everyone starts from there.';

  @override
  String watchPartyResumeNotStarted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count people haven\'t started it yet.',
      one: '1 person hasn\'t started it yet.',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyBackToLobby => 'Back to the lobby';

  @override
  String get watchPartyGuestsCanPause => 'Guests can play and pause';

  @override
  String get watchPartyEnd => 'End for everyone';

  @override
  String get watchPartyEnded => 'The Watch Party has ended.';

  @override
  String get watchPartyStaged => 'Picked for the Watch Party';

  @override
  String watchPartyUpNext(String title) {
    return 'Up next: $title';
  }

  @override
  String get watchParties => 'Watch Parties';

  @override
  String get watchPartyStartWith => 'Start parties with';

  @override
  String get watchPartyServiceMoonbaseHint =>
      'Chat, reactions and voting. Runs on Moonbase.';

  @override
  String get watchPartyServiceSyncPlayHint =>
      'Jellyfin\'s own. Friends on other Jellyfin apps can join.';

  @override
  String get watchPartyServiceNote =>
      'You can join rooms of both kinds. This only picks what you start.';

  @override
  String get watchPartyDuringParty => 'During a party';

  @override
  String get watchPartyChatOverlay => 'Show chat over the video';

  @override
  String get watchPartyChatOverlaySubtitle =>
      'New messages show for a few seconds';

  @override
  String get watchPartyAlerts => 'Party alerts';

  @override
  String get watchPartyAlertsSubtitle =>
      'Tell me when someone on this server starts one';

  @override
  String get watchPartyJoinWithCode => 'Join with a code';

  @override
  String get watchPartyOnThisServer => 'On this server';

  @override
  String watchPartyCountOnServer(int count) {
    return '$count on this server';
  }

  @override
  String get watchPartyRoomsHint =>
      'You need access to the item to join. A room closes when its last person leaves.';

  @override
  String get watchPartyRoomsEmpty =>
      'Parties you can watch show up here. Got a code from someone? Pick Join with a code.';

  @override
  String get watchPartyPasteHint =>
      'Pasting an invite link here works too. On a phone, the link opens Moonfin straight into the party.';

  @override
  String watchPartyWatchingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count watching',
      one: '$count watching',
    );
    return '$_temp0';
  }

  @override
  String watchPartyHostsParty(String name) {
    return '$name\'s party';
  }

  @override
  String get watchPartyEveryoneControlsShort => 'Everyone controls';

  @override
  String get watchPartyVotingNow => 'Voting on what to watch';

  @override
  String get watchPartyNeedsMoonbase =>
      'Watch Parties need Moonbase on this server';

  @override
  String get watchPartyNeedsMoonbaseHint =>
      'Ask whoever runs the server to install the Moonbase plugin. On Jellyfin, SyncPlay still works without it.';

  @override
  String get watchPartyWrongPin => 'That PIN didn\'t work. Try again.';

  @override
  String get watchPartyTooManyTries => 'Too many tries. Wait a minute.';

  @override
  String get watchPartyFull => 'This party is full.';

  @override
  String get watchPartyNoSuchCode => 'No room has that code.';

  @override
  String get watchPartyNoAccess =>
      'You don\'t have access to what they\'re watching.';

  @override
  String get watchPartyRemoved => 'The host removed you from the party.';

  @override
  String get watchPartyYours => 'Your watch party';

  @override
  String get watchPartyInviteHint =>
      'Paste it in any chat. It opens a page on this server with an Open in Moonfin button.';

  @override
  String get watchPartySendInvite => 'Send the invite';

  @override
  String get watchPartyScanInvite =>
      'Scan with your phone to get the invite link, then send it from there. Or just share the code.';

  @override
  String get watchPartyStartsTogether =>
      'Play waits for everyone\'s player, 10 seconds at most, then counts down 3, 2, 1.';

  @override
  String get watchPartyStatusInSync => 'In sync';

  @override
  String get watchPartyStatusCatchingUp => 'Catching up';

  @override
  String get watchPartyStatusBuffering => 'Buffering';

  @override
  String get watchPartyStatusNotWatching => 'Not watching';

  @override
  String get watchPartyStatusReady => 'Ready';

  @override
  String get watchPartyStatusJoining => 'Joining';

  @override
  String get watchPartyHost => 'Host';

  @override
  String watchPartyWaitingFor(String name) {
    return 'Waiting for $name\'s player';
  }

  @override
  String watchPartyWaitingForCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Waiting for $count players',
      one: 'Waiting for $count player',
    );
    return '$_temp0';
  }

  @override
  String watchPartyStartingAnyway(int seconds) {
    return 'Starting anyway in $seconds s';
  }

  @override
  String get watchPartyStartingTogether => 'Starting together';

  @override
  String watchPartyToastPaused(String name) {
    return '$name paused';
  }

  @override
  String watchPartyToastResumed(String name) {
    return '$name resumed';
  }

  @override
  String watchPartyToastSkipped(String name, String time) {
    return '$name skipped to $time';
  }

  @override
  String watchPartyToastJoined(String name) {
    return '$name joined';
  }

  @override
  String watchPartyToastLeft(String name) {
    return '$name left';
  }

  @override
  String watchPartyToastSwitched(String name, String title) {
    return '$name switched to $title';
  }

  @override
  String get watchPartyToastYouAreHost => 'You\'re the host now';

  @override
  String watchPartyToastNewHost(String name) {
    return '$name is the host now';
  }

  @override
  String get watchPartyToastEveryoneControls =>
      'Everyone can control playback now';

  @override
  String get watchPartyToastHostControls =>
      'Only the host controls playback now';

  @override
  String get watchPartyOnlyHostControls =>
      'Only the host can control playback.';

  @override
  String get watchPartyToastReconnecting => 'Reconnecting to the party...';

  @override
  String get watchPartyToastReconnected => 'Back in the party';

  @override
  String watchPartyToastEnded(String name) {
    return '$name ended the party';
  }

  @override
  String get watchPartyChat => 'Chat';

  @override
  String get watchPartySendToParty => 'Send to the party';

  @override
  String get watchPartyBackToClose => 'Back to close';

  @override
  String get watchPartyType => 'Type';

  @override
  String get watchPartyReplyHaha => 'Haha';

  @override
  String get watchPartyReplyNoWay => 'No way';

  @override
  String get watchPartyReplyPausePlease => 'Pause please';

  @override
  String get watchPartyReplyBrb => 'Brb';

  @override
  String get watchPartyReplyAgain => 'Again!';

  @override
  String get watchPartyReactionLove => 'Love';

  @override
  String get watchPartyReactionHaha => 'Haha';

  @override
  String get watchPartyReactionWow => 'Wow';

  @override
  String get watchPartyReactionSad => 'Sad';

  @override
  String get watchPartyReactionFire => 'Fire';

  @override
  String get watchPartyReactionPopcorn => 'Popcorn';

  @override
  String get watchPartyMakeHost => 'Make host';

  @override
  String get watchPartyEveryoneControls => 'Everyone can control playback';

  @override
  String get watchPartyEveryoneControlsHint =>
      'Anyone can play, pause and skip';

  @override
  String get watchPartyRoomPin => 'Room PIN';

  @override
  String get watchPartyRoomPinHint => 'Ask for a PIN before anyone joins';

  @override
  String get watchPartyPinDigits => '4 to 8 digits';

  @override
  String get watchPartyLeave => 'Leave';

  @override
  String watchPartyLeaveHandsOver(String name) {
    return 'Leave · $name hosts';
  }

  @override
  String watchPartyStartedBy(String name) {
    return '$name started a watch party';
  }

  @override
  String watchPartyInLobbyCount(String title, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$title · $count in the lobby',
      one: '$title · $count in the lobby',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyFirstOnHome => 'It\'s first in Watch Parties on Home';

  @override
  String watchPartyAddServerQuestion(String address) {
    return 'This invite is for a server you have not added yet, $address. Add it and sign in to join.';
  }

  @override
  String get disk => 'Disk';

  @override
  String get openInBrowser => 'Open in Browser';

  @override
  String get achievementBadges => 'Achievement Badges';

  @override
  String get achievementBadgesSubtitle =>
      'Badges, ranks and quests earned from what you watch';

  @override
  String get achievementsBadges => 'Badges';

  @override
  String achievementsBadgeCount(int unlocked, int total) {
    return '$unlocked of $total badges';
  }

  @override
  String get achievementsUnlockToasts => 'Unlock Notifications';

  @override
  String get achievementsUnlockToastsSubtitle =>
      'Show a notification when you unlock a badge';

  @override
  String get achievementsUnlockedNotification => 'Achievement unlocked';

  @override
  String achievementsUnlockedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count achievements unlocked',
      one: '$count achievement unlocked',
    );
    return '$_temp0';
  }

  @override
  String achievementsUnlockedMore(int count) {
    return '+$count more';
  }

  @override
  String get achievementsQuests => 'Quests';

  @override
  String achievementsQuestCount(int count) {
    return '$count completed';
  }

  @override
  String get achievementsLeaderboard => 'Leaderboard';

  @override
  String get achievementsLeaderboardSubtitle =>
      'How you compare with other users on this server';

  @override
  String get achievementsRecap => 'Recap';

  @override
  String get achievementsRecapSubtitle => 'What you watched recently';

  @override
  String get achievementsLibraryCompletion => 'Library completion';

  @override
  String achievementsLibraryCount(int count) {
    return '$count libraries';
  }

  @override
  String achievementsScore(int score) {
    return '$score points';
  }

  @override
  String get achievementsScoreLabel => 'Score';

  @override
  String get achievementsTopRank => 'Top rank reached';

  @override
  String achievementsPointsToNextRank(int points, String tier) {
    return '$points points to $tier';
  }

  @override
  String achievementsCurrentStreak(int days) {
    return '$days day streak';
  }

  @override
  String achievementsBestStreak(int days) {
    return 'Best: $days days';
  }

  @override
  String get achievementsShowcase => 'Showcase';

  @override
  String get achievementsUnlocked => 'Unlocked';

  @override
  String get achievementsLocked => 'Locked';

  @override
  String get achievementsNothingHere => 'Nothing here yet.';

  @override
  String get achievementsHiddenBadge => 'Hidden achievement';

  @override
  String achievementsUnlockedOn(String date) {
    return 'Unlocked $date';
  }

  @override
  String achievementsPoints(int points) {
    return '$points pts';
  }

  @override
  String get achievementsDailyQuests => 'Daily';

  @override
  String get achievementsWeeklyQuests => 'Weekly';

  @override
  String achievementsQuestReward(int points) {
    return '+$points';
  }

  @override
  String get achievementsRerollDaily => 'Reroll daily quests';

  @override
  String get achievementsRerollWeekly => 'Reroll weekly quests';

  @override
  String get achievementsRerollOffer => 'Swap this set for a different one';

  @override
  String get achievementsRerollSpentDaily =>
      'Used today, comes back at midnight UTC';

  @override
  String get achievementsRerollSpentWeekly =>
      'Used this week, comes back Monday UTC';

  @override
  String get achievementsRerollConfirm => 'Reroll these quests?';

  @override
  String get achievementsRerollConfirmBody =>
      'You get one daily and one weekly reroll, and this spends it.';

  @override
  String get achievementsRerollFailed => 'Could not reroll those quests.';

  @override
  String get achievementsSuggested => 'Suggested items to watch';

  @override
  String get achievementsNoSuggestions => 'Nothing to suggest for this badge.';

  @override
  String get achievementsProgressLabel => 'Progress';

  @override
  String get achievementsLoadout => 'Loadout';

  @override
  String get achievementsLoadoutSubtitle =>
      'Score to spend and the boosts you hold';

  @override
  String get achievementsAppearance => 'Appearance';

  @override
  String get achievementsAppearanceSubtitle =>
      'The avatar and title on your profile';

  @override
  String get achievementsAvatars => 'Avatars';

  @override
  String get achievementsTitles => 'Titles';

  @override
  String get achievementsEquipped => 'Equipped';

  @override
  String get achievementsOwned => 'Owned';

  @override
  String achievementsEarnedAt(int score) {
    return 'Earned at $score lifetime score';
  }

  @override
  String get achievementsAppearanceEmpty =>
      'This server has no avatars or titles to wear.';

  @override
  String get achievementsAppearanceFailed =>
      'Could not change how the profile looks.';

  @override
  String get achievementsPowerUps => 'Power-ups';

  @override
  String get achievementsStats => 'Stats';

  @override
  String get achievementsStatsSubtitle =>
      'Your records and how the server is doing';

  @override
  String get achievementsStatsWatched => 'Watched';

  @override
  String get achievementsStatsBests => 'Bests';

  @override
  String get achievementsStatsHabits => 'Habits';

  @override
  String get achievementsStatsVariety => 'Variety';

  @override
  String get achievementsStatsServer => 'This server';

  @override
  String get achievementsStatsClock => 'When you watch';

  @override
  String get achievementsStatItems => 'Items watched';

  @override
  String get achievementsStatMovies => 'Films watched';

  @override
  String get achievementsStatSeries => 'Series finished';

  @override
  String get achievementsStatHours => 'Hours watched';

  @override
  String get achievementsStatDays => 'Days watched';

  @override
  String get achievementsStatRewatches => 'Rewatches';

  @override
  String get achievementsStatBestWatchStreak => 'Best watch streak';

  @override
  String get achievementsStatBestLoginStreak => 'Best login streak';

  @override
  String get achievementsStatMostEpisodes => 'Most episodes in a day';

  @override
  String get achievementsStatMostMovies => 'Most films in a day';

  @override
  String get achievementsStatLongestItem => 'Longest single item';

  @override
  String get achievementsStatBestCombo => 'Best combo';

  @override
  String get achievementsStatLateNight => 'Late night sessions';

  @override
  String get achievementsStatEarlyMorning => 'Early morning sessions';

  @override
  String get achievementsStatWeekend => 'Weekend sessions';

  @override
  String get achievementsStatDaysSignedIn => 'Days signed in';

  @override
  String get achievementsStatLibraries => 'Libraries visited';

  @override
  String get achievementsStatGenres => 'Genres watched';

  @override
  String get achievementsStatDecades => 'Decades watched';

  @override
  String get achievementsStatCountries => 'Countries watched';

  @override
  String get achievementsStatLanguages => 'Languages watched';

  @override
  String get achievementsStatUsers => 'Users';

  @override
  String get achievementsStatBadgesUnlocked => 'Badges unlocked';

  @override
  String get achievementsStatScoreEarned => 'Score earned';

  @override
  String get achievementsStatCommonBadge => 'Most common badge';

  @override
  String get achievementsActivity => 'Activity';

  @override
  String get achievementsActivitySubtitle =>
      'What the server has unlocked lately';

  @override
  String achievementsActivityUnlocked(String user, String badge) {
    return '$user unlocked $badge';
  }

  @override
  String get achievementsShop => 'Shop';

  @override
  String get achievementsShopSubtitle => 'Spend score on more boosts';

  @override
  String achievementsShopPack(String name, int count) {
    return '$name ×$count';
  }

  @override
  String get achievementsShopEmpty => 'Nothing for sale right now.';

  @override
  String get achievementsBuyConfirm => 'Buy this?';

  @override
  String get achievementsBuyConfirmBody =>
      'It comes straight out of your score bank.';

  @override
  String get achievementsBuyFailed => 'Could not buy that.';

  @override
  String get achievementsScoreBank => 'Score bank';

  @override
  String get achievementsBoost => 'XP Boost';

  @override
  String get achievementsBoostBody =>
      'Doubles score for an hour. Using it again restarts the hour.';

  @override
  String get achievementsDoubleCredit => 'Double Credit';

  @override
  String get achievementsDoubleCreditBody =>
      'The next thing you finish counts twice towards badges.';

  @override
  String get achievementsStreakFreeze => 'Streak Freeze';

  @override
  String get achievementsStreakFreezeBody =>
      'Covers one missed day. Only one can be banked.';

  @override
  String achievementsPowerUpHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count held',
      one: '1 held',
      zero: 'None held',
    );
    return '$_temp0';
  }

  @override
  String get achievementsPowerUpActive => 'Running now';

  @override
  String get achievementsUsePowerUp => 'Use this power-up?';

  @override
  String get achievementsUsePowerUpBody =>
      'It\'s spent as soon as you confirm.';

  @override
  String get achievementsPowerUpFailed => 'Could not use that power-up.';

  @override
  String get achievementsHours => 'Hours';

  @override
  String get achievementsStreak => 'Streak';

  @override
  String get achievementsPeriodWeek => 'Week';

  @override
  String get achievementsPeriodMonth => 'Month';

  @override
  String get achievementsPeriodYear => 'Year';

  @override
  String achievementsDaysWatched(int count) {
    return '$count days watched';
  }

  @override
  String achievementsBadgesEarned(int count) {
    return '$count badges earned';
  }

  @override
  String get achievementsTopDirectors => 'Top directors';

  @override
  String get achievementsTopActors => 'Top actors';

  @override
  String get achievementsLoadFailed => 'Could not load your achievements.';

  @override
  String get friends => 'Friends';

  @override
  String get friendsSubtitle =>
      'See who\'s online and chat with people on this server';

  @override
  String get friendsShowButton => 'Show Friends Button';

  @override
  String get friendsShowButtonSubtitle =>
      'Friends and chat from the Achievement Badges plugin';

  @override
  String get friendsMessages => 'Messages';

  @override
  String friendsUnreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count unread messages',
      one: '1 unread message',
      zero: 'No unread messages',
    );
    return '$_temp0';
  }

  @override
  String get friendsRequests => 'Friend requests';

  @override
  String friendsRequestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count waiting for you',
      one: '1 waiting for you',
      zero: 'Nothing waiting',
    );
    return '$_temp0';
  }

  @override
  String get friendsAdd => 'Add friends';

  @override
  String get friendsAddSubtitle => 'Find people on this server';

  @override
  String get friendsPrivacy => 'Privacy';

  @override
  String get friendsPrivacySubtitle => 'What your friends can see';

  @override
  String get friendsOnline => 'Online';

  @override
  String get friendsOffline => 'Offline';

  @override
  String get friendsNone =>
      'No friends yet. Add people from this server to see them here.';

  @override
  String friendsWatching(String title) {
    return 'Watching $title';
  }

  @override
  String friendsLastWatched(String title) {
    return 'Last watched $title';
  }

  @override
  String friendsLastSeen(String time) {
    return 'Last seen $time';
  }

  @override
  String get friendsLoadFailed =>
      'Could not load this. Check your connection and try again.';

  @override
  String get friendsActionFailed => 'That didn\'t work. Try again in a moment.';

  @override
  String get friendsIncoming => 'Waiting for you';

  @override
  String get friendsOutgoing => 'Sent by you';

  @override
  String get friendsNoRequests => 'No friend requests.';

  @override
  String get friendsAccept => 'Accept';

  @override
  String get friendsDecline => 'Decline';

  @override
  String get friendsCancelRequest => 'Cancel request';

  @override
  String friendsRequestFrom(String name) {
    return '$name wants to be friends';
  }

  @override
  String friendsCancelRequestBody(String name) {
    return 'Take back the request you sent to $name?';
  }

  @override
  String get friendsSearchHint => 'Search people';

  @override
  String get friendsNoMatches => 'No one matches that name.';

  @override
  String friendsRequestSent(String name) {
    return 'Request sent to $name';
  }

  @override
  String get friendsSendRequest => 'Add as friend';

  @override
  String get friendsSendMessage => 'Send message';

  @override
  String friendsOpenItem(String title) {
    return 'Open $title';
  }

  @override
  String get friendsRemove => 'Remove friend';

  @override
  String friendsRemoveBody(String name) {
    return 'Remove $name from your friends? You can add them again later.';
  }

  @override
  String get friendsBlock => 'Block';

  @override
  String get friendsUnblock => 'Unblock';

  @override
  String friendsBlockBody(String name) {
    return 'Block $name? Neither of you will be able to message the other directly. Group chats you share stay open.';
  }

  @override
  String friendsUnblockBody(String name) {
    return 'Unblock $name?';
  }

  @override
  String get friendsBlocked => 'Blocked users';

  @override
  String friendsProfileHidden(String name) {
    return '$name keeps their profile private.';
  }

  @override
  String get friendsAppearOffline => 'Appear Offline';

  @override
  String get friendsAppearOfflineSubtitle =>
      'Friends always see you as offline';

  @override
  String get friendsHideNowPlaying => 'Hide What I\'m Watching';

  @override
  String get friendsHideNowPlayingSubtitle =>
      'Friends still see you online, but not what\'s playing';

  @override
  String get friendsHideLastWatched => 'Hide My Last Watched';

  @override
  String get friendsHideLastWatchedSubtitle =>
      'Friends won\'t see what you watched last while you\'re offline';

  @override
  String get friendsMessageNotifications => 'Message Notifications';

  @override
  String get friendsMessageNotificationsSubtitle =>
      'Show a banner when a friend messages you';

  @override
  String get friendsMuteDuringPlayback => 'Mute During Playback';

  @override
  String get friendsMuteDuringPlaybackSubtitle =>
      'No message banners while a video or game is playing';

  @override
  String get friendsSaveFailed => 'Could not save your settings.';

  @override
  String get chatNew => 'New message';

  @override
  String get chatNewSubtitle => 'Start a chat with a friend';

  @override
  String get chatNewGroup => 'New group';

  @override
  String get chatNewGroupSubtitle => 'Chat with several friends at once';

  @override
  String get chatNone => 'No messages yet.';

  @override
  String get chatYou => 'You';

  @override
  String chatYouSaid(String text) {
    return 'You: $text';
  }

  @override
  String get chatPhoto => 'Photo';

  @override
  String get chatEmoji => 'Emoji';

  @override
  String get chatEmojiSearch => 'Search emoji';

  @override
  String get chatNoRecentEmoji => 'No recent emoji';

  @override
  String get chatViewPhoto => 'View photo';

  @override
  String get chatHint => 'Write a message';

  @override
  String get chatAttach => 'Send a photo';

  @override
  String get chatEdited => 'edited';

  @override
  String get chatSeen => 'Seen';

  @override
  String get chatSent => 'Sent';

  @override
  String get chatEditing => 'Editing message';

  @override
  String get chatMessageOptions => 'Message options';

  @override
  String get chatDeleteBody => 'Delete this message for everyone?';

  @override
  String get chatClear => 'Clear conversation';

  @override
  String get chatClearBody =>
      'Delete every message in this chat for everyone in it?';

  @override
  String get chatGroupInfo => 'Group info';

  @override
  String get chatGroupName => 'Group name';

  @override
  String chatMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count members',
      one: '1 member',
    );
    return '$_temp0';
  }

  @override
  String get chatOwner => 'Owner';

  @override
  String get chatAdmin => 'Admin';

  @override
  String get chatMakeAdmin => 'Make admin';

  @override
  String get chatRemoveAdmin => 'Remove admin';

  @override
  String get chatRemoveMember => 'Remove from group';

  @override
  String get chatAddMember => 'Add people';

  @override
  String get chatNobodyToAdd => 'No one left to add.';

  @override
  String get chatLeave => 'Leave group';

  @override
  String get chatLeaveBody =>
      'Leave this group? Someone will have to add you back to rejoin.';

  @override
  String get chatCreate => 'Create group';

  @override
  String get chatPickMembers => 'Pick at least two friends';

  @override
  String chatNewMessageFrom(String name) {
    return 'New message from $name';
  }

  @override
  String get chatImageTooLarge => 'That image is over 8 MB.';

  @override
  String get chatImageUnsupported =>
      'Only PNG, JPEG, GIF and WebP images can be sent.';

  @override
  String get embeddedBrowserNotAvailable =>
      'Embedded browser is not available on this platform.';

  @override
  String get adminRestartServerConfirmation =>
      'Are you sure you want to restart the server?';

  @override
  String get adminShutdownServerConfirmation =>
      'Are you sure you want to shut down the server? You will need to restart it manually.';

  @override
  String get internal => 'Internal';

  @override
  String get idle => 'Idle';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'No users found';

  @override
  String get adminNoUsersMatchSearch => 'No users match your search';

  @override
  String get adminNoDevicesFound => 'No devices found';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'No devices match the current filters';

  @override
  String get remoteAccess => 'Remote Access';

  @override
  String get localOnly => 'Local Only';

  @override
  String get adminMediaAnalyticsLoadFailed => 'Failed to load media analytics';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'Combined analytics across all media libraries.';

  @override
  String get analyticsTopArtists => 'Top Artists';

  @override
  String get analyticsTopAuthors => 'Top Authors';

  @override
  String get analyticsTopContributors => 'Top Contributors';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Libraries',
      one: '1 Library',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'No indexed media totals are available for this selection yet.';

  @override
  String get analyticsLibraryDetails => 'Library Details';

  @override
  String get analyticsLibraryBreakdown => 'Library Breakdown';

  @override
  String get analyticsNoLibrariesAvailable => 'No libraries are available.';

  @override
  String get analyticsLibraryShare => 'Share of items by library';

  @override
  String get analyticsTopRating => 'Most common rating';

  @override
  String get analyticsTypicalRuntime => 'Typical runtime';

  @override
  String analyticsShareOfItems(String percent) {
    return '$percent% of items';
  }

  @override
  String get adminServerAdministrationTitle => 'Server Administration';

  @override
  String get adminServerPathData => 'Data';

  @override
  String get adminServerPathImageCache => 'Image Cache';

  @override
  String get adminServerPathCache => 'Cache';

  @override
  String get adminServerPathLogs => 'Logs';

  @override
  String get adminServerPathMetadata => 'Metadata';

  @override
  String get adminServerPathTranscode => 'Transcode';

  @override
  String get adminServerPathWeb => 'Web';

  @override
  String get adminNoServerPathsReturned =>
      'No server paths returned by this server.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% used';
  }

  @override
  String get userActivity => 'User Activity';

  @override
  String get systemEvents => 'System Events';

  @override
  String get needsAttention => 'Needs Attention';

  @override
  String get homeVideos => 'Home Videos';

  @override
  String get mixedContent => 'Mixed Content';

  @override
  String get homeVideosAndPhotos => 'Home Videos & Photos';

  @override
  String get mixedMoviesAndShows => 'Mixed Movies & Shows';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'No recordings found';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return 'No image pages found inside .$extension archive.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'Embedded renderer failed ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'EPUB renderer failed ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'Missing local file for reader: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return 'HTTP $status while opening book data from $uri';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'No readable book endpoint available';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'Unsupported comic archive format: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'CBR extraction plugin is not available on this platform.';

  @override
  String get failedToExtractCbrArchive => 'Failed to extract .cbr archive.';

  @override
  String get cb7ExtractionUnavailable =>
      'CB7 extraction is not available on this platform.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'CB7 extraction plugin is not available on this platform.';

  @override
  String get autoHdrSwitching => 'Auto HDR Switching';

  @override
  String get autoHdrSwitchingDescription =>
      'Automatically enable HDR for HDR video playback and restore display mode on exit.';

  @override
  String get whenFullscreen => 'When fullscreen';

  @override
  String get changeArtwork => 'Change Artwork';

  @override
  String get missing => 'Missing';

  @override
  String get clearAllArtworkButton => 'Clear all artwork?';

  @override
  String get clearAllArtworkWarning =>
      'Are you sure you want to clear all downloaded artwork?';

  @override
  String get confirmClear => 'Confirm Clear';

  @override
  String confirmClearMessage(String itemType) {
    return 'Are you sure you would like to clear this $itemType?';
  }

  @override
  String get uploadButton => 'Upload?';

  @override
  String get resolutionLabel => 'Resolution: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'Only show artwork in interface language';

  @override
  String get confirmClearAll => 'Confirm Clear All';

  @override
  String get imageUploadSuccess => 'Image uploaded successfully!';

  @override
  String imageUploadFailed(String error) {
    return 'Failed to upload image: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'Failed to set image: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'Failed to delete image: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'Failed to clear all artwork: $error';
  }

  @override
  String get yes => 'Yes';

  @override
  String get posterCategory => 'Poster';

  @override
  String get backdropsCategory => 'Backdrops';

  @override
  String get bannerCategory => 'Banner';

  @override
  String get logoCategory => 'Logo';

  @override
  String get thumbnailCategory => 'Thumbnail';

  @override
  String get artCategory => 'Art';

  @override
  String get discArtCategory => 'Disc Art';

  @override
  String get screenshotCategory => 'Screenshot';

  @override
  String get boxCoverCategory => 'Box Cover';

  @override
  String get boxRearCoverCategory => 'Box Rear Cover';

  @override
  String get menuArtCategory => 'Menu Art';

  @override
  String get confirmItemPoster => 'poster';

  @override
  String get confirmItemBackdrop => 'backdrop';

  @override
  String get confirmItemBanner => 'banner';

  @override
  String get confirmItemLogo => 'logo';

  @override
  String get confirmItemThumbnail => 'thumbnail';

  @override
  String get confirmItemArt => 'art';

  @override
  String get confirmItemDiscArt => 'disc art';

  @override
  String get confirmItemScreenshot => 'screenshot';

  @override
  String get confirmItemBoxCover => 'box cover';

  @override
  String get confirmItemBoxRearCover => 'box rear cover';

  @override
  String get confirmItemMenuArt => 'menu art';

  @override
  String get resolutionAll => 'All';

  @override
  String get resolutionHigh => 'High (1080p+)';

  @override
  String get resolutionMedium => 'Medium (720p)';

  @override
  String get resolutionLow => 'Low (<720p)';

  @override
  String get sources => 'Sources';

  @override
  String get audiobookChapters => 'Chapters';

  @override
  String get audiobookBookmarks => 'Bookmarks';

  @override
  String get audiobookNotes => 'Notes';

  @override
  String get audiobookQueue => 'Queue';

  @override
  String get audiobookTimeline => 'Timeline';

  @override
  String get audiobookTimelineEmpty => 'Timeline is empty';

  @override
  String get audiobookFocusedTimeline => 'Focused Timeline';

  @override
  String get audiobookFullTimeline => 'Full Timeline';

  @override
  String get audiobookExportBookmarks => 'Export Bookmarks';

  @override
  String get audiobookExportNotes => 'Export Notes';

  @override
  String get audiobookExportAll => 'Export All';

  @override
  String audiobookExportSuccess(String path) {
    return 'Exported to $path';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'Export failed: $error';
  }

  @override
  String get audiobookLyrics => 'Lyrics';

  @override
  String get audiobookAddBookmark => 'Add bookmark';

  @override
  String get audiobookAddNote => 'Add note';

  @override
  String get audiobookEditNote => 'Edit note';

  @override
  String get audiobookNoteHint => 'Write a note for this moment';

  @override
  String get audiobookSleepTimer => 'Sleep timer';

  @override
  String get audiobookSleepOff => 'Off';

  @override
  String get audiobookSleepEndOfChapter => 'End of chapter';

  @override
  String get audiobookSleepCustom => 'Custom';

  @override
  String audiobookSleepRemaining(String remaining) {
    return '$remaining left';
  }

  @override
  String audiobookSleepMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count min',
      one: '1 min',
    );
    return '$_temp0';
  }

  @override
  String get audiobookPlaybackSpeed => 'Playback speed';

  @override
  String get audiobookRemainingTime => 'Remaining';

  @override
  String get audiobookElapsedTime => 'Elapsed';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return 'Back ${seconds}s';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return 'Forward ${seconds}s';
  }

  @override
  String get audiobookPreviousChapter => 'Previous chapter';

  @override
  String get audiobookNextChapter => 'Next chapter';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'Chapter $current of $total';
  }

  @override
  String get audiobookNoChapters => 'No chapters';

  @override
  String get audiobookNoBookmarks => 'No bookmarks yet';

  @override
  String get audiobookNoNotes => 'No notes yet';

  @override
  String audiobookBookmarkAdded(String position) {
    return 'Bookmark added at $position';
  }

  @override
  String get audiobookSpeedReset => 'Reset to 1.0x';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'Save';

  @override
  String get audiobookCancel => 'Cancel';

  @override
  String get audiobookDelete => 'Delete';

  @override
  String get subtitlePreferencesDescription =>
      'Change subtitle modes, default languages, appearance, and rendering options.';

  @override
  String get subtitleRendering => 'Subtitle Rendering';

  @override
  String get displayOptions => 'Display Options';

  @override
  String get releaseDateAscending => 'Release Date (Ascending)';

  @override
  String get releaseDateDescending => 'Release Date (Descending)';

  @override
  String get groupContributions => 'Group Contributions';

  @override
  String get groupMultipleRoles => 'Group multiple roles';

  @override
  String get libraryWriteAccessWarningTitle => 'Library Write Access Warning';

  @override
  String get libraryWriteAccessHowToFix => 'How to fix this:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. Grant write permissions to the Jellyfin service user (e.g., jellyfin or Docker PUID/PGID) for your media library folders on the server.\n\n2. Or, go to your Jellyfin Dashboard -> Libraries, edit this library, and disable \'Save artwork into media folders\' to store artwork in Jellyfin\'s internal database.';

  @override
  String get dismiss => 'Dismiss';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'Your \"$libraryName\" library is configured to save artwork directly into the media folders (\'Save artwork into media folders\' is enabled). However, Jellyfin has tested write access and does not have permission to write files into this directory:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'It looks like Jellyfin failed to update the artwork. Your library is configured to save artwork directly into the media folders (\'Save artwork into media folders\' is enabled). This error typically occurs when the Jellyfin server process does not have permission to write files into your media directories.';

  @override
  String get replay => 'Replay';

  @override
  String get fileInformation => 'File Information';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'Size: $size  •  Format: $format';
  }

  @override
  String dateCreatedFormat(Object date) {
    return 'Date Added: $date';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'Show All ($count) Audio Tracks';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'Show All ($count) Subtitle Tracks';
  }

  @override
  String get checkingDirectPlay => 'Checking Direct Play capability...';

  @override
  String get directPlayCapabilityLabel => 'Direct Play Capability: ';

  @override
  String get forced => 'Forced';

  @override
  String get transcodeContainerNotSupported =>
      'Container format is not supported by the player.';

  @override
  String get transcodeVideoCodecNotSupported => 'Video codec is not supported.';

  @override
  String get transcodeAudioCodecNotSupported => 'Audio codec is not supported.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'Subtitle format is not supported (requires burning).';

  @override
  String get transcodeAudioProfileNotSupported =>
      'Audio profile is not supported.';

  @override
  String get transcodeVideoProfileNotSupported =>
      'Video profile is not supported.';

  @override
  String get transcodeVideoLevelNotSupported => 'Video level is not supported.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'Video resolution is not supported by this device.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'Video bit depth is not supported.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'Video framerate is not supported.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'File bitrate exceeds the streaming limit.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'Video bitrate exceeds streaming limit.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'Audio bitrate exceeds streaming limit.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'Number of audio channels is not supported.';

  @override
  String transcodeAudioCodecWithCodec(String codec) {
    return 'Audio codec ($codec) is not supported directly.';
  }

  @override
  String transcodeAudioCodecHintPassthrough(String codec) {
    return 'Tip: If your audio receiver or soundbar supports $codec, enable Audio Passthrough in Audio settings.';
  }

  @override
  String transcodeAudioChannelsExceeded(int channels) {
    return 'Audio channel count (${channels}ch) exceeds the player limit.';
  }

  @override
  String get transcodeAudioChannelsHint =>
      'Tip: Adjust \'Max Audio Channels\' or multichannel downmixing in Audio settings.';

  @override
  String get transcodeSubtitleBurnInAssDisabled =>
      'ASS/SSA subtitles require transcoding because direct play is turned off.';

  @override
  String get transcodeSubtitleBurnInAssHint =>
      'Tip: Enable \'ASS/SSA Direct Play\' in Playback settings to play directly without transcoding.';

  @override
  String get transcodeSubtitleBurnInPgsDisabled =>
      'PGS subtitles require transcoding because direct play is turned off.';

  @override
  String get transcodeSubtitleBurnInPgsHint =>
      'Tip: Enable \'PGS Direct Play\' in Playback settings to play directly without transcoding.';

  @override
  String transcodeSubtitleNotSupportedWithCodec(String codec) {
    return 'Subtitle format ($codec) is not supported directly and must be burned in.';
  }

  @override
  String transcodeBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'File bitrate ($fileBitrate) exceeds the configured streaming limit ($maxBitrate).';
  }

  @override
  String transcodeServerBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'File bitrate ($fileBitrate) exceeds the streaming limit set on the server ($maxBitrate).';
  }

  @override
  String get transcodeBitrateHint =>
      'Tip: Increase \'Max Streaming Bitrate\' in Playback settings to allow direct streaming.';

  @override
  String get transcodeResolutionHint =>
      'Tip: Increase \'Maximum Resolution\' in Playback settings to allow direct streaming.';

  @override
  String get transcodeVideoRangeNotSupported =>
      'Video dynamic range (e.g. Dolby Vision / HDR) is not supported by this display.';

  @override
  String get transcodeDolbyVisionProfile7ElDisabled =>
      'Dolby Vision Profile 7 enhancement layer direct play is disabled.';

  @override
  String get transcodeDolbyVisionProfile7ElHint =>
      'Tip: Enable \'Dolby Vision Profile 7 Direct Play\' in Playback settings if your display supports it.';

  @override
  String get transcodeDolbyVisionFallbackPreferenceTranscode =>
      'Transcoding is preferred for Dolby Vision fallback per user settings.';

  @override
  String get transcodeDolbyVisionFallbackHint =>
      'Tip: Set \'Dolby Vision Fallback\' to \'Play as HDR10\' in Playback settings to avoid transcoding.';

  @override
  String get transcodeDisplayReportsNoHdr =>
      'Connected display does not report support for HDR or Dolby Vision.';

  @override
  String get transcodeDisplayLacksHdr10ForFallback =>
      'Connected display lacks HDR10 support needed for Dolby Vision fallback.';

  @override
  String get transcodeAudioSampleRateNotSupported =>
      'Audio sample rate is not supported.';

  @override
  String get transcodeAudioBitDepthNotSupported =>
      'Audio bit depth is not supported.';

  @override
  String get transcodeRefFramesNotSupported =>
      'Video reference frames exceed player limits.';

  @override
  String get transcodeAnamorphicVideoNotSupported =>
      'Anamorphic video is not supported.';

  @override
  String get transcodeInterlacedVideoNotSupported =>
      'Interlaced video is not supported.';

  @override
  String get transcodeSecondaryAudioNotSupported =>
      'Secondary audio stream requires transcoding.';

  @override
  String get transcodeDirectPlayError =>
      'Direct play is not supported for this media format.';

  @override
  String get sortServerOrder => 'Server Order';

  @override
  String get sortAlphabetical => 'Alphabetical';

  @override
  String get sortReleaseAscending => 'Release Order (Ascending)';

  @override
  String get sortReleaseDescending => 'Release Order (Descending)';

  @override
  String get sortCustomDragDrop => 'Custom (Drag-and-Drop)';

  @override
  String sortCurrent(String option) {
    return 'Sort: $option';
  }

  @override
  String get playlistSortOptions => 'Playlist Sort Options';

  @override
  String playlistSortPill(String sort) {
    return 'Sort: $sort';
  }

  @override
  String playlistFilterPill(String filter) {
    return 'Filter: $filter';
  }

  @override
  String get resetSort => 'Reset Sort';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'Rewatch S$season:E$episode';
  }

  @override
  String get rewatchPlaylist => 'Rewatch Playlist';

  @override
  String get noSubtitlesFound => 'No subtitles found.';

  @override
  String get adminControls => 'Admin Controls';

  @override
  String get impellerRendering => 'Rendering engine (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller is Flutter\'s modern GPU renderer for smoother animations and less stutter. On some TV boxes and older GPUs it can cause glitches or black video; switch it Off if you see those. Automatic picks the best default for your device. Restart Moonfin to apply.';

  @override
  String get impellerAuto => 'Automatic';

  @override
  String get impellerOn => 'On';

  @override
  String get impellerOff => 'Off';

  @override
  String get impellerRestartTitle => 'Restart required';

  @override
  String get impellerRestartMessage =>
      'Moonfin needs to restart to change the rendering engine. Close the app now, then reopen it to apply.';

  @override
  String get impellerCloseNow => 'Close app now';

  @override
  String get adminRefreshLibrary => 'Refresh Library';

  @override
  String get adminRefreshAllLibraries => 'Refresh All Libraries';

  @override
  String get adminRepoSortDateOldest => 'Date Added (Oldest First)';

  @override
  String get adminRepoSortDateNewest => 'Date Added (Newest First)';

  @override
  String get adminRepoSortNameAsc => 'Alphabetical (A to Z)';

  @override
  String get adminRepoSortNameDesc => 'Alphabetical (Z to A)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'Loading Server Analytics... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'Match source';

  @override
  String get imdbTop250Movies => 'IMDb Top 250 Movies';

  @override
  String get imdbTop250TvShows => 'IMDb Top 250 TV Shows';

  @override
  String get imdbMostPopularMovies => 'IMDb Most Popular Movies';

  @override
  String get imdbMostPopularTvShows => 'IMDb Most Popular TV Shows';

  @override
  String get imdbLowestRatedMovies => 'IMDb Lowest Rated Movies';

  @override
  String get imdbTopEnglishMovies => 'IMDb Top Rated English Movies';

  @override
  String get addToWatchlist => 'Add to Watchlist';

  @override
  String get removeFromWatchlist => 'Remove from Watchlist';

  @override
  String get watchlistUpdateFailed => 'Couldn\'t update watchlist';

  @override
  String get adminSearchParameters => 'Search Parameters';

  @override
  String get adminCurrentMetadata => 'Current Metadata';

  @override
  String get adminLabelYear => 'Year';

  @override
  String get adminReplaceImages => 'Replace existing images';

  @override
  String get adminBackToSearch => 'Back to Search Criteria';

  @override
  String get grouping => 'Grouping';

  @override
  String get groupByType => 'Group by Type';

  @override
  String get playlistTypes => 'Playlist Types';

  @override
  String get playlistTypeVideo => 'Video';

  @override
  String get playlistTypeMusicVideo => 'Music Video';

  @override
  String get playlistTypeAudio => 'Audio (Music)';

  @override
  String get playlistTypeAudiobook => 'Audiobook';

  @override
  String get playlistTypeBook => 'Book';

  @override
  String get playlistTypePhoto => 'Photo';

  @override
  String get playlistTypeMixed => 'Mixed';

  @override
  String get videoPlaylistsSection => 'Video Playlists';

  @override
  String get musicVideoPlaylistsSection => 'Music Video Playlists';

  @override
  String get audioPlaylistsSection => 'Audio Playlists';

  @override
  String get audiobookPlaylistsSection => 'Audiobook Playlists';

  @override
  String get bookPlaylistsSection => 'Book Playlists';

  @override
  String get photoPlaylistsSection => 'Photo Playlists';

  @override
  String get mixedPlaylistsSection => 'Mixed Playlists';

  @override
  String get currentTime => 'Current Time';

  @override
  String get playbackTimeDisplay => 'Progress Bar Time';

  @override
  String get settingsPlaybackTimeDisplayDescription =>
      'Choose which time labels appear around the playback progress bar.';

  @override
  String get playbackTimeTotal => 'Total duration';

  @override
  String get playbackTimeRemaining => 'Time remaining';

  @override
  String get playbackTimeEndsAt => 'Ends at';

  @override
  String get playbackTimeElapsed => 'Time elapsed';

  @override
  String get playbackTimeVideoSection => 'Video Player';

  @override
  String get playbackTimeMusicSection => 'Music Player';

  @override
  String get playbackTimeSlotDescription =>
      'Choose what is shown here, or hide it.';

  @override
  String get playbackTimeAboveBarLeft => 'Above bar, left';

  @override
  String get playbackTimeAboveBarCenter => 'Above bar, center';

  @override
  String get playbackTimeAboveBarRight => 'Above bar, right';

  @override
  String get playbackTimeBelowBarLeft => 'Below bar, left';

  @override
  String get playbackTimeBelowBarCenter => 'Below bar, center';

  @override
  String get playbackTimeBelowBarRight => 'Below bar, right';

  @override
  String get settingsMusicPlaybackTimeDescription =>
      'Choose what is shown on the right side of the music progress bar.';

  @override
  String get groupByTitle => 'Group By';

  @override
  String get groupByDecade => 'Decade (Year)';

  @override
  String get groupByParentalRating => 'Parental Rating';

  @override
  String get groupByStudio => 'Studio';

  @override
  String get showAlphabeticalFilters => 'Show Alphabet';

  @override
  String get libraryFolderView => 'Folder View';

  @override
  String get personalRatingStyle => 'Personal Rating Style';

  @override
  String get personalRatingThumbs => 'Like / dislike';

  @override
  String get personalRatingStars => '5 stars';

  @override
  String get personalRatingNumeric => 'Numeric score out of 10';

  @override
  String get personalRatingIntervals => 'Rating Intervals';

  @override
  String get personalRatingIntervalWhole => 'Whole (1)';

  @override
  String get personalRatingIntervalHalf => 'Half (0.5)';

  @override
  String get personalRatingIntervalQuarter => 'Quarter (0.25)';

  @override
  String get rate => 'Rate';

  @override
  String get like => 'Like';

  @override
  String get dislike => 'Dislike';

  @override
  String get personalRatingClear => 'Clear rating';

  @override
  String get personalRatingRated => 'Rated';

  @override
  String get personalRatingMine => 'My Rating';

  @override
  String get personalRatingSaveFailed => 'Could not save rating';

  @override
  String get increase => 'Increase';

  @override
  String get decrease => 'Decrease';

  @override
  String personalRatingOutOfTen(String rating) {
    return '$rating / 10';
  }

  @override
  String personalRatingOutOfFive(String rating) {
    return '$rating / 5';
  }

  @override
  String get filterInProgress => 'In Progress';

  @override
  String get filterUnreleased => 'Unreleased';

  @override
  String get filterTrailers => 'Trailers';

  @override
  String get filterExtras => 'Extras';

  @override
  String get filterThemeSongs => 'Theme Songs';

  @override
  String get filterThemeVideos => 'Theme Videos';

  @override
  String get source => 'Source';

  @override
  String get years => 'Years';

  @override
  String get audioLanguage => 'Audio Language';

  @override
  String get subtitleLanguage => 'Subtitle Language';

  @override
  String get clearFilters => 'Clear Filters';

  @override
  String get seerrShortcutsRow => 'Seerr Browse';

  @override
  String get seerrReleased => 'Released';

  @override
  String get seerrMinRating => 'Minimum Rating';

  @override
  String get seerrMinVotes => 'Minimum Votes';

  @override
  String get seerrOriginalLanguage => 'Original Language';

  @override
  String get seerrRuntime => 'Runtime';

  @override
  String get subtitleHdrSeparate => 'Separate HDR Style';

  @override
  String get subtitleHdrSeparateSubtitle =>
      'White is much brighter in HDR than in SDR, so a dimmer style here avoids the glare';

  @override
  String get subtitleBold => 'Bold Text';

  @override
  String get subtitleStrokeWidth => 'Text Stroke Width';

  @override
  String get subtitleFont => 'Font';

  @override
  String get subtitleFontDescription =>
      'Fonts are downloaded from Google Fonts the first time you pick them';

  @override
  String subtitleFontDownloadFailed(String font) {
    return 'Couldn\'t download $font';
  }

  @override
  String get subtitleShadow => 'Text Shadow';

  @override
  String get subtitleShadowIntensity => 'Shadow Intensity';

  @override
  String get subtitleShadowOffset => 'Shadow Offset';

  @override
  String get subtitleShadowBlur => 'Shadow Blur';

  @override
  String get scrollSensitivity => 'Scroll Sensitivity';

  @override
  String get scrollSensitivitySubtitle =>
      'How far one mouse wheel notch scrolls';

  @override
  String get mediaDetailsAndSpoilers => 'Media Details and Spoilers';

  @override
  String get openTrailersExternally => 'Open Trailers in External App';

  @override
  String get openTrailersExternallySubtitle =>
      'Trailers open in the YouTube app or browser instead of the built-in player';

  @override
  String get hideDetailsMediaDescription => 'Hide Media Description';

  @override
  String get hideDetailsMediaDescriptionSubtitle =>
      'Hide the movie or episode descriptive text.';

  @override
  String get toggleMediaDescriptionVisibility =>
      'Toggle Media Description Visibility';

  @override
  String get toggleMediaDescriptionVisibilityDescription =>
      'Hide media descriptions from various detail pages.';

  @override
  String get mediaDescriptionVisibilityTitle => 'Media Description Visibility';

  @override
  String get hideMediaDescriptionMovie => 'Movie Pages';

  @override
  String get hideMediaDescriptionMovieSubtitle =>
      'Hide descriptions on movie detail pages';

  @override
  String get hideMediaDescriptionShow => 'Show Pages';

  @override
  String get hideMediaDescriptionShowSubtitle =>
      'Hide descriptions on TV show detail pages';

  @override
  String get hideMediaDescriptionSeason => 'Season Pages';

  @override
  String get hideMediaDescriptionSeasonSubtitle =>
      'Hide descriptions on season detail pages';

  @override
  String get hideMediaDescriptionEpisode => 'Episode Pages';

  @override
  String get hideMediaDescriptionEpisodeSubtitle =>
      'Hide descriptions on episode detail pages, season episode lists, and player drawer';

  @override
  String get hideMediaDescriptionBoxSet => 'Collection Pages';

  @override
  String get hideMediaDescriptionBoxSetSubtitle =>
      'Hide descriptions on collection and box set pages';

  @override
  String get detailUseSeriesThumbnails => 'Use Series Thumbnails';

  @override
  String get detailUseSeriesThumbnailsSubtitle =>
      'Replace all thumbnails on Classic details page with series thumbnail';

  @override
  String get minimalistEpisodeDetails => 'Minimalist Episode Details';

  @override
  String get minimalistEpisodeDetailsSubtitle =>
      'Show each episode\'s description, runtime and progress on Minimalist\'s episode cards.';

  @override
  String get hideHomeMediaDescription => 'Hide Media Description';

  @override
  String get hideHomeMediaDescriptionSubtitle =>
      'Hide the movie or episode descriptive text.';

  @override
  String get hideHomeWatchProgress => 'Hide Watch Progress';

  @override
  String get hideHomeWatchProgressSubtitle =>
      'Hide the progress bar on posters you\'ve started watching.';

  @override
  String get hideHomeUnwatchedCount => 'Hide Unwatched Count';

  @override
  String get hideHomeUnwatchedCountSubtitle =>
      'Hide the badge showing how many episodes are left to watch.';

  @override
  String get continueWatchingAndNextUpHeader => 'Continue Watching and Next Up';

  @override
  String get setupSkip => 'Skip setup';

  @override
  String get setupNavbarQuestion => 'Where should navigation go?';

  @override
  String get setupMediaBarQuestion =>
      'How should the top of your Home screen look?';

  @override
  String get setupHomeRowsQuestion => 'How should your rows look?';

  @override
  String get setupDetailQuestion =>
      'How should a movie or show look when you open it?';

  @override
  String get setupTourQuestion => 'You\'re set. Here\'s what else is in here.';

  @override
  String get setupPlaybackLanguages => 'Playback languages';

  @override
  String get setupOptional => 'Optional';

  @override
  String get setupStyleClassic => 'Classic';

  @override
  String get setupStyleModern => 'Modern';

  @override
  String get setupRowsClassicHint => 'Compact. More rows on screen at once.';

  @override
  String get setupRowsModernHint => 'Larger cards with titles underneath.';

  @override
  String get setupRowsCarouselHint =>
      'Posters with a large details panel underneath.';

  @override
  String get setupDetailClassicHint => 'Everything centred in one stack.';

  @override
  String get setupDetailModernHint =>
      'Cinematic, with tabs for cast and extras.';

  @override
  String get setupStyleSpotlight => 'Spotlight';

  @override
  String get setupDetailSpotlightHint =>
      'Hero-first, with pop-up cards for cast and extras.';

  @override
  String get setupStyleNouveau => 'Nouveau';

  @override
  String get setupDetailNouveauHint =>
      'Full-screen, with sections stacked instead of tabs.';

  @override
  String get setupStyleMinimalist => 'Minimalist';

  @override
  String get setupDetailMinimalistHint =>
      'Artwork, one play button and the episodes.';

  @override
  String get setupStyleStage => 'Stage';

  @override
  String get setupDetailStageHint =>
      'The poster up front, with play under it and the details beside it.';

  @override
  String get setupStylePremiere => 'Premiere';

  @override
  String get setupDetailPremiereHint =>
      'The title centered over a full screen backdrop, with everything else down the page.';

  @override
  String get setupStyleQuickLook => 'Quick Look';

  @override
  String get setupDetailQuickLookHint =>
      'A drawer over the screen you were on, with play and the basics, and the full page a press away.';

  @override
  String get setupStyleFrost => 'Frost';

  @override
  String get setupDetailFrostHint =>
      'The title in a glass window over its blurred art, with tabs under the buttons.';

  @override
  String get setupStyleMarquee => 'Marquee';

  @override
  String get setupDetailMarqueeHint =>
      'Lit tabs over the title, a ticket to play, and each part of the page behind its own tab.';

  @override
  String get marqueeNowShowing => 'Now showing';

  @override
  String get marqueeDirectorsWriters => 'Directors and writers';

  @override
  String get marqueePartOf => 'Part of';

  @override
  String marqueeEpisodeNumber(int episode) {
    return 'E$episode';
  }

  @override
  String marqueeEpisodeRange(int first, int last) {
    return 'E$first-$last';
  }

  @override
  String get marqueeDirectPlayYes => 'Direct Play on this device';

  @override
  String get marqueeEpisodeDetails => 'Episode details';

  @override
  String get marqueeOpenSeason => 'Open season';

  @override
  String get marqueeNowReading => 'Now reading';

  @override
  String marqueeSeriesBook(String series, int number) {
    return '$series, book $number';
  }

  @override
  String marqueeChapterOf(int number, int count) {
    return 'Chapter $number of $count';
  }

  @override
  String get marqueePerson => 'Person';

  @override
  String marqueeInTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'In $count titles',
      one: 'In 1 title',
    );
    return '$_temp0';
  }

  @override
  String get marqueeComingSoon => 'Coming soon';

  @override
  String get marqueeNotInLibrary => 'Not in your library';

  @override
  String marqueeRequestedOn(String date) {
    return 'Requested $date';
  }

  @override
  String get marqueeArtist => 'Artist';

  @override
  String marqueeItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count films',
      one: '1 film',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmOf(int position, int count) {
    return '$position of $count';
  }

  @override
  String marqueeInLibrary(int count) {
    return '$count in your library';
  }

  @override
  String get marqueeDirectPlayNo => 'Transcodes on this device';

  @override
  String get setupNavbarStyleQuestion => 'How should the bottom bar look?';

  @override
  String get setupTopNavbarStyleQuestion => 'How should the top bar look?';

  @override
  String get setupSidebarStyleQuestion => 'How should the sidebar look?';

  @override
  String get setupNavbarStyleDockHint =>
      'A floating pill with labels under every tab.';

  @override
  String get setupNavbarStyleSplitHint =>
      'Search gets its own button, and the bar shrinks while you scroll.';

  @override
  String get setupNavbarStyleStripHint =>
      'A full-width bar along the bottom edge.';

  @override
  String get setupPickALook => 'Pick a look';

  @override
  String get setupTourMoreHeader => 'There is more waiting in Settings';

  @override
  String get setupTourBulletRequests => 'Seerr requests';

  @override
  String get setupTourBulletThemes => 'Custom themes';

  @override
  String get setupTourBulletDownloads => 'Offline downloads';

  @override
  String get setupTourBulletMore => 'And plenty more';

  @override
  String setupStepOf(int current, int total) {
    return 'Step $current of $total';
  }

  @override
  String get setupCurrent => 'Current';

  @override
  String get setupMoonbaseTitle => 'Add Moonbase to your server';

  @override
  String get setupMoonbaseHint =>
      'A free server plugin that unlocks more of Moonfin';

  @override
  String get setupMoonbaseIntro =>
      'Moonbase is free and runs on your server. With it, Moonfin gets:';

  @override
  String get setupMoonbaseAskAdmin =>
      'Only a server admin can install it. Send them this link.';

  @override
  String get setupMoonbaseManualSteps =>
      'It takes a few steps on your server to install. They\'re all at this link.';

  @override
  String get setupMoonbaseInstalling => 'Installing Moonbase...';

  @override
  String get setupMoonbaseInstalled =>
      'Moonbase is installed. It turns on when the server restarts, which stops anything playing right now.';

  @override
  String get setupMoonbaseRestarting =>
      'The server is restarting. Moonbase turns on once it\'s back.';

  @override
  String get moonbaseFeatureSync => 'Settings synced across your devices';

  @override
  String get moonbaseFeatureRatings => 'Extra ratings and TMDB reviews';

  @override
  String get moonbaseFeatureRows => 'Custom rows from your favorite lists';

  @override
  String get moonbaseFeatureGames => 'Retro games with synced saves';

  @override
  String get moonbaseFeatureCalendar => 'A calendar of what\'s coming up';

  @override
  String get moonbaseFeatureCollections => 'Your own order for each collection';

  @override
  String get moonbaseFeatureMessages => 'Messages from your server admin';

  @override
  String setupMoonbaseInstallFailed(String error) {
    return 'Moonbase couldn\'t be installed. $error';
  }

  @override
  String get setupTvHint =>
      'Up and down to preview · OK to choose · Back twice to skip';

  @override
  String get setupNavbarTopHint => 'Tabs across the top of the screen.';

  @override
  String get setupNavbarLeftHint => 'A slim rail of icons down the left side.';

  @override
  String get setupNavbarBottomHint =>
      'Tabs along the bottom edge, in easy reach of your thumb.';

  @override
  String get setupMediaBarMoonfinHint =>
      'Large artwork with the title, details and overview laid over it.';

  @override
  String get setupMediaBarMakdHint => 'Large artwork led by a big title logo.';

  @override
  String get setupMediaBarBookshelfHint =>
      'Titles shelved as book spines, with the featured one face out.';

  @override
  String get setupMediaBarGalleryHint =>
      'The featured title opened up, with the next few lined up beside it.';

  @override
  String get setupMediaBarBannerHint =>
      'A shorter banner above your rows, so more of them fit on screen.';

  @override
  String get setupMediaBarAyaHint =>
      'Artwork first in a framed panel, with your rows right underneath.';

  @override
  String get setupMediaBarOffHint =>
      'No featured area. Home opens straight onto your rows.';

  @override
  String get runSetupAgain => 'Run setup again';

  @override
  String get serverMessages => 'Messages';

  @override
  String get serverMessagesEmpty => 'No messages from your server yet';

  @override
  String get serverMessagesMarkAllRead => 'Mark all as read';

  @override
  String get serverMessagesShowButton => 'Show Messages Button';

  @override
  String get serverMessagesShowButtonSubtitle =>
      'Adds a button to the menu for messages sent by your server admin';

  @override
  String get showBookDiscoverTab => 'Show Book Library Discovery';

  @override
  String get showBookDiscoverTabDescription =>
      'Browse titles from Open Library and LibriVox in your book and audiobook libraries';

  @override
  String get bookFoldersAsSeries => 'Treat book folders as series';

  @override
  String get bookFoldersAsSeriesDescription =>
      'Treat folders containing books as series instead of relying on the individual books\' metadata';

  @override
  String get autoDownloadNewEpisodes => 'Auto-download new episodes';

  @override
  String get autoDownloadStop => 'Stop auto-download';

  @override
  String autoDownloadKeepUnwatchedSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Downloads new episodes, up to $count unwatched at a time',
      one: 'Downloads new episodes, up to 1 unwatched at a time',
      zero: 'Downloads every new episode',
    );
    return '$_temp0';
  }

  @override
  String autoDownloadStopSubtitle(String quality) {
    return 'On • $quality';
  }

  @override
  String get autoDownloadTranscodedForegroundNote =>
      'Transcoded qualities only download while Moonfin is open. Original quality also downloads in the background.';

  @override
  String get autoDownloadTranscodedRunningNote =>
      'Transcoded downloads can\'t resume after an interruption and start over from the beginning. Original quality can resume.';

  @override
  String get autoDownloadForegroundOnly =>
      'Downloads only while Moonfin is open';

  @override
  String get autoDownloadQualityTitle => 'Auto-download quality';

  @override
  String autoDownloadEnabledFor(String title) {
    return 'Auto-download enabled for $title';
  }

  @override
  String autoDownloadStoppedFor(String title) {
    return 'Auto-download stopped for $title';
  }

  @override
  String get smartDownloadsSection => 'Smart downloads';

  @override
  String get smartDownloadsEnable => 'Download Next Episodes';

  @override
  String get smartDownloadsEnableDescription =>
      'When you finish an episode on any device, Moonfin downloads the next ones. Episodes it downloads are deleted once watched.';

  @override
  String get smartDownloadsKeepReady => 'Episodes to Keep Downloaded';

  @override
  String smartDownloadsKeepReadySubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Keeps the next $count episodes downloaded',
      one: 'Keeps the next episode downloaded',
    );
    return '$_temp0';
  }

  @override
  String get smartDownloadsKeepReadyLowered =>
      'Episodes already downloaded stay on your device. The new number applies to future downloads.';

  @override
  String get autoDownloadSection => 'Automatic downloads';

  @override
  String get autoDownloadEnable => 'Enable Automatic Downloads';

  @override
  String get autoDownloadEnableSubtitle =>
      'Downloads new episodes of the series you follow. Existing episodes can still be downloaded manually.';

  @override
  String get autoDownloadKeepUnwatched => 'Keep Unwatched Episodes';

  @override
  String get autoDownloadKeepAll => 'All';

  @override
  String get autoDownloadDelete => 'Delete Downloaded Episodes';

  @override
  String get autoDownloadDeleteFollowedSubtitle =>
      'When to remove episodes downloaded for series you follow, after you watch them';

  @override
  String get removeWatchedDownloads => 'Remove Watched Downloads';

  @override
  String get removeWatchedDownloadsSubtitle =>
      'When to remove episodes and movies you downloaded yourself. Only those you watch after turning this on are removed';

  @override
  String get removeWatchedAsk => 'Ask me';

  @override
  String get deleteFinishedDownloadTitle => 'Delete this download?';

  @override
  String deleteFinishedDownloadMessage(String title) {
    return 'You finished $title. Delete its download to free up space, or keep it and stop asking.';
  }

  @override
  String get notNow => 'Not Now';

  @override
  String get keepDownloaded => 'Keep Downloaded';

  @override
  String get keepDownloadedSubtitle =>
      'Never remove this automatically after watching';

  @override
  String get autoDownloadDeleteNever => 'Never';

  @override
  String get autoDownloadDeleteImmediately => 'Right after watching';

  @override
  String get autoDownloadDeleteAfterDay => '1 day after watching';

  @override
  String get autoDownloadDeleteAfterWeek => '1 week after watching';

  @override
  String get autoDownloadBackgroundRefresh => 'Check in the Background';

  @override
  String get autoDownloadBackgroundRefreshSubtitle =>
      'Allow the system to check for new episodes periodically while Moonfin is closed';

  @override
  String get autoDownloadBackgroundRefreshDenied =>
      'Background App Refresh is disabled for Moonfin. Enable it in iOS Settings.';

  @override
  String get autoDownloadBackgroundRestrictedAndroid =>
      'Background usage is restricted for Moonfin in Android Settings.';

  @override
  String get autoDownloadCheckNow => 'Check Now';

  @override
  String get autoDownloadChecking => 'Checking...';

  @override
  String get autoDownloadNeverChecked => 'Not checked yet';

  @override
  String autoDownloadLastCheck(String when, int queued) {
    String _temp0 = intl.Intl.pluralLogic(
      queued,
      locale: localeName,
      other: '$queued episodes queued',
      one: '1 episode queued',
      zero: 'nothing new',
    );
    return 'Last check $when: $_temp0';
  }

  @override
  String autoDownloadLastCheckFailed(String when, String error) {
    return 'Last check $when failed: $error';
  }

  @override
  String get autoDownloadFollowedSeries => 'Followed series';

  @override
  String get autoDownloadNoSubscriptions =>
      'Open a series and choose \"Auto-download new episodes\" from its download menu';

  @override
  String get autoDownloadRemove => 'Stop following';

  @override
  String get autoDownloadStorageFull => 'Not enough storage';

  @override
  String get autoDownloadWaitingForWifi => 'Waiting for WiFi';

  @override
  String get downloadNotificationRunning => 'Downloading';

  @override
  String downloadNotificationRunningBatch(int done, int total) {
    return 'Downloading ($done/$total)';
  }

  @override
  String downloadNotificationProgress(String name, int percent) {
    return '$name — $percent%';
  }

  @override
  String downloadNotificationTransfer(
    String name,
    String progress,
    String timeRemaining,
  ) {
    return '$name — $progress · $timeRemaining';
  }

  @override
  String downloadNotificationStarting(String name) {
    return '$name...';
  }

  @override
  String downloadNotificationCompleteTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Downloads complete',
      one: 'Download complete',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSaved(String name) {
    return '$name saved for offline';
  }

  @override
  String downloadNotificationSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items saved for offline',
      one: '1 item saved for offline',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSeriesEpisodes(String series, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count episodes',
      one: '1 episode',
    );
    return '$series: $_temp0';
  }

  @override
  String get downloadNotificationFailedTitle => 'Download failed';

  @override
  String downloadNotificationFailedBody(String name, String error) {
    return '$name: $error';
  }

  @override
  String get serverMessagesNotificationTitle => 'Remote message';

  @override
  String get serverMessagesNotificationReceived => 'Message received';

  @override
  String get downloadStorageLimitReached =>
      'Storage limit reached. Free up space or increase the limit.';

  @override
  String downloadNotEnoughStorage(String needed, String free) {
    return 'Not enough storage: $needed needed, $free free';
  }

  @override
  String get autoDownloadStorageFullTitle =>
      'Not enough storage for new episodes';

  @override
  String autoDownloadStorageFullBody(int count, String name, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count episodes are waiting for space.',
      one: '$name needs $size.',
    );
    return '$_temp0 Free up space or raise the download limit.';
  }

  @override
  String get pageTransitions => 'Page Transitions';

  @override
  String get pageTransitionsSubtitle =>
      'Adjusts fade time when navigating between pages';

  @override
  String get navigationSpeed => 'Navigation Speed';

  @override
  String get navigationSpeedSubtitle =>
      'Adjusts how quickly the focus indicator moves between items and rows';

  @override
  String get modernCardsTransitionSpeed => 'Modern Cards Transition Speed';

  @override
  String get modernCardsTransitionSpeedSubtitle =>
      'Adjusts animation speed when expanding focused modern cards';

  @override
  String get animationSpeedExtraSlow => 'Extra Slow';

  @override
  String get animationSpeedSlow => 'Slow';

  @override
  String get animationSpeedMedium => 'Medium';

  @override
  String get animationSpeedFast => 'Fast';

  @override
  String get animationSpeedOff => 'Off';

  @override
  String get pageTransitionFadeNone => 'No Fade';

  @override
  String get pageTransitionFadeShort => 'Short Fade';

  @override
  String get pageTransitionFadeMedium => 'Medium Fade';

  @override
  String get pageTransitionFadeLong => 'Long Fade';

  @override
  String get siriRemoteSwipeSensitivity => 'Touchpad Swipe Sensitivity';

  @override
  String get siriRemoteSwipeSensitivityDescription =>
      'How far focus moves for each swipe on the Siri Remote touchpad';

  @override
  String get appleTvHomeScreen => 'Apple TV home screen';

  @override
  String get topShelf => 'Top Shelf';

  @override
  String get topShelfDescription =>
      'What the Apple TV home screen shows above the Moonfin icon when it is selected. This setting stays on this device.';

  @override
  String get topShelfLatestMedia => 'Latest media';

  @override
  String get topShelfAppBanner => 'Moonfin banner';

  @override
  String get keepVideoClearOfDynamicIsland =>
      'Keep Video Clear of the Dynamic Island';

  @override
  String get keepVideoClearOfDynamicIslandDescription =>
      'In landscape the camera housing covers one edge of the screen. This holds the picture back from it, which only changes anything for video wide enough to reach that far.';

  @override
  String get bottomNavbarStyle => 'Bottom Bar Style';

  @override
  String get bottomNavbarStyleDock => 'Dock';

  @override
  String get bottomNavbarStyleSplit => 'Split';

  @override
  String get bottomNavbarStyleStrip => 'Strip';

  @override
  String get bottomNavbarTabs => 'Bottom Bar Tabs';

  @override
  String get bottomNavbarTabsDescription =>
      'Pin up to 3 tabs between Home and You. Everything else is in the bottom navbar hub.';

  @override
  String get bottomNavbarTabsAutomatic => 'Automatic';

  @override
  String get bottomNavbarTabsPinned => 'Pinned';

  @override
  String get bottomNavbarTabsAvailable => 'Available';

  @override
  String get bottomNavbarTabsReset => 'Reset to Automatic';

  @override
  String get bottomNavbarTabsLimit =>
      'You can pin up to 3 tabs. Remove one to pin another.';

  @override
  String get bottomNavbarTabTurnedOff => 'Turned off under Buttons';

  @override
  String get bottomNavbarSplitSearchNote =>
      'In the Split style, Search always has its own button.';

  @override
  String get bottomNavbarButtonsNote =>
      'These decide what shows in the bottom navbar hub and which tabs you can pin to the bottom bar. Tabs already on the bar aren\'t listed here.';

  @override
  String get navYou => 'You';

  @override
  String get cinemaSkipPrerolls => 'Cinema Mode Skip Button';

  @override
  String get cinemaSkipPrerollsDescription =>
      'Show a Skip button during Cinema Mode trailers, commercials, and other pre-rolls.';

  @override
  String get detailsPage => 'Details Page';

  @override
  String get storageAndDownloads => 'Storage & Downloads';

  @override
  String get integrations => 'Integrations';

  @override
  String get settingsSync => 'Settings Sync';

  @override
  String get settingsSyncSubtitle =>
      'Moonbase plugin sync and customization profiles';

  @override
  String get navigationBar => 'Navigation Bar';

  @override
  String get homeRows => 'Rows';

  @override
  String get arrangeRows => 'Arrange Rows';

  @override
  String get arrangeRowsSubtitle =>
      'Turn rows on and off and move them with Left and Right';

  @override
  String get homeRowsSubtitle => 'Turn rows on or off and change their order';

  @override
  String get rowOptions => 'Row Options';

  @override
  String get rowOptionsSubtitle => 'Sorting and content for each row';

  @override
  String get imageTypePerRow => 'Image Type per Row';

  @override
  String get externalSources => 'External Sources';

  @override
  String get qualityAndDecoding => 'Quality & Decoding';

  @override
  String get qualityAndDecodingSubtitle =>
      'Bitrate, resolution, decoding, HDR, and Dolby Vision';

  @override
  String get skippingAndAutoplay => 'Skipping & Autoplay';

  @override
  String get advancedPlayback => 'Advanced Playback';

  @override
  String get advancedPlaybackSubtitle =>
      'Player routing, external players, and mpv';

  @override
  String get advancedPlaybackOpenInExternalPlayer => 'Open in External Player';

  @override
  String get advancedPlaybackTranscodeHigh =>
      'Transcode Stream: High Quality (1080p)';

  @override
  String get advancedPlaybackTranscodeMedium =>
      'Transcode Stream: Medium Quality (720p)';

  @override
  String get advancedPlaybackTranscodeLow =>
      'Transcode Stream: Low Quality (480p)';

  @override
  String get settingsAccountSubtitle =>
      'Sign-in, PIN code, Kids Mode, parental controls, and settings sync';

  @override
  String get settingsGeneralSubtitle =>
      'Language, clock, input, and performance';

  @override
  String get settingsAppearanceSubtitle =>
      'Navigation, home screen, libraries, details page, and themes';

  @override
  String get settingsHomeScreenSubtitle =>
      'Rows, media bar, looks, and external sources';

  @override
  String get settingsLibrariesEntrySubtitle =>
      'Library visibility, order, and library pages';

  @override
  String get settingsDetailsPageSubtitle =>
      'Layout, buttons, sections, ratings, and theme music';

  @override
  String get settingsPlaybackSubtitle =>
      'Player, quality, audio, subtitles, skipping, and watch parties';

  @override
  String get settingsStorageSubtitle =>
      'Downloads, storage location, and the image cache';

  @override
  String get settingsServicesSubtitle => 'Seerr and Achievement Badges';

  @override
  String get settingsSignInSection => 'Sign-in';

  @override
  String get settingsFamilySection => 'Family';

  @override
  String get settingsServersSection => 'Servers';

  @override
  String get settingsLanguageSection => 'Language';

  @override
  String get settingsInputSection => 'Input';

  @override
  String get settingsMotionSection => 'Motion';

  @override
  String get settingsContentsSection => 'Contents';

  @override
  String get settingsLooksSection => 'Looks';

  @override
  String get settingsAudioAndSubtitlesSection => 'Audio & Subtitles';

  @override
  String get settingsSkippingAndQueueSection => 'Skipping & Queue';

  @override
  String get settingsWatchTogetherSection => 'Watch Parties';

  @override
  String get settingsAdvancedSection => 'Advanced';

  @override
  String get settingsDecodingAndRenderingSection => 'Decoding & Rendering';

  @override
  String get settingsAudioStreamSection => 'Audio Stream';

  @override
  String get settingsAudioOutputSection => 'Audio Output';

  @override
  String get settingsPassthroughSettingsSection => 'Passthrough Settings';

  @override
  String get settingsSeerrHomePageRowsSection => 'Seerr Home Page Rows';

  @override
  String get settingsSavedCustomHomeRowsSection => 'Saved Custom Home Rows';

  @override
  String get settingsRewatchSection => 'Rewatch';

  @override
  String get favoritesSwitchViewSection => 'Switch View';

  @override
  String get playerSettingsSubtitle =>
      'Controls, seeking, player buttons, and trick play';

  @override
  String get siloPasswordChangeTitle => 'Choose a new password';

  @override
  String get siloPasswordChangeMessage =>
      'This account has a temporary password. Choose a new one to finish signing in.';

  @override
  String get siloPasswordChangeNew => 'New password';

  @override
  String get siloPasswordChangeConfirm => 'Confirm new password';

  @override
  String get siloPasswordChangeSubmit => 'Change password';

  @override
  String siloPasswordChangeTooShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Use at least $count characters',
      one: 'Use at least 1 character',
    );
    return '$_temp0';
  }

  @override
  String get siloPasswordChangeTooLong => 'That password is too long';

  @override
  String get siloPasswordChangeMismatch => 'The passwords don\'t match';

  @override
  String get siloPasswordChangeSameAsTemporary =>
      'Choose a password different from the temporary one';

  @override
  String get siloPasswordChangeFailed =>
      'Couldn\'t change the password. Try again.';

  @override
  String get siloPasswordChangeUnavailable =>
      'This account has a temporary password, and this server doesn\'t allow changing it here. Change it in Silo\'s web app, then sign in again.';

  @override
  String get siloPasswordChangedSignInAgain =>
      'Your password was changed. Sign in with the new password.';

  @override
  String get siloServerRowSubtitle => 'From your server';

  @override
  String get playlistSortReleaseDate => 'Release Date';

  @override
  String get playlistSortCriticRating => 'Critic Rating';

  @override
  String get playlistSortRuntime => 'Runtime';

  @override
  String get playlistSortLastPlayed => 'Last Played';

  @override
  String get playlistSortPlayCount => 'Play Count';

  @override
  String get playlistSortRandom => 'Random';

  @override
  String playlistFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count active',
      one: '1 active',
    );
    return '$_temp0';
  }

  @override
  String get playlistNoMatchingTracks => 'No tracks match the active filters';

  @override
  String get librarySortPlaylistOrder => 'Playlist Order';

  @override
  String get librarySortDateAdded => 'Date Added';

  @override
  String get librarySortDateEpisodeAdded => 'Date Episode Added';

  @override
  String get librarySortParentalRating => 'Parental Rating';

  @override
  String get librarySortMyRating => 'My Rating';

  @override
  String get librarySortAlbumArtist => 'Album Artist';

  @override
  String get librarySortAlbum => 'Album';

  @override
  String get librarySortArtist => 'Artist';

  @override
  String get librarySortTrackNumber => 'Track Number';

  @override
  String get librarySortGenre => 'Genre';

  @override
  String get librarySortFoldersFirst => 'Folders First';

  @override
  String get librarySortLength => 'Length';

  @override
  String get homeScreenBackdrop => 'Home Screen Backdrop';

  @override
  String get homeScreenBackdropFullScreen => 'Full Screen';

  @override
  String get homeScreenBackdropCorner => 'Corner';

  @override
  String get homeScreenBackdropTop => 'Top';

  @override
  String get detailsScreenBackdrop => 'Details Screen Backdrop';

  @override
  String get shuffleBackdrops => 'Shuffle Backdrops';

  @override
  String get shuffleBackdropsDescription =>
      'Display backdrops in server or randomized order';

  @override
  String get backdropDuration => 'Backdrop Duration';

  @override
  String get detailsBackdropSize => 'Backdrop Size';

  @override
  String get detailsBackdropFullScreen => 'Full Screen';

  @override
  String get detailsBackdropFit => 'Fit';

  @override
  String get libraryBackdrops => 'Library Backdrops';

  @override
  String get playbackInfoChannel => 'Channel';

  @override
  String get playbackInfoProgram => 'Program';

  @override
  String get playbackInfoWhy => 'Why';

  @override
  String get playbackInfoServerCompatibilityCheck =>
      'Server compatibility check';

  @override
  String get playbackInfoBitrateUnavailable => 'Bitrate unavailable';

  @override
  String get playbackInfoQualityLimit => 'Quality Limit';

  @override
  String get playbackInfoFrameRate => 'Frame Rate';

  @override
  String get playbackInfoDelivery => 'Delivery';

  @override
  String get playbackInfoFile => 'File';

  @override
  String get playbackInfoTechnical => 'Technical';

  @override
  String get playbackInfoDevice => 'Device';

  @override
  String get playbackInfoAudioRoute => 'Audio Route';

  @override
  String get playbackInfoSurround51 => '5.1 surround';

  @override
  String get playbackInfoSurround71 => '7.1 surround';

  @override
  String playbackInfoChannelCount(int count) {
    return '$count channels';
  }

  @override
  String get playbackInfoBurnedIn => 'Burned in by the server';

  @override
  String playbackInfoOriginal(String value, String original) {
    return '$value (original $original)';
  }

  @override
  String playbackInfoConvertedFrom(String value, String source) {
    return '$value (converted from $source)';
  }

  @override
  String playbackInfoResolutionConverted(
    String name,
    String size,
    String source,
  ) {
    return '$name ($size, converted from $source)';
  }

  @override
  String get playbackInfoNoteDirectPlay => 'Playing the original file as is.';

  @override
  String get playbackInfoNoteDirectStream =>
      'The server is repackaging the file without converting it.';

  @override
  String get playbackInfoNoteLiveRelay =>
      'The server is relaying the channel without converting it.';

  @override
  String playbackInfoFrameRateFrom(String rate, String source) {
    return '$rate fps ($source)';
  }

  @override
  String get playbackInfoRateSourceHeader => 'stream header';

  @override
  String get playbackInfoRateSourceMeasured => 'measured';

  @override
  String get playbackInfoRateSourceServer => 'server';

  @override
  String get playbackInfoServerFrameRate => 'Server Frame Rate';

  @override
  String get playbackInfoScan => 'Scan';

  @override
  String get playbackInfoProgressive => 'Progressive';

  @override
  String get playbackInfoInterlaced => 'Interlaced';

  @override
  String get playbackInfoRepeatedFields => 'Telecined (repeated fields)';

  @override
  String get playbackInfoHdmiOutput => 'HDMI Output';

  @override
  String playbackInfoDisplayMode(String width, String height, String rate) {
    return '$width×$height @ $rate Hz';
  }

  @override
  String get playbackInfoRateCorrections => 'Rate Corrections';

  @override
  String get playbackInfoAudioOutput => 'Output';

  @override
  String playbackInfoPassthroughOf(String codec) {
    return 'Passthrough ($codec)';
  }

  @override
  String playbackInfoDecodedTo(String channels) {
    return 'Decoded ($channels)';
  }

  @override
  String get playbackInfoNoteTranscodeVideo =>
      'The server is converting the video so this device can play it.';

  @override
  String get playbackInfoNoteTranscodeAudio =>
      'The server is converting the audio so this device can play it.';

  @override
  String get playbackInfoNoteTranscodeBoth =>
      'The server is converting the video and audio so this device can play it.';

  @override
  String get playbackInfoNoteTranscodeUnknown =>
      'The server is converting this file so this device can play it.';

  @override
  String get playbackInfoNoteTranscodeVideoBitrate =>
      'The server is converting the video to stay under the streaming limit.';

  @override
  String get playbackInfoNoteTranscodeAudioBitrate =>
      'The server is converting the audio to stay under the streaming limit.';

  @override
  String get playbackInfoNoteTranscodeBothBitrate =>
      'The server is converting the video and audio to stay under the streaming limit.';

  @override
  String get playbackInfoNoteTranscodeUnknownBitrate =>
      'The server is converting this file to stay under the streaming limit.';

  @override
  String get playbackInfoNoteOffline => 'Playing a downloaded copy.';

  @override
  String get playbackInfoWhyForced => 'Transcoding is forced in settings';

  @override
  String get playbackInfoWhyBitrate =>
      'The bitrate is above the streaming limit';

  @override
  String get playbackInfoWhyContainer =>
      'This device can\'t play this file type';

  @override
  String get playbackInfoWhyVideo =>
      'This device can\'t play this video format';

  @override
  String get playbackInfoWhyHdr => 'This device can\'t display this HDR format';

  @override
  String get playbackInfoWhyAudio =>
      'This device can\'t play this audio format';

  @override
  String get playbackInfoWhySubtitles =>
      'Subtitles are being burned into the video';

  @override
  String get playbackInfoWhyOther => 'The file couldn\'t be played directly';

  @override
  String playbackInfoWhyBitrateLimit(String bitrate, String limit) {
    return '$bitrate is above the $limit streaming limit';
  }

  @override
  String playbackInfoWhyContainerName(String container) {
    return 'This device can\'t open $container files';
  }

  @override
  String playbackInfoWhyVideoCodec(String codec) {
    return 'This device can\'t play $codec video';
  }

  @override
  String playbackInfoWhyVideoProfileUnknown(String codec) {
    return 'The server couldn\'t verify this stream\'s $codec profile.';
  }

  @override
  String playbackInfoWhyVideoProfile(String codec, String profile) {
    return 'This device can\'t play $codec $profile video';
  }

  @override
  String playbackInfoWhyVideoLevel(String codec, String level) {
    return 'This device can\'t play $codec level $level video';
  }

  @override
  String playbackInfoWhyVideoBitDepth(int bits) {
    return 'This device can\'t play $bits-bit video';
  }

  @override
  String playbackInfoWhyVideoResolution(String resolution) {
    return 'This device can\'t play $resolution video';
  }

  @override
  String playbackInfoWhyVideoFrameRate(String fps) {
    return 'This device can\'t play $fps fps video';
  }

  @override
  String get playbackInfoWhyInterlaced =>
      'This device can\'t play interlaced video';

  @override
  String get playbackInfoWhyAnamorphic =>
      'This device can\'t play anamorphic video';

  @override
  String playbackInfoWhyHdrName(String range) {
    return 'This device can\'t display $range';
  }

  @override
  String playbackInfoWhyAudioCodec(String format) {
    return 'This device can\'t play $format audio';
  }

  @override
  String playbackInfoWhyAudioProfile(String fullFormat) {
    return 'This device can\'t play $fullFormat';
  }

  @override
  String playbackInfoWhyAudioChannels(String channels) {
    return 'This device can\'t play $channels audio';
  }

  @override
  String playbackInfoWhyAudioSampleRate(String rate) {
    return 'This device can\'t play $rate kHz audio';
  }

  @override
  String playbackInfoWhyAudioBitDepth(int bits) {
    return 'This device can\'t play $bits-bit audio';
  }

  @override
  String get playbackInfoWhyAudioExternal =>
      'The audio track is in a separate file';

  @override
  String get playbackInfoWhySecondaryAudio =>
      'This device can only play the first audio track';

  @override
  String playbackInfoWhySubtitleFormat(String format) {
    return '$format subtitles are being burned into the video';
  }

  @override
  String get playbackInfoDroppedFrames => 'Dropped Frames';

  @override
  String get playFromServer => 'Play from Server';

  @override
  String get settingsApplePlayerUi => 'Video player';

  @override
  String get settingsApplePlayerUiStandard => 'Standard';

  @override
  String get settingsApplePlayerUiNative => 'Native Apple style';

  @override
  String get playerTransportPosition => 'Play buttons';

  @override
  String get playerTransportPositionDescription =>
      'Show play, skip and seek in the middle of the video or docked in the bottom bar';

  @override
  String get playerTransportOnScreen => 'On screen';

  @override
  String get playerTransportDocked => 'Docked';

  @override
  String get incompleteRecording => 'Incomplete';

  @override
  String incompleteRecordingMinutes(int recorded, int expected) {
    return '$recorded of $expected min';
  }

  @override
  String completeShowingScheduled(String dateTime) {
    return 'Complete showing scheduled $dateTime';
  }

  @override
  String completeCopyRecorded(String dateTime) {
    return 'Complete copy recorded $dateTime';
  }

  @override
  String get noCompleteShowingFound => 'No complete showing found';

  @override
  String get keepAsComplete => 'Keep as Complete';

  @override
  String get keptAsComplete => 'Marked as complete';

  @override
  String get unableToKeepAsComplete => 'Unable to mark as complete';

  @override
  String recordPromptTitle(String name) {
    return 'Record $name';
  }

  @override
  String recordPromptStarted(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          'This showing started $minutes minutes ago, so the recording will miss the start.',
      one: 'This showing started 1 minute ago, so the recording will miss the start.',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptAlsoRecordLater =>
      'Also record the future showing to get a complete recording?';

  @override
  String get recordPromptSearchLater =>
      'Also record a future showing automatically once one is found, to get a complete recording?';

  @override
  String get recordPromptNow => 'Now';

  @override
  String get recordPromptLater => 'Future showing';

  @override
  String recordPromptAired(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min already aired',
      one: '1 min already aired',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptUncertainMatch =>
      'Matched by title and description only. Check it\'s the same program.';

  @override
  String get recordPromptDescriptionsDiffer =>
      'The descriptions differ, so this may be a different program.';

  @override
  String recordPromptSameEpisode(int season, int episode) {
    return 'Same episode (S$season:E$episode)';
  }

  @override
  String get recordPromptAlreadyScheduled => 'Already set to record';

  @override
  String get recordPromptTomorrow => 'Tomorrow';

  @override
  String get recordNowOnly => 'Record Now Only';

  @override
  String recordNowAnd(String when) {
    return 'Record Now and $when';
  }

  @override
  String get recordNowAndLater => 'Record Now and Future Showing';

  @override
  String recordOnlyLater(String when) {
    return 'Record $when Only';
  }

  @override
  String get recordLaterShowingOnly => 'Record Future Showing Only';

  @override
  String get laterShowingOnlyRequested =>
      'The future showing will be recorded.';

  @override
  String get unableToRequestLaterShowingOnly =>
      'Couldn\'t request the future showing, so nothing will be recorded.';

  @override
  String get laterShowingRequested =>
      'Recording started. A future showing will be recorded too.';

  @override
  String get unableToRequestLaterShowing =>
      'Recording started, but couldn\'t request a future showing.';

  @override
  String get siloCodeSignIn => 'Sign in with a code';

  @override
  String siloCodeSignInInstruction(String address) {
    return 'Scan the QR code with your phone, or go to $address on any signed-in device and enter this code:';
  }

  @override
  String get siloCodeSignInInstructionNoLink =>
      'Enter this code in Silo on a device where you\'re signed in:';

  @override
  String get siloCodeSignInOpened =>
      'Code found. Approve the sign-in on your other device.';

  @override
  String get siloCodeSignInDenied => 'This sign-in was declined.';

  @override
  String get siloCodeSignInNewCode => 'Get a new code';

  @override
  String get siloCodeSignInOff =>
      'Signing in with a code is turned off on this server.';

  @override
  String get siloCodeSignInPasswordChangeRequired =>
      'This account has a temporary password. Sign in with the password once to replace it.';

  @override
  String get siloApproveSignIn => 'Approve a sign-in';

  @override
  String get siloApproveSignInHint => 'Code shown on the other device';

  @override
  String get siloApproveSignInApprove => 'Approve';

  @override
  String get siloApproveSignInDone =>
      'Approved. The other device is signing in.';

  @override
  String get siloApproveSignInNoRequest =>
      'No sign-in is waiting with that code. Check it, or get a new code on the other device.';

  @override
  String get siloNativeOfferTitle => 'Connect to Silo directly?';

  @override
  String siloNativeOfferMessage(String serverName, String address) {
    return 'This address is the Jellyfin-compatible service of $serverName. Moonfin can connect to Silo directly at $address, with Silo\'s own features.';
  }

  @override
  String get siloNativeOfferUse => 'Use Silo';

  @override
  String get siloNativeOfferKeep => 'Keep Jellyfin';

  @override
  String get siloAppUpdateRequired =>
      'This Silo server needs a newer version of Moonfin. Update Moonfin to use it.';

  @override
  String get siloServerUpdateRequired =>
      'This Silo server is too old for this version of Moonfin. Update Silo to use it.';

  @override
  String get siloTooManyAttempts => 'Too many attempts. Try again later.';

  @override
  String siloTooManyAttemptsWait(String wait) {
    return 'Too many attempts. Try again in $wait.';
  }

  @override
  String get siloServerBusy =>
      'The server is busy or still starting. Try again later.';

  @override
  String siloServerBusyWait(String wait) {
    return 'The server is busy or still starting. Try again in $wait.';
  }

  @override
  String siloWaitSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count seconds',
      one: '1 second',
    );
    return '$_temp0';
  }

  @override
  String siloWaitMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutes',
      one: '1 minute',
    );
    return '$_temp0';
  }

  @override
  String get siloPlaybackUnavailable =>
      'Playback isn\'t available on this Silo server.';

  @override
  String get siloPlaybackUpdateRequired =>
      'This Silo server needs a newer version of Moonfin to play.';

  @override
  String get siloPlaybackEndedOnServer =>
      'Playback was ended on the Silo server.';

  @override
  String get siloPlaybackStoppedOnServer =>
      'Playback was stopped on the Silo server.';

  @override
  String siloPinTitle(String name) {
    return 'PIN for $name';
  }

  @override
  String get siloPinHint => 'PIN';

  @override
  String get siloPinUnlock => 'Unlock';

  @override
  String get siloPinRemember => 'Remember PIN on this device';

  @override
  String get siloPinWrong => 'That PIN isn\'t right.';

  @override
  String get siloPinLocked => 'Too many wrong PINs. Try again later.';

  @override
  String siloPinLockedWait(String wait) {
    return 'Too many wrong PINs. Try again in $wait.';
  }

  @override
  String get siloPinFailed => 'The PIN couldn\'t be checked. Try again.';

  @override
  String trailerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trailers',
      one: '1 trailer',
    );
    return '$_temp0';
  }

  @override
  String trailerNumber(int number) {
    return 'Trailer $number';
  }

  @override
  String get subtitled => 'Subtitled';

  @override
  String get rommAccount => 'RomM account';

  @override
  String get rommAccountIntro =>
      'Link your RomM account to play from your own RomM library and keep your saves in RomM.';

  @override
  String get rommLinkAccount => 'Link RomM account';

  @override
  String get rommLinkInstructions =>
      'Sign in to RomM and enter this code to link your account.';

  @override
  String rommLinkScanOrVisit(String url) {
    return 'Scan the QR code with your phone, or go to $url';
  }

  @override
  String get rommOpen => 'Open RomM';

  @override
  String get rommWaitingForApproval =>
      'Waiting for you to approve the code in RomM...';

  @override
  String rommLinkedAs(String username) {
    return 'Linked as $username';
  }

  @override
  String get rommLinked => 'Your RomM account is linked.';

  @override
  String get rommUnlinkNote =>
      'Unlinking stops Moonfin from using your RomM key. The key stays in RomM until you remove it from your API tokens there.';

  @override
  String get rommUnlink => 'Unlink';

  @override
  String get rommLinkExpired =>
      'The code expired before it was approved. Link again to get a new one.';

  @override
  String get rommLinkDenied => 'The link was turned down in RomM.';

  @override
  String get rommUnreachable =>
      'Moonfin couldn\'t reach RomM. Try again in a moment.';

  @override
  String get rommNotAvailable => 'This server has no RomM library.';

  @override
  String get rommAccountLoadFailed => 'Couldn\'t load your RomM account.';

  @override
  String get reviews => 'Reviews';

  @override
  String get detailSectionReviews => 'Reviews';

  @override
  String spotlightReviewsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reviews',
      one: '1 review',
    );
    return '$_temp0';
  }

  @override
  String get readOnTmdb => 'Read on TMDB';

  @override
  String get addServerButtonSubtitle =>
      'By address, or with a Plex or Emby Connect account';

  @override
  String get addServerChooseHow => 'Choose how you\'d like to connect.';

  @override
  String get addServerAddressChoice =>
      'Jellyfin, Emby or Silo on your network or online';

  @override
  String get addServerPlexChoice => 'Use your Plex account to find its servers';

  @override
  String get addServerAddressHelp =>
      'The same address you\'d open in a browser, including the port.';

  @override
  String get addServerDetectNote =>
      'Works with Jellyfin, Emby and Silo. A Plex address opens the Plex sign-in.';

  @override
  String addServerChecking(String address) {
    return 'Checking $address';
  }

  @override
  String get addServerUnreachableDetail =>
      'Check the address and port, and that the server is running.';

  @override
  String get addServerFound => 'Server found';

  @override
  String get addServerFoundNote => 'Continue to choose who\'s signing in.';

  @override
  String get addServerUseDifferentAddress => 'Use a different address';

  @override
  String musicArtistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count artists',
      one: '1 artist',
    );
    return '$_temp0';
  }

  @override
  String musicSongCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count songs',
      one: '1 song',
    );
    return '$_temp0';
  }

  @override
  String musicPlaylistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count playlists',
      one: '1 playlist',
    );
    return '$_temp0';
  }

  @override
  String musicPlayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count plays',
      one: '1 play',
    );
    return '$_temp0';
  }

  @override
  String get allArtists => 'All Artists';

  @override
  String get libraryZToA => 'Z to A';

  @override
  String get musicSortYear => 'Year';

  @override
  String get musicFilter => 'Filter';

  @override
  String get musicGenreFilterTitle => 'Filter by Genre';

  @override
  String get openAlbum => 'Open Album';

  @override
  String get openPlaylist => 'Open Playlist';

  @override
  String get allSongsAToZ => 'All Songs A to Z';

  @override
  String get musicMix => 'Mix';

  @override
  String get musicMixEverything => 'Everything';

  @override
  String get musicMixEverythingSubtitle => '300 songs at random';

  @override
  String get mostPlayed => 'Most Played';

  @override
  String get musicMixMostPlayedSubtitle => 'Your top 100';

  @override
  String get musicMixFreshArrivals => 'Fresh Arrivals';

  @override
  String get musicMixFreshArrivalsSubtitle => 'The newest 100 songs';

  @override
  String get musicMixRediscover => 'Rediscover';

  @override
  String get musicMixRediscoverSubtitle =>
      'Favorites you haven\'t played lately';

  @override
  String get musicSortMostAlbums => 'Most Albums';

  @override
  String bookSeriesPosition(int index, int total) {
    return 'Book $index of $total';
  }

  @override
  String bookFavoriteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count favorites',
      one: '1 favorite',
    );
    return '$_temp0';
  }

  @override
  String get bookSortZToA => 'Z to A';

  @override
  String get bookSortMostTitles => 'Most Titles';

  @override
  String get bookSurpriseMe => 'Surprise Me';

  @override
  String get bookShuffleAudiobooks => 'Shuffle Audiobooks';

  @override
  String get bookStartReading => 'Start Reading';

  @override
  String get bookOtherBooks => 'Other Books';

  @override
  String get bookDiscoverSearchBooks => 'Search Open Library';

  @override
  String get bookDiscoverSearchAudiobooks => 'Search LibriVox';

  @override
  String get bookDiscoverFeatured => 'Featured';

  @override
  String get bookReaderControlsAutoHide => 'Controls hide automatically';

  @override
  String get bookReaderControlsStayVisible => 'Controls stay visible';

  @override
  String get settingsLivePreview => 'Live preview';

  @override
  String settingsPreviewShowsOn(String screen) {
    return 'Shows on the $screen preview';
  }

  @override
  String get settingsPreviewNotShown => 'Not shown in the preview';

  @override
  String settingsPreviewAudioRowsOffInHomeRows(String group, String disabled) {
    return 'Albums, Artists and Audio Playlists are all turned off. To show one, go to Rows, open $group under $disabled, and turn it on.';
  }

  @override
  String settingsPreviewAudioRowsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'To see Albums, Artists or Audio Playlists on Home, first turn on $setting. Then go to Rows, open $group under $disabled, and turn one on.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRows(
    String group,
    String disabled,
  ) {
    return 'The Collections row is turned off. To show it, go to Rows, open $group under $disabled, and turn it on.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'To see the Collections row on Home, first turn on $setting. Then go to Rows, open $group under $disabled, and turn it on.';
  }

  @override
  String get settingsPreviewRowsOffInKidsMode =>
      'Kids Mode keeps these rows off Home, so these settings don\'t change it.';

  @override
  String settingsPreviewNeedsRowInRows(String disabled) {
    return 'Turn on a row in Rows, under $disabled';
  }

  @override
  String settingsPreviewNeedsSwitchAndRow(String setting) {
    return 'Turn on $setting, then turn on a row in Rows';
  }

  @override
  String get settingsPreviewKeptOffByKidsMode =>
      'Kids Mode keeps this off Home';

  @override
  String get settingsPreviewAudioRowsEmpty =>
      'There\'s no music to show, so Home leaves these rows out.';

  @override
  String get settingsPreviewRowsEmpty =>
      'There\'s nothing to show in these rows, so Home leaves them out.';

  @override
  String get settingsPreviewCollectionsEmpty =>
      'There are no collections to show, so Home leaves this row out.';

  @override
  String get settingsPreviewShowEpisodesNote =>
      'This only changes rows for a single collection added in Rows. The Collections row looks the same.';

  @override
  String get settingsPreviewSaved => 'Saved';

  @override
  String get smartSearch => 'Smart Search';

  @override
  String smartSearchOnSeerr(String seerr) {
    return 'Smart Search on $seerr';
  }

  @override
  String get calendar => 'Calendar';

  @override
  String get showCalendarButton => 'Show Calendar Button';

  @override
  String get showCalendarButtonSubtitle =>
      'Show the calendar of upcoming episodes and movies in the navigation bar';

  @override
  String get calendarFullCalendar => 'Full calendar';

  @override
  String get calendarUpcoming => 'Upcoming';

  @override
  String get calendarRecentlyAired => 'Recently aired';

  @override
  String get calendarRemindMe => 'Remind me';

  @override
  String get calendarReminderSet => 'Reminder set';

  @override
  String get calendarReminderFailed => 'Couldn\'t save the reminder';

  @override
  String get calendarReadyToWatch => 'Ready to watch';

  @override
  String get calendarComingUpThisWeek => 'Coming up this week';

  @override
  String get calendarNothingUpcoming => 'Nothing coming up';

  @override
  String get calendarNothingRecent => 'Nothing aired recently';

  @override
  String get calendarEmptyDay => 'Nothing on this day';

  @override
  String get calendarStartsIn => 'Starts in';

  @override
  String get calendarUnitDays => 'days';

  @override
  String get calendarUnitHours => 'hr';

  @override
  String get calendarUnitMinutes => 'min';

  @override
  String calendarDayAtTime(String day, String time) {
    return '$day at $time';
  }

  @override
  String get calendarAllDay => 'All day';

  @override
  String get calendarBadgeSeriesPremiere => 'Series premiere';

  @override
  String get calendarBadgeSeasonPremiere => 'New season';

  @override
  String get calendarBadgeSeasonFinale => 'Finale';

  @override
  String get calendarBadgeMidseasonFinale => 'Midseason finale';

  @override
  String get calendarBadgeSeriesFinale => 'Series finale';

  @override
  String get calendarBadgeNew => 'NEW';

  @override
  String get calendarStatusInLibrary => 'In library';

  @override
  String get calendarNotMonitored => 'Not monitored';

  @override
  String get calendarMovieDetails => 'Movie details';

  @override
  String get calendarProblemAdminsOnly =>
      'The calendar is limited to admins on this server.';

  @override
  String get calendarProblemNeedsSeerr =>
      'An admin needs to sign in to Seerr in Moonfin before the calendar can load.';

  @override
  String get calendarProblemNotConfigured =>
      'No Sonarr or Radarr server is linked yet.';

  @override
  String get calendarProblemFailed => 'Couldn\'t load the calendar.';

  @override
  String get calendarSettingsSubtitle =>
      'Style, filters and actions for the calendar';

  @override
  String get calendarSettingsView => 'View';

  @override
  String get calendarSettingsStyle => 'Calendar style';

  @override
  String get calendarSettingsStyleDescription =>
      'What the Calendar button opens. The full month is one button away in both.';

  @override
  String get calendarSettingsStyleAgenda => 'Agenda';

  @override
  String get calendarSettingsStyleCountdown => 'Countdown';

  @override
  String get calendarSettingsWeekStart => 'Week starts on';

  @override
  String get calendarSettingsWhatShows => 'What shows';

  @override
  String get calendarSettingsScope => 'Show';

  @override
  String get calendarSettingsScopeDescription =>
      'My shows keeps the series you favorited or started watching';

  @override
  String get calendarSettingsScopeEverything => 'Everything';

  @override
  String get calendarSettingsScopeMyShows => 'My shows';

  @override
  String get calendarSettingsUnmonitored => 'Include unmonitored';

  @override
  String get calendarSettingsUnmonitoredSubtitle =>
      'Also list episodes and movies Sonarr and Radarr aren\'t set to download';

  @override
  String get calendarSettingsSpecials => 'Specials';

  @override
  String get calendarSettingsSpecialsSubtitle =>
      'Season 0 episodes, like extras and holiday specials';

  @override
  String get calendarSettingsBadges => 'Premiere and finale tags';

  @override
  String get calendarSettingsBadgesSubtitle =>
      'Mark premieres, finales and new seasons';

  @override
  String get calendarSettingsColorBy => 'Color by';

  @override
  String get calendarSettingsColorByDescription =>
      'Type tells episodes from movies. Status shows what\'s in your library, coming up or missing.';

  @override
  String get calendarSettingsColorByType => 'Type';

  @override
  String get calendarSettingsImageType => 'Card image';

  @override
  String get calendarSettingsImageTypeDescription =>
      'The artwork on the Countdown rows';

  @override
  String get calendarSettingsSpoilerSafe => 'Spoiler safe';

  @override
  String get calendarSettingsSpoilerSafeSubtitle =>
      'Hide episode titles and stills for shows you\'re behind on';

  @override
  String get calendarSettingsActions => 'Actions';

  @override
  String get calendarSettingsSelectAction => 'Selecting an item';

  @override
  String get calendarSettingsSelectActionDescription =>
      'What OK or a tap does on something that\'s already in your library';

  @override
  String get calendarSettingsSelectDetails => 'Open details';

  @override
  String get calendarSettingsSelectPlay => 'Play when in library';

  @override
  String get calendarSettingsRequestButton => 'Request button';

  @override
  String get calendarSettingsRequestButtonSubtitle =>
      'Show the Seerr request button on missing movies and seasons';

  @override
  String get calendarSettingsReminders => 'Reminders';

  @override
  String get calendarSettingsRemindersSubtitle =>
      'Show Remind me, which sends a notification when a title lands in your library';

  @override
  String get calendarRowSeeAll => 'See All card';

  @override
  String get calendarRowSeeAllSubtitle =>
      'End the upcoming rows with a card that opens the calendar';

  @override
  String get showNextAirDate => 'Next air date at the end';

  @override
  String get showNextAirDateSubtitle =>
      'When the next episode isn\'t in your library yet, the end of episode card says when it airs';

  @override
  String get afterHoursTitle => 'After Hours';

  @override
  String get afterHoursUnlocked => 'After Hours unlocked';

  @override
  String afterHoursPressesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count more presses',
      one: '1 more press',
    );
    return '$_temp0';
  }

  @override
  String afterHoursTapsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count more taps',
      one: '1 more tap',
    );
    return '$_temp0';
  }

  @override
  String get afterHoursPlay => 'Play';

  @override
  String get afterHoursLeaderboards => 'Leaderboards';

  @override
  String get afterHoursTop3 => 'Top 3';

  @override
  String afterHoursScoresFrom(String server) {
    return 'Scores from $server';
  }

  @override
  String get afterHoursScoresOnDevice => 'Scores on this device';

  @override
  String get afterHoursGameOver => 'Game over';

  @override
  String afterHoursNewRank(int rank) {
    return 'New #$rank on the board';
  }

  @override
  String get afterHoursPlayAgain => 'Play again';

  @override
  String get afterHoursBackToArcade => 'Back to the arcade';

  @override
  String get afterHoursArcade => 'Arcade';

  @override
  String get afterHoursLandscapeNote => 'Turns to landscape while you play';

  @override
  String get afterHoursTouch => 'Touch';

  @override
  String get afterHoursNewTag => 'NEW';

  @override
  String get afterHoursNoScores => 'No scores yet';

  @override
  String get afterHoursPerfect => 'PERFECT';

  @override
  String get afterHoursBoxSet => 'BOX SET';

  @override
  String get afterHoursBufferRun => 'Buffer Run';

  @override
  String get afterHoursBufferRunGenre => 'Endless runner with a gravity flip';

  @override
  String get afterHoursBufferRunPitch =>
      'The runner from the loading screen finally gets somewhere to go. Double jump and gravity flips it onto the ceiling.';

  @override
  String get afterHoursBufferRunRemote =>
      'OK jumps, again mid-air to flip sides. Down slides. On the ceiling Up and Down swap.';

  @override
  String get afterHoursBufferRunTouch =>
      'Tap to jump, and tap again in the air to flip. Swipe toward the side you\'re running on to slide.';

  @override
  String get afterHoursFastForward => 'Fast Forward';

  @override
  String get afterHoursFastForwardGenre => 'Three-lane runner';

  @override
  String get afterHoursFastForwardPitch =>
      'A sprint down three lobby aisles. Hop the low stuff, and remember the popcorn carts don\'t move for anyone.';

  @override
  String get afterHoursFastForwardRemote =>
      'Up and Down change lanes. OK jumps.';

  @override
  String get afterHoursFastForwardTouch =>
      'Swipe up or down to change lanes. Tap to jump.';

  @override
  String get afterHoursCableCrawl => 'Cable Crawl';

  @override
  String get afterHoursCableCrawlGenre => 'Grid crawler';

  @override
  String get afterHoursCableCrawlPitch =>
      'Steer an HDMI cable around the back of the TV cabinet and plug into signal. Every bar makes it longer.';

  @override
  String get afterHoursCableCrawlRemote =>
      'Arrows turn. The cable never stops.';

  @override
  String get afterHoursCableCrawlTouch => 'Swipe to turn.';

  @override
  String get afterHoursCaseStack => 'Case Stack';

  @override
  String get afterHoursCaseStackGenre => 'One-button stacker';

  @override
  String get afterHoursCaseStackPitch =>
      'Build a shelf-high tower of Blu-ray cases, each one a title from your own library. Whatever hangs over the edge gets trimmed off, so land them dead on.';

  @override
  String get afterHoursCaseStackRemote => 'OK drops the case.';

  @override
  String get afterHoursCaseStackTouch => 'Tap anywhere to drop.';

  @override
  String get afterHoursPixelPurge => 'Pixel Purge';

  @override
  String get afterHoursPixelPurgeGenre => 'Paddle breaker';

  @override
  String get afterHoursPixelPurgePitch =>
      'A bad encode left the picture full of blocky artifacts, and they creep down a little every second. Bounce the play button off the seek bar to clear them before they reach it.';

  @override
  String get afterHoursPixelPurgeRemote =>
      'Left and Right slide the scrubber. The ball launches on its own.';

  @override
  String get afterHoursPixelPurgeTouch => 'Drag to slide the scrubber.';

  @override
  String get afterHoursHowToPlay => 'How to play';

  @override
  String get afterHoursStart => 'Start';

  @override
  String get afterHoursBackToGame => 'Back to the game';

  @override
  String get afterHoursEnemies => 'Enemies';

  @override
  String get afterHoursObstacles => 'Obstacles';

  @override
  String get afterHoursPowerups => 'Powerups';

  @override
  String get afterHoursCastShieldLine => 'A shield that takes one hit.';

  @override
  String get afterHoursCastPointsLine => '25 points a piece.';

  @override
  String get afterHoursCastLagBat => 'Lag Bat';

  @override
  String get afterHoursCastLagBatLine =>
      'Swoops in at head height. Slide under it.';

  @override
  String get afterHoursCastGremlin => 'Static Gremlin';

  @override
  String get afterHoursCastGremlinLine =>
      'Hops along the floor or the ceiling toward you. Jump it.';

  @override
  String get afterHoursCastCable => 'Cable Coil';

  @override
  String get afterHoursCastCableLine =>
      'Low on the floor or the ceiling. Jump it.';

  @override
  String get afterHoursCastBanner => 'Buffering Banner';

  @override
  String get afterHoursCastBannerLine =>
      'Slide under the sign. Its pole is a wall on the other side.';

  @override
  String get afterHoursCastSkipIntro => 'Skip Intro';

  @override
  String get afterHoursCastSkipIntroLine =>
      'Three seconds of dash that smashes anything.';

  @override
  String get afterHoursCastPopcorn => 'Popcorn';

  @override
  String get afterHoursCastRollingReel => 'Loose Reel';

  @override
  String get afterHoursCastRollingReelLine =>
      'Rolls down your lane faster than you run. Jump it.';

  @override
  String get afterHoursCastUsher => 'Usher';

  @override
  String get afterHoursCastUsherLine =>
      'Walks toward you and changes lanes once.';

  @override
  String get afterHoursCastVelvetRope => 'Velvet Rope';

  @override
  String get afterHoursCastVelvetRopeLine => 'Low. Jump it or change lanes.';

  @override
  String get afterHoursCastPopcornCart => 'Popcorn Cart';

  @override
  String get afterHoursCastPopcornCartLine => 'Too tall to jump. Change lanes.';

  @override
  String get afterHoursCastFrontRowPass => 'Front Row Pass';

  @override
  String get afterHoursCastMagnet => 'Magnet';

  @override
  String get afterHoursCastMagnetLine =>
      'Pulls in tickets from every lane for eight seconds.';

  @override
  String get afterHoursCastTicket => 'Ticket';

  @override
  String get afterHoursCastBug => 'Interference Bug';

  @override
  String get afterHoursCastBugLine => 'Wanders at random.';

  @override
  String get afterHoursCastTangle => 'Tangle';

  @override
  String get afterHoursCastTangleLine => 'Slowly chases your plug.';

  @override
  String get afterHoursCastStatic => 'Static';

  @override
  String get afterHoursCastStaticLine =>
      'A dead cell. One appears every third signal.';

  @override
  String get afterHoursCastBrick => 'Power Brick';

  @override
  String get afterHoursCastBrickLine => 'A 2 by 2 block every fifth signal.';

  @override
  String get afterHoursCastGhost => 'Ghost';

  @override
  String get afterHoursCastGhostLine =>
      'Five seconds of passing through everything but the edge.';

  @override
  String get afterHoursCastSnip => 'Snip';

  @override
  String get afterHoursCastSnipLine =>
      'Cuts the cable in half for bonus points.';

  @override
  String get afterHoursCastSignal => 'Signal';

  @override
  String get afterHoursCastSignalLine => 'Points, and two more segments.';

  @override
  String get afterHoursCastShelfCat => 'Shelf Cat';

  @override
  String get afterHoursCastShelfCatLine =>
      'Bats a case as it comes in, so that one slides faster.';

  @override
  String get afterHoursCastBluCase => 'Blu-ray Case';

  @override
  String get afterHoursCastBluCaseLine =>
      'A title from your library. The overhang gets trimmed off.';

  @override
  String get afterHoursCastSteelbook => 'Steelbook';

  @override
  String get afterHoursCastSteelbookLine =>
      'Every tenth case. Slides much faster.';

  @override
  String get afterHoursCastPerfect => 'Perfect Drop';

  @override
  String get afterHoursCastPerfectLine =>
      'Land it dead on and the stack grows a little wider.';

  @override
  String get afterHoursCastBoxSet => 'Box Set';

  @override
  String get afterHoursCastBoxSetLine =>
      'Three perfect drops in a row grow it a lot wider.';

  @override
  String get afterHoursCastDeadPixel => 'Dead Pixel';

  @override
  String get afterHoursCastDeadPixelLine =>
      'Falls from cleared blocks. Catching it shrinks the scrubber.';

  @override
  String get afterHoursCastMacroblock => 'Macroblock';

  @override
  String get afterHoursCastMacroblockLine => 'One hit clears it.';

  @override
  String get afterHoursCastKeyframe => 'Keyframe';

  @override
  String get afterHoursCastKeyframeLine =>
      'Takes three hits and drops a powerup.';

  @override
  String get afterHoursCastHdrLine =>
      'A scrubber twice as wide for eight seconds.';

  @override
  String get afterHoursCastBufferNet => 'Buffer';

  @override
  String get afterHoursCastBufferNetLine =>
      'A net under the scrubber that saves one miss.';

  @override
  String get afterHoursBufferRunCardTouch =>
      'Tap to jump, again mid-air to flip sides. Swipe toward your side to slide.';

  @override
  String get afterHoursPixelPurgeCardRemote =>
      'Left and Right slide the scrubber.';

  @override
  String get remoteMediaNotificationTitle => 'Remote playback notification';

  @override
  String get remoteMediaNotificationSubtitle =>
      'Show system media controls when watching on another device';

  @override
  String get remoteActivityWatching => 'Watching on Moonfin';

  @override
  String get remoteActivityListening => 'Listening on Moonfin';

  @override
  String get clickpadSeeking => 'Allow Clickpad Seeking';

  @override
  String get clickpadSeekingDescription =>
      'When Left, Right and touchpad swipes can seek. Otherwise the first one brings up the controls.';

  @override
  String get clickpadSeekingControlsVisible => 'When controls are showing';

  @override
  String get clickpadSeekingPausedOnly => 'Only while paused';

  @override
  String get topNavbarStyle => 'Top Bar Style';

  @override
  String get topNavbarStyleClassic => 'Classic';

  @override
  String get topNavbarStyleTabline => 'Tabline';

  @override
  String get topNavbarStyleAtlas => 'Atlas';

  @override
  String get topNavbarStyleClassicHint => 'The standard bar';

  @override
  String get topNavbarStyleTablineHint =>
      'Text tabs with an underline, no pill';

  @override
  String get topNavbarStyleAtlasHint =>
      'Tabs open a panel with shortcuts and artwork';

  @override
  String get sidebarStyle => 'Sidebar Style';

  @override
  String get sidebarStyleClassic => 'Classic';

  @override
  String get sidebarStyleReel => 'Reel';

  @override
  String get sidebarStyleMosaic => 'Mosaic';

  @override
  String get sidebarStyleClassicHint => 'The standard sidebar';

  @override
  String get sidebarStyleReelHint =>
      'A wheel that turns through the destinations';

  @override
  String get sidebarStyleMosaicHint => 'A panel of tiles with library artwork';

  @override
  String navContinueIn(String section) {
    return 'Continue in $section';
  }

  @override
  String navFeatured(String title) {
    return 'Featured: $title';
  }

  @override
  String get navOpenMenu => 'Open menu';

  @override
  String get navReelSwipeHint => 'Swipe to turn it, tap the middle to go';

  @override
  String siloSectionBecauseYouEnjoy(String genres) {
    return 'Because you enjoy $genres';
  }

  @override
  String get siloSectionBecauseYouWatched => 'Because You Watched';

  @override
  String siloSectionBecauseYouWatchedTitle(String title) {
    return 'Because You Watched $title';
  }

  @override
  String get siloSectionForYou => 'For You';

  @override
  String get siloSectionHiddenGems => 'Hidden Gems';

  @override
  String get siloSectionHighlyRatedInLibrary => 'Highly Rated in Your Library';

  @override
  String get siloSectionNextInYourSeries => 'Next in Your Series';

  @override
  String get siloSectionPickedFromYourHistory => 'Picked from your history';

  @override
  String get siloSectionPopularOnServer => 'Popular on This Server';

  @override
  String get siloSectionProfilesLikeYouEnjoyed => 'Profiles Like You Enjoyed';

  @override
  String get siloSectionRandomPicks => 'Random Picks';

  @override
  String get siloSectionRecentlyAddedAudiobooks => 'Recently Added Audiobooks';

  @override
  String get siloSectionRecentlyAddedEbooks => 'Recently Added Ebooks';

  @override
  String siloSectionRecentlyAddedIn(String library) {
    return 'Recently Added in $library';
  }

  @override
  String get siloSectionRecentlyAddedManga => 'Recently Added Manga';

  @override
  String get siloSectionRecentlyAddedMovies => 'Recently Added Movies';

  @override
  String get siloSectionRecentlyAddedTv => 'Recently Added TV';

  @override
  String get siloSectionRecentlyReleasedAudiobooks =>
      'Recently Released Audiobooks';

  @override
  String get siloSectionRecentlyReleasedEbooks => 'Recently Released Ebooks';

  @override
  String siloSectionRecentlyReleasedEpisodesIn(String library) {
    return 'Recently Released Episodes in $library';
  }

  @override
  String siloSectionRecentlyReleasedIn(String library) {
    return 'Recently Released in $library';
  }

  @override
  String get siloSectionRecentlyReleasedManga => 'Recently Released Manga';

  @override
  String get siloSectionRecentlyReleasedMovies => 'Recently Released Movies';

  @override
  String get siloSectionRecommendedForYou => 'Recommended for You';

  @override
  String get siloSectionReturningShows => 'Returning Shows';

  @override
  String get siloSectionSeasonalChristmasClassics => 'Christmas Classics';

  @override
  String get siloSectionSeasonalChristmasComedies => 'Christmas Comedies';

  @override
  String get siloSectionSeasonalChristmasFamily => 'Family Christmas';

  @override
  String get siloSectionSeasonalChristmasFavorites => 'Christmas Favorites';

  @override
  String get siloSectionSeasonalChristmasHallmark => 'Hallmark Christmas';

  @override
  String get siloSectionSeasonalChristmasRomcoms => 'Christmas Rom-Coms';

  @override
  String get siloSectionSeasonalEasterFaith => 'Easter Stories';

  @override
  String get siloSectionSeasonalEasterFamily => 'Easter Movies';

  @override
  String get siloSectionSeasonalFamilyMovieNightFavorites => 'Family Favorites';

  @override
  String get siloSectionSeasonalFamilyMovieNight => 'Family Movie Night';

  @override
  String get siloSectionSeasonalHalloweenAnimated => 'Animated Halloween';

  @override
  String get siloSectionSeasonalHalloweenFamily => 'Family Halloween';

  @override
  String get siloSectionSeasonalHalloweenFavorites => 'Halloween Favorites';

  @override
  String get siloSectionSeasonalHalloweenHorror => 'Halloween Horror';

  @override
  String get siloSectionSeasonalHalloweenTv => 'Halloween TV';

  @override
  String get siloSectionSeasonalNewYearFavorites => 'New Year\'s Movies';

  @override
  String get siloSectionSeasonalSaturdayMorningCartoons =>
      'Saturday Morning Cartoons';

  @override
  String get siloSectionSeasonalSaturdayMorningModern =>
      'Saturday Morning Favorites';

  @override
  String get siloSectionSeasonalSaturdayMorningNineties =>
      '90s Saturday Mornings';

  @override
  String get siloSectionSeasonalStPatricksIrishFilm => 'Irish Film';

  @override
  String get siloSectionSeasonalStPatricksIrishTv => 'Irish TV';

  @override
  String get siloSectionSeasonalSummerBlockbusters => 'Summer Blockbusters';

  @override
  String get siloSectionSeasonalSummerClassicSummer => 'Classic Summer Movies';

  @override
  String get siloSectionSeasonalSummerNostalgia => 'Summer Nostalgia';

  @override
  String get siloSectionSeasonalThanksgivingFavorites => 'Thanksgiving Movies';

  @override
  String get siloSectionSeasonalThanksgivingFeelGood => 'Feel-Good Favorites';

  @override
  String get siloSectionSeasonalValentinesFavorites => 'Valentine\'s Favorites';

  @override
  String get siloSectionSeasonalValentinesLoveStories => 'Classic Love Stories';

  @override
  String get siloSectionSeasonalValentinesRomanticDramas => 'Romantic Dramas';

  @override
  String get siloSectionSeasonalValentinesRomcoms => 'Valentine\'s Rom-Coms';

  @override
  String get siloSectionSeasonalPicks => 'Seasonal Picks';

  @override
  String siloSectionTopGenre(String genre) {
    return 'Top $genre';
  }

  @override
  String get siloSectionTopPicksToday => 'Top Picks Today';

  @override
  String get siloSectionTopRated => 'Top Rated';

  @override
  String get siloSectionTopRatedMovies => 'Top Rated Movies';

  @override
  String get siloSectionTopRatedTv => 'Top Rated TV';

  @override
  String get siloSectionTrendingOnServer => 'Trending on Server';

  @override
  String get siloSectionTrendingThisWeek => 'Trending This Week';

  @override
  String get recordingsScopeMine => 'Mine';

  @override
  String get recordingsScopeEveryone => 'Everyone';

  @override
  String get myRecordings => 'My Recordings';

  @override
  String get myRecordingsEmpty => 'Recordings you schedule will show up here.';

  @override
  String get addToMyRecordings => 'Add to My Recordings';

  @override
  String get addedToMyRecordings => 'Added to My Recordings';

  @override
  String get addSeriesToMyRecordings => 'Add Series to My Recordings';

  @override
  String ownerRecordingOne(String name) {
    return '$name is recording this';
  }

  @override
  String ownerRecordingTwo(String first, String second) {
    return '$first and $second are recording this';
  }

  @override
  String ownerRecordingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count other users are recording this',
    );
    return '$_temp0';
  }

  @override
  String ownerWaitingOne(String name) {
    return '$name is also waiting for this';
  }

  @override
  String ownerWaitingTwo(String first, String second) {
    return '$first and $second are also waiting for this';
  }

  @override
  String ownerWaitingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count other users are also waiting for this',
    );
    return '$_temp0';
  }

  @override
  String sharedCancelOne(String name) {
    return '$name also has this in My Recordings. Cancelling stops it for everyone.';
  }

  @override
  String sharedCancelTwo(String first, String second) {
    return '$first and $second also have this in My Recordings. Cancelling stops it for everyone.';
  }

  @override
  String sharedCancelMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count other users also have this in My Recordings. Cancelling stops it for everyone.',
    );
    return '$_temp0';
  }

  @override
  String sharedDeleteOne(String name) {
    return '$name also has this in My Recordings. Deleting removes it for everyone.';
  }

  @override
  String sharedDeleteTwo(String first, String second) {
    return '$first and $second also have this in My Recordings. Deleting removes it for everyone.';
  }

  @override
  String sharedDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count other users also have this in My Recordings. Deleting removes it for everyone.',
    );
    return '$_temp0';
  }

  @override
  String get sharedKeep => 'Keep';

  @override
  String get sharedCancelForEveryone => 'Cancel for Everyone';

  @override
  String get sharedDeleteForEveryone => 'Delete for Everyone';

  @override
  String get sharedSeriesChange =>
      'Other users also record this series. Changes apply to everyone.';

  @override
  String get sharedKeepAsIs => 'Keep As Is';

  @override
  String get sharedChangeForEveryone => 'Change for Everyone';

  @override
  String get showOriginalTitle => 'Show Original Title';

  @override
  String get showOriginalTitleDetailsDescription =>
      'Display the original title on detail pages when it differs from the localized title';

  @override
  String get showOriginalTitleLibraryDescription =>
      'Display the original title on library items when it differs from the localized title';

  @override
  String get originalTitleModeOff => 'Off';

  @override
  String get originalTitleModeReplace => 'Show Original Title';

  @override
  String get originalTitleModeSubtitle => 'Show as Sub-Title';

  @override
  String get originalTitleModeParentheses => 'Show in Parentheses';

  @override
  String get readerLayoutSingle => 'Single';

  @override
  String get readerLayoutTwoPage => 'Two-page';

  @override
  String get readerLayoutVertical => 'Vertical';

  @override
  String get readerRightToLeft => 'Right to left (manga)';

  @override
  String get readerLeftToRight => 'Left to right';

  @override
  String get readerThumbnails => 'Thumbnails';

  @override
  String get readerHighlight => 'Highlight';

  @override
  String get readerHighlightSaved => 'Highlight saved';

  @override
  String get readerTextSelected => 'Text selected';

  @override
  String get readerSearchInDocument => 'Search in document';

  @override
  String get readerContents => 'Contents';

  @override
  String get readerHighlights => 'Highlights';

  @override
  String get readerNoHighlights => 'No highlights yet';

  @override
  String get readerSettings => 'Reading settings';

  @override
  String get readerThemeOriginal => 'Original';

  @override
  String get readerThemePaper => 'Paper';

  @override
  String get readerThemeQuiet => 'Quiet';

  @override
  String get readerThemeCalm => 'Calm';

  @override
  String get readerThemeNight => 'Night';

  @override
  String get readerFontSystem => 'System';

  @override
  String get readerFontSerif => 'Serif';

  @override
  String get readerFontSans => 'Sans';

  @override
  String get readerFontMono => 'Mono';

  @override
  String get readerJustify => 'Justify';

  @override
  String get readerBold => 'Bold';

  @override
  String get readerScroll => 'Scroll';

  @override
  String get readerInvertColors => 'Invert colors';

  @override
  String get readerMarkRead => 'Mark read';

  @override
  String get readerReload => 'Reload';

  @override
  String get readerFontBook => 'Book';

  @override
  String get readerLinkFailed => 'Couldn\'t open this link';

  @override
  String get readerFitPage => 'Fit page';

  @override
  String get readerFitWidth => 'Fit width';

  @override
  String get readerFitHeight => 'Fit height';

  @override
  String get readerZoom => 'Zoom';

  @override
  String get readerReadNextIssue => 'Read next issue';

  @override
  String get readerPdfWrongPassword => 'That password doesn\'t open this PDF';

  @override
  String get shufflePickBadge => 'HELP ME PICK';

  @override
  String shufflePickProgress(int current, int total) {
    return 'Question $current of $total';
  }

  @override
  String shufflePickProgressShort(int current, int total) {
    return '$current of $total';
  }

  @override
  String get shufflePickYourAnswers => 'YOUR ANSWERS';

  @override
  String get shufflePickChange => 'Change';

  @override
  String shufflePickQuestionCaption(int number) {
    return 'QUESTION $number';
  }

  @override
  String get shufflePickTypeTitle => 'Movie or a show?';

  @override
  String get shufflePickTypeSub => 'Pick one, or let it be either.';

  @override
  String get shufflePickMovie => 'A movie';

  @override
  String get shufflePickShow => 'A show';

  @override
  String get shufflePickEither => 'Either';

  @override
  String get shufflePickAnythingGoes => 'Anything goes';

  @override
  String get shufflePickMovieOrShow => 'Movie or show';

  @override
  String shufflePickMovieCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString movies',
      one: '1 movie',
    );
    return '$_temp0';
  }

  @override
  String shufflePickShowCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString shows',
      one: '1 show',
    );
    return '$_temp0';
  }

  @override
  String shufflePickTitleCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString titles',
      one: '1 title',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickLibraryTitle => 'Which library?';

  @override
  String get shufflePickLibrarySubMovies =>
      'Only libraries with movies are listed.';

  @override
  String get shufflePickLibrarySubShows =>
      'Only libraries with shows are listed.';

  @override
  String get shufflePickLibrarySubBoth =>
      'Only libraries with movies or shows are listed.';

  @override
  String get shufflePickAllLibraries => 'All libraries';

  @override
  String get shufflePickGenreTitle => 'Any genre in mind?';

  @override
  String get shufflePickGenreSub => 'Pick one, or leave it open.';

  @override
  String get shufflePickAnyGenre => 'Any genre';

  @override
  String get shufflePickTimeTitle => 'How much time do you have?';

  @override
  String get shufflePickTimeSub => 'We\'ll only pick movies that fit.';

  @override
  String get shufflePickTimeShort => 'Under 90 minutes';

  @override
  String get shufflePickTimeShortHint => 'Something quick';

  @override
  String get shufflePickTimeNormal => 'About 2 hours';

  @override
  String get shufflePickTimeNormalHint => 'A normal movie night';

  @override
  String get shufflePickTimeLong => 'An epic';

  @override
  String get shufflePickTimeLongHint => 'Long ones welcome';

  @override
  String get shufflePickDoesntMatter => 'Doesn\'t matter';

  @override
  String get shufflePickAnyLength => 'Any length';

  @override
  String get shufflePickSeenTitle => 'Seen it before?';

  @override
  String get shufflePickSeenSub =>
      'Stick to new ones, or go back to an old favorite.';

  @override
  String get shufflePickSomethingNew => 'Something new';

  @override
  String get shufflePickSomethingNewHint => 'Haven\'t watched it';

  @override
  String get shufflePickRewatch => 'A rewatch';

  @override
  String get shufflePickRewatchHint => 'An old favorite';

  @override
  String get shufflePickSeenOrNot => 'Seen or not';

  @override
  String get shufflePickProgressTitle => 'Something new or keep watching?';

  @override
  String get shufflePickProgressSub => 'Start a new show or pick one back up.';

  @override
  String get shufflePickStartNew => 'Start something new';

  @override
  String get shufflePickStartNewHint => 'Shows you haven\'t started';

  @override
  String get shufflePickKeepWatching => 'Keep watching';

  @override
  String get shufflePickKeepWatchingHint => 'Pick up where you left off';

  @override
  String get shufflePickNewOrStarted => 'New or started';

  @override
  String get shufflePickSurprise => 'Surprise me';

  @override
  String get shufflePickPicked => 'PICKED FOR YOU';

  @override
  String get shufflePickClosest => 'CLOSEST MATCH';

  @override
  String shufflePickRelaxed(int count, String answers) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Nothing matched every answer, so this pick ignores your $answers answers.',
      one:
          'Nothing matched every answer, so this pick ignores your $answers answer.',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickRelaxSeen => 'seen it';

  @override
  String get shufflePickRelaxProgress => 'new or started';

  @override
  String get shufflePickRelaxTime => 'time';

  @override
  String get shufflePickRelaxGenre => 'genre';

  @override
  String get shufflePickRelaxLibrary => 'library';

  @override
  String shufflePickAnd(String first, String second) {
    return '$first and $second';
  }

  @override
  String get shufflePickMoreInfo => 'More info';

  @override
  String get shufflePickNotThisOne => 'Not this one';

  @override
  String get shufflePickShuffleAgain => 'Shuffle again';

  @override
  String get shufflePickStartOver => 'Start over';

  @override
  String shufflePickCount(int current, int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'Pick $current of $totalString matches',
      one: 'Pick $current of 1 match',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickAlsoFits => 'ALSO FITS';

  @override
  String get shufflePickInProgress => 'In progress';

  @override
  String get shufflePickNothing => 'Nothing to pick from';

  @override
  String get shufflePickLoadFailed => 'Couldn\'t load from the server.';

  @override
  String get subtitleSyncTitle => 'Sync to audio';

  @override
  String get subtitleSyncAction => 'Sync';

  @override
  String get subtitleSyncReset => 'Reset timing';

  @override
  String get subtitleSyncOriginalTiming => 'Original timing';

  @override
  String get subtitleSyncHint =>
      'The server listens to the audio and moves the subtitles to match. On a long video this can take a few minutes.';

  @override
  String get subtitleSyncQueued => 'Waiting for the server';

  @override
  String get subtitleSyncAnalyzing => 'Listening to the audio';

  @override
  String get subtitleSyncMatching => 'Matching the subtitles';

  @override
  String get subtitleSyncAlreadySynced =>
      'The subtitles already match the audio.';

  @override
  String get subtitleSyncNoMatch =>
      'These subtitles don\'t match the audio. They\'re probably for another release.';

  @override
  String get subtitleSyncNoAudio =>
      'The server can\'t read this video\'s audio.';

  @override
  String get subtitleSyncUnavailable =>
      'The server can\'t sync subtitles right now. Try again later.';

  @override
  String get subtitleSyncChanged =>
      'The subtitles changed while they were being synced. Try again.';

  @override
  String get subtitleSyncFailed => 'The subtitles couldn\'t be synced.';

  @override
  String get subtitleSyncResetDone => 'Original timing restored.';

  @override
  String get subtitleSyncError =>
      'Couldn\'t reach the server\'s subtitle sync.';

  @override
  String get subtitleSyncForbidden => 'This account can\'t sync subtitles.';

  @override
  String subtitleSyncSynced(String offset) {
    return 'Synced ($offset)';
  }

  @override
  String get subtitleSyncStillRunning =>
      'The server is still syncing. The new timing shows the next time the subtitles load.';

  @override
  String get favoriteMoviesRow => 'Favorite Movies';

  @override
  String get favoriteSeriesRow => 'Favorite Series';

  @override
  String get favoriteEpisodesRow => 'Favorite Episodes';

  @override
  String get favoritePeopleRow => 'Favorite People';

  @override
  String get favoriteArtistsRow => 'Favorite Artists';

  @override
  String get favoriteMusicVideosRow => 'Favorite Music Videos';

  @override
  String get favoriteAlbumsRow => 'Favorite Albums';

  @override
  String get favoriteSongsRow => 'Favorite Songs';

  @override
  String get imdbListsTitle => 'IMDb Lists';

  @override
  String get imdbListsSubtitle => 'Sort the IMDb chart rows.';

  @override
  String get tmdbListsTitle => 'TMDB Lists';

  @override
  String get tmdbListsSubtitle => 'Sort the TMDB chart rows.';

  @override
  String get tmdbListsNeedsKey =>
      'TMDB API key must be configured in Moonbase settings to use this feature.';

  @override
  String get seerrRowsTitle => 'Seerr Rows';

  @override
  String get seerrRowsSubtitle => 'Configure Seerr Discovery Rows.';

  @override
  String get customRowsTitle => 'Custom Rows';

  @override
  String get customRowsSubtitle =>
      'ADVANCED: Configure customized home rows from a variety of sources.';

  @override
  String get mediaTypeBadgesTitle => 'Media type badges';

  @override
  String get mediaTypeBadgesSubtitle =>
      'Show MOVIE / SERIES labels on external home-row cards';

  @override
  String get refreshCustomRowsTitle => 'Refresh Custom Rows';

  @override
  String get refreshCustomRowsSubtitle =>
      'Force a full update of the custom row caches.';

  @override
  String get refreshCustomRowsProgressTitle => 'Refreshing Custom Rows';

  @override
  String get refreshCustomRowsProgressBody =>
      'Refreshing your custom rows and updating their caches...';

  @override
  String get refreshCustomRowsDone => 'Refreshed your custom rows.';

  @override
  String refreshCustomRowsFailed(String detail) {
    return 'Failed to refresh custom rows: $detail';
  }

  @override
  String get rewatchRowTitle => 'Rewatch';

  @override
  String get displayRewatchRow => 'Display Rewatch Row';

  @override
  String get displayRewatchRowSubtitle => 'Show Rewatch row in Home Sections';

  @override
  String get rewatchSortDescription =>
      'Choose sorting method for completed items';

  @override
  String get rewatchSortRecentlyWatched => 'Recently Watched';

  @override
  String get rewatchSortRandom => 'Random';

  @override
  String get rewatchIncludeMovies => 'Include Movies';

  @override
  String get rewatchIncludeMoviesSubtitle =>
      'Show watched movies in the rewatch row';

  @override
  String get rewatchIncludeShows => 'Include Shows';

  @override
  String get rewatchIncludeShowsSubtitle =>
      'Show watched TV shows in the rewatch row';

  @override
  String get rewatchIncludeCollections => 'Include Collections';

  @override
  String get rewatchIncludeCollectionsSubtitle =>
      'Show watched collections in the rewatch row';

  @override
  String get homeRowKindCollections => 'Collections row';

  @override
  String homeRowKindCollectionsFrom(String server) {
    return 'Collections row from $server';
  }

  @override
  String get homeRowKindGenres => 'Genres row';

  @override
  String get homeRowKindPlaylists => 'Playlists row';

  @override
  String get homeRowKindAudio => 'Audio row';

  @override
  String get stillWatchingPromptDescription =>
      'Prompt to Continue Watching after X consecutive episodes.';

  @override
  String get audioRedetectTitle => 'Re-detect & apply recommended';

  @override
  String get audioRedetectSubtitle =>
      'Re-run audio detection and reset to the recommended settings.';
}

/// The translations for English, as used in the United Kingdom (`en_GB`).
class AppLocalizationsEnGb extends AppLocalizationsEn {
  AppLocalizationsEnGb() : super('en_GB');

  @override
  String get appTitle => 'Moonfin';

  @override
  String get animeMarkerFiller => 'Filler';

  @override
  String get animeMarkerMixed => 'Mixed';

  @override
  String get animeMarkerAnimeCanon => 'Anime Canon';

  @override
  String get animeMarkerMangaCanon => 'Manga Canon';

  @override
  String get animeMarkerSubbed => 'Subbed';

  @override
  String get animeMarkerDubbed => 'Dubbed';

  @override
  String get animeMarkerSubbedAndDubbed => 'Subbed/Dubbed';

  @override
  String get animeMarkerSubbedShort => 'Sub';

  @override
  String get animeMarkerDubbedShort => 'Dub';

  @override
  String get animeMarkerSubbedAndDubbedShort => 'Sub/Dub';

  @override
  String get animeMarkerPending => 'Pending';

  @override
  String get animeMarkerRecap => 'Recap';

  @override
  String get interfaceLanguage => 'Interface Language';

  @override
  String get systemLanguageDefault => 'System Default';

  @override
  String get signIn => 'Sign In';

  @override
  String get signingIn => 'Signing in...';

  @override
  String get empty => 'Empty';

  @override
  String connectingToServer(String serverName) {
    return 'Connecting to $serverName';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'Password';

  @override
  String get username => 'Username';

  @override
  String get email => 'Email';

  @override
  String get quickConnectInstruction =>
      'Enter this code on your server\'s web dashboard:';

  @override
  String get quickConnectScanHint =>
      'Or scan this with a phone that\'s signed in to your server';

  @override
  String get quickConnectTapOrScanHint =>
      'Tap to approve in your browser, or scan this with another device';

  @override
  String get waitingForAuthorization => 'Waiting for authorisation…';

  @override
  String get back => 'Back';

  @override
  String get serverUnavailable => 'Server is unavailable';

  @override
  String get loginFailed => 'Login failed';

  @override
  String quickConnectUnavailable(String detail) {
    return 'Quick Connect unavailable: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'Quick Connect unavailable ($status): $detail';
  }

  @override
  String get whosWatching => 'Who\'s watching?';

  @override
  String get accountActive => 'Active';

  @override
  String get avatarPickerPeople => 'People';

  @override
  String get avatarPickerNow => 'Now';

  @override
  String get addUser => 'Add User';

  @override
  String get selectServer => 'Select Server';

  @override
  String appVersionFooter(String version) {
    return 'Moonfin version $version';
  }

  @override
  String get savedServers => 'Saved Servers';

  @override
  String get discoveredServers => 'Discovered Servers';

  @override
  String get noneFound => 'None found';

  @override
  String get unableToConnectToServer => 'Unable to connect to server';

  @override
  String get addServer => 'Add Server';

  @override
  String get embyConnect => 'Emby Connect';

  @override
  String get removeServer => 'Remove Server';

  @override
  String removeServerConfirmation(String serverName) {
    return 'Remove \"$serverName\" from your servers?';
  }

  @override
  String get cancel => 'Cancel';

  @override
  String get remove => 'Remove';

  @override
  String get connectToServer => 'Connect to Server';

  @override
  String get serverAddress => 'Server Address';

  @override
  String get serverAddressHint => 'https://your-server.example.com';

  @override
  String get connect => 'Connect';

  @override
  String get secureStorageUnavailable => 'Secure Storage Unavailable';

  @override
  String get secureStorageUnavailableMessage =>
      'Moonfin could not access your system keyring. Login can continue, but secure token storage may be unavailable until the keyring is unlocked.';

  @override
  String get ok => 'OK';

  @override
  String get settingsAppearanceTheme => 'App Theme';

  @override
  String get detailScreenStyle => 'Details Screen Style';

  @override
  String get detailScreenStyleSubtitle =>
      'How a movie or show looks when you open it.';

  @override
  String get detailScreenStyleMoonfin => 'Classic';

  @override
  String get detailScreenStyleModern => 'Modern';

  @override
  String get detailScreenStyleSpotlight => 'Spotlight';

  @override
  String get spotlightMoreActions => 'More Actions';

  @override
  String get spotlightCastCrewStudios => 'Cast, Crew, and Studios';

  @override
  String get spotlightChaptersExtras => 'Chapters and Extras';

  @override
  String get spotlightSimilarRecommendations => 'Similar and Recommendations';

  @override
  String get spotlightSeasonsEpisodes => 'Seasons and Episodes';

  @override
  String get spotlightMoreEpisodes => 'More Episodes';

  @override
  String get spotlightFilmography => 'Filmography';

  @override
  String get spotlightCollectionsCard => 'Collections';

  @override
  String get spotlightPlaylistOrder => 'Playlist Order';

  @override
  String get spotlightMoviesAndShows => 'Movies & Shows';

  @override
  String get spotlightSimilarSeerr => 'Similar (Seerr)';

  @override
  String get spotlightRecommendationsSeerr => 'Recommendations (Seerr)';

  @override
  String spotlightPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count people',
      one: '1 person',
    );
    return '$_temp0';
  }

  @override
  String spotlightFactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count facts',
      one: '1 fact',
    );
    return '$_temp0';
  }

  @override
  String spotlightTagsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tags',
      one: '1 tag',
    );
    return '$_temp0';
  }

  @override
  String spotlightStudiosCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count studios',
      one: '1 studio',
    );
    return '$_temp0';
  }

  @override
  String spotlightChaptersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count chapters',
      one: '1 chapter',
    );
    return '$_temp0';
  }

  @override
  String spotlightExtrasCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count extras',
      one: '1 extra',
    );
    return '$_temp0';
  }

  @override
  String spotlightSeasonsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count seasons',
      one: '1 season',
    );
    return '$_temp0';
  }

  @override
  String spotlightEpisodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count episodes',
      one: '1 episode',
    );
    return '$_temp0';
  }

  @override
  String spotlightMoviesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count movies',
      one: '1 movie',
    );
    return '$_temp0';
  }

  @override
  String spotlightShowsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count shows',
      one: '1 show',
    );
    return '$_temp0';
  }

  @override
  String spotlightTracksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tracks',
      one: '1 track',
    );
    return '$_temp0';
  }

  @override
  String spotlightItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String spotlightAlbumsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count albums',
      one: '1 album',
    );
    return '$_temp0';
  }

  @override
  String spotlightCollectionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count collections',
      one: '1 collection',
    );
    return '$_temp0';
  }

  @override
  String spotlightTitlesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count titles',
      one: '1 title',
    );
    return '$_temp0';
  }

  @override
  String get detailScreenStyleNouveau => 'Nouveau';

  @override
  String get detailScreenStyleMinimalist => 'Minimalist';

  @override
  String get detailScreenStylePremiere => 'Premiere';

  @override
  String get expandedTabs => 'Expanded Tabs';

  @override
  String get expandedTabsSubtitle =>
      'Automatically show tab content while browsing tabs. Turn off to open and close each tab manually.';

  @override
  String get showTechnicalDetails => 'Show Technical Details?';

  @override
  String get showTechnicalDetailsSubtitle =>
      'Show codec, resolution, and stream information in banner summary';

  @override
  String get recommendationSystem => 'Recommendation System';

  @override
  String get recommendationSystemSubtitle =>
      'Use the Moonfin Recommends local-library algorithm, Server Recommends from your media server, or the online TMDb\'s Similarity Metrics. Note: Online recommendations require Seerr integration.';

  @override
  String get recommendationSystemMoonfin => 'Moonfin Recommends';

  @override
  String get recommendationSystemJellyfin => 'Server Recommends';

  @override
  String get recommendationSystemTmdb => 'TMDb Similarity';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'Apply Parental Rating Cap?';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'Limit Moonfin Recommends suggestions by parental rating of target media';

  @override
  String get interfaceStyle => 'Interface Style';

  @override
  String get interfaceStyleSubtitle =>
      'Automatic matches your device. Choose Apple or Material to force a look.';

  @override
  String get appIconClassic => 'Classic';

  @override
  String get appIconAurora => 'Aurora';

  @override
  String get interfaceStyleAutomatic => 'Automatic';

  @override
  String get interfaceStyleApple => 'Apple';

  @override
  String get interfaceStyleMaterial => 'Material';

  @override
  String get interfaceLayout => 'Interface Layout';

  @override
  String get interfaceLayoutSubtitle =>
      'Override the detected layout when this device is read wrong. Restart Moonfin for changes to take effect.';

  @override
  String get interfaceLayoutAutomatic => 'Automatic';

  @override
  String get interfaceLayoutTv => 'TV';

  @override
  String get interfaceLayoutDesktop => 'Desktop';

  @override
  String get interfaceLayoutPhone => 'Phone';

  @override
  String get glassQuality => 'Glass Quality';

  @override
  String get oledMode => 'OLED Mode';

  @override
  String get oledModeSubtitle =>
      'Deepen blacks and enrich artwork. Best on OLED displays.';

  @override
  String get oledModeSubtle => 'Subtle';

  @override
  String get oledModeVivid => 'Vivid';

  @override
  String get glassQualitySubtitle =>
      'Auto picks the best glass effect for this device. Full forces real blur; Reduced uses a lightweight glass that saves GPU power.';

  @override
  String get glassQualityAuto => 'Auto';

  @override
  String get glassQualityFull => 'Full';

  @override
  String get glassQualityReduced => 'Reduced';

  @override
  String get performanceMode => 'Performance';

  @override
  String get performanceModeSubtitle =>
      'Auto measures this device and holds back on the ones short on memory, which keeps fewer images in memory and leaves trailers as still images. Takes full effect on the next launch.';

  @override
  String get performanceModeAuto => 'Auto';

  @override
  String get performanceModeStandard => 'Standard';

  @override
  String get performanceModeReduced => 'Reduced';

  @override
  String get rendererModeAuto => 'Auto';

  @override
  String get trailerPreviewHeldBack =>
      'Off because Performance is set to Reduced for this device';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'Apply a fully custom theme and switch between an Apple or Material inspired user interface.';

  @override
  String get customThemeTitle => 'Custom Theme';

  @override
  String get customThemeSubtitle =>
      'Custom themes alter visual elements across Moonfin. Choose one of these options to suit your style.';

  @override
  String get keyboardStyleClassic => 'Classic';

  @override
  String get keyboardStyleGlass => 'Glass';

  @override
  String get controller => 'Controller';

  @override
  String get gamepadNavigation => 'Gamepad navigation';

  @override
  String get gamepadNavigationDescription =>
      'Let a connected game controller move focus and select items';

  @override
  String get themeMoonfin => 'Moonfin';

  @override
  String get themeMoonfinSubtitle => 'The original clean Moonfin default.';

  @override
  String get themeNeonPulse => 'Neon Pulse';

  @override
  String get themeNeonPulseSubtitle =>
      'Synthwave styling with magenta glow, cyan text, and stronger chrome contrast';

  @override
  String get themeGlass => 'Glass';

  @override
  String get themeGlassSubtitle =>
      'Liquid-glass styling with a drifting gradient backdrop, frosted surfaces, and Apple-blue accent';

  @override
  String get theme8BitHero => '8-bit Hero';

  @override
  String get theme8BitHeroSubtitle =>
      'Retro pixel-art styling with a chunky palette, blocky borders, hard drop-shadows, and a pixel font';

  @override
  String get embyConnectSignInSubtitle =>
      'Sign in with your Emby Connect account';

  @override
  String get emailOrUsername => 'Email or Username';

  @override
  String get selectAServer => 'Select a Server';

  @override
  String get tryAgain => 'Try Again';

  @override
  String get noLinkedServers =>
      'No servers linked to this Emby Connect account';

  @override
  String get invalidEmbyConnectCredentials =>
      'Invalid Emby Connect credentials';

  @override
  String get invalidEmbyConnectLogin =>
      'Invalid Emby Connect username or password';

  @override
  String get embyConnectExchangeNotSupported =>
      'Server does not support Emby Connect exchange';

  @override
  String get embyConnectNetworkError =>
      'Network error while contacting Emby Connect or the selected server';

  @override
  String get loadingLinkedServers => 'Loading linked servers…';

  @override
  String get connectingToServerEllipsis => 'Connecting to server…';

  @override
  String get noReachableAddress => 'No reachable address provided';

  @override
  String get invalidServerExchangeResponse =>
      'Invalid response from server exchange endpoint';

  @override
  String unableToConnectTo(String target) {
    return 'Unable to connect to $target';
  }

  @override
  String get exitApp => 'Exit Moonfin?';

  @override
  String get exitAppConfirmation => 'Are you sure you want to exit?';

  @override
  String get exit => 'Exit';

  @override
  String get gameMenu => 'Menu';

  @override
  String get gamePaused => 'Paused';

  @override
  String get gameSaveState => 'Save state';

  @override
  String get games => 'Games';

  @override
  String get gameLoadState => 'Load state';

  @override
  String get gameFastForward => 'Fast-forward';

  @override
  String get gameEmulatorSettings => 'Emulator settings';

  @override
  String get gameNoCoreOptions => 'This core has no adjustable options.';

  @override
  String get gameHoldToOpenMenu => 'Hold to open menu';

  @override
  String get gamePlaybackUnsupported =>
      'Game playback is not supported on this device yet.';

  @override
  String get noHomeRowsLoaded => 'No home rows could be loaded';

  @override
  String get noHomeRowsHint =>
      'Try refreshing or reducing active home sections.';

  @override
  String get retryHomeRows => 'Retry Home Rows';

  @override
  String get guide => 'Guide';

  @override
  String get recordings => 'Recordings';

  @override
  String get schedule => 'Schedule';

  @override
  String get series => 'Series';

  @override
  String get noItemsFound => 'No items found';

  @override
  String get home => 'Home';

  @override
  String get browseAll => 'Browse All';

  @override
  String get genres => 'Genres';

  @override
  String get collectionPlaceholder => 'Collection items will appear here';

  @override
  String get browseByLetter => 'Browse by Letter';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'Alphabetical browse will appear here';

  @override
  String get suggestions => 'Suggestions';

  @override
  String get suggestionsPlaceholder => 'Suggested items will appear here';

  @override
  String get failedToLoadLibraries => 'Failed to load libraries';

  @override
  String get noLibrariesFound => 'No libraries found';

  @override
  String get library => 'Library';

  @override
  String get displaySettings => 'Display Settings';

  @override
  String get allGenres => 'All Genres';

  @override
  String get noGenresFound => 'No genres found';

  @override
  String failedToLoadFolderError(String error) {
    return 'Failed to load folder: $error';
  }

  @override
  String get thisFolderIsEmpty => 'This folder is empty';

  @override
  String itemCountLabel(int count) {
    return '$count items';
  }

  @override
  String get failedToLoadFavorites => 'Failed to load favourites';

  @override
  String get retry => 'Retry';

  @override
  String get noFavoritesYet => 'No favourites yet';

  @override
  String get favorites => 'Favourites';

  @override
  String totalCountItems(int count) {
    return '$count Items';
  }

  @override
  String get continuing => 'Continuing';

  @override
  String get ended => 'Ended';

  @override
  String get seriesStatusUnreleased => 'Unreleased';

  @override
  String get sortAndFilter => 'Sort & Filter';

  @override
  String get type => 'Type';

  @override
  String get sortBy => 'Sort By';

  @override
  String get display => 'Display';

  @override
  String get imageType => 'Image Type';

  @override
  String get posterSize => 'Poster Size';

  @override
  String get small => 'Small';

  @override
  String get medium => 'Medium';

  @override
  String get large => 'Large';

  @override
  String get extraLarge => 'Extra Large';

  @override
  String get uiScaleGrandparents => 'Grandparents';

  @override
  String get scrollDirection => 'Scroll Direction';

  @override
  String get scrollDirectionVertical => 'Vertical';

  @override
  String get scrollDirectionHorizontal => 'Horizontal';

  @override
  String libraryGenresTitle(String name) {
    return '$name — Genres';
  }

  @override
  String get views => 'Views';

  @override
  String get albums => 'Albums';

  @override
  String get albumArtists => 'Album Artists';

  @override
  String get artists => 'Artists';

  @override
  String get bookmarks => 'Bookmarks';

  @override
  String get noSavedBookmarks => 'No saved bookmarks for this title yet.';

  @override
  String get openBook => 'Open Book';

  @override
  String get chapter => 'Chapter';

  @override
  String get page => 'Page';

  @override
  String get bookmark => 'Bookmark';

  @override
  String get justNow => 'Just now';

  @override
  String minutesAgo(int count) {
    return '${count}m ago';
  }

  @override
  String hoursAgo(int count) {
    return '${count}h ago';
  }

  @override
  String daysAgo(int count) {
    return '${count}d ago';
  }

  @override
  String get discoverySubjects => 'Discovery Subjects';

  @override
  String get apply => 'Apply';

  @override
  String get openLink => 'Open Link';

  @override
  String get scanWithYourPhone => 'Scan with your phone';

  @override
  String get audiobookGenres => 'Audiobook Genres';

  @override
  String get scrollLeft => 'Scroll left';

  @override
  String get scrollRight => 'Scroll right';

  @override
  String get scrollToTop => 'Scroll to top';

  @override
  String get couldNotLoadGenre => 'Could not load this genre right now.';

  @override
  String get continueReading => 'Continue Reading';

  @override
  String get savedHighlights => 'Saved Highlights';

  @override
  String get continueListening => 'Continue Listening';

  @override
  String get listen => 'Listen';

  @override
  String get resume => 'Resume';

  @override
  String get failedToLoadLibrary => 'Failed to load library';

  @override
  String get popularNow => 'Popular Now';

  @override
  String get savedForLater => 'Saved For Later';

  @override
  String get topListens => 'Top Listens';

  @override
  String get unreadDiscoveries => 'Unread Discoveries';

  @override
  String get pickUpAgain => 'Pick Up Again';

  @override
  String get bookHighlightsDescription =>
      'Your books with highlights, favourites, or reading progress.';

  @override
  String get handPickedFromLibrary => 'Hand-picked from your library.';

  @override
  String get handPickedFromListeningQueue =>
      'Hand-picked from your listening queue.';

  @override
  String get booksWithHighlights =>
      'Books with highlights, favourites, or reading progress.';

  @override
  String get jumpBackNarration =>
      'Jump back into narration without hunting for your place.';

  @override
  String get unreadBooksReady => 'Unread books ready for the next quiet hour.';

  @override
  String get quickAccessFavorites =>
      'Quick access to the books you keep coming back to.';

  @override
  String get searchAudiobooks => 'Search audiobooks';

  @override
  String get searchYourLibrary => 'Search your library';

  @override
  String get pickUpStory => 'Pick up the story where you left off';

  @override
  String get savedPlacesChapters => 'Your saved places and unfinished chapters';

  @override
  String authorsCount(int count) {
    return '$count authors';
  }

  @override
  String genresCount(int count) {
    return '$count genres';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent% completed';
  }

  @override
  String get readyWhenYouAre => 'Ready when you are';

  @override
  String get details => 'Details';

  @override
  String get listeningRoom => 'Listening Room';

  @override
  String get bookmarksAndProgress => 'Bookmarks & Progress';

  @override
  String titlesArrangedForBrowsing(int count) {
    return '$count titles arranged for reading-first browsing.';
  }

  @override
  String get titles => 'Titles';

  @override
  String get allTitles => 'All Titles';

  @override
  String get authors => 'Authors';

  @override
  String get browseByAuthor => 'Browse By Author';

  @override
  String get browseByGenre => 'Browse By Genre';

  @override
  String get discover => 'Discover';

  @override
  String get noBookmarkedItems => 'No bookmarked items yet';

  @override
  String get nothingMatchesSection =>
      'Nothing matches this section yet. Try another tab or come back after the library sync finishes.';

  @override
  String get audiobooks => 'Audiobooks';

  @override
  String noLabelFound(String label) {
    return 'No $label found';
  }

  @override
  String get folder => 'Folder';

  @override
  String get filters => 'Filters';

  @override
  String get readingStatus => 'Reading Status';

  @override
  String get playedStatus => 'Played Status';

  @override
  String get readStatus => 'Read';

  @override
  String get watched => 'Watched';

  @override
  String get unread => 'Unread';

  @override
  String get unwatched => 'Unwatched';

  @override
  String get seriesStatus => 'Series Status';

  @override
  String get allLibraries => 'All Libraries';

  @override
  String get books => 'Books';

  @override
  String get latestBooks => 'Latest Books';

  @override
  String get latestAudiobooks => 'Latest Audiobooks';

  @override
  String get latestComics => 'Latest Comics';

  @override
  String get comics => 'Comics';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count books',
      one: '1 book',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'Book';

  @override
  String get bookFormatAudiobook => 'Audiobook';

  @override
  String get bookFormatComic => 'Comic';

  @override
  String get noBooksFound => 'No books found for this author.';

  @override
  String get noBooksFoundDescription =>
      'This library does not contain any books, audiobooks, or comics yet.';

  @override
  String bookPercentRead(int percent) {
    return '$percent% read';
  }

  @override
  String bookTimeLeft(String time) {
    return '$time left';
  }

  @override
  String get bookHeroRead => 'Read';

  @override
  String get bookHeroListen => 'Listen';

  @override
  String get author => 'Author';

  @override
  String get unknownAuthor => 'Unknown Author';

  @override
  String get uncategorized => 'Uncategorized';

  @override
  String get overview => 'Overview';

  @override
  String get noLibrivoxDescription =>
      'No description provided by LibriVox for this title yet.';

  @override
  String get readers => 'Readers';

  @override
  String get openLinks => 'Open Links';

  @override
  String get librivoxPage => 'LibriVox Page';

  @override
  String get internetArchive => 'Internet Archive';

  @override
  String get rssFeed => 'RSS Feed';

  @override
  String get downloadZip => 'Download Zip';

  @override
  String sectionCountLabel(int count) {
    return '$count sections';
  }

  @override
  String firstPublished(int year) {
    return 'First published $year';
  }

  @override
  String get noOpenLibraryOverview =>
      'No overview available from Open Library for this title yet.';

  @override
  String get subjects => 'Subjects';

  @override
  String get all => 'All';

  @override
  String booksCount(int count) {
    return '$count books';
  }

  @override
  String get couldNotLoadSubject => 'Could not load this subject right now.';

  @override
  String get audiobookDetails => 'Audiobook Details';

  @override
  String authorsCountTitle(int count) {
    return '$count Authors';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count audiobooks',
      one: '1 audiobook',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'Track List';

  @override
  String get itemListPlaceholder => 'Item list will appear here';

  @override
  String get failedToLoad => 'Failed to load';

  @override
  String get delete => 'Delete';

  @override
  String get save => 'Save';

  @override
  String get moreLikeThis => 'More Like This';

  @override
  String get castAndCrew => 'Cast & Crew';

  @override
  String get collection => 'Collection';

  @override
  String get episodes => 'Episodes';

  @override
  String get nextUp => 'Next Up';

  @override
  String get seasons => 'Seasons';

  @override
  String get chapters => 'Chapters';

  @override
  String get features => 'Features';

  @override
  String get movies => 'Movies';

  @override
  String get musicVideos => 'Music Videos';

  @override
  String get other => 'Other';

  @override
  String get discography => 'Discography';

  @override
  String get similarArtists => 'Similar Artists';

  @override
  String get tableOfContents => 'Table of Contents';

  @override
  String get tracklist => 'Tracklist';

  @override
  String discNumber(int number) {
    return 'Disc $number';
  }

  @override
  String get biography => 'Biography';

  @override
  String get authorDetails => 'Author Details';

  @override
  String get noOverviewAvailable => 'No overview available for this title yet.';

  @override
  String get noBiographyAvailable => 'No biography available for this author.';

  @override
  String get unableToLoadAuthorDetails =>
      'Unable to load author details right now.';

  @override
  String published(int year) {
    return 'Published $year';
  }

  @override
  String get publicationDateUnknown => 'Publication date unknown';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Seasons',
      one: '1 Season',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return 'Ends at $time';
  }

  @override
  String get items => 'Items';

  @override
  String get extras => 'Extras';

  @override
  String get additionalParts => 'Additional Parts';

  @override
  String get behindTheScenes => 'Behind the Scenes';

  @override
  String get deletedScenes => 'Deleted Scenes';

  @override
  String get featurettes => 'Featurettes';

  @override
  String get interviews => 'Interviews';

  @override
  String get scenes => 'Scenes';

  @override
  String get shorts => 'Shorts';

  @override
  String get trailers => 'Trailers';

  @override
  String timeRemaining(String time) {
    return '$time remaining';
  }

  @override
  String endsIn(String time) {
    return 'Ends in $time';
  }

  @override
  String get view => 'View';

  @override
  String get resumeReading => 'Resume Reading';

  @override
  String get read => 'Read';

  @override
  String resumeFrom(String position) {
    return 'Resume from $position';
  }

  @override
  String get play => 'Play';

  @override
  String get startOver => 'Start Over';

  @override
  String get restart => 'Restart';

  @override
  String get readOffline => 'Read Offline';

  @override
  String get playOffline => 'Play Offline';

  @override
  String get audio => 'Audio';

  @override
  String get subtitles => 'Subtitles';

  @override
  String get version => 'Version';

  @override
  String get cast => 'Cast';

  @override
  String get castMembers => 'Cast';

  @override
  String get trailer => 'Trailer';

  @override
  String get finished => 'Finished';

  @override
  String get favorited => 'Favourited';

  @override
  String get favorite => 'Favourite';

  @override
  String get playlist => 'Playlist';

  @override
  String get downloaded => 'Downloaded';

  @override
  String get finalizingDownload => 'Finalizing…';

  @override
  String get queuedDownload => 'Queued';

  @override
  String queuedMoreCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count more queued',
      one: '1 more queued',
    );
    return '$_temp0';
  }

  @override
  String get downloadAll => 'Download All';

  @override
  String get download => 'Download';

  @override
  String get deleteDownloaded => 'Delete Downloaded';

  @override
  String get goToSeries => 'Go to Series';

  @override
  String get goToAlbum => 'Go to Album';

  @override
  String get goToArtist => 'Go to Artist';

  @override
  String get editMetadata => 'Edit Metadata';

  @override
  String get less => 'Less';

  @override
  String get more => 'More';

  @override
  String get deleteItem => 'Delete Item';

  @override
  String get deletePlaylist => 'Delete Playlist';

  @override
  String get deletePlaylistMessage => 'Delete this playlist from the server?';

  @override
  String get deleteItemMessage => 'Delete this item from the server?';

  @override
  String get failedToDeletePlaylist => 'Failed to delete playlist';

  @override
  String get failedToDeleteItem => 'Failed to delete item';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'Deletion operation failed with the following error: $error';
  }

  @override
  String get renamePlaylist => 'Rename Playlist';

  @override
  String get playlistName => 'Playlist name';

  @override
  String get deleteDownloadedAlbum => 'Delete Downloaded Album';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return 'Delete downloaded tracks for \"$title\"?';
  }

  @override
  String get downloadedTracksDeleted => 'Downloaded tracks deleted';

  @override
  String get downloadedTracksDeleteFailed =>
      'Some downloaded tracks could not be deleted';

  @override
  String get noTracksLoaded => 'No tracks loaded';

  @override
  String noItemsLoaded(String itemLabel) {
    return 'No $itemLabel loaded';
  }

  @override
  String downloadingTitle(String title, int count) {
    return 'Downloading $title ($count items)…';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'Are you sure you want to delete \"$name\" from the server? This action cannot be undone.';
  }

  @override
  String get itemDeleted => 'Item deleted';

  @override
  String get noPlayableTrailerFound => 'No playable trailer found.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'Unsupported book format: .$extension';
  }

  @override
  String get audioTrack => 'Audio Track';

  @override
  String get subtitleTrack => 'Subtitle Track';

  @override
  String get none => 'None';

  @override
  String get downloadSubtitlesLabel => 'Download subtitles…';

  @override
  String get searchOpenSubtitlesPlugin =>
      'Search using the OpenSubtitles plugin';

  @override
  String get downloadSubtitles => 'Download Subtitles';

  @override
  String get searchingSubtitles => 'Searching for subtitles…';

  @override
  String get downloadingSubtitle => 'Downloading subtitle…';

  @override
  String get selectedSubtitleInvalid => 'The selected subtitle is invalid.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'Subtitle downloaded and selected: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'Subtitle downloaded. It may take a moment to appear while Jellyfin refreshes the item.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return 'No remote subtitles found for $language.';
  }

  @override
  String get selectVersion => 'Select Version';

  @override
  String versionNumber(int number) {
    return 'Version $number';
  }

  @override
  String get downloadAllQuality => 'Download All — Quality';

  @override
  String get downloadQuality => 'Download Quality';

  @override
  String get downloadQualityMedium => 'Medium';

  @override
  String get downloadQualityMobile => 'Mobile';

  @override
  String get originalFileNoReencoding => 'Original file, no re-encoding';

  @override
  String get originalFilesNoReencoding => 'Original files, no re-encoding';

  @override
  String get noEpisodesLoaded => 'No episodes loaded';

  @override
  String get downloadScopeTitle => 'What to download';

  @override
  String get downloadAllEpisodes => 'All episodes';

  @override
  String get downloadUnwatchedEpisodes => 'All unwatched episodes';

  @override
  String get downloadAllMovies => 'All movies';

  @override
  String get downloadUnwatchedMovies => 'All unwatched movies';

  @override
  String get downloadScopeLoading => 'Loading items...';

  @override
  String get downloadScopeLoadFailed => 'Could not load items to download';

  @override
  String downloadEstimateTotal(String size) {
    return '~$size total';
  }

  @override
  String downloadBytesOfTotal(String received, String total) {
    return '$received of $total';
  }

  @override
  String downloadSpeed(String speed) {
    return '$speed/s';
  }

  @override
  String downloadSizeTotal(String size) {
    return '$size total';
  }

  @override
  String downloadEstimateUnknownCount(int count) {
    return '$count unknown';
  }

  @override
  String downloadingItem(String name, String quality) {
    return 'Downloading $name ($quality)…';
  }

  @override
  String get deleteDownloadedFiles => 'Delete Downloaded Files';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return 'Delete local files for $typeLabel?\n\nThis will free up storage space. You can re-download later.';
  }

  @override
  String get downloadedFilesDeleted => 'Downloaded files deleted';

  @override
  String get failedToDeleteFiles => 'Failed to delete files';

  @override
  String get deleteFiles => 'Delete Files';

  @override
  String get director => 'DIRECTOR';

  @override
  String get starring => 'STARRING';

  @override
  String get directors => 'DIRECTORS';

  @override
  String get writer => 'WRITER';

  @override
  String get writers => 'WRITERS';

  @override
  String get studio => 'STUDIO';

  @override
  String studioMoreCount(int count) {
    return '+$count more';
  }

  @override
  String totalEpisodes(int count) {
    return '$count Episodes';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return 'Episode $number';
  }

  @override
  String chapterNumber(int number) {
    return 'Chapter $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tracks',
      one: '1 track',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count chapters',
      one: '1 chapter',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'Born $date';
  }

  @override
  String died(String date) {
    return 'Died $date';
  }

  @override
  String age(int age) {
    return 'Age $age';
  }

  @override
  String get showLess => 'Show Less';

  @override
  String get readMore => 'Read More';

  @override
  String get shuffle => 'Shuffle';

  @override
  String get shuffleAll => 'Shuffle All';

  @override
  String get shuffleAllMusic => 'Shuffle all music';

  @override
  String get carSignInPrompt => 'Sign in to Moonfin on your phone';

  @override
  String get carServerUnreachable => 'Can\'t reach your server';

  @override
  String downloadsCount(int count) {
    return '$count downloads';
  }

  @override
  String get perfectMatch => 'Perfect match';

  @override
  String get aiTranslated => 'AI Translated';

  @override
  String get machineTranslated => 'Machine Translated';

  @override
  String get hearingImpaired => 'SDH';

  @override
  String framerateFps(String rate) {
    return '$rate fps';
  }

  @override
  String get mono => 'Mono';

  @override
  String get stereo => 'Stereo';

  @override
  String remoteSubtitlePermissionError(String action) {
    return 'Remote subtitle $action requires the Jellyfin subtitle management permission for this user.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'This item could not be found on the server for remote subtitle $action.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'Remote subtitle $action failed: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'Remote subtitle $action failed (HTTP $status).';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'Failed to $action remote subtitles.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return 'all downloaded episodes for \"$name\"';
  }

  @override
  String get deleteSeasonFiles => 'all downloaded episodes in this season';

  @override
  String get stillWatching => 'Still Watching?';

  @override
  String get unableToLoadTrailerStream => 'Unable to load trailer stream.';

  @override
  String get trailerTimedOut => 'Trailer timed out while loading.';

  @override
  String get playbackFailedForTrailer => 'Playback failed for this trailer.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'Casting is unavailable during offline playback.';

  @override
  String castActionFailed(String label, String error) {
    return '$label action failed: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'Failed to set cast volume: $error';
  }

  @override
  String castControlsTitle(String label) {
    return '$label Controls';
  }

  @override
  String get deviceVolume => 'Device Volume';

  @override
  String get unavailable => 'Unavailable';

  @override
  String get pause => 'Pause';

  @override
  String get syncPosition => 'Sync Position';

  @override
  String stopCast(String label) {
    return 'Stop $label';
  }

  @override
  String get queueIsEmpty => 'Queue is empty';

  @override
  String trackNumber(int number) {
    return 'Track $number';
  }

  @override
  String get remotePlayback => 'Remote Playback';

  @override
  String get castingToGoogleCast => 'Casting to Google Cast';

  @override
  String get castingViaAirPlay => 'Casting via AirPlay';

  @override
  String get castingViaDlna => 'Casting via DLNA';

  @override
  String secondsCount(int seconds) {
    return '$seconds seconds';
  }

  @override
  String get longPressToUnlock => 'Long press to unlock';

  @override
  String get off => 'Off';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'Auto';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps Mbps';
  }

  @override
  String get audioDelay => 'Audio Delay';

  @override
  String delayMinusMs(int value) {
    return '-${value}ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+${value}ms';
  }

  @override
  String get subtitleDelay => 'Subtitle Delay';

  @override
  String get reset => 'Reset';

  @override
  String get unknown => 'Unknown';

  @override
  String get playbackInformation => 'Playback Information';

  @override
  String get showMpvStats => 'Show mpv Statistics (Shift+I)';

  @override
  String get hideMpvStats => 'Hide mpv Statistics (Shift+I)';

  @override
  String get keyboardShortcutsTitle => 'Keyboard shortcuts';

  @override
  String get keyboardShortcutsSubtitle =>
      'Keys for the app, video player and reader';

  @override
  String get keyboardShortcutsPlayerHint =>
      'Press ? or F1 while a video plays to see this list without leaving the player.';

  @override
  String get keyboardShortcutsSectionApp => 'Everywhere';

  @override
  String get keyboardShortcutsSectionAppScope => 'On any screen';

  @override
  String get keyboardShortcutsSectionPlayer => 'Video player';

  @override
  String get keyboardShortcutsSectionPlayerScope =>
      'While a video is open, playing or paused';

  @override
  String get keyboardShortcutsSectionReader => 'Book and comic reader';

  @override
  String get keyboardShortcutsSectionReaderScope =>
      'While reading a book or comic';

  @override
  String get keyNameArrowKeys => 'Arrow keys';

  @override
  String get keyNameSpace => 'Space';

  @override
  String get keyNameEnter => 'Enter';

  @override
  String get keyNameEsc => 'Esc';

  @override
  String get keyNameBackspace => 'Backspace';

  @override
  String get keyNameDelete => 'Delete';

  @override
  String get keyNamePageUp => 'Page Up';

  @override
  String get keyNamePageDown => 'Page Down';

  @override
  String get keyNameHome => 'Home';

  @override
  String get keyNameEnd => 'End';

  @override
  String get keyNameShift => 'Shift';

  @override
  String get keyNameCtrl => 'Ctrl';

  @override
  String get keyNameAlt => 'Alt';

  @override
  String get keyNameScrollWheel => 'Scroll wheel';

  @override
  String get shortcutMoveFocus => 'Move between items';

  @override
  String get shortcutActivate => 'Open the selected item';

  @override
  String get shortcutGoBack => 'Go back';

  @override
  String get shortcutToggleFullscreen => 'Fullscreen on or off';

  @override
  String get shortcutQuit => 'Quit Moonfin';

  @override
  String get shortcutPlayPause => 'Play or pause';

  @override
  String get shortcutShowControlsOrPlayPause =>
      'Show controls, or play/pause if shown';

  @override
  String get shortcutSeekBack => 'Seek back (hold for bigger jumps)';

  @override
  String get shortcutSeekForward => 'Seek forward (hold for bigger jumps)';

  @override
  String get shortcutVolumeUp => 'Volume up';

  @override
  String get shortcutVolumeDown => 'Volume down';

  @override
  String get shortcutMute => 'Mute or unmute';

  @override
  String get shortcutToggleSubtitles => 'Subtitles on or off';

  @override
  String get shortcutSlower => 'Slow down';

  @override
  String get shortcutFaster => 'Speed up';

  @override
  String get shortcutPlaybackInfo => 'Show playback information';

  @override
  String get shortcutMpvStats => 'mpv statistics on or off';

  @override
  String get shortcutLeaveFullscreenOrStop =>
      'Exit fullscreen, or stop if not fullscreen';

  @override
  String get shortcutStopPlayback => 'Stop playback';

  @override
  String get shortcutNextItem => 'Next item';

  @override
  String get shortcutPreviousItem => 'Previous item';

  @override
  String get shortcutShowShortcuts => 'Show this list';

  @override
  String get shortcutNextPage => 'Next page';

  @override
  String get shortcutPreviousPage => 'Previous page';

  @override
  String get shortcutScrollPage => 'Scroll the page (ebooks)';

  @override
  String get shortcutFirstPage => 'First page, or start of chapter';

  @override
  String get shortcutLastPage => 'Last page, or end of chapter';

  @override
  String get shortcutZoom => 'Zoom in or out (comics)';

  @override
  String get shortcutResetZoom => 'Reset zoom (comics)';

  @override
  String get playback => 'Playback';

  @override
  String get playMethod => 'Play Method';

  @override
  String get directPlay => 'Direct Play';

  @override
  String get directStream => 'Direct Stream';

  @override
  String get transcoding => 'Transcoding';

  @override
  String get transcodeReasons => 'Transcode Reasons';

  @override
  String get player => 'Player';

  @override
  String get container => 'Container';

  @override
  String get bitrate => 'Bitrate';

  @override
  String get video => 'Video';

  @override
  String get resolution => 'Resolution';

  @override
  String get hdr => 'HDR';

  @override
  String get track => 'Track';

  @override
  String get channels => 'Channels';

  @override
  String get format => 'Format';

  @override
  String get external => 'External';

  @override
  String get embedded => 'Embedded';

  @override
  String castSessionError(String protocol) {
    return '$protocol session error';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'Failed to load book details: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'EPUB rendering in-app is not available on this platform yet.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'This format (.$extension) cannot be rendered in-app yet.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'Embedded document rendering is unavailable on this platform.';

  @override
  String get couldNotOpenExternalViewer => 'Could not open external viewer.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'Failed to open in-app reader: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'Bookmark already saved at $label.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'Bookmark added: $label';
  }

  @override
  String get noBookmarksYet =>
      'No bookmarks yet.\nTap the bookmark icon while reading to save your position.';

  @override
  String get noTableOfContentsAvailable => 'No table of contents available';

  @override
  String pageLabel(int number) {
    return 'Page $number';
  }

  @override
  String get position => 'Position';

  @override
  String get bookReader => 'Book Reader';

  @override
  String formatExtension(String extension) {
    return 'Format: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent% read';
  }

  @override
  String get updating => 'Updating…';

  @override
  String get markUnread => 'Mark Unread';

  @override
  String get markAsRead => 'Mark as Read';

  @override
  String get reloadReader => 'Reload Reader';

  @override
  String get noPagesFound => 'No pages found.';

  @override
  String get failedToDecodePageImage => 'Failed to decode page image.';

  @override
  String resetZoom(String zoom) {
    return 'Reset Zoom (${zoom}x)';
  }

  @override
  String get singlePage => 'Single Page';

  @override
  String get twoPageSpread => 'Two-Page Spread';

  @override
  String get addBookmark => 'Add Bookmark';

  @override
  String get bookmarksEllipsis => 'Bookmarks…';

  @override
  String get markedAsRead => 'Marked as read';

  @override
  String get markedAsUnread => 'Marked as unread';

  @override
  String failedToUpdateReadState(String error) {
    return 'Failed to update read state: $error';
  }

  @override
  String get themeSystem => 'Theme: System';

  @override
  String get themeLight => 'Theme: Light';

  @override
  String get themeDark => 'Theme: Dark';

  @override
  String get themeSepia => 'Theme: Sepia';

  @override
  String get invertColorsFixedLayout => 'Invert Colours (fixed layout)';

  @override
  String get invertColorsPdf => 'Invert Colours (PDF)';

  @override
  String get preparingInAppReader => 'Preparing in-app reader…';

  @override
  String get pdfDataNotAvailable => 'PDF data not available.';

  @override
  String get readerFallbackModeActive => 'Reader fallback mode active';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'This platform cannot host the embedded document engine for $extension files.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'Use Reload Reader after switching to a supported platform target (Android, iOS, macOS).';

  @override
  String get openExternally => 'Open Externally';

  @override
  String get noEpubChaptersFound => 'No EPUB chapters found.';

  @override
  String get readerNotReady => 'Reader not ready.';

  @override
  String get seriesRecordings => 'Series Recordings';

  @override
  String get now => 'Now';

  @override
  String get sports => 'Sports';

  @override
  String get news => 'News';

  @override
  String get kids => 'Kids';

  @override
  String get premiere => 'Premiere';

  @override
  String get guideRepeatBadge => 'Repeat';

  @override
  String get guideTimeline => 'Guide Timeline';

  @override
  String failedToLoadGuide(String error) {
    return 'Failed to load guide: $error';
  }

  @override
  String get noChannelsFound => 'No channels found';

  @override
  String get noProgramData => 'No programme data';

  @override
  String get liveBadge => 'LIVE';

  @override
  String guideNextProgram(String time, String title) {
    return 'Next: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return '${minutes}m left';
  }

  @override
  String guideHoursLeft(int hours) {
    return '${hours}h left';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return '${hours}h ${minutes}m left';
  }

  @override
  String get movie => 'Movie';

  @override
  String get removedFromFavoriteChannels => 'Removed from favourite channels';

  @override
  String get addedToFavoriteChannels => 'Added to favourite channels';

  @override
  String get failedToUpdateFavoriteChannel =>
      'Failed to update favourite channel';

  @override
  String get unfavoriteChannel => 'Unfavourite Channel';

  @override
  String get favoriteChannel => 'Favourite Channel';

  @override
  String get record => 'Record';

  @override
  String get seriesRecordingAllEpisodes => 'All Episodes';

  @override
  String get cancelRecordingAction => 'Cancel Recording';

  @override
  String get programSetToRecord => 'Program set to record';

  @override
  String get recordingCancelled => 'Recording cancelled';

  @override
  String get unableToCreateRecording => 'Unable to create recording';

  @override
  String get recordSeries => 'Record Series';

  @override
  String get seriesSetToRecord => 'Series set to record';

  @override
  String get seriesRecordingCancelled => 'Series recording cancelled';

  @override
  String get unableToCreateSeriesRecording =>
      'Unable to create series recording';

  @override
  String get watch => 'Watch';

  @override
  String get watchChannelLive => 'Watch channel live';

  @override
  String get close => 'Close';

  @override
  String failedToPlayChannel(String name) {
    return 'Failed to play $name';
  }

  @override
  String get failedToLoadRecordings => 'Failed to load recordings';

  @override
  String get scheduledInNext24Hours => 'Scheduled in Next 24 Hours';

  @override
  String get recentRecordings => 'Recent Recordings';

  @override
  String get tvSeries => 'TV Series';

  @override
  String get failedToLoadSchedule => 'Failed to load schedule';

  @override
  String get noScheduledRecordings => 'No scheduled recordings';

  @override
  String get cancelRecording => 'Cancel Recording?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return 'Cancel scheduled recording of \"$name\"?';
  }

  @override
  String get no => 'No';

  @override
  String get yesCancel => 'Yes, Cancel';

  @override
  String get failedToCancelRecording => 'Failed to cancel recording';

  @override
  String get failedToLoadSeriesRecordings => 'Failed to load series recordings';

  @override
  String get noSeriesRecordings => 'No series recordings';

  @override
  String get cancelSeriesRecording => 'Cancel Series Recording';

  @override
  String get cancelSeriesRecordingQuestion => 'Cancel Series Recording?';

  @override
  String stopRecordingName(String name) {
    return 'Stop recording \"$name\"?';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'Failed to cancel series recording';

  @override
  String get searchThisLibrary => 'Search this library…';

  @override
  String get searchEllipsis => 'Search…';

  @override
  String noResultsForQuery(String query) {
    return 'No results for \"$query\"';
  }

  @override
  String searchFailedError(String error) {
    return 'Search failed: $error';
  }

  @override
  String get seerr => 'Seerr';

  @override
  String get seerrAccountType => 'Seerr Account Type';

  @override
  String get jellyfinAccount => 'Jellyfin';

  @override
  String get localAccount => 'Local';

  @override
  String get savedMedia => 'Downloads';

  @override
  String get tvShows => 'TV Shows';

  @override
  String get music => 'Music';

  @override
  String get musicAlbums => 'Music Albums';

  @override
  String get noMediaInFilter => 'No media in this filter';

  @override
  String get noDownloadedMediaYet => 'No downloaded media yet';

  @override
  String get browseLibrary => 'Browse Library';

  @override
  String get deleteDownload => 'Delete Download';

  @override
  String removeItemAndFiles(String name) {
    return 'Remove \"$name\" and its files?';
  }

  @override
  String tracksCount(int count) {
    return '$count tracks';
  }

  @override
  String get album => 'Album';

  @override
  String get playAlbum => 'Play Album';

  @override
  String failedToLoadAlbum(String error) {
    return 'Failed to load album: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return 'No downloaded tracks found for $name.';
  }

  @override
  String get season => 'Season';

  @override
  String get errorLoadingEpisodes => 'Error loading episodes';

  @override
  String get noDownloadedEpisodes => 'No downloaded episodes';

  @override
  String get deleteEpisode => 'Delete Episode';

  @override
  String removeName(String name) {
    return 'Remove \"$name\"?';
  }

  @override
  String durationMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String seasonEpisodeLabel(int season, int episode) {
    return 'S$season E$episode';
  }

  @override
  String episodeNumber(int number) {
    return 'Episode $number';
  }

  @override
  String get seriesNotFound => 'Series not found';

  @override
  String get errorLoadingSeries => 'Error loading series';

  @override
  String get downloadedEpisodes => 'Downloaded Episodes';

  @override
  String seasonNumber(int number) {
    return 'Season $number';
  }

  @override
  String seasonChip(int number) {
    return 'S$number';
  }

  @override
  String get specials => 'Specials';

  @override
  String get deleteSeason => 'Delete Season';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return 'Delete all downloaded episodes in $season?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count episodes',
      one: '1 episode',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'Storage Management';

  @override
  String get storageBreakdown => 'Storage Breakdown';

  @override
  String get downloadedItems => 'Downloaded Items';

  @override
  String get activeDownloads => 'Active Downloads';

  @override
  String savedMediaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String savedMediaOfLimit(String used, String limit) {
    return '$used of $limit';
  }

  @override
  String get savedMediaSelectItems => 'Select items';

  @override
  String get savedMediaNoDownloads => 'Nothing saved yet';

  @override
  String get savedMediaNoDownloadsDetail =>
      'Downloads you start appear here and play without a connection.';

  @override
  String get savedMediaNoActiveDownloads => 'Nothing downloading right now';

  @override
  String get savedMediaNoResults => 'No downloads match that search';

  @override
  String get savedMediaPlayFromStart => 'Play from start';

  @override
  String get savedMediaGoToDetails => 'Go to details';

  @override
  String get savedMediaDeleteDownload => 'Delete download';

  @override
  String savedMediaDeleteSeason(String season) {
    return 'Delete $season';
  }

  @override
  String savedMediaDeleteEpisodes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Delete $count episodes',
      one: 'Delete 1 episode',
    );
    return '$_temp0';
  }

  @override
  String get savedMediaOpenShow => 'Open show';

  @override
  String get savedMediaPlayNextUnwatched => 'Play next unwatched';

  @override
  String get savedMediaRead => 'Read';

  @override
  String get savedMediaCancelDownload => 'Cancel download';

  @override
  String get sortBySize => 'Size';

  @override
  String get sortByName => 'Name';

  @override
  String get sortByDateAdded => 'Date added';

  @override
  String get storageLimit => 'Storage Limit';

  @override
  String get noLimit => 'No limit';

  @override
  String get deleteAllDownloads => 'Delete All Downloads';

  @override
  String get deleteAllDownloadsWarning =>
      'This will remove all downloaded media files and cannot be undone.';

  @override
  String get deleteAll => 'Delete All';

  @override
  String get deleteSelected => 'Delete Selected';

  @override
  String deleteSelectedCount(int count) {
    return 'Delete $count downloaded items?';
  }

  @override
  String get musicAndAudiobooks => 'Music & Audiobooks';

  @override
  String get images => 'Images';

  @override
  String get database => 'Database';

  @override
  String ofStorageLimit(String limit) {
    return 'of $limit limit';
  }

  @override
  String get settings => 'Settings';

  @override
  String get settingsSearchHint => 'Search settings';

  @override
  String get authentication => 'Authentication';

  @override
  String get autoLoginServerManagement => 'Auto login, server management';

  @override
  String get pinCode => 'PIN Code';

  @override
  String get setUpPinCodeProtection => 'Set up PIN code protection';

  @override
  String get parentalControls => 'Parental Controls';

  @override
  String get contentRatingRestrictions => 'Content rating restrictions';

  @override
  String get bitRateResolutionBehavior => 'Bitrate, resolution, behavior';

  @override
  String get languageSizeAppearance => 'Language, size, appearance';

  @override
  String get qualityStorage => 'Quality, storage';

  @override
  String get mediaRequestIntegration => 'Media request integration';

  @override
  String get switchServer => 'Switch Server';

  @override
  String get signOut => 'Sign Out';

  @override
  String get versionLicenses => 'Version, licenses';

  @override
  String get account => 'Account';

  @override
  String get signInAndSecurity => 'Sign-in and security';

  @override
  String get administration => 'Administration';

  @override
  String get serverSettingsUsersLibraries =>
      'Server settings, users, libraries';

  @override
  String get customization => 'Customisation';

  @override
  String get themeAndLayout => 'Theme and layout';

  @override
  String get videoAndSubtitles => 'Video and subtitles';

  @override
  String get pluginAndRequests => 'Plugin and requests';

  @override
  String get customizeAccountPlaybackInterface =>
      'Customize account, playback, and interface behavior';

  @override
  String optionsCount(int count) {
    return '$count options';
  }

  @override
  String get themeAndAppearance => 'Theme & Appearance';

  @override
  String get focusBorderColor => 'Focus Border Colour';

  @override
  String get watchedIndicators => 'Watched Indicators';

  @override
  String get always => 'Always';

  @override
  String get mixedRowsOnly => 'Mixed rows only';

  @override
  String get hideUnwatched => 'Hide Unwatched';

  @override
  String get episodesOnly => 'Episodes Only';

  @override
  String get never => 'Never';

  @override
  String get focusExpansionAnimation => 'Focus Expansion Animation';

  @override
  String get desktopUiScale => 'UI Scaling';

  @override
  String get scaleFocusedCards => 'Scale focused or hovered cards and tiles';

  @override
  String get seriesThumbnails => 'Display Series Thumbnails';

  @override
  String get seriesThumbnailsDescription =>
      'For TV series, use the main series artwork instead of the episode thumbnail.';

  @override
  String get homeRowInfoOverlay => 'Home Row Info Overlay';

  @override
  String get showTitleMetadataOnHomeRows =>
      'Show title and metadata when browsing home rows';

  @override
  String get clockDisplay => 'Clock Display';

  @override
  String get inMenus => 'In Menus';

  @override
  String get inVideo => 'In Video';

  @override
  String get seasonalEffects => 'Seasonal Effects';

  @override
  String get seasonalEffectsDescription =>
      'Visual effects and seasonal decorations';

  @override
  String get loadingAnimation => 'Loading Animation';

  @override
  String get loadingAnimationDescription =>
      'Customize the loading animations used throughout Moonfin';

  @override
  String get loadingAnimationConfiguration => 'Loading Animation Configuration';

  @override
  String get loadingAnimationImage => 'Image';

  @override
  String get loadingAnimationImageMoonfinLogo => 'Moonfin Logo';

  @override
  String get loadingAnimationImageSpinner => 'Spinner';

  @override
  String get loadingAnimationImageRunner => 'Runner';

  @override
  String get loadingAnimationImageMoonPhases => 'Moon Phases';

  @override
  String get loadingAnimationImageMoonfinPhases => 'Moonfin Phases';

  @override
  String get loadingAnimationImageNeonfinPhases => 'Neonfin Phases';

  @override
  String get loadingAnimationSize => 'Animation Size';

  @override
  String get loadingAnimationSizeThumbnail => 'Thumbnail';

  @override
  String get loadingAnimationSizeSmall => 'Small';

  @override
  String get loadingAnimationSizeMedium => 'Medium';

  @override
  String get loadingAnimationSizeLarge => 'Large';

  @override
  String get loadingAnimationPosition => 'Animation Position';

  @override
  String get loadingAnimationPositionTopLeft => 'Top-Left';

  @override
  String get loadingAnimationPositionTopCenter => 'Top-Center';

  @override
  String get loadingAnimationPositionTopRight => 'Top-Right';

  @override
  String get loadingAnimationPositionMiddleLeft => 'Middle-Left';

  @override
  String get loadingAnimationPositionMiddle => 'Middle';

  @override
  String get loadingAnimationPositionMiddleRight => 'Middle-Right';

  @override
  String get loadingAnimationPositionBottomLeft => 'Bottom-Left';

  @override
  String get loadingAnimationPositionBottomCenter => 'Bottom-Center';

  @override
  String get loadingAnimationPositionBottomRight => 'Bottom-Right';

  @override
  String get loadingAnimationPositionBouncing => 'Bouncing';

  @override
  String get loadingAnimationSpeed => 'Animation Speed';

  @override
  String get loadingAnimationSpeedSlow => 'Slow';

  @override
  String get loadingAnimationSpeedModerate => 'Moderate';

  @override
  String get loadingAnimationSpeedFast => 'Fast';

  @override
  String get loadingAnimationSpeedUltra => 'Ultra';

  @override
  String get showLoadingAnimationText => 'Show Text?';

  @override
  String get loadingAnimationPreview => 'Preview';

  @override
  String get snow => 'Snow';

  @override
  String get fireworks => 'Fireworks';

  @override
  String get confetti => 'Confetti';

  @override
  String get fallingLeaves => 'Falling Leaves';

  @override
  String get seasonalDensityNormal => 'Normal';

  @override
  String get seasonalRowCountry => 'Country';

  @override
  String get seasonalRowCountryAuto => 'Automatic';

  @override
  String get seasonalRowCountryOther => 'Other';

  @override
  String get themeMusic => 'Theme Music';

  @override
  String get playThemeMusicOnDetailPages => 'Play theme music on detail pages';

  @override
  String get themeMusicVolume => 'Theme Music Volume';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'Theme Music on Home Rows';

  @override
  String get playWhenBrowsingHomeScreen => 'Play when browsing home screen';

  @override
  String get loopThemeMusic => 'Loop Theme Music';

  @override
  String get loopThemeMusicSubtitle =>
      'Repeat the track instead of playing it once';

  @override
  String get detailsBackgroundBlur => 'Details Background Blur';

  @override
  String get detailsBackgroundOpacity => 'Details Background Opacity';

  @override
  String pixelValue(int value) {
    return '${value}px';
  }

  @override
  String get browsingBackgroundBlur => 'Browsing Background Blur';

  @override
  String get maxStreamingBitrate => 'Max Streaming Bitrate';

  @override
  String get maxResolution => 'Max Resolution';

  @override
  String get playerZoomMode => 'Player Zoom Mode';

  @override
  String get settingsScrollWheelAction => 'Mouse scroll wheel';

  @override
  String get settingsScrollWheelActionDescription =>
      'Choose what scrolling the mouse wheel over the video does during playback.';

  @override
  String get scrollWheelActionOff => 'Off';

  @override
  String get scrollWheelActionSeek => 'Seek (forward / back)';

  @override
  String get scrollWheelActionVolume => 'Volume';

  @override
  String get playerTooltipVolume => 'Volume';

  @override
  String get fit => 'Fit';

  @override
  String get autoCrop => 'Zoom to Fill';

  @override
  String get cropBlackBars => 'Crop black bars';

  @override
  String get settingsCropBlackBarsDescription =>
      'Detect encoded letterbox bars, crop them, then fill the screen.';

  @override
  String get stretch => 'Stretch';

  @override
  String get refreshRateSwitching => 'Refresh Rate Switching';

  @override
  String get disabled => 'Disabled';

  @override
  String get manual => 'Manual';

  @override
  String get autoDetect => 'Auto Detect';

  @override
  String get scaleOnTv => 'Scale on TV';

  @override
  String get scaleOnDevice => 'Scale on Device';

  @override
  String get trickPlay => 'Trick Play';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'Show preview thumbnails when seeking';

  @override
  String get trickplayDisplayStyleSingle => 'Single Thumbnail';

  @override
  String get trickplayDisplayStyleStrip => 'Filmstrip';

  @override
  String get trickplayModeFull => 'Full Screen';

  @override
  String get trickplaySettingsPreviewHint =>
      'Drag the slider to preview scrubbing';

  @override
  String get trickplayPreviewScale => 'Preview Size';

  @override
  String get trickplayVerticalOffset => 'Distance From Seekbar';

  @override
  String get trickplayFollowScrubPosition => 'Follow Scrub Position';

  @override
  String get trickplayFollowScrubPositionSubtitle =>
      'Preview slides along the seekbar as you scrub, instead of staying centred';

  @override
  String get trickplayPauseWhileScrubbing => 'Pause While Scrubbing';

  @override
  String get trickplayPauseWhileScrubbingSubtitle =>
      'Playback pauses while you seek and resumes when you press play. Turn this off to keep playing and jump straight to the new spot';

  @override
  String get showDescriptionOnPause => 'Show Description on Pause';

  @override
  String get dimVideoShowOverview =>
      'Dim video and show overview text while paused';

  @override
  String get showChapterMarkers => 'Chapter Marks';

  @override
  String get showChapterMarkersDescription =>
      'Mark where each chapter starts on the seek bar';

  @override
  String get osdLockButton => 'OSD Lock Button';

  @override
  String get osdLockButtonDescription =>
      'Show a lock button that blocks touch input until long-pressed';

  @override
  String get playerSwipeGestures => 'Volume and Brightness Swipes';

  @override
  String get playerSwipeGesturesDescription =>
      'Slide up or down on the player to change brightness on the left and volume on the right';

  @override
  String get osdButtons => 'Player Buttons';

  @override
  String get osdButtonsDescription => 'Choose which buttons the player shows';

  @override
  String get osdButtonsSectionDescription =>
      'Playback controls are always shown. Everything below is up to you, and each kind of device keeps its own list.';

  @override
  String get detailButtons => 'Action Buttons';

  @override
  String get detailButtonsDescription =>
      'Choose which buttons the details screen shows';

  @override
  String get detailButtonsSectionDescription =>
      'Play is always first and the locked buttons are always shown. Everything else is up to you, and each kind of device keeps its own list.';

  @override
  String get actionButtonsOnScreen => 'Action Buttons on Screen';

  @override
  String get actionButtonsOnScreenDescription =>
      'Customise how many action buttons appear before folding into the More Actions menu.';

  @override
  String get actionButtonsOnScreenAuto => 'Auto (Theme Default)';

  @override
  String get actionButtonsOnScreenPlayOnly => '1 (Play only)';

  @override
  String get actionButtonsOnScreenAll => 'All (Horizontal Scroll)';

  @override
  String get detailMetadata => 'Metadata Row';

  @override
  String get detailMetadataDescription =>
      'Choose and reorder what metadata the details screen shows';

  @override
  String get detailMetadataSectionDescription =>
      'Turn metadata items on or off, and arrange the order they appear on the details screen. Each kind of device keeps its own list.';

  @override
  String get detailMetadataYear => 'Release Year';

  @override
  String get detailMetadataParentalRating => 'Parental Rating';

  @override
  String get detailMetadataRuntimeAndSeasons => 'Runtime & Seasons';

  @override
  String get detailMetadataStatus => 'Series Status';

  @override
  String get detailMetadataStatusSubtitle =>
      'Shows whether the series is continuing, ended, or returning';

  @override
  String get detailMetadataGenres => 'Genres';

  @override
  String get detailMetadataSeerrAvailability => 'Seerr Availability';

  @override
  String get detailMetadataSeerrAvailabilitySubtitle =>
      'Shows request and media availability status from Seerr';

  @override
  String get detailMetadataUpcomingEpisodeDate => 'Upcoming Episodes';

  @override
  String get detailMetadataUpcomingEpisodeDateSubtitle =>
      'Uses Sonarr and TMDB to show upcoming release dates';

  @override
  String get detailSectionGroupOther => 'Other';

  @override
  String get detailSectionLogo => 'Logo';

  @override
  String get detailSectionTagline => 'Tagline';

  @override
  String get detailSectionPoster => 'Poster';

  @override
  String get detailSectionUpNext => 'Next Up';

  @override
  String get detailSectionLyrics => 'Lyrics';

  @override
  String get detailSectionCast => 'Cast';

  @override
  String get detailSectionStudios => 'Studios';

  @override
  String get detailSectionChapters => 'Chapters';

  @override
  String get detailSectionExtras => 'Extras';

  @override
  String get detailSectionCollections => 'Collections';

  @override
  String get detailSectionMoreLikeThis => 'More Like This';

  @override
  String get detailSectionSeerrStats => 'Stats';

  @override
  String get detailSectionSeerrRecommendations => 'Recommendations';

  @override
  String get detailSectionSeerrPersonAppearances => 'Appearances';

  @override
  String get detailSectionBiography => 'Biography';

  @override
  String upcomingEpisodeNext(String date, int season, int episode) {
    return 'Next: $date (S$season:E$episode)';
  }

  @override
  String get upcomingEpisodeToday => 'Today';

  @override
  String get upcomingEpisodeTomorrow => 'Tomorrow';

  @override
  String get calendarReleaseDigital => 'Digital';

  @override
  String get moveUp => 'Move Up';

  @override
  String get moveDown => 'Move Down';

  @override
  String get buttonOrderHint =>
      'Use the arrows to change the order. On a remote, left and right move the highlighted button. Switching one off drops it below the rest.';

  @override
  String get orientationLock => 'Orientation Lock';

  @override
  String get fullscreen => 'Fullscreen';

  @override
  String get audioBehavior => 'Audio Behavior';

  @override
  String get downmixToStereo => 'Downmix to Stereo';

  @override
  String get defaultAudioLanguage => 'Default Audio Language';

  @override
  String get fallbackAudioLanguage => 'Fallback Audio Language';

  @override
  String get preferDefaultAudioTrack => 'Prefer Default Audio Track';

  @override
  String get preferAudioDescription => 'Prefer Audio Description Tracks';

  @override
  String get preferAudioDescriptionDescription =>
      'Prefer audio description tracks over normal tracks.';

  @override
  String get autoServerDefault => 'Auto (Server Default)';

  @override
  String get english => 'English';

  @override
  String get spanish => 'Spanish';

  @override
  String get french => 'French';

  @override
  String get german => 'German';

  @override
  String get italian => 'Italian';

  @override
  String get portuguese => 'Portuguese';

  @override
  String get japanese => 'Japanese';

  @override
  String get korean => 'Korean';

  @override
  String get chinese => 'Chinese';

  @override
  String get russian => 'Russian';

  @override
  String get arabic => 'Arabic';

  @override
  String get hindi => 'Hindi';

  @override
  String get dutch => 'Dutch';

  @override
  String get swedish => 'Swedish';

  @override
  String get norwegian => 'Norwegian';

  @override
  String get danish => 'Danish';

  @override
  String get finnish => 'Finnish';

  @override
  String get polish => 'Polish';

  @override
  String get ac3Passthrough => 'AC3 Passthrough';

  @override
  String get dtsPassthrough => 'DTS Passthrough';

  @override
  String get trueHdSupport => 'TrueHD Support';

  @override
  String get enableDtsPassthrough =>
      'Bitstream DTS audio to AVR only; requires receiver support and DTS source track';

  @override
  String get settingsAudioFallbackCodec => 'Audio Fallback Codec';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'Select the target format to transcode multi-channel audio when the source stream cannot be direct-played or passed through.';

  @override
  String get settingsAudioFallbackCodecAuto => 'Auto Detect\n(Recommended)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(Default)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(Stereo Only)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(Efficient)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(Lossless)';

  @override
  String get settingsMaxAudioChannels => 'Max Audio Channels';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'Configure the maximum channels of your audio setup. Multichannel streams exceeding this limit will downmix or transcode.';

  @override
  String get settingsMaxAudioChannelsAuto => 'Auto Detect\n(Hardware Default)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 Mono';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 Stereo';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 Surround';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 Quadraphonic';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 Surround';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 Surround';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 Surround';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 Surround';

  @override
  String get settingsAudioPassthroughAdvanced => 'Passthrough (Advanced)';

  @override
  String get settingsAudioCodecPassthrough => 'Codec Passthrough';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'Enable only formats your AVR or HDMI sink supports.';

  @override
  String get settingsAudioEac3Passthrough => 'EAC3 Passthrough';

  @override
  String get settingsAudioDtsCorePassthrough => 'DTS Core Passthrough';

  @override
  String get settingsAudioDtsHdPassthrough => 'DTS-HD MA Passthrough';

  @override
  String get settingsAudioPassthroughMode => 'Passthrough';

  @override
  String get settingsAudioPassthroughModeDescription =>
      'How compressed surround sound reaches your TV or receiver.';

  @override
  String get settingsAudioPassthroughModeDisabled =>
      'Disabled (always decode on this device)';

  @override
  String get settingsAudioPassthroughModeAuto =>
      'Auto (match detected device support)';

  @override
  String get settingsAudioPassthroughModeManual =>
      'Manual (choose formats below)';

  @override
  String get settingsAudioPassthroughOutput => 'Passthrough output';

  @override
  String get settingsAudioPassthroughOutputDescription =>
      'Who packs bitstreams for the HDMI link. Try the app packer if passthrough is silent or glitchy on this device.';

  @override
  String get settingsAudioPassthroughOutputPlatform =>
      'Automatic, system packer (AudioTrack RAW)';

  @override
  String get settingsAudioPassthroughOutputIec => 'App packer (AudioTrack IEC)';

  @override
  String get settingsAudioPassthroughOutputIecLabel => 'App (IEC)';

  @override
  String get settingsDownmixToStereoDescription =>
      'Mix all decoded audio down to two channels.';

  @override
  String get settingsAudioEac3IncludesAtmos =>
      'Bitstream E-AC-3, including Dolby Atmos (JOC).';

  @override
  String get settingsAudioDtsHdIncludesDtsX =>
      'Bitstream DTS-HD, including DTS:X.';

  @override
  String get settingsAudioTrueHdIncludesAtmos =>
      'Bitstream TrueHD, including Dolby Atmos.';

  @override
  String get settingsAudioTrueHdPassthrough => 'TrueHD Passthrough';

  @override
  String get settingsDetectedAudioCapabilities => 'Detected Audio Capabilities';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'No runtime capability snapshot available yet.';

  @override
  String get settingsAudioRouteLabel => 'Route';

  @override
  String get settingsAudioDecodeLabel => 'Decode';

  @override
  String get settingsAudioPassthroughLabel => 'Passthrough';

  @override
  String get settingsAudioHdRoute => 'HD audio route';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'Speaker';

  @override
  String get settingsAudioRouteHeadphones => 'Headphones';

  @override
  String settingsAudioPcmChannels(int count) {
    return '${count}ch PCM';
  }

  @override
  String get nightMode => 'Night Mode';

  @override
  String get compressDynamicRange => 'Compress dynamic range';

  @override
  String get advancedMpv => 'Advanced mpv';

  @override
  String get enableCustomMpvConf => 'Enable Custom mpv.conf';

  @override
  String get applyMpvConfBeforePlayback =>
      'Apply a user-specified mpv.conf before playback starts';

  @override
  String get unsafeAdvancedMpvOptions => 'Unsafe Advanced mpv Options';

  @override
  String get unsafeMpvOptionsDescription =>
      'Allow a wider set of mpv options. May break playback behavior.';

  @override
  String get hardwareDecoding => 'Hardware decoding';

  @override
  String get hardwareDecodingSubtitle =>
      'May improve performance but can cause playback issues on some devices.';

  @override
  String get nextUpAndQueuing => 'Next Up & Queuing';

  @override
  String get nextUpDisplay => 'Next Up Display';

  @override
  String get extended => 'Extended';

  @override
  String get minimal => 'Minimal';

  @override
  String get nextUpTimeout => 'Next Up Timeout';

  @override
  String secondsValue(int value) {
    return '${value}s';
  }

  @override
  String get mediaQueuing => 'Media Queuing';

  @override
  String get autoQueueNextEpisodes => 'Auto-queue next episodes';

  @override
  String get stillWatchingPrompt => 'Still Watching Prompt';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return 'After $episodes episodes / ${hours}h';
  }

  @override
  String get resumeAndSkip => 'Resume & Skip';

  @override
  String get resumeRewind => 'Resume Rewind';

  @override
  String get unpauseRewind => 'Unpause Rewind';

  @override
  String get fiveSeconds => '5 seconds';

  @override
  String get tenSeconds => '10 seconds';

  @override
  String get fifteenSeconds => '15 seconds';

  @override
  String get thirtySeconds => '30 seconds';

  @override
  String get skipBackLength => 'Skip Back Length';

  @override
  String get skipForwardLength => 'Skip Forward Length';

  @override
  String get customMpvConfPath => 'Custom mpv.conf Path';

  @override
  String get notSetMpvConf =>
      'Not set. Moonfin will try a default mpv.conf in app/data folders.';

  @override
  String get selectMpvConf => 'Select mpv.conf';

  @override
  String get pathToMpvConf => '/path/to/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'Style settings (size, colour, offset) apply to text-based subtitles (SRT, VTT, TTML). ASS/SSA subtitles use their own embedded styling unless \"ASS/SSA Direct Play\" is turned off. Bitmap subtitles (PGS, DVB, VobSub) cannot be restyled.';

  @override
  String get defaultSubtitleLanguage => 'Default Subtitle Language';

  @override
  String get defaultToNoSubtitles => 'Default to No Subtitles';

  @override
  String get turnOffSubtitlesByDefault => 'Turn off subtitles by default';

  @override
  String get subtitleSize => 'Subtitle Size';

  @override
  String get textFillColor => 'Text Fill Colour';

  @override
  String get backgroundColor => 'Background Colour';

  @override
  String get textStrokeColor => 'Text Stroke Colour';

  @override
  String get subtitleCustomization => 'Subtitle Customisation';

  @override
  String get subtitleCustomizationDescription =>
      'Customise subtitle appearance';

  @override
  String get subtitleMode => 'Subtitle Mode';

  @override
  String get subtitleModeFlagged => 'Flagged';

  @override
  String get subtitleModeAlways => 'Always';

  @override
  String get subtitleModeForeign => 'Foreign';

  @override
  String get subtitleModeForced => 'Forced';

  @override
  String get subtitleModeFlaggedDescription =>
      'Plays tracks internally flagged in the media file\'s metadata as \"default\" or \"forced\".';

  @override
  String get subtitleModeAlwaysDescription =>
      'Automatically loads and displays subtitles every time a video starts.';

  @override
  String get subtitleModeForeignDescription =>
      'Automatically turns on subtitles if the default audio track is in a foreign language.';

  @override
  String get subtitleModeForcedDescription =>
      'Only loads subtitles explicitly tagged with the forced metadata flag.';

  @override
  String get subtitleModeNoneDescription =>
      'Completely disables automatic subtitle loading.';

  @override
  String get fallbackSubtitleLanguage => 'Fallback Subtitle Language';

  @override
  String get subtitleStream => 'Subtitle Stream';

  @override
  String get subtitlePreviewText =>
      'The quick brown fox jumps over the lazy dog';

  @override
  String get verticalOffset => 'Vertical Offset';

  @override
  String get pgsDirectPlay => 'PGS Direct Play';

  @override
  String get directPlayPgsSubtitles => 'Direct play PGS subtitles';

  @override
  String get assSsaDirectPlay => 'ASS/SSA Direct Play';

  @override
  String get directPlayAssSsaSubtitles => 'Direct play ASS/SSA subtitles';

  @override
  String get white => 'White';

  @override
  String get black => 'Black';

  @override
  String get yellow => 'Yellow';

  @override
  String get green => 'Green';

  @override
  String get cyan => 'Cyan';

  @override
  String get red => 'Red';

  @override
  String get transparent => 'Transparent';

  @override
  String get semiTransparentBlack => 'Semi-transparent Black';

  @override
  String get semiTransparentWhite => 'Semi-transparent White';

  @override
  String get lightGray => 'Light Grey';

  @override
  String get darkGray => 'Dark Grey';

  @override
  String get blue => 'Blue';

  @override
  String get magenta => 'Magenta';

  @override
  String get global => 'Global';

  @override
  String get desktop => 'Desktop';

  @override
  String get mobile => 'Mobile';

  @override
  String get tv => 'TV';

  @override
  String loadedProfileSettings(String profile) {
    return 'Loaded $profile profile settings.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return 'Failed to load $profile profile settings.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'Synced local settings to $profile profile.';
  }

  @override
  String get syncing => 'Syncing…';

  @override
  String resetProfileTitle(String profile) {
    return 'Reset $profile?';
  }

  @override
  String resetProfileDescription(String profile) {
    return 'This deletes the $profile profile from the server and puts every synced setting on this device back to its default.';
  }

  @override
  String get resetGlobalProfileDescription =>
      'This deletes every saved profile from the server and puts every synced setting on this device back to its default.';

  @override
  String profileReset(String profile) {
    return 'Reset $profile profile to defaults.';
  }

  @override
  String get resetRatingsTitle => 'Reset ratings?';

  @override
  String get resetRatingsDescription =>
      'This puts every ratings setting back to its default, including which sources show and the order they appear in.';

  @override
  String get ratingsReset => 'Reset ratings to defaults.';

  @override
  String failedToResetProfile(String profile) {
    return 'Failed to reset $profile profile.';
  }

  @override
  String get profileSyncHidden => 'Profile Sync Hidden';

  @override
  String get enablePluginSyncDescription =>
      'Enable Server Plugin Sync in Plugin settings to show profile controls here.';

  @override
  String get quality => 'Quality';

  @override
  String get defaultDownloadQuality => 'Default Download Quality';

  @override
  String get network => 'Network';

  @override
  String get wifiOnlyDownloads => 'WiFi-Only Downloads';

  @override
  String get tvOfflineDownloads => 'Enable offline downloads';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Show download actions on item pages';

  @override
  String get reportDownloadsActivity => 'Show downloads on the server';

  @override
  String get reportDownloadsActivitySubtitle =>
      'Let the server admin see your transcoded downloads in the dashboard';

  @override
  String get onlyDownloadOnWifi => 'Only download when connected to WiFi';

  @override
  String get storage => 'Storage';

  @override
  String get storageUsed => 'Storage Used';

  @override
  String get manage => 'Manage';

  @override
  String get calculating => 'Calculating…';

  @override
  String get downloadLocation => 'Download Location';

  @override
  String get defaultLabel => 'Default';

  @override
  String get sdCard => 'SD card';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android only lets Moonfin write to the folders it owns, and this device has no removable storage. Turn on Save to Downloads folder above to keep downloads somewhere other apps can reach.';

  @override
  String get saveToDownloadsFolder => 'Save to Downloads folder';

  @override
  String get downloadsVisibleToOtherApps =>
      'Downloads/Moonfin — visible to other apps';

  @override
  String get dangerZone => 'Danger Zone';

  @override
  String get clearAllDownloads => 'Clear All Downloads';

  @override
  String get original => 'Original';

  @override
  String get changeDownloadLocation => 'Change Download Location';

  @override
  String get changeDownloadLocationDescription =>
      'New downloads will be saved to the selected folder. Existing downloads will remain in their current location and can be managed from Storage settings.';

  @override
  String get confirm => 'Confirm';

  @override
  String get cannotWriteToFolder =>
      'Cannot write to selected folder. Please choose a different location or grant storage permissions.';

  @override
  String get saveToDownloadsFolderQuestion => 'Save to Downloads folder?';

  @override
  String get saveToDownloadsFolderDescription =>
      'Downloaded media will be saved to Downloads/Moonfin on your device. These files will be visible to other apps such as your gallery or music player.\n\nExisting downloads will remain in their current location.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Transcoding: Time Remaining Unavailable';

  @override
  String get enable => 'Enable';

  @override
  String get clearAllDownloadsWarning =>
      'This will delete all downloaded media and cannot be undone.';

  @override
  String get clearAll => 'Clear All';

  @override
  String get navigationStyle => 'Navigation Style';

  @override
  String get topBar => 'Top Bar';

  @override
  String get leftSidebar => 'Left Sidebar';

  @override
  String get showShuffleButton => 'Show Shuffle Button';

  @override
  String get showGenresButton => 'Show Genres Button';

  @override
  String get showFavoritesButton => 'Show Favourites Button';

  @override
  String get showLiveTvButton => 'Show Live TV Button';

  @override
  String get showDownloadsButton => 'Show Downloads Button';

  @override
  String get showLibrariesInButton => 'Show Libraries in Toolbar';

  @override
  String get navbarAlwaysExpanded => 'Always Expand Navbar Labels';

  @override
  String get showSeerrButton => 'Show Seerr Button';

  @override
  String get navbarOpacity => 'Navbar Opacity';

  @override
  String get navbarColor => 'Navbar Colour';

  @override
  String get mediaBarOverlayColor => 'Overlay Colour';

  @override
  String get gray => 'Gray';

  @override
  String get darkBlue => 'Dark Blue';

  @override
  String get purple => 'Purple';

  @override
  String get teal => 'Teal';

  @override
  String get navy => 'Navy';

  @override
  String get charcoal => 'Charcoal';

  @override
  String get brown => 'Brown';

  @override
  String get darkRed => 'Dark Red';

  @override
  String get darkGreen => 'Dark Green';

  @override
  String get slate => 'Slate';

  @override
  String get indigo => 'Indigo';

  @override
  String get libraryDisplay => 'Library Display';

  @override
  String get posterLabel => 'Poster';

  @override
  String get thumbnailLabel => 'Thumbnail';

  @override
  String get bannerLabel => 'Banner';

  @override
  String get overridePerLibrarySettings => 'Override Per-Library Settings';

  @override
  String get applyImageTypeToAllLibraries =>
      'Apply image type to all libraries';

  @override
  String get multiServerLibraries => 'Multi-Server Libraries';

  @override
  String get showLibrariesFromAllServers =>
      'Show libraries from all connected servers';

  @override
  String get mergeRecentRowsByType => 'Merge Recent Rows by Type';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Combine separate libraries of the same type for Recently Added and Recently Released home rows.';

  @override
  String get libraryView => 'Library View';

  @override
  String get libraryStyleClassic => 'Classic';

  @override
  String get libraryStyleModern => 'Modern';

  @override
  String get bookLibraryStyleClassic => 'Classic';

  @override
  String get musicLibraryStyleClassic => 'Classic';

  @override
  String get libraryShowLabel => 'Show';

  @override
  String get groupItemsIntoCollections => 'Group Items into Collections';

  @override
  String get hideCollectionAssociatedItems =>
      'Hide Collection associated library items when browsing libraries';

  @override
  String get groupItemsIntoCollectionsDialogTitle => 'Library Grouping Notice';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'To use this setting, please ensure the \"Group movies into collections\" and/or \"Group shows into collections\" Library settings are enabled under your library\'s Display settings on your Jellyfin or Emby server.';

  @override
  String get libraryVisibility => 'Library Visibility';

  @override
  String get libraryVisibilityDescription =>
      'Toggle home page visibility per library. Restart Moonfin for changes to take effect.';

  @override
  String get showInNavigation => 'Show in navigation';

  @override
  String get showInLatestMedia => 'Show in recently added/released media';

  @override
  String get sourceLibraries => 'Source Libraries';

  @override
  String get sourceCollections => 'Source Collections';

  @override
  String get excludedGenres => 'Excluded Genres';

  @override
  String get selectAll => 'Select All';

  @override
  String itemsSelected(int count) {
    return '$count selected';
  }

  @override
  String get mediaBar => 'Media Bar';

  @override
  String get mediaSources => 'Media Sources';

  @override
  String get behavior => 'Behavior';

  @override
  String get seconds => 'seconds';

  @override
  String get mediaBarMode => 'Media Bar Style';

  @override
  String get mediaBarModeDescription =>
      'Choose between various media bar styles, or turn the media bar off';

  @override
  String get mediaBarModeMoonfin => 'Moonfin';

  @override
  String get mediaBarModeMakd => 'MakD';

  @override
  String get mediaBarModeOff => 'Off';

  @override
  String get mediaBarModeBookshelf => 'Bookshelf';

  @override
  String get mediaBarModeGallery => 'Gallery';

  @override
  String get mediaBarModeBanner => 'Banner';

  @override
  String get mediaBarModeAya => 'Aya';

  @override
  String get enableMediaBar => 'Enable Media Bar';

  @override
  String get showFeaturedContentSlideshow =>
      'Show featured content slideshow on home';

  @override
  String get contentType => 'Content Type';

  @override
  String get mediaBarSourceType => 'Source';

  @override
  String get mediaBarSourceRandom => 'Random';

  @override
  String get mediaBarSortOrder => 'Sort Order';

  @override
  String get mediaBarSortRandom => 'Random';

  @override
  String get mediaBarSortDateAddedNewest => 'Date Added (Newest First)';

  @override
  String get mediaBarSortDateAddedOldest => 'Date Added (Oldest First)';

  @override
  String get moviesAndTvShows => 'Movies & TV Shows';

  @override
  String get moviesOnly => 'Movies Only';

  @override
  String get tvShowsOnly => 'TV Shows Only';

  @override
  String get itemCount => 'Item Count';

  @override
  String get noneSelected => 'None selected';

  @override
  String get noneExcluded => 'None excluded';

  @override
  String get autoAdvance => 'Auto Advance';

  @override
  String get autoAdvanceSlides => 'Automatically advance to next slide';

  @override
  String get autoAdvanceInterval => 'Auto Advance Interval';

  @override
  String get trailerPreview => 'Trailer Preview';

  @override
  String get autoPlayTrailers =>
      'Auto-play trailers in the media bar after 3 seconds';

  @override
  String get trailerAudio => 'Trailer Audio';

  @override
  String get enableTrailerAudio => 'Enable audio for trailers in media bar';

  @override
  String get trailerCaptions => 'Trailer Captions';

  @override
  String get trailerCaptionsDescription => 'Show captions on YouTube trailers';

  @override
  String get episodePreview => 'Episode Preview';

  @override
  String get mediaPreview => 'Media Preview';

  @override
  String get episodePreviewDescription =>
      'Play a 30-second inline preview on focused, hovered, or long-pressed cards';

  @override
  String get mediaPreviewDescription =>
      'Play a 30-second inline preview on focused, hovered, or long-pressed cards';

  @override
  String get previewAudio => 'Preview Audio';

  @override
  String get enablePreviewAudio => 'Enable audio for media previews';

  @override
  String get latestMedia => 'Recently Added Media';

  @override
  String get recentlyReleased => 'Recently Released';

  @override
  String get recentlyReleasedSeriesType => 'Recently Released Series Sort By';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Sort Recently Released Series home rows by series, latest season, or latest episode air date';

  @override
  String get myMedia => 'My Media';

  @override
  String get myMediaSmall => 'My Media (Small)';

  @override
  String get continueWatching => 'Continue Watching';

  @override
  String get resumeAudio => 'Resume Audio';

  @override
  String get resumeBooks => 'Resume Books';

  @override
  String get activeRecordings => 'Active Recordings';

  @override
  String get playlists => 'Playlists';

  @override
  String get liveTV => 'Live TV';

  @override
  String get favoriteChannels => 'Favourite Channels';

  @override
  String get resetToDefaults => 'Reset to defaults';

  @override
  String get homeRowPosterSize => 'Home Row Poster Size';

  @override
  String get configureImageTypeForEachRow =>
      'Configure image type for each enabled home row';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'Merge Continue Watching and Next Up';

  @override
  String get combineBothRows => 'Combine both rows into a single home section';

  @override
  String get nextUpMaxDays => 'Max days in Next Up';

  @override
  String get nextUpMaxDaysDescription =>
      'How long a show stays in Next Up after you last watched it';

  @override
  String daysValue(int days) {
    return '$days days';
  }

  @override
  String get fullScreenRows => 'Expanded Home Rows';

  @override
  String get fullScreenRowsDescription => 'Limit home rows to 1 row per screen';

  @override
  String get homeRowsPadding => 'Home Row Padding';

  @override
  String get homeRowsPaddingDescription =>
      'Customize padding between home rows';

  @override
  String get homeRowsExternalLists => 'External Lists';

  @override
  String get perRowSettings => 'Per-Row Settings';

  @override
  String get autoLogin => 'Auto Login';

  @override
  String get lastUser => 'Last User';

  @override
  String get currentUser => 'Current User';

  @override
  String get alwaysAuthenticate => 'Always Authenticate';

  @override
  String get requirePasswordWithToken =>
      'Require password even with stored token';

  @override
  String get confirmExit => 'Confirm Exit';

  @override
  String get showConfirmationBeforeExiting =>
      'Show confirmation before exiting';

  @override
  String get blockContentWithRatings =>
      'Block content with the following ratings:';

  @override
  String get noContentRatingsFound =>
      'No content ratings were found on this server yet.';

  @override
  String get couldNotLoadServerRatings =>
      'Could not load server ratings. Showing saved ratings only.';

  @override
  String get couldNotRefreshRatings =>
      'Could not refresh ratings from server. Showing saved ratings.';

  @override
  String get enablePinCode => 'Enable PIN Code';

  @override
  String get requirePinToAccess => 'Require a PIN to access your account';

  @override
  String get changePin => 'Change PIN';

  @override
  String get setNewPinCode => 'Set a new PIN code';

  @override
  String get removePin => 'Remove PIN';

  @override
  String get removePinProtection => 'Remove PIN code protection';

  @override
  String get screensaver => 'Screensaver';

  @override
  String get inAppScreensaver => 'In-App Screensaver';

  @override
  String get enableBuiltInScreensaver => 'Enable the built-in screensaver';

  @override
  String get mode => 'Mode';

  @override
  String get libraryArt => 'Library Art';

  @override
  String get logo => 'Logo';

  @override
  String get clock => 'Clock';

  @override
  String get timeout => 'Timeout';

  @override
  String minutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get dimmingLevel => 'Dimming Level';

  @override
  String get maxAgeRating => 'Max Age Rating';

  @override
  String get any => 'Any';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'Require Age Rating';

  @override
  String get onlyShowRatedContent => 'Only show rated content';

  @override
  String get displayClockDuringScreensaver =>
      'Display clock during screensaver';

  @override
  String get clockModeStatic => 'Static';

  @override
  String get clockModeBouncing => 'Bouncing';

  @override
  String get screensaverGeneralSettings => 'General Settings';

  @override
  String get screensaverVisualComponents => 'Visual Components';

  @override
  String get screensaverLibraryContent => 'Library Content';

  @override
  String get screensaverBackdrop => 'Backdrop';

  @override
  String get screensaverBackdropBlack => 'Black';

  @override
  String get screensaverBackdropMoonfin => 'Moonfin';

  @override
  String get screensaverBackdropCalm => 'Calm';

  @override
  String get screensaverBackdropNeonPulse => 'Neon Pulse';

  @override
  String get screensaverBackdropAurora => 'Aurora';

  @override
  String get screensaverAdditionalComponent => 'Additional Component';

  @override
  String get screensaverComponentMoonfinLogo => 'Moonfin Logo';

  @override
  String get screensaverComponentRunner => 'Runner';

  @override
  String get screensaverComponentMovement => 'Component Movement';

  @override
  String get screensaverComponentPosition => 'Component Position';

  @override
  String get screensaverComponentSize => 'Component Size';

  @override
  String get screensaverSourceLibrariesDefault => 'All (Default)';

  @override
  String get rottenTomatoesCritics => 'Rotten Tomatoes (Critics)';

  @override
  String get rottenTomatoesAudience => 'Rotten Tomatoes (Audience)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'Metacritic';

  @override
  String get metacriticUser => 'Metacritic (User)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'Letterboxd';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'AniList';

  @override
  String get communityRating => 'Community Rating';

  @override
  String get ratings => 'Ratings';

  @override
  String get additionalRatings => 'Additional Ratings';

  @override
  String get showMdbListAndTmdbRatings => 'Show MDBList and TMDB ratings';

  @override
  String get ratingLabels => 'Rating Labels';

  @override
  String get showLabelsNextToIcons => 'Show labels next to rating icons';

  @override
  String get ratingBadges => 'Rating Badges';

  @override
  String get showDecorativeBadges => 'Show decorative badges behind ratings';

  @override
  String get episodeRatings => 'Episode Ratings';

  @override
  String get showRatingsOnEpisodes => 'Show ratings on individual episodes';

  @override
  String get ratingSources => 'Rating Sources';

  @override
  String get ratingSourcesDescription =>
      'Enable and reorder the rating sources shown throughout the app';

  @override
  String get pluginDetected => 'Plugin Detected';

  @override
  String get pluginNotDetected => 'Plugin Not Detected';

  @override
  String get pluginNotDetectedDescription =>
      'Server plugin is not currently detected. Local settings still use their saved values or built-in defaults.';

  @override
  String get recentRequests => 'Recent Requests';

  @override
  String get recentlyAdded => 'Recently Added';

  @override
  String get trending => 'Trending';

  @override
  String get popularMovies => 'Popular Movies';

  @override
  String get movieGenres => 'Movie Genres';

  @override
  String get upcomingMovies => 'Upcoming Movies';

  @override
  String get studios => 'Studios';

  @override
  String get popularSeries => 'Popular Series';

  @override
  String get seriesGenres => 'Series Genres';

  @override
  String get upcomingSeries => 'Upcoming Series';

  @override
  String get networks => 'Networks';

  @override
  String get tags => 'Tags';

  @override
  String get genresAndTags => 'Genres and Tags';

  @override
  String get seerrDiscoveryRows => 'Seerr Discovery Rows';

  @override
  String get yourWatchlist => 'Your Watchlist';

  @override
  String get resetRowsToDefaults => 'Reset rows to defaults';

  @override
  String get enableSeerr => 'Enable Seerr';

  @override
  String get showSeerrInNavigation =>
      'Show Seerr in navigation (requires server plugin)';

  @override
  String get seerrUnavailable =>
      'Unavailable because server plugin Seerr support is disabled.';

  @override
  String get nsfwFilter => 'NSFW Filter';

  @override
  String get hideAdultContent => 'Hide adult content in results';

  @override
  String get showMissingCollectionItems => 'Show Missing Collection Items';

  @override
  String get showMissingCollectionItemsDesc =>
      'Include missing items on Collection pages';

  @override
  String get showSeerrAvailabilityBadges => 'Show Seerr Availability Badges';

  @override
  String get showSeerrAvailabilityBadgesDescription =>
      'Show the Seerr status on posters and seasons across the app';

  @override
  String get seerrNotificationsSection => 'Notifications';

  @override
  String get seerrNotifyNewRequestsTitle => 'New request notifications';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'Alert me when someone submits a request';

  @override
  String get seerrNotifyLibraryAddedTitle => 'Request updates';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'Approved, declined, and added to your library';

  @override
  String get seerrNotifyIssuesTitle => 'Issue updates';

  @override
  String get seerrNotifyIssuesSubtitle =>
      'New issues, replies, and resolutions';

  @override
  String get seerrNotifyNewMediaTitle => 'New media added';

  @override
  String get seerrNotifyNewMediaSubtitle =>
      'Anything new added to the server library';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get notificationsLibrarySection => 'Library';

  @override
  String get notificationsRecordings => 'Recordings';

  @override
  String get notificationsOtherSection => 'Other';

  @override
  String get quietHoursStart => 'Starts';

  @override
  String get notificationChannelGeneral => 'General';

  @override
  String get notificationChannelIssues => 'Issues';

  @override
  String get notificationChannelRecordings => 'Recordings';

  @override
  String loggedInAs(String username) {
    return 'Logged in as: $username';
  }

  @override
  String get discoverRows => 'Seerr Discovery Page';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Enable rows to see on Seerr main page. Drag to reorder. Custom order syncs with Moonbase.';

  @override
  String get discoverRowsDescription =>
      'Enable rows to see on Seerr main page. Drag to reorder. Custom order syncs with Moonbase.';

  @override
  String get enabled => 'Enabled';

  @override
  String get hidden => 'Hidden';

  @override
  String get aboutTitle => 'About';

  @override
  String versionValue(String version) {
    return 'Version $version';
  }

  @override
  String get openSourceLicenses => 'Open Source Licenses';

  @override
  String get sourceCode => 'Source Code';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'Check for Updates Now';

  @override
  String get checksLatestDesktopRelease =>
      'Checks latest desktop release for this platform';

  @override
  String get youAreUpToDate => 'You are up to date.';

  @override
  String get couldNotCheckForUpdates =>
      'Could not check for updates right now.';

  @override
  String get noCompatibleUpdate =>
      'No compatible update package found for this platform.';

  @override
  String get updateChecksNotSupported =>
      'Update checks are not supported on this platform.';

  @override
  String get updateNotificationsDisabled =>
      'Update notifications are disabled.';

  @override
  String get pleaseWaitBeforeChecking => 'Please wait before checking again.';

  @override
  String get latestUpdateAlreadyShown => 'Latest update was already shown.';

  @override
  String get updateAvailable => 'Update available.';

  @override
  String updateAvailableVersion(String version) {
    return 'Update available: v$version';
  }

  @override
  String get updateNotifications => 'Update Notifications';

  @override
  String get showWhenUpdatesAvailable => 'Show when updates are available';

  @override
  String updateAvailableTitle(String version) {
    return 'v$version Available';
  }

  @override
  String get readReleaseNotes => 'Read Release Notes';

  @override
  String get downloadingUpdate => 'Downloading update…';

  @override
  String get updateDownloadFailed =>
      'Update download failed. Please try again.';

  @override
  String get openReleasesPage => 'Open Releases Page';

  @override
  String get navigation => 'Navigation';

  @override
  String get watchedIndicatorsBackdrops => 'Watched indicators, backdrops';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'Focus colour, watched indicators, backdrops';

  @override
  String get navbarStyleToolbarAppearance =>
      'Navbar style, toolbar buttons, appearance';

  @override
  String get featuredContentAppearance => 'Featured content, appearance';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'Image cache limit';

  @override
  String get clearImageCache => 'Clear image cache';

  @override
  String get imageCacheCleared => 'Image cache cleared';

  @override
  String get clear => 'Clear';

  @override
  String get browse => 'Browse';

  @override
  String get noResults => 'No results';

  @override
  String get seerrAvailableStatus => 'Available';

  @override
  String get seerrRequestedStatus => 'Requested';

  @override
  String get seerrDownloading => 'Downloading';

  @override
  String seerrDownloadingSize(String done, String total) {
    return 'Downloading · $done / $total';
  }

  @override
  String seerrDownloadedOfTotal(String done, String total) {
    return '$done / $total';
  }

  @override
  String seerrPercentValue(int percent) {
    return '$percent%';
  }

  @override
  String seerrDownloadingPercent(int percent) {
    return 'Downloading · $percent%';
  }

  @override
  String get seerrImportingStatus => 'Importing';

  @override
  String get seerrDownloadFailed => 'Download failed';

  @override
  String itemsCount(int count) {
    return '$count Items';
  }

  @override
  String get seerrSettings => 'Seerr Settings';

  @override
  String get requestMore => 'Request More';

  @override
  String get requestMore4k => 'Request More in 4K';

  @override
  String get request => 'Request';

  @override
  String get request4k => 'Request 4K';

  @override
  String get requested4k => '4K Requested';

  @override
  String get cancelRequest => 'Cancel Request';

  @override
  String get cancelRequest4k => 'Cancel 4K Request';

  @override
  String get playInMoonfin => 'Play in Moonfin';

  @override
  String get requestedByLabel => 'Requested by';

  @override
  String requestedByName(String name) {
    return 'Requested by $name';
  }

  @override
  String get manageRequests => 'Manage Requests';

  @override
  String get watchlist => 'Watchlist';

  @override
  String get onWatchlist => 'On Watchlist';

  @override
  String get approve => 'Approve';

  @override
  String get declineAction => 'Decline';

  @override
  String get similar => 'Similar';

  @override
  String get recommendations => 'Recommendations';

  @override
  String cancelRequestForTitle(String title) {
    return 'Cancel request for \"$title\"?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return 'Cancel $count requests for \"$title\"?';
  }

  @override
  String get keep => 'Keep';

  @override
  String get itemNotFoundInLibrary => 'Item not found in your Moonfin library';

  @override
  String get errorSearchingLibrary => 'Error searching library';

  @override
  String budgetAmount(String amount) {
    return 'Budget: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'Revenue: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return 'Request $type';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Request 4K $type';
  }

  @override
  String get submitRequest => 'Submit Request';

  @override
  String get allSeasons => 'All Seasons';

  @override
  String get seerrSeriesContinuing =>
      'Series Continuing · Future Seasons Can Be Requested';

  @override
  String get advancedOptions => 'Advanced Options';

  @override
  String get noServiceServersConfigured => 'No service servers configured';

  @override
  String get server => 'Server';

  @override
  String get qualityProfile => 'Quality Profile';

  @override
  String get rootFolder => 'Root Folder';

  @override
  String get showMore => 'Show More';

  @override
  String get appearances => 'Appearances';

  @override
  String get crewSection => 'Crew';

  @override
  String get noRequests => 'No requests';

  @override
  String get pendingStatus => 'Pending';

  @override
  String get declinedStatus => 'Declined';

  @override
  String get partiallyAvailable => 'Partially Available';

  @override
  String get downloadingStatus => 'Downloading';

  @override
  String get approvedStatus => 'Approved';

  @override
  String get notRequestedStatus => 'Not Requested';

  @override
  String get blocklistedStatus => 'Blocklisted';

  @override
  String get deletedStatus => 'Deleted';

  @override
  String get failedStatus => 'Failed';

  @override
  String get processingStatus => 'Processing';

  @override
  String modifiedByName(String name) {
    return 'Modified by $name';
  }

  @override
  String get completedStatus => 'Completed';

  @override
  String get requestErrorDuplicate => 'This title was already requested';

  @override
  String get requestErrorQuota => 'Request limit reached';

  @override
  String get requestErrorBlocklisted => 'This title is blocklisted';

  @override
  String get requestErrorNoSeasons => 'No seasons left to request';

  @override
  String get requestErrorPermission =>
      'You don\'t have permission to make this request';

  @override
  String get seerrRequestsTitle => 'Requests';

  @override
  String get seerrIssuesTitle => 'Issues';

  @override
  String get sortNewest => 'Newest';

  @override
  String get sortLastModified => 'Last Modified';

  @override
  String get noIssues => 'No issues';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return '$remaining of $limit movie requests remaining';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return '$remaining of $limit season requests remaining';
  }

  @override
  String partOfCollectionName(String name) {
    return 'Part of $name';
  }

  @override
  String get viewCollection => 'View Collection';

  @override
  String get requestCollection => 'Request Collection';

  @override
  String requestMoviesCount(int count) {
    return 'Request $count movies';
  }

  @override
  String requestingProgress(int current, int total) {
    return 'Requesting $current of $total…';
  }

  @override
  String requestedMoviesCount(int count) {
    return 'Requested $count movies';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return 'Requested $ok of $total movies';
  }

  @override
  String get reportIssue => 'Report Issue';

  @override
  String get issueTypeVideo => 'Video';

  @override
  String get issueTypeAudio => 'Audio';

  @override
  String get whatsWrong => 'What\'s wrong?';

  @override
  String get allEpisodes => 'All Episodes';

  @override
  String get episode => 'Episode';

  @override
  String get openStatus => 'Open';

  @override
  String get resolvedStatus => 'Resolved';

  @override
  String get resolveAction => 'Resolve';

  @override
  String get reopenAction => 'Reopen';

  @override
  String reportedByName(String name) {
    return 'Reported by $name';
  }

  @override
  String commentsCount(int count) {
    return '$count comments';
  }

  @override
  String get addComment => 'Add a comment';

  @override
  String get deleteIssueConfirm => 'Delete this issue?';

  @override
  String get submitReport => 'Submit Report';

  @override
  String get tmdbScore => 'TMDB Score';

  @override
  String get releaseDateLabel => 'Release Date';

  @override
  String get firstAirDateLabel => 'First Air Date';

  @override
  String get revenueLabel => 'Revenue';

  @override
  String get runtimeLabel => 'Runtime';

  @override
  String get budgetLabel => 'Budget';

  @override
  String get originalLanguageLabel => 'Original Language';

  @override
  String get seasonsLabel => 'Seasons';

  @override
  String get episodesLabel => 'Episodes';

  @override
  String get access => 'Access';

  @override
  String get add => 'Add';

  @override
  String get address => 'Address';

  @override
  String get analytics => 'Analytics';

  @override
  String get catalog => 'Catalog';

  @override
  String get content => 'Content';

  @override
  String get copy => 'Copy';

  @override
  String get create => 'Create';

  @override
  String get disable => 'Disable';

  @override
  String get done => 'Done';

  @override
  String get edit => 'Edit';

  @override
  String get encoding => 'Encoding';

  @override
  String get error => 'Error';

  @override
  String get forward => 'Forward';

  @override
  String get general => 'General';

  @override
  String get go => 'Go';

  @override
  String get install => 'Install';

  @override
  String get installed => 'Installed';

  @override
  String get interval => 'Interval';

  @override
  String get name => 'Name';

  @override
  String get networking => 'Networking';

  @override
  String get next => 'Next';

  @override
  String get path => 'Path';

  @override
  String get paused => 'Paused';

  @override
  String get permissions => 'Permissions';

  @override
  String get processing => 'Processing';

  @override
  String get profile => 'Profile';

  @override
  String get provider => 'Provider';

  @override
  String get refresh => 'Refresh';

  @override
  String get remote => 'Remote';

  @override
  String get rename => 'Rename';

  @override
  String get revoke => 'Revoke';

  @override
  String get role => 'Role';

  @override
  String get root => 'Root';

  @override
  String get run => 'Run';

  @override
  String get search => 'Search';

  @override
  String get select => 'Select';

  @override
  String get send => 'Send';

  @override
  String get sessions => 'Sessions';

  @override
  String get set => 'Set';

  @override
  String get status => 'Status';

  @override
  String get stop => 'Stop';

  @override
  String get streaming => 'Streaming';

  @override
  String get time => 'Time';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'Uninstall';

  @override
  String get up => 'Up';

  @override
  String get update => 'Update';

  @override
  String get upload => 'Upload';

  @override
  String get unmute => 'Unmute';

  @override
  String get mute => 'Mute';

  @override
  String get branding => 'Branding';

  @override
  String get adminDrawerDashboard => 'Dashboard';

  @override
  String get adminDrawerAnalytics => 'Analytics';

  @override
  String get adminDrawerSettings => 'Settings';

  @override
  String get adminDrawerBranding => 'Branding';

  @override
  String get adminDrawerUsers => 'Users';

  @override
  String get adminDrawerLibraries => 'Libraries';

  @override
  String get adminDrawerDisplay => 'Display';

  @override
  String get adminDrawerMetadata => 'Metadata';

  @override
  String get adminDrawerNfo => 'NFO Settings';

  @override
  String get adminDrawerTranscoding => 'Transcoding';

  @override
  String get adminDrawerResume => 'Resume';

  @override
  String get adminDrawerStreaming => 'Streaming';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'Devices';

  @override
  String get adminDrawerActivity => 'Activity';

  @override
  String get adminDrawerNetworking => 'Networking';

  @override
  String get adminDrawerApiKeys => 'API Keys';

  @override
  String get adminDrawerBackups => 'Backups';

  @override
  String get adminDrawerLogs => 'Logs';

  @override
  String get adminDrawerScheduledTasks => 'Scheduled Tasks';

  @override
  String get adminDrawerPlugins => 'Plugins';

  @override
  String get adminDrawerRepositories => 'Repositories';

  @override
  String get adminDrawerLiveTv => 'Live TV';

  @override
  String get adminExitTooltip => 'Exit Admin';

  @override
  String get adminEmbyConnect => 'Emby Connect';

  @override
  String get adminExternalIdTypeArtist => 'Artist';

  @override
  String get adminExternalIdTypeAlbumArtist => 'Album Artist';

  @override
  String get adminExternalIdTypeBook => 'Book';

  @override
  String get adminImageTypeMenu => 'Menu';

  @override
  String get adminMetadataFieldArtists => 'Artists';

  @override
  String get adminMetadataFieldAlbum => 'Album';

  @override
  String get adminMetadataSectionRatings => 'Ratings';

  @override
  String get adminLiveTvTabRecordings => 'Recordings';

  @override
  String get adminPlayMethodDirectPlay => 'Direct playing';

  @override
  String get adminLogLevelNone => 'None';

  @override
  String get adminTaskResultFailed => 'Failed';

  @override
  String get adminLogWatch => 'Watch';

  @override
  String get adminGroupOverview => 'Overview';

  @override
  String get adminGroupLibrary => 'Library';

  @override
  String get adminGroupPlayback => 'Playback';

  @override
  String get adminGroupPeople => 'People';

  @override
  String get adminDashboardLoadFailed => 'Failed to load dashboard';

  @override
  String get adminMediaOverview => 'Media Overview';

  @override
  String get adminMediaTotalsError => 'Could not load server media totals.';

  @override
  String get adminMediaOverviewSubtitle =>
      'A quick read on how much content is on this server.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'Plugin updates available: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'Plugins requiring restart: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'Failed scheduled tasks: $count';
  }

  @override
  String get analyticsMediaDistribution => 'Media Distribution';

  @override
  String get analyticsVideoCodecs => 'Video Codecs';

  @override
  String get analyticsAudioCodecs => 'Audio Codecs';

  @override
  String get analyticsContainers => 'Containers';

  @override
  String get analyticsTopGenres => 'Top Genres';

  @override
  String get analyticsReleaseYears => 'Release Years';

  @override
  String get analyticsContentRatings => 'Content Ratings';

  @override
  String get analyticsRuntimeBuckets => 'Runtime Buckets';

  @override
  String get analyticsFileFormats => 'File Formats';

  @override
  String get analyticsNoData => 'No Data Available.';

  @override
  String get adminServerInfo => 'Server Info';

  @override
  String get adminRestartPending => 'Restart Pending';

  @override
  String get adminServerPaths => 'Server Paths';

  @override
  String get adminServerActions => 'Server Actions';

  @override
  String get adminRestartServer => 'Restart Server';

  @override
  String get adminShutdownServer => 'Shutdown Server';

  @override
  String get adminLibraryScanStarted => 'Library scan started';

  @override
  String errorGeneric(String error) {
    return 'Error: $error';
  }

  @override
  String get adminServerRebootInProgress => 'Server reboot in progress';

  @override
  String get adminServerRebootMessage =>
      'Server reboot in progress, please restart Moonfin';

  @override
  String get adminActiveSessions => 'Active Sessions';

  @override
  String get adminSessionsLoadFailed => 'Failed to load sessions';

  @override
  String get adminNoActiveSessions => 'No active sessions';

  @override
  String get adminRecentActivity => 'Recent Activity';

  @override
  String get adminNoRecentActivity => 'No recent activity';

  @override
  String adminCommandFailed(String error) {
    return 'Command failed: $error';
  }

  @override
  String get adminSendMessage => 'Send Message';

  @override
  String get adminMessageTextHint => 'Message text';

  @override
  String get adminSetVolume => 'Set Volume';

  @override
  String get sessionPrev => 'Prev';

  @override
  String get sessionRewind => 'Rewind';

  @override
  String get sessionForward => 'Forward';

  @override
  String get sessionNext => 'Next';

  @override
  String get sessionVolumeDown => 'Vol –';

  @override
  String get sessionVolumeUp => 'Vol +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'Now Playing';

  @override
  String get volume => 'Volume';

  @override
  String get actions => 'Actions';

  @override
  String get videoCodec => 'Video Codec';

  @override
  String get audioCodec => 'Audio Codec';

  @override
  String get hwAccel => 'HW Accel';

  @override
  String get completion => 'Completion';

  @override
  String get adminClearDates => 'Clear dates';

  @override
  String get adminActivitySeverityAll => 'All severities';

  @override
  String get adminActivityDateRange => 'Date range';

  @override
  String adminActivityLoadFailed(String error) {
    return 'Failed to load activity log: $error';
  }

  @override
  String get adminNoActivityEntries => 'No activity entries';

  @override
  String get adminEditDeviceName => 'Edit Device Name';

  @override
  String get adminCustomName => 'Custom Name';

  @override
  String get adminDeviceNameUpdated => 'Device name updated';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'Failed to update device: $error';
  }

  @override
  String get adminDeleteDevice => 'Delete Device';

  @override
  String get adminDeviceDeleted => 'Device deleted';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'Failed to delete device: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'Remove device \"$name\"? The user will need to sign in again on this device.';
  }

  @override
  String get adminDeleteAllDevices => 'Delete all devices';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return 'Remove $count devices? Affected users will need to sign in again. Your current device is not affected.';
  }

  @override
  String get adminDevicesDeletedAll => 'Devices removed';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'Removed some devices; $count could not be removed.';
  }

  @override
  String get adminDevicesLoadFailed => 'Failed to load devices';

  @override
  String get adminSearchDevices => 'Search devices';

  @override
  String get adminThisDevice => 'This Device';

  @override
  String get adminEditName => 'Edit Name';

  @override
  String get adminLibrariesLoadFailed => 'Failed to load libraries';

  @override
  String get adminNoLibraries => 'No libraries configured';

  @override
  String get adminScanAllLibraries => 'Scan All Libraries';

  @override
  String get adminAddLibrary => 'Add Library';

  @override
  String adminScanFailed(String error) {
    return 'Failed to start scan: $error';
  }

  @override
  String get adminRenameLibrary => 'Rename Library';

  @override
  String get adminNewName => 'New name';

  @override
  String adminLibraryRenamed(String name) {
    return 'Library renamed to \"$name\"';
  }

  @override
  String adminRenameFailed(String error) {
    return 'Failed to rename: $error';
  }

  @override
  String get adminDeleteLibrary => 'Delete Library';

  @override
  String adminLibraryDeleted(String name) {
    return 'Library \"$name\" deleted';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'Failed to delete library: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'Failed to add path: $error';
  }

  @override
  String get adminRemovePath => 'Remove Path';

  @override
  String adminRemovePathConfirm(String path) {
    return 'Remove \"$path\" from this library?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'Failed to remove path: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'Failed to load library';

  @override
  String get adminNoMediaPaths => 'No media paths configured';

  @override
  String get adminAddPath => 'Add Path';

  @override
  String get adminBrowseFilesystem => 'Browse server filesystem:';

  @override
  String get adminPreferredMetadataLanguage => 'Preferred metadata language';

  @override
  String get adminMetadataLanguageHint => 'e.g. en, de, fr';

  @override
  String get adminMetadataCountryCode => 'Metadata country code';

  @override
  String get adminMetadataCountryHint => 'e.g. US, DE, FR';

  @override
  String get adminLibraryTabPaths => 'Paths';

  @override
  String get adminLibraryTabOptions => 'Options';

  @override
  String get adminLibraryTabDownloaders => 'Downloaders';

  @override
  String get adminLibMetadataSavers => 'Metadata savers';

  @override
  String get adminLibSubtitleDownloaders => 'Subtitle downloaders';

  @override
  String get adminLibLyricDownloaders => 'Lyric downloaders';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'Metadata downloaders: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'Image fetchers: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'This server exposes no downloaders for this library type.';

  @override
  String get adminLibrarySectionGeneral => 'General';

  @override
  String get adminLibrarySectionMetadata => 'Metadata';

  @override
  String get adminLibrarySectionEmbedded => 'Embedded Info';

  @override
  String get adminLibrarySectionSubtitles => 'Subtitles';

  @override
  String get adminLibrarySectionImages => 'Images';

  @override
  String get adminLibrarySectionSeries => 'Series';

  @override
  String get adminLibrarySectionMusic => 'Music';

  @override
  String get adminLibrarySectionMovies => 'Movies';

  @override
  String get adminLibRealtimeMonitor => 'Enable real-time monitoring';

  @override
  String get adminLibRealtimeMonitorHint =>
      'Detect file changes and process them automatically.';

  @override
  String get adminLibEnablePhotos => 'Display photos';

  @override
  String get adminLibSaveLocalMetadata => 'Save artwork into media folders';

  @override
  String get adminLibRefreshInterval => 'Automatic metadata refresh';

  @override
  String get adminLibRefreshNever => 'Never';

  @override
  String get adminLibDefault => 'Default';

  @override
  String get adminLibDisplayTitle => 'Display';

  @override
  String get adminLibDisplaySection => 'Library display';

  @override
  String get adminLibFolderView =>
      'Display a folder view to show plain media folders';

  @override
  String get adminLibSpecialsInSeasons =>
      'Display specials within seasons they aired in';

  @override
  String get adminLibGroupMovies => 'Group movies into collections';

  @override
  String get adminLibGroupShows => 'Group shows into collections';

  @override
  String get adminLibExternalSuggestions =>
      'Show external content in suggestions';

  @override
  String get adminLibDateAddedSection => 'Date added behavior';

  @override
  String get adminLibDateAddedLabel => 'Use date added from';

  @override
  String get adminLibDateAddedImport => 'Date scanned into the library';

  @override
  String get adminLibDateAddedFile => 'Date the file was created';

  @override
  String get adminLibMetadataTitle => 'Metadata and Images';

  @override
  String get adminLibMetadataLangSection => 'Preferred metadata language';

  @override
  String get adminLibChaptersSection => 'Chapters';

  @override
  String get adminLibDummyChapterDuration => 'Dummy chapter duration (seconds)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'Length of chapters generated for media that has none. Set to 0 to disable.';

  @override
  String get adminLibChapterImageResolution => 'Chapter image resolution';

  @override
  String get adminLibNfoTitle => 'NFO Settings';

  @override
  String get adminLibNfoHelp =>
      'NFO metadata is compatible with Kodi and similar clients. Settings apply to all libraries that save NFO metadata.';

  @override
  String get adminLibKodiUser => 'User to store watch data for in NFO files';

  @override
  String get adminLibSaveImagePaths => 'Save image paths within NFO files';

  @override
  String get adminLibPathSubstitution =>
      'Enable path substitution for NFO image paths';

  @override
  String get adminLibExtraThumbs =>
      'Copy extra fan art images into an extra thumbs folder';

  @override
  String get adminLibNone => 'None';

  @override
  String adminLibRefreshDays(int days) {
    return '$days days';
  }

  @override
  String get adminLibEmbeddedTitles => 'Use embedded titles';

  @override
  String get adminLibEmbeddedExtrasTitles => 'Use embedded titles for extras';

  @override
  String get adminLibEmbeddedEpisodeInfos => 'Use embedded episode information';

  @override
  String get adminLibAllowEmbeddedSubtitles => 'Allow embedded subtitles';

  @override
  String get adminLibEmbeddedAllowAll => 'Allow all';

  @override
  String get adminLibEmbeddedAllowText => 'Text only';

  @override
  String get adminLibEmbeddedAllowImage => 'Image only';

  @override
  String get adminLibEmbeddedAllowNone => 'None';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'Skip download if embedded subtitles are present';

  @override
  String get adminLibSkipIfAudioMatches =>
      'Skip download if the audio track matches the download language';

  @override
  String get adminLibRequirePerfectMatch => 'Require a perfect subtitle match';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'Save subtitles into media folders';

  @override
  String get adminLibChapterImageExtraction => 'Extract chapter images';

  @override
  String get adminLibChapterImagesDuringScan =>
      'Extract chapter images during the library scan';

  @override
  String get adminLibTrickplayExtraction => 'Enable trickplay image extraction';

  @override
  String get adminLibTrickplayDuringScan =>
      'Extract trickplay images during the library scan';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'Save trickplay images into media folders';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'Automatically merge series that are spread across multiple folders';

  @override
  String get adminLibSeasonZeroName => 'Season zero display name';

  @override
  String get adminLibLufsScan => 'Enable LUFS scan for audio normalisation';

  @override
  String get adminLibPreferNonstandardArtist =>
      'Prefer non-standard artists tag';

  @override
  String get adminLibAutoAddToCollection =>
      'Automatically add movies to collections';

  @override
  String get adminLibraryNameRequired => 'Library name is required';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'Failed to create library: $error';
  }

  @override
  String get adminLibraryName => 'Library Name';

  @override
  String get adminSelectedPaths => 'Selected Paths:';

  @override
  String get adminCreateLibrary => 'Create Library';

  @override
  String get paths => 'Paths:';

  @override
  String get adminDisableUser => 'Disable User';

  @override
  String get adminEnableUser => 'Enable User';

  @override
  String adminDisableUserConfirm(String name) {
    return 'Disable $name? They will not be able to sign in.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return 'Enable $name? They will be able to sign in again.';
  }

  @override
  String adminUserDisabled(String name) {
    return 'User \"$name\" disabled';
  }

  @override
  String adminUserEnabled(String name) {
    return 'User \"$name\" enabled';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'Failed to update user policy: $error';
  }

  @override
  String get adminUsersLoadFailed => 'Failed to load users';

  @override
  String get adminSearchUsers => 'Search users';

  @override
  String get adminEditUser => 'Edit User';

  @override
  String get adminAddUser => 'Add User';

  @override
  String adminUserCreateFailed(String error) {
    return 'Failed to create user: $error';
  }

  @override
  String get adminCreateUser => 'Create User';

  @override
  String get adminPasswordOptional => 'Password (optional)';

  @override
  String get adminUsernameRequired => 'Username cannot be empty';

  @override
  String adminSaveFailed(String error) {
    return 'Failed to save: $error';
  }

  @override
  String get adminPasswordsMismatch => 'Passwords do not match';

  @override
  String adminFailed(String error) {
    return 'Failed: $error';
  }

  @override
  String get adminUserLoadFailed => 'Failed to load user';

  @override
  String get adminDeleteUser => 'Delete User';

  @override
  String get admin => 'Admin';

  @override
  String get adminFullAccessWarning =>
      'Administrators have complete access to the server. Grant with caution.';

  @override
  String get administrator => 'Administrator';

  @override
  String get adminHiddenUser => 'Hidden user';

  @override
  String get adminAllowMediaPlayback => 'Allow media playback';

  @override
  String get adminAllowAudioTranscoding => 'Allow audio transcoding';

  @override
  String get adminAllowVideoTranscoding => 'Allow video transcoding';

  @override
  String get adminAllowRemuxing => 'Allow remuxing';

  @override
  String get adminForceRemoteTranscoding => 'Force remote source transcoding';

  @override
  String get adminAllowContentDownloading => 'Allow content downloading';

  @override
  String get adminAllowPublicSharing => 'Allow public sharing';

  @override
  String get adminAllowRemoteControl => 'Allow remote control of other users';

  @override
  String get adminAllowSharedDeviceControl => 'Allow shared device control';

  @override
  String get adminAllowRemoteAccess => 'Allow remote access';

  @override
  String get adminLeaveEmptyNoLimit => 'Leave empty for no limit';

  @override
  String get adminMaxActiveSessions => 'Max active sessions';

  @override
  String get adminAllowLiveTvAccess => 'Allow Live TV access';

  @override
  String get adminAllowLiveTvManagement => 'Allow Live TV management';

  @override
  String get adminAllowCollectionManagement => 'Allow collection management';

  @override
  String get adminAllowSubtitleManagement => 'Allow subtitle management';

  @override
  String get adminAllowLyricManagement => 'Allow lyric management';

  @override
  String get adminEnableAllLibraryAccess => 'Enable access to all libraries';

  @override
  String get adminChangePassword => 'Change Password';

  @override
  String get adminNewPassword => 'New Password';

  @override
  String get adminConfirmPassword => 'Confirm Password';

  @override
  String get adminSetPassword => 'Set Password';

  @override
  String get adminResetPassword => 'Reset Password';

  @override
  String get adminPasswordReset => 'Password reset';

  @override
  String get adminPasswordUpdated => 'Password updated';

  @override
  String get adminUserSettings => 'User Settings';

  @override
  String get adminLibraryAccess => 'Library Access';

  @override
  String get adminEnableAllDevices => 'Enable access to all devices';

  @override
  String get adminEnableAllChannels => 'Enable access to all channels';

  @override
  String get adminParentalControl => 'Parental Control';

  @override
  String get adminMaxParentalRating => 'Maximum allowed parental rating';

  @override
  String get adminMaxParentalRatingHint =>
      'Content with a higher rating will be hidden from this user.';

  @override
  String get adminParentalRatingNone => 'None';

  @override
  String get adminBlockUnratedItems =>
      'Block items with no or unrecognized rating information';

  @override
  String get adminUnratedBook => 'Books';

  @override
  String get adminUnratedChannelContent => 'Channels';

  @override
  String get adminUnratedLiveTvChannel => 'Live TV';

  @override
  String get adminUnratedMovie => 'Movies';

  @override
  String get adminUnratedMusic => 'Music';

  @override
  String get adminUnratedTrailer => 'Trailers';

  @override
  String get adminUnratedSeries => 'Shows';

  @override
  String get adminAccessSchedules => 'Access Schedules';

  @override
  String get adminAccessSchedulesHint =>
      'Allow access only during the scheduled times below. Access is allowed all day when no schedule is set.';

  @override
  String get adminAddSchedule => 'Add Schedule';

  @override
  String get adminScheduleDay => 'Day';

  @override
  String get adminScheduleStart => 'Start';

  @override
  String get adminScheduleEnd => 'End';

  @override
  String get adminDayEveryday => 'Every day';

  @override
  String get adminDayWeekday => 'Weekday';

  @override
  String get adminDayWeekend => 'Weekend';

  @override
  String get adminDaySunday => 'Sunday';

  @override
  String get adminDayMonday => 'Monday';

  @override
  String get adminDayTuesday => 'Tuesday';

  @override
  String get adminDayWednesday => 'Wednesday';

  @override
  String get adminDayThursday => 'Thursday';

  @override
  String get adminDayFriday => 'Friday';

  @override
  String get adminDaySaturday => 'Saturday';

  @override
  String get adminAllowedTags => 'Allowed tags';

  @override
  String get adminAllowedTagsHint =>
      'Only content with these tags is shown. Leave empty to allow all.';

  @override
  String get adminBlockedTags => 'Blocked tags';

  @override
  String get adminBlockedTagsHint =>
      'Content with these tags is hidden from this user.';

  @override
  String get adminAddTag => 'Add tag';

  @override
  String get adminAuthProvider => 'Authentication provider';

  @override
  String get adminPasswordResetProvider => 'Password reset provider';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'Maximum failed login attempts before lockout';

  @override
  String get adminLoginAttemptsHint =>
      'Set to 0 for the default, or -1 to disable lockout.';

  @override
  String get adminSyncPlayAccess => 'SyncPlay access';

  @override
  String get adminSyncPlayCreateAndJoin => 'Allow creating and joining groups';

  @override
  String get adminSyncPlayJoin => 'Allow joining groups';

  @override
  String get adminSyncPlayNone => 'No access';

  @override
  String get adminContentDeletionFolders => 'Allow content deletion from';

  @override
  String get adminResetPasswordWarning =>
      'This will remove the password. The user will be able to log in without a password.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'Server returned HTTP $status';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'Are you sure you want to delete $name?';
  }

  @override
  String adminUserDeleted(String name) {
    return 'User \"$name\" deleted';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'Failed to delete user: $error';
  }

  @override
  String get adminCreateApiKey => 'Create API Key';

  @override
  String get adminAppName => 'App name';

  @override
  String get adminApiKeyCreated => 'API Key Created';

  @override
  String get adminApiKeyCreatedNoToken =>
      'Key created successfully. The server did not return the token. Check server API keys.';

  @override
  String get adminKeyCopied => 'Key copied to clipboard';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'Failed to create key: $error';
  }

  @override
  String get adminKeyTokenMissing => 'Key token missing from server response';

  @override
  String get adminRevokeApiKey => 'Revoke API Key';

  @override
  String adminRevokeKeyConfirm(String name) {
    return 'Revoke key for $name?';
  }

  @override
  String get adminApiKeyRevoked => 'API key revoked';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'Failed to revoke key: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'Failed to load API keys';

  @override
  String get adminApiKeysTitle => 'API Keys';

  @override
  String get adminCreateKey => 'Create Key';

  @override
  String get adminNoApiKeys => 'No API keys found';

  @override
  String get adminUnknownApp => 'Unknown App';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'Token: $token\\nCreated: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'Create Backup';

  @override
  String get adminBackupDatabase => 'Database';

  @override
  String get adminBackupDatabaseAlways => 'Always included';

  @override
  String get adminBackupMetadata => 'Metadata';

  @override
  String get adminBackupSubtitles => 'Subtitles';

  @override
  String get adminBackupTrickplay => 'Trickplay images';

  @override
  String get adminCreatingBackup => 'Creating backup…';

  @override
  String get adminBackupCreated => 'Backup created successfully';

  @override
  String adminBackupCreateFailed(String error) {
    return 'Failed to create backup: $error';
  }

  @override
  String get adminBackupPathMissing => 'Backup path missing in server response';

  @override
  String adminBackupManifest(String name) {
    return 'Manifest: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'Failed to load manifest: $error';
  }

  @override
  String get adminConfirmRestore => 'Confirm Restore';

  @override
  String get adminRestoringBackup => 'Restoring backup…';

  @override
  String adminRestoreFailed(String error) {
    return 'Failed to restore backup: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'Failed to load backups';

  @override
  String get adminCreateBackup => 'Create Backup';

  @override
  String get adminNoBackups => 'No backups found';

  @override
  String get adminViewDetails => 'View Details';

  @override
  String get restore => 'Restore';

  @override
  String get adminLogsLoadFailed => 'Failed to load server logs';

  @override
  String get adminNoLogFiles => 'No log files found';

  @override
  String get adminLogCopied => 'Log copied to clipboard';

  @override
  String get adminSaveLogFile => 'Save log file';

  @override
  String adminSavedTo(String path) {
    return 'Saved to $path';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'Failed to save file: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return 'Failed to load $fileName';
  }

  @override
  String get adminSearchInLog => 'Search in log';

  @override
  String get adminNoMatchingLines => 'No matching lines';

  @override
  String adminTasksLoadFailed(String error) {
    return 'Failed to load tasks: $error';
  }

  @override
  String get adminNoScheduledTasks => 'No scheduled tasks found';

  @override
  String get adminNoTasksMatchFilter => 'No tasks match the current filter';

  @override
  String adminTaskStartFailed(String error) {
    return 'Failed to start task: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'Failed to stop task: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'Failed to load task: $error';
  }

  @override
  String get adminRunNow => 'Run Now';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'Failed to remove trigger: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'Failed to add trigger: $error';
  }

  @override
  String get adminLastExecution => 'Last Execution';

  @override
  String get adminTriggers => 'Triggers';

  @override
  String get adminAddTrigger => 'Add Trigger';

  @override
  String get adminNoTriggers => 'No triggers configured';

  @override
  String get adminTriggerType => 'Trigger Type';

  @override
  String get adminNoLimit => 'No limit';

  @override
  String adminHours(String hours) {
    return '$hours hour(s)';
  }

  @override
  String get adminDayOfWeek => 'Day of week';

  @override
  String get adminSearchPlugins => 'Search plugins…';

  @override
  String adminPluginToggleFailed(String error) {
    return 'Failed to toggle plugin: $error';
  }

  @override
  String get adminUninstallPlugin => 'Uninstall Plugin';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'Are you sure you want to uninstall \"$name\"?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'Failed to uninstall plugin: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'Failed to install package: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'Failed to install update: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'Failed to load plugins: $error';
  }

  @override
  String get adminNoPluginsMatchSearch => 'No plugins match your search';

  @override
  String get adminNoPluginsInstalled => 'No plugins installed';

  @override
  String adminInstallUpdate(String version) {
    return 'Install update (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'Failed to load catalog: $error';
  }

  @override
  String get adminNoPackagesMatchSearch => 'No packages match your search';

  @override
  String get adminNoPackagesAvailable => 'No packages available';

  @override
  String get adminExperimentalIntegration => 'Experimental Integration';

  @override
  String get adminExperimentalWarning =>
      'Plugin settings integration is still experimental. Some settings pages may not render correctly.';

  @override
  String get continueAction => 'Continue';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return '\"$name\" will be removed after server restart';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'Failed to uninstall: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return 'Updating \"$name\" to v$version…';
  }

  @override
  String adminPluginLoadFailed(String error) {
    return 'Failed to load plugin: $error';
  }

  @override
  String get adminPluginNotFound => 'Plugin not found';

  @override
  String adminPluginVersion(String version) {
    return 'Version $version';
  }

  @override
  String get adminEnablePlugin => 'Enable Plugin';

  @override
  String get adminPluginSettingsPage => 'Plugin settings page';

  @override
  String get adminRevisionHistory => 'Revision History';

  @override
  String get adminNoChangelog => 'No changelog available.';

  @override
  String get adminRemoveRepository => 'Remove Repository';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'Are you sure you want to remove \"$name\"?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'Failed to save repositories: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'Failed to load repositories: $error';
  }

  @override
  String get adminRepositoryNameHint => 'e.g. Jellyfin Stable';

  @override
  String get adminRepositoryUrl => 'Repository URL';

  @override
  String get adminAddEntry => 'Add entry';

  @override
  String get adminInvalidUrl => 'Invalid URL';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'Unable to load plugin settings: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return 'Could not open $uri';
  }

  @override
  String get adminOpenInBrowser => 'Open in Browser';

  @override
  String get adminOpenExternally => 'Open externally';

  @override
  String get adminGeneralSettings => 'General Settings';

  @override
  String get adminServerName => 'Server name';

  @override
  String get adminPreferredMetadataCountry => 'Preferred metadata country';

  @override
  String get adminCachePath => 'Cache path';

  @override
  String get adminMetadataPath => 'Metadata path';

  @override
  String get adminLibraryScanConcurrency => 'Library scan concurrency';

  @override
  String get adminParallelImageEncodingLimit => 'Parallel image encoding limit';

  @override
  String get adminSlowResponseThreshold => 'Slow response threshold (ms)';

  @override
  String get adminBrandingLoadFailed => 'Failed to load branding settings';

  @override
  String get adminLoginDisclaimer => 'Login disclaimer';

  @override
  String get adminLoginDisclaimerHint => 'HTML displayed below the login form';

  @override
  String get adminCustomCss => 'Custom CSS';

  @override
  String get adminCustomCssHint => 'Custom CSS applied to the web interface';

  @override
  String get adminEnableSplashScreen => 'Enable splash screen';

  @override
  String get adminStreamingLoadFailed => 'Failed to load streaming settings';

  @override
  String get adminStreamingDescription =>
      'Set global streaming bitrate limits for remote connections.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'Remote client bitrate limit (Mbps)';

  @override
  String get adminLeaveEmptyForUnlimited => 'Leave empty or 0 for unlimited';

  @override
  String get adminPlaybackLoadFailed => 'Failed to load playback settings';

  @override
  String get adminHardwareAcceleration => 'Hardware acceleration';

  @override
  String get adminVaapiDevice => 'VA-API device';

  @override
  String get adminEnableHardwareEncoding => 'Enable hardware encoding';

  @override
  String get adminEnableHardwareDecoding => 'Enable hardware decoding for:';

  @override
  String get adminEncodingThreads => 'Encoding threads';

  @override
  String get adminAutomatic => '0 = automatic';

  @override
  String get adminTranscodingTempPath => 'Transcoding temp path';

  @override
  String get adminEnableFallbackFont => 'Enable fallback font';

  @override
  String get adminFallbackFontPath => 'Fallback font path';

  @override
  String get adminAllowSegmentDeletion => 'Allow segment deletion';

  @override
  String get adminSegmentKeepSeconds => 'Segment keep (seconds)';

  @override
  String get adminThrottleBuffering => 'Throttle buffering';

  @override
  String get adminTrickplayLoadFailed => 'Failed to load trickplay settings';

  @override
  String get adminEnableHardwareAcceleration => 'Enable hardware acceleration';

  @override
  String get adminEnableKeyFrameExtraction =>
      'Enable key frame only extraction';

  @override
  String get adminKeyFrameSubtitle => 'Faster but lower accuracy';

  @override
  String get adminScanBehavior => 'Scan behavior';

  @override
  String get adminProcessPriority => 'Process priority';

  @override
  String get adminImageSettings => 'Image Settings';

  @override
  String get adminIntervalMs => 'Interval (ms)';

  @override
  String get adminCaptureFrameSubtitle => 'How often to capture frames';

  @override
  String get adminWidthResolutions => 'Width resolutions';

  @override
  String get adminTileWidth => 'Tile width';

  @override
  String get adminTileHeight => 'Tile height';

  @override
  String get adminQualitySubtitle =>
      'Lower values = better quality, larger files';

  @override
  String get adminProcessThreads => 'Process threads';

  @override
  String get adminResumeLoadFailed => 'Failed to load resume settings';

  @override
  String get adminResumeDescription =>
      'Configure when content should be marked as partially played or fully played.';

  @override
  String get adminMinResumePercentage => 'Minimum resume percentage';

  @override
  String get adminMinResumeSubtitle =>
      'Content must be played past this percentage to save progress';

  @override
  String get adminMaxResumePercentage => 'Maximum resume percentage';

  @override
  String get adminMaxResumeSubtitle =>
      'Content is considered fully played after this percentage';

  @override
  String get adminMinResumeDuration => 'Minimum resume duration (seconds)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'Items shorter than this are not resumable';

  @override
  String get adminMinAudiobookResume => 'Minimum audiobook resume percentage';

  @override
  String get adminMaxAudiobookResume => 'Maximum audiobook resume percentage';

  @override
  String get adminNetworkingLoadFailed => 'Failed to load networking settings';

  @override
  String get adminNetworkingWarning =>
      'Changes to networking settings may require a server restart.';

  @override
  String get adminEnableRemoteAccess => 'Enable remote access';

  @override
  String get ports => 'Ports';

  @override
  String get adminHttpPort => 'HTTP port';

  @override
  String get adminHttpsPort => 'HTTPS port';

  @override
  String get adminPublicHttpsPort => 'Public HTTPS port';

  @override
  String get adminBaseUrl => 'Base URL';

  @override
  String get adminBaseUrlHint => 'e.g. /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'Enable HTTPS';

  @override
  String get adminLocalNetwork => 'Local Network';

  @override
  String get adminLocalNetworkAddresses => 'Local network addresses';

  @override
  String get adminKnownProxies => 'Known proxies';

  @override
  String get adminRemoteIpFilter => 'Remote IP Filter';

  @override
  String get adminRemoteIpFilterEntries => 'Remote IP filter';

  @override
  String get adminCertificatePath => 'Certificate path';

  @override
  String get whitelist => 'Whitelist';

  @override
  String get blacklist => 'Blacklist';

  @override
  String get notSet => 'Not set';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'Failed to load metadata: $error';
  }

  @override
  String get adminRefreshMetadata => 'Refresh Metadata';

  @override
  String get recursive => 'Recursive';

  @override
  String get adminReplaceAllMetadata => 'Replace all metadata';

  @override
  String get adminMetadataRefreshRequested => 'Metadata refresh requested';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'Failed to refresh metadata: $error';
  }

  @override
  String get adminNoRemoteMatches => 'No remote matches found';

  @override
  String get adminRemoteResults => 'Remote Results';

  @override
  String get adminRemoteMetadataApplied => 'Remote metadata applied';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'Remote search failed: $error';
  }

  @override
  String get adminUpdateContentType => 'Update Content Type';

  @override
  String get adminContentType => 'Content type';

  @override
  String get adminContentTypeUpdated => 'Content type updated';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'Failed to update content type: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed => 'Failed to load metadata editor';

  @override
  String get adminNoPeopleEntries => 'No people entries';

  @override
  String get adminNoExternalIds => 'No external IDs available';

  @override
  String adminImageUpdated(String imageType) {
    return '$imageType image updated';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'Failed to download image: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'Unsupported image format';

  @override
  String get adminImageReadFailed => 'Failed to read selected image';

  @override
  String adminImageUploaded(String imageType) {
    return '$imageType image uploaded';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'Failed to upload image: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return 'Delete $imageType image';
  }

  @override
  String adminImageDeleted(String imageType) {
    return '$imageType image deleted';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'Failed to delete image: $error';
  }

  @override
  String get adminAllProviders => 'All providers';

  @override
  String get adminNoRemoteImages => 'No remote images found';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'Tuner discovery failed: $error';
  }

  @override
  String get adminTunerTypeM3u => 'M3U Tuner';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'File or URL';

  @override
  String get adminTunerIpAddress => 'Tuner IP address';

  @override
  String get adminTunerFriendlyName => 'Friendly name';

  @override
  String get adminTunerUserAgent => 'User agent';

  @override
  String get adminTunerCount => 'Simultaneous connection limit';

  @override
  String get adminTunerCountHelp =>
      'The maximum number of streams the tuner allows at once. Set to 0 for unlimited.';

  @override
  String get adminTunerFallbackBitrate => 'Fallback max streaming bitrate';

  @override
  String get adminTunerImportFavoritesOnly => 'Import only favourite channels';

  @override
  String get adminTunerAllowHwTranscoding => 'Allow hardware transcoding';

  @override
  String get adminTunerAllowFmp4 => 'Allow fMP4 transcoding container';

  @override
  String get adminTunerAllowStreamSharing => 'Allow stream sharing';

  @override
  String get adminTunerEnableStreamLooping => 'Enable stream looping';

  @override
  String get adminTunerIgnoreDts => 'Ignore DTS';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'Read input at native frame rate';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'File or URL';

  @override
  String get adminXmltvMoviePrefix => 'Movie prefix';

  @override
  String get adminXmltvMovieCategories => 'Movie categories';

  @override
  String get adminXmltvCategoriesHelp =>
      'Separate multiple categories with a vertical bar.';

  @override
  String get adminXmltvKidsCategories => 'Kids categories';

  @override
  String get adminXmltvNewsCategories => 'News categories';

  @override
  String get adminXmltvSportsCategories => 'Sports categories';

  @override
  String get adminSdUsername => 'Username';

  @override
  String get adminSdPassword => 'Password';

  @override
  String get adminSdCountry => 'Country';

  @override
  String get adminSdCountrySelect => 'Select a country';

  @override
  String get adminSdPostalCode => 'Postal code';

  @override
  String get adminEnableAllTuners => 'Enable all tuners';

  @override
  String adminTunerRemoveFailed(String error) {
    return 'Failed to remove tuner: $error';
  }

  @override
  String adminProviderRemoveFailed(String error) {
    return 'Failed to remove provider: $error';
  }

  @override
  String get adminSeriesRecordingPath => 'Series recording path';

  @override
  String get adminMovieRecordingPath => 'Movie recording path';

  @override
  String get adminGuideDaysAuto => 'Automatic';

  @override
  String get adminRecordingPostProcessor => 'Post-processing application path';

  @override
  String get adminRecordingPostProcessorArgs => 'Post-processor arguments';

  @override
  String get adminSaveRecordingNfo => 'Save recording NFO metadata';

  @override
  String get adminSaveRecordingImages => 'Save recording images';

  @override
  String get adminLiveTvSectionPaths => 'Recording paths';

  @override
  String get adminLiveTvSectionPostProcessing => 'Post-processing';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'Failed to save settings: $error';
  }

  @override
  String get adminLiveTvLoadFailed => 'Failed to load Live TV administration';

  @override
  String get adminTunerDevices => 'Tuner Devices';

  @override
  String get adminNoTunerHosts => 'No tuner hosts configured';

  @override
  String get adminGuideProviders => 'Guide Providers';

  @override
  String get adminGuideRefreshStarted => 'Guide data refresh started';

  @override
  String get adminGuideRefreshUnavailable =>
      'Guide refresh task is not available on this server.';

  @override
  String get adminNoListingProviders => 'No listing providers configured';

  @override
  String get adminSettingsSaved => 'Settings saved';

  @override
  String get adminBackupsNotAvailable =>
      'Backups are not available on this server build.';

  @override
  String get adminRestoreWarning1 =>
      'Restoring will replace ALL current server data with the backup data.';

  @override
  String get adminRestoreWarning2 =>
      'Current server settings, users, and library data will be overwritten.';

  @override
  String get adminRestoreWarning3 =>
      'The server will restart after restoration.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'Restore backup $name now?';
  }

  @override
  String get adminBackupsTitle => 'Backups';

  @override
  String get adminUnknownDate => 'Unknown date';

  @override
  String get adminUnnamedBackup => 'Unnamed Backup';

  @override
  String get adminApply => 'Apply';

  @override
  String get adminLogsTitle => 'Server Logs';

  @override
  String get adminLogsNewestFirst => 'Newest First';

  @override
  String get adminLogsOldestFirst => 'Oldest First';

  @override
  String get adminLogsJustNow => 'Just now';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return '${minutes}m ago';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return '${hours}h ago';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return '${days}d ago';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return 'Failed to load $fileName';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count matches';
  }

  @override
  String get adminLogViewerNoMatches => 'No matching lines';

  @override
  String get adminMetadataEditorTitle => 'Metadata Editor';

  @override
  String get adminMetadataIdentify => 'Identify';

  @override
  String get adminMetadataType => 'Type';

  @override
  String get adminMetadataDetails => 'Details';

  @override
  String get adminMetadataExternalIds => 'External IDs';

  @override
  String get adminMetadataImages => 'Images';

  @override
  String get adminMetadataFieldTitle => 'Title';

  @override
  String get adminMetadataFieldSortTitle => 'Sort title';

  @override
  String get adminMetadataFieldOriginalTitle => 'Original title';

  @override
  String get adminMetadataFieldPremiereDate => 'Premiere date (YYYY-MM-DD)';

  @override
  String get adminMetadataFieldEndDate => 'End date (YYYY-MM-DD)';

  @override
  String get adminMetadataFieldProductionYear => 'Production year';

  @override
  String get adminMetadataFieldOfficialRating => 'Official rating';

  @override
  String get adminMetadataFieldCommunityRating => 'Community rating';

  @override
  String get adminMetadataFieldCriticRating => 'Critic rating';

  @override
  String get adminMetadataFieldCustomRating => 'Custom rating';

  @override
  String get adminMetadataFieldTagline => 'Tagline';

  @override
  String get adminMetadataFieldOverview => 'Overview';

  @override
  String get adminMetadataFieldDisplayOrder => 'Display order';

  @override
  String get adminMetadataDisplayOrderAired => 'Aired';

  @override
  String get adminMetadataDisplayOrderOriginalAirDate => 'Original air date';

  @override
  String get adminMetadataDisplayOrderAbsolute => 'Absolute';

  @override
  String get adminMetadataDisplayOrderDvd => 'DVD';

  @override
  String get adminMetadataDisplayOrderDigital => 'Digital';

  @override
  String get adminMetadataDisplayOrderStoryArc => 'Story arc';

  @override
  String get adminMetadataDisplayOrderProduction => 'Production';

  @override
  String get adminMetadataDisplayOrderTv => 'TV';

  @override
  String get adminMetadataDisplayOrderAlternate => 'Alternate';

  @override
  String get adminMetadataDisplayOrderRegional => 'Regional';

  @override
  String get adminMetadataDisplayOrderAlternateDvd => 'Alternate DVD';

  @override
  String get adminMetadataDisplayOrderDateModified => 'Date modified';

  @override
  String get adminMetadataDisplayOrderSortName => 'Sort name';

  @override
  String get adminMetadataDisplayOrderReleaseDate => 'Release date';

  @override
  String get adminMetadataSettings => 'Metadata Settings';

  @override
  String get adminMetadataDownloadLanguage => 'Preferred download language';

  @override
  String get adminMetadataCountryRegion => 'Country/Region';

  @override
  String get adminMetadataInheritHelp =>
      'Leave this on Default to inherit the setting from a parent item, or from the server default.';

  @override
  String get adminMetadataField3DFormat => '3D format';

  @override
  String get adminMetadataPersonKindActor => 'Actor';

  @override
  String get adminMetadataPersonKindDirector => 'Director';

  @override
  String get adminMetadataPersonKindComposer => 'Composer';

  @override
  String get adminMetadataPersonKindWriter => 'Writer';

  @override
  String get adminMetadataPersonKindGuestStar => 'Guest star';

  @override
  String get adminMetadataPersonKindProducer => 'Producer';

  @override
  String get adminMetadataPersonKindConductor => 'Conductor';

  @override
  String get adminMetadataPersonKindLyricist => 'Lyricist';

  @override
  String get adminMetadataPersonKindArranger => 'Arranger';

  @override
  String get adminMetadataPersonKindEngineer => 'Engineer';

  @override
  String get adminMetadataPersonKindMixer => 'Mixer';

  @override
  String get adminMetadataPersonKindRemixer => 'Remixer';

  @override
  String get adminMetadataPersonKindCreator => 'Creator';

  @override
  String get adminMetadataPersonKindArtist => 'Artist';

  @override
  String get adminMetadataPersonKindAlbumArtist => 'Album artist';

  @override
  String get adminMetadataPersonKindAuthor => 'Author';

  @override
  String get adminMetadataPersonKindIllustrator => 'Illustrator';

  @override
  String get adminMetadataPersonKindPenciller => 'Penciller';

  @override
  String get adminMetadataPersonKindInker => 'Inker';

  @override
  String get adminMetadataPersonKindColorist => 'Colourist';

  @override
  String get adminMetadataPersonKindLetterer => 'Letterer';

  @override
  String get adminMetadataPersonKindCoverArtist => 'Cover artist';

  @override
  String get adminMetadataPersonKindEditor => 'Editor';

  @override
  String get adminMetadataPersonKindTranslator => 'Translator';

  @override
  String get adminMetadataPersonKindNarrator => 'Narrator';

  @override
  String get adminMetadataAirDays => 'Air days';

  @override
  String get adminMetadataLockItem =>
      'Lock this item to prevent future metadata changes';

  @override
  String get adminMetadataEnabledFields => 'Enabled Fields';

  @override
  String get adminMetadataEnabledFieldsHelp =>
      'Uncheck a field to lock it and prevent its data from being changed.';

  @override
  String get adminMetadataLockFieldName => 'Name';

  @override
  String get adminMetadataLockFieldOverview => 'Overview';

  @override
  String get adminMetadataLockFieldGenres => 'Genres';

  @override
  String get adminMetadataLockFieldOfficialRating => 'Age rating';

  @override
  String get adminMetadataLockFieldCast => 'People';

  @override
  String get adminMetadataLockFieldProductionLocations =>
      'Production locations';

  @override
  String get adminMetadataLockFieldBirthLocation => 'Birth location';

  @override
  String get adminMetadataLockFieldRuntime => 'Run time';

  @override
  String get adminMetadataLockFieldStudios => 'Studios';

  @override
  String get adminMetadataLockFieldTags => 'Tags';

  @override
  String get adminMetadataGenres => 'Genres';

  @override
  String get adminMetadataTags => 'Tags';

  @override
  String get adminMetadataStudios => 'Studios';

  @override
  String get adminMetadataPeople => 'People';

  @override
  String get adminMetadataAddGenre => 'Add genre';

  @override
  String get adminMetadataAddTag => 'Add tag';

  @override
  String get adminMetadataAddStudio => 'Add studio';

  @override
  String get adminMetadataAddPerson => 'Add Person';

  @override
  String get adminMetadataEditPerson => 'Edit Person';

  @override
  String get adminMetadataRole => 'Role';

  @override
  String get adminMetadataImagePrimary => 'Primary';

  @override
  String get adminMetadataImageBackdrop => 'Backdrop';

  @override
  String get adminMetadataImageLogo => 'Logo';

  @override
  String get adminMetadataImageBanner => 'Banner';

  @override
  String get adminMetadataImageThumb => 'Thumb';

  @override
  String get adminMetadataProvider => 'Provider';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return '$imageType image updated';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return '$imageType image uploaded';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return '$imageType image deleted';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'Failed to download image: $error';
  }

  @override
  String get adminMetadataImageReadFailed => 'Failed to read selected image';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'Failed to upload image: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return 'Delete $imageType image';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'This removes the current image from the item.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'Failed to delete image: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return 'Choose $imageType image';
  }

  @override
  String get adminMetadataUpload => 'Upload';

  @override
  String get adminMetadataUpdate => 'Update';

  @override
  String get adminMetadataRemoteImage => 'Remote image';

  @override
  String get adminPluginsInstalled => 'Installed';

  @override
  String get adminPluginsCatalog => 'Catalog';

  @override
  String get adminPluginsActive => 'Active';

  @override
  String get adminPluginsRestart => 'Restart';

  @override
  String get adminPluginsRestartRequired => 'Restart required';

  @override
  String get adminPluginsNoSearchResults => 'No plugins match your search';

  @override
  String get adminPluginsNoneInstalled => 'No plugins installed';

  @override
  String get adminPluginsNoneActive => 'No active plugins';

  @override
  String get adminPluginsNoneRequireRestart =>
      'No plugins require a server restart';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'Update available: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'Update available';

  @override
  String get adminPluginsPendingRemoval => 'Pending removal after restart';

  @override
  String get adminPluginsChangesPending => 'Changes pending restart';

  @override
  String get adminPluginsEnable => 'Enable';

  @override
  String get adminPluginsDisable => 'Disable';

  @override
  String get adminPluginsInstallUpdate => 'Install update';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'Install update (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'No packages match your search';

  @override
  String get adminPluginsCatalogEmpty => 'No packages available';

  @override
  String adminPluginsInstalling(String name) {
    return '\"$name\" is being installed…';
  }

  @override
  String get adminPluginDetailExperimental => 'Experimental Integration';

  @override
  String get adminPluginDetailExperimentalContent =>
      'Plugin settings integration is still experimental. Some fields or layouts may not render correctly yet.';

  @override
  String get adminPluginDetailToggle404 =>
      'Failed to toggle plugin. The server could not find this plugin version. Try refreshing plugins, then retry.';

  @override
  String get adminPluginDetailToggleDioError =>
      'Failed to toggle plugin. Please check server logs for details.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return '$name Settings';
  }

  @override
  String get adminPluginDetailDetails => 'Details';

  @override
  String get adminPluginDetailDeveloper => 'Developer';

  @override
  String get adminPluginDetailRepository => 'Repository';

  @override
  String get adminPluginDetailBundled => 'Bundled';

  @override
  String get adminPluginDetailEnablePlugin => 'Enable Plugin';

  @override
  String get adminPluginDetailRestartRequired =>
      'A server restart is required for changes to take effect.';

  @override
  String get adminPluginDetailRemovalPending =>
      'This plugin will be removed after server restart.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'This plugin has malfunctioned and may not work correctly.';

  @override
  String get adminPluginDetailNotSupported =>
      'This plugin is not supported by the current server version.';

  @override
  String get adminPluginDetailSuperseded =>
      'This plugin has been superseded by a newer version.';

  @override
  String adminReposLoadFailed(String error) {
    return 'Failed to load repositories: $error';
  }

  @override
  String get adminReposRemoveTitle => 'Remove Repository';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'Are you sure you want to remove \"$name\"?';
  }

  @override
  String get adminReposRemove => 'Remove';

  @override
  String adminReposSaveFailed(String error) {
    return 'Failed to save repositories: $error';
  }

  @override
  String get adminReposEmpty => 'No repositories configured';

  @override
  String get adminReposEmptySubtitle =>
      'Add a repository to browse available plugins';

  @override
  String get adminReposUnnamed => '(unnamed)';

  @override
  String get adminReposEditTitle => 'Edit Repository';

  @override
  String get adminReposAddTitle => 'Add Repository';

  @override
  String get adminReposUrl => 'Repository URL';

  @override
  String get adminReposNameHint => 'e.g. Jellyfin Stable';

  @override
  String get adminPluginSettingsInvalidUrl => 'Invalid URL';

  @override
  String get adminGeneralSettingsTitle => 'General Settings';

  @override
  String get adminGeneralMetadataLanguage => 'Preferred metadata language';

  @override
  String get adminGeneralMetadataLanguageHint => 'e.g. en, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'Preferred metadata country';

  @override
  String get adminGeneralMetadataCountryHint => 'e.g. US, DE, FR';

  @override
  String get adminGeneralLibraryScanConcurrency => 'Library scan concurrency';

  @override
  String get adminGeneralImageEncodingLimit => 'Parallel image encoding limit';

  @override
  String get adminUnknownError => 'Unknown error';

  @override
  String get adminBrowse => 'Browse';

  @override
  String get adminCloseBrowser => 'Close browser';

  @override
  String get adminNetworkingTitle => 'Networking';

  @override
  String get adminNetworkingRestartWarning =>
      'Changes to networking settings may require a server restart.';

  @override
  String get adminNetworkingEnableHttps => 'Enable HTTPS';

  @override
  String get adminNetworkingAddressHint => 'e.g. 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'Known proxies';

  @override
  String get adminNetworkingProxyHint => 'e.g. 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'Whitelist';

  @override
  String get adminNetworkingBlacklist => 'Blacklist';

  @override
  String get adminNetworkingAddEntry => 'Add entry';

  @override
  String get adminBrandingTitle => 'Branding';

  @override
  String get adminBrandingLoginDisclaimer => 'Login disclaimer';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'HTML displayed below the login form';

  @override
  String get adminBrandingCustomCss => 'Custom CSS';

  @override
  String get adminBrandingCustomCssHint =>
      'Custom CSS applied to the web interface';

  @override
  String get adminBrandingEnableSplash => 'Enable splash screen';

  @override
  String get adminBrandingSplashUpload => 'Upload image';

  @override
  String get adminBrandingSplashUploaded => 'Splashscreen updated';

  @override
  String get adminBrandingSplashUploadFailed => 'Failed to upload splashscreen';

  @override
  String get adminBrandingSplashDeleted => 'Splashscreen removed';

  @override
  String get adminBrandingNoSplash => 'No custom splashscreen';

  @override
  String get adminPlaybackHwAccel => 'Hardware Acceleration';

  @override
  String get adminPlaybackHwAccelLabel => 'Hardware acceleration';

  @override
  String get adminPlaybackEnableHwEncoding => 'Enable hardware encoding';

  @override
  String get adminPlaybackQsvDevice => 'QSV device';

  @override
  String get adminPlaybackEnhancedNvdec => 'Enable enhanced NVDEC decoder';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'Prefer system native hardware decoder';

  @override
  String get adminPlaybackColorDepth10Hevc => '10-bit HEVC decoding';

  @override
  String get adminPlaybackColorDepth10Vp9 => '10-bit VP9 decoding';

  @override
  String get adminPlaybackColorDepth10HevcRext => 'HEVC RExt 8/10-bit decoding';

  @override
  String get adminPlaybackColorDepth12HevcRext => 'HEVC RExt 12-bit decoding';

  @override
  String get adminPlaybackHwEncodingSection => 'Hardware encoding';

  @override
  String get adminPlaybackAllowHevcEncoding => 'Allow HEVC encoding';

  @override
  String get adminPlaybackAllowAv1Encoding => 'Allow AV1 encoding';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Enable Intel low-power H.264 encoder';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Enable Intel low-power HEVC encoder';

  @override
  String get adminPlaybackToneMapping => 'Tone Mapping';

  @override
  String get adminPlaybackEnableTonemapping => 'Enable tone mapping';

  @override
  String get adminPlaybackEnableVppTonemapping => 'Enable VPP tone mapping';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'Enable VideoToolbox tone mapping';

  @override
  String get adminPlaybackTonemappingAlgorithm => 'Tone mapping algorithm';

  @override
  String get adminPlaybackTonemappingMode => 'Tone mapping mode';

  @override
  String get adminPlaybackTonemappingRange => 'Tone mapping range';

  @override
  String get adminPlaybackTonemappingDesat => 'Tone mapping desaturation';

  @override
  String get adminPlaybackTonemappingPeak => 'Tone mapping peak';

  @override
  String get adminPlaybackTonemappingParam => 'Tone mapping parameter';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'VPP tone mapping brightness';

  @override
  String get adminPlaybackVppTonemappingContrast => 'VPP tone mapping contrast';

  @override
  String get adminPlaybackEncoderPreset => 'Encoder preset';

  @override
  String get adminPlaybackH264Crf => 'H.264 encoding CRF';

  @override
  String get adminPlaybackH265Crf => 'H.265 (HEVC) encoding CRF';

  @override
  String get adminPlaybackDeinterlaceMethod => 'Deinterlace method';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'Double the frame rate when deinterlacing';

  @override
  String get adminPlaybackAudioSection => 'Audio';

  @override
  String get adminPlaybackEnableAudioVbr => 'Enable audio VBR encoding';

  @override
  String get adminPlaybackDownmixBoost => 'Audio downmix boost';

  @override
  String get adminPlaybackDownmixAlgorithm => 'Stereo downmix algorithm';

  @override
  String get adminPlaybackMaxMuxingQueue => 'Max muxing queue size';

  @override
  String get adminPlaybackAutoOption => 'Auto';

  @override
  String get adminPlaybackEncoding => 'Encoding';

  @override
  String get adminPlaybackEncodingThreads => 'Encoding threads';

  @override
  String get adminPlaybackFallbackFont => 'Enable fallback font';

  @override
  String get adminPlaybackFallbackFontPath => 'Fallback font path';

  @override
  String get adminPlaybackStreaming => 'Streaming';

  @override
  String get adminResumeVideo => 'Video';

  @override
  String get adminResumeAudiobooks => 'Audiobooks';

  @override
  String get adminStreamingBitrateLimit => 'Remote client bitrate limit (Mbps)';

  @override
  String get adminStreamingBitrateLimitHint => 'Leave empty or 0 for unlimited';

  @override
  String get adminTrickplayHwAccel => 'Enable hardware acceleration';

  @override
  String get adminTrickplayHwEncoding => 'Enable hardware encoding';

  @override
  String get adminTrickplayKeyFrameOnly => 'Enable key frame only extraction';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle => 'Faster but lower accuracy';

  @override
  String get adminTrickplayNonBlocking => 'Non-Blocking';

  @override
  String get adminTrickplayBlocking => 'Blocking';

  @override
  String get adminTrickplayPriorityHigh => 'High';

  @override
  String get adminTrickplayPriorityAboveNormal => 'Above Normal';

  @override
  String get adminTrickplayPriorityNormal => 'Normal';

  @override
  String get adminTrickplayPriorityBelowNormal => 'Below Normal';

  @override
  String get adminTrickplayPriorityIdle => 'Idle';

  @override
  String get adminTrickplayImageSettings => 'Image Settings';

  @override
  String get adminTrickplayInterval => 'Interval (ms)';

  @override
  String get adminTrickplayIntervalSubtitle => 'How often to capture frames';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'Comma-separated pixel widths (e.g. 320)';

  @override
  String get adminTrickplayQuality => 'Quality';

  @override
  String get adminTrickplayQScale => 'Quality scale';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'Lower values = better quality, larger files';

  @override
  String get adminTrickplayJpegQuality => 'JPEG quality';

  @override
  String get adminTrickplayProcessing => 'Processing';

  @override
  String get adminTasksEmpty => 'No scheduled tasks found';

  @override
  String get adminTasksNoFilterMatch => 'No tasks match the current filter';

  @override
  String get adminTaskCancelling => 'Cancelling…';

  @override
  String get adminTaskRunning => 'Running…';

  @override
  String get adminTaskNeverRun => 'Never run';

  @override
  String get adminTaskStop => 'Stop';

  @override
  String get adminRunningTasks => 'Running Tasks';

  @override
  String get adminTaskRun => 'Run';

  @override
  String get adminTaskDetailLastExecution => 'Last Execution';

  @override
  String get adminTaskDetailStarted => 'Started';

  @override
  String get adminTaskDetailEnded => 'Ended';

  @override
  String get adminTaskDetailDuration => 'Duration';

  @override
  String get adminTaskDetailErrorLabel => 'Error:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'Daily at $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'Every $day at $time';
  }

  @override
  String get adminTaskTriggerStartup => 'On application startup';

  @override
  String get adminTaskTriggerTypeDaily => 'Daily';

  @override
  String get adminTaskTriggerTypeWeekly => 'Weekly';

  @override
  String get adminTaskTriggerTypeInterval => 'On an interval';

  @override
  String get adminTaskTriggerIntervalLabel => 'Interval';

  @override
  String get adminTaskTriggerEveryHour => 'Every hour';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hours',
      one: '1 hour',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'Time';

  @override
  String get adminActivityJustNow => 'Just now';

  @override
  String get adminActivityLastHour => 'Last hour';

  @override
  String get adminActivityToday => 'Today';

  @override
  String get adminActivityYesterday => 'Yesterday';

  @override
  String get adminActivityOlder => 'Older';

  @override
  String adminActivityDaysAgo(int days) {
    return '${days}d ago';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return '${hours}h ago';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return '${minutes}m ago';
  }

  @override
  String get adminActivityNow => 'now';

  @override
  String adminActivityMinutesShort(int minutes) {
    return '${minutes}m';
  }

  @override
  String adminActivityHoursShort(int hours) {
    return '${hours}h';
  }

  @override
  String adminActivityDaysShort(int days) {
    return '${days}d';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$month/$day';
  }

  @override
  String get adminTrickplayDescription =>
      'Configure trickplay image generation for seek preview thumbnails.';

  @override
  String get adminNetworkingPublicHttpsPort => 'Public HTTPS port';

  @override
  String get adminNetworkingBaseUrl => 'Base URL';

  @override
  String get adminNetworkingBaseUrlHint => 'e.g. /jellyfin';

  @override
  String get adminNetworkingPublicHttpPort => 'Public HTTP port';

  @override
  String get adminNetworkingRequireHttps => 'Require HTTPS';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'Redirect all remote requests to HTTPS. Has no effect if the server has no valid certificate.';

  @override
  String get adminNetworkingCertPassword => 'Certificate password';

  @override
  String get adminNetworkingEnableIpv4 => 'Enable IPv4';

  @override
  String get adminNetworkingEnableIpv6 => 'Enable IPv6';

  @override
  String get adminNetworkingLocalSubnets => 'LAN networks';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'Remote IP filter';

  @override
  String get adminPlaybackVaapiDevice => 'VA-API device';

  @override
  String get adminPlaybackAutomatic => '0 = automatic';

  @override
  String get adminPlaybackTranscodeTempPath => 'Transcoding temp path';

  @override
  String get adminPlaybackSegmentDeletion => 'Allow segment deletion';

  @override
  String get adminPlaybackSegmentKeep => 'Segment keep (seconds)';

  @override
  String get adminPlaybackThrottleBuffering => 'Throttle buffering';

  @override
  String get adminPlaybackThrottleDelay => 'Throttle delay (seconds)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'Allow subtitle extraction on the fly';

  @override
  String get adminResumeMinPct => 'Minimum resume percentage';

  @override
  String get adminResumeMinPctSubtitle =>
      'Content must be played past this percentage to save progress';

  @override
  String get adminResumeMaxPct => 'Maximum resume percentage';

  @override
  String get adminResumeMaxPctSubtitle =>
      'Content is considered fully played after this percentage';

  @override
  String get adminResumeMinDuration => 'Minimum resume duration (seconds)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'Items shorter than this are not resumable';

  @override
  String get adminTrickplayScanBehavior => 'Scan behavior';

  @override
  String get adminTrickplayProcessPriority => 'Process priority';

  @override
  String get adminTrickplayTileWidth => 'Tile width';

  @override
  String get adminTrickplayTileHeight => 'Tile height';

  @override
  String get adminTrickplayProcessThreads => 'Process threads';

  @override
  String get adminTrickplayWidthResolutions => 'Width resolutions';

  @override
  String get adminMetadataDefault => 'Default';

  @override
  String get adminMetadataContentTypeUpdated => 'Content type updated';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'Failed to update content type: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold =>
      'Slow response threshold (ms)';

  @override
  String get adminGeneralEnableSlowResponse => 'Enable slow response warnings';

  @override
  String get adminGeneralQuickConnect => 'Enable Quick Connect';

  @override
  String get adminGeneralSectionServer => 'Server';

  @override
  String get adminGeneralSectionMetadata => 'Metadata';

  @override
  String get adminGeneralSectionPaths => 'Paths';

  @override
  String get adminGeneralSectionPerformance => 'Performance';

  @override
  String get adminGeneralCachePath => 'Cache path';

  @override
  String get adminGeneralMetadataPath => 'Metadata path';

  @override
  String get adminGeneralServerName => 'Server name';

  @override
  String get adminGeneralDisplayLanguage => 'Preferred display language';

  @override
  String get adminSettingsLoadFailed => 'Failed to load settings';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'Failed to update mappings: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'Time limit: $duration';
  }

  @override
  String get folders => 'Folders';

  @override
  String get libraries => 'Libraries';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay disabled';

  @override
  String get syncPlayDisabledMessage =>
      'Enable SyncPlay in Settings to use synchronized playback.';

  @override
  String get syncPlayServerUnsupportedTitle => 'Server unsupported';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'SyncPlay requires a Jellyfin server. The current server does not support it.';

  @override
  String get syncPlayGroupFallbackName => 'SyncPlay Group';

  @override
  String get syncPlayGroupTooltip => 'SyncPlay group';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# participants',
      one: '# participant',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'Ignore wait';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'Don\'t hold the group up while this device buffers';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'Continue locally without waiting for slow members';

  @override
  String get syncPlayRepeat => 'Repeat';

  @override
  String get syncPlayRepeatOne => 'One';

  @override
  String get syncPlayShuffleModeShuffled => 'Shuffled';

  @override
  String get syncPlayShuffleModeSorted => 'Sorted';

  @override
  String get syncPlaySyncCurrentQueue => 'Sync current playback queue';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'Replace the group queue with what is playing locally';

  @override
  String get syncPlayLeaveGroup => 'Leave group';

  @override
  String get syncPlayGroupQueue => 'Group queue';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'Item $index';
  }

  @override
  String get syncPlayPlayNow => 'Play now';

  @override
  String get syncPlayCreateNewGroup => 'Create a new group';

  @override
  String get syncPlayGroupName => 'Group name';

  @override
  String get syncPlayDefaultGroupName => 'My SyncPlay Group';

  @override
  String get syncPlayCreateGroup => 'Create group';

  @override
  String get syncPlayAvailableGroups => 'Available groups';

  @override
  String get syncPlayNoGroupsAvailable => 'No groups available';

  @override
  String get syncPlayJoinGroupQuestion => 'Join SyncPlay group?';

  @override
  String get syncPlayJoinGroupWarning =>
      'Joining a SyncPlay group may replace your current playback queue. Continue?';

  @override
  String get syncPlayJoin => 'Join';

  @override
  String get syncPlayStateIdle => 'Idle';

  @override
  String get syncPlayStateWaiting => 'Waiting';

  @override
  String get syncPlayStatePaused => 'Paused';

  @override
  String get syncPlayStatePlaying => 'Playing';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName joined SyncPlay group';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName left SyncPlay group';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'SyncPlay access denied';

  @override
  String get syncPlayAccessDeniedMessage =>
      'You do not have access to one or more items in this SyncPlay group. Ask the group owner to verify library permissions or choose a different queue.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'Syncing playback to $groupName';
  }

  @override
  String get voiceSearchUnavailable => 'Voice search is unavailable.';

  @override
  String get dolbyVisionDirectPlayFailedTitle =>
      'Dolby Vision Direct Play Failed';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'Direct play failed to start for this Dolby Vision stream. Retry using server transcode?';

  @override
  String get retryWithTranscode => 'Retry with transcode';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Vision Not Supported';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'This device cannot decode Dolby Vision content directly. Use HDR10 fallback or request server transcoding.';

  @override
  String get rememberMyChoice => 'Remember my choice';

  @override
  String get playHdr10Fallback => 'Play HDR10 fallback';

  @override
  String get requestTranscode => 'Request transcode';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# rows discovered',
      one: '# row discovered',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'See All';

  @override
  String get noItems => 'No items';

  @override
  String get switchUser => 'Switch User';

  @override
  String get remoteControl => 'Remote Control';

  @override
  String get mediaBarLoading => 'Loading media bar…';

  @override
  String get mediaBarError => 'Media bar failed to load';

  @override
  String get offlineServerUnavailable =>
      'Connected to the internet, but the current server is unavailable.';

  @override
  String get offlineNoInternet =>
      'You are offline. Only downloaded content is available.';

  @override
  String get offlineFileNotAvailable => 'File not available';

  @override
  String get offlineSwitchServer => 'Switch Server';

  @override
  String get offlineSavedMedia => 'Downloads';

  @override
  String get offlineBannerTitle => 'You\'re offline';

  @override
  String get offlineBannerSubtitle => 'Showing your downloads';

  @override
  String get serverUnreachableBannerTitle => 'Can\'t reach your server';

  @override
  String get serverUnreachableBannerSubtitle =>
      'Playing from downloads until it\'s back';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'Remote Playback';

  @override
  String castControlFailed(String error) {
    return 'Cast control failed: $error';
  }

  @override
  String castKindControls(String kind) {
    return '$kind Controls';
  }

  @override
  String get castDeviceVolume => 'Device Volume';

  @override
  String get castVolumeUnavailable => 'Unavailable';

  @override
  String castStopKind(String kind) {
    return 'Stop $kind';
  }

  @override
  String get audioLabel => 'Audio';

  @override
  String get subtitlesLabel => 'Subtitles';

  @override
  String get pinConfirmTitle => 'Confirm PIN';

  @override
  String get pinSetTitle => 'Set PIN';

  @override
  String get pinEnterTitle => 'Enter PIN';

  @override
  String get pinReenterToConfirm => 'Re-enter your PIN to confirm';

  @override
  String pinEnterNDigit(int length) {
    return 'Enter a $length-digit PIN';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'Enter your $length-digit PIN';
  }

  @override
  String get kidsMode => 'Kids Mode';

  @override
  String get kidsModeSubtitle =>
      'Simplify the app and lock the way out with a PIN';

  @override
  String get kidsModeExit => 'Exit Kids Mode';

  @override
  String get kidsModeExitSubtitle => 'Enter your PIN to restore the full app';

  @override
  String get pinIncorrect => 'Incorrect PIN';

  @override
  String pinTryAgainIn(String wait) {
    return 'Too many attempts. Try again in $wait.';
  }

  @override
  String get pinMismatch => 'PINs do not match';

  @override
  String get pinForgot => 'Forgot PIN?';

  @override
  String get pinClear => 'Clear';

  @override
  String get pinBackspace => 'Backspace';

  @override
  String get quickConnectAuthorized => 'Quick Connect request authorized.';

  @override
  String get quickConnectInvalidOrExpired =>
      'Quick Connect code is invalid or expired.';

  @override
  String get quickConnectNotSupported =>
      'Quick Connect is not supported on this server.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Failed to authorize Quick Connect code.';

  @override
  String get quickConnectDisabled =>
      'Quick Connect is disabled on this server.';

  @override
  String get quickConnectForbidden =>
      'Your account cannot authorize this Quick Connect request.';

  @override
  String get quickConnectNotFound =>
      'Quick Connect code was not found. Try a new code.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Quick Connect failed: $message';
  }

  @override
  String get quickConnectEnterCode => 'Enter code';

  @override
  String get quickConnectAuthorize => 'Authorize';

  @override
  String remoteCommandFailed(String error) {
    return 'Command failed: $error';
  }

  @override
  String get remoteControlTitle => 'Remote Control';

  @override
  String get remoteFailedToLoadSessions => 'Failed to load sessions';

  @override
  String get remoteNoSessions => 'No controllable sessions';

  @override
  String get remoteStartPlayback => 'Start playback on another device';

  @override
  String get unknownUser => 'Unknown';

  @override
  String get unknownItem => 'Unknown';

  @override
  String get remoteNothingPlaying => 'Nothing playing on this session';

  @override
  String get castingStarted => 'Casting started on selected device';

  @override
  String castingFailed(String error) {
    return 'Failed to start casting: $error';
  }

  @override
  String get noRemoteDevices => 'No remote playback devices available.';

  @override
  String get noRemoteDevicesIos =>
      'No remote playback devices available.\n\nOn iOS, AirPlay targets may be unavailable in the simulator.';

  @override
  String get trackActionPlayNext => 'Play Next';

  @override
  String get trackActionViewDetails => 'View Details';

  @override
  String get trackActionAddToQueue => 'Add to Queue';

  @override
  String get trackActionAddToPlaylist => 'Add to Playlist';

  @override
  String get trackActionCancelDownload => 'Cancel Download';

  @override
  String get trackActionDeleteFromPlaylist => 'Delete from Playlist';

  @override
  String get trackActionMoveUp => 'Move Up';

  @override
  String get trackActionMoveDown => 'Move Down';

  @override
  String get trackActionRemoveFromFavorites => 'Remove from Favourites';

  @override
  String get trackActionAddToFavorites => 'Add to Favourites';

  @override
  String get trackActionGoToAlbum => 'Go to Album';

  @override
  String get trackActionGoToArtist => 'Go to Artist';

  @override
  String trackActionDownloading(String name) {
    return 'Downloading $name…';
  }

  @override
  String get trackActionDeletedFile => 'Deleted downloaded file';

  @override
  String get trackActionDeleteFileFailed => 'Could not delete downloaded file';

  @override
  String get shuffleBy => 'Shuffle By';

  @override
  String get shuffleLibrary => 'Library';

  @override
  String get shuffleGenre => 'Genre';

  @override
  String get posterDisplayTitle => 'Display';

  @override
  String get posterImageType => 'Image Type';

  @override
  String get imageTypePoster => 'Poster';

  @override
  String get imageTypeThumbnail => 'Thumbnail';

  @override
  String get imageTypeBanner => 'Banner';

  @override
  String get playlistAddFailed => 'Failed to add to playlist';

  @override
  String get playlistCreateFailed => 'Failed to create playlist';

  @override
  String get playlistNew => 'New Playlist';

  @override
  String get playlistCreate => 'Create';

  @override
  String get playlistCreateNew => 'Create New Playlist';

  @override
  String get playlistNoneFound => 'No playlists found';

  @override
  String get addToPlaylist => 'Add to Playlist';

  @override
  String get lyricsNotAvailable => 'No lyrics available';

  @override
  String get upNext => 'Up Next';

  @override
  String get playNext => 'Play Next';

  @override
  String get stillWatchingContent =>
      'Playback has been paused. Are you still watching?';

  @override
  String get stillWatchingStop => 'Stop';

  @override
  String get stillWatchingContinue => 'Continue';

  @override
  String skipSegment(String segment) {
    return 'Skip $segment';
  }

  @override
  String get liveTv => 'Live TV';

  @override
  String get continueWatchingAndNextUp => 'Continue Watching & Next Up';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'Downloading $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return 'Downloading $fileName';
  }

  @override
  String get nextEpisode => 'Next Episode';

  @override
  String get moreFromThisSeason => 'More From This Season';

  @override
  String get playerTooltipPlaybackSpeed => 'Playback speed';

  @override
  String get playerTooltipCastControls => 'Cast controls';

  @override
  String get playerTooltipPlaybackQuality => 'Bitrate';

  @override
  String get playerTooltipEnterFullscreen => 'Enter fullscreen';

  @override
  String get playerTooltipExitFullscreen => 'Exit fullscreen';

  @override
  String get playerTooltipFloatOnTop => 'Float on top';

  @override
  String get playerTooltipExitFloatOnTop => 'Disable float on top';

  @override
  String get playerTooltipLockLandscape => 'Lock landscape';

  @override
  String get playerTooltipUnlockOrientation => 'Allow rotation';

  @override
  String get playerTooltipPrevious => 'Previous';

  @override
  String get playerTooltipSeekBack => 'Seek back';

  @override
  String get playerTooltipSeekForward => 'Seek forward';

  @override
  String get contextMenuMarkWatched => 'Mark as Watched';

  @override
  String get contextMenuMarkUnwatched => 'Mark as Unwatched';

  @override
  String get contextMenuAddToFavorites => 'Add to Favourites';

  @override
  String get contextMenuRemoveFromFavorites => 'Remove from Favourites';

  @override
  String get contextMenuGoToSeries => 'Go to Series';

  @override
  String get contextMenuHideFromContinueWatching =>
      'Hide from Continue Watching';

  @override
  String get contextMenuHideFromNextUp => 'Hide from Next Up';

  @override
  String get contextMenuAddToCollection => 'Add to Collection';

  @override
  String get contextMenuRemoveFromCollection => 'Remove from Collection';

  @override
  String removeFromCollectionConfirm(String item, String collection) {
    return 'Remove $item from $collection? The item stays in your library.';
  }

  @override
  String get removeFromCollectionFailed => 'Failed to remove from collection';

  @override
  String get settingsAdministrationSubtitle =>
      'Access the server administration panel';

  @override
  String get settingsDynamicContent => 'Dynamic Content';

  @override
  String get settingsDynamicContentSubtitle => 'Media Bar and visual overlays';

  @override
  String get settingsAboutSubtitle =>
      'App version, legal information, and credits';

  @override
  String get settingsSortServersBy => 'Sort Servers By';

  @override
  String get settingsLastUsed => 'Last Used';

  @override
  String get settingsAlphabetical => 'Alphabetical';

  @override
  String get settingsAllowSelfSignedCerts => 'Allow self-signed certificates';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'Trust servers using self-signed or private-CA TLS certificates. Only enable for servers you control. This disables certificate validation for all connections.';

  @override
  String get itemBlockedByParentalControls => 'This isn\'t available';

  @override
  String get blockedRatingsCeilingHint =>
      'Blocking a rating also blocks everything stronger than it.';

  @override
  String get blockedRatingsUnrankedSection => 'Only blocks itself';

  @override
  String get settingsHomePage => 'Home Page';

  @override
  String get settingsTwentyFourHourClock => '24-Hour Clock';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Use 24-hour time formatting wherever the clock is shown';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'Show the shuffle button in the navigation bar';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'Show the genres button in the navigation bar';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'Show the favourites button in the navigation bar';

  @override
  String get settingsShowLiveTvButtonInNavigation =>
      'Show the Live TV button in the navigation bar when the server has a Live TV library';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'Show the libraries button in the navigation bar';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'Show the Seerr button in the navigation bar';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'Always show text labels in the top navigation bar';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'Toggle home page visibility per library. Restart Moonfin for changes to take effect.';

  @override
  String get settingsMediaBarAndLocalPreviews => 'Media Bar & Local Previews';

  @override
  String get settingsVisualOverlays => 'Visual Overlays';

  @override
  String get settingsSeasonalSurprise => 'Seasonal Surprise';

  @override
  String get useNativeEmulator => 'Native Emulation';

  @override
  String get useNativeEmulatorSubtitle =>
      'Play games with native cores instead of the EmulatorJS web player';

  @override
  String get emulatorCores => 'Emulator Cores';

  @override
  String get emulatorCoresSubtitle => 'Download systems to play games natively';

  @override
  String get emulatorCoresDescription =>
      'Choose which systems to install. Cores are provided by the libretro project and let games run natively instead of in a browser view.';

  @override
  String get emulatorCoreDownloading => 'Downloading';

  @override
  String get emulatorCoreUnavailable => 'Not available for this device';

  @override
  String get emulatorCoreDownloadFailed =>
      'Could not download the core. Check your connection and try again.';

  @override
  String emulatorCoreResetSettings(String system) {
    return 'Reset $system settings to defaults';
  }

  @override
  String get emulatorCoreSettingsReset => 'Settings reset to defaults.';

  @override
  String get emulatorCoreResetSettingsFailed =>
      'Could not reset settings. Check your connection and try again.';

  @override
  String get downloadedGames => 'Downloaded Games';

  @override
  String get downloadedGamesSubtitle => 'Free up space used by game files';

  @override
  String get downloadedGamesDescription =>
      'Games are copied to this device before they play. Remove the ones you have finished to free up space. Saves are kept on the server and are not deleted.';

  @override
  String get downloadedGamesEmpty =>
      'No games have been downloaded to this device yet.';

  @override
  String downloadedGamesTotal(int count, String size) {
    return '$count games, $size';
  }

  @override
  String get removeAllDownloadedGames => 'Remove All';

  @override
  String removeDownloadedGameConfirm(String title) {
    return 'Remove $title from this device? It will download again the next time you play it.';
  }

  @override
  String get removeAllDownloadedGamesConfirm =>
      'Remove all downloaded games from this device? They will download again the next time you play them.';

  @override
  String get settingsHigh => 'High';

  @override
  String get settingsLow => 'Low';

  @override
  String get settingsCustomPath => 'Custom Path';

  @override
  String get settingsEnterDownloadFolderPath => 'Enter download folder path';

  @override
  String get settingsConcurrentDownloads => 'Concurrent Downloads';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'Maximum number of items to download at once.';

  @override
  String get settingsAppInfo => 'APP INFO';

  @override
  String get settingsReportAnIssue => 'Report an Issue';

  @override
  String get settingsReportAnIssueSubtitle =>
      'Open the issue tracker on GitHub';

  @override
  String get settingsJoinDiscord => 'Join Discord';

  @override
  String get settingsJoinDiscordSubtitle => 'Chat with the community';

  @override
  String get settingsJoinTheDiscord => 'Join the Discord';

  @override
  String get settingsSupportMoonfin => 'Support Moonfin';

  @override
  String get settingsSupportMoonfinSubtitle =>
      'Donate a coffee to the developer';

  @override
  String get settingsLegal => 'LEGAL';

  @override
  String get settingsLicenses => 'Licenses';

  @override
  String get settingsOpenSourceLicenseNotices => 'Open-source license notices';

  @override
  String get settingsPrivacyPolicy => 'Privacy Policy';

  @override
  String get settingsPrivacyPolicySubtitle => 'How Moonfin handles your data';

  @override
  String get settingsCheckForUpdates => 'Check for Updates';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'Check for the latest Moonfin release';

  @override
  String get settingsBoth => 'Both';

  @override
  String get settingsShuffleContentTypeFilter => 'Shuffle Content Type Filter';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'Audio tracks, processing, and passthrough options';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'Automated playback and sequencing';

  @override
  String get settingsSyncplaySubtitle =>
      'Synchronisation logic for group sessions';

  @override
  String get settingsSkipIntrosAndOutros => 'Skip Intros and Outros?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return '$segment Segments';
  }

  @override
  String get settingsMediaSegmentCountdown => 'Media Segment Countdown';

  @override
  String get settingsProgressBar => 'Progress Bar';

  @override
  String get settingsTimer => 'Timer';

  @override
  String get settingsNone => 'None';

  @override
  String get settingsSkipButtonAutoHide => 'Auto Hide Skip Button';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Automatically dismiss the skip intro and outro button after a few seconds.';

  @override
  String get settingsPromptUser => 'Prompt User';

  @override
  String get settingsSkip => 'Skip';

  @override
  String get settingsDoNothing => 'Do Nothing';

  @override
  String get settingsMaxBitrateDescription =>
      'Cap the streaming bitrate. Content above this threshold will be transcoded to fit.';

  @override
  String get settingsMaxResolutionDescription =>
      'Limit the maximum resolution the player will request. Higher-resolution content will be transcoded down.';

  @override
  String get settingsPlayerZoomDescription =>
      'How video is scaled to the screen. Zoom to Fill enlarges the picture until it fills the screen and cuts off the edges. It doesn\'t detect black bars.';

  @override
  String get settingsPlaybackEngineAndroidTv => 'Playback Engine (Android TV)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Choose the default playback engine on Android TV devices. Changes apply to the next playback session.';

  @override
  String get settingsPlaybackEngineMedia3Recommended => 'Media3 (recommended)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (legacy)';

  @override
  String get settingsRedetectDisplay => 'Re-detect display';

  @override
  String get settingsRedetectDisplayDescription =>
      'Ask the TV again what HDR formats it supports. Use this if Dolby Vision or HDR10 titles are being transcoded after the TV or receiver was powered on late.';

  @override
  String get settingsDisplayIsSdr => 'My TV is not HDR';

  @override
  String get settingsDisplayIsSdrDescription =>
      'Stop advertising HDR support for this display. Use this only if detection keeps reporting HDR your TV can\'t actually show.';

  @override
  String settingsDisplayRedetected(String formats) {
    return 'Display re-detected: $formats';
  }

  @override
  String get settingsDisplayNoHdrDetected => 'No HDR formats detected';

  @override
  String get settingsDisplayMarkedSdr => 'Display saved as SDR';

  @override
  String get settingsDolbyVisionFallback => 'Dolby Vision Fallback';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Behavior for Dolby Vision titles on devices without Dolby Vision decoding.';

  @override
  String get settingsAskEachTime => 'Ask each time';

  @override
  String get settingsPreferHdr10Fallback => 'Prefer HDR10 fallback';

  @override
  String get settingsPreferServerTranscode => 'Prefer server transcode';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision Profile 7 Direct Play';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Controls whether Dolby Vision profile 7 enhancement-layer streams should direct play.';

  @override
  String get settingsAutoAftkrtEnabled => 'Auto';

  @override
  String get settingsEnabledOnThisDevice => 'Enabled';

  @override
  String get settingsDisabledPreferTranscode => 'Off';

  @override
  String get settingsResumeRewindDescription =>
      'When resuming playback (from Continue Watching or a media item page), how many seconds should be rewound?';

  @override
  String get settingsUnpauseRewindDescription =>
      'When resuming playback after pressing the pause button, how many seconds should be rewound?';

  @override
  String get settingsSkipBackLengthDescription =>
      'How many seconds to jump back after pressing the rewind button.';

  @override
  String get settingsOneSecond => '1 second';

  @override
  String get settingsThreeSeconds => '3 seconds';

  @override
  String get settingsFortyFiveSeconds => '45 seconds';

  @override
  String get settingsSixtySeconds => '60 seconds';

  @override
  String get settingsSkipForwardLengthDescription =>
      'How many seconds to jump forward after pressing the fast forward button.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'Bitstream AC3 to external decoder';

  @override
  String get settingsCinemaMode => 'Cinema Mode';

  @override
  String get settingsCinemaModeSubtitle =>
      'Play trailers/prerolls before a main feature';

  @override
  String get settingsCinemaModeEpisodes => 'Cinema Mode for episodes';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Also play prerolls before TV episodes';

  @override
  String get settingsNextUpDisplayDescription =>
      'Extended shows a full card with episode artwork and description. Minimal shows a compact countdown overlay. Disabled hides the prompt entirely.';

  @override
  String get settingsShort => 'Short';

  @override
  String get settingsLong => 'Long';

  @override
  String get settingsVeryLong => 'Very Long';

  @override
  String get settingsVideoStartDelay => 'Video Start Delay';

  @override
  String settingsMillisecondsValue(int value) {
    return '$value ms';
  }

  @override
  String get settingsLiveTvDirect => 'Live TV Direct Play';

  @override
  String get settingsLiveTvDirectSubtitle => 'Enable direct play for Live TV';

  @override
  String get settingsOpenGroups => 'Open Groups';

  @override
  String get settingsOpenGroupsSubtitle =>
      'Create, join, or manage SyncPlay groups';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay Enabled';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'Enable group watching features';

  @override
  String get settingsSyncplayButton => 'SyncPlay Button';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'Show the SyncPlay button on the navigation bar';

  @override
  String get settingsSyncplayAdvancedCorrection => 'Advanced Correction';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'Enable fine-grained sync logic';

  @override
  String get settingsSyncplaySyncCorrection => 'Sync Correction';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'Automatically adjust playback to stay in sync';

  @override
  String get settingsSyncplaySpeedToSync => 'Speed to Sync';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'Use playback speed adjustment to sync';

  @override
  String get settingsSyncplaySkipToSync => 'Skip to Sync';

  @override
  String get settingsSyncplaySkipToSyncSubtitle => 'Use seeking to sync';

  @override
  String get settingsSyncplayMinimumSpeedDelay => 'Minimum Speed Delay';

  @override
  String get settingsSyncplayMaximumSpeedDelay => 'Maximum Speed Delay';

  @override
  String get settingsSyncplaySpeedDuration => 'Speed Duration';

  @override
  String get settingsSyncplayMinimumSkipDelay => 'Minimum Skip Delay';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay Extra Offset';

  @override
  String get onNow => 'On Now';

  @override
  String get collections => 'Collections';

  @override
  String get lastPlayed => 'Last Played';

  @override
  String libraryNameWithServer(String libraryName, String serverName) {
    return '$libraryName ($serverName)';
  }

  @override
  String latestLibraryName(String libraryName) {
    return 'Recently Added $libraryName';
  }

  @override
  String recentlyReleasedLibraryName(String libraryName) {
    return 'Recently Released $libraryName';
  }

  @override
  String get autoplayNextEpisode => 'Autoplay Next Episode';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'Automatically play the next episode when available.';

  @override
  String get skipSilenceTitle => 'Skip silence';

  @override
  String get skipSilenceSubtitle =>
      'Automatically skip silent audio segments when supported by the stream.';

  @override
  String get allowExternalAudioEffectsTitle => 'Allow external audio effects';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'Allow equalizer and effects apps (e.g. Wavelet) to attach to Media3 playback sessions.';

  @override
  String get disableTunnelingTitle => 'Disable tunneling';

  @override
  String get disableTunnelingSubtitle =>
      'Force non-tunneled playback. Useful on devices with tunneling audio/video discontinuities.';

  @override
  String get enableTunnelingTitle => 'Enable tunneling';

  @override
  String get enableTunnelingSubtitle =>
      'Advanced. Routes audio and video through a coupled hardware path. Off by default because it causes audio/video dropouts on some devices.';

  @override
  String get mapDolbyVisionP7Title =>
      'Always play Dolby Vision profile 7 as HDR10';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'Skip the profile 8 conversion and strip Dolby Vision profile 7 streams to HDR10-compatible HEVC. Use this if converted streams look wrong.';

  @override
  String get subtitlesUseEmbeddedStyles => 'Use embedded subtitle styles';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'Apply colours, fonts, and positioning embedded in the subtitle track. Disable to use your caption style preferences instead.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'Use embedded subtitle font sizes';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'Apply font-size hints embedded in the subtitle track. Disable to use the subtitle size from your style preferences.';

  @override
  String get showMediaDetailsOnLibraryPage => 'Show Media Details';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'Show details of the selected item at the top of Library pages.';

  @override
  String get useDetailedSubHeadings => 'Use Detailed Sub-Headings';

  @override
  String get useDetailedSubHeadingsDescription =>
      'Show detailed or minimal subrow on Library pages.';

  @override
  String get savedThemesDeleteDialogTitle => 'Delete saved theme?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'Remove \"$themeName\" from this device cache?';
  }

  @override
  String get themeStore => 'Theme Store';

  @override
  String get themeStoreSubtitle => 'Browse and save community themes';

  @override
  String get themeStoreDescription =>
      'Save a theme to use it like your other saved themes.';

  @override
  String get themeStoreEmpty => 'No themes are available right now.';

  @override
  String get themeStoreLoadFailed =>
      'Couldn\'t load the Theme Store. Check your connection and try again.';

  @override
  String get themeStoreSave => 'Save';

  @override
  String get themeStoreSaveAndApply => 'Save & apply';

  @override
  String get themeStoreSaved => 'Saved';

  @override
  String get themeStoreInvalidMessage => 'This theme couldn\'t be loaded.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return 'Saved \"$themeName\".';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return 'Deleted \"$themeName\" from this device.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return 'Could not delete \"$themeName\".';
  }

  @override
  String get savedThemesTitle => 'Saved themes';

  @override
  String get savedThemesEmpty => 'No saved themes were found for this server.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • Currently active';
  }

  @override
  String get savedThemesDeleteTooltip => 'Delete saved theme';

  @override
  String get savedThemesManageSubtitle =>
      'Manage downloaded plugin themes on this device';

  @override
  String get themePreview => 'Preview';

  @override
  String get themePreviewKeep => 'Keep';

  @override
  String get themeEditor => 'Theme Editor';

  @override
  String get themeEditorSubtitle =>
      'Open the Moonfin Theme Editor in your browser';

  @override
  String get homeScreen => 'Home Screen';

  @override
  String get bottomBar => 'Bottom Bar';

  @override
  String get homeRowsStyleClassic => 'Classic';

  @override
  String get homeRowsStyleModern => 'Modern';

  @override
  String get homeRowsSection => 'Home Rows';

  @override
  String get rowsType => 'Row Type';

  @override
  String get rowsTypeDescription =>
      'Classic keeps per-row image type and info overlay. Modern uses portrait-to-backdrop rows.';

  @override
  String get modernCardsOnMyMediaRow => 'Modern cards on My Media row';

  @override
  String get modernCardsOnMyMediaRowDescription =>
      'Display customisable posters that expand on focus. Disable to always show landscape thumbnail.';

  @override
  String get homeRowOptions => 'Options';

  @override
  String get sortOrder => 'Sort Order';

  @override
  String get ascending => 'Ascending';

  @override
  String get descending => 'Descending';

  @override
  String get displayFavoritesRows => 'Display Favourites Rows';

  @override
  String get displayFavoritesRowsSubtitle =>
      'Show Favourite Movies, Series, and other favourite rows in Home Sections.';

  @override
  String get favoritesRowSorting => 'Favourites Row Sorting';

  @override
  String get favoritesRowSortingDescription =>
      'Sort Favourites rows by date added, release date, alphabetically, and more.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Sort Favourites rows in ascending or descending order.';

  @override
  String get displayCollectionsRows => 'Display Collections Rows';

  @override
  String get displayCollectionsRowsSubtitle =>
      'Show Collections rows in Home Sections.';

  @override
  String get collectionsRowSorting => 'Collections Row Sorting';

  @override
  String get collectionsRowSortingDescription =>
      'Sort Collections rows by date added, release date, alphabetically, and more.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Sort Collections rows in ascending or descending order.';

  @override
  String get collectionsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayGenresRows => 'Display Genres Rows';

  @override
  String get displayGenresRowsSubtitle => 'Show Genres rows in Home Sections.';

  @override
  String get genresRowSorting => 'Genres Row Sorting';

  @override
  String get genresRowSortingDescription =>
      'Sort Genres rows by date added, release date, alphabetically, and more.';

  @override
  String get genresRowSortOrderDescription =>
      'Sort Genres rows in ascending or descending order.';

  @override
  String get genresRowItems => 'Genres Row Items';

  @override
  String get genresRowItemsDescription =>
      'Show Movies, Series, or both in Genres rows.';

  @override
  String get displayStudiosRows => 'Display Studio Row';

  @override
  String get displayStudiosRowsSubtitle => 'Show Studio row in Home Sections.';

  @override
  String get sinceYouWatchedSourceLocal => 'Moonfin Recommends';

  @override
  String get sinceYouWatchedSourceServer => 'Server Recommends';

  @override
  String get sinceYouWatchedSourceOnline => 'TMDb Similarity';

  @override
  String get studiosRowSorting => 'Studio Row Sorting';

  @override
  String get studiosRowSortingDescription =>
      'Studio row by name, recently added, and more.';

  @override
  String get studiosRowSortOrderDescription =>
      'Choose Ascending or Descending sort order.';

  @override
  String get selectStudiosToInclude => 'Select Studios to Include';

  @override
  String get selectStudiosToIncludeDescription =>
      'Select which studios should be included on the home row.';

  @override
  String get selectAllStudios => 'Select All';

  @override
  String get deselectAllStudios => 'Deselect All';

  @override
  String get tvStudiosFilter => 'TV Studios';

  @override
  String get movieStudiosFilter => 'Movie Studios';

  @override
  String get selectedStudiosFilter => 'Selected Studios';

  @override
  String get unselectedStudiosFilter => 'Unselected Studios';

  @override
  String get filtersHeader => 'Filters';

  @override
  String get showHeader => 'Show';

  @override
  String get displayPlaylistsRows => 'Display Playlist Rows';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'Show Playlist rows in Home Sections.';

  @override
  String get playlistsRowSorting => 'Playlist Row Sorting';

  @override
  String get playlistsRowSortingDescription =>
      'Sort Playlist rows by date added, release date, alphabetically, and more.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Sort Playlist rows in ascending or descending order.';

  @override
  String get playlistsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayAudioRows => 'Display Audio Rows';

  @override
  String get displayAudioRowsSubtitle => 'Show Audio rows in Home Sections.';

  @override
  String get audioRowsSorting => 'Audio Rows sorting';

  @override
  String get audioRowsSortingDescription =>
      'Sort Audio rows by date added, release date, alphabetically, and more.';

  @override
  String get audioRowsSortOrderDescription =>
      'Sort Audio rows in ascending or descending order.';

  @override
  String get externalRowSortName => 'Name';

  @override
  String get externalRowSortReleaseDate => 'Release Date';

  @override
  String get externalRowSortShuffle => 'Shuffle';

  @override
  String get audioPlaylists => 'Audio Playlists';

  @override
  String get appearance => 'Appearance';

  @override
  String get layout => 'Layout';

  @override
  String get theme => 'Theme';

  @override
  String get keyboard => 'Keyboard';

  @override
  String get navButtons => 'Buttons';

  @override
  String get rendering => 'Rendering';

  @override
  String get mpvConfiguration => 'MPV configuration';

  @override
  String get cardSize => 'Home Row Card Display Size';

  @override
  String get externalPlayerApp => 'External player app';

  @override
  String get externalPlayerAppDescription =>
      'Set external player to enable long-press play option';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'Show app chooser when playback starts.';

  @override
  String get loadingInstalledPlayers => 'Loading installed players…';

  @override
  String get connection => 'Connection';

  @override
  String get locallyDecodedCodecs => 'Locally Decoded Codecs';

  @override
  String get transcodeTargetCodecs => 'Transcode Target Codecs';

  @override
  String get passthrough => 'Passthrough';

  @override
  String get supportedOnThisDevice => 'Supported on this device';

  @override
  String get notSupportedOnThisDevice => 'Not Supported on this device';

  @override
  String get mediaPlayerBehavior => 'Media Player Behavior';

  @override
  String get playbackEnhancements => 'Playback Enhancements';

  @override
  String get alwaysOn => 'Always on.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'Replace Skip Outro with Next Up Display';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'Show the Next Up overlay instead of the Skip Outro button.';

  @override
  String get playerRouting => 'Player Routing';

  @override
  String get preferSoftwareDecoders => 'Prefer software decoders';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'Use FFmpeg (audio) and libgav1 (AV1) before hardware decoders. Disable if HDMI audio passthrough breaks.';

  @override
  String get useExternalPlayer => 'Always use external player';

  @override
  String get useExternalPlayerSubtitle =>
      'Open video playback in your selected external app on Android TV.';

  @override
  String get automaticQueuing => 'Automatic Queuing';

  @override
  String get preferSdhSubtitles => 'Prefer SDH subtitles';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Prioritize SDH/CC subtitle tracks when auto-selecting.';

  @override
  String get webDiagnostics => 'Web diagnostics';

  @override
  String get webDiagnosticsTitle => 'Moonfin Web Diagnostics';

  @override
  String get webDiagnosticsIntro =>
      'Use this page to diagnose browser connectivity issues (CORS, mixed content, and discovery settings).';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'Detected Mixed-Content Failure';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'Detected CORS/Preflight Failure';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Moonfin detected an HTTPS page trying to call an HTTP server URL. Browsers block this request before it reaches your server.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Moonfin detected a browser-level request failure that is commonly caused by missing CORS or preflight headers on the media server.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'Target URL: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'Detail: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext => 'Current Runtime Context';

  @override
  String get webDiagnosticsOrigin => 'Origin';

  @override
  String get webDiagnosticsScheme => 'Scheme';

  @override
  String get webDiagnosticsPluginMode => 'Plugin Mode';

  @override
  String get webDiagnosticsWebRtcScan => 'WebRTC Scan';

  @override
  String get webDiagnosticsForcedServerUrl => 'Forced Server URL';

  @override
  String get webDiagnosticsDefaultServerUrl => 'Default Server URL';

  @override
  String get webDiagnosticsDiscoveryProxyUrl => 'Discovery Proxy URL';

  @override
  String get notConfigured => 'not configured';

  @override
  String get webDiagnosticsMixedContent => 'Mixed Content';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'This page is loaded over HTTPS, but one or more configured URLs are HTTP. Browsers block HTTPS pages from calling HTTP APIs.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'Fix: serve your media server or proxy endpoint via HTTPS, or load Moonfin over HTTP on trusted local networks only.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'No obvious mixed-content configuration detected from current runtime settings.';

  @override
  String get webDiagnosticsCorsChecklist => 'CORS Checklist';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Allow the browser origin in Access-Control-Allow-Origin.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Include Authorisation, X-Emby-Authorisation, and X-Emby-Token in Access-Control-Allow-Headers.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• Expose Content-Range and Accept-Ranges for streaming and seek behavior.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• Return 204 to OPTIONS preflight requests.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'Example Header Snippet (nginx-style)';

  @override
  String get note => 'Note';

  @override
  String get webDiagnosticsNonWebNote =>
      'This diagnostics route is intended for web builds. If you are seeing this on another platform, these checks may not apply.';

  @override
  String get backToServerSelect => 'Back To Server Select';

  @override
  String get signOutAllUsers => 'Sign Out All Users';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'Microphone permission is permanently denied. Enable it in system settings.';

  @override
  String get voiceSearchPermissionRequired =>
      'Microphone permission is required for voice search.';

  @override
  String get voiceSearchNoMatch => 'Did not catch that. Try again.';

  @override
  String get voiceSearchNoSpeechDetected => 'No speech detected.';

  @override
  String get voiceSearchMicrophoneError => 'Microphone error.';

  @override
  String get voiceSearchNeedsInternet => 'Voice search needs internet.';

  @override
  String get voiceSearchServiceBusy => 'Voice service is busy. Try again.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'Microphone permission is permanently denied.';

  @override
  String get microphonePermissionDenied => 'Microphone permission is denied.';

  @override
  String get speechRecognitionUnavailable =>
      'Speech recognition is unavailable on this device.';

  @override
  String get openIosRoutePicker => 'Open iOS route picker';

  @override
  String get airPlayRoutePickerUnavailable =>
      'AirPlay route picker is unavailable on this device.';

  @override
  String get videos => 'Videos';

  @override
  String get programs => 'Programs';

  @override
  String get songs => 'Songs';

  @override
  String get photoAlbums => 'Photo Albums';

  @override
  String get photos => 'Photos';

  @override
  String get people => 'People';

  @override
  String get recentlyReleasedEpisodes => 'Recently Released Episodes';

  @override
  String get watchAgain => 'Watch Again';

  @override
  String get guestAppearances => 'Guest Appearances';

  @override
  String get appearancesSeerr => 'Appearances (Seerr)';

  @override
  String get crewContributionsSeerr => 'Crew Contributions (Seerr)';

  @override
  String get watchWithGroup => 'Watch with group';

  @override
  String get watchPartyType => 'Type';

  @override
  String get disk => 'Disk';

  @override
  String get openInBrowser => 'Open in Browser';

  @override
  String get achievementBadges => 'Achievement Badges';

  @override
  String get achievementBadgesSubtitle =>
      'Badges, ranks and quests earned from what you watch';

  @override
  String get achievementsBadges => 'Badges';

  @override
  String achievementsBadgeCount(int unlocked, int total) {
    return '$unlocked of $total badges';
  }

  @override
  String achievementsUnlockedMore(int count) {
    return '+$count more';
  }

  @override
  String get achievementsQuests => 'Quests';

  @override
  String achievementsQuestCount(int count) {
    return '$count completed';
  }

  @override
  String get achievementsLeaderboard => 'Leaderboard';

  @override
  String get achievementsLeaderboardSubtitle =>
      'How you compare with other users on this server';

  @override
  String get achievementsRecap => 'Recap';

  @override
  String get achievementsRecapSubtitle => 'What you watched recently';

  @override
  String get achievementsLibraryCompletion => 'Library completion';

  @override
  String achievementsLibraryCount(int count) {
    return '$count libraries';
  }

  @override
  String achievementsScore(int score) {
    return '$score points';
  }

  @override
  String get achievementsScoreLabel => 'Score';

  @override
  String get achievementsTopRank => 'Top rank reached';

  @override
  String achievementsPointsToNextRank(int points, String tier) {
    return '$points points to $tier';
  }

  @override
  String achievementsCurrentStreak(int days) {
    return '$days day streak';
  }

  @override
  String achievementsBestStreak(int days) {
    return 'Best: $days days';
  }

  @override
  String get achievementsShowcase => 'Showcase';

  @override
  String get achievementsUnlocked => 'Unlocked';

  @override
  String get achievementsLocked => 'Locked';

  @override
  String get achievementsNothingHere => 'Nothing here yet.';

  @override
  String get achievementsHiddenBadge => 'Hidden achievement';

  @override
  String achievementsUnlockedOn(String date) {
    return 'Unlocked $date';
  }

  @override
  String achievementsPoints(int points) {
    return '$points pts';
  }

  @override
  String get achievementsDailyQuests => 'Daily';

  @override
  String get achievementsWeeklyQuests => 'Weekly';

  @override
  String achievementsQuestReward(int points) {
    return '+$points';
  }

  @override
  String get achievementsRerollDaily => 'Reroll daily quests';

  @override
  String get achievementsRerollWeekly => 'Reroll weekly quests';

  @override
  String get achievementsRerollOffer => 'Swap this set for a different one';

  @override
  String get achievementsRerollSpentDaily =>
      'Used today, comes back at midnight UTC';

  @override
  String get achievementsRerollSpentWeekly =>
      'Used this week, comes back Monday UTC';

  @override
  String get achievementsRerollConfirm => 'Reroll these quests?';

  @override
  String get achievementsRerollConfirmBody =>
      'You get one daily and one weekly reroll, and this spends it.';

  @override
  String get achievementsRerollFailed => 'Could not reroll those quests.';

  @override
  String get achievementsSuggested => 'Suggested items to watch';

  @override
  String get achievementsNoSuggestions => 'Nothing to suggest for this badge.';

  @override
  String get achievementsProgressLabel => 'Progress';

  @override
  String get achievementsLoadout => 'Loadout';

  @override
  String get achievementsLoadoutSubtitle =>
      'Score to spend and the boosts you hold';

  @override
  String get achievementsAppearance => 'Appearance';

  @override
  String get achievementsAppearanceSubtitle =>
      'The avatar and title on your profile';

  @override
  String get achievementsAvatars => 'Avatars';

  @override
  String get achievementsTitles => 'Titles';

  @override
  String get achievementsEquipped => 'Equipped';

  @override
  String get achievementsOwned => 'Owned';

  @override
  String achievementsEarnedAt(int score) {
    return 'Earned at $score lifetime score';
  }

  @override
  String get achievementsAppearanceEmpty =>
      'This server has no avatars or titles to wear.';

  @override
  String get achievementsAppearanceFailed =>
      'Could not change how the profile looks.';

  @override
  String get achievementsPowerUps => 'Power-ups';

  @override
  String get achievementsStats => 'Stats';

  @override
  String get achievementsStatsSubtitle =>
      'Your records and how the server is doing';

  @override
  String get achievementsStatsWatched => 'Watched';

  @override
  String get achievementsStatsBests => 'Bests';

  @override
  String get achievementsStatsHabits => 'Habits';

  @override
  String get achievementsStatsVariety => 'Variety';

  @override
  String get achievementsStatsServer => 'This server';

  @override
  String get achievementsStatsClock => 'When you watch';

  @override
  String get achievementsStatItems => 'Items watched';

  @override
  String get achievementsStatMovies => 'Films watched';

  @override
  String get achievementsStatSeries => 'Series finished';

  @override
  String get achievementsStatHours => 'Hours watched';

  @override
  String get achievementsStatDays => 'Days watched';

  @override
  String get achievementsStatRewatches => 'Rewatches';

  @override
  String get achievementsStatBestWatchStreak => 'Best watch streak';

  @override
  String get achievementsStatBestLoginStreak => 'Best login streak';

  @override
  String get achievementsStatMostEpisodes => 'Most episodes in a day';

  @override
  String get achievementsStatMostMovies => 'Most films in a day';

  @override
  String get achievementsStatLongestItem => 'Longest single item';

  @override
  String get achievementsStatBestCombo => 'Best combo';

  @override
  String get achievementsStatLateNight => 'Late night sessions';

  @override
  String get achievementsStatEarlyMorning => 'Early morning sessions';

  @override
  String get achievementsStatWeekend => 'Weekend sessions';

  @override
  String get achievementsStatDaysSignedIn => 'Days signed in';

  @override
  String get achievementsStatLibraries => 'Libraries visited';

  @override
  String get achievementsStatGenres => 'Genres watched';

  @override
  String get achievementsStatDecades => 'Decades watched';

  @override
  String get achievementsStatCountries => 'Countries watched';

  @override
  String get achievementsStatLanguages => 'Languages watched';

  @override
  String get achievementsStatUsers => 'Users';

  @override
  String get achievementsStatBadgesUnlocked => 'Badges unlocked';

  @override
  String get achievementsStatScoreEarned => 'Score earned';

  @override
  String get achievementsStatCommonBadge => 'Most common badge';

  @override
  String get achievementsActivity => 'Activity';

  @override
  String get achievementsActivitySubtitle =>
      'What the server has unlocked lately';

  @override
  String achievementsActivityUnlocked(String user, String badge) {
    return '$user unlocked $badge';
  }

  @override
  String get achievementsShop => 'Shop';

  @override
  String get achievementsShopSubtitle => 'Spend score on more boosts';

  @override
  String achievementsShopPack(String name, int count) {
    return '$name ×$count';
  }

  @override
  String get achievementsShopEmpty => 'Nothing for sale right now.';

  @override
  String get achievementsBuyConfirm => 'Buy this?';

  @override
  String get achievementsBuyConfirmBody =>
      'It comes straight out of your score bank.';

  @override
  String get achievementsBuyFailed => 'Could not buy that.';

  @override
  String get achievementsScoreBank => 'Score bank';

  @override
  String get achievementsBoost => 'XP Boost';

  @override
  String get achievementsBoostBody =>
      'Doubles score for an hour. Using it again restarts the hour.';

  @override
  String get achievementsDoubleCredit => 'Double Credit';

  @override
  String get achievementsDoubleCreditBody =>
      'The next thing you finish counts twice towards badges.';

  @override
  String get achievementsStreakFreeze => 'Streak Freeze';

  @override
  String get achievementsStreakFreezeBody =>
      'Covers one missed day. Only one can be banked.';

  @override
  String achievementsPowerUpHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count held',
      one: '1 held',
      zero: 'None held',
    );
    return '$_temp0';
  }

  @override
  String get achievementsPowerUpActive => 'Running now';

  @override
  String get achievementsUsePowerUp => 'Use this power-up?';

  @override
  String get achievementsUsePowerUpBody =>
      'It\'s spent as soon as you confirm.';

  @override
  String get achievementsPowerUpFailed => 'Could not use that power-up.';

  @override
  String get achievementsHours => 'Hours';

  @override
  String get achievementsStreak => 'Streak';

  @override
  String get achievementsPeriodWeek => 'Week';

  @override
  String get achievementsPeriodMonth => 'Month';

  @override
  String get achievementsPeriodYear => 'Year';

  @override
  String achievementsDaysWatched(int count) {
    return '$count days watched';
  }

  @override
  String achievementsBadgesEarned(int count) {
    return '$count badges earned';
  }

  @override
  String get achievementsTopDirectors => 'Top directors';

  @override
  String get achievementsTopActors => 'Top actors';

  @override
  String get achievementsLoadFailed => 'Could not load your achievements.';

  @override
  String get friendsMessages => 'Messages';

  @override
  String get friendsDecline => 'Decline';

  @override
  String get chatPhoto => 'Photo';

  @override
  String get chatGroupName => 'Group name';

  @override
  String get chatAdmin => 'Admin';

  @override
  String get chatLeave => 'Leave group';

  @override
  String get chatCreate => 'Create group';

  @override
  String get embeddedBrowserNotAvailable =>
      'Embedded browser is not available on this platform.';

  @override
  String get adminRestartServerConfirmation =>
      'Are you sure you want to restart the server?';

  @override
  String get adminShutdownServerConfirmation =>
      'Are you sure you want to shut down the server? You will need to restart it manually.';

  @override
  String get internal => 'Internal';

  @override
  String get idle => 'Idle';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'No users found';

  @override
  String get adminNoUsersMatchSearch => 'No users match your search';

  @override
  String get adminNoDevicesFound => 'No devices found';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'No devices match the current filters';

  @override
  String get remoteAccess => 'Remote Access';

  @override
  String get localOnly => 'Local Only';

  @override
  String get adminMediaAnalyticsLoadFailed => 'Failed to load media analytics';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'Combined analytics across all media libraries.';

  @override
  String get analyticsTopArtists => 'Top Artists';

  @override
  String get analyticsTopAuthors => 'Top Authors';

  @override
  String get analyticsTopContributors => 'Top Contributors';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Libraries',
      one: '1 Library',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'No indexed media totals are available for this selection yet.';

  @override
  String get analyticsLibraryDetails => 'Library Details';

  @override
  String get analyticsLibraryBreakdown => 'Library Breakdown';

  @override
  String get analyticsNoLibrariesAvailable => 'No libraries are available.';

  @override
  String get adminServerAdministrationTitle => 'Server Administration';

  @override
  String get adminServerPathData => 'Data';

  @override
  String get adminServerPathImageCache => 'Image Cache';

  @override
  String get adminServerPathCache => 'Cache';

  @override
  String get adminServerPathLogs => 'Logs';

  @override
  String get adminServerPathMetadata => 'Metadata';

  @override
  String get adminServerPathTranscode => 'Transcode';

  @override
  String get adminServerPathWeb => 'Web';

  @override
  String get adminNoServerPathsReturned =>
      'No server paths returned by this server.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% used';
  }

  @override
  String get userActivity => 'User Activity';

  @override
  String get systemEvents => 'System Events';

  @override
  String get needsAttention => 'Needs Attention';

  @override
  String get homeVideos => 'Home Videos';

  @override
  String get mixedContent => 'Mixed Content';

  @override
  String get homeVideosAndPhotos => 'Home Videos & Photos';

  @override
  String get mixedMoviesAndShows => 'Mixed Movies & Shows';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'No recordings found';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return 'No image pages found inside .$extension archive.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'Embedded renderer failed ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'EPUB renderer failed ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'Missing local file for reader: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return 'HTTP $status while opening book data from $uri';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'No readable book endpoint available';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'Unsupported comic archive format: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'CBR extraction plugin is not available on this platform.';

  @override
  String get failedToExtractCbrArchive => 'Failed to extract .cbr archive.';

  @override
  String get cb7ExtractionUnavailable =>
      'CB7 extraction is not available on this platform.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'CB7 extraction plugin is not available on this platform.';

  @override
  String get autoHdrSwitching => 'Auto HDR Switching';

  @override
  String get autoHdrSwitchingDescription =>
      'Automatically enable HDR for HDR video playback and restore display mode on exit.';

  @override
  String get whenFullscreen => 'When fullscreen';

  @override
  String get changeArtwork => 'Change Artwork';

  @override
  String get missing => 'Missing';

  @override
  String get clearAllArtworkButton => 'Clear all artwork?';

  @override
  String get clearAllArtworkWarning =>
      'Are you sure you want to clear all downloaded artwork?';

  @override
  String get confirmClear => 'Confirm Clear';

  @override
  String confirmClearMessage(String itemType) {
    return 'Are you sure you would like to clear this $itemType?';
  }

  @override
  String get uploadButton => 'Upload?';

  @override
  String get resolutionLabel => 'Resolution: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'Only show artwork in interface language';

  @override
  String get confirmClearAll => 'Confirm Clear All';

  @override
  String get imageUploadSuccess => 'Image uploaded successfully!';

  @override
  String imageUploadFailed(String error) {
    return 'Failed to upload image: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'Failed to set image: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'Failed to delete image: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'Failed to clear all artwork: $error';
  }

  @override
  String get yes => 'Yes';

  @override
  String get posterCategory => 'Poster';

  @override
  String get backdropsCategory => 'Backdrops';

  @override
  String get bannerCategory => 'Banner';

  @override
  String get logoCategory => 'Logo';

  @override
  String get thumbnailCategory => 'Thumbnail';

  @override
  String get artCategory => 'Art';

  @override
  String get discArtCategory => 'Disc Art';

  @override
  String get screenshotCategory => 'Screenshot';

  @override
  String get boxCoverCategory => 'Box Cover';

  @override
  String get boxRearCoverCategory => 'Box Rear Cover';

  @override
  String get menuArtCategory => 'Menu Art';

  @override
  String get confirmItemPoster => 'poster';

  @override
  String get confirmItemBackdrop => 'backdrop';

  @override
  String get confirmItemBanner => 'banner';

  @override
  String get confirmItemLogo => 'logo';

  @override
  String get confirmItemThumbnail => 'thumbnail';

  @override
  String get confirmItemArt => 'art';

  @override
  String get confirmItemDiscArt => 'disc art';

  @override
  String get confirmItemScreenshot => 'screenshot';

  @override
  String get confirmItemBoxCover => 'box cover';

  @override
  String get confirmItemBoxRearCover => 'box rear cover';

  @override
  String get confirmItemMenuArt => 'menu art';

  @override
  String get resolutionAll => 'All';

  @override
  String get resolutionHigh => 'High (1080p+)';

  @override
  String get resolutionMedium => 'Medium (720p)';

  @override
  String get resolutionLow => 'Low (<720p)';

  @override
  String get sources => 'Sources';

  @override
  String get audiobookChapters => 'Chapters';

  @override
  String get audiobookBookmarks => 'Bookmarks';

  @override
  String get audiobookNotes => 'Notes';

  @override
  String get audiobookQueue => 'Queue';

  @override
  String get audiobookTimeline => 'Timeline';

  @override
  String get audiobookTimelineEmpty => 'Timeline is empty';

  @override
  String get audiobookFocusedTimeline => 'Focused Timeline';

  @override
  String get audiobookFullTimeline => 'Full Timeline';

  @override
  String get audiobookExportBookmarks => 'Export Bookmarks';

  @override
  String get audiobookExportNotes => 'Export Notes';

  @override
  String get audiobookExportAll => 'Export All';

  @override
  String audiobookExportSuccess(String path) {
    return 'Exported to $path';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'Export failed: $error';
  }

  @override
  String get audiobookLyrics => 'Lyrics';

  @override
  String get audiobookAddBookmark => 'Add bookmark';

  @override
  String get audiobookAddNote => 'Add note';

  @override
  String get audiobookEditNote => 'Edit note';

  @override
  String get audiobookNoteHint => 'Write a note for this moment';

  @override
  String get audiobookSleepTimer => 'Sleep timer';

  @override
  String get audiobookSleepOff => 'Off';

  @override
  String get audiobookSleepEndOfChapter => 'End of chapter';

  @override
  String get audiobookSleepCustom => 'Custom';

  @override
  String audiobookSleepRemaining(String remaining) {
    return '$remaining left';
  }

  @override
  String audiobookSleepMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count min',
      one: '1 min',
    );
    return '$_temp0';
  }

  @override
  String get audiobookPlaybackSpeed => 'Playback speed';

  @override
  String get audiobookRemainingTime => 'Remaining';

  @override
  String get audiobookElapsedTime => 'Elapsed';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return 'Back ${seconds}s';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return 'Forward ${seconds}s';
  }

  @override
  String get audiobookPreviousChapter => 'Previous chapter';

  @override
  String get audiobookNextChapter => 'Next chapter';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'Chapter $current of $total';
  }

  @override
  String get audiobookNoChapters => 'No chapters';

  @override
  String get audiobookNoBookmarks => 'No bookmarks yet';

  @override
  String get audiobookNoNotes => 'No notes yet';

  @override
  String audiobookBookmarkAdded(String position) {
    return 'Bookmark added at $position';
  }

  @override
  String get audiobookSpeedReset => 'Reset to 1.0x';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'Save';

  @override
  String get audiobookCancel => 'Cancel';

  @override
  String get audiobookDelete => 'Delete';

  @override
  String get subtitlePreferencesDescription =>
      'Change subtitle modes, default languages, appearance, and rendering options.';

  @override
  String get subtitleRendering => 'Subtitle Rendering';

  @override
  String get displayOptions => 'Display Options';

  @override
  String get releaseDateAscending => 'Release Date (Ascending)';

  @override
  String get releaseDateDescending => 'Release Date (Descending)';

  @override
  String get groupContributions => 'Group Contributions';

  @override
  String get groupMultipleRoles => 'Group multiple roles';

  @override
  String get libraryWriteAccessWarningTitle => 'Library Write Access Warning';

  @override
  String get libraryWriteAccessHowToFix => 'How to fix this:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. Grant write permissions to the Jellyfin service user (e.g., jellyfin or Docker PUID/PGID) for your media library folders on the server.\n\n2. Or, go to your Jellyfin Dashboard -> Libraries, edit this library, and disable \'Save artwork into media folders\' to store artwork in Jellyfin\'s internal database.';

  @override
  String get dismiss => 'Dismiss';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'Your \"$libraryName\" library is configured to save artwork directly into the media folders (\'Save artwork into media folders\' is enabled). However, Jellyfin has tested write access and does not have permission to write files into this directory:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'It looks like Jellyfin failed to update the artwork. Your library is configured to save artwork directly into the media folders (\'Save artwork into media folders\' is enabled). This error typically occurs when the Jellyfin server process does not have permission to write files into your media directories.';

  @override
  String get replay => 'Replay';

  @override
  String get fileInformation => 'File Information';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'Size: $size  •  Format: $format';
  }

  @override
  String dateCreatedFormat(Object date) {
    return 'Date Added: $date';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'Show All ($count) Audio Tracks';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'Show All ($count) Subtitle Tracks';
  }

  @override
  String get checkingDirectPlay => 'Checking Direct Play capability…';

  @override
  String get directPlayCapabilityLabel => 'Direct Play Capability: ';

  @override
  String get forced => 'Forced';

  @override
  String get transcodeContainerNotSupported =>
      'Container format is not supported by the player.';

  @override
  String get transcodeVideoCodecNotSupported => 'Video codec is not supported.';

  @override
  String get transcodeAudioCodecNotSupported => 'Audio codec is not supported.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'Subtitle format is not supported (requires burning).';

  @override
  String get transcodeAudioProfileNotSupported =>
      'Audio profile is not supported.';

  @override
  String get transcodeVideoProfileNotSupported =>
      'Video profile is not supported.';

  @override
  String get transcodeVideoLevelNotSupported => 'Video level is not supported.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'Video resolution is not supported by this device.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'Video bit depth is not supported.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'Video framerate is not supported.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'File bitrate exceeds the streaming limit.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'Video bitrate exceeds streaming limit.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'Audio bitrate exceeds streaming limit.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'Number of audio channels is not supported.';

  @override
  String transcodeAudioCodecWithCodec(String codec) {
    return 'Audio codec ($codec) is not supported directly.';
  }

  @override
  String transcodeAudioCodecHintPassthrough(String codec) {
    return 'Tip: If your audio receiver or soundbar supports $codec, enable Audio Passthrough in Audio settings.';
  }

  @override
  String transcodeAudioChannelsExceeded(int channels) {
    return 'Audio channel count (${channels}ch) exceeds the player limit.';
  }

  @override
  String get transcodeAudioChannelsHint =>
      'Tip: Adjust \'Max Audio Channels\' or multichannel downmixing in Audio settings.';

  @override
  String get transcodeSubtitleBurnInAssDisabled =>
      'ASS/SSA subtitles require transcoding because direct play is turned off.';

  @override
  String get transcodeSubtitleBurnInAssHint =>
      'Tip: Enable \'ASS/SSA Direct Play\' in Playback settings to play directly without transcoding.';

  @override
  String get transcodeSubtitleBurnInPgsDisabled =>
      'PGS subtitles require transcoding because direct play is turned off.';

  @override
  String get transcodeSubtitleBurnInPgsHint =>
      'Tip: Enable \'PGS Direct Play\' in Playback settings to play directly without transcoding.';

  @override
  String transcodeSubtitleNotSupportedWithCodec(String codec) {
    return 'Subtitle format ($codec) is not supported directly and must be burned in.';
  }

  @override
  String transcodeBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'File bitrate ($fileBitrate) exceeds the configured streaming limit ($maxBitrate).';
  }

  @override
  String get transcodeBitrateHint =>
      'Tip: Increase \'Max Streaming Bitrate\' in Playback settings to allow direct streaming.';

  @override
  String get transcodeResolutionHint =>
      'Tip: Increase \'Maximum Resolution\' in Playback settings to allow direct streaming.';

  @override
  String get transcodeVideoRangeNotSupported =>
      'Video dynamic range (e.g. Dolby Vision / HDR) is not supported by this display.';

  @override
  String get transcodeDolbyVisionProfile7ElDisabled =>
      'Dolby Vision Profile 7 enhancement layer direct play is disabled.';

  @override
  String get transcodeDolbyVisionProfile7ElHint =>
      'Tip: Enable \'Dolby Vision Profile 7 Direct Play\' in Playback settings if your display supports it.';

  @override
  String get transcodeDolbyVisionFallbackPreferenceTranscode =>
      'Transcoding is preferred for Dolby Vision fallback per user settings.';

  @override
  String get transcodeDolbyVisionFallbackHint =>
      'Tip: Set \'Dolby Vision Fallback\' to \'Play as HDR10\' in Playback settings to avoid transcoding.';

  @override
  String get transcodeDisplayReportsNoHdr =>
      'Connected display does not report support for HDR or Dolby Vision.';

  @override
  String get transcodeDisplayLacksHdr10ForFallback =>
      'Connected display lacks HDR10 support needed for Dolby Vision fallback.';

  @override
  String get transcodeAudioSampleRateNotSupported =>
      'Audio sample rate is not supported.';

  @override
  String get transcodeAudioBitDepthNotSupported =>
      'Audio bit depth is not supported.';

  @override
  String get transcodeRefFramesNotSupported =>
      'Video reference frames exceed player limits.';

  @override
  String get transcodeAnamorphicVideoNotSupported =>
      'Anamorphic video is not supported.';

  @override
  String get transcodeInterlacedVideoNotSupported =>
      'Interlaced video is not supported.';

  @override
  String get transcodeSecondaryAudioNotSupported =>
      'Secondary audio stream requires transcoding.';

  @override
  String get transcodeDirectPlayError =>
      'Direct play is not supported for this media format.';

  @override
  String get sortAlphabetical => 'Alphabetical';

  @override
  String get sortReleaseAscending => 'Release Order (Ascending)';

  @override
  String get sortReleaseDescending => 'Release Order (Descending)';

  @override
  String get sortCustomDragDrop => 'Custom (Drag-and-Drop)';

  @override
  String get playlistSortOptions => 'Playlist Sort Options';

  @override
  String get resetSort => 'Reset Sort';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'Rewatch S$season:E$episode';
  }

  @override
  String get rewatchPlaylist => 'Rewatch Playlist';

  @override
  String get noSubtitlesFound => 'No subtitles found.';

  @override
  String get adminControls => 'Admin Controls';

  @override
  String get impellerRendering => 'Rendering engine (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller is Flutter\'s modern GPU renderer for smoother animations and less stutter. On some TV boxes and older GPUs it can cause glitches or black video; switch it Off if you see those. Automatic picks the best default for your device. Restart Moonfin to apply.';

  @override
  String get impellerAuto => 'Automatic';

  @override
  String get impellerOn => 'On';

  @override
  String get impellerOff => 'Off';

  @override
  String get impellerRestartTitle => 'Restart required';

  @override
  String get impellerRestartMessage =>
      'Moonfin needs to restart to change the rendering engine. Close the app now, then reopen it to apply.';

  @override
  String get impellerCloseNow => 'Close app now';

  @override
  String get adminRefreshLibrary => 'Refresh Library';

  @override
  String get adminRefreshAllLibraries => 'Refresh All Libraries';

  @override
  String get adminRepoSortDateOldest => 'Date Added (Oldest First)';

  @override
  String get adminRepoSortDateNewest => 'Date Added (Newest First)';

  @override
  String get adminRepoSortNameAsc => 'Alphabetical (A to Z)';

  @override
  String get adminRepoSortNameDesc => 'Alphabetical (Z to A)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'Loading Server Analytics… $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'Match source';

  @override
  String get imdbTop250Movies => 'IMDb Top 250 Movies';

  @override
  String get imdbTop250TvShows => 'IMDb Top 250 TV Shows';

  @override
  String get imdbMostPopularMovies => 'IMDb Most Popular Movies';

  @override
  String get imdbMostPopularTvShows => 'IMDb Most Popular TV Shows';

  @override
  String get imdbLowestRatedMovies => 'IMDb Lowest Rated Movies';

  @override
  String get imdbTopEnglishMovies => 'IMDb Top Rated English Movies';

  @override
  String get addToWatchlist => 'Add to Watchlist';

  @override
  String get removeFromWatchlist => 'Remove from Watchlist';

  @override
  String get watchlistUpdateFailed => 'Couldn\'t update watchlist';

  @override
  String get adminSearchParameters => 'Search Parameters';

  @override
  String get adminCurrentMetadata => 'Current Metadata';

  @override
  String get adminLabelYear => 'Year';

  @override
  String get adminReplaceImages => 'Replace existing images';

  @override
  String get adminBackToSearch => 'Back to Search Criteria';

  @override
  String get grouping => 'Grouping';

  @override
  String get groupByType => 'Group by Type';

  @override
  String get playlistTypes => 'Playlist Types';

  @override
  String get playlistTypeVideo => 'Video';

  @override
  String get playlistTypeMusicVideo => 'Music Video';

  @override
  String get playlistTypeAudio => 'Audio (Music)';

  @override
  String get playlistTypeAudiobook => 'Audiobook';

  @override
  String get playlistTypeBook => 'Book';

  @override
  String get playlistTypePhoto => 'Photo';

  @override
  String get playlistTypeMixed => 'Mixed';

  @override
  String get videoPlaylistsSection => 'Video Playlists';

  @override
  String get musicVideoPlaylistsSection => 'Music Video Playlists';

  @override
  String get audioPlaylistsSection => 'Audio Playlists';

  @override
  String get audiobookPlaylistsSection => 'Audiobook Playlists';

  @override
  String get bookPlaylistsSection => 'Book Playlists';

  @override
  String get photoPlaylistsSection => 'Photo Playlists';

  @override
  String get mixedPlaylistsSection => 'Mixed Playlists';

  @override
  String get currentTime => 'Current Time';

  @override
  String get playbackTimeDisplay => 'Progress Bar Time';

  @override
  String get settingsPlaybackTimeDisplayDescription =>
      'Choose which time labels appear around the playback progress bar.';

  @override
  String get playbackTimeTotal => 'Total duration';

  @override
  String get playbackTimeRemaining => 'Time remaining';

  @override
  String get playbackTimeEndsAt => 'Ends at';

  @override
  String get playbackTimeElapsed => 'Time elapsed';

  @override
  String get playbackTimeVideoSection => 'Video Player';

  @override
  String get playbackTimeMusicSection => 'Music Player';

  @override
  String get playbackTimeSlotDescription =>
      'Choose what is shown here, or hide it.';

  @override
  String get playbackTimeAboveBarLeft => 'Above bar, left';

  @override
  String get playbackTimeAboveBarCenter => 'Above bar, centre';

  @override
  String get playbackTimeAboveBarRight => 'Above bar, right';

  @override
  String get playbackTimeBelowBarLeft => 'Below bar, left';

  @override
  String get playbackTimeBelowBarCenter => 'Below bar, centre';

  @override
  String get playbackTimeBelowBarRight => 'Below bar, right';

  @override
  String get settingsMusicPlaybackTimeDescription =>
      'Choose what is shown on the right side of the music progress bar.';

  @override
  String get groupByTitle => 'Group By';

  @override
  String get groupByDecade => 'Decade (Year)';

  @override
  String get groupByParentalRating => 'Parental Rating';

  @override
  String get groupByStudio => 'Studio';

  @override
  String get showAlphabeticalFilters => 'Show Alphabet';

  @override
  String get personalRatingStyle => 'Personal rating style';

  @override
  String get personalRatingThumbs => 'Like / dislike';

  @override
  String get personalRatingStars => '5 stars';

  @override
  String get personalRatingNumeric => 'Numeric score out of 10';

  @override
  String get rate => 'Rate';

  @override
  String get like => 'Like';

  @override
  String get dislike => 'Dislike';

  @override
  String get personalRatingClear => 'Clear rating';

  @override
  String get personalRatingRated => 'Rated';

  @override
  String get personalRatingMine => 'My Rating';

  @override
  String get personalRatingSaveFailed => 'Could not save rating';

  @override
  String get increase => 'Increase';

  @override
  String get decrease => 'Decrease';

  @override
  String personalRatingOutOfTen(String rating) {
    return '$rating / 10';
  }

  @override
  String personalRatingOutOfFive(String rating) {
    return '$rating / 5';
  }

  @override
  String get filterInProgress => 'In Progress';

  @override
  String get filterUnreleased => 'Unreleased';

  @override
  String get filterTrailers => 'Trailers';

  @override
  String get filterExtras => 'Extras';

  @override
  String get filterThemeSongs => 'Theme Songs';

  @override
  String get filterThemeVideos => 'Theme Videos';

  @override
  String get source => 'Source';

  @override
  String get years => 'Years';

  @override
  String get audioLanguage => 'Audio Language';

  @override
  String get subtitleLanguage => 'Subtitle Language';

  @override
  String get clearFilters => 'Clear Filters';

  @override
  String get seerrShortcutsRow => 'Seerr Browse';

  @override
  String get seerrReleased => 'Released';

  @override
  String get seerrMinRating => 'Minimum Rating';

  @override
  String get seerrMinVotes => 'Minimum Votes';

  @override
  String get seerrOriginalLanguage => 'Original Language';

  @override
  String get seerrRuntime => 'Run time';

  @override
  String get subtitleHdrSeparate => 'Separate HDR Style';

  @override
  String get subtitleHdrSeparateSubtitle =>
      'White is much brighter in HDR than in SDR, so a dimmer style here avoids the glare';

  @override
  String get scrollSensitivity => 'Scroll Sensitivity';

  @override
  String get scrollSensitivitySubtitle =>
      'How far one mouse wheel notch scrolls';

  @override
  String get mediaDetailsAndSpoilers => 'Media Details and Spoilers';

  @override
  String get openTrailersExternally => 'Open Trailers in External App';

  @override
  String get openTrailersExternallySubtitle =>
      'Trailers open in the YouTube app or browser instead of the built-in player';

  @override
  String get hideDetailsMediaDescription =>
      'Hide Media Description on Details Page';

  @override
  String get hideDetailsMediaDescriptionSubtitle =>
      'Hide the movie or episode descriptive text.';

  @override
  String get detailUseSeriesThumbnails =>
      'Use Series Thumbnails on Details Page';

  @override
  String get detailUseSeriesThumbnailsSubtitle =>
      'Replace all thumbnails on Classic details page with series thumbnail';

  @override
  String get hideHomeMediaDescription =>
      'Hide Media Description on Details Page';

  @override
  String get hideHomeMediaDescriptionSubtitle =>
      'Hide the movie or episode descriptive text.';

  @override
  String get continueWatchingAndNextUpHeader => 'Continue Watching and Next Up';

  @override
  String get setupSkip => 'Skip setup';

  @override
  String get setupNavbarQuestion => 'Where should navigation go?';

  @override
  String get setupMediaBarQuestion =>
      'How should the top of your Home screen look?';

  @override
  String get setupHomeRowsQuestion => 'How should your rows look?';

  @override
  String get setupDetailQuestion =>
      'How should a movie or show look when you open it?';

  @override
  String get setupTourQuestion => 'You\'re set. Here\'s what else is in here.';

  @override
  String get setupStyleClassic => 'Classic';

  @override
  String get setupStyleModern => 'Modern';

  @override
  String get setupRowsClassicHint => 'Compact. More rows on screen at once.';

  @override
  String get setupRowsModernHint => 'Larger cards with titles underneath.';

  @override
  String get setupDetailClassicHint => 'Everything centred in one stack.';

  @override
  String get setupDetailModernHint =>
      'Cinematic, with tabs for cast and extras.';

  @override
  String get setupStyleSpotlight => 'Spotlight';

  @override
  String get setupDetailSpotlightHint =>
      'Hero-first, with pop-up cards for cast and extras.';

  @override
  String get setupStyleNouveau => 'Nouveau';

  @override
  String get setupDetailNouveauHint =>
      'Full-screen, with sections stacked instead of tabs.';

  @override
  String get setupStyleMinimalist => 'Minimalist';

  @override
  String get setupDetailMinimalistHint =>
      'Artwork, one play button and the episodes.';

  @override
  String get setupStylePremiere => 'Premiere';

  @override
  String get marqueeArtist => 'Artist';

  @override
  String get setupPickALook => 'Pick a look';

  @override
  String get setupTourMoreHeader => 'There is more waiting in Settings';

  @override
  String get setupTourBulletRequests => 'Seerr requests';

  @override
  String get setupTourBulletThemes => 'Custom themes';

  @override
  String get setupTourBulletDownloads => 'Offline downloads';

  @override
  String get setupTourBulletMore => 'And plenty more';

  @override
  String get moonbaseFeatureRows => 'Custom rows from your favourite lists';

  @override
  String get runSetupAgain => 'Run setup again';

  @override
  String get serverMessages => 'Messages';

  @override
  String get serverMessagesEmpty => 'No messages from your server yet';

  @override
  String get serverMessagesMarkAllRead => 'Mark all as read';

  @override
  String get serverMessagesShowButton => 'Show messages button';

  @override
  String get serverMessagesShowButtonSubtitle =>
      'Adds a button to the menu for messages sent by your server admin';

  @override
  String get showBookDiscoverTab => 'Show Book Library Discovery';

  @override
  String get showBookDiscoverTabDescription =>
      'Browse titles from Open Library and LibriVox in your book and audiobook libraries';

  @override
  String get autoDownloadNewEpisodes => 'Auto-download new episodes';

  @override
  String get autoDownloadStop => 'Stop auto-download';

  @override
  String autoDownloadKeepUnwatchedSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Downloads new episodes, up to $count unwatched at a time',
      one: 'Downloads new episodes, up to 1 unwatched at a time',
      zero: 'Downloads every new episode',
    );
    return '$_temp0';
  }

  @override
  String autoDownloadStopSubtitle(String quality) {
    return 'On • $quality';
  }

  @override
  String get autoDownloadTranscodedForegroundNote =>
      'Transcoded qualities only download while Moonfin is open. Original quality also downloads in the background.';

  @override
  String get autoDownloadTranscodedRunningNote =>
      'Transcoded downloads can\'t resume after an interruption and start over from the beginning. Original quality can resume.';

  @override
  String get autoDownloadForegroundOnly =>
      'Downloads only while Moonfin is open';

  @override
  String get autoDownloadQualityTitle => 'Auto-download quality';

  @override
  String autoDownloadEnabledFor(String title) {
    return 'Auto-download enabled for $title';
  }

  @override
  String autoDownloadStoppedFor(String title) {
    return 'Auto-download stopped for $title';
  }

  @override
  String get autoDownloadSection => 'Automatic downloads';

  @override
  String get autoDownloadEnable => 'Enable automatic downloads';

  @override
  String get autoDownloadEnableSubtitle =>
      'Downloads new episodes of the series you follow. Existing episodes can still be downloaded manually.';

  @override
  String get autoDownloadKeepUnwatched => 'Keep unwatched episodes';

  @override
  String get autoDownloadKeepAll => 'All';

  @override
  String get autoDownloadDelete => 'Delete downloaded episodes';

  @override
  String get autoDownloadDeleteNever => 'Never';

  @override
  String get autoDownloadDeleteImmediately => 'Right after watching';

  @override
  String get autoDownloadDeleteAfterDay => '1 day after watching';

  @override
  String get autoDownloadDeleteAfterWeek => '1 week after watching';

  @override
  String get autoDownloadBackgroundRefresh => 'Check in the background';

  @override
  String get autoDownloadBackgroundRefreshSubtitle =>
      'Allow the system to check for new episodes periodically while Moonfin is closed';

  @override
  String get autoDownloadBackgroundRefreshDenied =>
      'Background App Refresh is disabled for Moonfin. Enable it in iOS Settings.';

  @override
  String get autoDownloadBackgroundRestrictedAndroid =>
      'Background usage is restricted for Moonfin in Android Settings.';

  @override
  String get autoDownloadCheckNow => 'Check now';

  @override
  String get autoDownloadChecking => 'Checking...';

  @override
  String get autoDownloadNeverChecked => 'Not checked yet';

  @override
  String autoDownloadLastCheck(String when, int queued) {
    String _temp0 = intl.Intl.pluralLogic(
      queued,
      locale: localeName,
      other: '$queued episodes queued',
      one: '1 episode queued',
      zero: 'nothing new',
    );
    return 'Last check $when: $_temp0';
  }

  @override
  String autoDownloadLastCheckFailed(String when, String error) {
    return 'Last check $when failed: $error';
  }

  @override
  String get autoDownloadFollowedSeries => 'Followed series';

  @override
  String get autoDownloadNoSubscriptions =>
      'Open a series and choose \"Auto-download new episodes\" from its download menu';

  @override
  String get autoDownloadRemove => 'Stop following';

  @override
  String get autoDownloadStorageFull => 'Not enough storage';

  @override
  String get autoDownloadWaitingForWifi => 'Waiting for WiFi';

  @override
  String get downloadNotificationRunning => 'Downloading';

  @override
  String downloadNotificationRunningBatch(int done, int total) {
    return 'Downloading ($done/$total)';
  }

  @override
  String downloadNotificationProgress(String name, int percent) {
    return '$name — $percent%';
  }

  @override
  String downloadNotificationTransfer(
    String name,
    String progress,
    String timeRemaining,
  ) {
    return '$name — $progress · $timeRemaining';
  }

  @override
  String downloadNotificationStarting(String name) {
    return '$name...';
  }

  @override
  String downloadNotificationCompleteTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Downloads complete',
      one: 'Download complete',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSaved(String name) {
    return '$name saved for offline';
  }

  @override
  String downloadNotificationSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items saved for offline',
      one: '1 item saved for offline',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSeriesEpisodes(String series, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count episodes',
      one: '1 episode',
    );
    return '$series: $_temp0';
  }

  @override
  String get downloadNotificationFailedTitle => 'Download failed';

  @override
  String downloadNotificationFailedBody(String name, String error) {
    return '$name: $error';
  }

  @override
  String get serverMessagesNotificationTitle => 'Remote message';

  @override
  String get serverMessagesNotificationReceived => 'Message received';

  @override
  String get downloadStorageLimitReached =>
      'Storage limit reached. Free up space or increase the limit.';

  @override
  String downloadNotEnoughStorage(String needed, String free) {
    return 'Not enough storage: $needed needed, $free free';
  }

  @override
  String get autoDownloadStorageFullTitle =>
      'Not enough storage for new episodes';

  @override
  String autoDownloadStorageFullBody(int count, String name, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count episodes are waiting for space.',
      one: '$name needs $size.',
    );
    return '$_temp0 Free up space or raise the download limit.';
  }

  @override
  String get pageTransitions => 'Page Transitions';

  @override
  String get pageTransitionsSubtitle =>
      'Adjusts fade time when navigating between pages';

  @override
  String get navigationSpeed => 'Navigation Speed';

  @override
  String get navigationSpeedSubtitle =>
      'Adjusts how quickly the focus indicator moves between items and rows';

  @override
  String get modernCardsTransitionSpeed => 'Modern Cards Transition Speed';

  @override
  String get modernCardsTransitionSpeedSubtitle =>
      'Adjusts animation speed when expanding focused modern cards';

  @override
  String get animationSpeedExtraSlow => 'Extra Slow';

  @override
  String get animationSpeedSlow => 'Slow';

  @override
  String get animationSpeedMedium => 'Medium';

  @override
  String get animationSpeedFast => 'Fast';

  @override
  String get animationSpeedOff => 'Off';

  @override
  String get pageTransitionFadeNone => 'No Fade';

  @override
  String get pageTransitionFadeShort => 'Short Fade';

  @override
  String get pageTransitionFadeMedium => 'Medium Fade';

  @override
  String get pageTransitionFadeLong => 'Long Fade';

  @override
  String get siriRemoteSwipeSensitivity => 'Touchpad swipe sensitivity';

  @override
  String get siriRemoteSwipeSensitivityDescription =>
      'How far focus moves for each swipe on the Siri Remote touchpad';

  @override
  String get keepVideoClearOfDynamicIsland =>
      'Keep video clear of the Dynamic Island';

  @override
  String get keepVideoClearOfDynamicIslandDescription =>
      'In landscape the camera housing covers one edge of the screen. This holds the picture back from it, which only changes anything for video wide enough to reach that far.';

  @override
  String get bottomNavbarTabsAutomatic => 'Automatic';

  @override
  String get bottomNavbarTabsAvailable => 'Available';

  @override
  String get detailsPage => 'Details Page';

  @override
  String get integrations => 'Integrations';

  @override
  String get advancedPlayback => 'Advanced Playback';

  @override
  String get playlistSortReleaseDate => 'Release Date';

  @override
  String get playlistSortRuntime => 'Runtime';

  @override
  String get playlistSortLastPlayed => 'Last Played';

  @override
  String get playlistSortPlayCount => 'Play Count';

  @override
  String get playlistSortRandom => 'Random';

  @override
  String get librarySortPlaylistOrder => 'Playlist Order';

  @override
  String get librarySortDateAdded => 'Date Added';

  @override
  String get librarySortDateEpisodeAdded => 'Date Episode Added';

  @override
  String get librarySortParentalRating => 'Parental Rating';

  @override
  String get librarySortMyRating => 'My Rating';

  @override
  String get librarySortAlbumArtist => 'Album Artist';

  @override
  String get librarySortAlbum => 'Album';

  @override
  String get librarySortArtist => 'Artist';

  @override
  String get librarySortGenre => 'Genre';

  @override
  String get homeScreenBackdropFullScreen => 'Full Screen';

  @override
  String get detailsBackdropFullScreen => 'Full Screen';

  @override
  String get detailsBackdropFit => 'Fit';

  @override
  String get recordPromptNow => 'Now';

  @override
  String get recordPromptTomorrow => 'Tomorrow';

  @override
  String get siloApproveSignInApprove => 'Approve';

  @override
  String siloTooManyAttemptsWait(String wait) {
    return 'Too many attempts. Try again in $wait.';
  }

  @override
  String get musicSortYear => 'Year';

  @override
  String get musicFilter => 'Filter';

  @override
  String get musicMixRediscoverSubtitle =>
      'Favourites you haven\'t played lately';

  @override
  String bookFavoriteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count\nfavourites',
      one: '1 favourite',
    );
    return '$_temp0';
  }

  @override
  String get settingsPreviewSaved => 'Saved';

  @override
  String get calendarSettingsView => 'View';

  @override
  String get calendarSettingsScope => 'Show';

  @override
  String get calendarSettingsScopeDescription =>
      'My shows keeps the series you favourited or started watching';

  @override
  String get calendarSettingsSpecials => 'Specials';

  @override
  String get calendarSettingsColorBy => 'Colour by';

  @override
  String get calendarSettingsColorByType => 'Type';

  @override
  String get calendarSettingsActions => 'Actions';

  @override
  String get afterHoursPlay => 'Play';

  @override
  String get afterHoursStart => 'Start';

  @override
  String get afterHoursCastSkipIntro => 'Skip Intro';

  @override
  String get afterHoursCastStatic => 'Static';

  @override
  String get topNavbarStyleClassic => 'Classic';

  @override
  String get sidebarStyleClassic => 'Classic';

  @override
  String get siloSectionSeasonalChristmasFavorites => 'Christmas Favourites';

  @override
  String get siloSectionSeasonalFamilyMovieNightFavorites =>
      'Family Favourites';

  @override
  String get siloSectionSeasonalHalloweenFavorites => 'Halloween Favourites';

  @override
  String get siloSectionSeasonalSaturdayMorningModern =>
      'Saturday Morning Favourites';

  @override
  String get siloSectionSeasonalThanksgivingFeelGood => 'Feel-Good Favourites';

  @override
  String get siloSectionSeasonalValentinesFavorites =>
      'Valentine\'s Favourites';

  @override
  String get sharedKeep => 'Keep';

  @override
  String get originalTitleModeOff => 'Off';

  @override
  String get readerLayoutVertical => 'Vertical';

  @override
  String get readerThemeOriginal => 'Original';

  @override
  String get readerThemeCalm => 'Calm';

  @override
  String get readerFontMono => 'Mono';

  @override
  String get readerInvertColors => 'Invert colours';

  @override
  String get readerFontBook => 'Book';

  @override
  String get favoriteMoviesRow => 'Favourite Movies';

  @override
  String get favoriteSeriesRow => 'Favourite Series';

  @override
  String get favoriteEpisodesRow => 'Favourite Episodes';

  @override
  String get favoritePeopleRow => 'Favourite People';

  @override
  String get favoriteArtistsRow => 'Favourite Artists';

  @override
  String get favoriteMusicVideosRow => 'Favourite Music Videos';

  @override
  String get favoriteAlbumsRow => 'Favourite Albums';

  @override
  String get favoriteSongsRow => 'Favourite Songs';
}
