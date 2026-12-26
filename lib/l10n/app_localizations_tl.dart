// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Tagalog (`tl`).
class AppLocalizationsTl extends AppLocalizations {
  AppLocalizationsTl([String locale = 'tl']) : super(locale);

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
  String get animeMarkerPending => 'Nakabinbin';

  @override
  String get animeMarkerRecap => 'Recap';

  @override
  String get interfaceLanguage => 'Wika ng Interface';

  @override
  String get systemLanguageDefault => 'Default ng System';

  @override
  String get signIn => 'Mag-sign In';

  @override
  String get signingIn => 'Signing in...';

  @override
  String get empty => 'Walang laman';

  @override
  String connectingToServer(String serverName) {
    return 'Kumokonekta sa $serverName';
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
      'Ilagay ang code na ito sa web dashboard ng iyong server:';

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
  String get waitingForAuthorization => 'Naghihintay ng awtorisasyon...';

  @override
  String get back => 'Bumalik';

  @override
  String get serverUnavailable => 'Hindi available ang server';

  @override
  String get loginFailed => 'Nabigo ang pag-login';

  @override
  String get loginForbidden =>
      'This account can\'t sign in right now. It may be outside its allowed hours, locked or disabled. Try again later or ask an administrator.';

  @override
  String quickConnectUnavailable(String detail) {
    return 'Hindi available ang QuickConnect: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'Hindi available ang QuickConnect ($status): $detail';
  }

  @override
  String get whosWatching => 'Sino nanonood?';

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
  String get accountActive => 'Aktibo';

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
  String get avatarPickerPeople => 'Mga tao';

  @override
  String get avatarPickerAnimals => 'Animals';

  @override
  String get avatarPickerUse => 'Use this avatar';

  @override
  String get avatarPickerUpdated => 'Profile picture updated';

  @override
  String get avatarPickerUploadPhoto => 'Upload a photo';

  @override
  String get avatarPickerNow => 'Ngayon';

  @override
  String get avatarPickerNew => 'New';

  @override
  String get avatarPickerYourPicture => 'Your picture now';

  @override
  String get avatarPickerKeepCurrent => 'Keep your current picture';

  @override
  String get addUser => 'Magdagdag ng User';

  @override
  String get selectServer => 'Piliin ang Server';

  @override
  String appVersionFooter(String version) {
    return 'Moonfin bersyon $version';
  }

  @override
  String get savedServers => 'Mga Naka-save na Server';

  @override
  String get discoveredServers => 'Mga Natuklasan na Server';

  @override
  String get noneFound => 'Walang nahanap';

  @override
  String get unableToConnectToServer => 'Hindi makakonekta sa server';

  @override
  String get addServer => 'Magdagdag ng Server';

  @override
  String get embyConnect => 'Emby Kumonekta';

  @override
  String get removeServer => 'Alisin ang Server';

  @override
  String removeServerConfirmation(String serverName) {
    return 'Alisin ang \"$serverName\" sa iyong mga server?';
  }

  @override
  String get cancel => 'Kanselahin';

  @override
  String get remove => 'Alisin';

  @override
  String get connectToServer => 'Kumonekta sa Server';

  @override
  String get serverAddress => 'Address ng Server';

  @override
  String get serverAddressHint => 'https://your-server.example.com';

  @override
  String get connect => 'Kumonekta';

  @override
  String get secureStorageUnavailable =>
      'Hindi Available ang Ligtas na Imbakan';

  @override
  String get secureStorageUnavailableMessage =>
      'Hindi ma-access ng Moonfin ang keyring ng iyong system. Maaaring magpatuloy ang pag-log in, ngunit maaaring hindi available ang secure na imbakan ng token hanggang sa ma-unlock ang keyring.';

  @override
  String get ok => 'OK';

  @override
  String get settingsAppearanceTheme => 'Tema ng App';

  @override
  String get detailScreenStyle => 'Istilo ng detail screen';

  @override
  String get detailScreenStyleSubtitle =>
      'Ang Classic ay ang orihinal na nakasentrong layout ng Moonfin. Ang Modern ay isang responsive na cinematic na layout.';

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
  String get spotlightCollectionsCard => 'Mga koleksyon';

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
  String get expandedTabs => 'Mga Naka-expand na Tab';

  @override
  String get expandedTabsSubtitle =>
      'Awtomatikong ipakita ang nilalaman ng tab habang nagba-browse ng mga tab. I-off para manu-manong buksan at isara ang bawat tab.';

  @override
  String get showTechnicalDetails => 'Ipakita ang Mga Teknikal na Detalye?';

  @override
  String get showTechnicalDetailsSubtitle =>
      'Ipakita ang impormasyon ng codec, resolution, at stream sa buod ng banner';

  @override
  String get detailShowFullDate => 'Show Full Date';

  @override
  String get detailShowFullDateSubtitle =>
      'Show the full release or air date instead of only the year on details pages';

  @override
  String get recommendationSystem => 'Sistema ng Rekomendasyon';

  @override
  String get recommendationSystemSubtitle =>
      'Gamitin ang local-library na algorithm ng Moonfin Recommends o ang online na Similarity Metrics ng TMDb. Tandaan: Kailangan ng Seerr integration para sa mga online na rekomendasyon.';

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
      'Ilapat ang Limitasyon sa Parental Rating?';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'Limitahan ang mga suhestiyon ng Moonfin Recommends ayon sa parental rating ng target na media';

  @override
  String get interfaceStyle => 'Istilo ng Interface';

  @override
  String get interfaceStyleSubtitle =>
      'Tumutugma ang Automatic sa iyong device. Pumili ng Apple o Material para piliting gamitin ang isang hitsura.';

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
  String get glassQuality => 'Kalidad ng Glass';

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
      'Pinipili ng Auto ang pinakamahusay na glass effect para sa device na ito. Pinipilit ng Full ang tunay na blur; gumagamit ang Reduced ng magaan na glass na nakakatipid ng GPU power.';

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
      'Lumipat sa pagitan ng Moonfin at Neon Pulse nang hindi nire-restart ang app';

  @override
  String get customThemeTitle => 'Custom na Theme';

  @override
  String get customThemeSubtitle =>
      'Binabago ng mga custom na theme ang mga visual na elemento sa buong Moonfin. Pumili ng isa sa mga opsyong ito para tumugma sa iyong istilo.';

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
  String get themeMoonfinSubtitle =>
      'Kasalukuyang hitsura ng Moonfin na nagustuhan mo';

  @override
  String get themeNeonPulse => 'Neon Pulse';

  @override
  String get themeNeonPulseSubtitle =>
      'Synthwave styling na may magenta glow, cyan text, at mas malakas na chrome contrast';

  @override
  String get themeGlass => 'Glass';

  @override
  String get themeGlassSubtitle =>
      'Liquid-glass na istilo na may gumagalaw na gradient na backdrop, mga frosted na surface, at Apple-blue na accent';

  @override
  String get theme8BitHero => '8-bit Hero';

  @override
  String get theme8BitHeroSubtitle =>
      'Retro na pixel-art na istilo na may makapal na palette, blocky na mga border, matitinding drop-shadow, at pixel font';

  @override
  String get embyConnectSignInSubtitle =>
      'Mag-sign in gamit ang iyong Emby Connect account';

  @override
  String get emailOrUsername => 'Email o Username';

  @override
  String get selectAServer => 'Pumili ng Server';

  @override
  String get tryAgain => 'Subukan Muli';

  @override
  String get noLinkedServers =>
      'Walang naka-link na server sa Emby Connect account na ito';

  @override
  String get invalidEmbyConnectCredentials =>
      'Di-wastong mga kredensyal ng Emby Connect';

  @override
  String get invalidEmbyConnectLogin =>
      'Di-wastong username o password ng Emby Connect';

  @override
  String get embyConnectExchangeNotSupported =>
      'Hindi sinusuportahan ng server ang palitan ng Emby Connect';

  @override
  String get embyConnectNetworkError =>
      'Error sa network habang nakikipag-ugnayan sa Emby Connect o sa napiling server';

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
  String get loadingLinkedServers => 'Nilo-load ang mga naka-link na server...';

  @override
  String get connectingToServerEllipsis => 'Kumokonekta sa server...';

  @override
  String get noReachableAddress => 'Walang ibinigay na maabot na address';

  @override
  String get invalidServerExchangeResponse =>
      'Di-wastong tugon mula sa server exchange endpoint';

  @override
  String unableToConnectTo(String target) {
    return 'Hindi makakonekta sa $target';
  }

  @override
  String get exitApp => 'Lumabas sa Moonfin?';

  @override
  String get exitAppConfirmation => 'Sigurado ka bang gusto mong lumabas?';

  @override
  String get exit => 'Lumabas';

  @override
  String get gameMenu => 'Menu';

  @override
  String get gamePaused => 'Naka-pause';

  @override
  String get gameSaveState => 'I-save ang state';

  @override
  String get games => 'Mga Laro';

  @override
  String get gameLoadState => 'I-load ang state';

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
  String get gameEmulatorSettings => 'Mga setting ng emulator';

  @override
  String get gameNoCoreOptions => 'Walang naaayos na opsyon ang core na ito.';

  @override
  String get gameHoldToOpenMenu => 'Pindutin nang matagal para buksan ang menu';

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
      'Hindi pa suportado ang paglalaro sa device na ito.';

  @override
  String get noHomeRowsLoaded => 'Walang mga home row ang ma-load';

  @override
  String get noHomeRowsHint =>
      'Subukang i-refresh o bawasan ang mga aktibong seksyon ng tahanan.';

  @override
  String get retryHomeRows => 'Subukan muli ang Home Rows';

  @override
  String get guide => 'Patnubay';

  @override
  String get recordings => 'Mga recording';

  @override
  String get schedule => 'Iskedyul';

  @override
  String get series => 'Serye';

  @override
  String get noItemsFound => 'Walang nakitang mga item';

  @override
  String get home => 'Home';

  @override
  String get browseAll => 'I-browse Lahat';

  @override
  String get genres => 'Mga genre';

  @override
  String get collectionPlaceholder => 'Lalabas dito ang mga item sa koleksyon';

  @override
  String get browseByLetter => 'Mag-browse sa pamamagitan ng Liham';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'Ang alphabetical browse ay lalabas dito';

  @override
  String get suggestions => 'Mga mungkahi';

  @override
  String get suggestionsPlaceholder =>
      'Lalabas dito ang mga iminungkahing item';

  @override
  String get failedToLoadLibraries => 'Nabigong i-load ang mga library';

  @override
  String get noLibrariesFound => 'Walang nakitang mga aklatan';

  @override
  String get library => 'Library';

  @override
  String get displaySettings => 'Mga Setting ng Display';

  @override
  String get allGenres => 'Lahat ng Genre';

  @override
  String get noGenresFound => 'Walang nakitang genre';

  @override
  String failedToLoadFolderError(String error) {
    return 'Nabigong i-load ang folder: $error';
  }

  @override
  String get thisFolderIsEmpty => 'Walang laman ang folder na ito';

  @override
  String itemCountLabel(int count) {
    return '$count aytem';
  }

  @override
  String get failedToLoadFavorites => 'Nabigong i-load ang mga paborito';

  @override
  String get retry => 'Subukan muli';

  @override
  String get noFavoritesYet => 'Wala pang paborito';

  @override
  String get favorites => 'Mga paborito';

  @override
  String totalCountItems(int count) {
    return '$count Mga Item';
  }

  @override
  String get continuing => 'nagpapatuloy';

  @override
  String get ended => 'Natapos na';

  @override
  String get seriesStatusUnreleased => 'Unreleased';

  @override
  String get sortAndFilter => 'Pagbukud-bukurin at Salain';

  @override
  String get type => 'Uri';

  @override
  String get sortBy => 'Pagbukud-bukurin Ayon';

  @override
  String get display => 'Pagpapakita';

  @override
  String get imageType => 'Uri ng Larawan';

  @override
  String get posterSize => 'Laki ng Poster';

  @override
  String get small => 'Maliit';

  @override
  String get medium => 'Katamtaman';

  @override
  String get large => 'Malaki';

  @override
  String get extraLarge => 'Napakalaki';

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
    return '$name — Mga Genre';
  }

  @override
  String get views => 'Mga view';

  @override
  String get albums => 'Mga album';

  @override
  String get albumArtists => 'Mga Artist ng Album';

  @override
  String get artists => 'Mga artist';

  @override
  String get bookmarks => 'Mga bookmark';

  @override
  String get noSavedBookmarks =>
      'Wala pang naka-save na bookmark para sa pamagat na ito.';

  @override
  String get openBook => 'Buksan ang Aklat';

  @override
  String get chapter => 'Kabanata';

  @override
  String get page => 'Pahina';

  @override
  String get bookmark => 'Bookmark';

  @override
  String get justNow => 'Ngayon lang';

  @override
  String minutesAgo(int count) {
    return '${count}m ang nakalipas';
  }

  @override
  String hoursAgo(int count) {
    return '${count}h ang nakalipas';
  }

  @override
  String daysAgo(int count) {
    return '${count}d ang nakalipas';
  }

  @override
  String get discoverySubjects => 'Mga Paksa ng Pagtuklas';

  @override
  String get apply => 'Ilapat';

  @override
  String get openLink => 'Buksan ang Link';

  @override
  String get scanWithYourPhone => 'I-scan gamit ang iyong telepono';

  @override
  String get audiobookGenres => 'Mga Genre ng Audiobook';

  @override
  String get scrollLeft => 'Mag-scroll pakaliwa';

  @override
  String get scrollRight => 'Mag-scroll pakanan';

  @override
  String get scrollToTop => 'Scroll to top';

  @override
  String get couldNotLoadGenre => 'Hindi ma-load ang genre na ito sa ngayon.';

  @override
  String get continueReading => 'Magpatuloy sa Pagbabasa';

  @override
  String get savedHighlights => 'Naka-save na Highlight';

  @override
  String get continueListening => 'Ipagpatuloy ang Pakikinig';

  @override
  String get listen => 'Makinig ka';

  @override
  String get resume => 'Ituloy';

  @override
  String get failedToLoadLibrary => 'Nabigong i-load ang library';

  @override
  String get popularNow => 'Sikat Ngayon';

  @override
  String get savedForLater => 'Nai-save Para Sa Ibang Pagkakataon';

  @override
  String get topListens => 'Mga Nangungunang Pakikinig';

  @override
  String get unreadDiscoveries => 'Mga Hindi pa nababasang Discoveries';

  @override
  String get pickUpAgain => 'Pick Up Muli';

  @override
  String get bookHighlightsDescription =>
      'Ang iyong mga aklat na may mga highlight, paborito, o progreso sa pagbabasa.';

  @override
  String get handPickedFromLibrary => 'Pinili mula sa iyong library.';

  @override
  String get handPickedFromListeningQueue =>
      'Pinili mula sa iyong queue sa pakikinig.';

  @override
  String get booksWithHighlights =>
      'Mga aklat na may mga highlight, paborito, o progreso sa pagbabasa.';

  @override
  String get jumpBackNarration =>
      'Bumalik sa pagsasalaysay nang hindi hinahanap ang iyong lugar.';

  @override
  String get unreadBooksReady =>
      'Ang mga hindi pa nababasang libro ay handa na para sa susunod na tahimik na oras.';

  @override
  String get quickAccessFavorites =>
      'Mabilis na pag-access sa mga aklat na patuloy mong binabalikan.';

  @override
  String get searchAudiobooks => 'Maghanap ng mga audiobook';

  @override
  String get searchYourLibrary => 'Hanapin ang iyong library';

  @override
  String get pickUpStory => 'Kunin ang kuwento kung saan ka tumigil';

  @override
  String get savedPlacesChapters =>
      'Ang iyong mga na-save na lugar at hindi natapos na mga kabanata';

  @override
  String authorsCount(int count) {
    return '$count mga may-akda';
  }

  @override
  String genresCount(int count) {
    return '$count mga genre';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent% nakumpleto';
  }

  @override
  String get readyWhenYouAre => 'Handa kung kailan ka na';

  @override
  String get details => 'Mga Detalye';

  @override
  String get listeningRoom => 'Listening Room';

  @override
  String get bookmarksAndProgress => 'Mga Bookmark at Pag-unlad';

  @override
  String titlesArrangedForBrowsing(int count) {
    return '$count mga pamagat na inayos para sa pagbabasa-unang pagba-browse.';
  }

  @override
  String get titles => 'Mga title';

  @override
  String get allTitles => 'Lahat ng Pamagat';

  @override
  String get authors => 'Mga may-akda';

  @override
  String get browseByAuthor => 'Mag-browse Ayon sa May-akda';

  @override
  String get browseByGenre => 'Mag-browse Ayon sa Genre';

  @override
  String get discover => 'Tuklasin';

  @override
  String get noBookmarkedItems => 'Wala pang naka-bookmark na item';

  @override
  String get nothingMatchesSection =>
      'Wala pang tumutugma sa seksyong ito. Subukan ang isa pang tab o bumalik pagkatapos ng pag-sync ng library.';

  @override
  String get audiobooks => 'Mga Audiobook';

  @override
  String noLabelFound(String label) {
    return 'Walang nakitang $label';
  }

  @override
  String get folder => 'Folder';

  @override
  String get filters => 'Mga filter';

  @override
  String get readingStatus => 'Katayuan sa Pagbabasa';

  @override
  String get playedStatus => 'Naglaro na Katayuan';

  @override
  String get readStatus => 'Basahin';

  @override
  String get watched => 'Napanood na';

  @override
  String get unread => 'Hindi pa nababasa';

  @override
  String get unwatched => 'Hindi pa napanood';

  @override
  String get seriesStatus => 'Katayuan ng Serye';

  @override
  String get allLibraries => 'Lahat ng Aklatan';

  @override
  String get books => 'Mga libro';

  @override
  String get latestBooks => 'Mga Pinakabagong Aklat';

  @override
  String get latestAudiobooks => 'Mga Pinakabagong Audiobook';

  @override
  String get latestComics => 'Latest Comics';

  @override
  String get comics => 'Comics';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count na aklat',
      one: '1 aklat',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'Aklat';

  @override
  String get bookFormatAudiobook => 'Audiobook';

  @override
  String get bookFormatComic => 'Comic';

  @override
  String get noBooksFound =>
      'Walang nakitang mga aklat para sa may-akda na ito.';

  @override
  String get noBooksFoundDescription =>
      'This library does not contain any books, audiobooks, or comics yet.';

  @override
  String bookPercentRead(int percent) {
    return '$percent% nabasa';
  }

  @override
  String bookTimeLeft(String time) {
    return '$time na natitira';
  }

  @override
  String get bookHeroRead => 'Basahin';

  @override
  String get bookHeroListen => 'Pakinggan';

  @override
  String get author => 'May-akda';

  @override
  String get unknownAuthor => 'Hindi Kilalang May-akda';

  @override
  String get uncategorized => 'Hindi nakategorya';

  @override
  String get overview => 'Pangkalahatang-ideya';

  @override
  String get noLibrivoxDescription =>
      'Wala pang paglalarawan na ibinigay ng LibriVox para sa pamagat na ito.';

  @override
  String get readers => 'Mga mambabasa';

  @override
  String get openLinks => 'Buksan ang Mga Link';

  @override
  String get librivoxPage => 'Pahina ng LibriVox';

  @override
  String get internetArchive => 'Internet Archive';

  @override
  String get rssFeed => 'RSS Feed';

  @override
  String get downloadZip => 'I-download ang Zip';

  @override
  String sectionCountLabel(int count) {
    return '$count mga seksyon';
  }

  @override
  String firstPublished(int year) {
    return 'Unang na-publish $year';
  }

  @override
  String get noOpenLibraryOverview =>
      'Wala pang available na pangkalahatang-ideya mula sa Open Library para sa pamagat na ito.';

  @override
  String get subjects => 'Mga paksa';

  @override
  String get all => 'Lahat';

  @override
  String booksCount(int count) {
    return '$count mga aklat';
  }

  @override
  String get couldNotLoadSubject => 'Hindi ma-load ang paksang ito sa ngayon.';

  @override
  String get audiobookDetails => 'Mga Detalye ng Audiobook';

  @override
  String authorsCountTitle(int count) {
    return '$count Mga May-akda';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count na audiobook',
      one: '1 audiobook',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'Listahan ng Track';

  @override
  String get itemListPlaceholder => 'Lalabas dito ang listahan ng item';

  @override
  String get failedToLoad => 'Nabigong mag-load';

  @override
  String get delete => 'I-delete';

  @override
  String get save => 'I-save';

  @override
  String get moreLikeThis => 'Higit pang Tulad nito';

  @override
  String get castAndCrew => 'Cast at Crew';

  @override
  String get collection => 'Koleksyon';

  @override
  String get episodes => 'Mga episode';

  @override
  String get nextUp => 'Next Up';

  @override
  String get seasons => 'Mga season';

  @override
  String get chapters => 'Mga kabanata';

  @override
  String get features => 'Mga tampok';

  @override
  String get movies => 'Mga pelikula';

  @override
  String get musicVideos => 'Mga Music Video';

  @override
  String get other => 'Iba pa';

  @override
  String get discography => 'Discography';

  @override
  String get similarArtists => 'Mga Katulad na Artista';

  @override
  String get tableOfContents => 'Talaan ng mga Nilalaman';

  @override
  String get tracklist => 'Tracklist';

  @override
  String discNumber(int number) {
    return 'Disc $number';
  }

  @override
  String get biography => 'Talambuhay';

  @override
  String get authorDetails => 'Mga Detalye ng May-akda';

  @override
  String get noOverviewAvailable =>
      'Wala pang available na pangkalahatang-ideya para sa pamagat na ito.';

  @override
  String get noBiographyAvailable =>
      'Walang available na talambuhay para sa may-akda na ito.';

  @override
  String get unableToLoadAuthorDetails =>
      'Hindi ma-load ang mga detalye ng may-akda sa ngayon.';

  @override
  String published(int year) {
    return 'Nai-publish $year';
  }

  @override
  String get publicationDateUnknown => 'Hindi alam ang petsa ng publikasyon';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count na Season',
      one: '1 Season',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return 'Matatapos sa $time';
  }

  @override
  String get items => 'Mga Item';

  @override
  String get extras => 'Mga Extra';

  @override
  String get additionalParts => 'Additional Parts';

  @override
  String get behindTheScenes => 'Behind the Scenes';

  @override
  String get deletedScenes => 'Mga Deleted Scene';

  @override
  String get featurettes => 'Mga Featurette';

  @override
  String get interviews => 'Mga Panayam';

  @override
  String get scenes => 'Mga Eksena';

  @override
  String get shorts => 'Mga Short';

  @override
  String get trailers => 'Mga trailer';

  @override
  String timeRemaining(String time) {
    return '$time na natitira';
  }

  @override
  String endsIn(String time) {
    return 'Matatapos sa $time';
  }

  @override
  String get view => 'Tingnan';

  @override
  String get resumeReading => 'Ipagpatuloy ang Pagbabasa';

  @override
  String get read => 'Basahin';

  @override
  String resumeFrom(String position) {
    return 'Ipagpatuloy mula sa $position';
  }

  @override
  String get play => 'I-play';

  @override
  String get startOver => 'Magsimulang Muli';

  @override
  String get restart => 'I-restart';

  @override
  String get readOffline => 'Magbasa Offline';

  @override
  String get playOffline => 'Maglaro ng Offline';

  @override
  String get audio => 'Audio';

  @override
  String get subtitles => 'Mga subtitle';

  @override
  String get version => 'Bersyon';

  @override
  String get cast => 'I-cast';

  @override
  String get castMembers => 'I-cast';

  @override
  String get trailer => 'Trailer';

  @override
  String get finished => 'Tapos na';

  @override
  String get favorited => 'Paborito';

  @override
  String get favorite => 'Paborito';

  @override
  String get playlist => 'Playlist';

  @override
  String get downloaded => 'Na-download';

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
  String get downloadAll => 'I-download Lahat';

  @override
  String get download => 'I-download';

  @override
  String get deleteDownloaded => 'Tanggalin ang Na-download';

  @override
  String get goToSeries => 'Pumunta sa Serye';

  @override
  String get goToAlbum => 'Pumunta sa Album';

  @override
  String get goToArtist => 'Pumunta sa Artist';

  @override
  String get goToAlbumOrArtist => 'Go to Album or Artist';

  @override
  String get editMetadata => 'I-edit ang Metadata';

  @override
  String get less => 'Mas kaunti';

  @override
  String get more => 'Higit pa';

  @override
  String get deleteItem => 'Tanggalin ang Item';

  @override
  String get deletePlaylist => 'Tanggalin ang Playlist';

  @override
  String get deletePlaylistMessage =>
      'Tanggalin ang playlist na ito mula sa server?';

  @override
  String get deleteItemMessage => 'Tanggalin ang item na ito mula sa server?';

  @override
  String get failedToDeletePlaylist => 'Nabigong tanggalin ang playlist';

  @override
  String get failedToDeleteItem => 'Nabigong tanggalin ang item';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'Deletion operation failed with the following error: $error';
  }

  @override
  String get renamePlaylist => 'Palitan ang pangalan ng Playlist';

  @override
  String get playlistName => 'Pangalan ng playlist';

  @override
  String get deleteDownloadedAlbum => 'Tanggalin ang Na-download na Album';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return 'Tanggalin ang mga na-download na track para sa \"$title\"?';
  }

  @override
  String get downloadedTracksDeleted =>
      'Ang mga na-download na track ay tinanggal';

  @override
  String get downloadedTracksDeleteFailed =>
      'Hindi matanggal ang ilang na-download na track';

  @override
  String get noTracksLoaded => 'Walang na-load na mga track';

  @override
  String noItemsLoaded(String itemLabel) {
    return 'Walang na-load na $itemLabel';
  }

  @override
  String downloadingTitle(String title, int count) {
    return 'Dina-download ang $title ($count aytem)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'Sigurado ka bang gusto mong tanggalin ang \"$name\" mula sa server? Ang pagkilos na ito ay hindi maaaring i-undo.';
  }

  @override
  String get itemDeleted => 'Tinanggal ang item';

  @override
  String get noPlayableTrailerFound =>
      'Walang nahanap na puwedeng laruin na trailer.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'Hindi sinusuportahang format ng aklat: .$extension';
  }

  @override
  String get audioTrack => 'Audio Track';

  @override
  String get noOtherAudioTracks => 'No other audio tracks';

  @override
  String get subtitleTrack => 'Subtitle na Track';

  @override
  String get none => 'Wala';

  @override
  String get downloadSubtitlesLabel => 'Mag-download ng mga subtitle...';

  @override
  String get searchOpenSubtitlesPlugin =>
      'Maghanap gamit ang OpenSubtitles plugin';

  @override
  String get downloadSubtitles => 'Mag-download ng Mga Subtitle';

  @override
  String get searchingSubtitles => 'Searching for subtitles…';

  @override
  String get fetchingSubtitles => 'Fetching subtitles';

  @override
  String get downloadingSubtitle => 'Downloading subtitle…';

  @override
  String get selectedSubtitleInvalid => 'Ang napiling subtitle ay hindi wasto.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'Na-download at napili ang subtitle: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'Na-download ang subtitle. Maaaring tumagal ng ilang sandali upang lumitaw habang nire-refresh ng Jellyfin ang item.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return 'Walang nakitang malayuang subtitle para sa $language.';
  }

  @override
  String get selectVersion => 'Piliin ang Bersyon';

  @override
  String versionNumber(int number) {
    return 'Bersyon $number';
  }

  @override
  String get downloadAllQuality => 'I-download Lahat — Kalidad';

  @override
  String get downloadQuality => 'Kalidad ng Pag-download';

  @override
  String get downloadQualityHigh => 'High';

  @override
  String get downloadQualityMedium => 'Katamtaman';

  @override
  String get downloadQualityLow => 'Low';

  @override
  String get downloadQualityMobile => 'Mobile';

  @override
  String get originalFileNoReencoding =>
      'Orihinal na file, walang muling pag-encode';

  @override
  String get originalFilesNoReencoding =>
      'Mga orihinal na file, walang muling pag-encode';

  @override
  String get noEpisodesLoaded => 'Walang na-load na mga episode';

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
    return 'Dina-download ang $name ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'Tanggalin ang mga Na-download na File';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return 'Tanggalin ang mga lokal na file para sa $typeLabel?\n\nIto ay magpapalaya ng espasyo sa imbakan. Maaari mong muling i-download sa ibang pagkakataon.';
  }

  @override
  String get downloadedFilesDeleted =>
      'Ang mga na-download na file ay tinanggal';

  @override
  String get failedToDeleteFiles => 'Nabigong tanggalin ang mga file';

  @override
  String get deleteFiles => 'Tanggalin ang mga File';

  @override
  String get director => 'DIREKTOR';

  @override
  String get starring => 'STARRING';

  @override
  String get directors => 'MGA DIREKTOR';

  @override
  String get writer => 'MANUNULAT';

  @override
  String get writers => 'MGA MANUNULAT';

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
    return '+$count higit pa';
  }

  @override
  String totalEpisodes(int count) {
    return '$count Mga Episode';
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
    return 'Kabanata $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count na track',
      one: '1 track',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count na kabanata',
      one: '1 kabanata',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'Ipinanganak $date';
  }

  @override
  String died(String date) {
    return 'Namatay $date';
  }

  @override
  String age(int age) {
    return 'Edad $age';
  }

  @override
  String get showLess => 'Magpakita ng Mas Kaunti';

  @override
  String get readMore => 'Magbasa pa';

  @override
  String get shuffle => 'I-shuffle';

  @override
  String get shuffleAll => 'Shuffle All';

  @override
  String get shuffleAllMusic => 'I-shuffle ang lahat ng musika';

  @override
  String get carSignInPrompt => 'Mag-sign in sa Moonfin sa iyong telepono';

  @override
  String get carServerUnreachable => 'Hindi maabot ang iyong server';

  @override
  String get carListenNow => 'Listen Now';

  @override
  String get carRecentlyPlayed => 'Recently Played';

  @override
  String get carInstantMix => 'Instant Mix';

  @override
  String downloadsCount(int count) {
    return '$count mga pag-download';
  }

  @override
  String get perfectMatch => 'Perpektong tugma';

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
    return 'Ang malayuang subtitle na $action ay nangangailangan ng Jellyfin pahintulot sa pamamahala ng subtitle para sa user na ito.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'Ang item na ito ay hindi mahanap sa server para sa malayuang subtitle $action.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'Nabigo ang malayuang subtitle $action: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'Nabigo ang remote subtitle $action (HTTP $status).';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'Nabigo sa $action mga malayuang subtitle.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return 'lahat ng na-download na episode para sa \"$name\"';
  }

  @override
  String get deleteSeasonFiles =>
      'lahat ng na-download na episode sa season na ito';

  @override
  String get stillWatching => 'Nanonood pa rin?';

  @override
  String get unableToLoadTrailerStream =>
      'Hindi ma-load ang stream ng trailer.';

  @override
  String get trailerTimedOut => 'Nag-time out ang trailer habang naglo-load.';

  @override
  String get playbackFailedForTrailer =>
      'Nabigo ang pag-playback para sa trailer na ito.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'Hindi available ang pag-cast sa panahon ng offline na pag-playback.';

  @override
  String castActionFailed(String label, String error) {
    return '$label nabigo ang pagkilos: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'Nabigong itakda ang dami ng cast: $error';
  }

  @override
  String castControlsTitle(String label) {
    return '$label Mga kontrol';
  }

  @override
  String get deviceVolume => 'Dami ng Device';

  @override
  String get unavailable => 'Hindi magagamit';

  @override
  String get pause => 'I-pause';

  @override
  String get syncPosition => 'Posisyon ng Pag-sync';

  @override
  String stopCast(String label) {
    return 'Huminto $label';
  }

  @override
  String get playerQueue => 'Playback queue';

  @override
  String get playerPreviousQueueItem => 'Previous queue item';

  @override
  String get playerNextQueueItem => 'Next queue item';

  @override
  String get queueIsEmpty => 'Walang laman ang pila';

  @override
  String trackNumber(int number) {
    return 'Subaybayan ang $number';
  }

  @override
  String get remotePlayback => 'Remote Playback';

  @override
  String get castingToGoogleCast => 'Nag-cast sa Google Cast';

  @override
  String get castingViaAirPlay => 'Pag-cast sa pamamagitan ng AirPlay';

  @override
  String get castingViaDlna => 'Pag-cast sa pamamagitan ng DLNA';

  @override
  String secondsCount(int seconds) {
    return '$seconds segundo';
  }

  @override
  String get longPressToUnlock => 'Pindutin nang matagal upang i-unlock';

  @override
  String get off => 'Naka-off';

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
  String get audioDelay => 'Pagkaantala ng Audio';

  @override
  String delayMinusMs(int value) {
    return '-${value}ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+${value}ms';
  }

  @override
  String get subtitleDelay => 'Pagkaantala ng Subtitle';

  @override
  String get reset => 'I-reset';

  @override
  String get unknown => 'Hindi kilala';

  @override
  String get unknownSize => 'Unknown Size';

  @override
  String get unknownCodec => 'Unknown Codec';

  @override
  String get playbackInformation => 'Impormasyon sa Pag-playback';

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
  String get keyNameDelete => 'I-delete';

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
  String get playback => 'Pag-playback';

  @override
  String get playMethod => 'Paraan ng Paglalaro';

  @override
  String get directPlay => 'Direktang Paglalaro';

  @override
  String get directStream => 'Direktang Stream';

  @override
  String get transcoding => 'Transcoding';

  @override
  String get transcodeReasons => 'Mga Dahilan ng Transcode';

  @override
  String get player => 'Player';

  @override
  String get container => 'Lalagyan';

  @override
  String get bitrate => 'Bitrate';

  @override
  String get video => 'Video';

  @override
  String get resolution => 'Resolusyon';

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
  String get channels => 'Mga channel';

  @override
  String get format => 'Format';

  @override
  String get external => 'Panlabas';

  @override
  String get embedded => 'Naka-embed';

  @override
  String castSessionError(String protocol) {
    return '$protocol error sa session';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'Nabigong i-load ang mga detalye ng libro: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'Ang EPUB rendering in-app ay hindi pa available sa platform na ito.';

  @override
  String get bookReadingUnavailableTitle => 'Books can\'t be read on Apple TV';

  @override
  String get bookReadingUnavailableMessage =>
      'Open it in Moonfin on a phone, tablet or computer to read it. Audiobooks still play here.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'Ang format na ito (.$extension) ay hindi pa maaaring i-render in-app.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'Hindi available ang naka-embed na pag-render ng dokumento sa platform na ito.';

  @override
  String get couldNotOpenExternalViewer =>
      'Hindi mabuksan ang panlabas na viewer.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'Nabigong buksan ang in-app reader: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'Nai-save na ang bookmark sa $label.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'Idinagdag ang bookmark: $label';
  }

  @override
  String get noBookmarksYet =>
      'Wala pang bookmark.\nI-tap ang icon ng bookmark habang nagbabasa para i-save ang iyong posisyon.';

  @override
  String get noTableOfContentsAvailable =>
      'Walang available na talaan ng nilalaman';

  @override
  String pageLabel(int number) {
    return 'Pahina $number';
  }

  @override
  String get position => 'Posisyon';

  @override
  String get bookReader => 'Book Reader';

  @override
  String formatExtension(String extension) {
    return 'Format: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent% nabasa';
  }

  @override
  String get updating => 'Ina-update...';

  @override
  String get markUnread => 'Markahan na Hindi Nabasa';

  @override
  String get markAsRead => 'Markahan bilang Nabasa';

  @override
  String get reloadReader => 'I-reload ang Reader';

  @override
  String get noPagesFound => 'Walang nakitang pahina.';

  @override
  String get failedToDecodePageImage =>
      'Nabigong i-decode ang larawan ng pahina.';

  @override
  String resetZoom(String zoom) {
    return 'I-reset ang Zoom (${zoom}x)';
  }

  @override
  String get singlePage => 'Isang Pahina';

  @override
  String get twoPageSpread => 'Dalawang-Pahina Spread';

  @override
  String get addBookmark => 'Magdagdag ng Bookmark';

  @override
  String get bookmarksEllipsis => 'Mga bookmark...';

  @override
  String get markedAsRead => 'Minarkahan bilang nabasa';

  @override
  String get markedAsUnread => 'Minarkahan bilang hindi pa nababasa';

  @override
  String failedToUpdateReadState(String error) {
    return 'Nabigong i-update ang read state: $error';
  }

  @override
  String get themeSystem => 'Tema: Sistema';

  @override
  String get themeLight => 'Tema: Liwanag';

  @override
  String get themeDark => 'Tema: Madilim';

  @override
  String get themeSepia => 'Tema: Sepia';

  @override
  String get invertColorsFixedLayout =>
      'Baliktarin ang Mga Kulay (nakapirming layout)';

  @override
  String get invertColorsPdf => 'Baliktarin ang Mga Kulay (PDF)';

  @override
  String get preparingInAppReader => 'Inihahanda ang in-app reader...';

  @override
  String get pdfDataNotAvailable => 'Hindi available ang PDF data.';

  @override
  String get readerFallbackModeActive => 'Aktibo ang fallback mode ng reader';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'Hindi maaaring i-host ng platform na ito ang naka-embed na document engine para sa $extension na mga file.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'Gamitin ang Reload Reader pagkatapos lumipat sa isang sinusuportahang platform target (Android, iOS, macOS).';

  @override
  String get openExternally => 'Buksan ang Panlabas';

  @override
  String get noEpubChaptersFound => 'Walang nakitang mga kabanata sa EPUB.';

  @override
  String get readerNotReady => 'Hindi handa ang mambabasa.';

  @override
  String get seriesRecordings => 'Mga Pag-record ng Serye';

  @override
  String get now => 'Ngayon';

  @override
  String get sports => 'Palakasan';

  @override
  String get news => 'Balita';

  @override
  String get kids => 'Mga bata';

  @override
  String get premiere => 'Premiere';

  @override
  String get guideRepeatBadge => 'Ulitin';

  @override
  String get guideTimeline => 'Gabay sa Timeline';

  @override
  String failedToLoadGuide(String error) {
    return 'Nabigong i-load ang gabay: $error';
  }

  @override
  String get noChannelsFound => 'Walang nakitang mga channel';

  @override
  String get noProgramData => 'No program data';

  @override
  String get liveBadge => 'LIVE';

  @override
  String get liveTvJumpToLive => 'Jump to Live';

  @override
  String guideNextProgram(String time, String title) {
    return 'Susunod: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return '${minutes}m na natitira';
  }

  @override
  String guideHoursLeft(int hours) {
    return '${hours}h na natitira';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return '${hours}h ${minutes}m na natitira';
  }

  @override
  String get movie => 'Pelikula';

  @override
  String get removedFromFavoriteChannels => 'Inalis sa mga paboritong channel';

  @override
  String get addedToFavoriteChannels => 'Idinagdag sa mga paboritong channel';

  @override
  String get failedToUpdateFavoriteChannel =>
      'Nabigong i-update ang paboritong channel';

  @override
  String get unfavoriteChannel => 'Hindi paboritong Channel';

  @override
  String get favoriteChannel => 'Paboritong Channel';

  @override
  String get record => 'I-record';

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
  String get seriesRecordingAllEpisodes => 'Lahat ng Episode';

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
  String get cancelRecordingAction => 'Kanselahin ang Pagre-record';

  @override
  String get programSetToRecord => 'Nakatakdang i-record ang program';

  @override
  String get recordingCancelled => 'Kinansela ang pagre-record';

  @override
  String get unableToCreateRecording => 'Hindi makagawa ng recording';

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
  String get watch => 'Panoorin';

  @override
  String get watchChannelLive => 'Watch channel live';

  @override
  String get liveTvWatchFromStart => 'Watch from the start';

  @override
  String get liveTvRecordingFromStartPrompt =>
      'This program is being recorded, so you can watch it from the beginning.';

  @override
  String get close => 'Isara';

  @override
  String failedToPlayChannel(String name) {
    return 'Nabigong laruin ang $name';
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
  String get failedToLoadRecordings => 'Nabigong i-load ang mga recording';

  @override
  String get scheduledInNext24Hours => 'Naka-iskedyul sa Susunod na 24 Oras';

  @override
  String get recentRecordings => 'Mga Kamakailang Pag-record';

  @override
  String get tvSeries => 'Serye sa TV';

  @override
  String get failedToLoadSchedule => 'Nabigong i-load ang iskedyul';

  @override
  String get noScheduledRecordings => 'Walang nakaiskedyul na pag-record';

  @override
  String get cancelRecording => 'Kanselahin ang Pagre-record?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return 'Kanselahin ang nakaiskedyul na pag-record ng \"$name\"?';
  }

  @override
  String get no => 'Hindi';

  @override
  String get yesCancel => 'Oo, Kanselahin';

  @override
  String get failedToCancelRecording => 'Nabigong kanselahin ang pag-record';

  @override
  String get failedToLoadSeriesRecordings =>
      'Nabigong i-load ang mga series recording';

  @override
  String get noSeriesRecordings => 'Walang mga pag-record ng serye';

  @override
  String get cancelSeriesRecording => 'Kanselahin ang Pagre-record ng Serye';

  @override
  String get cancelSeriesRecordingQuestion =>
      'Kanselahin ang Pagre-record ng Serye?';

  @override
  String stopRecordingName(String name) {
    return 'Ihinto ang pagre-record ng \"$name\"?';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'Nabigong kanselahin ang pag-record ng serye';

  @override
  String get searchThisLibrary => 'Hanapin ang library na ito...';

  @override
  String get searchEllipsis => 'Hanapin...';

  @override
  String noResultsForQuery(String query) {
    return 'Walang mga resulta para sa \"$query\"';
  }

  @override
  String searchFailedError(String error) {
    return 'Nabigo ang paghahanap: $error';
  }

  @override
  String searchStillSearching(String sources) {
    return 'Still searching $sources';
  }

  @override
  String get seerr => 'Seerr';

  @override
  String get seerrAccountType => 'Uri ng Account ng Seerr';

  @override
  String get jellyfinAccount => 'Jellyfin';

  @override
  String get localAccount => 'Lokal';

  @override
  String get savedMedia => 'Naka-save na Media';

  @override
  String get tvShows => 'Mga Palabas sa TV';

  @override
  String get music => 'Musika';

  @override
  String get musicAlbums => 'Mga Album ng Musika';

  @override
  String get noMediaInFilter => 'Walang media sa filter na ito';

  @override
  String get noDownloadedMediaYet => 'Wala pang na-download na media';

  @override
  String get browseLibrary => 'Mag-browse sa Library';

  @override
  String get deleteDownload => 'Tanggalin ang Download';

  @override
  String removeItemAndFiles(String name) {
    return 'Alisin ang \"$name\" at ang mga file nito?';
  }

  @override
  String tracksCount(int count) {
    return '$count mga track';
  }

  @override
  String get album => 'Album';

  @override
  String get playAlbum => 'I-play ang Album';

  @override
  String failedToLoadAlbum(String error) {
    return 'Nabigong i-load ang album: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return 'Walang nakitang na-download na mga track para sa $name.';
  }

  @override
  String get season => 'Season';

  @override
  String get errorLoadingEpisodes => 'Error sa paglo-load ng mga episode';

  @override
  String get noDownloadedEpisodes => 'Walang na-download na mga episode';

  @override
  String get deleteEpisode => 'Tanggalin ang Episode';

  @override
  String removeName(String name) {
    return 'Alisin ang \"$name\"?';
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
  String get seriesNotFound => 'Hindi nakita ang serye';

  @override
  String get errorLoadingSeries => 'Error sa paglo-load ng serye';

  @override
  String get downloadedEpisodes => 'Mga Na-download na Episode';

  @override
  String seasonNumber(int number) {
    return 'Season $number';
  }

  @override
  String seasonChip(int number) {
    return 'S$number';
  }

  @override
  String get specials => 'Mga espesyal';

  @override
  String get deleteSeason => 'Tanggalin ang Season';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return 'Tanggalin ang lahat ng na-download na episode sa $season?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count na episode',
      one: '1 episode',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'Pamamahala ng Imbakan';

  @override
  String get storageBreakdown => 'Breakdown ng Storage';

  @override
  String get downloadedItems => 'Mga Na-download na Item';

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
  String get savedMediaRead => 'Basahin';

  @override
  String get savedMediaCancelDownload => 'Cancel download';

  @override
  String get sortBySize => 'Size';

  @override
  String get sortByName => 'Pangalan';

  @override
  String get sortByDateAdded => 'Date added';

  @override
  String get storageLimit => 'Limitasyon sa Imbakan';

  @override
  String get noLimit => 'Walang limitasyon';

  @override
  String get deleteAllDownloads => 'Tanggalin ang Lahat ng Mga Download';

  @override
  String get deleteAllDownloadsWarning =>
      'Aalisin nito ang lahat ng na-download na media file at hindi na maa-undo.';

  @override
  String get deleteAll => 'Tanggalin Lahat';

  @override
  String get deleteSelected => 'Tanggalin ang Napili';

  @override
  String deleteSelectedCount(int count) {
    return 'Tanggalin ang $count na-download na mga item?';
  }

  @override
  String get musicAndAudiobooks => 'Musika at Audiobook';

  @override
  String get images => 'Mga imahe';

  @override
  String get database => 'Database';

  @override
  String ofStorageLimit(String limit) {
    return 'ng $limit limitasyon';
  }

  @override
  String get settings => 'Mga setting';

  @override
  String get settingsSearchHint => 'Search settings';

  @override
  String get authentication => 'Authentication';

  @override
  String get autoLoginServerManagement => 'Auto login, pamamahala ng server';

  @override
  String get pinCode => 'PIN Code';

  @override
  String get setUpPinCodeProtection => 'I-set up ang proteksyon ng PIN code';

  @override
  String get parentalControls => 'Mga Kontrol ng Magulang';

  @override
  String get contentRatingRestrictions =>
      'Mga paghihigpit sa rating ng nilalaman';

  @override
  String get bitRateResolutionBehavior => 'Bitrate, resolusyon, pag-uugali';

  @override
  String get languageSizeAppearance => 'Wika, laki, anyo';

  @override
  String get qualityStorage => 'Kalidad, imbakan';

  @override
  String get mediaRequestIntegration => 'Pagsasama ng kahilingan sa media';

  @override
  String get switchServer => 'Lumipat ng Server';

  @override
  String get signOut => 'Mag-sign Out';

  @override
  String get versionLicenses => 'Bersyon, mga lisensya';

  @override
  String get account => 'Account';

  @override
  String get signInAndSecurity => 'Pag-sign-in at seguridad';

  @override
  String get administration => 'Pangangasiwa';

  @override
  String get serverSettingsUsersLibraries =>
      'Mga setting ng server, user, library';

  @override
  String get customization => 'Pagpapasadya';

  @override
  String get themeAndLayout => 'Tema at layout';

  @override
  String get videoAndSubtitles => 'Video at mga subtitle';

  @override
  String get pluginAndRequests => 'Plugin at mga kahilingan';

  @override
  String get customizeAccountPlaybackInterface =>
      'I-customize ang account, pag-playback, at gawi ng interface';

  @override
  String optionsCount(int count) {
    return '$count mga opsyon';
  }

  @override
  String get themeAndAppearance => 'Tema at Hitsura';

  @override
  String get focusBorderColor => 'Kulay ng Border ng Focus';

  @override
  String get focusColorThemeDefault => 'Theme Default';

  @override
  String get watchedIndicators => 'Mga Napanood na Indicator';

  @override
  String get showPosterLabels => 'Poster Labels';

  @override
  String get showPosterLabelsSubtitle =>
      'Show the labels on posters, such as 4K or HDR.';

  @override
  String get always => 'Laging';

  @override
  String get mixedRowsOnly => 'Mixed rows only';

  @override
  String get hideUnwatched => 'Itago ang Hindi Napanood';

  @override
  String get episodesOnly => 'Mga Episode Lang';

  @override
  String get never => 'Hindi kailanman';

  @override
  String get focusExpansionAnimation => 'Focus Expansion Animation';

  @override
  String get desktopUiScale => 'Scale ng Desktop UI';

  @override
  String get scaleFocusedCards =>
      'I-scale ang nakatutok o naka-hover na mga card at tile';

  @override
  String get seriesThumbnails => 'Mga Thumbnail ng Serye';

  @override
  String get seriesThumbnailsDescription =>
      'Mga episode lang: gumamit ng serye ng artwork na tumutugma sa bawat uri ng larawan ng row';

  @override
  String get homeRowInfoOverlay => 'Overlay ng Impormasyon ng Home Row';

  @override
  String get showTitleMetadataOnHomeRows =>
      'Ipakita ang pamagat at metadata kapag nagba-browse ng mga home row';

  @override
  String get clockDisplay => 'Display ng Orasan';

  @override
  String get inMenus => 'Sa Mga Menu';

  @override
  String get inVideo => 'Sa Video';

  @override
  String get seasonalEffects => 'Pana-panahong Epekto';

  @override
  String get seasonalEffectsDescription =>
      'Mga visual effect at pana-panahong dekorasyon';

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
  String get loadingAnimationSizeSmall => 'Maliit';

  @override
  String get loadingAnimationSizeMedium => 'Katamtaman';

  @override
  String get loadingAnimationSizeLarge => 'Malaki';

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
  String get snow => 'niyebe';

  @override
  String get fireworks => 'Mga paputok';

  @override
  String get confetti => 'Confetti';

  @override
  String get fallingLeaves => 'Nahuhulog na Dahon';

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
  String get seasonalRowCountry => 'Bansa';

  @override
  String get seasonalRowCountryAuto => 'Automatic';

  @override
  String get countryUnitedStates => 'United States';

  @override
  String get countryCanada => 'Canada';

  @override
  String get seasonalRowCountryOther => 'Iba pa';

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
  String get themeMusic => 'Tema ng Musika';

  @override
  String get playThemeMusicOnDetailPages =>
      'Magpatugtog ng theme music sa mga page ng detalye';

  @override
  String get themeMusicVolume => 'Dami ng Musika ng Tema';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'Theme Music sa Home Rows';

  @override
  String get playWhenBrowsingHomeScreen =>
      'I-play kapag nagba-browse sa home screen';

  @override
  String get loopThemeMusic => 'I-loop ang Theme Music';

  @override
  String get loopThemeMusicSubtitle =>
      'Ulitin ang track sa halip na patugtugin ito nang isang beses';

  @override
  String get detailsBackgroundBlur => 'Mga Detalye ng Background Blur';

  @override
  String get detailsBackgroundOpacity => 'Background Opacity';

  @override
  String pixelValue(int value) {
    return '${value}px';
  }

  @override
  String get browsingBackgroundBlur => 'Pag-browse sa Background Blur';

  @override
  String get maxStreamingBitrate => 'Max na Streaming Bitrate';

  @override
  String get maxResolution => 'Max na Resolusyon';

  @override
  String get playerZoomMode => 'Player Zoom Mode';

  @override
  String get settingsScrollWheelAction => 'Mouse scroll wheel';

  @override
  String get settingsScrollWheelActionDescription =>
      'Piliin kung ano ang ginagawa ng pag-scroll ng mouse wheel sa ibabaw ng video habang nagpe-playback.';

  @override
  String get scrollWheelActionOff => 'Naka-off';

  @override
  String get scrollWheelActionSeek => 'Seek (pasulong / paatras)';

  @override
  String get scrollWheelActionVolume => 'Volume';

  @override
  String get playerTooltipVolume => 'Volume';

  @override
  String get fit => 'Angkop';

  @override
  String get autoCrop => 'Auto I-crop';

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
  String get stretch => 'Mag-stretch';

  @override
  String get refreshRateSwitching => 'Paglipat ng Rate ng Pag-refresh';

  @override
  String get disabled => 'Naka-disable';

  @override
  String get manual => 'Manual';

  @override
  String get autoDetect => 'Auto Detect';

  @override
  String get scaleOnTv => 'Scale sa TV';

  @override
  String get scaleOnDevice => 'Scale sa Device';

  @override
  String get trickPlay => 'Trick Play';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'Ipakita ang mga thumbnail ng preview kapag naghahanap';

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
  String get showDescriptionOnPause => 'Ipakita ang Paglalarawan sa I-pause';

  @override
  String get dimVideoShowOverview =>
      'I-dim ang video at ipakita ang pangkalahatang-ideya ng teksto habang naka-pause';

  @override
  String get showChapterMarkers => 'Chapter Marks';

  @override
  String get showChapterMarkersDescription =>
      'Mark where each chapter starts on the seek bar';

  @override
  String get osdLockButton => 'OSD Lock Button';

  @override
  String get osdLockButtonDescription =>
      'Magpakita ng lock button na humaharang sa touch input hanggang sa matagal na pinindot';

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
  String get detailMetadataStatus => 'Katayuan ng Serye';

  @override
  String get detailMetadataStatusSubtitle =>
      'Shows whether the series is continuing, ended, or returning';

  @override
  String get detailMetadataGenres => 'Mga genre';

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
  String get detailSectionGroupOther => 'Iba pa';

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
  String get detailSectionCast => 'I-cast';

  @override
  String get detailSectionCastSubtitle => 'Also on collection pages';

  @override
  String get detailSectionCrew => 'Directors & writers';

  @override
  String get detailSectionStudios => 'Mga studio';

  @override
  String get detailSectionChapters => 'Mga kabanata';

  @override
  String get detailSectionExtras => 'Mga Extra';

  @override
  String get detailSectionCollections => 'Mga koleksyon';

  @override
  String get detailSectionMoreLikeThis => 'Higit pang Tulad nito';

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
  String get detailSectionSeerrRecommendations => 'Mga rekomendasyon';

  @override
  String get detailSectionSeerrSimilar => 'Similar titles';

  @override
  String get detailSectionSeerrCollection => 'Collection banner';

  @override
  String get detailSectionSeerrPersonAppearances => 'Mga appearance';

  @override
  String get detailSectionSeerrPersonCrew => 'Crew credits';

  @override
  String get detailSectionPersonPagesSubtitle => 'On person pages';

  @override
  String get detailSectionBiography => 'Talambuhay';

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
  String get upcomingEpisodeToday => 'Ngayong araw';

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
  String get moveUp => 'Ilipat Pataas';

  @override
  String get moveDown => 'Ilipat Pababa';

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
  String get audioBehavior => 'Gawi sa Audio';

  @override
  String get downmixToStereo => 'I-downmix sa Stereo';

  @override
  String get defaultAudioLanguage => 'Default na Wika ng Audio';

  @override
  String get fallbackAudioLanguage => 'Fallback na Wika ng Audio';

  @override
  String get preferDefaultAudioTrack => 'Piliin ang Default na Audio Track';

  @override
  String get preferFileDefaultAudioTrackDescription =>
      'Pick the track the file marks as default before matching languages.';

  @override
  String get preferAudioDescription => 'Piliin ang Mga Audio Description Track';

  @override
  String get preferAudioDescriptionDescription =>
      'Piliin ang mga audio description track kaysa sa mga normal na track.';

  @override
  String get autoServerDefault => 'Auto (Default ng Server)';

  @override
  String get english => 'Ingles';

  @override
  String get spanish => 'Espanyol';

  @override
  String get french => 'Pranses';

  @override
  String get german => 'Aleman';

  @override
  String get italian => 'Italyano';

  @override
  String get portuguese => 'Portuges';

  @override
  String get japanese => 'Hapon';

  @override
  String get korean => 'Koreano';

  @override
  String get chinese => 'Intsik';

  @override
  String get russian => 'Ruso';

  @override
  String get arabic => 'Arabe';

  @override
  String get hindi => 'Hindi';

  @override
  String get dutch => 'Olandes';

  @override
  String get swedish => 'Suweko';

  @override
  String get norwegian => 'Norwego';

  @override
  String get danish => 'Danes';

  @override
  String get finnish => 'Finlandes';

  @override
  String get polish => 'Polako';

  @override
  String get ac3Passthrough => 'AC3 Passthrough';

  @override
  String get dtsPassthrough => 'DTS Passthrough';

  @override
  String get trueHdSupport => 'Suporta sa TrueHD';

  @override
  String get enableDtsPassthrough =>
      'Bitstream DTS audio sa AVR lamang; nangangailangan ng suporta sa receiver at DTS source track';

  @override
  String get settingsAudioFallbackCodec => 'Fallback na Audio Codec';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'Piliin ang target na format para i-transcode ang multi-channel na audio kapag hindi maaaring direct-play o mapasa ang source stream.';

  @override
  String get transcodeAudioCodecs => 'Transcode Audio Codecs';

  @override
  String get transcodeAudioCodecsDescription =>
      'The server converts audio in these formats instead of sending it as is.';

  @override
  String get settingsAudioFallbackCodecAuto => 'Auto Detect\n(Inirerekomenda)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(Default)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(Stereo Lang)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(Efficient)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(Lossless)';

  @override
  String get settingsMaxAudioChannels => 'Max na Audio Channel';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'I-configure ang pinakamaraming channel ng iyong audio setup. Ang mga multichannel na stream na lumalampas sa limitasyong ito ay ida-downmix o ita-transcode.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'Auto Detect\n(Default ng Hardware)';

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
      'I-enable lang ang mga format na sinusuportahan ng iyong AVR o HDMI sink.';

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
  String get settingsDetectedAudioCapabilities =>
      'Natukoy na Mga Kakayahang Audio';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'Wala pang available na snapshot ng kakayahan sa runtime.';

  @override
  String get settingsAudioRouteLabel => 'Ruta';

  @override
  String get settingsAudioDecodeLabel => 'Mag-decode';

  @override
  String get settingsAudioPassthroughLabel => 'Passthrough';

  @override
  String get settingsAudioHdRoute => 'HD audio ruta';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'Tagapagsalita';

  @override
  String get settingsAudioRouteHeadphones => 'Headphones';

  @override
  String settingsAudioPcmChannels(int count) {
    return '${count}ch PCM';
  }

  @override
  String get nightMode => 'Night Mode';

  @override
  String get compressDynamicRange => 'I-compress ang dynamic na hanay';

  @override
  String get advancedMpv => 'Advanced na mpv';

  @override
  String get enableCustomMpvConf => 'Paganahin ang Custom na mpv.conf';

  @override
  String get applyMpvConfBeforePlayback =>
      'Maglapat ng mpv.conf na tinukoy ng user bago magsimula ang pag-playback';

  @override
  String get unsafeAdvancedMpvOptions =>
      'Hindi Ligtas na Advanced na Mga Opsyon sa mpv';

  @override
  String get unsafeMpvOptionsDescription =>
      'Payagan ang mas malawak na hanay ng mga opsyon sa mpv. Maaaring masira ang pag-uugali ng pag-playback.';

  @override
  String get hardwareDecoding => 'Pag-decode ng hardware';

  @override
  String get hardwareDecodingSubtitle =>
      'Maaaring mapabuti ang pagganap ngunit maaaring magdulot ng mga isyu sa pag-playback sa ilang device.';

  @override
  String get nextUpAndQueuing => 'Susunod at Pumila';

  @override
  String get nextUpDisplay => 'Susunod na Display';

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
  String get mediaQueuing => 'Pagpila ng Media';

  @override
  String get autoQueueNextEpisodes => 'Auto-queue sa mga susunod na episode';

  @override
  String get stillWatchingPrompt => 'Nanonood pa rin ng Prompt';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return 'Pagkatapos ng $episodes mga episode / ${hours}h';
  }

  @override
  String get resumeAndSkip => 'Ipagpatuloy at Laktawan';

  @override
  String get resumeRewind => 'Ipagpatuloy ang Rewind';

  @override
  String get unpauseRewind => 'I-unpause ang Rewind';

  @override
  String get fiveSeconds => '5 segundo';

  @override
  String get tenSeconds => '10 segundo';

  @override
  String get fifteenSeconds => '15 segundo';

  @override
  String get thirtySeconds => '30 segundo';

  @override
  String get skipBackLength => 'Laktawan Pabalik na Haba';

  @override
  String get skipForwardLength => 'Laktawan ang Pasulong na Haba';

  @override
  String get customMpvConfPath => 'Custom na mpv.conf Path';

  @override
  String get notSetMpvConf =>
      'Hindi nakatakda. Susubukan ng Moonfin ang isang default na mpv.conf sa mga folder ng app/data.';

  @override
  String get selectMpvConf => 'Piliin ang mpv.conf';

  @override
  String get pathToMpvConf => '/path/to/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'Nalalapat ang mga setting ng istilo (laki, kulay, offset) sa mga subtitle na nakabatay sa teksto (SRT, VTT, TTML). Gumagamit ang mga subtitle ng ASS/SSA ng sarili nilang naka-embed na istilo maliban kung naka-off ang \"ASS/SSA Direct Play.\" Ang mga subtitle ng bitmap (PGS, DVB, VobSub) ay hindi maaaring i-restyle.';

  @override
  String get defaultSubtitleLanguage => 'Default na Subtitle na Wika';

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
  String get defaultToNoSubtitles => 'Default sa Walang Subtitle';

  @override
  String get turnOffSubtitlesByDefault =>
      'I-off ang mga subtitle bilang default';

  @override
  String get subtitleSize => 'Laki ng Subtitle';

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
  String get textFillColor => 'Kulay ng Text Fill';

  @override
  String get backgroundColor => 'Kulay ng Background';

  @override
  String get textStrokeColor => 'Kulay ng Stroke ng Teksto';

  @override
  String get subtitleCustomization => 'Pag-customize ng Subtitle';

  @override
  String get subtitleCustomizationDescription =>
      'I-customize ang hitsura ng subtitle';

  @override
  String get subtitleMode => 'Subtitle Mode';

  @override
  String get subtitleModeFlagged => 'Flagged';

  @override
  String get subtitleModeAlways => 'Palagi';

  @override
  String get subtitleModeForeign => 'Dayuhan';

  @override
  String get subtitleModeForced => 'Forced';

  @override
  String get subtitleModeFlaggedDescription =>
      'Nagpe-play ng mga track na panloob na na-flag sa metadata ng media file bilang \"default\" o \"forced\".';

  @override
  String get subtitleModeAlwaysDescription =>
      'Awtomatikong nilo-load at ipinapakita ang mga subtitle sa tuwing magsisimula ang isang video.';

  @override
  String get subtitleModeForeignDescription =>
      'Awtomatikong ino-on ang mga subtitle kung ang default na audio track ay nasa wikang dayuhan.';

  @override
  String get subtitleModeForcedDescription =>
      'Nilo-load lang ang mga subtitle na tahasang na-tag ng forced na metadata flag.';

  @override
  String get subtitleModeNoneDescription =>
      'Ganap na hindi pinapagana ang awtomatikong pag-load ng subtitle.';

  @override
  String get fallbackSubtitleLanguage => 'Fallback na Wika ng Subtitle';

  @override
  String get subtitleStream => 'Subtitle Stream';

  @override
  String get subtitlePreviewText =>
      'Ang mabilis na brown fox ay tumalon sa ibabaw ng tamad na aso';

  @override
  String get verticalOffset => 'Vertical Offset';

  @override
  String get pgsDirectPlay => 'Direktang Paglalaro ng PGS';

  @override
  String get directPlayPgsSubtitles =>
      'Direktang paglalaro ng mga subtitle ng PGS';

  @override
  String get assSsaDirectPlay => 'ASS/SSA Direct Play';

  @override
  String get directPlayAssSsaSubtitles =>
      'Direktang paglalaro ng mga subtitle ng ASS/SSA';

  @override
  String get white => 'Puti';

  @override
  String get black => 'Itim';

  @override
  String get yellow => 'Dilaw';

  @override
  String get green => 'Berde';

  @override
  String get cyan => 'Cyan';

  @override
  String get red => 'Pula';

  @override
  String get transparent => 'Transparent';

  @override
  String get semiTransparentBlack => 'Itim na semi-transparent';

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
    return 'Na-load ang $profile mga setting ng profile.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return 'Nabigong i-load ang $profile mga setting ng profile.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'Naka-sync na mga lokal na setting sa $profile profile.';
  }

  @override
  String get syncing => 'Sini-sync...';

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
  String get profileSyncHidden => 'Nakatago ang Profile Sync';

  @override
  String get enablePluginSyncDescription =>
      'Paganahin ang Server Plugin Sync sa mga setting ng Plugin upang ipakita ang mga kontrol sa profile dito.';

  @override
  String get quality => 'Kalidad';

  @override
  String get defaultDownloadQuality => 'Default na Kalidad ng Pag-download';

  @override
  String get network => 'Network';

  @override
  String get wifiOnlyDownloads => 'Mga Download sa WiFi Lang';

  @override
  String get tvOfflineDownloads => 'Enable Offline Downloads';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Show download actions on item pages';

  @override
  String get reportDownloadsActivity => 'Ipakita ang mga download sa server';

  @override
  String get reportDownloadsActivitySubtitle =>
      'Hayaang makita ng admin ng server ang iyong mga transcoded na download sa dashboard';

  @override
  String get onlyDownloadOnWifi =>
      'I-download lamang kapag nakakonekta sa WiFi';

  @override
  String get storage => 'Imbakan';

  @override
  String get storageUsed => 'Imbakan na Ginamit';

  @override
  String get manage => 'Pamahalaan';

  @override
  String get calculating => 'Kinakalkula...';

  @override
  String get downloadLocation => 'I-download ang Lokasyon';

  @override
  String get defaultLabel => 'Default';

  @override
  String get sdCard => 'SD card';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android only lets Moonfin write to the folders it owns, and this device has no removable storage. Turn on Save to Downloads folder above to keep downloads somewhere other apps can reach.';

  @override
  String get saveToDownloadsFolder => 'I-save sa folder ng Mga Download';

  @override
  String get downloadsVisibleToOtherApps =>
      'Mga Download/Moonfin — nakikita ng ibang mga app';

  @override
  String get dangerZone => 'Danger Zone';

  @override
  String get clearAllDownloads => 'I-clear ang Lahat ng Mga Download';

  @override
  String get original => 'Orihinal';

  @override
  String get changeDownloadLocation => 'Baguhin ang Lokasyon ng Pag-download';

  @override
  String get changeDownloadLocationDescription =>
      'Ang mga bagong download ay ise-save sa napiling folder. Ang mga kasalukuyang pag-download ay mananatili sa kanilang kasalukuyang lokasyon at maaaring pamahalaan mula sa mga setting ng Storage.';

  @override
  String get confirm => 'Kumpirmahin';

  @override
  String get cannotWriteToFolder =>
      'Hindi magsulat sa napiling folder. Mangyaring pumili ng ibang lokasyon o magbigay ng mga pahintulot sa storage.';

  @override
  String get saveToDownloadsFolderQuestion => 'I-save sa folder ng Downloads?';

  @override
  String get saveToDownloadsFolderDescription =>
      'Ise-save ang na-download na media sa Downloads/Moonfin sa iyong device. Ang mga file na ito ay makikita ng ibang mga app gaya ng iyong gallery o music player.\n\nAng mga kasalukuyang pag-download ay mananatili sa kanilang kasalukuyang lokasyon.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Transcoding: Time Remaining Unavailable';

  @override
  String get enable => 'Paganahin';

  @override
  String get clearAllDownloadsWarning =>
      'Tatanggalin nito ang lahat ng na-download na media at hindi na maa-undo.';

  @override
  String get clearAll => 'I-clear ang Lahat';

  @override
  String get navigationStyle => 'Estilo ng Nabigasyon';

  @override
  String get topBar => 'Nangungunang Bar';

  @override
  String get leftSidebar => 'Kaliwang Sidebar';

  @override
  String get showShuffleButton => 'Ipakita ang Shuffle Button';

  @override
  String get showGenresButton => 'Button ng Ipakita ang Mga Genre';

  @override
  String get showFavoritesButton => 'Button ng Ipakita ang Mga Paborito';

  @override
  String get showLiveTvButton => 'Show Live TV Button';

  @override
  String get showDownloadsButton => 'Show Downloads Button';

  @override
  String get showLibrariesInButton => 'Ipakita ang Mga Aklatan sa Toolbar';

  @override
  String get showLibrariesIndividually => 'Show Libraries Individually';

  @override
  String get showLibrariesIndividuallySubtitle =>
      'Show each library as its own button in the navigation bar instead of in the Libraries menu';

  @override
  String get navbarAlwaysExpanded =>
      'Palaging I-expand ang Mga Label ng Navbar';

  @override
  String get showSeerrButton => 'Ipakita ang Seerr Button';

  @override
  String get navbarOpacity => 'Opacity ng Navbar';

  @override
  String get navbarColor => 'Kulay ng Navbar';

  @override
  String get mediaBarOverlayColor => 'Overlay Color';

  @override
  String get mediaBarOverlayOpacity => 'Overlay Opacity';

  @override
  String get gray => 'Gray';

  @override
  String get darkBlue => 'Madilim na Asul';

  @override
  String get purple => 'Lila';

  @override
  String get teal => 'Teal';

  @override
  String get navy => 'Navy';

  @override
  String get charcoal => 'Uling';

  @override
  String get brown => 'kayumanggi';

  @override
  String get darkRed => 'Madilim na Pula';

  @override
  String get darkGreen => 'Madilim na Berde';

  @override
  String get slate => 'slate';

  @override
  String get indigo => 'Indigo';

  @override
  String get libraryDisplay => 'Pagpapakita ng Aklatan';

  @override
  String get posterLabel => 'Poster';

  @override
  String get thumbnailLabel => 'Thumbnail';

  @override
  String get bannerLabel => 'Banner';

  @override
  String get overridePerLibrarySettings =>
      'I-override ang Mga Setting ng Per-Library';

  @override
  String get applyImageTypeToAllLibraries =>
      'Ilapat ang uri ng larawan sa lahat ng library';

  @override
  String get multiServerLibraries => 'Mga Aklatan ng Multi-Server';

  @override
  String get showLibrariesFromAllServers =>
      'Ipakita ang mga aklatan mula sa lahat ng konektadong server';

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
  String get groupItemsIntoCollections =>
      'Pagsama-samahin ang Mga Item sa Mga Collection';

  @override
  String get hideCollectionAssociatedItems =>
      'Itago ang mga library item na kaugnay ng Collection kapag nagba-browse ng mga library';

  @override
  String get groupItemsIntoCollectionsDialogTitle =>
      'Paunawa sa Paggrupo ng Library';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'Para gamitin ang setting na ito, pakisiguro na naka-enable ang mga Library setting na \"Group movies into collections\" at/o \"Group shows into collections\" sa ilalim ng Display setting ng iyong library sa iyong Jellyfin o Emby server.';

  @override
  String get libraryVisibility => 'Visibility ng Library';

  @override
  String get libraryVisibilityDescription =>
      'I-toggle ang visibility ng home page sa bawat library. I-restart ang Moonfin para magkabisa ang mga pagbabago.';

  @override
  String get showInNavigation => 'Ipakita sa nabigasyon';

  @override
  String get showInLatestMedia => 'Ipakita sa pinakabagong media';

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
  String get sourceLibraries => 'Pinagmulan ng mga Aklatan';

  @override
  String get sourceCollections => 'Mga Source Collection';

  @override
  String get excludedGenres => 'Mga Ibinukod na Genre';

  @override
  String get selectAll => 'Piliin ang Lahat';

  @override
  String itemsSelected(int count) {
    return '$count napili';
  }

  @override
  String get mediaBar => 'Media Bar';

  @override
  String get mediaSources => 'Mga Pinagmumulan ng Media';

  @override
  String get behavior => 'Pag-uugali';

  @override
  String get seconds => 'segundo';

  @override
  String get mediaBarMode => 'Estilo ng Media Bar';

  @override
  String get mediaBarModeDescription =>
      'Pumili sa pagitan ng Moonfin, MakD, o i-off ang media bar';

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
  String get mediaBarModeOff => 'Naka-off';

  @override
  String get mediaBarModeBookshelf => 'Bookshelf';

  @override
  String get mediaBarModeGallery => 'Gallery';

  @override
  String get mediaBarModeBanner => 'Banner';

  @override
  String get mediaBarModeAya => 'Aya';

  @override
  String get enableMediaBar => 'Paganahin ang Media Bar';

  @override
  String get showFeaturedContentSlideshow =>
      'Ipakita ang itinatampok na slideshow ng nilalaman sa bahay';

  @override
  String get contentType => 'Uri ng Nilalaman';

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
  String get mediaBarSortDateAddedNewest =>
      'Petsang Idinagdag (Pinakabago Muna)';

  @override
  String get mediaBarSortDateAddedOldest =>
      'Petsang Idinagdag (Pinakaluma Muna)';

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
  String get moviesAndTvShows => 'Mga Pelikula at Palabas sa TV';

  @override
  String get moviesOnly => 'Mga Pelikula Lamang';

  @override
  String get tvShowsOnly => 'Mga Palabas sa TV Lamang';

  @override
  String get itemCount => 'Bilang ng Item';

  @override
  String get noneSelected => 'Walang napili';

  @override
  String get noneExcluded => 'Walang ibinukod';

  @override
  String get autoAdvance => 'Auto Advance';

  @override
  String get autoAdvanceSlides => 'Awtomatikong sumulong sa susunod na slide';

  @override
  String get autoAdvanceInterval => 'Interval ng Auto Advance';

  @override
  String get trailerPreview => 'Preview ng Trailer';

  @override
  String get autoPlayTrailers =>
      'I-auto-play ang mga trailer sa media bar pagkatapos ng 3 segundo';

  @override
  String get trailerAudio => 'Audio ng Trailer';

  @override
  String get enableTrailerAudio =>
      'I-enable ang audio para sa mga trailer sa media bar';

  @override
  String get trailerVolume => 'Trailer Volume';

  @override
  String get trailerVolumeDescription => 'How loud media bar trailers play';

  @override
  String get trailerCaptions => 'Trailer Captions';

  @override
  String get trailerCaptionsDescription => 'Show captions on YouTube trailers';

  @override
  String get episodePreview => 'Preview ng Episode';

  @override
  String get mediaPreview => 'Preview ng Media';

  @override
  String get episodePreviewDescription =>
      'Magpatugtog ng 30 segundong inline na preview sa mga nakatutok, naka-hover, o matagal na pinindot na mga card';

  @override
  String get mediaPreviewDescription =>
      'Magpatugtog ng 30 segundong inline na preview sa mga nakatutok, naka-hover, o matagal na pinindot na mga card';

  @override
  String get previewAudio => 'I-preview ang Audio';

  @override
  String get enablePreviewAudio =>
      'Paganahin ang audio para sa mga preview ng trailer at episode';

  @override
  String get previewVolume => 'Preview Volume';

  @override
  String get previewVolumeDescription =>
      'How loud media previews on cards play';

  @override
  String get latestMedia => 'Pinakabagong Media';

  @override
  String get recentlyReleased => 'Kamakailang Inilabas';

  @override
  String get recentlyReleasedSeriesType => 'Recently Released Series Sort By';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Sort Recently Released Series home rows by series, latest season, or latest episode air date';

  @override
  String get myMedia => 'Aking Media';

  @override
  String get myMediaSmall => 'Aking Media (Maliit)';

  @override
  String get continueWatching => 'Magpatuloy sa Panonood';

  @override
  String get resumeAudio => 'Ipagpatuloy ang Audio';

  @override
  String get resumeBooks => 'Ipagpatuloy ang Mga Aklat';

  @override
  String get activeRecordings => 'Mga Aktibong Recording';

  @override
  String get playlists => 'Mga playlist';

  @override
  String get liveTV => 'Live na TV';

  @override
  String get favoriteChannels => 'Favorite Channels';

  @override
  String get resetToDefaults => 'I-reset sa mga default';

  @override
  String get homeRowPosterSize => 'Laki ng Poster ng Home Row';

  @override
  String get configureImageTypeForEachRow =>
      'I-configure ang uri ng larawan para sa bawat pinaganang home row';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'Pagsamahin ang Magpatuloy sa Panonood at Susunod';

  @override
  String get combineBothRows =>
      'Pagsamahin ang parehong mga hilera sa isang solong seksyon ng tahanan';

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
  String get fullScreenRows => 'Mga Naka-expand na Home Row';

  @override
  String get fullScreenRowsDescription =>
      'Limitahan ang mga home row sa 1 row bawat screen';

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
  String get homeRowsExternalLists => 'Mga External na Listahan';

  @override
  String get homeRowsStreamingServices => 'Streaming Services';

  @override
  String get perRowSettings => 'Mga Setting ng Bawat Hanay';

  @override
  String get autoLogin => 'Auto Login';

  @override
  String get lastUser => 'Huling Gumagamit';

  @override
  String get currentUser => 'Kasalukuyang User';

  @override
  String get alwaysAuthenticate => 'Palaging Authenticate';

  @override
  String get requirePasswordWithToken =>
      'Mangailangan ng password kahit na may nakaimbak na token';

  @override
  String get confirmExit => 'Kumpirmahin ang Paglabas';

  @override
  String get showConfirmationBeforeExiting =>
      'Ipakita ang kumpirmasyon bago lumabas';

  @override
  String get blockContentWithRatings =>
      'I-block ang content na may mga sumusunod na rating:';

  @override
  String get noContentRatingsFound =>
      'Wala pang nakitang content rating sa server na ito.';

  @override
  String get couldNotLoadServerRatings =>
      'Hindi ma-load ang mga rating ng server. Ipinapakita lamang ang mga naka-save na rating.';

  @override
  String get couldNotRefreshRatings =>
      'Hindi ma-refresh ang mga rating mula sa server. Ipinapakita ang mga naka-save na rating.';

  @override
  String get enablePinCode => 'Paganahin ang PIN Code';

  @override
  String get pinSynced => 'PIN synced';

  @override
  String get pinResetFailed =>
      'The PIN on the server could not be cleared. If it is still set, ask a server administrator to remove it.';

  @override
  String get requirePinToAccess =>
      'Nangangailangan ng PIN upang ma-access ang iyong account';

  @override
  String get changePin => 'Baguhin ang PIN';

  @override
  String get setNewPinCode => 'Magtakda ng bagong PIN code';

  @override
  String get removePin => 'Alisin ang PIN';

  @override
  String get removePinProtection => 'Alisin ang proteksyon ng PIN code';

  @override
  String get screensaver => 'Screensaver';

  @override
  String get inAppScreensaver => 'In-App na Screensaver';

  @override
  String get enableBuiltInScreensaver =>
      'Paganahin ang built-in na screensaver';

  @override
  String get mode => 'Mode';

  @override
  String get libraryArt => 'Sining sa Aklatan';

  @override
  String get logo => 'Logo';

  @override
  String get clock => 'orasan';

  @override
  String get timeout => 'Timeout';

  @override
  String minutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get dimmingLevel => 'Antas ng Pagdidilim';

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
  String get maxAgeRating => 'Max Rating ng Edad';

  @override
  String get any => 'Anuman';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'Nangangailangan ng Edad Rating';

  @override
  String get onlyShowRatedContent => 'Ipakita lamang ang na-rate na nilalaman';

  @override
  String get displayClockDuringScreensaver =>
      'Ipakita ang orasan sa panahon ng screensaver';

  @override
  String get clockModeStatic => 'Static';

  @override
  String get clockModeBouncing => 'Bouncing';

  @override
  String get screensaverGeneralSettings => 'Mga Pangkalahatang Setting';

  @override
  String get screensaverVisualComponents => 'Visual Components';

  @override
  String get screensaverLibraryContent => 'Library Content';

  @override
  String get screensaverBackdrop => 'Backdrop';

  @override
  String get screensaverBackdropBlack => 'Itim';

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
  String get rottenTomatoesCritics => 'Mga Bulok na Kamatis (Mga Kritiko)';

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
  String get communityRating => 'Rating ng Komunidad';

  @override
  String get ratings => 'Mga rating';

  @override
  String get additionalRatings => 'Mga Karagdagang Rating';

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
  String get showMdbListAndTmdbRatings =>
      'Ipakita ang mga rating ng MDBList at TMDB';

  @override
  String get ratingLabels => 'Mga Label ng Rating';

  @override
  String get showLabelsNextToIcons =>
      'Ipakita ang mga label sa tabi ng mga icon ng rating';

  @override
  String get ratingBadges => 'Mga Badge ng Rating';

  @override
  String get showDecorativeBadges =>
      'Ipakita ang mga pandekorasyon na badge sa likod ng mga rating';

  @override
  String get episodeRatings => 'Mga Rating ng Episode';

  @override
  String get showRatingsOnEpisodes =>
      'Ipakita ang mga rating sa mga indibidwal na episode';

  @override
  String get ratingSources => 'Mga Pinagmumulan ng Rating';

  @override
  String get ratingSourcesDescription =>
      'I-enable at muling isaayos ang mga source ng rating na ipinapakita sa buong app';

  @override
  String get pluginDetected => 'Natukoy ang Plugin';

  @override
  String get pluginNotDetected => 'Hindi Natukoy ang Plugin';

  @override
  String get pluginNotDetectedDescription =>
      'Kasalukuyang hindi natukoy ang plugin ng server. Ginagamit pa rin ng mga lokal na setting ang kanilang mga naka-save na halaga o mga built-in na default.';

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
  String get recentRequests => 'Mga Kamakailang Kahilingan';

  @override
  String get recentlyAdded => 'Kamakailang Idinagdag';

  @override
  String get trending => 'Trending';

  @override
  String get popularMovies => 'Mga Sikat na Pelikula';

  @override
  String get movieGenres => 'Mga Genre ng Pelikula';

  @override
  String get upcomingMovies => 'Mga Paparating na Pelikula';

  @override
  String get studios => 'Mga studio';

  @override
  String get popularSeries => 'Sikat na Serye';

  @override
  String get seriesGenres => 'Mga Genre ng Serye';

  @override
  String get upcomingSeries => 'Paparating na Serye';

  @override
  String get networks => 'Mga network';

  @override
  String get tags => 'Mga tag';

  @override
  String get genresAndTags => 'Genres and Tags';

  @override
  String get seerrDiscoveryRows => 'Mga Seerr Discovery Row';

  @override
  String get seerrDiscoverSliders => 'Seerr Discover Sliders';

  @override
  String get yourWatchlist => 'Your Watchlist';

  @override
  String get resetRowsToDefaults => 'I-reset ang mga hilera sa mga default';

  @override
  String get enableSeerr => 'Paganahin ang Seerr';

  @override
  String get showSeerrInNavigation =>
      'Ipakita ang Seerr sa nabigasyon (nangangailangan ng plugin ng server)';

  @override
  String get seerrUnavailable =>
      'Hindi available dahil naka-disable ang server plugin Seerr support.';

  @override
  String get nsfwFilter => 'Filter ng NSFW';

  @override
  String get hideAdultContent =>
      'Itago ang nilalamang pang-adulto sa mga resulta';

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
  String get seerrNotificationsSection => 'Mga Notification';

  @override
  String get seerrNotifyNewRequestsTitle =>
      'Mga notification ng bagong request';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'Abisuhan ako kapag may nagsumite ng request';

  @override
  String get seerrNotifyLibraryAddedTitle => 'Mga update sa request';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'Naaprubahan, natanggihan, at naidagdag sa iyong library';

  @override
  String get seerrNotifyIssuesTitle => 'Mga update sa issue';

  @override
  String get seerrNotifyIssuesSubtitle =>
      'Mga bagong issue, tugon, at resolusyon';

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
  String get notificationsTitle => 'Mga Notification';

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
  String get notificationsRecordings => 'Mga recording';

  @override
  String get notificationsRecordingsSubtitle =>
      'When a recording you scheduled finishes or fails';

  @override
  String get notificationsOtherSection => 'Iba pa';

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
  String get notificationChannelGeneral => 'Pangkalahatan';

  @override
  String get notificationChannelRequests => 'New requests';

  @override
  String get notificationChannelRequestUpdates => 'Request updates';

  @override
  String get notificationChannelIssues => 'Mga Issue';

  @override
  String get notificationChannelNewMedia => 'New media';

  @override
  String get notificationChannelReminders => 'Reminders';

  @override
  String get notificationChannelMessages => 'Server messages';

  @override
  String get notificationChannelWatchParty => 'Watch parties';

  @override
  String get notificationChannelRecordings => 'Mga recording';

  @override
  String loggedInAs(String username) {
    return 'Naka-log in bilang: $username';
  }

  @override
  String get discoverRows => 'Seerr Discovery Page';

  @override
  String get discoverRowsDescriptionPlugin =>
      'I-enable ang mga row na makikita sa mainpage ng Seerr. I-drag para baguhin ang pagkakasunod-sunod. Nagsi-sync ang custom na order sa Moonbase.';

  @override
  String get discoverRowsDescription =>
      'I-enable ang mga row na makikita sa mainpage ng Seerr. I-drag para baguhin ang pagkakasunod-sunod. Nagsi-sync ang custom na order sa Moonbase.';

  @override
  String get enabled => 'Naka-enable';

  @override
  String get hidden => 'Nakatago';

  @override
  String get aboutTitle => 'Tungkol sa';

  @override
  String versionValue(String version) {
    return 'Bersyon $version';
  }

  @override
  String get openSourceLicenses => 'Mga Lisensya sa Open Source';

  @override
  String get sourceCode => 'Source Code';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'Tingnan ang Mga Update Ngayon';

  @override
  String get checksLatestDesktopRelease =>
      'Sinusuri ang pinakabagong release sa desktop para sa platform na ito';

  @override
  String get youAreUpToDate => 'Ikaw ay napapanahon.';

  @override
  String get couldNotCheckForUpdates =>
      'Hindi masuri ang mga update sa ngayon.';

  @override
  String get noCompatibleUpdate =>
      'Walang nakitang compatible na update package para sa platform na ito.';

  @override
  String get updateChecksNotSupported =>
      'Ang mga pagsusuri sa pag-update ay hindi suportado sa platform na ito.';

  @override
  String get updateNotificationsDisabled =>
      'Naka-disable ang mga notification sa pag-update.';

  @override
  String get pleaseWaitBeforeChecking =>
      'Mangyaring maghintay bago suriin muli.';

  @override
  String get latestUpdateAlreadyShown =>
      'Ang pinakabagong update ay naipakita na.';

  @override
  String get updateAvailable => 'Available ang update.';

  @override
  String updateAvailableVersion(String version) {
    return 'May available na update: v$version';
  }

  @override
  String get updateNotifications => 'I-update ang Mga Notification';

  @override
  String get showWhenUpdatesAvailable =>
      'Ipakita kapag available ang mga update';

  @override
  String updateAvailableTitle(String version) {
    return 'Available na ang v$version';
  }

  @override
  String get readReleaseNotes => 'Basahin ang Mga Tala sa Paglabas';

  @override
  String get downloadingUpdate => 'Dina-download ang update...';

  @override
  String get updateDownloadFailed =>
      'Nabigo ang pag-download sa pag-update. Pakisubukang muli.';

  @override
  String get openReleasesPage => 'Buksan ang Pahina ng Mga Pagpapalabas';

  @override
  String get navigation => 'Pag-navigate';

  @override
  String get watchedIndicatorsBackdrops =>
      'Mga napanood na indicator, backdrop';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'Kulay ng focus, mga napanood na indicator, mga backdrop';

  @override
  String get navbarStyleToolbarAppearance =>
      'Estilo ng Navbar, mga pindutan ng toolbar, hitsura';

  @override
  String get featuredContentAppearance => 'Itinatampok na nilalaman, hitsura';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'Limitasyon ng image cache';

  @override
  String get clearImageCache => 'I-clear ang image cache';

  @override
  String get imageCacheCleared => 'Na-clear ang image cache';

  @override
  String get clear => 'I-clear';

  @override
  String get browse => 'Mag-browse';

  @override
  String get noResults => 'Walang resulta';

  @override
  String get seerrAvailableStatus => 'Available';

  @override
  String get seerrRequestedStatus => 'Hiniling';

  @override
  String get seerrDownloading => 'Nagda-download';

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
    return 'Nagda-download · $percent%';
  }

  @override
  String get seerrImportingStatus => 'Nag-i-import';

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
    return '$count na Item';
  }

  @override
  String get seerrSettings => 'Mga Setting ng Seerr';

  @override
  String get requestMore => 'Humiling ng Higit Pa';

  @override
  String get requestMore4k => 'Request More in 4K';

  @override
  String get request => 'Kahilingan';

  @override
  String get request4k => 'Request 4K';

  @override
  String get requested4k => '4K Requested';

  @override
  String get cancelRequest => 'Kanselahin ang Kahilingan';

  @override
  String get cancelRequest4k => 'Cancel 4K Request';

  @override
  String get playInMoonfin => 'Maglaro sa Moonfin';

  @override
  String get requestedByLabel => 'Requested by';

  @override
  String requestedByName(String name) {
    return 'Hiniling ni $name';
  }

  @override
  String get manageRequests => 'Manage Requests';

  @override
  String get watchlist => 'Watchlist';

  @override
  String get onWatchlist => 'On Watchlist';

  @override
  String get approve => 'Aprubahan';

  @override
  String get declineAction => 'Tanggihan';

  @override
  String get similar => 'Katulad';

  @override
  String get recommendations => 'Mga rekomendasyon';

  @override
  String cancelRequestForTitle(String title) {
    return 'Kanselahin ang request para sa \"$title\"?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return 'Kanselahin ang $count na request para sa \"$title\"?';
  }

  @override
  String get keep => 'Panatilihin';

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
  String get itemNotFoundInLibrary =>
      'Hindi nakita ang item sa iyong Moonfin library';

  @override
  String get errorSearchingLibrary => 'Error sa paghahanap sa library';

  @override
  String budgetAmount(String amount) {
    return 'Budget: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'Kita: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return 'Mag-request ng $type';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Request 4K $type';
  }

  @override
  String get submitRequest => 'Isumite ang Kahilingan';

  @override
  String get allSeasons => 'Lahat ng Panahon';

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
  String get advancedOptions => 'Mga Advanced na Opsyon';

  @override
  String get noServiceServersConfigured =>
      'Walang mga server ng serbisyo na na-configure';

  @override
  String get server => 'server';

  @override
  String get qualityProfile => 'Profile ng Kalidad';

  @override
  String get rootFolder => 'Root Folder';

  @override
  String get showMore => 'Ipakita ang Higit Pa';

  @override
  String get appearances => 'Mga appearance';

  @override
  String get crewSection => 'Crew';

  @override
  String get noRequests => 'Walang mga kahilingan';

  @override
  String get pendingStatus => 'Nakabinbin';

  @override
  String get declinedStatus => 'Tinanggihan';

  @override
  String get partiallyAvailable => 'Bahagyang Magagamit';

  @override
  String get downloadingStatus => 'Nagda-download';

  @override
  String get approvedStatus => 'Naaprubahan';

  @override
  String get notRequestedStatus => 'Hindi Hiniling';

  @override
  String get blocklistedStatus => 'Naka-blocklist';

  @override
  String get deletedStatus => 'Tinanggal';

  @override
  String get failedStatus => 'Nabigo';

  @override
  String get processingStatus => 'Pinoproseso';

  @override
  String modifiedByName(String name) {
    return 'Binago ni $name';
  }

  @override
  String get completedStatus => 'Nakumpleto';

  @override
  String get requestErrorDuplicate => 'Na-request na ang title na ito';

  @override
  String get requestErrorQuota => 'Naabot na ang limitasyon ng request';

  @override
  String get requestErrorBlocklisted => 'Naka-blocklist ang title na ito';

  @override
  String get requestErrorNoSeasons =>
      'Wala nang natitirang season na i-request';

  @override
  String get requestErrorPermission =>
      'Wala kang pahintulot na gawin ang request na ito';

  @override
  String get seerrRequestsTitle => 'Mga Request';

  @override
  String get seerrIssuesTitle => 'Mga Issue';

  @override
  String get sortNewest => 'Pinakabago';

  @override
  String get sortLastModified => 'Huling Binago';

  @override
  String get noIssues => 'Walang issue';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return '$remaining sa $limit na movie request ang natitira';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return '$remaining sa $limit na season request ang natitira';
  }

  @override
  String partOfCollectionName(String name) {
    return 'Bahagi ng $name';
  }

  @override
  String get viewCollection => 'Tingnan ang Collection';

  @override
  String get requestCollection => 'I-request ang Collection';

  @override
  String requestMoviesCount(int count) {
    return 'Mag-request ng $count na pelikula';
  }

  @override
  String requestingProgress(int current, int total) {
    return 'Nire-request ang $current sa $total...';
  }

  @override
  String requestedMoviesCount(int count) {
    return 'Na-request ang $count na pelikula';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return 'Na-request ang $ok sa $total na pelikula';
  }

  @override
  String get reportIssue => 'Mag-ulat ng Issue';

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
  String get whatsWrong => 'Ano ang mali?';

  @override
  String get allEpisodes => 'Lahat ng Episode';

  @override
  String get episode => 'Episode';

  @override
  String get openStatus => 'Bukas';

  @override
  String get resolvedStatus => 'Naresolba';

  @override
  String get resolveAction => 'Iresolba';

  @override
  String get reopenAction => 'Buksang muli';

  @override
  String reportedByName(String name) {
    return 'Iniulat ni $name';
  }

  @override
  String commentsCount(int count) {
    return '$count na komento';
  }

  @override
  String get addComment => 'Magdagdag ng komento';

  @override
  String get deleteIssueConfirm => 'Tanggalin ang issue na ito?';

  @override
  String get submitReport => 'Isumite ang Ulat';

  @override
  String get tmdbScore => 'TMDB Score';

  @override
  String get releaseDateLabel => 'Petsa ng Paglabas';

  @override
  String get firstAirDateLabel => 'Unang Air Date';

  @override
  String get revenueLabel => 'Kita';

  @override
  String get runtimeLabel => 'Runtime';

  @override
  String get budgetLabel => 'Badyet';

  @override
  String get originalLanguageLabel => 'Orihinal na Wika';

  @override
  String get seasonsLabel => 'Mga season';

  @override
  String get episodesLabel => 'Mga episode';

  @override
  String get access => 'Access';

  @override
  String get add => 'Idagdag';

  @override
  String get address => 'Address';

  @override
  String get analytics => 'Analytics';

  @override
  String get catalog => 'Catalog';

  @override
  String get content => 'Nilalaman';

  @override
  String get copy => 'Kopyahin';

  @override
  String get create => 'Lumikha';

  @override
  String get disable => 'Huwag paganahin';

  @override
  String get done => 'Tapos na';

  @override
  String get edit => 'I-edit';

  @override
  String get encoding => 'Encoding';

  @override
  String get error => 'Error';

  @override
  String get forward => 'I-forward';

  @override
  String get general => 'Pangkalahatan';

  @override
  String get go => 'Pumunta ka';

  @override
  String get install => 'I-install';

  @override
  String get installed => 'Naka-install';

  @override
  String get interval => 'Pagitan';

  @override
  String get name => 'Pangalan';

  @override
  String get networking => 'Networking';

  @override
  String get next => 'Susunod';

  @override
  String get path => 'Daan';

  @override
  String get paused => 'Naka-pause';

  @override
  String get permissions => 'Mga Pahintulot';

  @override
  String get processing => 'Pinoproseso';

  @override
  String get profile => 'Profile';

  @override
  String get provider => 'Provider';

  @override
  String get refresh => 'I-refresh';

  @override
  String get remote => 'Remote';

  @override
  String get rename => 'Palitan ang pangalan';

  @override
  String get revoke => 'Bawiin';

  @override
  String get role => 'Tungkulin';

  @override
  String get root => 'ugat';

  @override
  String get run => 'Takbo';

  @override
  String get search => 'Maghanap';

  @override
  String get select => 'Pumili';

  @override
  String get send => 'Ipadala';

  @override
  String get sessions => 'Mga session';

  @override
  String get set => 'Itakda';

  @override
  String get status => 'Katayuan';

  @override
  String get stop => 'Ihinto';

  @override
  String get streaming => 'Streaming';

  @override
  String get time => 'Oras';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'I-uninstall';

  @override
  String get up => 'pataas';

  @override
  String get update => 'Update';

  @override
  String get upload => 'Mag-upload';

  @override
  String get unmute => 'I-unmute';

  @override
  String get mute => 'I-mute';

  @override
  String get branding => 'Pagba-brand';

  @override
  String get adminDrawerDashboard => 'Dashboard';

  @override
  String get adminDrawerAnalytics => 'Analytics';

  @override
  String get adminDrawerSettings => 'Mga setting';

  @override
  String get adminDrawerBranding => 'Pagba-brand';

  @override
  String get adminDrawerUsers => 'Mga gumagamit';

  @override
  String get adminDrawerLibraries => 'Mga library';

  @override
  String get adminDrawerDisplay => 'Display';

  @override
  String get adminDrawerMetadata => 'Metadata';

  @override
  String get adminDrawerNfo => 'Mga Setting ng NFO';

  @override
  String get adminDrawerTranscoding => 'Transcoding';

  @override
  String get adminDrawerResume => 'Resume';

  @override
  String get adminDrawerStreaming => 'Streaming';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'Mga device';

  @override
  String get adminDrawerActivity => 'Aktibidad';

  @override
  String get adminDrawerNetworking => 'Networking';

  @override
  String get adminDrawerApiKeys => 'Mga API Key';

  @override
  String get adminDrawerBackups => 'Mga backup';

  @override
  String get adminDrawerLogs => 'Mga log';

  @override
  String get adminDrawerScheduledTasks => 'Mga Naka-iskedyul na Gawain';

  @override
  String get adminDrawerPlugins => 'Mga Plugin';

  @override
  String get adminDrawerRepositories => 'Mga repositoryo';

  @override
  String get adminDrawerLiveTv => 'Live na TV';

  @override
  String get adminExitTooltip => 'Lumabas sa Admin';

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
  String get adminEmbyConnect => 'Emby Kumonekta';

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
  String get adminExternalIdTypeBook => 'Aklat';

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
  String get adminMetadataFieldArtists => 'Mga artist';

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
  String get adminMetadataSectionRatings => 'Mga rating';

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
  String get adminLiveTvTabRecordings => 'Mga recording';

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
  String get adminLogLevelNone => 'Wala';

  @override
  String get adminActivityAllUsers => 'All users';

  @override
  String adminTaskLastRan(String time, String duration) {
    return 'Last ran $time, taking $duration.';
  }

  @override
  String get adminTaskResultFailed => 'Nabigo';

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
  String get adminLogWatch => 'Panoorin';

  @override
  String get adminLogStopWatching => 'Stop watching';

  @override
  String get adminPluginInstallConfirmTitle => 'Confirm plugin installation';

  @override
  String get adminPluginInstallDisclaimer =>
      'Installing a third party plugin carries risks. It may contain unstable or malicious code, and it can change at any time. Only install plugins from authors you trust, and know what they can do, such as query outside services, slow down library scans or add background work.';

  @override
  String get adminGroupOverview => 'Pangkalahatang-ideya';

  @override
  String get adminGroupLibrary => 'Library';

  @override
  String get adminGroupPlayback => 'Pag-playback';

  @override
  String get adminGroupPeople => 'Mga tao';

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
  String get adminDashboardLoadFailed => 'Nabigong i-load ang dashboard';

  @override
  String get adminMediaOverview => 'Pangkalahatang-ideya ng Media';

  @override
  String get adminMediaTotalsError =>
      'Hindi ma-load ang mga kabuuan ng media ng server.';

  @override
  String get adminMediaOverviewSubtitle =>
      'Isang mabilis na pagbabasa sa kung gaano karaming nilalaman ang nasa server na ito.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'Mga available na update ng plugin: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'Mga plugin na kailangang i-restart: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'Mga nabigong scheduled task: $count';
  }

  @override
  String get analyticsMediaDistribution => 'Pamamahagi ng Media';

  @override
  String get analyticsVideoCodecs => 'Mga Video Codec';

  @override
  String get analyticsAudioCodecs => 'Mga Audio Codec';

  @override
  String get analyticsContainers => 'Mga lalagyan';

  @override
  String get analyticsTopGenres => 'Mga Nangungunang Genre';

  @override
  String get analyticsReleaseYears => 'Mga Taon ng Paglabas';

  @override
  String get analyticsContentRatings => 'Mga Rating ng Nilalaman';

  @override
  String get analyticsRuntimeBuckets => 'Runtime Bucket';

  @override
  String get analyticsFileFormats => 'Mga Format ng File';

  @override
  String get analyticsNoData => 'Walang Magagamit na Data.';

  @override
  String get adminServerInfo => 'Impormasyon ng Server';

  @override
  String get adminRestartPending => 'I-restart ang Nakabinbin';

  @override
  String get adminServerPaths => 'Mga Landas ng Server';

  @override
  String get adminServerActions => 'Mga Pagkilos ng Server';

  @override
  String get adminRestartServer => 'I-restart ang Server';

  @override
  String get adminShutdownServer => 'I-shutdown ang Server';

  @override
  String get adminLibraryScanStarted => 'Nagsimula ang pag-scan sa library';

  @override
  String errorGeneric(String error) {
    return 'Error: $error';
  }

  @override
  String get adminServerRebootInProgress =>
      'Kasalukuyang nag-reboot ang server';

  @override
  String get adminServerRebootMessage =>
      'Kasalukuyang nag-reboot ang server, mangyaring i-restart ang Moonfin';

  @override
  String get adminActiveSessions => 'Mga Aktibong Sesyon';

  @override
  String get adminSessionsLoadFailed => 'Nabigong i-load ang mga session';

  @override
  String get adminNoActiveSessions => 'Walang aktibong session';

  @override
  String get adminRecentActivity => 'Kamakailang Aktibidad';

  @override
  String get adminNoRecentActivity => 'Walang kamakailang aktibidad';

  @override
  String adminCommandFailed(String error) {
    return 'Nabigo ang command: $error';
  }

  @override
  String get adminSendMessage => 'Magpadala ng Mensahe';

  @override
  String get adminMessageTextHint => 'Text ng mensahe';

  @override
  String get adminSetVolume => 'Itakda ang Volume';

  @override
  String get sessionPrev => 'Nakaraan';

  @override
  String get sessionRewind => 'I-rewind';

  @override
  String get sessionForward => 'I-forward';

  @override
  String get sessionNext => 'Susunod';

  @override
  String get sessionVolumeDown => 'Vol –';

  @override
  String get sessionVolumeUp => 'Vol +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'Naglalaro Ngayon';

  @override
  String get volume => 'Volume';

  @override
  String get actions => 'Mga aksyon';

  @override
  String get videoCodec => 'Video Codec';

  @override
  String get audioCodec => 'Audio Codec';

  @override
  String get hwAccel => 'HW Accel';

  @override
  String get completion => 'Pagkumpleto';

  @override
  String get adminClearDates => 'I-clear ang mga petsa';

  @override
  String get adminActivitySeverityAll => 'Lahat ng severity';

  @override
  String get adminActivityDateRange => 'Saklaw ng petsa';

  @override
  String adminActivityLoadFailed(String error) {
    return 'Nabigong i-load ang activity log: $error';
  }

  @override
  String get adminNoActivityEntries => 'Walang mga entry sa aktibidad';

  @override
  String get adminEditDeviceName => 'I-edit ang Pangalan ng Device';

  @override
  String get adminCustomName => 'Custom na Pangalan';

  @override
  String get adminDeviceNameUpdated => 'Na-update ang pangalan ng device';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'Nabigong i-update ang device: $error';
  }

  @override
  String get adminDeleteDevice => 'Tanggalin ang Device';

  @override
  String get adminDeviceDeleted => 'Na-delete ang device';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'Nabigong tanggalin ang device: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'Alisin ang device na \"$name\"? Kakailanganin ng user na mag-sign in muli sa device na ito.';
  }

  @override
  String get adminDeleteAllDevices => 'Tanggalin ang lahat ng device';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return 'Alisin ang $count na device? Kakailanganin ng mga apektadong user na mag-sign in muli. Hindi apektado ang iyong kasalukuyang device.';
  }

  @override
  String get adminDevicesDeletedAll => 'Naalis ang mga device';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'Naalis ang ilang device; $count ang hindi maalis.';
  }

  @override
  String get adminDevicesLoadFailed => 'Nabigong i-load ang mga device';

  @override
  String get adminSearchDevices => 'Maghanap ng mga device';

  @override
  String get adminThisDevice => 'Ang Device na ito';

  @override
  String get adminEditName => 'I-edit ang Pangalan';

  @override
  String get adminLibrariesLoadFailed => 'Nabigong i-load ang mga library';

  @override
  String get adminNoLibraries => 'Walang mga library na na-configure';

  @override
  String get adminScanAllLibraries => 'I-scan ang Lahat ng Aklatan';

  @override
  String get adminAddLibrary => 'Magdagdag ng Library';

  @override
  String adminScanFailed(String error) {
    return 'Nabigong simulan ang scan: $error';
  }

  @override
  String get adminRenameLibrary => 'Palitan ang pangalan ng Library';

  @override
  String get adminNewName => 'Bagong pangalan';

  @override
  String adminLibraryRenamed(String name) {
    return 'Pinalitan ang pangalan ng library sa \"$name\"';
  }

  @override
  String adminRenameFailed(String error) {
    return 'Nabigong palitan ang pangalan: $error';
  }

  @override
  String get adminDeleteLibrary => 'Tanggalin ang Library';

  @override
  String adminLibraryDeleted(String name) {
    return 'Tinanggal ang library na \"$name\"';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'Nabigong tanggalin ang library: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'Nabigong magdagdag ng path: $error';
  }

  @override
  String get adminRemovePath => 'Alisin ang Landas';

  @override
  String adminRemovePathConfirm(String path) {
    return 'Alisin ang \"$path\" mula sa library na ito?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'Nabigong alisin ang path: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'Nabigong i-load ang library';

  @override
  String get adminNoMediaPaths => 'Walang media path na na-configure';

  @override
  String get adminAddPath => 'Magdagdag ng Path';

  @override
  String get adminBrowseFilesystem => 'I-browse ang server filesystem:';

  @override
  String get adminPreferredMetadataLanguage => 'Ginustong wika ng metadata';

  @override
  String get adminMetadataLanguageHint => 'hal. en, de, fr';

  @override
  String get adminMetadataCountryCode => 'Code ng bansa ng metadata';

  @override
  String get adminMetadataCountryHint => 'hal. US, DE, FR';

  @override
  String get adminLibraryTabPaths => 'Mga Path';

  @override
  String get adminLibraryTabOptions => 'Mga Opsyon';

  @override
  String get adminLibraryTabDownloaders => 'Mga Downloader';

  @override
  String get adminLibMetadataSavers => 'Mga metadata saver';

  @override
  String get adminLibSubtitleDownloaders => 'Mga subtitle downloader';

  @override
  String get adminLibLyricDownloaders => 'Mga lyric downloader';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'Mga metadata downloader: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'Mga image fetcher: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'Walang inilalantad na downloader ang server na ito para sa uri ng library na ito.';

  @override
  String get adminLibrarySectionGeneral => 'Pangkalahatan';

  @override
  String get adminLibrarySectionMetadata => 'Metadata';

  @override
  String get adminLibrarySectionEmbedded => 'Embedded na Impormasyon';

  @override
  String get adminLibrarySectionSubtitles => 'Mga Subtitle';

  @override
  String get adminLibrarySectionImages => 'Mga Larawan';

  @override
  String get adminLibrarySectionSeries => 'Serye';

  @override
  String get adminLibrarySectionMusic => 'Musika';

  @override
  String get adminLibrarySectionMovies => 'Mga Pelikula';

  @override
  String get adminLibRealtimeMonitor => 'I-enable ang real-time na pagsubaybay';

  @override
  String get adminLibRealtimeMonitorHint =>
      'Tuklasin ang mga pagbabago sa file at awtomatikong iproseso ang mga ito.';

  @override
  String get adminLibEnablePhotos => 'Ipakita ang mga larawan';

  @override
  String get adminLibSaveLocalMetadata =>
      'I-save ang artwork sa mga media folder';

  @override
  String get adminLibRefreshInterval => 'Awtomatikong pag-refresh ng metadata';

  @override
  String get adminLibRefreshNever => 'Hindi kailanman';

  @override
  String get adminLibDefault => 'Default';

  @override
  String get adminLibDisplayTitle => 'Display';

  @override
  String get adminLibDisplaySection => 'Display ng library';

  @override
  String get adminLibFolderView =>
      'Magpakita ng folder view para ipakita ang mga plain na media folder';

  @override
  String get adminLibSpecialsInSeasons =>
      'Ipakita ang mga special sa loob ng mga season kung saan sila unang ipinalabas';

  @override
  String get adminLibGroupMovies =>
      'Pagsama-samahin ang mga pelikula sa mga collection';

  @override
  String get adminLibGroupShows =>
      'Pagsama-samahin ang mga palabas sa mga collection';

  @override
  String get adminLibExternalSuggestions =>
      'Ipakita ang external na nilalaman sa mga suhestiyon';

  @override
  String get adminLibDateAddedSection => 'Kilos ng petsang idinagdag';

  @override
  String get adminLibDateAddedLabel => 'Gamitin ang petsang idinagdag mula sa';

  @override
  String get adminLibDateAddedImport => 'Petsang na-scan sa library';

  @override
  String get adminLibDateAddedFile => 'Petsang ginawa ang file';

  @override
  String get adminLibMetadataTitle => 'Metadata at Mga Larawan';

  @override
  String get adminLibMetadataLangSection => 'Gustong wika ng metadata';

  @override
  String get adminLibChaptersSection => 'Mga Kabanata';

  @override
  String get adminLibDummyChapterDuration => 'Tagal ng dummy chapter (segundo)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'Haba ng mga kabanatang binuo para sa media na walang kabanata. Itakda sa 0 para i-disable.';

  @override
  String get adminLibChapterImageResolution =>
      'Resolution ng larawan ng kabanata';

  @override
  String get adminLibNfoTitle => 'Mga Setting ng NFO';

  @override
  String get adminLibNfoHelp =>
      'Ang NFO metadata ay compatible sa Kodi at mga katulad na client. Nalalapat ang mga setting sa lahat ng library na nagse-save ng NFO metadata.';

  @override
  String get adminLibKodiUser =>
      'User na pagta-store-an ng watch data sa mga NFO file';

  @override
  String get adminLibSaveImagePaths =>
      'I-save ang mga image path sa loob ng mga NFO file';

  @override
  String get adminLibPathSubstitution =>
      'I-enable ang path substitution para sa mga NFO image path';

  @override
  String get adminLibExtraThumbs =>
      'Kopyahin ang mga extrafanart na larawan sa isang extrathumbs folder';

  @override
  String get adminLibNone => 'Wala';

  @override
  String adminLibRefreshDays(int days) {
    return '$days na araw';
  }

  @override
  String get adminLibEmbeddedTitles => 'Gamitin ang mga embedded na title';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'Gamitin ang mga embedded na title para sa mga extra';

  @override
  String get adminLibEmbeddedEpisodeInfos =>
      'Gamitin ang embedded na impormasyon ng episode';

  @override
  String get adminLibAllowEmbeddedSubtitles =>
      'Payagan ang mga embedded na subtitle';

  @override
  String get adminLibEmbeddedAllowAll => 'Payagan lahat';

  @override
  String get adminLibEmbeddedAllowText => 'Text lang';

  @override
  String get adminLibEmbeddedAllowImage => 'Larawan lang';

  @override
  String get adminLibEmbeddedAllowNone => 'Wala';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'Laktawan ang download kung may mga embedded na subtitle';

  @override
  String get adminLibSkipIfAudioMatches =>
      'Laktawan ang download kung tumutugma ang audio track sa wika ng download';

  @override
  String get adminLibRequirePerfectMatch =>
      'Mangailangan ng perpektong tugma ng subtitle';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'I-save ang mga subtitle sa mga media folder';

  @override
  String get adminLibChapterImageExtraction =>
      'I-extract ang mga larawan ng kabanata';

  @override
  String get adminLibChapterImagesDuringScan =>
      'I-extract ang mga larawan ng kabanata habang nagsa-scan ng library';

  @override
  String get adminLibTrickplayExtraction =>
      'I-enable ang pag-extract ng larawan ng Trickplay';

  @override
  String get adminLibTrickplayDuringScan =>
      'I-extract ang mga larawan ng Trickplay habang nagsa-scan ng library';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'I-save ang mga larawan ng Trickplay sa mga media folder';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'Awtomatikong pagsamahin ang mga seryeng nakakalat sa maraming folder';

  @override
  String get adminLibSeasonZeroName => 'Display name ng season zero';

  @override
  String get adminLibLufsScan =>
      'I-enable ang LUFS scan para sa audio normalization';

  @override
  String get adminLibPreferNonstandardArtist =>
      'Piliin ang non-standard na artists tag';

  @override
  String get adminLibAutoAddToCollection =>
      'Awtomatikong idagdag ang mga pelikula sa mga collection';

  @override
  String get adminLibraryNameRequired =>
      'Kinakailangan ang pangalan ng library';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'Nabigong gumawa ng library: $error';
  }

  @override
  String get adminLibraryName => 'Pangalan ng Aklatan';

  @override
  String get adminSelectedPaths => 'Mga Piniling Path:';

  @override
  String get adminCreateLibrary => 'Gumawa ng Library';

  @override
  String get paths => 'Mga landas:';

  @override
  String get adminDisableUser => 'Huwag paganahin ang User';

  @override
  String get adminEnableUser => 'Paganahin ang User';

  @override
  String adminDisableUserConfirm(String name) {
    return 'I-disable si $name? Hindi na siya makakapag-sign in.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return 'I-enable si $name? Makakapag-sign in na siya muli.';
  }

  @override
  String adminUserDisabled(String name) {
    return 'Na-disable ang user na \"$name\"';
  }

  @override
  String adminUserEnabled(String name) {
    return 'Na-enable ang user na \"$name\"';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'Nabigong i-update ang user policy: $error';
  }

  @override
  String get adminUsersLoadFailed => 'Nabigong i-load ang mga user';

  @override
  String get adminSearchUsers => 'Maghanap ng mga gumagamit';

  @override
  String get adminEditUser => 'I-edit ang User';

  @override
  String get adminAddUser => 'Magdagdag ng User';

  @override
  String adminUserCreateFailed(String error) {
    return 'Nabigong gumawa ng user: $error';
  }

  @override
  String get adminCreateUser => 'Lumikha ng User';

  @override
  String get adminPasswordOptional => 'Password (opsyonal)';

  @override
  String get adminUsernameRequired =>
      'Hindi maaaring walang laman ang username';

  @override
  String adminSaveFailed(String error) {
    return 'Nabigong i-save: $error';
  }

  @override
  String get adminPasswordsMismatch => 'Hindi tugma ang mga password';

  @override
  String adminFailed(String error) {
    return 'Nabigo: $error';
  }

  @override
  String get adminUserLoadFailed => 'Nabigong i-load ang user';

  @override
  String get adminDeleteUser => 'Tanggalin ang User';

  @override
  String get admin => 'Admin';

  @override
  String get adminFullAccessWarning =>
      'Ang mga administrator ay may kumpletong access sa server. Ibigay nang may pag-iingat.';

  @override
  String get administrator => 'Tagapangasiwa';

  @override
  String get adminHiddenUser => 'Nakatagong user';

  @override
  String get adminAllowMediaPlayback => 'Payagan ang pag-playback ng media';

  @override
  String get adminAllowAudioTranscoding => 'Payagan ang audio transcoding';

  @override
  String get adminAllowVideoTranscoding => 'Payagan ang transcoding ng video';

  @override
  String get adminAllowRemuxing => 'Payagan ang remuxing';

  @override
  String get adminForceRemoteTranscoding =>
      'Pilitin ang remote source transcoding';

  @override
  String get adminAllowContentDownloading =>
      'Payagan ang pag-download ng nilalaman';

  @override
  String get adminAllowPublicSharing => 'Payagan ang pampublikong pagbabahagi';

  @override
  String get adminAllowRemoteControl =>
      'Payagan ang remote control ng ibang mga user';

  @override
  String get adminAllowSharedDeviceControl =>
      'Payagan ang nakabahaging kontrol ng device';

  @override
  String get adminAllowRemoteAccess => 'Payagan ang malayuang pag-access';

  @override
  String get adminLeaveEmptyNoLimit =>
      'Iwanang walang laman nang walang limitasyon';

  @override
  String get adminMaxActiveSessions => 'Max aktibong session';

  @override
  String get adminAllowLiveTvAccess => 'Payagan ang Live TV access';

  @override
  String get adminAllowLiveTvManagement => 'Payagan ang pamamahala ng Live TV';

  @override
  String get adminAllowCollectionManagement =>
      'Payagan ang pamamahala ng koleksyon';

  @override
  String get adminAllowSubtitleManagement =>
      'Payagan ang pamamahala ng subtitle';

  @override
  String get adminAllowLyricManagement => 'Payagan ang pamamahala ng liriko';

  @override
  String get adminEnableAllLibraryAccess =>
      'Paganahin ang pag-access sa lahat ng mga aklatan';

  @override
  String get adminChangePassword => 'Baguhin ang Password';

  @override
  String get adminNewPassword => 'Bagong Password';

  @override
  String get adminConfirmPassword => 'Kumpirmahin ang Password';

  @override
  String get adminSetPassword => 'Itakda ang Password';

  @override
  String get adminResetPassword => 'I-reset ang Password';

  @override
  String get adminPasswordReset => 'Pag-reset ng password';

  @override
  String get adminPasswordUpdated => 'Na-update ang password';

  @override
  String get adminUserSettings => 'Mga Setting ng User';

  @override
  String get adminLibraryAccess => 'Access sa Aklatan';

  @override
  String get adminEnableAllDevices => 'Paganahin ang access sa lahat ng device';

  @override
  String get adminEnableAllChannels =>
      'Paganahin ang access sa lahat ng channel';

  @override
  String get adminParentalControl => 'Parental Control';

  @override
  String get adminMaxParentalRating =>
      'Pinakamataas na pinapayagang parental rating';

  @override
  String get adminMaxParentalRatingHint =>
      'Itatago sa user na ito ang nilalamang may mas mataas na rating.';

  @override
  String get adminParentalRatingNone => 'Wala';

  @override
  String get adminBlockUnratedItems =>
      'I-block ang mga item na walang o hindi kilalang impormasyon ng rating';

  @override
  String get adminUnratedBook => 'Mga Aklat';

  @override
  String get adminUnratedChannelContent => 'Mga Channel';

  @override
  String get adminUnratedLiveTvChannel => 'Live na TV';

  @override
  String get adminUnratedMovie => 'Mga Pelikula';

  @override
  String get adminUnratedMusic => 'Musika';

  @override
  String get adminUnratedTrailer => 'Mga trailer';

  @override
  String get adminUnratedSeries => 'Mga Palabas';

  @override
  String get adminAccessSchedules => 'Mga Schedule ng Access';

  @override
  String get adminAccessSchedulesHint =>
      'Payagan ang access lamang sa mga nakatakdang oras sa ibaba. Pinapayagan ang access buong araw kapag walang nakatakdang schedule.';

  @override
  String get adminAddSchedule => 'Magdagdag ng Schedule';

  @override
  String get adminScheduleDay => 'Araw';

  @override
  String get adminScheduleStart => 'Simula';

  @override
  String get adminScheduleEnd => 'Katapusan';

  @override
  String get adminDayEveryday => 'Araw-araw';

  @override
  String get adminDayWeekday => 'Araw ng pasukan';

  @override
  String get adminDayWeekend => 'Katapusan ng linggo';

  @override
  String get adminDaySunday => 'Linggo';

  @override
  String get adminDayMonday => 'Lunes';

  @override
  String get adminDayTuesday => 'Martes';

  @override
  String get adminDayWednesday => 'Miyerkules';

  @override
  String get adminDayThursday => 'Huwebes';

  @override
  String get adminDayFriday => 'Biyernes';

  @override
  String get adminDaySaturday => 'Sabado';

  @override
  String get adminAllowedTags => 'Mga pinapayagang tag';

  @override
  String get adminAllowedTagsHint =>
      'Nilalamang may mga tag na ito lang ang ipinapakita. Iwanang blangko para payagan lahat.';

  @override
  String get adminBlockedTags => 'Mga naka-block na tag';

  @override
  String get adminBlockedTagsHint =>
      'Itinatago sa user na ito ang nilalamang may mga tag na ito.';

  @override
  String get adminAddTag => 'Magdagdag ng tag';

  @override
  String get adminAuthProvider => 'Authentication provider';

  @override
  String get adminPasswordResetProvider => 'Password reset provider';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'Pinakamaraming nabigong login attempt bago mag-lockout';

  @override
  String get adminLoginAttemptsHint =>
      'Itakda sa 0 para sa default, o -1 para i-disable ang lockout.';

  @override
  String get adminSyncPlayAccess => 'SyncPlay access';

  @override
  String get adminSyncPlayCreateAndJoin =>
      'Payagan ang paggawa at pagsali sa mga grupo';

  @override
  String get adminSyncPlayJoin => 'Payagan ang pagsali sa mga grupo';

  @override
  String get adminSyncPlayNone => 'Walang access';

  @override
  String get adminContentDeletionFolders =>
      'Payagan ang pagtanggal ng nilalaman mula sa';

  @override
  String get adminResetPasswordWarning =>
      'Aalisin nito ang password. Ang user ay makakapag-log in nang walang password.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'Nagbalik ang server ng HTTP $status';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'Sigurado ka bang gusto mong tanggalin si $name?';
  }

  @override
  String adminUserDeleted(String name) {
    return 'Tinanggal ang user na \"$name\"';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'Nabigong tanggalin ang user: $error';
  }

  @override
  String get adminCreateApiKey => 'Lumikha ng API Key';

  @override
  String get adminAppName => 'Pangalan ng app';

  @override
  String get adminApiKeyCreated => 'Nagawa ang API Key';

  @override
  String get adminApiKeyCreatedNoToken =>
      'Matagumpay na nagawa ang susi. Hindi ibinalik ng server ang token. Suriin ang mga server API key.';

  @override
  String get adminKeyCopied => 'Nakopya ang key sa clipboard';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'Nabigong gumawa ng key: $error';
  }

  @override
  String get adminKeyTokenMissing =>
      'Nawawala ang key token sa tugon ng server';

  @override
  String get adminRevokeApiKey => 'Bawiin ang API Key';

  @override
  String adminRevokeKeyConfirm(String name) {
    return 'Bawiin ang key para kay $name?';
  }

  @override
  String get adminApiKeyRevoked => 'Binawi ang API key';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'Nabigong bawiin ang key: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'Nabigong i-load ang mga API key';

  @override
  String get adminApiKeysTitle => 'Mga API Key';

  @override
  String get adminCreateKey => 'Lumikha ng Key';

  @override
  String get adminNoApiKeys => 'Walang nakitang mga API key';

  @override
  String get adminUnknownApp => 'Hindi kilalang App';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'Token: $token\\nGinawa: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'Gumawa ng Backup';

  @override
  String get adminBackupDatabase => 'Database';

  @override
  String get adminBackupDatabaseAlways => 'Palaging kasama';

  @override
  String get adminBackupMetadata => 'Metadata';

  @override
  String get adminBackupSubtitles => 'Mga Subtitle';

  @override
  String get adminBackupTrickplay => 'Mga larawan ng Trickplay';

  @override
  String get adminCreatingBackup => 'Gumagawa ng backup...';

  @override
  String get adminBackupCreated => 'Matagumpay na nagawa ang backup';

  @override
  String adminBackupCreateFailed(String error) {
    return 'Nabigong gumawa ng backup: $error';
  }

  @override
  String get adminBackupPathMissing =>
      'Nawawala ang backup na landas sa tugon ng server';

  @override
  String adminBackupManifest(String name) {
    return 'Manifest: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'Nabigong i-load ang manifest: $error';
  }

  @override
  String get adminConfirmRestore => 'Kumpirmahin ang Pagpapanumbalik';

  @override
  String get adminRestoringBackup => 'Nire-restore ang backup...';

  @override
  String adminRestoreFailed(String error) {
    return 'Nabigong ibalik ang backup: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'Nabigong i-load ang mga backup';

  @override
  String get adminCreateBackup => 'Gumawa ng Backup';

  @override
  String get adminNoBackups => 'Walang nakitang backup';

  @override
  String get adminViewDetails => 'Tingnan ang mga Detalye';

  @override
  String get restore => 'Ibalik';

  @override
  String get adminLogsLoadFailed => 'Nabigong i-load ang mga log ng server';

  @override
  String get adminNoLogFiles => 'Walang nakitang log file';

  @override
  String get adminLogCopied => 'Nakopya ang log sa clipboard';

  @override
  String get adminSaveLogFile => 'I-save ang log file';

  @override
  String adminSavedTo(String path) {
    return 'Na-save sa $path';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'Nabigong i-save ang file: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return 'Nabigong i-load ang $fileName';
  }

  @override
  String get adminSearchInLog => 'Maghanap sa log';

  @override
  String get adminNoMatchingLines => 'Walang tugmang linya';

  @override
  String adminTasksLoadFailed(String error) {
    return 'Nabigong i-load ang mga task: $error';
  }

  @override
  String get adminNoScheduledTasks => 'Walang nakitang nakaiskedyul na gawain';

  @override
  String get adminNoTasksMatchFilter =>
      'Walang mga gawain na tumutugma sa kasalukuyang filter';

  @override
  String adminTaskStartFailed(String error) {
    return 'Nabigong simulan ang task: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'Nabigong ihinto ang task: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'Nabigong i-load ang task: $error';
  }

  @override
  String get adminRunNow => 'Tumakbo Ngayon';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'Nabigong alisin ang trigger: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'Nabigong magdagdag ng trigger: $error';
  }

  @override
  String get adminLastExecution => 'Huling Pagbitay';

  @override
  String get adminTriggers => 'Mga nag-trigger';

  @override
  String get adminAddTrigger => 'Magdagdag ng Trigger';

  @override
  String get adminNoTriggers => 'Walang naka-configure na trigger';

  @override
  String get adminTriggerType => 'Uri ng Trigger';

  @override
  String get adminNoLimit => 'Walang limitasyon';

  @override
  String adminHours(String hours) {
    return '$hours (na) oras';
  }

  @override
  String get adminDayOfWeek => 'Araw ng linggo';

  @override
  String get adminSearchPlugins => 'Maghanap ng mga plugin...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'Nabigong i-toggle ang plugin: $error';
  }

  @override
  String get adminUninstallPlugin => 'I-uninstall ang Plugin';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'Sigurado ka bang gusto mong i-uninstall ang \"$name\"?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'Nabigong i-uninstall ang plugin: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'Nabigong i-install ang package: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'Nabigong i-install ang update: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'Nabigong i-load ang mga plugin: $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'Walang mga plugin na tumutugma sa iyong paghahanap';

  @override
  String get adminNoPluginsInstalled => 'Walang naka-install na plugin';

  @override
  String adminInstallUpdate(String version) {
    return 'I-install ang update (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'Nabigong i-load ang catalog: $error';
  }

  @override
  String get adminNoPackagesMatchSearch =>
      'Walang mga pakete na tumutugma sa iyong paghahanap';

  @override
  String get adminNoPackagesAvailable => 'Walang available na package';

  @override
  String get adminExperimentalIntegration => 'Eksperimental na Pagsasama';

  @override
  String get adminExperimentalWarning =>
      'Eksperimento pa rin ang pagsasama ng mga setting ng plugin. Maaaring hindi mai-render nang tama ang ilang page ng mga setting.';

  @override
  String get continueAction => 'Magpatuloy';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return 'Aalisin ang \"$name\" pagkatapos i-restart ang server';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'Nabigong i-uninstall: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return 'Ina-update ang \"$name\" sa v$version...';
  }

  @override
  String adminPluginLoadFailed(String error) {
    return 'Nabigong i-load ang plugin: $error';
  }

  @override
  String get adminPluginNotFound => 'Hindi nahanap ang plugin';

  @override
  String adminPluginVersion(String version) {
    return 'Bersyon $version';
  }

  @override
  String get adminEnablePlugin => 'Paganahin ang Plugin';

  @override
  String get adminPluginSettingsPage => 'Pahina ng mga setting ng plugin';

  @override
  String get adminRevisionHistory => 'Kasaysayan ng Pagbabago';

  @override
  String get adminNoChangelog => 'Walang available na changelog.';

  @override
  String get adminRemoveRepository => 'Alisin ang Repository';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'Sigurado ka bang gusto mong alisin ang \"$name\"?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'Nabigong i-save ang mga repository: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'Nabigong i-load ang mga repository: $error';
  }

  @override
  String get adminRepositoryNameHint => 'hal. Jellyfin Stable';

  @override
  String get adminRepositoryUrl => 'URL ng imbakan';

  @override
  String get adminAddEntry => 'Magdagdag ng entry';

  @override
  String get adminInvalidUrl => 'Di-wastong URL';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'Hindi ma-load ang mga setting ng plugin: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return 'Hindi mabuksan ang $uri';
  }

  @override
  String get adminOpenInBrowser => 'Buksan sa Browser';

  @override
  String get adminOpenExternally => 'Buksan sa labas';

  @override
  String get adminGeneralSettings => 'Mga Pangkalahatang Setting';

  @override
  String get adminServerName => 'Pangalan ng server';

  @override
  String get adminPreferredMetadataCountry => 'Ginustong metadata na bansa';

  @override
  String get adminCachePath => 'Cache path';

  @override
  String get adminMetadataPath => 'path ng metadata';

  @override
  String get adminLibraryScanConcurrency => 'Concurrency ng library scan';

  @override
  String get adminParallelImageEncodingLimit =>
      'Limitasyon ng parallel image encoding';

  @override
  String get adminSlowResponseThreshold =>
      'Mabagal na threshold ng pagtugon (ms)';

  @override
  String get adminBrandingLoadFailed =>
      'Nabigong i-load ang mga setting ng pagba-brand';

  @override
  String get adminLoginDisclaimer => 'Disclaimer sa pag-login';

  @override
  String get adminLoginDisclaimerHint =>
      'HTML na ipinapakita sa ibaba ng login form';

  @override
  String get adminCustomCss => 'Custom na CSS';

  @override
  String get adminCustomCssHint =>
      'Inilapat ang custom na CSS sa web interface';

  @override
  String get adminEnableSplashScreen => 'Paganahin ang splash screen';

  @override
  String get adminStreamingLoadFailed =>
      'Nabigong i-load ang mga setting ng streaming';

  @override
  String get adminStreamingDescription =>
      'Magtakda ng mga limitasyon sa bitrate ng global streaming para sa mga malalayong koneksyon.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'Malayong limitasyon sa bitrate ng kliyente (Mbps)';

  @override
  String get adminLeaveEmptyForUnlimited =>
      'Mag-iwan ng walang laman o 0 para sa walang limitasyon';

  @override
  String get adminPlaybackLoadFailed =>
      'Nabigong i-load ang mga setting ng playback';

  @override
  String get adminHardwareAcceleration => 'Pagpapabilis ng hardware';

  @override
  String get adminVaapiDevice => 'VA-API device';

  @override
  String get adminEnableHardwareEncoding =>
      'Paganahin ang pag-encode ng hardware';

  @override
  String get adminEnableHardwareDecoding =>
      'Paganahin ang hardware decoding para sa:';

  @override
  String get adminEncodingThreads => 'Pag-encode ng mga thread';

  @override
  String get adminAutomatic => '0 = awtomatiko';

  @override
  String get adminTranscodingTempPath => 'Transcoding temp path';

  @override
  String get adminEnableFallbackFont => 'Paganahin ang fallback na font';

  @override
  String get adminFallbackFontPath => 'Fallback font path';

  @override
  String get adminAllowSegmentDeletion => 'Payagan ang pagtanggal ng segment';

  @override
  String get adminSegmentKeepSeconds => 'Panatilihin ang segment (segundo)';

  @override
  String get adminThrottleBuffering => 'Pag-buffer ng throttle';

  @override
  String get adminTrickplayLoadFailed =>
      'Nabigong i-load ang mga setting ng trickplay';

  @override
  String get adminEnableHardwareAcceleration =>
      'Paganahin ang hardware acceleration';

  @override
  String get adminEnableKeyFrameExtraction =>
      'I-enable ang key frame only extraction';

  @override
  String get adminKeyFrameSubtitle =>
      'Mas mabilis ngunit mas mababang katumpakan';

  @override
  String get adminScanBehavior => 'Pag-uugali ng pag-scan';

  @override
  String get adminProcessPriority => 'Priyoridad sa proseso';

  @override
  String get adminImageSettings => 'Mga Setting ng Larawan';

  @override
  String get adminIntervalMs => 'Interval (ms)';

  @override
  String get adminCaptureFrameSubtitle => 'Gaano kadalas kumuha ng mga frame';

  @override
  String get adminWidthResolutions => 'Mga resolusyon ng lapad';

  @override
  String get adminTileWidth => 'Lapad ng tile';

  @override
  String get adminTileHeight => 'Taas ng tile';

  @override
  String get adminQualitySubtitle =>
      'Mas mababang halaga = mas mahusay na kalidad, mas malalaking file';

  @override
  String get adminProcessThreads => 'Iproseso ang mga thread';

  @override
  String get adminResumeLoadFailed =>
      'Nabigong i-load ang mga setting ng resume';

  @override
  String get adminResumeDescription =>
      'I-configure kung kailan dapat markahan ang nilalaman bilang bahagyang na-play o ganap na na-play.';

  @override
  String get adminMinResumePercentage => 'Minimum na porsyento ng resume';

  @override
  String get adminMinResumeSubtitle =>
      'Ang nilalaman ay dapat i-play na lampas sa porsyentong ito upang i-save ang pag-unlad';

  @override
  String get adminMaxResumePercentage => 'Pinakamataas na porsyento ng resume';

  @override
  String get adminMaxResumeSubtitle =>
      'Ang nilalaman ay itinuturing na ganap na nilalaro pagkatapos ng porsyentong ito';

  @override
  String get adminMinResumeDuration => 'Minimum na tagal ng resume (segundo)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'Ang mga item na mas maikli kaysa dito ay hindi na maibabalik';

  @override
  String get adminMinAudiobookResume =>
      'Minimum na porsyento ng resume ng audiobook';

  @override
  String get adminMaxAudiobookResume =>
      'Pinakamataas na porsyento ng resume ng audiobook';

  @override
  String get adminNetworkingLoadFailed =>
      'Nabigong i-load ang mga setting ng networking';

  @override
  String get adminNetworkingWarning =>
      'Ang mga pagbabago sa mga setting ng networking ay maaaring mangailangan ng pag-restart ng server.';

  @override
  String get adminEnableRemoteAccess => 'Paganahin ang malayuang pag-access';

  @override
  String get ports => 'Mga daungan';

  @override
  String get adminHttpPort => 'HTTP port';

  @override
  String get adminHttpsPort => 'HTTPS port';

  @override
  String get adminPublicHttpsPort => 'Pampublikong HTTPS port';

  @override
  String get adminBaseUrl => 'Base URL';

  @override
  String get adminBaseUrlHint => 'hal. /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'Paganahin ang HTTPS';

  @override
  String get adminLocalNetwork => 'Lokal na Network';

  @override
  String get adminLocalNetworkAddresses => 'Mga address ng lokal na network';

  @override
  String get adminKnownProxies => 'Mga kilalang proxy';

  @override
  String get adminRemoteIpFilter => 'Remote IP Filter';

  @override
  String get adminRemoteIpFilterEntries => 'Remote IP filter';

  @override
  String get adminCertificatePath => 'Landas ng sertipiko';

  @override
  String get whitelist => 'Whitelist';

  @override
  String get blacklist => 'Blacklist';

  @override
  String get notSet => 'Hindi nakatakda';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'Nabigong i-load ang metadata: $error';
  }

  @override
  String get adminRefreshMetadata => 'I-refresh ang Metadata';

  @override
  String get recursive => 'Recursive';

  @override
  String get adminReplaceAllMetadata => 'Palitan ang lahat ng metadata';

  @override
  String get adminMetadataRefreshRequested =>
      'Hiniling ang pag-refresh ng metadata';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'Nabigong i-refresh ang metadata: $error';
  }

  @override
  String get adminNoRemoteMatches => 'Walang nakitang malalayong tugma';

  @override
  String get adminRemoteResults => 'Malayong Resulta';

  @override
  String get adminRemoteMetadataApplied => 'Inilapat ang malayuang metadata';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'Nabigo ang remote search: $error';
  }

  @override
  String get adminUpdateContentType => 'I-update ang Uri ng Nilalaman';

  @override
  String get adminContentType => 'Uri ng nilalaman';

  @override
  String get adminContentTypeUpdated => 'Na-update ang uri ng nilalaman';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'Nabigong i-update ang content type: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'Nabigong i-load ang metadata editor';

  @override
  String get adminNoPeopleEntries => 'Walang entry ng mga tao';

  @override
  String get adminNoExternalIds => 'Walang available na external na ID';

  @override
  String adminImageUpdated(String imageType) {
    return 'Na-update ang larawang $imageType';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'Nabigong i-download ang larawan: $error';
  }

  @override
  String get adminUnsupportedImageFormat =>
      'Hindi sinusuportahang format ng larawan';

  @override
  String get adminImageReadFailed => 'Nabigong basahin ang napiling larawan';

  @override
  String adminImageUploaded(String imageType) {
    return 'Na-upload ang larawang $imageType';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'Nabigong i-upload ang larawan: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return 'Tanggalin ang larawang $imageType';
  }

  @override
  String adminImageDeleted(String imageType) {
    return 'Tinanggal ang larawang $imageType';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'Nabigong tanggalin ang larawan: $error';
  }

  @override
  String get adminAllProviders => 'Lahat ng provider';

  @override
  String get adminNoRemoteImages => 'Walang nakitang malayuang larawan';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'Nabigo ang tuner discovery: $error';
  }

  @override
  String get adminTunerTypeM3u => 'M3U Tuner';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'File o URL';

  @override
  String get adminTunerIpAddress => 'IP address ng tuner';

  @override
  String get adminTunerFriendlyName => 'Friendly na pangalan';

  @override
  String get adminTunerUserAgent => 'User agent';

  @override
  String get adminTunerCount => 'Limitasyon ng sabayang koneksyon';

  @override
  String get adminTunerCountHelp =>
      'Ang pinakamaraming stream na pinapayagan ng tuner nang sabay-sabay. Itakda sa 0 para sa walang limitasyon.';

  @override
  String get adminTunerFallbackBitrate => 'Fallback na max streaming bitrate';

  @override
  String get adminTunerImportFavoritesOnly =>
      'Mag-import lang ng mga paboritong channel';

  @override
  String get adminTunerAllowHwTranscoding => 'Payagan ang hardware transcoding';

  @override
  String get adminTunerAllowFmp4 => 'Payagan ang fMP4 transcoding container';

  @override
  String get adminTunerAllowStreamSharing => 'Payagan ang stream sharing';

  @override
  String get adminTunerEnableStreamLooping => 'I-enable ang stream looping';

  @override
  String get adminTunerIgnoreDts => 'Balewalain ang DTS';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'Basahin ang input sa native frame rate';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'File o URL';

  @override
  String get adminXmltvMoviePrefix => 'Prefix ng pelikula';

  @override
  String get adminXmltvMovieCategories => 'Mga kategorya ng pelikula';

  @override
  String get adminXmltvCategoriesHelp =>
      'Paghiwalayin ang maraming kategorya gamit ang vertical bar.';

  @override
  String get adminXmltvKidsCategories => 'Mga kategorya ng bata';

  @override
  String get adminXmltvNewsCategories => 'Mga kategorya ng balita';

  @override
  String get adminXmltvSportsCategories => 'Mga kategorya ng sports';

  @override
  String get adminSdUsername => 'Username';

  @override
  String get adminSdPassword => 'Password';

  @override
  String get adminSdCountry => 'Bansa';

  @override
  String get adminSdCountrySelect => 'Pumili ng bansa';

  @override
  String get adminSdPostalCode => 'Postal code';

  @override
  String get adminEnableAllTuners => 'I-enable ang lahat ng tuner';

  @override
  String adminTunerRemoveFailed(String error) {
    return 'Nabigong alisin ang tuner: $error';
  }

  @override
  String adminProviderRemoveFailed(String error) {
    return 'Nabigong alisin ang provider: $error';
  }

  @override
  String get adminSeriesRecordingPath => 'Landas ng pag-record ng serye';

  @override
  String get adminMovieRecordingPath => 'Path ng recording ng pelikula';

  @override
  String get adminGuideDaysAuto => 'Automatic';

  @override
  String get adminRecordingPostProcessor =>
      'Path ng post-processing application';

  @override
  String get adminRecordingPostProcessorArgs =>
      'Mga argumento ng post-processor';

  @override
  String get adminSaveRecordingNfo => 'I-save ang NFO metadata ng recording';

  @override
  String get adminSaveRecordingImages => 'I-save ang mga larawan ng recording';

  @override
  String get adminLiveTvSectionPaths => 'Mga path ng recording';

  @override
  String get adminLiveTvSectionPostProcessing => 'Post-processing';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'Nabigong i-save ang mga setting: $error';
  }

  @override
  String get adminLiveTvLoadFailed =>
      'Nabigong i-load ang Live TV administration';

  @override
  String get adminTunerDevices => 'Mga Aparatong Tuner';

  @override
  String get adminNoTunerHosts => 'Walang tuner host na na-configure';

  @override
  String get adminGuideProviders => 'Mga Tagabigay ng Gabay';

  @override
  String get adminGuideRefreshStarted =>
      'Nagsimula ang pag-refresh ng guide data';

  @override
  String get adminGuideRefreshUnavailable =>
      'Hindi available ang guide refresh task sa server na ito.';

  @override
  String get adminNoListingProviders =>
      'Walang naka-configure na provider ng listahan';

  @override
  String get adminSettingsSaved => 'Na-save ang mga setting';

  @override
  String get adminBackupsNotAvailable =>
      'Hindi available ang mga backup sa build ng server na ito.';

  @override
  String get adminRestoreWarning1 =>
      'Papalitan ng pagpapanumbalik ang LAHAT ng kasalukuyang data ng server ng backup na data.';

  @override
  String get adminRestoreWarning2 =>
      'Ang mga kasalukuyang setting ng server, mga user, at data ng library ay mapapatungan.';

  @override
  String get adminRestoreWarning3 =>
      'Ang server ay magre-restart pagkatapos ng pagpapanumbalik.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'Ibalik ang backup na $name ngayon?';
  }

  @override
  String get adminBackupsTitle => 'Mga backup';

  @override
  String get adminUnknownDate => 'Hindi alam na petsa';

  @override
  String get adminUnnamedBackup => 'Walang Pangalan na Backup';

  @override
  String get adminApply => 'Ilapat';

  @override
  String get adminLogsTitle => 'Mga Log ng Server';

  @override
  String get adminLogsNewestFirst => 'Pinakabago Una';

  @override
  String get adminLogsOldestFirst => 'Pinakamatanda Una';

  @override
  String get adminLogsJustNow => 'Ngayon lang';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return '${minutes}m ang nakalipas';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return '${hours}h ang nakalipas';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return '${days}d ang nakalipas';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return 'Nabigong i-load ang $fileName';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count na tugma';
  }

  @override
  String get adminLogViewerNoMatches => 'Walang tugmang linya';

  @override
  String get adminMetadataEditorTitle => 'Metadata Editor';

  @override
  String get adminMetadataIdentify => 'Tukuyin';

  @override
  String get adminMetadataType => 'Uri';

  @override
  String get adminMetadataDetails => 'Mga Detalye';

  @override
  String get adminMetadataExternalIds => 'Mga panlabas na ID';

  @override
  String get adminMetadataImages => 'Mga imahe';

  @override
  String get adminMetadataFieldTitle => 'Title';

  @override
  String get adminMetadataFieldSortTitle => 'Pagbukud-bukurin ang pamagat';

  @override
  String get adminMetadataFieldOriginalTitle => 'Orihinal na pamagat';

  @override
  String get adminMetadataFieldPremiereDate => 'Petsa ng premiere (YYYY-MM-DD)';

  @override
  String get adminMetadataFieldEndDate => 'Petsa ng pagtatapos (YYYY-MM-DD)';

  @override
  String get adminMetadataFieldProductionYear => 'Taon ng produksyon';

  @override
  String get adminMetadataFieldOfficialRating => 'Opisyal na rating';

  @override
  String get adminMetadataFieldCommunityRating => 'Rating ng komunidad';

  @override
  String get adminMetadataFieldCriticRating => 'Rating ng kritiko';

  @override
  String get adminMetadataFieldCustomRating => 'Custom rating';

  @override
  String get adminMetadataFieldTagline => 'Tagline';

  @override
  String get adminMetadataFieldOverview => 'Pangkalahatang-ideya';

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
  String get adminMetadataPersonKindAuthor => 'May-akda';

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
  String get adminMetadataLockFieldName => 'Pangalan';

  @override
  String get adminMetadataLockFieldOverview => 'Pangkalahatang-ideya';

  @override
  String get adminMetadataLockFieldGenres => 'Mga genre';

  @override
  String get adminMetadataLockFieldOfficialRating => 'Parental rating';

  @override
  String get adminMetadataLockFieldCast => 'Mga tao';

  @override
  String get adminMetadataLockFieldProductionLocations =>
      'Production locations';

  @override
  String get adminMetadataLockFieldBirthLocation => 'Birth location';

  @override
  String get adminMetadataLockFieldRuntime => 'Runtime';

  @override
  String get adminMetadataLockFieldStudios => 'Mga studio';

  @override
  String get adminMetadataLockFieldTags => 'Mga tag';

  @override
  String get adminMetadataGenres => 'Mga genre';

  @override
  String get adminMetadataTags => 'Mga tag';

  @override
  String get adminMetadataStudios => 'Mga studio';

  @override
  String get adminMetadataPeople => 'Mga tao';

  @override
  String get adminMetadataAddGenre => 'Magdagdag ng genre';

  @override
  String get adminMetadataAddTag => 'Magdagdag ng tag';

  @override
  String get adminMetadataAddStudio => 'Magdagdag ng studio';

  @override
  String get adminMetadataAddPerson => 'Magdagdag ng Tao';

  @override
  String get adminMetadataEditPerson => 'I-edit ang Tao';

  @override
  String get adminMetadataRole => 'Tungkulin';

  @override
  String get adminMetadataImagePrimary => 'Pangunahin';

  @override
  String get adminMetadataImageBackdrop => 'Backdrop';

  @override
  String get adminMetadataImageLogo => 'Logo';

  @override
  String get adminMetadataImageBanner => 'Banner';

  @override
  String get adminMetadataImageThumb => 'hinlalaki';

  @override
  String get adminMetadataProvider => 'Provider';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return 'Na-update ang larawang $imageType';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return 'Na-upload ang larawang $imageType';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return 'Tinanggal ang larawang $imageType';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'Nabigong i-download ang larawan: $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'Nabigong basahin ang napiling larawan';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'Nabigong i-upload ang larawan: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return 'Tanggalin ang larawang $imageType';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'Inaalis nito ang kasalukuyang larawan mula sa item.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'Nabigong tanggalin ang larawan: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return 'Pumili ng larawang $imageType';
  }

  @override
  String get adminMetadataUpload => 'Mag-upload';

  @override
  String get adminMetadataUpdate => 'I-update';

  @override
  String get adminMetadataRemoteImage => 'Malayong larawan';

  @override
  String get adminPluginsInstalled => 'Naka-install';

  @override
  String get adminPluginsCatalog => 'Catalog';

  @override
  String get adminPluginsActive => 'Aktibo';

  @override
  String get adminPluginsRestart => 'I-restart';

  @override
  String get adminPluginsRestartRequired => 'Restart required';

  @override
  String get adminPluginsNoSearchResults =>
      'Walang mga plugin na tumutugma sa iyong paghahanap';

  @override
  String get adminPluginsNoneInstalled => 'Walang naka-install na plugin';

  @override
  String get adminPluginsNoneActive => 'No active plugins';

  @override
  String get adminPluginsNoneRequireRestart =>
      'No plugins require a server restart';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'May available na update: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'Available ang update';

  @override
  String get adminPluginsPendingRemoval =>
      'Nakabinbing pag-alis pagkatapos ng pag-restart';

  @override
  String get adminPluginsChangesPending =>
      'Nakabinbing pag-restart ang mga pagbabago';

  @override
  String get adminPluginsEnable => 'Paganahin';

  @override
  String get adminPluginsDisable => 'Huwag paganahin';

  @override
  String get adminPluginsInstallUpdate => 'I-install ang update';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'I-install ang update (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'Walang mga pakete na tumutugma sa iyong paghahanap';

  @override
  String get adminPluginsCatalogEmpty => 'Walang available na package';

  @override
  String adminPluginsInstalling(String name) {
    return 'Ini-install ang \"$name\"...';
  }

  @override
  String get adminPluginDetailExperimental => 'Eksperimental na Pagsasama';

  @override
  String get adminPluginDetailExperimentalContent =>
      'Eksperimento pa rin ang pagsasama ng mga setting ng plugin. Ang ilang mga field o layout ay maaaring hindi pa mag-render nang tama.';

  @override
  String get adminPluginDetailToggle404 =>
      'Nabigong i-toggle ang plugin. Hindi mahanap ng server ang bersyon ng plugin na ito. Subukan ang pag-refresh ng mga plugin, pagkatapos ay subukang muli.';

  @override
  String get adminPluginDetailToggleDioError =>
      'Nabigong i-toggle ang plugin. Pakisuri ang mga log ng server para sa mga detalye.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return 'Mga Setting ng $name';
  }

  @override
  String get adminPluginDetailDetails => 'Mga Detalye';

  @override
  String get adminPluginDetailDeveloper => 'Developer';

  @override
  String get adminPluginDetailRepository => 'Imbakan';

  @override
  String get adminPluginDetailBundled => 'Naka-bundle';

  @override
  String get adminPluginDetailEnablePlugin => 'Paganahin ang Plugin';

  @override
  String get adminPluginDetailRestartRequired =>
      'Kinakailangan ang pag-restart ng server para magkabisa ang mga pagbabago.';

  @override
  String get adminPluginDetailRemovalPending =>
      'Aalisin ang plugin na ito pagkatapos mag-restart ang server.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'Ang plugin na ito ay hindi gumagana at maaaring hindi gumana nang tama.';

  @override
  String get adminPluginDetailNotSupported =>
      'Ang plugin na ito ay hindi sinusuportahan ng kasalukuyang bersyon ng server.';

  @override
  String get adminPluginDetailSuperseded =>
      'Ang plugin na ito ay pinalitan ng isang mas bagong bersyon.';

  @override
  String adminReposLoadFailed(String error) {
    return 'Nabigong i-load ang mga repository: $error';
  }

  @override
  String get adminReposRemoveTitle => 'Alisin ang Repository';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'Sigurado ka bang gusto mong alisin ang \"$name\"?';
  }

  @override
  String get adminReposRemove => 'Alisin';

  @override
  String adminReposSaveFailed(String error) {
    return 'Nabigong i-save ang mga repository: $error';
  }

  @override
  String get adminReposEmpty => 'Walang na-configure na mga repository';

  @override
  String get adminReposEmptySubtitle =>
      'Magdagdag ng repository upang mag-browse ng mga magagamit na plugin';

  @override
  String get adminReposUnnamed => '(walang pangalan)';

  @override
  String get adminReposEditTitle => 'I-edit ang Repository';

  @override
  String get adminReposAddTitle => 'Magdagdag ng Repository';

  @override
  String get adminReposUrl => 'URL ng imbakan';

  @override
  String get adminReposNameHint => 'hal. Jellyfin Stable';

  @override
  String get adminPluginSettingsInvalidUrl => 'Di-wastong URL';

  @override
  String get adminGeneralSettingsTitle => 'Mga Pangkalahatang Setting';

  @override
  String get adminGeneralMetadataLanguage => 'Ginustong wika ng metadata';

  @override
  String get adminGeneralMetadataLanguageHint => 'hal. en, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'Ginustong metadata na bansa';

  @override
  String get adminGeneralMetadataCountryHint => 'hal. US, DE, FR';

  @override
  String get adminGeneralLibraryScanConcurrency =>
      'Concurrency ng library scan';

  @override
  String get adminGeneralImageEncodingLimit =>
      'Limitasyon ng parallel image encoding';

  @override
  String get adminUnknownError => 'Hindi kilalang error';

  @override
  String get adminBrowse => 'Mag-browse';

  @override
  String get adminCloseBrowser => 'Isara ang browser';

  @override
  String get adminNetworkingTitle => 'Networking';

  @override
  String get adminNetworkingRestartWarning =>
      'Ang mga pagbabago sa mga setting ng networking ay maaaring mangailangan ng pag-restart ng server.';

  @override
  String get adminNetworkingEnableHttps => 'Paganahin ang HTTPS';

  @override
  String get adminNetworkingAddressHint => 'hal. 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'Mga kilalang proxy';

  @override
  String get adminNetworkingProxyHint => 'hal. 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'Whitelist';

  @override
  String get adminNetworkingBlacklist => 'Blacklist';

  @override
  String get adminNetworkingAddEntry => 'Magdagdag ng entry';

  @override
  String get adminBrandingTitle => 'Pagba-brand';

  @override
  String get adminBrandingLoginDisclaimer => 'Disclaimer sa pag-login';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'HTML na ipinapakita sa ibaba ng login form';

  @override
  String get adminBrandingCustomCss => 'Custom na CSS';

  @override
  String get adminBrandingCustomCssHint =>
      'Inilapat ang custom na CSS sa web interface';

  @override
  String get adminBrandingEnableSplash => 'Paganahin ang splash screen';

  @override
  String get adminBrandingSplashUpload => 'Mag-upload ng larawan';

  @override
  String get adminBrandingSplashUploaded => 'Na-update ang splashscreen';

  @override
  String get adminBrandingSplashUploadFailed =>
      'Nabigong i-upload ang splashscreen';

  @override
  String get adminBrandingSplashDeleted => 'Naalis ang splashscreen';

  @override
  String get adminBrandingNoSplash => 'Walang custom na splashscreen';

  @override
  String get adminPlaybackHwAccel => 'Pagpapabilis ng Hardware';

  @override
  String get adminPlaybackHwAccelLabel => 'Pagpapabilis ng hardware';

  @override
  String get adminPlaybackEnableHwEncoding =>
      'Paganahin ang pag-encode ng hardware';

  @override
  String get adminPlaybackQsvDevice => 'QSV device';

  @override
  String get adminPlaybackEnhancedNvdec =>
      'I-enable ang enhanced NVDEC decoder';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'Piliin ang system native hardware decoder';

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
  String get adminPlaybackAllowHevcEncoding => 'Payagan ang HEVC encoding';

  @override
  String get adminPlaybackAllowAv1Encoding => 'Payagan ang AV1 encoding';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'I-enable ang Intel low-power H.264 encoder';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'I-enable ang Intel low-power HEVC encoder';

  @override
  String get adminPlaybackToneMapping => 'Tone Mapping';

  @override
  String get adminPlaybackEnableTonemapping => 'I-enable ang tone mapping';

  @override
  String get adminPlaybackEnableVppTonemapping =>
      'I-enable ang VPP tone mapping';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'I-enable ang VideoToolbox tone mapping';

  @override
  String get adminPlaybackTonemappingAlgorithm => 'Algorithm ng tone mapping';

  @override
  String get adminPlaybackTonemappingMode => 'Mode ng tone mapping';

  @override
  String get adminPlaybackTonemappingRange => 'Range ng tone mapping';

  @override
  String get adminPlaybackTonemappingDesat => 'Desaturation ng tone mapping';

  @override
  String get adminPlaybackTonemappingPeak => 'Peak ng tone mapping';

  @override
  String get adminPlaybackTonemappingParam => 'Parameter ng tone mapping';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'Brightness ng VPP tone mapping';

  @override
  String get adminPlaybackVppTonemappingContrast =>
      'Contrast ng VPP tone mapping';

  @override
  String get adminPlaybackEncoderPreset => 'Encoder preset';

  @override
  String get adminPlaybackH264Crf => 'H.264 encoding CRF';

  @override
  String get adminPlaybackH265Crf => 'H.265 (HEVC) encoding CRF';

  @override
  String get adminPlaybackDeinterlaceMethod => 'Paraan ng deinterlace';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'Doblehin ang frame rate kapag nagde-deinterlace';

  @override
  String get adminPlaybackAudioSection => 'Audio';

  @override
  String get adminPlaybackEnableAudioVbr => 'I-enable ang audio VBR encoding';

  @override
  String get adminPlaybackDownmixBoost => 'Audio downmix boost';

  @override
  String get adminPlaybackDownmixAlgorithm => 'Stereo downmix algorithm';

  @override
  String get adminPlaybackMaxMuxingQueue => 'Max na laki ng muxing queue';

  @override
  String get adminPlaybackAutoOption => 'Auto';

  @override
  String get adminPlaybackEncoding => 'Encoding';

  @override
  String get adminPlaybackEncodingThreads => 'Pag-encode ng mga thread';

  @override
  String get adminPlaybackFallbackFont => 'Paganahin ang fallback na font';

  @override
  String get adminPlaybackFallbackFontPath => 'Fallback font path';

  @override
  String get adminPlaybackStreaming => 'Streaming';

  @override
  String get adminResumeVideo => 'Video';

  @override
  String get adminResumeAudiobooks => 'Mga Audiobook';

  @override
  String get adminStreamingBitrateLimit =>
      'Malayong limitasyon sa bitrate ng kliyente (Mbps)';

  @override
  String get adminStreamingBitrateLimitHint =>
      'Mag-iwan ng walang laman o 0 para sa walang limitasyon';

  @override
  String get adminTrickplayHwAccel => 'Paganahin ang hardware acceleration';

  @override
  String get adminTrickplayHwEncoding => 'Paganahin ang pag-encode ng hardware';

  @override
  String get adminTrickplayKeyFrameOnly =>
      'I-enable ang key frame only extraction';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle =>
      'Mas mabilis ngunit mas mababang katumpakan';

  @override
  String get adminTrickplayNonBlocking => 'Hindi Pagba-block';

  @override
  String get adminTrickplayBlocking => 'Hinaharang';

  @override
  String get adminTrickplayPriorityHigh => 'Mataas';

  @override
  String get adminTrickplayPriorityAboveNormal => 'Higit sa Normal';

  @override
  String get adminTrickplayPriorityNormal => 'Normal';

  @override
  String get adminTrickplayPriorityBelowNormal => 'Mas mababa sa Normal';

  @override
  String get adminTrickplayPriorityIdle => 'Idle';

  @override
  String get adminTrickplayImageSettings => 'Mga Setting ng Larawan';

  @override
  String get adminTrickplayInterval => 'Interval (ms)';

  @override
  String get adminTrickplayIntervalSubtitle =>
      'Gaano kadalas kumuha ng mga frame';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'Mga lapad ng pixel na pinaghihiwalay ng kuwit (hal. 320)';

  @override
  String get adminTrickplayQuality => 'Kalidad';

  @override
  String get adminTrickplayQScale => 'Sukat ng kalidad';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'Mas mababang halaga = mas mahusay na kalidad, mas malalaking file';

  @override
  String get adminTrickplayJpegQuality => 'kalidad ng JPEG';

  @override
  String get adminTrickplayProcessing => 'Pinoproseso';

  @override
  String get adminTasksEmpty => 'Walang nakitang nakaiskedyul na gawain';

  @override
  String get adminTasksNoFilterMatch =>
      'Walang mga gawain na tumutugma sa kasalukuyang filter';

  @override
  String get adminTaskCancelling => 'Kinakansela...';

  @override
  String get adminTaskRunning => 'Tumatakbo...';

  @override
  String get adminTaskNeverRun => 'Huwag tumakbo';

  @override
  String get adminTaskStop => 'Ihinto';

  @override
  String get adminRunningTasks => 'Mga Tumatakbong Task';

  @override
  String get adminTaskRun => 'Takbo';

  @override
  String get adminTaskDetailLastExecution => 'Huling Pagbitay';

  @override
  String get adminTaskDetailStarted => 'Nagsimula';

  @override
  String get adminTaskDetailEnded => 'Natapos na';

  @override
  String get adminTaskDetailDuration => 'Tagal';

  @override
  String get adminTaskDetailErrorLabel => 'Error:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'Araw-araw nang $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'Tuwing $day nang $time';
  }

  @override
  String get adminTaskTriggerStartup => 'Sa pagsisimula ng application';

  @override
  String get adminTaskTriggerTypeDaily => 'Araw-araw';

  @override
  String get adminTaskTriggerTypeWeekly => 'Linggu-linggo';

  @override
  String get adminTaskTriggerTypeInterval => 'Sa isang pagitan';

  @override
  String get adminTaskTriggerIntervalLabel => 'Pagitan';

  @override
  String get adminTaskTriggerEveryHour => 'Bawat oras';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count na oras',
      one: '1 oras',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'Oras';

  @override
  String get adminActivityJustNow => 'Ngayon lang';

  @override
  String get adminActivityLastHour => 'Huling oras';

  @override
  String get adminActivityToday => 'Ngayong araw';

  @override
  String get adminActivityYesterday => 'Kahapon';

  @override
  String get adminActivityOlder => 'Mas matanda';

  @override
  String adminActivityDaysAgo(int days) {
    return '${days}d ang nakalipas';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return '${hours}h ang nakalipas';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return '${minutes}m ang nakalipas';
  }

  @override
  String get adminActivityNow => 'ngayon';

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
      'I-configure ang pagbuo ng trickplay na larawan para sa mga thumbnail ng preview ng paghahanap.';

  @override
  String get adminNetworkingPublicHttpsPort => 'Pampublikong HTTPS port';

  @override
  String get adminNetworkingBaseUrl => 'Base URL';

  @override
  String get adminNetworkingBaseUrlHint => 'hal. /jellyfin';

  @override
  String get adminNetworkingPublicHttpPort => 'Public HTTP port';

  @override
  String get adminNetworkingRequireHttps => 'Mangailangan ng HTTPS';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'I-redirect ang lahat ng remote request sa HTTPS. Walang epekto kung walang valid na certificate ang server.';

  @override
  String get adminNetworkingCertPassword => 'Password ng certificate';

  @override
  String get adminNetworkingEnableIpv4 => 'I-enable ang IPv4';

  @override
  String get adminNetworkingEnableIpv6 => 'I-enable ang IPv6';

  @override
  String get adminNetworkingLocalSubnets => 'Mga LAN network';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'Remote IP filter';

  @override
  String get adminPlaybackVaapiDevice => 'VA-API device';

  @override
  String get adminPlaybackAutomatic => '0 = awtomatiko';

  @override
  String get adminPlaybackTranscodeTempPath => 'Transcoding temp path';

  @override
  String get adminPlaybackSegmentDeletion =>
      'Payagan ang pagtanggal ng segment';

  @override
  String get adminPlaybackSegmentKeep => 'Panatilihin ang segment (segundo)';

  @override
  String get adminPlaybackThrottleBuffering => 'Pag-buffer ng throttle';

  @override
  String get adminPlaybackThrottleDelay => 'Throttle delay (segundo)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'Payagan ang subtitle extraction on the fly';

  @override
  String get adminResumeMinPct => 'Minimum na porsyento ng resume';

  @override
  String get adminResumeMinPctSubtitle =>
      'Ang nilalaman ay dapat i-play na lampas sa porsyentong ito upang i-save ang pag-unlad';

  @override
  String get adminResumeMaxPct => 'Pinakamataas na porsyento ng resume';

  @override
  String get adminResumeMaxPctSubtitle =>
      'Ang nilalaman ay itinuturing na ganap na nilalaro pagkatapos ng porsyentong ito';

  @override
  String get adminResumeMinDuration => 'Minimum na tagal ng resume (segundo)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'Ang mga item na mas maikli kaysa dito ay hindi na maibabalik';

  @override
  String get adminTrickplayScanBehavior => 'Pag-uugali ng pag-scan';

  @override
  String get adminTrickplayProcessPriority => 'Priyoridad sa proseso';

  @override
  String get adminTrickplayTileWidth => 'Lapad ng tile';

  @override
  String get adminTrickplayTileHeight => 'Taas ng tile';

  @override
  String get adminTrickplayProcessThreads => 'Iproseso ang mga thread';

  @override
  String get adminTrickplayWidthResolutions => 'Mga resolusyon ng lapad';

  @override
  String get adminMetadataDefault => 'Default';

  @override
  String get adminMetadataContentTypeUpdated =>
      'Na-update ang uri ng nilalaman';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'Nabigong i-update ang content type: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold =>
      'Mabagal na threshold ng pagtugon (ms)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'I-enable ang mga babala sa mabagal na tugon';

  @override
  String get adminGeneralQuickConnect => 'I-enable ang Quick Connect';

  @override
  String get adminGeneralSectionServer => 'Server';

  @override
  String get adminGeneralSectionMetadata => 'Metadata';

  @override
  String get adminGeneralSectionPaths => 'Mga Path';

  @override
  String get adminGeneralSectionPerformance => 'Performance';

  @override
  String get adminGeneralCachePath => 'Cache path';

  @override
  String get adminGeneralMetadataPath => 'path ng metadata';

  @override
  String get adminGeneralServerName => 'Pangalan ng server';

  @override
  String get adminGeneralDisplayLanguage => 'Gustong wika ng display';

  @override
  String get adminSettingsLoadFailed => 'Nabigong i-load ang mga setting';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'Nabigong i-update ang mga mapping: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'Limitasyon sa oras: $duration';
  }

  @override
  String get folders => 'Mga folder';

  @override
  String get libraries => 'Mga library';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'Hindi pinagana ang SyncPlay';

  @override
  String get syncPlayDisabledMessage =>
      'Paganahin ang SyncPlay sa Mga Setting upang magamit ang naka-synchronize na pag-playback.';

  @override
  String get syncPlayServerUnsupportedTitle => 'Hindi suportado ang server';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'Ang SyncPlay ay nangangailangan ng isang Jellyfin server. Hindi ito sinusuportahan ng kasalukuyang server.';

  @override
  String get syncPlayGroupFallbackName => 'SyncPlay Pangkat';

  @override
  String get syncPlayGroupTooltip => 'SyncPlay pangkat';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# na kalahok',
      one: '# kalahok',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'Huwag pansinin ang paghihintay';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'Huwag hawakan ang grupo habang buffer ang device na ito';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'Magpatuloy nang lokal nang hindi naghihintay ng mabagal na miyembro';

  @override
  String get syncPlayRepeat => 'Ulitin';

  @override
  String get syncPlayRepeatSubtitle => 'Replay one item or the whole queue';

  @override
  String get syncPlayRepeatOne => 'Isa';

  @override
  String get syncPlayShuffleSubtitle => 'Play the queue in order or shuffled';

  @override
  String get syncPlayShuffleModeShuffled => 'Binasa';

  @override
  String get syncPlayShuffleModeSorted => 'Inayos';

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
  String get syncPlaySyncCurrentQueue =>
      'I-sync ang kasalukuyang queue ng playback';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'Palitan ang pila ng pangkat ng kung ano ang lokal na naglalaro';

  @override
  String get syncPlayLeaveGroup => 'Umalis sa grupo';

  @override
  String get syncPlayGroupQueue => 'Pila ng grupo';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'Item $index';
  }

  @override
  String get syncPlayPlayNow => 'Maglaro ngayon';

  @override
  String get syncPlayCreateNewGroup => 'Gumawa ng bagong grupo';

  @override
  String get syncPlayCreateGroupSubtitle =>
      'Watch together with everyone who joins';

  @override
  String get syncPlayGroupName => 'Pangalan ng grupo';

  @override
  String get syncPlayDefaultGroupName => 'Aking SyncPlay Group';

  @override
  String get syncPlayCreateGroup => 'Lumikha ng pangkat';

  @override
  String get syncPlayAvailableGroups => 'Magagamit na mga grupo';

  @override
  String syncPlayAvailableGroupsCount(int count) {
    return 'Available groups · $count';
  }

  @override
  String get syncPlayNoGroupsAvailable => 'Walang available na grupo';

  @override
  String get syncPlayNoGroupsAvailableHint =>
      'Groups other people create on this server will show up here.';

  @override
  String get syncPlayJoinGroupQuestion => 'Sumali sa SyncPlay group?';

  @override
  String get syncPlayJoinGroupWarning =>
      'Maaaring palitan ng pagsali sa isang pangkat ng SyncPlay ang iyong kasalukuyang pila sa pag-playback. Magpatuloy?';

  @override
  String get syncPlayJoinReplacesQueueNote =>
      'Joining a group may replace your current playback queue.';

  @override
  String get syncPlayJoin => 'Sumali';

  @override
  String get syncPlayStateIdle => 'Idle';

  @override
  String get syncPlayStateWaiting => 'Naghihintay';

  @override
  String get syncPlayStatePaused => 'Naka-pause';

  @override
  String get syncPlayStatePlaying => 'Naglalaro';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return 'Sumali si $userName sa SyncPlay group';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return 'Umalis si $userName sa SyncPlay group';
  }

  @override
  String get syncPlayAccessDeniedTitle =>
      'Tinanggihan ang pag-access sa SyncPlay';

  @override
  String get syncPlayAccessDeniedMessage =>
      'Wala kang access sa isa o higit pang mga item sa pangkat ng SyncPlay na ito. Hilingin sa may-ari ng grupo na i-verify ang mga pahintulot sa library o pumili ng ibang queue.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'Nagsi-sync ng playback sa $groupName';
  }

  @override
  String get voiceSearchUnavailable =>
      'Hindi available ang paghahanap gamit ang boses.';

  @override
  String get dolbyVisionDirectPlayFailedTitle =>
      'Nabigo ang Dolby Vision Direct Play';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'Nabigong magsimula ang direktang pag-play para sa Dolby Vision stream na ito. Subukang muli gamit ang transcode ng server?';

  @override
  String get retryWithTranscode => 'Subukang muli gamit ang transcode';

  @override
  String get dolbyVisionNotSupportedTitle =>
      'Hindi Sinusuportahan ang Dolby Vision';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'Hindi ma-decode ng device na ito nang direkta ang nilalaman ng Dolby Vision. Gumamit ng HDR10 fallback o humiling ng server transcoding.';

  @override
  String get rememberMyChoice => 'Tandaan ang aking pinili';

  @override
  String get playHdr10Fallback => 'Maglaro ng HDR10 fallback';

  @override
  String get requestTranscode => 'Humiling ng transcode';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# na row ang natuklasan',
      one: '# row ang natuklasan',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Tingnan Lahat';

  @override
  String get noItems => 'Walang item';

  @override
  String get switchUser => 'Lumipat ng User';

  @override
  String get remoteControl => 'Remote Control';

  @override
  String get mediaBarLoading => 'Nilo-load ang media bar...';

  @override
  String get mediaBarError => 'Nabigong mag-load ang media bar';

  @override
  String get offlineServerUnavailable =>
      'Nakakonekta sa internet, ngunit hindi available ang kasalukuyang server.';

  @override
  String get offlineNoInternet =>
      'Offline ka. Tanging na-download na nilalaman ang available.';

  @override
  String get offlineFileNotAvailable => 'Hindi available ang file';

  @override
  String get offlineSwitchServer => 'Lumipat ng Server';

  @override
  String get offlineSavedMedia => 'Naka-save na Media';

  @override
  String get offlineBannerTitle => 'Offline ka';

  @override
  String get offlineBannerSubtitle => 'Ipinapakita ang iyong mga download';

  @override
  String get serverUnreachableBannerTitle => 'Hindi maabot ang iyong server';

  @override
  String get serverUnreachableBannerSubtitle =>
      'Nagpe-play mula sa mga download hanggang sa bumalik ito';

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
    return 'Nabigo ang kontrol ng cast: $error';
  }

  @override
  String castKindControls(String kind) {
    return 'Mga Kontrol ng $kind';
  }

  @override
  String get castDeviceVolume => 'Dami ng Device';

  @override
  String get castVolumeUnavailable => 'Hindi magagamit';

  @override
  String castStopKind(String kind) {
    return 'Ihinto ang $kind';
  }

  @override
  String get audioLabel => 'Audio';

  @override
  String get subtitlesLabel => 'Mga subtitle';

  @override
  String get pinConfirmTitle => 'Kumpirmahin ang PIN';

  @override
  String get pinSetTitle => 'Itakda ang PIN';

  @override
  String get pinEnterTitle => 'Ilagay ang PIN';

  @override
  String get pinReenterToConfirm =>
      'Ipasok muli ang iyong PIN upang kumpirmahin';

  @override
  String pinEnterNDigit(int length) {
    return 'Maglagay ng $length-digit na PIN';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'Ilagay ang iyong $length-digit na PIN';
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
  String get pinIncorrect => 'Maling PIN';

  @override
  String pinTryAgainIn(String wait) {
    return 'Too many attempts. Try again in $wait.';
  }

  @override
  String get pinMismatch => 'Hindi tugma ang mga PIN';

  @override
  String get pinForgot => 'Nakalimutan ang PIN?';

  @override
  String get pinClear => 'I-clear';

  @override
  String get pinBackspace => 'Backspace';

  @override
  String get quickConnectAuthorized =>
      'Pinahintulutan ang kahilingan sa Quick Connect.';

  @override
  String get quickConnectInvalidOrExpired =>
      'Ang Quick Connect code ay hindi wasto o nag-expire.';

  @override
  String get quickConnectNotSupported =>
      'Ang Quick Connect ay hindi suportado sa server na ito.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Nabigong pahintulutan ang Quick Connect code.';

  @override
  String get quickConnectDisabled =>
      'Naka-disable ang Quick Connect sa server na ito.';

  @override
  String get quickConnectForbidden =>
      'Hindi maaaring pahintulutan ng iyong account ang kahilingan sa Quick Connect na ito.';

  @override
  String get quickConnectNotFound =>
      'Hindi nahanap ang Quick Connect code. Subukan ang isang bagong code.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Nabigo ang Quick Connect: $message';
  }

  @override
  String get quickConnectEnterCode => 'Ipasok ang code';

  @override
  String get quickConnectAuthorize => 'Pahintulutan';

  @override
  String remoteCommandFailed(String error) {
    return 'Nabigo ang command: $error';
  }

  @override
  String get remoteControlTitle => 'Remote Control';

  @override
  String get remoteFailedToLoadSessions => 'Nabigong i-load ang mga session';

  @override
  String get remoteNoSessions => 'Walang nakokontrol na mga session';

  @override
  String get remoteStartPlayback => 'Simulan ang pag-playback sa ibang device';

  @override
  String get unknownUser => 'Hindi kilala';

  @override
  String get unknownItem => 'Hindi kilala';

  @override
  String get remoteNothingPlaying => 'Walang naglalaro sa session na ito';

  @override
  String get castingStarted => 'Nagsimula ang pag-cast sa napiling device';

  @override
  String castingFailed(String error) {
    return 'Nabigong simulan ang casting: $error';
  }

  @override
  String get noRemoteDevices => 'Walang available na remote playback device.';

  @override
  String get noRemoteDevicesIos =>
      'Walang available na remote playback device.\n\nSa iOS, maaaring hindi available ang mga target ng AirPlay sa simulator.';

  @override
  String get trackActionPlayNext => 'I-play Susunod';

  @override
  String get trackActionViewDetails => 'Tingnan ang mga Detalye';

  @override
  String get trackActionAddToQueue => 'Idagdag sa Queue';

  @override
  String get trackActionAddToPlaylist => 'Idagdag sa Playlist';

  @override
  String get trackActionCancelDownload => 'Kanselahin ang Pag-download';

  @override
  String get trackActionDeleteFromPlaylist => 'Tanggalin sa Playlist';

  @override
  String get trackActionMoveUp => 'Ilipat Pataas';

  @override
  String get trackActionMoveDown => 'Ilipat Pababa';

  @override
  String get trackActionRemoveFromFavorites => 'Alisin sa Mga Paborito';

  @override
  String get trackActionAddToFavorites => 'Idagdag sa Mga Paborito';

  @override
  String get trackActionGoToAlbum => 'Pumunta sa Album';

  @override
  String get trackActionGoToArtist => 'Pumunta sa Artist';

  @override
  String trackActionDownloading(String name) {
    return 'Nagda-download ng $name...';
  }

  @override
  String get trackActionDeletedFile => 'Tinanggal ang na-download na file';

  @override
  String get trackActionDeleteFileFailed =>
      'Hindi matanggal ang na-download na file';

  @override
  String get shuffleBy => 'Balasahin Ni';

  @override
  String get shuffleLibrary => 'Library';

  @override
  String get shuffleGenre => 'Genre';

  @override
  String get posterDisplayTitle => 'Pagpapakita';

  @override
  String get posterImageType => 'Uri ng Larawan';

  @override
  String get imageTypePoster => 'Poster';

  @override
  String get imageTypeThumbnail => 'Thumbnail';

  @override
  String get imageTypeBanner => 'Banner';

  @override
  String get playlistAddFailed => 'Nabigong idagdag sa playlist';

  @override
  String get playlistCreateFailed => 'Nabigong gumawa ng playlist';

  @override
  String get playlistNew => 'Bagong Playlist';

  @override
  String get playlistCreate => 'Lumikha';

  @override
  String get playlistCreateNew => 'Gumawa ng Bagong Playlist';

  @override
  String get playlistNoneFound => 'Walang nakitang mga playlist';

  @override
  String get addToPlaylist => 'Idagdag sa Playlist';

  @override
  String get removeFromPlaylist => 'Remove from Playlist';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return 'Remove $item from $playlist?';
  }

  @override
  String get removeFromPlaylistFailed => 'Failed to remove from playlist';

  @override
  String get lyricsNotAvailable => 'Walang available na lyrics';

  @override
  String get upNext => 'Susunod';

  @override
  String get playNext => 'I-play Susunod';

  @override
  String get stillWatchingContent =>
      'Na-pause ang pag-playback. Nanonood ka pa ba?';

  @override
  String get stillWatchingStop => 'Ihinto';

  @override
  String get stillWatchingContinue => 'Magpatuloy';

  @override
  String skipSegment(String segment) {
    return 'Laktawan ang $segment';
  }

  @override
  String get liveTv => 'Live na TV';

  @override
  String get continueWatchingAndNextUp => 'Magpatuloy sa Panonood at Susunod';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'Nagda-download ng $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return 'Nagda-download ng $fileName';
  }

  @override
  String get nextEpisode => 'Susunod na Episode';

  @override
  String get moreFromThisSeason => 'Higit Pa Mula sa Season na Ito';

  @override
  String get playerTooltipPlaybackSpeed => 'Bilis ng playback';

  @override
  String get playerTooltipCastControls => 'Mga kontrol sa cast';

  @override
  String get playerTooltipPlaybackQuality => 'Bitrate';

  @override
  String get playerTooltipEnterFullscreen => 'Ipasok ang fullscreen';

  @override
  String get playerTooltipExitFullscreen => 'Lumabas sa fullscreen';

  @override
  String get playerTooltipFloatOnTop => 'Lutang sa itaas';

  @override
  String get playerTooltipExitFloatOnTop =>
      'Huwag paganahin ang float sa itaas';

  @override
  String get playerTooltipPictureInPicture => 'Picture-in-picture';

  @override
  String get playerTooltipExitPictureInPicture => 'Exit picture-in-picture';

  @override
  String get playerPlayingInPictureInPicture => 'Playing in picture-in-picture';

  @override
  String get playerTooltipLockLandscape => 'I-lock ang landscape';

  @override
  String get playerTooltipUnlockOrientation => 'Payagan ang pag-ikot';

  @override
  String get playerTooltipPrevious => 'Nakaraan';

  @override
  String get playerTooltipSeekBack => 'Balikan';

  @override
  String get playerTooltipSeekForward => 'Humanap ng pasulong';

  @override
  String get playerTooltipMinimize => 'Minimize player';

  @override
  String get miniPlayerOpenPlayer => 'Open player';

  @override
  String get contextMenuMarkWatched => 'Markahan bilang Napanood';

  @override
  String get contextMenuMarkUnwatched => 'Markahan bilang Hindi Napanood';

  @override
  String get contextMenuAddToFavorites => 'Idagdag sa Mga Paborito';

  @override
  String get contextMenuRemoveFromFavorites => 'Alisin sa Mga Paborito';

  @override
  String get contextMenuGoToSeason => 'Go to Season';

  @override
  String get contextMenuGoToSeries => 'Pumunta sa Serye';

  @override
  String get contextMenuHideFromContinueWatching =>
      'Itago mula sa Continue Watching';

  @override
  String get contextMenuHideFromNextUp => 'Itago mula sa Next Up';

  @override
  String get contextMenuAddToCollection => 'Idagdag sa Collection';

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
      'I-access ang panel ng pangangasiwa ng server';

  @override
  String get settingsDynamicContent => 'Dynamic na Nilalaman';

  @override
  String get settingsDynamicContentSubtitle =>
      'Media Bar at mga visual na overlay';

  @override
  String get settingsAboutSubtitle =>
      'Bersyon ng app, legal na impormasyon, at mga kredito';

  @override
  String get settingsSortServersBy => 'Pagbukud-bukurin ang mga Server Ayon sa';

  @override
  String get settingsLastUsed => 'Huling Ginamit';

  @override
  String get settingsAlphabetical => 'Alpabetiko';

  @override
  String get settingsAllowSelfSignedCerts =>
      'Payagan ang mga self-signed na certificate';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'Pagkatiwalaan ang mga server na gumagamit ng self-signed o private-CA na TLS certificate. I-enable lang para sa mga server na kontrolado mo. Ide-disable nito ang certificate validation para sa lahat ng koneksyon.';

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
  String get settingsTwentyFourHourClock => '24-Oras na Orasan';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Gumamit ng 24 na oras na pag-format ng oras saanman ipinapakita ang orasan';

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
      'Ipakita ang shuffle button sa navigation bar';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'Ipakita ang pindutan ng genre sa navigation bar';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'Ipakita ang pindutan ng mga paborito sa navigation bar';

  @override
  String get settingsShowLiveTvButtonInNavigation =>
      'Show the Live TV button in the navigation bar when the server has a Live TV library';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'Ipakita ang pindutan ng mga aklatan sa navigation bar';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'Ipakita ang Seerr button sa navigation bar';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'Palaging ipakita ang mga text label sa itaas na navigation bar';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'I-toggle ang visibility ng home page sa bawat library. I-restart ang Moonfin para magkabisa ang mga pagbabago.';

  @override
  String get settingsMediaBarAndLocalPreviews => 'Media Bar at Local Previews';

  @override
  String get settingsVisualOverlays => 'Mga Visual na Overlay';

  @override
  String get settingsSeasonalSurprise => 'Pana-panahong Sorpresa';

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
  String get emulatorCoreDownloading => 'Nagda-download';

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
  String get settingsHigh => 'Mataas';

  @override
  String get settingsLow => 'Mababa';

  @override
  String get settingsCustomPath => 'Custom na Path';

  @override
  String get settingsEnterDownloadFolderPath =>
      'Ipasok ang landas ng pag-download ng folder';

  @override
  String get settingsConcurrentDownloads => 'Mga Kasabay na Pag-download';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'Pinakamataas na bilang ng mga item na ida-download nang sabay-sabay.';

  @override
  String get settingsAppInfo => 'IMPORMASYON NG APP';

  @override
  String get settingsReportAnIssue => 'Mag-ulat ng Isyu';

  @override
  String get settingsReportAnIssueSubtitle =>
      'Buksan ang tracker ng isyu sa GitHub';

  @override
  String get settingsJoinDiscord => 'Sumali sa Discord';

  @override
  String get settingsJoinDiscordSubtitle => 'Makipag-chat sa komunidad';

  @override
  String get settingsJoinTheDiscord => 'Sumali sa Discord';

  @override
  String get settingsSupportMoonfin => 'Suportahan ang Moonfin';

  @override
  String get settingsSupportMoonfinSubtitle =>
      'Mag-donate ng kape sa developer';

  @override
  String get settingsLegal => 'LEGAL';

  @override
  String get settingsLicenses => 'Mga lisensya';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'Open-source na mga paunawa sa lisensya';

  @override
  String get settingsPrivacyPolicy => 'Patakaran sa Privacy';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Paano pinangangasiwaan ng Moonfin ang iyong data';

  @override
  String get settingsCheckForUpdates => 'Tingnan ang Mga Update';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'Tingnan ang pinakabagong release ng Moonfin';

  @override
  String get settingsBoth => 'pareho';

  @override
  String get settingsShuffleContentTypeFilter =>
      'Balasahin ang Filter ng Uri ng Nilalaman';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'Mga pagpipilian sa audio track, pagproseso, at passthrough';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'Automated playback at sequencing';

  @override
  String get settingsSyncplaySubtitle =>
      'Logic ng pag-synchronize para sa mga session ng grupo';

  @override
  String get settingsSkipIntrosAndOutros => 'Laktawan ang Intro at Outros?';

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
  String get settingsNone => 'Wala';

  @override
  String get settingsSkipButtonAutoHide => 'Auto Hide Skip Button';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Automatically dismiss the skip intro and outro button after a few seconds.';

  @override
  String get settingsPromptUser => 'Itanong sa User';

  @override
  String get settingsSkip => 'Laktawan';

  @override
  String get settingsDoNothing => 'Walang Gawin';

  @override
  String get settingsMaxBitrateDescription =>
      'Takpan ang streaming bitrate. Ang nilalaman sa itaas ng threshold na ito ay ita-transcode upang magkasya.';

  @override
  String get settingsMaxResolutionDescription =>
      'Limitahan ang maximum na resolution na hihilingin ng player. Ita-transcode pababa ang content na mas mataas ang resolution.';

  @override
  String get settingsPlayerZoomDescription =>
      'Paano dapat i-scale ang video upang magkasya sa screen.';

  @override
  String get settingsPlaybackEngineAndroidTv => 'Playback Engine (Android TV)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Piliin ang default na playback engine sa mga Android TV device. Nalalapat ang mga pagbabago sa susunod na session ng pag-playback.';

  @override
  String get settingsPlaybackEngineMedia3Recommended =>
      'Media3 (inirerekomenda)';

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
      'Gawi para sa mga pamagat ng Dolby Vision sa mga device na walang Dolby Vision decoding.';

  @override
  String get settingsAskEachTime => 'Magtanong sa bawat oras';

  @override
  String get settingsPreferHdr10Fallback => 'Mas gusto ang HDR10 fallback';

  @override
  String get settingsPreferServerTranscode =>
      'Mas gusto ang transcode ng server';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision Profile 7 Direct Play';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Kinokontrol kung ang Dolby Vision profile 7 na mga stream ng enhancement-layer ay dapat magdirekta ng pag-play.';

  @override
  String get settingsAutoAftkrtEnabled => 'Auto';

  @override
  String get settingsEnabledOnThisDevice => 'Naka-enable';

  @override
  String get settingsDisabledPreferTranscode => 'Naka-off';

  @override
  String get settingsResumeRewindDescription =>
      'Kapag ipinagpatuloy ang pag-playback (mula sa Magpatuloy sa Panonood o isang pahina ng item sa media), ilang segundo ang dapat i-rewound?';

  @override
  String get settingsUnpauseRewindDescription =>
      'Kapag ipinagpatuloy ang pag-playback pagkatapos pindutin ang pindutan ng pause, ilang segundo ang dapat i-rewound?';

  @override
  String get settingsSkipBackLengthDescription =>
      'Ilang segundo upang tumalon pabalik pagkatapos pindutin ang rewind button.';

  @override
  String get settingsOneSecond => '1 segundo';

  @override
  String get settingsThreeSeconds => '3 segundo';

  @override
  String get settingsFortyFiveSeconds => '45 segundo';

  @override
  String get settingsSixtySeconds => '60 segundo';

  @override
  String get settingsSkipForwardLengthDescription =>
      'Ilang segundo upang tumalon pasulong pagkatapos pindutin ang pindutan ng fast forward.';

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
      'Bitstream AC3 sa panlabas na decoder';

  @override
  String get settingsCinemaMode => 'Cinema Mode';

  @override
  String get settingsCinemaModeSubtitle =>
      'Maglaro ng mga trailer/preroll bago ang isang pangunahing tampok';

  @override
  String get settingsCinemaModeEpisodes => 'Cinema Mode for episodes';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Also play prerolls before TV episodes';

  @override
  String get settingsNextUpDisplayDescription =>
      'Extended ay nagpapakita ng isang buong card na may episode artwork at paglalarawan. Minimal ay nagpapakita ng isang compact countdown overlay. Ang hindi pinagana ay ganap na nagtatago ng prompt.';

  @override
  String get settingsShort => 'Maikli';

  @override
  String get settingsLong => 'Mahaba';

  @override
  String get settingsVeryLong => 'Napakahaba';

  @override
  String get settingsVideoStartDelay => 'Pagkaantala ng Pagsisimula ng Video';

  @override
  String settingsMillisecondsValue(int value) {
    return '$value ms';
  }

  @override
  String get settingsLiveTvDirect => 'Live na TV Direct';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'Paganahin ang direktang pag-play para sa Live TV';

  @override
  String get settingsOpenGroups => 'Buksan ang Mga Grupo';

  @override
  String get settingsOpenGroupsSubtitle =>
      'Lumikha, sumali, o pamahalaan ang mga pangkat ng SyncPlay';

  @override
  String get settingsSyncplayEnabled => 'Naka-enable ang SyncPlay';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'Paganahin ang mga feature sa panonood ng grupo';

  @override
  String get settingsSyncplayButton => 'Pindutan ng SyncPlay';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'Ipakita ang SyncPlay button sa navigation bar';

  @override
  String get settingsSyncplayAdvancedCorrection => 'Advanced na Pagwawasto';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'I-enable ang fine-grained sync logic';

  @override
  String get settingsSyncplaySyncCorrection => 'Pagwawasto ng Sync';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'Awtomatikong isaayos ang pag-playback upang manatiling naka-sync';

  @override
  String get settingsSyncplaySpeedToSync => 'Bilis sa Pag-sync';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'Gamitin ang pagsasaayos ng bilis ng pag-playback upang mag-sync';

  @override
  String get settingsSyncplaySkipToSync => 'Lumaktaw sa Sync';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'Gamitin ang paghahanap upang mag-sync';

  @override
  String get settingsSyncplayMinimumSpeedDelay =>
      'Minimum na Bilis ng Pagkaantala';

  @override
  String get settingsSyncplayMaximumSpeedDelay =>
      'Pinakamataas na Bilis ng Pagkaantala';

  @override
  String get settingsSyncplaySpeedDuration => 'Bilis ng Tagal';

  @override
  String get settingsSyncplayMinimumSkipDelay =>
      'Pinakamababang Pagkaantala sa Paglaktaw';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay Dagdag na Offset';

  @override
  String get onNow => 'Sa Ngayon';

  @override
  String get collections => 'Mga koleksyon';

  @override
  String get lastPlayed => 'Huling Naglaro';

  @override
  String libraryNameWithServer(String libraryName, String serverName) {
    return '$libraryName ($serverName)';
  }

  @override
  String latestLibraryName(String libraryName) {
    return 'Latest $libraryName';
  }

  @override
  String recentlyReleasedLibraryName(String libraryName) {
    return 'Kamakailang Inilabas na $libraryName';
  }

  @override
  String get autoplayNextEpisode =>
      'Awtomatikong I-play ang Susunod na Episode';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'Awtomatikong i-play ang susunod na episode kapag available.';

  @override
  String get skipSilenceTitle => 'Laktawan ang katahimikan';

  @override
  String get skipSilenceSubtitle =>
      'Awtomatikong laktawan ang mga tahimik na audio segment kapag sinusuportahan ng stream.';

  @override
  String get allowExternalAudioEffectsTitle =>
      'Payagan ang mga external na audio effect';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'Payagan ang mga equalizer at effects app (hal. Wavelet) na kumabit sa mga Media3 playback session.';

  @override
  String get disableTunnelingTitle => 'I-disable ang tunneling';

  @override
  String get disableTunnelingSubtitle =>
      'Piliting non-tunneled ang playback. Kapaki-pakinabang sa mga device na may audio/video discontinuity sa tunneling.';

  @override
  String get enableTunnelingTitle => 'I-enable ang tunneling';

  @override
  String get enableTunnelingSubtitle =>
      'Advanced. Idinadaan ang audio at video sa isang coupled na hardware path. Naka-off bilang default dahil nagdudulot ito ng audio/video dropout sa ilang device.';

  @override
  String get mapDolbyVisionP7Title =>
      'I-map ang Dolby Vision profile 7 sa HEVC';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'I-play ang mga Dolby Vision profile 7 stream bilang HDR10-compatible na HEVC sa mga non-DV device.';

  @override
  String get stripDolbyVisionHdr10PlusTitle =>
      'Play Dolby Vision with HDR10+ as HDR10+';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'Drop the Dolby Vision layer from videos that also have HDR10+. Turn this on if those videos play with sound but a black screen.';

  @override
  String get subtitlesUseEmbeddedStyles =>
      'Gamitin ang mga embedded na estilo ng subtitle';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'Ilapat ang mga kulay, font, at posisyon na naka-embed sa subtitle track. I-disable para gamitin ang iyong mga kagustuhan sa estilo ng caption.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'Gamitin ang mga embedded na laki ng font ng subtitle';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'Ilapat ang mga font-size hint na naka-embed sa subtitle track. I-disable para gamitin ang laki ng subtitle mula sa iyong mga kagustuhan sa estilo.';

  @override
  String get showMediaDetailsOnLibraryPage =>
      'Ipakita ang Mga Detalye ng Media';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'Ipakita ang mga detalye ng napiling item sa itaas ng mga Library page.';

  @override
  String get libraryCardTitles => 'Titles Under Posters';

  @override
  String get libraryCardTitlesDescription =>
      'Show each item\'s title and details below its artwork in library grids.';

  @override
  String get useDetailedSubHeadings =>
      'Gamitin ang Mga Detalyadong Sub-Heading';

  @override
  String get useDetailedSubHeadingsDescription =>
      'Ipakita ang detalyado o minimal na subrow sa mga Library page.';

  @override
  String get savedThemesDeleteDialogTitle =>
      'Tanggalin ang naka-save na theme?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'Alisin ang \"$themeName\" mula sa cache ng device na ito?';
  }

  @override
  String get themeStore => 'Theme Store';

  @override
  String get themeStoreSubtitle =>
      'Mag-browse at mag-save ng mga community theme';

  @override
  String get themeStoreDescription =>
      'Mag-save ng theme para magamit ito tulad ng iyong ibang naka-save na theme.';

  @override
  String get themeStoreEmpty => 'Walang available na theme sa ngayon.';

  @override
  String get themeStoreLoadFailed =>
      'Hindi ma-load ang Theme Store. Suriin ang iyong koneksyon at subukan muli.';

  @override
  String get themeStoreSave => 'I-save';

  @override
  String get themeStoreSaveAndApply => 'I-save at ilapat';

  @override
  String get themeStoreSaved => 'Na-save';

  @override
  String get themeStoreInvalidMessage => 'Hindi ma-load ang theme na ito.';

  @override
  String get themeStoreNetworkErrorMessage =>
      'Couldn\'t download this theme. Check your connection and try again.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return 'Na-save ang \"$themeName\".';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return 'Tinanggal ang \"$themeName\" mula sa device na ito.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return 'Hindi matanggal ang \"$themeName\".';
  }

  @override
  String get savedThemesTitle => 'Mga naka-save na theme';

  @override
  String get savedThemesEmpty =>
      'Walang nakitang naka-save na theme para sa server na ito.';

  @override
  String get savedThemesListDescription =>
      'Themes from your server and the ones you saved from the Theme Store. Only Theme Store themes can be deleted here.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • Kasalukuyang aktibo';
  }

  @override
  String get savedThemesDeleteTooltip => 'Tanggalin ang naka-save na theme';

  @override
  String get savedThemesManageSubtitle =>
      'Pamahalaan ang mga na-download na plugin theme sa device na ito';

  @override
  String get themePreview => 'Preview';

  @override
  String get themePreviewKeep => 'Panatilihin';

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
      'Buksan ang Moonfin Theme Editor sa iyong browser';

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
  String get homeRowsSection => 'Mga Home Row';

  @override
  String get rowsType => 'Rows Type';

  @override
  String get rowsTypeDescription =>
      'Pinapanatili ng Classic ang per-row na uri ng larawan at info overlay. Gumagamit ang Modern ng mga portrait-to-backdrop na row.';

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
  String get homeRowOptions => 'Mga Opsyon';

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
  String get displayFavoritesRows => 'Ipakita ang Mga Favorites Row';

  @override
  String get displayFavoritesRowsSubtitle =>
      'Ipakita ang Mga Paboritong Pelikula, Serye, at iba pang paboritong row sa Mga Home Section.';

  @override
  String get favoritesRowSorting => 'Pag-sort ng Favorites Row';

  @override
  String get favoritesRowSortingDescription =>
      'I-sort ang mga Favorites row ayon sa petsang idinagdag, petsa ng paglabas, alpabetiko, at higit pa.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Sort Favorites rows in ascending or descending order.';

  @override
  String get displayCollectionsRows => 'Ipakita ang Mga Collections Row';

  @override
  String get displayCollectionsRowsSubtitle =>
      'Ipakita ang mga Collections row sa Mga Home Section.';

  @override
  String get collectionsRowSorting => 'Pag-sort ng Collections Row';

  @override
  String get collectionsRowSortingDescription =>
      'I-sort ang mga Collections row ayon sa petsang idinagdag, petsa ng paglabas, alpabetiko, at higit pa.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Sort Collections rows in ascending or descending order.';

  @override
  String get collectionsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayGenresRows => 'Ipakita ang Mga Genres Row';

  @override
  String get displayGenresRowsSubtitle =>
      'Ipakita ang mga Genres row sa Mga Home Section.';

  @override
  String get genresRowSorting => 'Pag-sort ng Genres Row';

  @override
  String get genresRowSortingDescription =>
      'I-sort ang mga Genres row ayon sa petsang idinagdag, petsa ng paglabas, alpabetiko, at higit pa.';

  @override
  String get genresRowSortOrderDescription =>
      'Sort Genres rows in ascending or descending order.';

  @override
  String get genresRowItems => 'Mga Item ng Genres Row';

  @override
  String get genresRowItemsDescription =>
      'Ipakita ang Mga Pelikula, Serye, o pareho sa mga Genres row.';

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
  String get selectAllStudios => 'Piliin ang Lahat';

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
  String get filtersHeader => 'Mga filter';

  @override
  String get showHeader => 'Show';

  @override
  String get displayPlaylistsRows => 'Ipakita ang Mga Playlist Row';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'Ipakita ang mga Playlist row sa Mga Home Section.';

  @override
  String get playlistsRowSorting => 'Pag-sort ng Playlist Row';

  @override
  String get playlistsRowSortingDescription =>
      'I-sort ang mga Playlist row ayon sa petsang idinagdag, petsa ng paglabas, alpabetiko, at higit pa.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Sort Playlist rows in ascending or descending order.';

  @override
  String get playlistsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayAudioRows => 'Ipakita ang Mga Audio Row';

  @override
  String get displayAudioRowsSubtitle =>
      'Ipakita ang mga Audio row sa Mga Home Section.';

  @override
  String get audioRowsSorting => 'Pag-sort ng Audio Row';

  @override
  String get audioRowsSortingDescription =>
      'I-sort ang mga Audio row ayon sa petsang idinagdag, petsa ng paglabas, alpabetiko, at higit pa.';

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
  String get externalRowSortName => 'Pangalan';

  @override
  String get externalRowSortReleaseDate => 'Petsa ng Paglabas';

  @override
  String get externalRowSortRating => 'Rating';

  @override
  String get externalRowSortPopularity => 'Popularity';

  @override
  String get externalRowSortShuffle => 'I-shuffle';

  @override
  String get audioPlaylists => 'Mga Audio Playlist';

  @override
  String get appearance => 'Hitsura';

  @override
  String get layout => 'Layout';

  @override
  String get theme => 'Theme';

  @override
  String get keyboard => 'Keyboard';

  @override
  String get navButtons => 'Mga Button';

  @override
  String get rendering => 'Rendering';

  @override
  String get mpvConfiguration => 'MPV configuration';

  @override
  String get cardSize => 'Card Size';

  @override
  String get externalPlayerApp => 'External player app';

  @override
  String get externalPlayerAppDescription =>
      'Magtakda ng external player para i-enable ang long-press play na opsyon';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'Ipakita ang app chooser kapag nagsimula ang playback.';

  @override
  String get loadingInstalledPlayers =>
      'Nilo-load ang mga naka-install na player...';

  @override
  String get connection => 'Koneksyon';

  @override
  String get locallyDecodedCodecs => 'Locally Decoded Codecs';

  @override
  String get transcodeTargetCodecs => 'Transcode Target Codecs';

  @override
  String get passthrough => 'Passthrough';

  @override
  String get supportedOnThisDevice => 'Suportado sa device na ito';

  @override
  String get notSupportedOnThisDevice => 'Hindi Suportado sa device na ito';

  @override
  String get mediaPlayerBehavior => 'Kilos ng Media Player';

  @override
  String get playbackEnhancements => 'Mga Pagpapahusay sa Playback';

  @override
  String get alwaysOn => 'Palaging naka-on.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'Palitan ang Skip Outro ng Next Up Display';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'Ipakita ang Next Up overlay sa halip na ang Skip Outro button.';

  @override
  String get playerRouting => 'Player Routing';

  @override
  String get preferSoftwareDecoders => 'Piliin ang mga software decoder';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'Gamitin ang FFmpeg (audio) at libgav1 (AV1) bago ang mga hardware decoder. I-disable kung nasisira ang HDMI audio passthrough.';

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
  String get useExternalPlayer => 'Use external player';

  @override
  String get useExternalPlayerSubtitle =>
      'Buksan ang video playback sa iyong napiling external app sa Android TV.';

  @override
  String get externalPlayerLiveTvOnly => 'Live TV Only';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'Use the external player for Live TV and keep everything else in the built-in player.';

  @override
  String get automaticQueuing => 'Automatic Queuing';

  @override
  String get preferSdhSubtitles => 'Piliin ang mga SDH subtitle';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Unahin ang mga SDH/CC subtitle track kapag awtomatikong pumipili.';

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
      'Gamitin ang page na ito para i-diagnose ang mga isyu sa connectivity ng browser (CORS, mixed content, at mga discovery setting).';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'Natukoy na Mixed-Content Failure';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'Natukoy na CORS/Preflight Failure';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Nakakita ang Moonfin ng HTTPS page na sumusubok tumawag sa isang HTTP server URL. Bina-block ng mga browser ang request na ito bago ito umabot sa iyong server.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Nakakita ang Moonfin ng browser-level na request failure na karaniwang sanhi ng kulang na CORS o preflight header sa media server.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'Target na URL: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'Detalye: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext =>
      'Kasalukuyang Runtime Context';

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
  String get webDiagnosticsDefaultServerUrl => 'Default na Server URL';

  @override
  String get webDiagnosticsDiscoveryProxyUrl => 'Discovery Proxy URL';

  @override
  String get notConfigured => 'hindi naka-configure';

  @override
  String get webDiagnosticsMixedContent => 'Mixed Content';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'Nilo-load ang page na ito sa HTTPS, ngunit isa o higit pang naka-configure na URL ang HTTP. Bina-block ng mga browser ang mga HTTPS page sa pagtawag sa mga HTTP API.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'Ayos: ihatid ang iyong media server o proxy endpoint sa pamamagitan ng HTTPS, o i-load ang Moonfin sa HTTP sa mga pinagkakatiwalaang lokal na network lamang.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'Walang malinaw na mixed-content na configuration na natukoy mula sa kasalukuyang mga runtime setting.';

  @override
  String get webDiagnosticsCorsChecklist => 'CORS Checklist';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Payagan ang browser origin sa Access-Control-Allow-Origin.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Isama ang Authorization, X-Emby-Authorization, at X-Emby-Token sa Access-Control-Allow-Headers.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• Ilantad ang Content-Range at Accept-Ranges para sa streaming at seek behavior.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• Magbalik ng 204 sa mga OPTIONS preflight request.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'Halimbawang Header Snippet (nginx-style)';

  @override
  String get note => 'Tandaan';

  @override
  String get webDiagnosticsNonWebNote =>
      'Ang diagnostics route na ito ay para sa mga web build. Kung nakikita mo ito sa ibang platform, maaaring hindi nalalapat ang mga pagsusuring ito.';

  @override
  String get backToServerSelect => 'Bumalik sa Pagpili ng Server';

  @override
  String get signOutAllUsers => 'I-sign Out ang Lahat ng User';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'Permanenteng tinanggihan ang pahintulot sa mikropono. I-enable ito sa mga system setting.';

  @override
  String get voiceSearchPermissionRequired =>
      'Kailangan ang pahintulot sa mikropono para sa voice search.';

  @override
  String get voiceSearchNoMatch => 'Hindi ko naintindihan iyon. Subukan muli.';

  @override
  String get voiceSearchNoSpeechDetected => 'Walang natukoy na pananalita.';

  @override
  String get voiceSearchMicrophoneError => 'Error sa mikropono.';

  @override
  String get voiceSearchNeedsInternet =>
      'Kailangan ng internet ang voice search.';

  @override
  String get voiceSearchServiceBusy => 'Abala ang voice service. Subukan muli.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'Permanenteng tinanggihan ang pahintulot sa mikropono.';

  @override
  String get microphonePermissionDenied =>
      'Tinanggihan ang pahintulot sa mikropono.';

  @override
  String get speechRecognitionUnavailable =>
      'Hindi available ang speech recognition sa device na ito.';

  @override
  String get openIosRoutePicker => 'Buksan ang iOS route picker';

  @override
  String get airPlayRoutePickerUnavailable =>
      'Hindi available ang AirPlay route picker sa device na ito.';

  @override
  String get videos => 'Mga Video';

  @override
  String get programs => 'Mga Programa';

  @override
  String get songs => 'Mga Kanta';

  @override
  String get photoAlbums => 'Mga Photo Album';

  @override
  String get photos => 'Mga Larawan';

  @override
  String get people => 'Mga Tao';

  @override
  String get recentlyReleasedEpisodes => 'Kamakailang Inilabas na Mga Episode';

  @override
  String get watchAgain => 'Panoorin Muli';

  @override
  String get guestAppearances => 'Mga Guest Appearance';

  @override
  String get appearancesSeerr => 'Mga Appearance (Seerr)';

  @override
  String get crewContributionsSeerr => 'Mga Kontribusyon ng Crew (Seerr)';

  @override
  String get personWebsite => 'Official website';

  @override
  String get watchWithGroup => 'Manood kasama ang grupo';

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
  String get watchPartyType => 'Uri';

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
  String get openInBrowser => 'Buksan sa Browser';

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
    return '+$count higit pa';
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
  String get achievementsDailyQuests => 'Araw-araw';

  @override
  String get achievementsWeeklyQuests => 'Linggu-linggo';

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
  String get achievementsAppearance => 'Hitsura';

  @override
  String get achievementsAppearanceSubtitle =>
      'The avatar and title on your profile';

  @override
  String get achievementsAvatars => 'Avatars';

  @override
  String get achievementsTitles => 'Mga title';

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
  String get achievementsStatsWatched => 'Napanood na';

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
  String get achievementsStatUsers => 'Mga gumagamit';

  @override
  String get achievementsStatBadgesUnlocked => 'Badges unlocked';

  @override
  String get achievementsStatScoreEarned => 'Score earned';

  @override
  String get achievementsStatCommonBadge => 'Most common badge';

  @override
  String get achievementsActivity => 'Aktibidad';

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
  String get friendsDecline => 'Tanggihan';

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
  String get chatGroupName => 'Pangalan ng grupo';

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
  String get chatLeave => 'Umalis sa grupo';

  @override
  String get chatLeaveBody =>
      'Leave this group? Someone will have to add you back to rejoin.';

  @override
  String get chatCreate => 'Lumikha ng pangkat';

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
      'Hindi available ang embedded browser sa platform na ito.';

  @override
  String get adminRestartServerConfirmation =>
      'Sigurado ka bang gusto mong i-restart ang server?';

  @override
  String get adminShutdownServerConfirmation =>
      'Sigurado ka bang gusto mong i-shut down ang server? Kakailanganin mong i-restart ito nang manu-mano.';

  @override
  String get internal => 'Internal';

  @override
  String get idle => 'Idle';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'Walang nakitang user';

  @override
  String get adminNoUsersMatchSearch =>
      'Walang user na tumutugma sa iyong paghahanap';

  @override
  String get adminNoDevicesFound => 'Walang nakitang device';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'Walang device na tumutugma sa kasalukuyang mga filter';

  @override
  String get remoteAccess => 'Remote Access';

  @override
  String get localOnly => 'Lokal Lamang';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'Nabigong i-load ang media analytics';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'Pinagsamang analytics sa lahat ng media library.';

  @override
  String get analyticsTopArtists => 'Nangungunang Mga Artist';

  @override
  String get analyticsTopAuthors => 'Nangungunang Mga May-akda';

  @override
  String get analyticsTopContributors => 'Nangungunang Mga Kontribyutor';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count na Library',
      one: '1 Library',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'Wala pang available na indexed media total para sa piniling ito.';

  @override
  String get analyticsLibraryDetails => 'Mga Detalye ng Library';

  @override
  String get analyticsLibraryBreakdown => 'Breakdown ng Library';

  @override
  String get analyticsNoLibrariesAvailable => 'Walang available na library.';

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
  String get adminServerAdministrationTitle => 'Administrasyon ng Server';

  @override
  String get adminServerPathData => 'Data';

  @override
  String get adminServerPathImageCache => 'Image Cache';

  @override
  String get adminServerPathCache => 'Cache';

  @override
  String get adminServerPathLogs => 'Mga Log';

  @override
  String get adminServerPathMetadata => 'Metadata';

  @override
  String get adminServerPathTranscode => 'Transcode';

  @override
  String get adminServerPathWeb => 'Web';

  @override
  String get adminNoServerPathsReturned =>
      'Walang server path na ibinalik ng server na ito.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% ang nagamit';
  }

  @override
  String get userActivity => 'Aktibidad ng User';

  @override
  String get systemEvents => 'Mga Kaganapan sa System';

  @override
  String get needsAttention => 'Kailangan ng Atensyon';

  @override
  String get homeVideos => 'Mga Home Video';

  @override
  String get mixedContent => 'Mixed Content';

  @override
  String get homeVideosAndPhotos => 'Mga Home Video at Larawan';

  @override
  String get mixedMoviesAndShows => 'Halong Mga Pelikula at Palabas';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'Walang nakitang recording';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return 'Walang nakitang image page sa loob ng .$extension archive.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'Nabigo ang embedded renderer ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'Nabigo ang EPUB renderer ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'Nawawalang lokal na file para sa reader: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return 'HTTP $status habang binubuksan ang data ng aklat mula sa $uri';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'Walang available na nababasang book endpoint';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'Hindi suportadong format ng comic archive: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'Hindi available ang CBR extraction plugin sa platform na ito.';

  @override
  String get failedToExtractCbrArchive =>
      'Nabigong i-extract ang .cbr archive.';

  @override
  String get cb7ExtractionUnavailable =>
      'Hindi available ang CB7 extraction sa platform na ito.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'Hindi available ang CB7 extraction plugin sa platform na ito.';

  @override
  String get autoHdrSwitching => 'Auto HDR Switching';

  @override
  String get autoHdrSwitchingDescription =>
      'Awtomatikong i-enable ang HDR para sa HDR video playback at ibalik ang display mode pag-labas.';

  @override
  String get whenFullscreen => 'Kapag fullscreen';

  @override
  String get changeArtwork => 'Palitan ang Artwork';

  @override
  String get missing => 'Nawawala';

  @override
  String get clearAllArtworkButton => 'I-clear ang lahat ng artwork?';

  @override
  String get clearAllArtworkWarning =>
      'Sigurado ka bang gusto mong i-clear ang lahat ng na-download na artwork?';

  @override
  String get confirmClear => 'Kumpirmahin ang Pag-clear';

  @override
  String confirmClearMessage(String itemType) {
    return 'Sigurado ka bang gusto mong i-clear ang $itemType na ito?';
  }

  @override
  String get uploadButton => 'I-upload?';

  @override
  String get resolutionLabel => 'Resolution: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'Ipakita lang ang artwork sa wika ng interface';

  @override
  String get confirmClearAll => 'Kumpirmahin ang Pag-clear ng Lahat';

  @override
  String get imageUploadSuccess => 'Matagumpay na na-upload ang larawan!';

  @override
  String imageUploadFailed(String error) {
    return 'Nabigong i-upload ang larawan: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'Nabigong itakda ang larawan: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'Nabigong tanggalin ang larawan: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'Nabigong i-clear ang lahat ng artwork: $error';
  }

  @override
  String get yes => 'Oo';

  @override
  String get posterCategory => 'Poster';

  @override
  String get backdropsCategory => 'Mga Backdrop';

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
  String get resolutionAll => 'Lahat';

  @override
  String get resolutionHigh => 'High (1080p+)';

  @override
  String get resolutionMedium => 'Medium (720p)';

  @override
  String get resolutionLow => 'Low (<720p)';

  @override
  String get sources => 'Mga Source';

  @override
  String get audiobookChapters => 'Mga Kabanata';

  @override
  String get audiobookBookmarks => 'Mga Bookmark';

  @override
  String get audiobookNotes => 'Mga Tala';

  @override
  String get audiobookQueue => 'Queue';

  @override
  String get audiobookTimeline => 'Timeline';

  @override
  String get audiobookTimelineEmpty => 'Walang laman ang timeline';

  @override
  String get audiobookFocusedTimeline => 'Focused Timeline';

  @override
  String get audiobookFullTimeline => 'Full Timeline';

  @override
  String get audiobookExportBookmarks => 'I-export ang Mga Bookmark';

  @override
  String get audiobookExportNotes => 'I-export ang Mga Tala';

  @override
  String get audiobookExportAll => 'I-export Lahat';

  @override
  String audiobookExportSuccess(String path) {
    return 'Na-export sa $path';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'Nabigo ang pag-export: $error';
  }

  @override
  String get audiobookLyrics => 'Lyrics';

  @override
  String get audiobookAddBookmark => 'Magdagdag ng bookmark';

  @override
  String get audiobookAddNote => 'Magdagdag ng tala';

  @override
  String get audiobookEditNote => 'I-edit ang tala';

  @override
  String get audiobookNoteHint => 'Magsulat ng tala para sa sandaling ito';

  @override
  String get audiobookSleepTimer => 'Sleep timer';

  @override
  String get audiobookSleepOff => 'Naka-off';

  @override
  String get audiobookSleepEndOfChapter => 'Katapusan ng kabanata';

  @override
  String get audiobookSleepCustom => 'Custom';

  @override
  String audiobookSleepRemaining(String remaining) {
    return '$remaining na natitira';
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
  String get audiobookPlaybackSpeed => 'Bilis ng playback';

  @override
  String get audiobookRemainingTime => 'Natitira';

  @override
  String get audiobookElapsedTime => 'Lumipas';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return 'Paatras ${seconds}s';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return 'Pasulong ${seconds}s';
  }

  @override
  String get audiobookPreviousChapter => 'Nakaraang kabanata';

  @override
  String get audiobookNextChapter => 'Susunod na kabanata';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'Kabanata $current ng $total';
  }

  @override
  String get audiobookNoChapters => 'Walang kabanata';

  @override
  String get audiobookNoBookmarks => 'Wala pang bookmark';

  @override
  String get audiobookNoNotes => 'Wala pang tala';

  @override
  String audiobookBookmarkAdded(String position) {
    return 'Naidagdag ang bookmark sa $position';
  }

  @override
  String get audiobookSpeedReset => 'I-reset sa 1.0x';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'I-save';

  @override
  String get audiobookCancel => 'Kanselahin';

  @override
  String get audiobookDelete => 'I-delete';

  @override
  String get subtitlePreferencesDescription =>
      'Baguhin ang mga subtitle mode, default na wika, hitsura, at mga rendering na opsyon.';

  @override
  String get subtitleRendering => 'Subtitle Rendering';

  @override
  String get displayOptions => 'Mga Opsyon sa Display';

  @override
  String get releaseDateAscending => 'Petsa ng Paglabas (Pataas)';

  @override
  String get releaseDateDescending => 'Petsa ng Paglabas (Pababa)';

  @override
  String get groupContributions => 'Pagsama-samahin ang Mga Kontribusyon';

  @override
  String get groupMultipleRoles => 'Pagsama-samahin ang maraming role';

  @override
  String get libraryWriteAccessWarningTitle => 'Babala sa Library Write Access';

  @override
  String get libraryWriteAccessHowToFix => 'Paano ito ayusin:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. Magbigay ng write permission sa Jellyfin service user (hal. jellyfin o Docker PUID/PGID) para sa mga media library folder mo sa server.\n\n2. O, pumunta sa iyong Jellyfin Dashboard -> Libraries, i-edit ang library na ito, at i-disable ang \'Save artwork into media folders\' para i-store ang artwork sa internal database ng Jellyfin.';

  @override
  String get dismiss => 'I-dismiss';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'Ang iyong \"$libraryName\" library ay naka-configure na mag-save ng artwork diretso sa mga media folder (naka-enable ang \'Save artwork into media folders\'). Ngunit, sinubukan ng Jellyfin ang write access at walang pahintulot na magsulat ng mga file sa directory na ito:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Mukhang nabigo ang Jellyfin na i-update ang artwork. Ang iyong library ay naka-configure na mag-save ng artwork diretso sa mga media folder (naka-enable ang \'Save artwork into media folders\'). Karaniwang nangyayari ang error na ito kapag walang pahintulot ang Jellyfin server process na magsulat ng mga file sa iyong mga media directory.';

  @override
  String get replay => 'I-replay';

  @override
  String get fileInformation => 'Impormasyon ng File';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'Laki: $size  •  Format: $format';
  }

  @override
  String dateCreatedFormat(Object date) {
    return 'Date Added: $date';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'Ipakita Lahat ($count) na Audio Track';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'Ipakita Lahat ($count) na Subtitle Track';
  }

  @override
  String get checkingDirectPlay => 'Sinusuri ang kakayahan sa Direct Play...';

  @override
  String get directPlayCapabilityLabel => 'Kakayahan sa Direct Play: ';

  @override
  String get forced => 'Forced';

  @override
  String get transcodeContainerNotSupported =>
      'Hindi suportado ng player ang container format.';

  @override
  String get transcodeVideoCodecNotSupported =>
      'Hindi suportado ang video codec.';

  @override
  String get transcodeAudioCodecNotSupported =>
      'Hindi suportado ang audio codec.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'Hindi suportado ang format ng subtitle (nangangailangan ng burning).';

  @override
  String get transcodeAudioProfileNotSupported =>
      'Hindi suportado ang audio profile.';

  @override
  String get transcodeVideoProfileNotSupported =>
      'Hindi suportado ang video profile.';

  @override
  String get transcodeVideoLevelNotSupported =>
      'Hindi suportado ang video level.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'Hindi suportado ng device na ito ang video resolution.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'Hindi suportado ang video bit depth.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'Hindi suportado ang video framerate.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'Lumalampas ang bitrate ng file sa streaming limit ng player.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'Lumalampas ang video bitrate sa streaming limit.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'Lumalampas ang audio bitrate sa streaming limit.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'Hindi suportado ang bilang ng mga audio channel.';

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
  String get sortAlphabetical => 'Alpabetiko';

  @override
  String get sortReleaseAscending => 'Pagkakasunod ng Paglabas (Pataas)';

  @override
  String get sortReleaseDescending => 'Pagkakasunod ng Paglabas (Pababa)';

  @override
  String get sortCustomDragDrop => 'Custom (Drag-and-Drop)';

  @override
  String sortCurrent(String option) {
    return 'Sort: $option';
  }

  @override
  String get playlistSortOptions => 'Mga Opsyon sa Pag-sort ng Playlist';

  @override
  String playlistSortPill(String sort) {
    return 'Sort: $sort';
  }

  @override
  String playlistFilterPill(String filter) {
    return 'Filter: $filter';
  }

  @override
  String get resetSort => 'I-reset ang Pag-sort';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'Panoorin Muli ang S$season:E$episode';
  }

  @override
  String get rewatchPlaylist => 'Panoorin Muli ang Playlist';

  @override
  String get noSubtitlesFound => 'Walang nakitang subtitle.';

  @override
  String get adminControls => 'Mga Admin Control';

  @override
  String get impellerRendering => 'Rendering engine (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Ang Impeller ay ang modernong GPU renderer ng Flutter para sa mas maayos na animation at mas kaunting stutter. Sa ilang TV box at mas lumang GPU, maaari itong magdulot ng glitch o itim na video; i-off ito kung nakikita mo ang mga iyon. Pinipili ng Automatic ang pinakamahusay na default para sa iyong device. I-restart ang Moonfin para ilapat.';

  @override
  String get impellerAuto => 'Automatic';

  @override
  String get impellerOn => 'Naka-on';

  @override
  String get impellerOff => 'Naka-off';

  @override
  String get impellerRestartTitle => 'Kailangan ng restart';

  @override
  String get impellerRestartMessage =>
      'Kailangang mag-restart ang Moonfin para baguhin ang rendering engine. Isara ang app ngayon, pagkatapos ay buksang muli ito para ilapat.';

  @override
  String get impellerCloseNow => 'Isara ang app ngayon';

  @override
  String get adminRefreshLibrary => 'I-refresh ang Library';

  @override
  String get adminRefreshAllLibraries => 'I-refresh ang Lahat ng Library';

  @override
  String get adminRepoSortDateOldest => 'Petsang Idinagdag (Pinakaluma Muna)';

  @override
  String get adminRepoSortDateNewest => 'Petsang Idinagdag (Pinakabago Muna)';

  @override
  String get adminRepoSortNameAsc => 'Alpabetiko (A hanggang Z)';

  @override
  String get adminRepoSortNameDesc => 'Alpabetiko (Z hanggang A)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'Nilo-load ang Server Analytics... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'Itugma sa source';

  @override
  String get imdbTop250Movies => 'IMDb Top 250 na Pelikula';

  @override
  String get imdbTop250TvShows => 'IMDb Top 250 na TV Show';

  @override
  String get imdbMostPopularMovies => 'IMDb Pinakasikat na Mga Pelikula';

  @override
  String get imdbMostPopularTvShows => 'IMDb Pinakasikat na Mga TV Show';

  @override
  String get imdbLowestRatedMovies =>
      'IMDb Pinakamababang Rating na Mga Pelikula';

  @override
  String get imdbTopEnglishMovies =>
      'IMDb Pinakamataas na Rating na Mga Pelikulang Ingles';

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
  String get playlistTypeBook => 'Aklat';

  @override
  String get playlistTypePhoto => 'Photo';

  @override
  String get playlistTypeMixed => 'Mixed';

  @override
  String get videoPlaylistsSection => 'Video Playlists';

  @override
  String get musicVideoPlaylistsSection => 'Music Video Playlists';

  @override
  String get audioPlaylistsSection => 'Mga Audio Playlist';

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
  String get filterTrailers => 'Mga trailer';

  @override
  String get filterExtras => 'Mga Extra';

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
  String get seerrOriginalLanguage => 'Orihinal na Wika';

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
  String get autoDownloadKeepAll => 'Lahat';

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
  String get autoDownloadDeleteNever => 'Hindi kailanman';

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
  String get downloadNotificationRunning => 'Nagda-download';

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
  String get animationSpeedMedium => 'Katamtaman';

  @override
  String get animationSpeedFast => 'Fast';

  @override
  String get animationSpeedOff => 'Naka-off';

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
  String get integrations => 'Mga pagsasama';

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
  String get playlistSortReleaseDate => 'Petsa ng Paglabas';

  @override
  String get playlistSortCriticRating => 'Critic Rating';

  @override
  String get playlistSortRuntime => 'Runtime';

  @override
  String get playlistSortLastPlayed => 'Huling Naglaro';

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
  String get detailsBackdropFit => 'Angkop';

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
  String get recordPromptNow => 'Ngayon';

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
  String get siloApproveSignInApprove => 'Aprubahan';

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
  String get calendarSettingsView => 'Tingnan';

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
  String get calendarSettingsSpecials => 'Mga espesyal';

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
  String get calendarSettingsColorByType => 'Uri';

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
  String get calendarSettingsActions => 'Mga aksyon';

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
  String get afterHoursPlay => 'I-play';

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
  String get afterHoursStart => 'Simula';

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
  String get sharedKeep => 'Panatilihin';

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
  String get originalTitleModeOff => 'Naka-off';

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
  String get readerThemeOriginal => 'Orihinal';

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
  String get readerFontBook => 'Aklat';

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
