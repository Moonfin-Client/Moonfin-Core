// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Albanian (`sq`).
class AppLocalizationsSq extends AppLocalizations {
  AppLocalizationsSq([String locale = 'sq']) : super(locale);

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
  String get animeMarkerPending => 'Në pritje';

  @override
  String get animeMarkerRecap => 'Recap';

  @override
  String get interfaceLanguage => 'Gjuha e ndërfaqes';

  @override
  String get systemLanguageDefault => 'Parazgjedhja e sistemit';

  @override
  String get signIn => 'Hyni';

  @override
  String get signingIn => 'Signing in...';

  @override
  String get empty => 'Bosh';

  @override
  String connectingToServer(String serverName) {
    return 'Po lidhet me $serverName';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'Fjalëkalimi';

  @override
  String get username => 'Emri i përdoruesit';

  @override
  String get email => 'Email';

  @override
  String get quickConnectInstruction =>
      'Fusni këtë kod në pultin e uebit të serverit tuaj:';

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
  String get waitingForAuthorization => 'Në pritje të autorizimit...';

  @override
  String get back => 'Prapa';

  @override
  String get serverUnavailable => 'Serveri është i padisponueshëm';

  @override
  String get loginFailed => 'Identifikimi dështoi';

  @override
  String get loginForbidden =>
      'This account can\'t sign in right now. It may be outside its allowed hours, locked or disabled. Try again later or ask an administrator.';

  @override
  String quickConnectUnavailable(String detail) {
    return 'QuickConnect nuk ofrohet: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'QuickConnect nuk ofrohet ($status): $detail';
  }

  @override
  String get whosWatching => 'Kush po shikon?';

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
  String get accountActive => 'Aktiv';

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
  String get avatarPickerPeople => 'Personat';

  @override
  String get avatarPickerAnimals => 'Animals';

  @override
  String get avatarPickerUse => 'Use this avatar';

  @override
  String get avatarPickerUpdated => 'Profile picture updated';

  @override
  String get avatarPickerUploadPhoto => 'Upload a photo';

  @override
  String get avatarPickerNow => 'Tani';

  @override
  String get avatarPickerNew => 'New';

  @override
  String get avatarPickerYourPicture => 'Your picture now';

  @override
  String get avatarPickerKeepCurrent => 'Keep your current picture';

  @override
  String get addUser => 'Shto përdorues';

  @override
  String get selectServer => 'Zgjidhni Server';

  @override
  String appVersionFooter(String version) {
    return 'Moonfin versioni $version';
  }

  @override
  String get savedServers => 'Serverët e ruajtur';

  @override
  String get discoveredServers => 'Serverët e zbuluar';

  @override
  String get noneFound => 'Nuk u gjet asnjë';

  @override
  String get unableToConnectToServer => 'Nuk mund të lidhet me serverin';

  @override
  String get addServer => 'Shto Server';

  @override
  String get embyConnect => 'Emby Lidhu';

  @override
  String get removeServer => 'Hiq serverin';

  @override
  String removeServerConfirmation(String serverName) {
    return 'Të hiqet \"$serverName\" nga serverët tuaj?';
  }

  @override
  String get cancel => 'Anulo';

  @override
  String get remove => 'Hiq';

  @override
  String get connectToServer => 'Lidhu me serverin';

  @override
  String get serverAddress => 'Adresa e serverit';

  @override
  String get serverAddressHint => 'https://your-server.example.com';

  @override
  String get connect => 'Lidheni';

  @override
  String get secureStorageUnavailable =>
      'Hapësira ruajtëse e sigurt e padisponueshme';

  @override
  String get secureStorageUnavailableMessage =>
      'Moonfin nuk mund të hynte në çelësin e sistemit tuaj. Identifikimi mund të vazhdojë, por ruajtja e sigurt e shenjave mund të mos jetë e disponueshme derisa tastiera të shkyçet.';

  @override
  String get ok => 'OK';

  @override
  String get settingsAppearanceTheme => 'Tema e aplikacionit';

  @override
  String get detailScreenStyle => 'Stili i ekranit të detajeve';

  @override
  String get detailScreenStyleSubtitle =>
      'Klasik është paraqitja origjinale e centruar e Moonfin. Moderne është një paraqitje kinematike përshtatëse.';

  @override
  String detailScreenStyleTreeDescription(String themeName) {
    return 'Used for music, books and playlists while $themeName\'s layout is on';
  }

  @override
  String get detailScreenStyleMoonfin => 'Klasik';

  @override
  String get detailScreenStyleModern => 'Moderne';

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
  String get spotlightCollectionsCard => 'Koleksionet';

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
  String get detailScreenStylePremiere => 'Premiera';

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
  String get expandedTabs => 'Skedat e zgjeruara';

  @override
  String get expandedTabsSubtitle =>
      'Shfaq automatikisht përmbajtjen e skedës gjatë shfletimit të skedave. Çaktivizoje për të hapur dhe mbyllur secilën skedë manualisht.';

  @override
  String get showTechnicalDetails => 'Të shfaqen detajet teknike?';

  @override
  String get showTechnicalDetailsSubtitle =>
      'Shfaq kodekun, rezolucionin dhe informacionin e transmetimit në përmbledhjen e banerit';

  @override
  String get detailShowFullDate => 'Show Full Date';

  @override
  String get detailShowFullDateSubtitle =>
      'Show the full release or air date instead of only the year on details pages';

  @override
  String get recommendationSystem => 'Sistemi i rekomandimeve';

  @override
  String get recommendationSystemSubtitle =>
      'Përdor algoritmin e bibliotekës lokale Moonfin Recommends ose Metrikat e Ngjashmërisë online të TMDb. Shënim: rekomandimet online kërkojnë integrimin me Seerr.';

  @override
  String get recommendationSystemMoonfin => 'Moonfin Recommends';

  @override
  String get recommendationSystemJellyfin => 'Server Recommends';

  @override
  String get recommendationSystemTmdb => 'Ngjashmëria TMDb';

  @override
  String get recommendationSystemHybrid => 'Hybrid';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'Të zbatohet kufiri i klasifikimit prindëror?';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'Kufizo sugjerimet e Moonfin Recommends sipas klasifikimit prindëror të medias së synuar';

  @override
  String get interfaceStyle => 'Stili i ndërfaqes';

  @override
  String get interfaceStyleSubtitle =>
      'Automatik përshtatet me pajisjen tuaj. Zgjidh Apple ose Material për të imponuar një pamje.';

  @override
  String get appIcon => 'App Icon';

  @override
  String get appIconClassic => 'Klasik';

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
  String get interfaceStyleAutomatic => 'Automatik';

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
  String get interfaceLayoutAutomatic => 'Automatik';

  @override
  String get interfaceLayoutTv => 'TV';

  @override
  String get interfaceLayoutDesktop => 'Desktop';

  @override
  String get interfaceLayoutPhone => 'Phone';

  @override
  String get glassQuality => 'Cilësia e xhamit';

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
      'Auto zgjedh efektin më të mirë të xhamit për këtë pajisje. I plotë imponon turbullim real; I reduktuar përdor një xham të lehtë që kursen energjinë e GPU-së.';

  @override
  String get glassQualityAuto => 'Auto';

  @override
  String get glassQualityFull => 'I plotë';

  @override
  String get glassQualityReduced => 'I reduktuar';

  @override
  String get performanceMode => 'Performanca';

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
      'Kalo midis Moonfin dhe Neon Pulse pa e rifilluar aplikacionin';

  @override
  String get customThemeTitle => 'Temë e personalizuar';

  @override
  String get customThemeSubtitle =>
      'Temat e personalizuara ndryshojnë elementet vizuale në të gjithë Moonfin. Zgjidh një nga këto opsione që t\'i përshtatet stilit tuaj.';

  @override
  String get keyboardStyle => 'Keyboard Style';

  @override
  String get keyboardStyleDescription =>
      'Native uses your TV\'s own keyboard. Classic is the original Moonfin keyboard. Glass is a frosted panel with larger keys. Docked fills the bottom of the screen and shows what you type above the keys.';

  @override
  String get keyboardStyleNative => 'Native';

  @override
  String get keyboardStyleClassic => 'Klasik';

  @override
  String get keyboardStyleGlass => 'Xham';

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
      'Pamja aktuale Moonfin që të gjithë e keni dashuruar';

  @override
  String get themeNeonPulse => 'Pulsi neoni';

  @override
  String get themeNeonPulseSubtitle =>
      'Stilim Synthwave me shkëlqim magenta, tekst cian dhe kontrast më të fortë kromi';

  @override
  String get themeGlass => 'Xham';

  @override
  String get themeGlassSubtitle =>
      'Stilim me xham të lëngshëm, sfond me gradient lëvizës, sipërfaqe të ngrira dhe theks blu Apple';

  @override
  String get theme8BitHero => 'Heroi 8-bit';

  @override
  String get theme8BitHeroSubtitle =>
      'Stilim retro me pixel-art, paletë të trashë, korniza blloqesh, hije të forta dhe font pikselësh';

  @override
  String get embyConnectSignInSubtitle => 'Hyni me llogarinë tuaj Emby Connect';

  @override
  String get emailOrUsername => 'Email ose Emri i Përdoruesit';

  @override
  String get selectAServer => 'Zgjidhni një Server';

  @override
  String get tryAgain => 'Provo sërish';

  @override
  String get noLinkedServers =>
      'Asnjë server i lidhur me këtë llogari Emby Connect';

  @override
  String get invalidEmbyConnectCredentials =>
      'Kredencialet e pavlefshme Emby Connect';

  @override
  String get invalidEmbyConnectLogin =>
      'Emri i përdoruesit ose fjalëkalimi i Emby Connect është i pavlefshëm';

  @override
  String get embyConnectExchangeNotSupported =>
      'Serveri nuk e mbështet shkëmbimin Emby Connect';

  @override
  String get embyConnectNetworkError =>
      'Gabim rrjeti gjatë kontaktit me Emby Connect ose serverin e zgjedhur';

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
  String get loadingLinkedServers => 'Po ngarkon serverët e lidhur...';

  @override
  String get connectingToServerEllipsis => 'Po lidhet me serverin...';

  @override
  String get noReachableAddress => 'Nuk është dhënë asnjë adresë e arritshme';

  @override
  String get invalidServerExchangeResponse =>
      'Përgjigje e pavlefshme nga pika përfundimtare e shkëmbimit të serverit';

  @override
  String unableToConnectTo(String target) {
    return 'Nuk mund të lidhet me $target';
  }

  @override
  String get exitApp => 'Dilni nga Moonfin?';

  @override
  String get exitAppConfirmation => 'Je i sigurt që dëshiron të dalësh?';

  @override
  String get exit => 'Dilni';

  @override
  String get gameMenu => 'Menyja';

  @override
  String get gamePaused => 'Në pauzë';

  @override
  String get gameSaveState => 'Ruaj gjendjen';

  @override
  String get games => 'Lojëra';

  @override
  String get gameLoadState => 'Ngarko gjendjen';

  @override
  String get gameFastForward => 'Përshpejto';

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
  String get gameEmulatorSettings => 'Cilësimet e emulatorit';

  @override
  String get gameNoCoreOptions =>
      'Kjo bërthamë nuk ka opsione të rregullueshme.';

  @override
  String get gameHoldToOpenMenu => 'Mbaj shtypur për të hapur menynë';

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
      'Luajtja e lojërave nuk mbështetet ende në këtë pajisje.';

  @override
  String get noHomeRowsLoaded =>
      'Asnjë rresht i shtëpisë nuk mund të ngarkohej';

  @override
  String get noHomeRowsHint =>
      'Provoni të rifreskoni ose zvogëloni seksionet aktive të shtëpisë.';

  @override
  String get retryHomeRows => 'Provo sërish rreshtat e bazës';

  @override
  String get guide => 'Udhëzues';

  @override
  String get recordings => 'Regjistrimet';

  @override
  String get schedule => 'Orari';

  @override
  String get series => 'Serialet';

  @override
  String get noItemsFound => 'Nuk u gjet asnjë artikull';

  @override
  String get home => 'Kreu';

  @override
  String get browseAll => 'Shfleto të gjitha';

  @override
  String get genres => 'Zhanret';

  @override
  String get collectionPlaceholder =>
      'Artikujt e koleksionit do të shfaqen këtu';

  @override
  String get browseByLetter => 'Shfletoni sipas Letër';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'Shfletimi alfabetik do të shfaqet këtu';

  @override
  String get suggestions => 'Sugjerime';

  @override
  String get suggestionsPlaceholder =>
      'Artikujt e sugjeruar do të shfaqen këtu';

  @override
  String get failedToLoadLibraries => 'Ngarkimi i bibliotekave dështoi';

  @override
  String get noLibrariesFound => 'Nuk u gjetën biblioteka';

  @override
  String get library => 'Biblioteka';

  @override
  String get displaySettings => 'Cilësimet e ekranit';

  @override
  String get allGenres => 'Të gjitha zhanret';

  @override
  String get noGenresFound => 'Nuk u gjetën zhanre';

  @override
  String failedToLoadFolderError(String error) {
    return 'Ngarkimi i dosjes dështoi: $error';
  }

  @override
  String get thisFolderIsEmpty => 'Kjo dosje është bosh';

  @override
  String itemCountLabel(int count) {
    return '$count artikuj';
  }

  @override
  String get failedToLoadFavorites => 'Ngarkimi i të preferuarave dështoi';

  @override
  String get retry => 'Provo sërish';

  @override
  String get noFavoritesYet => 'Ende nuk ka të preferuar';

  @override
  String get favorites => 'Të preferuarat';

  @override
  String totalCountItems(int count) {
    return '$count Artikuj';
  }

  @override
  String get continuing => 'Duke vazhduar';

  @override
  String get ended => 'Përfundoi';

  @override
  String get seriesStatusUnreleased => 'Unreleased';

  @override
  String get sortAndFilter => 'Rendit & Filtro';

  @override
  String get type => 'Lloji';

  @override
  String get sortBy => 'Rendit sipas';

  @override
  String get display => 'Ekrani';

  @override
  String get imageType => 'Lloji i imazhit';

  @override
  String get posterSize => 'Madhësia e posterit';

  @override
  String get small => 'I vogël';

  @override
  String get medium => 'E mesme';

  @override
  String get large => 'I madh';

  @override
  String get extraLarge => 'Shumë i madh';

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
    return '$name — Zhanret';
  }

  @override
  String get views => 'Pamje';

  @override
  String get albums => 'Albumet';

  @override
  String get albumArtists => 'Artistët e albumeve';

  @override
  String get artists => 'Artistët';

  @override
  String get bookmarks => 'Faqerojtësit';

  @override
  String get noSavedBookmarks =>
      'Nuk ka ende faqeshënues të ruajtur për këtë titull.';

  @override
  String get openBook => 'Libri i hapur';

  @override
  String get chapter => 'Kapitulli';

  @override
  String get page => 'Faqe';

  @override
  String get bookmark => 'Shënoni faqeshënues';

  @override
  String get justNow => 'Vetëm tani';

  @override
  String minutesAgo(int count) {
    return '$count min më parë';
  }

  @override
  String hoursAgo(int count) {
    return '$count orë më parë';
  }

  @override
  String daysAgo(int count) {
    return '$count ditë më parë';
  }

  @override
  String get discoverySubjects => 'Temat e zbulimit';

  @override
  String get apply => 'Zbato';

  @override
  String get openLink => 'Hap lidhjen';

  @override
  String get scanWithYourPhone => 'Skanoni me telefonin tuaj';

  @override
  String get audiobookGenres => 'Zhanret e librave audio';

  @override
  String get scrollLeft => 'Lëviz majtas';

  @override
  String get scrollRight => 'Lëviz djathtas';

  @override
  String get scrollToTop => 'Scroll to top';

  @override
  String get couldNotLoadGenre =>
      'Ky zhanër nuk mund të ngarkohej për momentin.';

  @override
  String get continueReading => 'Vazhdo Leximi';

  @override
  String get savedHighlights => 'Pikat kryesore të ruajtura';

  @override
  String get continueListening => 'Vazhdoni të dëgjoni';

  @override
  String get listen => 'Dëgjo';

  @override
  String get resume => 'Vazhdo';

  @override
  String get failedToLoadLibrary => 'Ngarkimi i bibliotekës dështoi';

  @override
  String get popularNow => 'Popullore Tani';

  @override
  String get savedForLater => 'Ruajtur për më vonë';

  @override
  String get topListens => 'Top Dëgjimet';

  @override
  String get unreadDiscoveries => 'Zbulime të palexuara';

  @override
  String get pickUpAgain => 'Merr Përsëri';

  @override
  String get bookHighlightsDescription =>
      'Librat tuaj me pikat kryesore, të preferuarat ose përparimin e leximit.';

  @override
  String get handPickedFromLibrary => 'Zgjedhur me dorë nga biblioteka juaj.';

  @override
  String get handPickedFromListeningQueue =>
      'E zgjedhur me dorë nga radha juaj e dëgjimit.';

  @override
  String get booksWithHighlights =>
      'Libra me pikat kryesore, të preferuarat ose përparimin e leximit.';

  @override
  String get jumpBackNarration =>
      'Kthehuni përsëri në tregim pa kërkuar vendin tuaj.';

  @override
  String get unreadBooksReady =>
      'Libra të palexuar gati për orën tjetër të qetë.';

  @override
  String get quickAccessFavorites =>
      'Qasje e shpejtë te librat ku riktheheni vazhdimisht.';

  @override
  String get searchAudiobooks => 'Kërkoni libra audio';

  @override
  String get searchYourLibrary => 'Kërkoni bibliotekën tuaj';

  @override
  String get pickUpStory => 'Filloni historinë aty ku e keni lënë';

  @override
  String get savedPlacesChapters =>
      'Vendet tuaja të ruajtura dhe kapitujt e papërfunduar';

  @override
  String authorsCount(int count) {
    return '$count autorë';
  }

  @override
  String genresCount(int count) {
    return '$count zhanre';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent% e përfunduar';
  }

  @override
  String get readyWhenYouAre => 'Gati kur të jeni';

  @override
  String get details => 'Detajet';

  @override
  String get listeningRoom => 'Dhoma e Dëgjimit';

  @override
  String get bookmarksAndProgress => 'Faqeshënuesit dhe përparimi';

  @override
  String titlesArrangedForBrowsing(int count) {
    return '$count tituj të renditur për shfletim me leximin në plan të parë.';
  }

  @override
  String get titles => 'Titujt';

  @override
  String get allTitles => 'Të gjithë titujt';

  @override
  String get authors => 'Autorët';

  @override
  String get browseByAuthor => 'Shfletoni sipas autorit';

  @override
  String get browseByGenre => 'Shfletoni sipas zhanrit';

  @override
  String get discover => 'Zbuloni';

  @override
  String get noBookmarkedItems => 'Nuk ka ende artikuj të shënuar';

  @override
  String get nothingMatchesSection =>
      'Asgjë nuk përputhet ende me këtë seksion. Provo një skedë tjetër ose kthehu pasi të përfundojë sinkronizimi i bibliotekës.';

  @override
  String get audiobooks => 'Audiolibra';

  @override
  String noLabelFound(String label) {
    return 'Nuk u gjet asnjë $label';
  }

  @override
  String get folder => 'Dosja';

  @override
  String get filters => 'Filtrat';

  @override
  String get readingStatus => 'Statusi i Leximit';

  @override
  String get playedStatus => 'Statusi i luajtur';

  @override
  String get readStatus => 'Lexoni';

  @override
  String get watched => 'Të shikuara';

  @override
  String get unread => 'Të palexuara';

  @override
  String get unwatched => 'Të pashikuara';

  @override
  String get seriesStatus => 'Statusi i Serisë';

  @override
  String get allLibraries => 'Të gjitha Bibliotekat';

  @override
  String get books => 'libra';

  @override
  String get latestBooks => 'Librat më të fundit';

  @override
  String get latestAudiobooks => 'Audiolibrat më të fundit';

  @override
  String get latestComics => 'Latest Comics';

  @override
  String get comics => 'Comics';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count libra',
      one: '1 libër',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'Libër';

  @override
  String get bookFormatAudiobook => 'Audiolibër';

  @override
  String get bookFormatComic => 'Comic';

  @override
  String get noBooksFound => 'Nuk u gjetën libra për këtë autor.';

  @override
  String get noBooksFoundDescription =>
      'This library does not contain any books, audiobooks, or comics yet.';

  @override
  String bookPercentRead(int percent) {
    return '$percent% i lexuar';
  }

  @override
  String bookTimeLeft(String time) {
    return '$time të mbetura';
  }

  @override
  String get bookHeroRead => 'Lexo';

  @override
  String get bookHeroListen => 'Dëgjo';

  @override
  String get author => 'Autori';

  @override
  String get unknownAuthor => 'Autor i panjohur';

  @override
  String get uncategorized => 'E pakategorizuar';

  @override
  String get overview => 'Vështrim i përgjithshëm';

  @override
  String get noLibrivoxDescription =>
      'Nuk ka ende përshkrim nga LibriVox për këtë titull.';

  @override
  String get readers => 'Lexuesit';

  @override
  String get openLinks => 'Hap Lidhjet';

  @override
  String get librivoxPage => 'Faqe LibriVox';

  @override
  String get internetArchive => 'Arkivi i Internetit';

  @override
  String get rssFeed => 'Burim RSS';

  @override
  String get downloadZip => 'Shkarko Zip';

  @override
  String sectionCountLabel(int count) {
    return '$count seksione';
  }

  @override
  String firstPublished(int year) {
    return 'Botuar për herë të parë më $year';
  }

  @override
  String get noOpenLibraryOverview =>
      'Nuk disponohet ende përmbledhje nga Open Library për këtë titull.';

  @override
  String get subjects => 'Subjektet';

  @override
  String get all => 'Të gjitha';

  @override
  String booksCount(int count) {
    return '$count libra';
  }

  @override
  String get couldNotLoadSubject =>
      'Kjo temë nuk mund të ngarkohej për momentin.';

  @override
  String get audiobookDetails => 'Detajet e librit audio';

  @override
  String authorsCountTitle(int count) {
    return '$count Autorë';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count audiolibra',
      one: '1 audiolibër',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'Lista e këngëve';

  @override
  String get itemListPlaceholder => 'Lista e artikujve do të shfaqet këtu';

  @override
  String get failedToLoad => 'Ngarkimi dështoi';

  @override
  String get delete => 'Fshi';

  @override
  String get save => 'Ruaj';

  @override
  String get moreLikeThis => 'Më shumë si kjo';

  @override
  String get castAndCrew => 'Aktorët dhe ekipi';

  @override
  String get collection => 'Mbledhja';

  @override
  String get episodes => 'Episodet';

  @override
  String get nextUp => 'Në vijim';

  @override
  String get seasons => 'Sezonet';

  @override
  String get chapters => 'Kapitujt';

  @override
  String get features => 'Veçoritë';

  @override
  String get movies => 'Filmat';

  @override
  String get musicVideos => 'Videoklipe muzikore';

  @override
  String get other => 'Të tjera';

  @override
  String get discography => 'Diskografia';

  @override
  String get similarArtists => 'Artistë të ngjashëm';

  @override
  String get tableOfContents => 'Tabela e Përmbajtjes';

  @override
  String get tracklist => 'Lista e këngëve';

  @override
  String discNumber(int number) {
    return 'Disku $number';
  }

  @override
  String get biography => 'Biografia';

  @override
  String get authorDetails => 'Detajet e autorit';

  @override
  String get noOverviewAvailable =>
      'Nuk disponohet ende përmbledhje për këtë titull.';

  @override
  String get noBiographyAvailable => 'Nuk ka biografi për këtë autor.';

  @override
  String get unableToLoadAuthorDetails =>
      'Nuk mund të ngarkohen detajet e autorit për momentin.';

  @override
  String published(int year) {
    return 'Botuar më $year';
  }

  @override
  String get publicationDateUnknown => 'Data e publikimit nuk dihet';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Sezone',
      one: '1 Sezon',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return 'Përfundon në $time';
  }

  @override
  String get items => 'Artikuj';

  @override
  String get extras => 'Ekstra';

  @override
  String get additionalParts => 'Additional Parts';

  @override
  String get behindTheScenes => 'Prapa skenave';

  @override
  String get deletedScenes => 'Skena të fshira';

  @override
  String get featurettes => 'Dokumentarë të shkurtër';

  @override
  String get interviews => 'Intervista';

  @override
  String get scenes => 'Skena';

  @override
  String get shorts => 'Filma të shkurtër';

  @override
  String get trailers => 'Trailerat';

  @override
  String timeRemaining(String time) {
    return '$time të mbetura';
  }

  @override
  String endsIn(String time) {
    return 'Përfundon pas $time';
  }

  @override
  String get view => 'Shiko';

  @override
  String get resumeReading => 'Rifilloni leximin';

  @override
  String get read => 'Lexoni';

  @override
  String resumeFrom(String position) {
    return 'Vazhdo nga $position';
  }

  @override
  String get play => 'Luaj';

  @override
  String get startOver => 'Filloni përsëri';

  @override
  String get restart => 'Rinis';

  @override
  String get readOffline => 'Lexo Offline';

  @override
  String get playOffline => 'Luaj Offline';

  @override
  String get audio => 'Audio';

  @override
  String get subtitles => 'Titra';

  @override
  String get version => 'Versioni';

  @override
  String get cast => 'Transmeto';

  @override
  String get castMembers => 'Transmeto';

  @override
  String get trailer => 'Trailer';

  @override
  String get finished => 'Përfunduar';

  @override
  String get favorited => 'I preferuar';

  @override
  String get favorite => 'E preferuara';

  @override
  String get playlist => 'Lista e luajtjes';

  @override
  String get downloaded => 'U shkarkua';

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
  String get downloadAll => 'Shkarkoni të gjitha';

  @override
  String get download => 'Shkarkoni';

  @override
  String get deleteDownloaded => 'Fshi i shkarkuar';

  @override
  String get goToSeries => 'Shkoni te Seria';

  @override
  String get goToAlbum => 'Shkoni te Albumi';

  @override
  String get goToArtist => 'Shkoni te Artisti';

  @override
  String get goToAlbumOrArtist => 'Go to Album or Artist';

  @override
  String get editMetadata => 'Redakto të dhënat meta';

  @override
  String get less => 'Më pak';

  @override
  String get more => 'Më shumë';

  @override
  String get deleteItem => 'Fshi artikullin';

  @override
  String get deletePlaylist => 'Fshi listën e luajtjes';

  @override
  String get deletePlaylistMessage =>
      'Të fshihet kjo listë për luajtje nga serveri?';

  @override
  String get deleteItemMessage => 'Të fshihet ky artikull nga serveri?';

  @override
  String get failedToDeletePlaylist => 'Fshirja e listës së luajtjes dështoi';

  @override
  String get failedToDeleteItem => 'Fshirja e artikullit dështoi';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'Deletion operation failed with the following error: $error';
  }

  @override
  String get renamePlaylist => 'Riemërto listën e luajtjes';

  @override
  String get playlistName => 'Emri i listës së luajtjes';

  @override
  String get deleteDownloadedAlbum => 'Fshi albumin e shkarkuar';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return 'Të fshihen pistat e shkarkuara për \"$title\"?';
  }

  @override
  String get downloadedTracksDeleted => 'Këngët e shkarkuara u fshinë';

  @override
  String get downloadedTracksDeleteFailed =>
      'Disa këngë të shkarkuara nuk mund të fshiheshin';

  @override
  String get noTracksLoaded => 'Nuk është ngarkuar asnjë këngë';

  @override
  String noItemsLoaded(String itemLabel) {
    return 'Asnjë $itemLabel nuk u ngarkua';
  }

  @override
  String downloadingTitle(String title, int count) {
    return 'Po shkarkohet $title ($count artikuj)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'Jeni i sigurt që doni të fshini \"$name\" nga serveri? Ky veprim nuk mund të zhbëhet.';
  }

  @override
  String get itemDeleted => 'Artikulli u fshi';

  @override
  String get noPlayableTrailerFound =>
      'Nuk u gjet asnjë rimorkio që mund të luhet.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'Format libri i pambështetur: .$extension';
  }

  @override
  String get audioTrack => 'Pjesë audio';

  @override
  String get noOtherAudioTracks => 'No other audio tracks';

  @override
  String get subtitleTrack => 'Pjesa e titrave';

  @override
  String get none => 'Asnjë';

  @override
  String get downloadSubtitlesLabel => 'Shkarko titrat...';

  @override
  String get searchOpenSubtitlesPlugin =>
      'Kërkoni duke përdorur shtojcën OpenSubtitles';

  @override
  String get downloadSubtitles => 'Shkarko titrat';

  @override
  String get searchingSubtitles => 'Searching for subtitles…';

  @override
  String get fetchingSubtitles => 'Fetching subtitles';

  @override
  String get downloadingSubtitle => 'Downloading subtitle…';

  @override
  String get selectedSubtitleInvalid => 'Titra e zgjedhur është e pavlefshme.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'Titra u shkarkua dhe u zgjodh: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'Titrat u shkarkuan. Mund të duhet një moment për t\'u shfaqur ndërsa Jellyfin rifreskon artikullin.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return 'Nuk u gjetën titra online për $language.';
  }

  @override
  String get selectVersion => 'Zgjidhni Version';

  @override
  String versionNumber(int number) {
    return 'Versioni $number';
  }

  @override
  String get downloadAllQuality => 'Shkarkoni të gjitha - Cilësi';

  @override
  String get downloadQuality => 'Cilësia e shkarkimit';

  @override
  String get downloadQualityHigh => 'High';

  @override
  String get downloadQualityMedium => 'E mesme';

  @override
  String get downloadQualityLow => 'Low';

  @override
  String get downloadQualityMobile => 'Celular';

  @override
  String get originalFileNoReencoding => 'Skedar origjinal, pa ri-kodim';

  @override
  String get originalFilesNoReencoding => 'Skedarët origjinalë, pa ri-kodim';

  @override
  String get noEpisodesLoaded => 'Nuk është ngarkuar asnjë episode';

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
    return 'Po shkarkohet $name ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'Fshi skedarët e shkarkuar';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return 'Të fshihen skedarët lokalë për $typeLabel?\n\nKjo do të lirojë hapësirë ruajtjeje. Mund t\'i rishkarkoni më vonë.';
  }

  @override
  String get downloadedFilesDeleted => 'Skedarët e shkarkuar u fshinë';

  @override
  String get failedToDeleteFiles => 'Fshirja e skedarëve dështoi';

  @override
  String get deleteFiles => 'Fshi skedarët';

  @override
  String get director => 'DREJTOR';

  @override
  String get starring => 'STARRING';

  @override
  String get directors => 'REGJISORËT';

  @override
  String get writer => 'SKENARISTI';

  @override
  String get writers => 'SKENARISTËT';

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
    return '+$count të tjera';
  }

  @override
  String totalEpisodes(int count) {
    return '$count Episode';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return 'Episodi $number';
  }

  @override
  String chapterNumber(int number) {
    return 'Kapitulli $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pista',
      one: '1 pistë',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kapituj',
      one: '1 kapitull',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'Lindur më $date';
  }

  @override
  String died(String date) {
    return 'Vdiq më $date';
  }

  @override
  String age(int age) {
    return 'Mosha $age';
  }

  @override
  String get showLess => 'Trego më pak';

  @override
  String get readMore => 'Lexo më shumë';

  @override
  String get shuffle => 'Përziej';

  @override
  String get shuffleAll => 'Shuffle All';

  @override
  String get shuffleAllMusic => 'Luaj rastësisht të gjithë muzikën';

  @override
  String get carSignInPrompt => 'Hyni në Moonfin në telefonin tuaj';

  @override
  String get carServerUnreachable => 'Serveri juaj nuk arrihet';

  @override
  String get carListenNow => 'Listen Now';

  @override
  String get carRecentlyPlayed => 'Recently Played';

  @override
  String get carInstantMix => 'Instant Mix';

  @override
  String downloadsCount(int count) {
    return '$count shkarkime';
  }

  @override
  String get perfectMatch => 'Ndeshje perfekte';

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
    return '$action i titrave online kërkon lejen e menaxhimit të titrave në Jellyfin për këtë përdorues.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'Ky artikull nuk u gjet në server për $action e titrave online.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return '$action i titrave online dështoi: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return '$action i titrave online dështoi (HTTP $status).';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'Nuk u arrit të $action titrat online.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return 'të gjitha episodet e shkarkuara për \"$name\"';
  }

  @override
  String get deleteSeasonFiles =>
      'të gjitha episodet e shkarkuara në këtë sezon';

  @override
  String get stillWatching => 'Ende duke parë?';

  @override
  String get unableToLoadTrailerStream =>
      'Nuk mund të ngarkohet transmetimi i rimorkios.';

  @override
  String get trailerTimedOut => 'Koha e rimorkios mbaroi gjatë ngarkimit.';

  @override
  String get playbackFailedForTrailer =>
      'Riprodhimi dështoi për këtë rimorkio.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'Transmetimi nuk ofrohet gjatë luajtjes jashtë linje.';

  @override
  String castActionFailed(String label, String error) {
    return 'Veprimi $label dështoi: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'Vendosja e volumit të transmetimit dështoi: $error';
  }

  @override
  String castControlsTitle(String label) {
    return 'Kontrollet e $label';
  }

  @override
  String get deviceVolume => 'Volumi i pajisjes';

  @override
  String get unavailable => 'I padisponueshëm';

  @override
  String get pause => 'Pauzë';

  @override
  String get syncPosition => 'Pozicioni i sinkronizimit';

  @override
  String stopCast(String label) {
    return 'Ndalo $label';
  }

  @override
  String get playerQueue => 'Playback queue';

  @override
  String get playerPreviousQueueItem => 'Previous queue item';

  @override
  String get playerNextQueueItem => 'Next queue item';

  @override
  String get queueIsEmpty => 'Radha është bosh';

  @override
  String trackNumber(int number) {
    return 'Pista $number';
  }

  @override
  String get remotePlayback => 'Riprodhimi në distancë';

  @override
  String get castingToGoogleCast => 'Transmetimi në Google Cast';

  @override
  String get castingViaAirPlay => 'Transmetimi përmes AirPlay';

  @override
  String get castingViaDlna => 'Transmetimi përmes DLNA';

  @override
  String secondsCount(int seconds) {
    return '$seconds sekonda';
  }

  @override
  String get longPressToUnlock => 'Shtypni gjatë për ta zhbllokuar';

  @override
  String get off => 'Fikur';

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
  String get audioDelay => 'Vonesa e audios';

  @override
  String delayMinusMs(int value) {
    return '-${value}ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+${value}ms';
  }

  @override
  String get subtitleDelay => 'Vonesa e titrave';

  @override
  String get reset => 'Rivendos';

  @override
  String get unknown => 'E panjohur';

  @override
  String get unknownSize => 'Unknown Size';

  @override
  String get unknownCodec => 'Unknown Codec';

  @override
  String get playbackInformation => 'Informacioni i riprodhimit';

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
  String get keyNameDelete => 'Fshi';

  @override
  String get keyNamePageUp => 'Page Up';

  @override
  String get keyNamePageDown => 'Page Down';

  @override
  String get keyNameHome => 'Kreu';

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
  String get playback => 'Riprodhimi';

  @override
  String get playMethod => 'Metoda e lojës';

  @override
  String get directPlay => 'Luaj direkt';

  @override
  String get directStream => 'Transmetim i drejtpërdrejtë';

  @override
  String get transcoding => 'Transkodimi';

  @override
  String get transcodeReasons => 'Arsyet e transkodimit';

  @override
  String get player => 'Luajtësi';

  @override
  String get container => 'Enë';

  @override
  String get bitrate => 'Shpejtësia e biteve';

  @override
  String get video => 'Video';

  @override
  String get resolution => 'Rezolucioni';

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
  String get track => 'Pista';

  @override
  String get channels => 'Kanalet';

  @override
  String get format => 'Formati';

  @override
  String get external => 'E jashtme';

  @override
  String get embedded => 'Të ngulitura';

  @override
  String castSessionError(String protocol) {
    return 'Gabim në sesionin $protocol';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'Ngarkimi i detajeve të librit dështoi: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'Paraqitja e EPUB brenda aplikacionit nuk ofrohet ende në këtë platformë.';

  @override
  String get bookReadingUnavailableTitle => 'Books can\'t be read on Apple TV';

  @override
  String get bookReadingUnavailableMessage =>
      'Open it in Moonfin on a phone, tablet or computer to read it. Audiobooks still play here.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'Ky format (.$extension) nuk mund të paraqitet ende brenda aplikacionit.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'Paraqitja e dokumentit të integruar nuk ofrohet në këtë platformë.';

  @override
  String get couldNotOpenExternalViewer =>
      'Nuk mund të hapej shikuesi i jashtëm.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'Hapja e lexuesit brenda aplikacionit dështoi: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'Faqeshënuesi është ruajtur tashmë te $label.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'Faqeshënuesi u shtua: $label';
  }

  @override
  String get noBookmarksYet =>
      'Nuk ka ende faqeshënues.\nPrekni ikonën e faqeshënuesit gjatë leximit për të ruajtur pozicionin tuaj.';

  @override
  String get noTableOfContentsAvailable => 'Nuk ka tabelë të përmbajtjes';

  @override
  String pageLabel(int number) {
    return 'Faqja $number';
  }

  @override
  String get position => 'Pozicioni';

  @override
  String get bookReader => 'Lexues libri';

  @override
  String formatExtension(String extension) {
    return 'Formati: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent% i lexuar';
  }

  @override
  String get updating => 'Po përditësohet...';

  @override
  String get markUnread => 'Shënoni të palexuar';

  @override
  String get markAsRead => 'Shënoni si të lexuar';

  @override
  String get reloadReader => 'Rifresko lexuesin';

  @override
  String get noPagesFound => 'Nuk u gjet asnjë faqe.';

  @override
  String get failedToDecodePageImage =>
      'Deshifrimi i imazhit të faqes dështoi.';

  @override
  String resetZoom(String zoom) {
    return 'Rivendos zmadhimin (${zoom}x)';
  }

  @override
  String get singlePage => 'Faqe e vetme';

  @override
  String get twoPageSpread => 'Përhapja me dy faqe';

  @override
  String get addBookmark => 'Shto faqeshënues';

  @override
  String get bookmarksEllipsis => 'Faqeshënuesit...';

  @override
  String get markedAsRead => 'Shënuar si të lexuar';

  @override
  String get markedAsUnread => 'Shënuar si të palexuar';

  @override
  String failedToUpdateReadState(String error) {
    return 'Përditësimi i gjendjes së leximit dështoi: $error';
  }

  @override
  String get themeSystem => 'Tema: Sistemi';

  @override
  String get themeLight => 'Tema: Drita';

  @override
  String get themeDark => 'Tema: E errët';

  @override
  String get themeSepia => 'Tema: Sepia';

  @override
  String get invertColorsFixedLayout => 'Inverto ngjyrat (planifikim fiks)';

  @override
  String get invertColorsPdf => 'Inverto ngjyrat (PDF)';

  @override
  String get preparingInAppReader =>
      'Po përgatit lexuesin brenda aplikacionit...';

  @override
  String get pdfDataNotAvailable => 'Të dhënat PDF nuk janë të disponueshme.';

  @override
  String get readerFallbackModeActive =>
      'Modaliteti mbështetës i lexuesit është aktiv';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'Kjo platformë nuk mund të presë motorin e integruar të dokumenteve për skedarët $extension.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'Përdorni \"Reload Reader\" pasi të kaloni në një objektiv të platformës së mbështetur (Android, iOS, macOS).';

  @override
  String get openExternally => 'Hapni nga jashtë';

  @override
  String get noEpubChaptersFound => 'Nuk u gjetën kapituj EPUB.';

  @override
  String get readerNotReady => 'Lexuesi nuk është gati.';

  @override
  String get seriesRecordings => 'Regjistrimet e Serive';

  @override
  String get now => 'Tani';

  @override
  String get sports => 'Sportive';

  @override
  String get news => 'Lajme';

  @override
  String get kids => 'Fëmijët';

  @override
  String get premiere => 'Premiera';

  @override
  String get guideRepeatBadge => 'Përsëriteni';

  @override
  String get guideTimeline => 'Afati kohor i udhëzuesit';

  @override
  String failedToLoadGuide(String error) {
    return 'Ngarkimi i udhëzuesit dështoi: $error';
  }

  @override
  String get noChannelsFound => 'Nuk u gjet asnjë kanal';

  @override
  String get noProgramData => 'No program data';

  @override
  String get liveBadge => 'LIVE';

  @override
  String get liveTvJumpToLive => 'Jump to Live';

  @override
  String guideNextProgram(String time, String title) {
    return 'Tjetra: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return '$minutes min të mbetura';
  }

  @override
  String guideHoursLeft(int hours) {
    return '$hours orë të mbetura';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return '$hours orë e $minutes min të mbetura';
  }

  @override
  String get movie => 'Filmi';

  @override
  String get removedFromFavoriteChannels => 'U hoq nga kanalet e preferuara';

  @override
  String get addedToFavoriteChannels => 'Shtuar në kanalet e preferuara';

  @override
  String get failedToUpdateFavoriteChannel =>
      'Përditësimi i kanalit të preferuar dështoi';

  @override
  String get unfavoriteChannel => 'Kanali jo i preferuar';

  @override
  String get favoriteChannel => 'Kanali i preferuar';

  @override
  String get record => 'Regjistro';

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
  String get seriesRecordingAllEpisodes => 'Të gjitha episodet';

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
  String get cancelRecordingAction => 'Anulo regjistrimin';

  @override
  String get programSetToRecord => 'Programi u caktua për regjistrim';

  @override
  String get recordingCancelled => 'Regjistrimi u anulua';

  @override
  String get unableToCreateRecording => 'Regjistrimi nuk mund të krijohet';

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
  String get watch => 'Shiko';

  @override
  String get watchChannelLive => 'Watch channel live';

  @override
  String get liveTvWatchFromStart => 'Watch from the start';

  @override
  String get liveTvRecordingFromStartPrompt =>
      'This program is being recorded, so you can watch it from the beginning.';

  @override
  String get close => 'Mbyll';

  @override
  String failedToPlayChannel(String name) {
    return 'Luajtja e $name dështoi';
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
  String get failedToLoadRecordings => 'Ngarkimi i regjistrimeve dështoi';

  @override
  String get scheduledInNext24Hours => 'Planifikuar në 24 orët e ardhshme';

  @override
  String get recentRecordings => 'Regjistrimet e fundit';

  @override
  String get tvSeries => 'Seriale televizive';

  @override
  String get failedToLoadSchedule => 'Ngarkimi i planit dështoi';

  @override
  String get noScheduledRecordings => 'Nuk ka regjistrime të planifikuara';

  @override
  String get cancelRecording => 'Të anulohet regjistrimi?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return 'Të anulohet regjistrimi i planifikuar i \"$name\"?';
  }

  @override
  String get no => 'Jo';

  @override
  String get yesCancel => 'Po, Anulo';

  @override
  String get failedToCancelRecording => 'Anulimi i regjistrimit dështoi';

  @override
  String get failedToLoadSeriesRecordings =>
      'Ngarkimi i regjistrimeve të serisë dështoi';

  @override
  String get noSeriesRecordings => 'Nuk ka regjistrime në seri';

  @override
  String get cancelSeriesRecording => 'Anulo regjistrimin e serisë';

  @override
  String get cancelSeriesRecordingQuestion =>
      'Të anulohet regjistrimi i serisë?';

  @override
  String stopRecordingName(String name) {
    return 'Të ndalohet regjistrimi i \"$name\"?';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'Anulimi i regjistrimit të serisë dështoi';

  @override
  String get searchThisLibrary => 'Kërko në këtë bibliotekë...';

  @override
  String get searchEllipsis => 'Kërko...';

  @override
  String noResultsForQuery(String query) {
    return 'Asnjë rezultat për \"$query\"';
  }

  @override
  String searchFailedError(String error) {
    return 'Kërkimi dështoi: $error';
  }

  @override
  String searchStillSearching(String sources) {
    return 'Still searching $sources';
  }

  @override
  String get seerr => 'Seerr';

  @override
  String get seerrAccountType => 'Lloji i llogarisë Seerr';

  @override
  String get jellyfinAccount => 'Jellyfin';

  @override
  String get localAccount => 'Lokale';

  @override
  String get savedMedia => 'Media e ruajtur';

  @override
  String get tvShows => 'Shfaqje televizive';

  @override
  String get music => 'Muzikë';

  @override
  String get musicAlbums => 'Albume muzikore';

  @override
  String get noMediaInFilter => 'Nuk ka media në këtë filtër';

  @override
  String get noDownloadedMediaYet => 'Nuk ka ende media të shkarkuar';

  @override
  String get browseLibrary => 'Shfletoni Bibliotekën';

  @override
  String get deleteDownload => 'Fshi shkarkimin';

  @override
  String removeItemAndFiles(String name) {
    return 'Të hiqet \"$name\" dhe skedarët e tij?';
  }

  @override
  String tracksCount(int count) {
    return '$count pista';
  }

  @override
  String get album => 'Albumi';

  @override
  String get playAlbum => 'Luaj albumin';

  @override
  String failedToLoadAlbum(String error) {
    return 'Ngarkimi i albumit dështoi: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return 'Nuk u gjetën pista të shkarkuara për $name.';
  }

  @override
  String get season => 'Sezoni';

  @override
  String get errorLoadingEpisodes => 'Gabim gjatë ngarkimit të episodeve';

  @override
  String get noDownloadedEpisodes => 'Nuk ka episode të shkarkuara';

  @override
  String get deleteEpisode => 'Fshi episodin';

  @override
  String removeName(String name) {
    return 'Të hiqet \"$name\"?';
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
    return 'Episodi $number';
  }

  @override
  String episodeRangeLabel(int first, int last) {
    return 'Episode $first-$last';
  }

  @override
  String get seriesNotFound => 'Seria nuk u gjet';

  @override
  String get errorLoadingSeries => 'Gabim gjatë ngarkimit të serisë';

  @override
  String get downloadedEpisodes => 'Episodet e shkarkuara';

  @override
  String seasonNumber(int number) {
    return 'Sezoni $number';
  }

  @override
  String seasonChip(int number) {
    return 'S$number';
  }

  @override
  String get specials => 'Speciale';

  @override
  String get deleteSeason => 'Fshi sezonin';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return 'Të fshihen të gjitha episodet e shkarkuara në $season?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count episode',
      one: '1 episod',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'Menaxhimi i ruajtjes';

  @override
  String get storageBreakdown => 'Ndarja e ruajtjes';

  @override
  String get downloadedItems => 'Artikujt e shkarkuar';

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
  String get savedMediaRead => 'Lexoni';

  @override
  String get savedMediaCancelDownload => 'Cancel download';

  @override
  String get sortBySize => 'Size';

  @override
  String get sortByName => 'Emri';

  @override
  String get sortByDateAdded => 'Date added';

  @override
  String get storageLimit => 'Kufiri i ruajtjes';

  @override
  String get noLimit => 'Nuk ka kufi';

  @override
  String get deleteAllDownloads => 'Fshi të gjitha shkarkimet';

  @override
  String get deleteAllDownloadsWarning =>
      'Kjo do të heqë të gjithë skedarët e shkarkuar të mediave dhe nuk mund të zhbëhet.';

  @override
  String get deleteAll => 'Fshi të gjitha';

  @override
  String get deleteSelected => 'Fshi të zgjedhurit';

  @override
  String deleteSelectedCount(int count) {
    return 'Të fshihen $count artikuj të shkarkuar?';
  }

  @override
  String get musicAndAudiobooks => 'Muzikë dhe Audiolibra';

  @override
  String get images => 'Imazhet';

  @override
  String get database => 'Baza e të dhënave';

  @override
  String ofStorageLimit(String limit) {
    return 'nga kufiri $limit';
  }

  @override
  String get settings => 'Cilësimet';

  @override
  String get settingsSearchHint => 'Search settings';

  @override
  String get authentication => 'Autentifikimi';

  @override
  String get autoLoginServerManagement =>
      'Hyrja automatike, menaxhimi i serverit';

  @override
  String get pinCode => 'Kodi PIN';

  @override
  String get setUpPinCodeProtection => 'Konfiguro mbrojtjen e kodit PIN';

  @override
  String get parentalControls => 'Kontrollet prindërore';

  @override
  String get contentRatingRestrictions =>
      'Kufizimet e vlerësimit të përmbajtjes';

  @override
  String get bitRateResolutionBehavior =>
      'Shpejtësia e biteve, rezolucioni, sjellja';

  @override
  String get languageSizeAppearance => 'Gjuha, madhësia, pamja';

  @override
  String get qualityStorage => 'Cilësia, ruajtja';

  @override
  String get mediaRequestIntegration => 'Integrimi i kërkesës për media';

  @override
  String get switchServer => 'Ndërroni serverin';

  @override
  String get signOut => 'Dilni';

  @override
  String get versionLicenses => 'Versioni, licencat';

  @override
  String get account => 'Llogaria';

  @override
  String get signInAndSecurity => 'Hyrja dhe siguria';

  @override
  String get administration => 'Administrata';

  @override
  String get serverSettingsUsersLibraries =>
      'Cilësimet e serverit, përdoruesit, bibliotekat';

  @override
  String get customization => 'Përshtatje';

  @override
  String get themeAndLayout => 'Tema dhe faqosja';

  @override
  String get videoAndSubtitles => 'Video dhe titra';

  @override
  String get pluginAndRequests => 'Shtojca dhe kërkesat';

  @override
  String get customizeAccountPlaybackInterface =>
      'Personalizo sjelljen e llogarisë, riprodhimit dhe ndërfaqes';

  @override
  String optionsCount(int count) {
    return '$count opsione';
  }

  @override
  String get themeAndAppearance => 'Tema & Pamja';

  @override
  String get focusBorderColor => 'Fokusimi i ngjyrës së kufirit';

  @override
  String get focusColorThemeDefault => 'Theme Default';

  @override
  String get watchedIndicators => 'Treguesit e shikuar';

  @override
  String get showPosterLabels => 'Poster Labels';

  @override
  String get showPosterLabelsSubtitle =>
      'Show the labels on posters, such as 4K or HDR.';

  @override
  String get always => 'Gjithmonë';

  @override
  String get mixedRowsOnly => 'Mixed rows only';

  @override
  String get hideUnwatched => 'Fshihe të pashikuara';

  @override
  String get episodesOnly => 'Vetëm episodet';

  @override
  String get never => 'kurrë';

  @override
  String get focusExpansionAnimation => 'Animacioni i zgjerimit të fokusit';

  @override
  String get desktopUiScale => 'Shkalla e ndërfaqes së desktopit';

  @override
  String get scaleFocusedCards =>
      'Zmadhoni kartat dhe pllakat e fokusuara ose të varura';

  @override
  String get seriesThumbnails => 'Miniaturat e serive';

  @override
  String get seriesThumbnailsDescription =>
      'Vetëm episodet: përdorni vepra arti të serive që përputhen me çdo lloj imazhi rreshti';

  @override
  String get homeRowInfoOverlay =>
      'Mbivendosja e informacionit të rreshtit bazë';

  @override
  String get showTitleMetadataOnHomeRows =>
      'Shfaq titullin dhe të dhënat meta kur shfletoni rreshtat kryesore';

  @override
  String get clockDisplay => 'Ekrani i orës';

  @override
  String get inMenus => 'Në menutë';

  @override
  String get inVideo => 'Në Video';

  @override
  String get seasonalEffects => 'Efektet sezonale';

  @override
  String get seasonalEffectsDescription =>
      'Efekte vizuale dhe dekorime sezonale';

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
  String get loadingAnimationSizeThumbnail => 'Miniatura';

  @override
  String get loadingAnimationSizeSmall => 'I vogël';

  @override
  String get loadingAnimationSizeMedium => 'E mesme';

  @override
  String get loadingAnimationSizeLarge => 'I madh';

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
  String get loadingAnimationPositionBouncing => 'Kërcyes';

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
  String get snow => 'borë';

  @override
  String get fireworks => 'fishekzjarre';

  @override
  String get confetti => 'Konfeti';

  @override
  String get fallingLeaves => 'Gjethet që bien';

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
  String get seasonalDensityNormal => 'Normale';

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
  String get seasonalRowCountry => 'Shteti';

  @override
  String get seasonalRowCountryAuto => 'Automatik';

  @override
  String get countryUnitedStates => 'United States';

  @override
  String get countryCanada => 'Canada';

  @override
  String get seasonalRowCountryOther => 'Të tjera';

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
  String get themeMusic => 'Muzikë me temë';

  @override
  String get playThemeMusicOnDetailPages =>
      'Luaj muzikë me temë në faqet e detajeve';

  @override
  String get themeMusicVolume => 'Vëllimi i muzikës me temë';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'Muzika me temë në rreshtat kryesore';

  @override
  String get playWhenBrowsingHomeScreen => 'Luaj kur shfleton ekranin bazë';

  @override
  String get loopThemeMusic => 'Përsërit muzikën e temës';

  @override
  String get loopThemeMusicSubtitle =>
      'Përsërit pistën në vend që ta luash vetëm një herë';

  @override
  String get detailsBackgroundBlur => 'Detajet turbullimi i sfondit';

  @override
  String get detailsBackgroundOpacity => 'Background Opacity';

  @override
  String pixelValue(int value) {
    return '${value}px';
  }

  @override
  String get browsingBackgroundBlur => 'Shfletimi i turbullimit të sfondit';

  @override
  String get maxStreamingBitrate => 'Shpejtësia maksimale e transmetimit';

  @override
  String get maxResolution => 'Rezolucioni maksimal';

  @override
  String get playerZoomMode => 'Modaliteti i zmadhimit të lojtarit';

  @override
  String get settingsScrollWheelAction => 'Rrota e miut';

  @override
  String get settingsScrollWheelActionDescription =>
      'Zgjidh çfarë bën rrotullimi i rrotës së miut mbi video gjatë luajtjes.';

  @override
  String get scrollWheelActionOff => 'Fikur';

  @override
  String get scrollWheelActionSeek => 'Lëviz (përpara / prapa)';

  @override
  String get scrollWheelActionVolume => 'Volumi';

  @override
  String get playerTooltipVolume => 'Volumi';

  @override
  String get fit => 'Përshtatet';

  @override
  String get autoCrop => 'Prirje automatike';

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
  String get stretch => 'Shtrihu';

  @override
  String get refreshRateSwitching => 'Ndërrimi i shpejtësisë së rifreskimit';

  @override
  String get disabled => 'Çaktivizuar';

  @override
  String get manual => 'Manual';

  @override
  String get autoDetect => 'Auto Detect';

  @override
  String get scaleOnTv => 'Shkallë në TV';

  @override
  String get scaleOnDevice => 'Shkalla në pajisje';

  @override
  String get trickPlay => 'Luaj me mashtrim';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'Shfaq miniaturën e pamjes paraprake kur kërkon';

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
  String get showDescriptionOnPause => 'Shfaq përshkrimin në pauzë';

  @override
  String get dimVideoShowOverview =>
      'Zbehni videon dhe shfaqni tekstin e përmbledhjes ndërsa është në pauzë';

  @override
  String get showChapterMarkers => 'Chapter Marks';

  @override
  String get showChapterMarkersDescription =>
      'Mark where each chapter starts on the seek bar';

  @override
  String get osdLockButton => 'Butoni i kyçjes së OSD';

  @override
  String get osdLockButtonDescription =>
      'Shfaq një buton kyçjeje që bllokon hyrjen me prekje derisa të shtypet gjatë';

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
  String get detailMetadataStatus => 'Statusi i Serisë';

  @override
  String get detailMetadataStatusSubtitle =>
      'Shows whether the series is continuing, ended, or returning';

  @override
  String get detailMetadataGenres => 'Zhanret';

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
  String get detailSectionGroupOther => 'Të tjera';

  @override
  String get detailSectionLogo => 'Logoja';

  @override
  String get detailSectionLogoSubtitle => 'Shows the title as text when off';

  @override
  String get detailSectionTagline => 'Slogani';

  @override
  String get detailSectionPoster => 'Poster';

  @override
  String get detailSectionVersionBadge => 'Version badge';

  @override
  String get detailSectionUpNext => 'Në vijim';

  @override
  String get detailSectionLyrics => 'Tekstet';

  @override
  String get detailSectionCast => 'Transmeto';

  @override
  String get detailSectionCastSubtitle => 'Also on collection pages';

  @override
  String get detailSectionCrew => 'Directors & writers';

  @override
  String get detailSectionStudios => 'Studiot';

  @override
  String get detailSectionChapters => 'Kapitujt';

  @override
  String get detailSectionExtras => 'Ekstra';

  @override
  String get detailSectionCollections => 'Koleksionet';

  @override
  String get detailSectionMoreLikeThis => 'Më shumë si kjo';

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
  String get detailSectionSeerrRecommendations => 'Rekomandime';

  @override
  String get detailSectionSeerrSimilar => 'Similar titles';

  @override
  String get detailSectionSeerrCollection => 'Collection banner';

  @override
  String get detailSectionSeerrPersonAppearances => 'Paraqitjet';

  @override
  String get detailSectionSeerrPersonCrew => 'Crew credits';

  @override
  String get detailSectionPersonPagesSubtitle => 'On person pages';

  @override
  String get detailSectionBiography => 'Biografia';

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
  String get upcomingEpisodeToday => 'Sot';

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
  String get moveUp => 'Lëviz lart';

  @override
  String get moveDown => 'Lëvizni Poshtë';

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
  String get audioBehavior => 'Sjellja audio';

  @override
  String get downmixToStereo => 'Përzierje në stereo';

  @override
  String get defaultAudioLanguage => 'Gjuha e parazgjedhur e audios';

  @override
  String get fallbackAudioLanguage => 'Gjuha rezervë e audios';

  @override
  String get preferDefaultAudioTrack =>
      'Parapëlqe pistën audio të parazgjedhur';

  @override
  String get preferFileDefaultAudioTrackDescription =>
      'Pick the track the file marks as default before matching languages.';

  @override
  String get preferAudioDescription => 'Parapëlqe pistat me përshkrim audio';

  @override
  String get preferAudioDescriptionDescription =>
      'Parapëlqe pistat me përshkrim audio para pistave normale.';

  @override
  String get autoServerDefault => 'Auto (Serveri i parazgjedhur)';

  @override
  String get english => 'anglisht';

  @override
  String get spanish => 'spanjisht';

  @override
  String get french => 'frëngjisht';

  @override
  String get german => 'gjermanisht';

  @override
  String get italian => 'italisht';

  @override
  String get portuguese => 'portugeze';

  @override
  String get japanese => 'japoneze';

  @override
  String get korean => 'koreane';

  @override
  String get chinese => 'kineze';

  @override
  String get russian => 'ruse';

  @override
  String get arabic => 'arabisht';

  @override
  String get hindi => 'Hindisht';

  @override
  String get dutch => 'holandeze';

  @override
  String get swedish => 'suedeze';

  @override
  String get norwegian => 'norvegjeze';

  @override
  String get danish => 'daneze';

  @override
  String get finnish => 'finlandez';

  @override
  String get polish => 'polonisht';

  @override
  String get ac3Passthrough => 'Kalim i drejtpërdrejtë AC3';

  @override
  String get dtsPassthrough => 'Kalimi DTS';

  @override
  String get trueHdSupport => 'Mbështetje TrueHD';

  @override
  String get enableDtsPassthrough =>
      'Bitstream audio DTS vetëm në AVR; kërkon mbështetjen e marrësit dhe gjurmën e burimit DTS';

  @override
  String get settingsAudioFallbackCodec => 'Kodeku rezervë i audios';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'Zgjidh formatin e synuar për të transkoduar audion shumëkanalëshe kur transmetimi burimor nuk mund të luhet drejtpërdrejt ose të kalojë i papërpunuar.';

  @override
  String get transcodeAudioCodecs => 'Transcode Audio Codecs';

  @override
  String get transcodeAudioCodecsDescription =>
      'The server converts audio in these formats instead of sending it as is.';

  @override
  String get settingsAudioFallbackCodecAuto =>
      'Zbulim automatik\n(Rekomandohet)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(Parazgjedhur)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(Vetëm stereo)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(Efikas)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(Pa humbje)';

  @override
  String get settingsMaxAudioChannels => 'Kanalet maksimale audio';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'Konfiguro kanalet maksimale të sistemit tuaj audio. Transmetimet shumëkanalëshe që e tejkalojnë këtë kufi do të përzihen poshtë ose do të transkodohen.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'Zbulim automatik\n(Parazgjedhja e harduerit)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 Mono';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 Stereo';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 Rrethues';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 Kuadrafonik';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 Rrethues';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 Rrethues';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 Rrethues';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 Rrethues';

  @override
  String get settingsAudioPassthroughAdvanced =>
      'Kalim i drejtpërdrejtë (I avancuar)';

  @override
  String get settingsAudioCodecPassthrough =>
      'Kalim i drejtpërdrejtë i kodekut';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'Aktivizo vetëm formatet që mbështet AVR-ja ose pajisja juaj HDMI.';

  @override
  String get settingsAudioEac3Passthrough => 'Kalim i drejtpërdrejtë EAC3';

  @override
  String get settingsAudioDtsCorePassthrough =>
      'Kalim i drejtpërdrejtë DTS Core';

  @override
  String get settingsAudioDtsHdPassthrough =>
      'Kalim i drejtpërdrejtë DTS-HD MA';

  @override
  String get settingsAudioPassthroughMode => 'Kalim i drejtpërdrejtë';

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
  String get settingsAudioTrueHdPassthrough => 'Kalim i drejtpërdrejtë TrueHD';

  @override
  String get settingsDetectedAudioCapabilities => 'Aftësitë audio të zbuluara';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'Ende nuk ofrohet asnjë fotografi e aftësive në kohë ekzekutimi.';

  @override
  String get settingsAudioRouteLabel => 'Rruga';

  @override
  String get settingsAudioDecodeLabel => 'Dekodimi';

  @override
  String get settingsAudioPassthroughLabel => 'Kalim i drejtpërdrejtë';

  @override
  String get settingsAudioHdRoute => 'Rrugë audio HD';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'Altoparlant';

  @override
  String get settingsAudioRouteHeadphones => 'Kufje';

  @override
  String settingsAudioPcmChannels(int count) {
    return '$count kanale PCM';
  }

  @override
  String get nightMode => 'Modaliteti i natës';

  @override
  String get compressDynamicRange => 'Kompresoni diapazonin dinamik';

  @override
  String get advancedMpv => 'mpv i avancuar';

  @override
  String get enableCustomMpvConf => 'Aktivizo mpv.conf të personalizuar';

  @override
  String get applyMpvConfBeforePlayback =>
      'Aplikoni një mpv.conf të specifikuar nga përdoruesi përpara se të fillojë riprodhimi';

  @override
  String get unsafeAdvancedMpvOptions =>
      'Opsione të pasigurta të avancuara mpv';

  @override
  String get unsafeMpvOptionsDescription =>
      'Lejo një grup më të gjerë opsionesh mpv. Mund të prishë sjelljen e riprodhimit.';

  @override
  String get hardwareDecoding => 'Dekodimi i harduerit';

  @override
  String get hardwareDecodingSubtitle =>
      'Mund të përmirësojë performancën, por mund të shkaktojë probleme me riprodhimin në disa pajisje.';

  @override
  String get nextUpAndQueuing => 'Next Up & Quueing';

  @override
  String get nextUpDisplay => 'Shfaqja e radhës';

  @override
  String get extended => 'Zgjeruar';

  @override
  String get minimal => 'Minimale';

  @override
  String get nextUpTimeout => 'Kohëzgjatja e radhës';

  @override
  String secondsValue(int value) {
    return '${value}s';
  }

  @override
  String get mediaQueuing => 'Radha e mediave';

  @override
  String get autoQueueNextEpisodes => 'Radhë automatikisht episodet e ardhshme';

  @override
  String get stillWatchingPrompt => 'Ende duke parë Promptin';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return 'Pas $episodes episodesh / $hours orësh';
  }

  @override
  String get resumeAndSkip => 'Rifillo & Kapërce';

  @override
  String get resumeRewind => 'Rifillo Rewind';

  @override
  String get unpauseRewind => 'Hiq pauzën e kthimit prapa';

  @override
  String get fiveSeconds => '5 sekonda';

  @override
  String get tenSeconds => '10 sekonda';

  @override
  String get fifteenSeconds => '15 sekonda';

  @override
  String get thirtySeconds => '30 sekonda';

  @override
  String get skipBackLength => 'Kapërceni gjatësinë e pasme';

  @override
  String get skipForwardLength => 'Kapërceni gjatësinë përpara';

  @override
  String get customMpvConfPath => 'Shtegu i personalizuar mpv.conf';

  @override
  String get notSetMpvConf =>
      'Nuk është vendosur. Moonfin do të provojë një mpv.conf të paracaktuar në dosjet e aplikacioneve/të dhënave.';

  @override
  String get selectMpvConf => 'Zgjidhni mpv.conf';

  @override
  String get pathToMpvConf => '/rruga/to/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'Cilësimet e stilit (madhësia, ngjyra, zhvendosja) zbatohen për titrat e bazuara në tekst (SRT, VTT, TTML). Titrat ASS/SSA përdorin stilin e tyre të integruar, përveç nëse \"ASS/SSA Direct Play\" është i çaktivizuar. Titrat bitmap (PGS, DVB, VobSub) nuk mund të ristimulohen.';

  @override
  String get defaultSubtitleLanguage => 'Gjuha e parazgjedhur e titrave';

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
  String get defaultToNoSubtitles => 'Parazgjedhja është pa titra';

  @override
  String get turnOffSubtitlesByDefault => 'Çaktivizo titrat si parazgjedhje';

  @override
  String get subtitleSize => 'Madhësia e titrave';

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
  String get textFillColor => 'Ngjyra e mbushjes së tekstit';

  @override
  String get backgroundColor => 'Ngjyra e sfondit';

  @override
  String get textStrokeColor => 'Ngjyra e goditjes së tekstit';

  @override
  String get subtitleCustomization => 'Përshtatja e titrave';

  @override
  String get subtitleCustomizationDescription => 'Personalizo pamjen e titrave';

  @override
  String get subtitleMode => 'Modaliteti i titrave';

  @override
  String get subtitleModeFlagged => 'Të shënuara';

  @override
  String get subtitleModeAlways => 'Gjithmonë';

  @override
  String get subtitleModeForeign => 'Të huaja';

  @override
  String get subtitleModeForced => 'Të detyruara';

  @override
  String get subtitleModeFlaggedDescription =>
      'Luan pistat që janë shënuar brenda metadatave të skedarit media si \"të parazgjedhura\" ose \"të detyruara\".';

  @override
  String get subtitleModeAlwaysDescription =>
      'Ngarkon dhe shfaq automatikisht titrat sa herë që fillon një video.';

  @override
  String get subtitleModeForeignDescription =>
      'Aktivizon automatikisht titrat nëse pista audio e parazgjedhur është në një gjuhë të huaj.';

  @override
  String get subtitleModeForcedDescription =>
      'Ngarkon vetëm titrat e etiketuara shprehimisht me shenjën e metadatave \"të detyruara\".';

  @override
  String get subtitleModeNoneDescription =>
      'Çaktivizon plotësisht ngarkimin automatik të titrave.';

  @override
  String get fallbackSubtitleLanguage => 'Gjuha rezervë e titrave';

  @override
  String get subtitleStream => 'Transmetimi i titrave';

  @override
  String get subtitlePreviewText =>
      'Dhelpra e shpejtë kafe kërcen mbi qenin dembel';

  @override
  String get verticalOffset => 'Kompensimi vertikal';

  @override
  String get pgsDirectPlay => 'PGS Play Direct';

  @override
  String get directPlayPgsSubtitles => 'Luaj direkt titra PGS';

  @override
  String get assSsaDirectPlay => 'ASS/SSA Play Direct';

  @override
  String get directPlayAssSsaSubtitles => 'Luaj direkt titrat ASS/SSA';

  @override
  String get white => 'E bardha';

  @override
  String get black => 'E zezë';

  @override
  String get yellow => 'E verdha';

  @override
  String get green => 'E gjelbër';

  @override
  String get cyan => 'Cian';

  @override
  String get red => 'E kuqe';

  @override
  String get transparent => 'Transparente';

  @override
  String get semiTransparentBlack => 'E zezë gjysmë transparente';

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
  String get global => 'globale';

  @override
  String get desktop => 'Desktop';

  @override
  String get mobile => 'Celular';

  @override
  String get tv => 'TV';

  @override
  String loadedProfileSettings(String profile) {
    return 'U ngarkuan cilësimet e profilit $profile.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return 'Ngarkimi i cilësimeve të profilit $profile dështoi.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'Cilësimet lokale u sinkronizuan me profilin $profile.';
  }

  @override
  String get syncing => 'Po sinkronizohet...';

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
  String get profileSyncHidden => 'Sinkronizimi i profilit është i fshehur';

  @override
  String get enablePluginSyncDescription =>
      'Aktivizo Sinkronizimin e Shtojcave të Serverit në cilësimet e shtojcave për të shfaqur kontrollet e profilit këtu.';

  @override
  String get quality => 'Cilësia';

  @override
  String get defaultDownloadQuality => 'Cilësia e parazgjedhur e shkarkimit';

  @override
  String get network => 'Rrjeti';

  @override
  String get wifiOnlyDownloads => 'Shkarkime vetëm me WiFi';

  @override
  String get tvOfflineDownloads => 'Enable Offline Downloads';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Show download actions on item pages';

  @override
  String get reportDownloadsActivity => 'Shfaq shkarkimet në server';

  @override
  String get reportDownloadsActivitySubtitle =>
      'Lejo administratorin e serverit të shohë shkarkimet tuaja të transkoduara në panel';

  @override
  String get onlyDownloadOnWifi => 'Shkarkoni vetëm kur lidheni me WiFi';

  @override
  String get storage => 'Magazinimi';

  @override
  String get storageUsed => 'Magazinimi i përdorur';

  @override
  String get manage => 'Menaxhoni';

  @override
  String get calculating => 'Po llogaritet...';

  @override
  String get downloadLocation => 'Vendndodhja e shkarkimit';

  @override
  String get defaultLabel => 'E paracaktuar';

  @override
  String get sdCard => 'SD card';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android only lets Moonfin write to the folders it owns, and this device has no removable storage. Turn on Save to Downloads folder above to keep downloads somewhere other apps can reach.';

  @override
  String get saveToDownloadsFolder => 'Ruaje në dosjen Shkarkime';

  @override
  String get downloadsVisibleToOtherApps =>
      'Shkarkime/Moonfin — i dukshëm për aplikacionet e tjera';

  @override
  String get dangerZone => 'Zona e rrezikut';

  @override
  String get clearAllDownloads => 'Pastro të gjitha shkarkimet';

  @override
  String get original => 'Origjinale';

  @override
  String get changeDownloadLocation => 'Ndrysho vendndodhjen e shkarkimit';

  @override
  String get changeDownloadLocationDescription =>
      'Shkarkimet e reja do të ruhen në dosjen e zgjedhur. Shkarkimet ekzistuese do të mbeten në vendndodhjen e tyre aktuale dhe mund të menaxhohen nga cilësimet e hapësirës ruajtëse.';

  @override
  String get confirm => 'Konfirmo';

  @override
  String get cannotWriteToFolder =>
      'Nuk mund të shkruhet në dosjen e zgjedhur. Ju lutemi zgjidhni një vendndodhje tjetër ose jepni lejet e ruajtjes.';

  @override
  String get saveToDownloadsFolderQuestion =>
      'Të ruhet në dosjen \"Shkarkime\"?';

  @override
  String get saveToDownloadsFolderDescription =>
      'Media e shkarkuar do të ruhet te Shkarkimet/Moonfin në pajisjen tuaj. Këta skedarë do të jenë të dukshëm për aplikacionet e tjera, si p.sh. galeria ose luajtësi muzikor.\n\nShkarkimet ekzistuese do të mbeten në vendndodhjen e tyre aktuale.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Transcoding: Time Remaining Unavailable';

  @override
  String get enable => 'Aktivizo';

  @override
  String get clearAllDownloadsWarning =>
      'Kjo do të fshijë të gjitha mediat e shkarkuara dhe nuk mund të zhbëhet.';

  @override
  String get clearAll => 'Pastro të gjitha';

  @override
  String get navigationStyle => 'Stili i lundrimit';

  @override
  String get topBar => 'Shiriti i sipërm';

  @override
  String get leftSidebar => 'Shiriti anësor i majtë';

  @override
  String get showShuffleButton => 'Shfaq butonin e përzierjes';

  @override
  String get showGenresButton => 'Butoni i shfaqjes së zhanreve';

  @override
  String get showFavoritesButton => 'Shfaq butonin e të preferuarave';

  @override
  String get showLiveTvButton => 'Show Live TV Button';

  @override
  String get showDownloadsButton => 'Show Downloads Button';

  @override
  String get showLibrariesInButton => 'Shfaq bibliotekat në shiritin e veglave';

  @override
  String get showLibrariesIndividually => 'Show Libraries Individually';

  @override
  String get showLibrariesIndividuallySubtitle =>
      'Show each library as its own button in the navigation bar instead of in the Libraries menu';

  @override
  String get navbarAlwaysExpanded =>
      'Shfaq gjithmonë etiketat e shiritit të navigimit';

  @override
  String get showSeerrButton => 'Shfaq butonin Seerr';

  @override
  String get navbarOpacity => 'Opaciteti i Navbarit';

  @override
  String get navbarColor => 'Ngjyra e shiritit të navigimit';

  @override
  String get mediaBarOverlayColor => 'Overlay Color';

  @override
  String get mediaBarOverlayOpacity => 'Overlay Opacity';

  @override
  String get gray => 'Gri';

  @override
  String get darkBlue => 'Blu e errët';

  @override
  String get purple => 'Vjollcë';

  @override
  String get teal => 'Gurkali';

  @override
  String get navy => 'Marina';

  @override
  String get charcoal => 'qymyr druri';

  @override
  String get brown => 'Kafe';

  @override
  String get darkRed => 'E kuqe e errët';

  @override
  String get darkGreen => 'Jeshile e errët';

  @override
  String get slate => 'Rrasë';

  @override
  String get indigo => 'Lejla';

  @override
  String get libraryDisplay => 'Ekrani i bibliotekës';

  @override
  String get posterLabel => 'Poster';

  @override
  String get thumbnailLabel => 'Miniatura';

  @override
  String get bannerLabel => 'Baner';

  @override
  String get overridePerLibrarySettings => 'Anuloni cilësimet për bibliotekë';

  @override
  String get applyImageTypeToAllLibraries =>
      'Aplikoni llojin e imazhit në të gjitha bibliotekat';

  @override
  String get multiServerLibraries => 'Bibliotekat me shumë serverë';

  @override
  String get showLibrariesFromAllServers =>
      'Shfaq bibliotekat nga të gjithë serverët e lidhur';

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
  String get libraryStyleClassic => 'Klasik';

  @override
  String get libraryStyleModern => 'Moderne';

  @override
  String get libraryStyleDocked => 'Docked';

  @override
  String get bookLibraryStyle => 'Book Library Style';

  @override
  String get bookLibraryStyleDescription =>
      'Classic is the original shelves under a featured title. Reading Room leads with what you\'re reading on large cards. Bookstore browses the whole library in a grid.';

  @override
  String get bookLibraryStyleClassic => 'Klasik';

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
  String get musicLibraryStyleClassic => 'Klasik';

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
  String get groupItemsIntoCollections => 'Grupo artikujt në koleksione';

  @override
  String get hideCollectionAssociatedItems =>
      'Fshih artikujt e bibliotekës të lidhur me koleksionin gjatë shfletimit të bibliotekave';

  @override
  String get groupItemsIntoCollectionsDialogTitle =>
      'Njoftim për grupimin e bibliotekës';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'Për të përdorur këtë cilësim, sigurohuni që cilësimet e bibliotekës \"Grupo filmat në koleksione\" dhe/ose \"Grupo serialet në koleksione\" të jenë aktivizuar te cilësimet e Shfaqjes së bibliotekës tuaj në serverin tuaj Jellyfin ose Emby.';

  @override
  String get libraryVisibility => 'Dukshmëria e Bibliotekës';

  @override
  String get libraryVisibilityDescription =>
      'Ndrysho dukshmërinë e faqes kryesore për bibliotekë. Rinisni Moonfin që ndryshimet të hyjnë në fuqi.';

  @override
  String get showInNavigation => 'Shfaq në navigacion';

  @override
  String get showInLatestMedia => 'Shfaq në mediat e fundit';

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
  String get sourceLibraries => 'Bibliotekat burimore';

  @override
  String get sourceCollections => 'Koleksionet e Burimeve';

  @override
  String get excludedGenres => 'Zhanret e përjashtuara';

  @override
  String get selectAll => 'Zgjidhni Të gjitha';

  @override
  String itemsSelected(int count) {
    return '$count të zgjedhur';
  }

  @override
  String get mediaBar => 'Bar Media';

  @override
  String get mediaSources => 'Burimet e Medias';

  @override
  String get behavior => 'Sjellja';

  @override
  String get seconds => 'sekonda';

  @override
  String get mediaBarMode => 'Stili i shiritit mediatik';

  @override
  String get mediaBarModeDescription =>
      'Zgjidhni midis stileve të ndryshme të shiritit të medias ose çaktivizoni shiritin e medias';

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
  String get mediaBarModeOff => 'Fikur';

  @override
  String get mediaBarModeBookshelf => 'Bookshelf';

  @override
  String get mediaBarModeGallery => 'Gallery';

  @override
  String get mediaBarModeBanner => 'Baner';

  @override
  String get mediaBarModeAya => 'Aya';

  @override
  String get enableMediaBar => 'Aktivizo shiritin e medias';

  @override
  String get showFeaturedContentSlideshow =>
      'Shfaq paraqitjen e përmbajtjes së veçuar në shtëpi';

  @override
  String get contentType => 'Lloji i përmbajtjes';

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
      'Data e shtimit (Më të rejat në fillim)';

  @override
  String get mediaBarSortDateAddedOldest =>
      'Data e shtimit (Më të vjetrat në fillim)';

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
  String get moviesAndTvShows => 'Filma dhe shfaqje televizive';

  @override
  String get moviesOnly => 'Vetëm filma';

  @override
  String get tvShowsOnly => 'Vetëm shfaqje televizive';

  @override
  String get itemCount => 'Numri i artikujve';

  @override
  String get noneSelected => 'Asnjë i zgjedhur';

  @override
  String get noneExcluded => 'Asnjë i përjashtuar';

  @override
  String get autoAdvance => 'Përparimi automatik';

  @override
  String get autoAdvanceSlides => 'Kaloni automatikisht te rrëshqitja tjetër';

  @override
  String get autoAdvanceInterval => 'Intervali i avancimit automatik';

  @override
  String get trailerPreview => 'Pamja paraprake e trailerit';

  @override
  String get autoPlayTrailers =>
      'Luaj automatikisht rimorkio në shiritin e medias pas 3 sekondash';

  @override
  String get trailerAudio => 'Audioja e trailerit';

  @override
  String get enableTrailerAudio =>
      'Aktivizo audion për trailerët në shiritin e medias';

  @override
  String get trailerVolume => 'Trailer Volume';

  @override
  String get trailerVolumeDescription => 'How loud media bar trailers play';

  @override
  String get trailerCaptions => 'Trailer Captions';

  @override
  String get trailerCaptionsDescription => 'Show captions on YouTube trailers';

  @override
  String get episodePreview => 'Pamja paraprake e episodit';

  @override
  String get mediaPreview => 'Paraafishimi i medias';

  @override
  String get episodePreviewDescription =>
      'Luaj një pamje paraprake prej 30 sekondash në kartat e fokusuara, të pezulluara ose të shtypura gjatë';

  @override
  String get mediaPreviewDescription =>
      'Luaj një pamje paraprake prej 30 sekondash në kartat e fokusuara, të pezulluara ose të shtypura gjatë';

  @override
  String get previewAudio => 'Parashikimi i audios';

  @override
  String get enablePreviewAudio =>
      'Aktivizo audion për pamjet paraprake të trailerit dhe episodit';

  @override
  String get previewVolume => 'Preview Volume';

  @override
  String get previewVolumeDescription =>
      'How loud media previews on cards play';

  @override
  String get latestMedia => 'Mediat e fundit';

  @override
  String get recentlyReleased => 'Lëshuar së fundi';

  @override
  String get recentlyReleasedSeriesType => 'Recently Released Series Sort By';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Sort Recently Released Series home rows by series, latest season, or latest episode air date';

  @override
  String get myMedia => 'Media ime';

  @override
  String get myMediaSmall => 'Media ime (e vogël)';

  @override
  String get continueWatching => 'Vazhdo Shikimi';

  @override
  String get resumeAudio => 'Rifillo Audio';

  @override
  String get resumeBooks => 'Librat e rinisë';

  @override
  String get activeRecordings => 'Regjistrimet aktive';

  @override
  String get playlists => 'Listat e luajtjes';

  @override
  String get liveTV => 'TV drejtpërdrejt';

  @override
  String get favoriteChannels => 'Favorite Channels';

  @override
  String get resetToDefaults => 'Rivendos në standardet';

  @override
  String get homeRowPosterSize => 'Madhësia e posterit të rreshtit të shtëpisë';

  @override
  String get configureImageTypeForEachRow =>
      'Konfiguro llojin e imazhit për çdo rresht bazë të aktivizuar';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'Bashkoni Vazhdo shikimin dhe Më pas';

  @override
  String get combineBothRows =>
      'Kombinoni të dy rreshtat në një seksion të vetëm shtëpiak';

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
  String get fullScreenRows => 'Rreshtat e zgjeruar të kreut';

  @override
  String get fullScreenRowsDescription =>
      'Kufizo rreshtat e kreut në 1 rresht për ekran';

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
  String get homeRowsExternalLists => 'Lista të jashtme';

  @override
  String get homeRowsStreamingServices => 'Streaming Services';

  @override
  String get perRowSettings => 'Cilësimet për rresht';

  @override
  String get autoLogin => 'Hyrja automatike';

  @override
  String get lastUser => 'Përdoruesi i fundit';

  @override
  String get currentUser => 'Përdoruesi aktual';

  @override
  String get alwaysAuthenticate => 'Autentifiko gjithmonë';

  @override
  String get requirePasswordWithToken =>
      'Kërkoni fjalëkalim edhe me token të ruajtur';

  @override
  String get confirmExit => 'Konfirmo Daljen';

  @override
  String get showConfirmationBeforeExiting =>
      'Shfaq konfirmimin përpara se të dalësh';

  @override
  String get blockContentWithRatings =>
      'Blloko përmbajtjen me vlerësimet e mëposhtme:';

  @override
  String get noContentRatingsFound =>
      'Ende nuk u gjet asnjë vlerësim i përmbajtjes në këtë server.';

  @override
  String get couldNotLoadServerRatings =>
      'Vlerësimet e serverit nuk mund të ngarkoheshin. Po shfaqen vetëm vlerësimet e ruajtura.';

  @override
  String get couldNotRefreshRatings =>
      'Vlerësimet nuk mund të rifreskoheshin nga serveri. Po shfaqen vlerësimet e ruajtura.';

  @override
  String get enablePinCode => 'Aktivizo kodin PIN';

  @override
  String get pinSynced => 'PIN synced';

  @override
  String get pinResetFailed =>
      'The PIN on the server could not be cleared. If it is still set, ask a server administrator to remove it.';

  @override
  String get requirePinToAccess =>
      'Kërkoni një PIN për të hyrë në llogarinë tuaj';

  @override
  String get changePin => 'Ndrysho PIN-in';

  @override
  String get setNewPinCode => 'Vendosni një kod të ri PIN';

  @override
  String get removePin => 'Hiq kodin PIN';

  @override
  String get removePinProtection => 'Hiq mbrojtjen e kodit PIN';

  @override
  String get screensaver => 'Mbrojtësi i ekranit';

  @override
  String get inAppScreensaver => 'Mbrojtësi i ekranit brenda aplikacionit';

  @override
  String get enableBuiltInScreensaver =>
      'Aktivizo mbrojtësin e integruar të ekranit';

  @override
  String get mode => 'Modaliteti';

  @override
  String get libraryArt => 'Arti i Bibliotekës';

  @override
  String get logo => 'Logoja';

  @override
  String get clock => 'Ora';

  @override
  String get timeout => 'Kohëzgjatja';

  @override
  String minutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get dimmingLevel => 'Niveli i zbehjes';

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
  String get maxAgeRating => 'Vlerësimi maksimal i moshës';

  @override
  String get any => 'Çdo';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'Kërkoni vlerësim të moshës';

  @override
  String get onlyShowRatedContent => 'Shfaq vetëm përmbajtje të vlerësuara';

  @override
  String get displayClockDuringScreensaver =>
      'Shfaq orën gjatë ruajtjes së ekranit';

  @override
  String get clockModeStatic => 'Statik';

  @override
  String get clockModeBouncing => 'Kërcyes';

  @override
  String get screensaverGeneralSettings => 'Cilësimet e përgjithshme';

  @override
  String get screensaverVisualComponents => 'Visual Components';

  @override
  String get screensaverLibraryContent => 'Library Content';

  @override
  String get screensaverBackdrop => 'Sfondi';

  @override
  String get screensaverBackdropBlack => 'E zezë';

  @override
  String get screensaverBackdropMoonfin => 'Moonfin';

  @override
  String get screensaverBackdropCalm => 'Calm';

  @override
  String get screensaverBackdropNeonPulse => 'Pulsi neoni';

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
  String get rottenTomatoesCritics => 'Domate të kalbura (Kritikë)';

  @override
  String get rottenTomatoesAudience => 'Domate të kalbura (Audiencë)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'Metakritike';

  @override
  String get metacriticUser => 'Metacritic (Përdorues)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'Kuti letrash';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'AniList';

  @override
  String get communityRating => 'Vlerësimi i Komunitetit';

  @override
  String get ratings => 'Vlerësimet';

  @override
  String get additionalRatings => 'Vlerësime Shtesë';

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
  String get showMdbListAndTmdbRatings => 'Shfaq vlerësimet MDBList dhe TMDB';

  @override
  String get ratingLabels => 'Etiketat e vlerësimit';

  @override
  String get showLabelsNextToIcons =>
      'Shfaq etiketat pranë ikonave të vlerësimit';

  @override
  String get ratingBadges => 'Distinktivët e vlerësimit';

  @override
  String get showDecorativeBadges =>
      'Shfaq distinktivët dekorativë pas vlerësimeve';

  @override
  String get episodeRatings => 'Vlerësimet e Episodit';

  @override
  String get showRatingsOnEpisodes =>
      'Shfaq vlerësimet për episodet individuale';

  @override
  String get ratingSources => 'Burimet e vlerësimit';

  @override
  String get ratingSourcesDescription =>
      'Aktivizo dhe rirendit burimet e vlerësimit të shfaqura në të gjithë aplikacionin';

  @override
  String get pluginDetected => 'U zbulua shtojca';

  @override
  String get pluginNotDetected => 'Shtojca nuk u zbulua';

  @override
  String get pluginNotDetectedDescription =>
      'Shtojca e serverit nuk është zbuluar aktualisht. Cilësimet lokale përdorin ende vlerat e tyre të ruajtura ose parazgjedhjet e integruara.';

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
  String get recentRequests => 'Kërkesat e fundit';

  @override
  String get recentlyAdded => 'Shtuar së fundi';

  @override
  String get trending => 'Në trend';

  @override
  String get popularMovies => 'Filma të njohur';

  @override
  String get movieGenres => 'Zhanret e filmit';

  @override
  String get upcomingMovies => 'Filmat e ardhshëm';

  @override
  String get studios => 'Studiot';

  @override
  String get popularSeries => 'Seri e njohur';

  @override
  String get seriesGenres => 'Zhanret e serialeve';

  @override
  String get upcomingSeries => 'Seria e ardhshme';

  @override
  String get networks => 'Rrjetet';

  @override
  String get tags => 'Etiketat';

  @override
  String get genresAndTags => 'Genres and Tags';

  @override
  String get seerrDiscoveryRows => 'Rreshtat e zbulimit Seerr';

  @override
  String get seerrDiscoverSliders => 'Seerr Discover Sliders';

  @override
  String get yourWatchlist => 'Your Watchlist';

  @override
  String get resetRowsToDefaults => 'Rivendosni rreshtat në parazgjedhje';

  @override
  String get enableSeerr => 'Aktivizo Seerr';

  @override
  String get showSeerrInNavigation =>
      'Shfaq Seerr në navigim (kërkon shtojcën e serverit)';

  @override
  String get seerrUnavailable =>
      'Nuk ofrohet sepse mbështetja për Seerr në shtojcën e serverit është e çaktivizuar.';

  @override
  String get nsfwFilter => 'Filtri NSFW';

  @override
  String get hideAdultContent => 'Fshih përmbajtjen për të rritur në rezultate';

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
  String get seerrNotificationsSection => 'Njoftimet';

  @override
  String get seerrNotifyNewRequestsTitle => 'Njoftime për kërkesa të reja';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'Njoftomë kur dikush dërgon një kërkesë';

  @override
  String get seerrNotifyLibraryAddedTitle => 'Përditësime të kërkesave';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'Të miratuara, të refuzuara dhe të shtuara në bibliotekën tuaj';

  @override
  String get seerrNotifyIssuesTitle => 'Përditësime të problemeve';

  @override
  String get seerrNotifyIssuesSubtitle =>
      'Probleme të reja, përgjigje dhe zgjidhje';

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
  String get notificationsTitle => 'Njoftimet';

  @override
  String get notificationsSettingsSubtitle =>
      'Alerts from your server, quiet hours, and history';

  @override
  String get notificationsSeerrLink =>
      'Choose which request, issue, and library alerts you get';

  @override
  String get notificationsLibrarySection => 'Biblioteka';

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
  String get notificationsRecordings => 'Regjistrimet';

  @override
  String get notificationsRecordingsSubtitle =>
      'When a recording you scheduled finishes or fails';

  @override
  String get notificationsOtherSection => 'Të tjera';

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
  String get notificationChannelGeneral => 'Të përgjithshme';

  @override
  String get notificationChannelRequests => 'New requests';

  @override
  String get notificationChannelRequestUpdates => 'Request updates';

  @override
  String get notificationChannelIssues => 'Problemet';

  @override
  String get notificationChannelNewMedia => 'New media';

  @override
  String get notificationChannelReminders => 'Reminders';

  @override
  String get notificationChannelMessages => 'Server messages';

  @override
  String get notificationChannelWatchParty => 'Watch parties';

  @override
  String get notificationChannelRecordings => 'Regjistrimet';

  @override
  String loggedInAs(String username) {
    return 'I identifikuar si: $username';
  }

  @override
  String get discoverRows => 'Faqja e zbulimit Seerr';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Aktivizo rreshtat që dëshiron të shohësh në faqen kryesore të Seerr. Tërhiq për t\'i rirenditur. Renditja e personalizuar sinkronizohet me Moonbase.';

  @override
  String get discoverRowsDescription =>
      'Aktivizo rreshtat që dëshiron të shohësh në faqen kryesore të Seerr. Tërhiq për t\'i rirenditur. Renditja e personalizuar sinkronizohet me Moonbase.';

  @override
  String get enabled => 'Aktivizuar';

  @override
  String get hidden => 'I fshehur';

  @override
  String get aboutTitle => 'Rreth';

  @override
  String versionValue(String version) {
    return 'Versioni $version';
  }

  @override
  String get openSourceLicenses => 'Licencat me burim të hapur';

  @override
  String get sourceCode => 'Kodi burimor';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'Kontrolloni për përditësime tani';

  @override
  String get checksLatestDesktopRelease =>
      'Kontrollon versionin më të fundit të desktopit për këtë platformë';

  @override
  String get youAreUpToDate => 'Ju jeni të përditësuar.';

  @override
  String get couldNotCheckForUpdates =>
      'Nuk mund të kontrollohej për përditësime për momentin.';

  @override
  String get noCompatibleUpdate =>
      'Nuk u gjet asnjë paketë përditësuese e përputhshme për këtë platformë.';

  @override
  String get updateChecksNotSupported =>
      'Kontrollet e përditësimit nuk mbështeten në këtë platformë.';

  @override
  String get updateNotificationsDisabled =>
      'Njoftimet e përditësimit janë çaktivizuar.';

  @override
  String get pleaseWaitBeforeChecking =>
      'Ju lutemi prisni përpara se të kontrolloni përsëri.';

  @override
  String get latestUpdateAlreadyShown => 'Përditësimi i fundit u shfaq tashmë.';

  @override
  String get updateAvailable => 'Ofrohet përditësim.';

  @override
  String updateAvailableVersion(String version) {
    return 'Përditësim i disponueshëm: v$version';
  }

  @override
  String get updateNotifications => 'Përditëso Njoftimet';

  @override
  String get showWhenUpdatesAvailable =>
      'Trego kur përditësimet janë të disponueshme';

  @override
  String updateAvailableTitle(String version) {
    return 'v$version është i disponueshëm';
  }

  @override
  String get readReleaseNotes => 'Lexoni shënimet e publikimit';

  @override
  String get downloadingUpdate => 'Po shkarkon përditësimin...';

  @override
  String get updateDownloadFailed =>
      'Shkarkimi i përditësimit dështoi. Ju lutemi provoni përsëri.';

  @override
  String get openReleasesPage => 'Hapni faqen e publikimeve';

  @override
  String get navigation => 'Navigimi';

  @override
  String get watchedIndicatorsBackdrops => 'Treguesit e shikuar, sfondet';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'Ngjyra e fokusit, treguesit e shikuar, sfondet';

  @override
  String get navbarStyleToolbarAppearance =>
      'Stili i shiritit navigues, butonat e shiritit të veglave, pamja';

  @override
  String get featuredContentAppearance => 'Përmbajtja e veçuar, pamja';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'Kufiri i memories së fshehtë të imazheve';

  @override
  String get clearImageCache => 'Pastro memorien e fshehtë të imazheve';

  @override
  String get imageCacheCleared => 'Memoria e fshehtë e imazheve u pastrua';

  @override
  String get clear => 'Pastro';

  @override
  String get browse => 'Shfletoni';

  @override
  String get noResults => 'Nuk ka rezultate';

  @override
  String get seerrAvailableStatus => 'Në dispozicion';

  @override
  String get seerrRequestedStatus => 'Kërkuar';

  @override
  String get seerrDownloading => 'Po shkarkohet';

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
    return 'Po shkarkohet · $percent%';
  }

  @override
  String get seerrImportingStatus => 'Po importohet';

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
    return '$count Artikuj';
  }

  @override
  String get seerrSettings => 'Cilësimet e Seerr';

  @override
  String get requestMore => 'Kërkoni më shumë';

  @override
  String get requestMore4k => 'Request More in 4K';

  @override
  String get request => 'Kërkesa';

  @override
  String get request4k => 'Request 4K';

  @override
  String get requested4k => '4K Requested';

  @override
  String get cancelRequest => 'Anulo Kërkesën';

  @override
  String get cancelRequest4k => 'Cancel 4K Request';

  @override
  String get playInMoonfin => 'Luaj në Moonfin';

  @override
  String get requestedByLabel => 'Requested by';

  @override
  String requestedByName(String name) {
    return 'Kërkuar nga $name';
  }

  @override
  String get manageRequests => 'Manage Requests';

  @override
  String get watchlist => 'Watchlist';

  @override
  String get onWatchlist => 'On Watchlist';

  @override
  String get approve => 'Mirato';

  @override
  String get declineAction => 'Rënia';

  @override
  String get similar => 'Të ngjashme';

  @override
  String get recommendations => 'Rekomandime';

  @override
  String cancelRequestForTitle(String title) {
    return 'Të anulohet kërkesa për \"$title\"?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return 'Të anulohen $count kërkesa për \"$title\"?';
  }

  @override
  String get keep => 'Mbaj';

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
      'Artikulli nuk u gjet në bibliotekën tuaj Moonfin';

  @override
  String get errorSearchingLibrary => 'Gabim gjatë kërkimit të bibliotekës';

  @override
  String budgetAmount(String amount) {
    return 'Buxheti: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'Të ardhurat: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return 'Kërko $type';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Request 4K $type';
  }

  @override
  String get submitRequest => 'Paraqisni Kërkesën';

  @override
  String get allSeasons => 'Të gjitha stinët';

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
  String get advancedOptions => 'Opsione të avancuara';

  @override
  String get noServiceServersConfigured =>
      'Asnjë server shërbimi nuk është konfiguruar';

  @override
  String get server => 'Serveri';

  @override
  String get qualityProfile => 'Profili i cilësisë';

  @override
  String get rootFolder => 'Dosja rrënjësore';

  @override
  String get showMore => 'Shfaq më shumë';

  @override
  String get appearances => 'Paraqitjet';

  @override
  String get crewSection => 'Ekuipazhi';

  @override
  String get noRequests => 'Asnjë kërkesë';

  @override
  String get pendingStatus => 'Në pritje';

  @override
  String get declinedStatus => 'Refuzuar';

  @override
  String get partiallyAvailable => 'Pjesërisht e disponueshme';

  @override
  String get downloadingStatus => 'Po shkarkohet';

  @override
  String get approvedStatus => 'Miratuar';

  @override
  String get notRequestedStatus => 'Nuk kërkohet';

  @override
  String get blocklistedStatus => 'Në listën e bllokuar';

  @override
  String get deletedStatus => 'Fshirë';

  @override
  String get failedStatus => 'Dështoi';

  @override
  String get processingStatus => 'Në përpunim';

  @override
  String modifiedByName(String name) {
    return 'Modifikuar nga $name';
  }

  @override
  String get completedStatus => 'Përfunduar';

  @override
  String get requestErrorDuplicate => 'Ky titull është kërkuar tashmë';

  @override
  String get requestErrorQuota => 'U arrit kufiri i kërkesave';

  @override
  String get requestErrorBlocklisted => 'Ky titull është në listën e bllokuar';

  @override
  String get requestErrorNoSeasons =>
      'Nuk ka mbetur asnjë sezon për të kërkuar';

  @override
  String get requestErrorPermission => 'Nuk keni leje për ta bërë këtë kërkesë';

  @override
  String get seerrRequestsTitle => 'Kërkesat';

  @override
  String get seerrIssuesTitle => 'Problemet';

  @override
  String get sortNewest => 'Më të rejat';

  @override
  String get sortLastModified => 'Modifikuar së fundmi';

  @override
  String get noIssues => 'Asnjë problem';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return 'Kanë mbetur $remaining nga $limit kërkesa filmash';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return 'Kanë mbetur $remaining nga $limit kërkesa sezonesh';
  }

  @override
  String partOfCollectionName(String name) {
    return 'Pjesë e $name';
  }

  @override
  String get viewCollection => 'Shiko koleksionin';

  @override
  String get requestCollection => 'Kërko koleksionin';

  @override
  String requestMoviesCount(int count) {
    return 'Kërko $count filma';
  }

  @override
  String requestingProgress(int current, int total) {
    return 'Po kërkohet $current nga $total...';
  }

  @override
  String requestedMoviesCount(int count) {
    return 'U kërkuan $count filma';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return 'U kërkuan $ok nga $total filma';
  }

  @override
  String get reportIssue => 'Raporto problem';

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
  String get whatsWrong => 'Cili është problemi?';

  @override
  String get allEpisodes => 'Të gjitha episodet';

  @override
  String get episode => 'Episodi';

  @override
  String get openStatus => 'E hapur';

  @override
  String get resolvedStatus => 'I zgjidhur';

  @override
  String get resolveAction => 'Zgjidh';

  @override
  String get reopenAction => 'Rihap';

  @override
  String reportedByName(String name) {
    return 'Raportuar nga $name';
  }

  @override
  String commentsCount(int count) {
    return '$count komente';
  }

  @override
  String get addComment => 'Shto një koment';

  @override
  String get deleteIssueConfirm => 'Të fshihet ky problem?';

  @override
  String get submitReport => 'Dërgo raportin';

  @override
  String get tmdbScore => 'Rezultati i TMDB';

  @override
  String get releaseDateLabel => 'Data e publikimit';

  @override
  String get firstAirDateLabel => 'Data e parë e transmetimit';

  @override
  String get revenueLabel => 'Të ardhurat';

  @override
  String get runtimeLabel => 'Koha e ekzekutimit';

  @override
  String get budgetLabel => 'Buxheti';

  @override
  String get originalLanguageLabel => 'Gjuha origjinale';

  @override
  String get seasonsLabel => 'Sezonet';

  @override
  String get episodesLabel => 'Episodet';

  @override
  String get access => 'Qasja';

  @override
  String get add => 'Shto';

  @override
  String get address => 'Adresa';

  @override
  String get analytics => 'Analiza';

  @override
  String get catalog => 'Katalogu';

  @override
  String get content => 'përmbajtja';

  @override
  String get copy => 'Kopjo';

  @override
  String get create => 'Krijo';

  @override
  String get disable => 'Çaktivizo';

  @override
  String get done => 'U krye';

  @override
  String get edit => 'Redakto';

  @override
  String get encoding => 'Kodimi';

  @override
  String get error => 'Gabim';

  @override
  String get forward => 'Përpara';

  @override
  String get general => 'Të përgjithshme';

  @override
  String get go => 'Shkoni';

  @override
  String get install => 'Instaloni';

  @override
  String get installed => 'Instaluar';

  @override
  String get interval => 'Intervali';

  @override
  String get name => 'Emri';

  @override
  String get networking => 'Rrjetëzimi';

  @override
  String get next => 'Tjetra';

  @override
  String get path => 'Rruga';

  @override
  String get paused => 'Në pauzë';

  @override
  String get permissions => 'Lejet';

  @override
  String get processing => 'Përpunimi';

  @override
  String get profile => 'Profili';

  @override
  String get provider => 'Ofruesi';

  @override
  String get refresh => 'Rifresko';

  @override
  String get remote => 'Telekomanda';

  @override
  String get rename => 'Riemërto';

  @override
  String get revoke => 'Revoko';

  @override
  String get role => 'Roli';

  @override
  String get root => 'Rrënja';

  @override
  String get run => 'Vraponi';

  @override
  String get search => 'Kërko';

  @override
  String get select => 'Zgjidhni';

  @override
  String get send => 'Dërgo';

  @override
  String get sessions => 'Sesionet';

  @override
  String get set => 'Set';

  @override
  String get status => 'Statusi';

  @override
  String get stop => 'Ndalo';

  @override
  String get streaming => 'Transmetim';

  @override
  String get time => 'Koha';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'Çinstaloni';

  @override
  String get up => 'Lart';

  @override
  String get update => 'Përditëso';

  @override
  String get upload => 'Ngarko';

  @override
  String get unmute => 'Hiq zërin';

  @override
  String get mute => 'Pa zë';

  @override
  String get branding => 'Markimi';

  @override
  String get adminDrawerDashboard => 'Paneli';

  @override
  String get adminDrawerAnalytics => 'Analiza';

  @override
  String get adminDrawerSettings => 'Cilësimet';

  @override
  String get adminDrawerBranding => 'Markimi';

  @override
  String get adminDrawerUsers => 'Përdoruesit';

  @override
  String get adminDrawerLibraries => 'Bibliotekat';

  @override
  String get adminDrawerDisplay => 'Shfaqja';

  @override
  String get adminDrawerMetadata => 'Metadata';

  @override
  String get adminDrawerNfo => 'Cilësimet NFO';

  @override
  String get adminDrawerTranscoding => 'Transkodimi';

  @override
  String get adminDrawerResume => 'Vazhdo';

  @override
  String get adminDrawerStreaming => 'Transmetim';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'Pajisjet';

  @override
  String get adminDrawerActivity => 'Aktiviteti';

  @override
  String get adminDrawerNetworking => 'Rrjetëzimi';

  @override
  String get adminDrawerApiKeys => 'Çelësat API';

  @override
  String get adminDrawerBackups => 'Rezervimet';

  @override
  String get adminDrawerLogs => 'Regjistrat';

  @override
  String get adminDrawerScheduledTasks => 'Detyrat e planifikuara';

  @override
  String get adminDrawerPlugins => 'Shtojcat';

  @override
  String get adminDrawerRepositories => 'Depot';

  @override
  String get adminDrawerLiveTv => 'TV drejtpërdrejt';

  @override
  String get adminExitTooltip => 'Dil nga administratori';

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
  String get adminEmbyConnect => 'Emby Lidhu';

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
  String get adminTranscodingHwaAdvanced => 'Të avancuara';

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
  String get adminExternalIdTypeBook => 'Libër';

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
  String get adminImageTypeMenu => 'Menyja';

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
  String get adminMetadataFieldArtists => 'Artistët';

  @override
  String get adminMetadataFieldAlbumArtists => 'Album artists';

  @override
  String get adminMetadataFieldAlbum => 'Albumi';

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
  String get adminMetadataSectionRatings => 'Vlerësimet';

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
  String get adminLiveTvTabRecordings => 'Regjistrimet';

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
  String get adminLogLevelNone => 'Asnjë';

  @override
  String get adminActivityAllUsers => 'All users';

  @override
  String adminTaskLastRan(String time, String duration) {
    return 'Last ran $time, taking $duration.';
  }

  @override
  String get adminTaskResultFailed => 'Dështoi';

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
  String get adminLogWatch => 'Shiko';

  @override
  String get adminLogStopWatching => 'Stop watching';

  @override
  String get adminPluginInstallConfirmTitle => 'Confirm plugin installation';

  @override
  String get adminPluginInstallDisclaimer =>
      'Installing a third party plugin carries risks. It may contain unstable or malicious code, and it can change at any time. Only install plugins from authors you trust, and know what they can do, such as query outside services, slow down library scans or add background work.';

  @override
  String get adminGroupOverview => 'Vështrim i përgjithshëm';

  @override
  String get adminGroupLibrary => 'Biblioteka';

  @override
  String get adminGroupPlayback => 'Riprodhimi';

  @override
  String get adminGroupPeople => 'Personat';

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
  String get adminDashboardLoadFailed =>
      'Ngarkimi i panelit të kontrollit dështoi';

  @override
  String get adminMediaOverview => 'Përmbledhje e mediave';

  @override
  String get adminMediaTotalsError =>
      'Totalet e mediave të serverit nuk mund të ngarkoheshin.';

  @override
  String get adminMediaOverviewSubtitle =>
      'Një lexim i shpejtë se sa përmbajtje ka në këtë server.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'Përditësime shtojcash të disponueshme: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'Shtojca që kërkojnë rinisje: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'Detyra të planifikuara që dështuan: $count';
  }

  @override
  String get analyticsMediaDistribution => 'Shpërndarja mediatike';

  @override
  String get analyticsVideoCodecs => 'Kodekët e videove';

  @override
  String get analyticsAudioCodecs => 'Kodekët audio';

  @override
  String get analyticsContainers => 'Kontejnerët';

  @override
  String get analyticsTopGenres => 'Zhanret kryesore';

  @override
  String get analyticsReleaseYears => 'Vitet e lëshimit';

  @override
  String get analyticsContentRatings => 'Vlerësimet e përmbajtjes';

  @override
  String get analyticsRuntimeBuckets => 'Kova për kohëzgjatje';

  @override
  String get analyticsFileFormats => 'Formatet e skedarëve';

  @override
  String get analyticsNoData => 'Nuk ka të dhëna të disponueshme.';

  @override
  String get adminServerInfo => 'Informacioni i Serverit';

  @override
  String get adminRestartPending => 'Rinis në pritje';

  @override
  String get adminServerPaths => 'Shtigjet e serverit';

  @override
  String get adminServerActions => 'Veprimet e serverit';

  @override
  String get adminRestartServer => 'Rinisni serverin';

  @override
  String get adminShutdownServer => 'Mbyllja e serverit';

  @override
  String get adminLibraryScanStarted => 'Skanimi i bibliotekës filloi';

  @override
  String errorGeneric(String error) {
    return 'Gabim: $error';
  }

  @override
  String get adminServerRebootInProgress =>
      'Rinisja e serverit në vazhdim e sipër';

  @override
  String get adminServerRebootMessage =>
      'Rinisja e serverit është në progres, ju lutemi rinisni Moonfin';

  @override
  String get adminActiveSessions => 'Seancat aktive';

  @override
  String get adminSessionsLoadFailed => 'Ngarkimi i seancave dështoi';

  @override
  String get adminNoActiveSessions => 'Nuk ka seanca aktive';

  @override
  String get adminRecentActivity => 'Aktiviteti i fundit';

  @override
  String get adminNoRecentActivity => 'Asnjë aktivitet i fundit';

  @override
  String adminCommandFailed(String error) {
    return 'Komanda dështoi: $error';
  }

  @override
  String get adminSendMessage => 'Dërgo Mesazh';

  @override
  String get adminMessageTextHint => 'Teksti i mesazhit';

  @override
  String get adminSetVolume => 'Vendos volumin';

  @override
  String get sessionPrev => 'Mëparshme';

  @override
  String get sessionRewind => 'Ktheje prapa';

  @override
  String get sessionForward => 'Përpara';

  @override
  String get sessionNext => 'Tjetra';

  @override
  String get sessionVolumeDown => 'Vëllimi -';

  @override
  String get sessionVolumeUp => 'Vol +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'Tani po luhet';

  @override
  String get volume => 'Volumi';

  @override
  String get actions => 'Veprimet';

  @override
  String get videoCodec => 'Kodiku i videos';

  @override
  String get audioCodec => 'Kodiku i audios';

  @override
  String get hwAccel => 'Përshpejtim HW';

  @override
  String get completion => 'Përfundimi';

  @override
  String get adminClearDates => 'Datat e qarta';

  @override
  String get adminActivitySeverityAll => 'Të gjitha nivelet';

  @override
  String get adminActivityDateRange => 'Intervali i datave';

  @override
  String adminActivityLoadFailed(String error) {
    return 'Ngarkimi i regjistrit të aktivitetit dështoi: $error';
  }

  @override
  String get adminNoActivityEntries => 'Nuk ka hyrje në aktivitet';

  @override
  String get adminEditDeviceName => 'Redakto emrin e pajisjes';

  @override
  String get adminCustomName => 'Emri i personalizuar';

  @override
  String get adminDeviceNameUpdated => 'Emri i pajisjes u përditësua';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'Përditësimi i pajisjes dështoi: $error';
  }

  @override
  String get adminDeleteDevice => 'Fshi pajisjen';

  @override
  String get adminDeviceDeleted => 'Pajisja u fshi';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'Fshirja e pajisjes dështoi: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'Të hiqet pajisja \"$name\"? Përdoruesi do të duhet të hyjë sërish në këtë pajisje.';
  }

  @override
  String get adminDeleteAllDevices => 'Fshi të gjitha pajisjet';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return 'Të hiqen $count pajisje? Përdoruesit e prekur do të duhet të hyjnë sërish. Pajisja juaj aktuale nuk preket.';
  }

  @override
  String get adminDevicesDeletedAll => 'Pajisjet u hoqën';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'U hoqën disa pajisje; $count nuk u hoqën dot.';
  }

  @override
  String get adminDevicesLoadFailed => 'Ngarkimi i pajisjeve dështoi';

  @override
  String get adminSearchDevices => 'Kërko pajisje';

  @override
  String get adminThisDevice => 'Kjo pajisje';

  @override
  String get adminEditName => 'Redakto emrin';

  @override
  String get adminLibrariesLoadFailed => 'Ngarkimi i bibliotekave dështoi';

  @override
  String get adminNoLibraries => 'Asnjë bibliotekë nuk është konfiguruar';

  @override
  String get adminScanAllLibraries => 'Skanoni të gjitha bibliotekat';

  @override
  String get adminAddLibrary => 'Shto bibliotekë';

  @override
  String adminScanFailed(String error) {
    return 'Nisja e skanimit dështoi: $error';
  }

  @override
  String get adminRenameLibrary => 'Riemërtoni Bibliotekën';

  @override
  String get adminNewName => 'Emri i ri';

  @override
  String adminLibraryRenamed(String name) {
    return 'Biblioteka u riemërtua në \"$name\"';
  }

  @override
  String adminRenameFailed(String error) {
    return 'Riemërtimi dështoi: $error';
  }

  @override
  String get adminDeleteLibrary => 'Fshi Bibliotekën';

  @override
  String adminLibraryDeleted(String name) {
    return 'Biblioteka \"$name\" u fshi';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'Fshirja e bibliotekës dështoi: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'Shtimi i shtegut dështoi: $error';
  }

  @override
  String get adminRemovePath => 'Hiq shtegun';

  @override
  String adminRemovePathConfirm(String path) {
    return 'Të hiqet \"$path\" nga kjo bibliotekë?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'Heqja e shtegut dështoi: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'Ngarkimi i bibliotekës dështoi';

  @override
  String get adminNoMediaPaths => 'Nuk janë konfiguruar shtigje mediatike';

  @override
  String get adminAddPath => 'Shto shtegun';

  @override
  String get adminBrowseFilesystem =>
      'Shfletoni sistemin e skedarëve të serverit:';

  @override
  String get adminPreferredMetadataLanguage =>
      'Gjuha e preferuar e meta të dhënave';

  @override
  String get adminMetadataLanguageHint => 'p.sh. en, de, fr';

  @override
  String get adminMetadataCountryCode => 'Kodi i shtetit të meta të dhënave';

  @override
  String get adminMetadataCountryHint => 'p.sh. SHBA, DE, FR';

  @override
  String get adminLibraryTabPaths => 'Shtigjet';

  @override
  String get adminLibraryTabOptions => 'Opsionet';

  @override
  String get adminLibraryTabDownloaders => 'Shkarkuesit';

  @override
  String get adminLibMetadataSavers => 'Ruajtësit e metadatave';

  @override
  String get adminLibSubtitleDownloaders => 'Shkarkuesit e titrave';

  @override
  String get adminLibLyricDownloaders => 'Shkarkuesit e teksteve';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'Shkarkuesit e metadatave: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'Marrësit e imazheve: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'Ky server nuk ofron asnjë shkarkues për këtë lloj biblioteke.';

  @override
  String get adminLibrarySectionGeneral => 'Të përgjithshme';

  @override
  String get adminLibrarySectionMetadata => 'Metadata';

  @override
  String get adminLibrarySectionEmbedded => 'Informacion i integruar';

  @override
  String get adminLibrarySectionSubtitles => 'Titrat';

  @override
  String get adminLibrarySectionImages => 'Imazhet';

  @override
  String get adminLibrarySectionSeries => 'Serialet';

  @override
  String get adminLibrarySectionMusic => 'Muzika';

  @override
  String get adminLibrarySectionMovies => 'Filmat';

  @override
  String get adminLibRealtimeMonitor => 'Aktivizo monitorimin në kohë reale';

  @override
  String get adminLibRealtimeMonitorHint =>
      'Zbulo ndryshimet e skedarëve dhe përpunoji automatikisht.';

  @override
  String get adminLibEnablePhotos => 'Shfaq fotot';

  @override
  String get adminLibSaveLocalMetadata => 'Ruaj grafikat në dosjet e medias';

  @override
  String get adminLibRefreshInterval => 'Rifreskim automatik i metadatave';

  @override
  String get adminLibRefreshNever => 'Asnjëherë';

  @override
  String get adminLibDefault => 'E parazgjedhur';

  @override
  String get adminLibDisplayTitle => 'Shfaqja';

  @override
  String get adminLibDisplaySection => 'Shfaqja e bibliotekës';

  @override
  String get adminLibFolderView =>
      'Shfaq një pamje dosjesh për të treguar dosjet e thjeshta të medias';

  @override
  String get adminLibSpecialsInSeasons =>
      'Shfaq specialet brenda sezoneve në të cilat u transmetuan';

  @override
  String get adminLibGroupMovies => 'Grupo filmat në koleksione';

  @override
  String get adminLibGroupShows => 'Grupo serialet në koleksione';

  @override
  String get adminLibExternalSuggestions =>
      'Shfaq përmbajtje të jashtme në sugjerime';

  @override
  String get adminLibDateAddedSection => 'Sjellja e datës së shtimit';

  @override
  String get adminLibDateAddedLabel => 'Përdor datën e shtimit nga';

  @override
  String get adminLibDateAddedImport => 'Data e skanimit në bibliotekë';

  @override
  String get adminLibDateAddedFile => 'Data e krijimit të skedarit';

  @override
  String get adminLibMetadataTitle => 'Metadata dhe imazhe';

  @override
  String get adminLibMetadataLangSection => 'Gjuha e parapëlqyer e metadatave';

  @override
  String get adminLibChaptersSection => 'Kapitujt';

  @override
  String get adminLibDummyChapterDuration =>
      'Kohëzgjatja e kapitujve fiktivë (sekonda)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'Gjatësia e kapitujve që gjenerohen për media që nuk ka. Vendos 0 për ta çaktivizuar.';

  @override
  String get adminLibChapterImageResolution =>
      'Rezolucioni i imazhit të kapitullit';

  @override
  String get adminLibNfoTitle => 'Cilësimet NFO';

  @override
  String get adminLibNfoHelp =>
      'Metadata NFO është e pajtueshme me Kodi dhe klientë të ngjashëm. Cilësimet zbatohen për të gjitha bibliotekat që ruajnë metadata NFO.';

  @override
  String get adminLibKodiUser =>
      'Përdoruesi për të cilin ruhen të dhënat e shikimit në skedarët NFO';

  @override
  String get adminLibSaveImagePaths =>
      'Ruaj shtigjet e imazheve brenda skedarëve NFO';

  @override
  String get adminLibPathSubstitution =>
      'Aktivizo zëvendësimin e shtegut për shtigjet e imazheve NFO';

  @override
  String get adminLibExtraThumbs =>
      'Kopjo imazhet extrafanart në një dosje extrathumbs';

  @override
  String get adminLibNone => 'Asnjë';

  @override
  String adminLibRefreshDays(int days) {
    return '$days ditë';
  }

  @override
  String get adminLibEmbeddedTitles => 'Përdor titujt e integruar';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'Përdor titujt e integruar për ekstrat';

  @override
  String get adminLibEmbeddedEpisodeInfos =>
      'Përdor informacionin e integruar të episodeve';

  @override
  String get adminLibAllowEmbeddedSubtitles => 'Lejo titrat e integruara';

  @override
  String get adminLibEmbeddedAllowAll => 'Lejo të gjitha';

  @override
  String get adminLibEmbeddedAllowText => 'Vetëm tekst';

  @override
  String get adminLibEmbeddedAllowImage => 'Vetëm imazh';

  @override
  String get adminLibEmbeddedAllowNone => 'Asnjë';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'Anashkalo shkarkimin nëse ka titra të integruara';

  @override
  String get adminLibSkipIfAudioMatches =>
      'Anashkalo shkarkimin nëse pista audio përputhet me gjuhën e shkarkimit';

  @override
  String get adminLibRequirePerfectMatch =>
      'Kërko një përputhje të përsosur të titrave';

  @override
  String get adminLibSaveSubtitlesWithMedia => 'Ruaj titrat në dosjet e medias';

  @override
  String get adminLibChapterImageExtraction => 'Nxirr imazhet e kapitujve';

  @override
  String get adminLibChapterImagesDuringScan =>
      'Nxirr imazhet e kapitujve gjatë skanimit të bibliotekës';

  @override
  String get adminLibTrickplayExtraction =>
      'Aktivizo nxjerrjen e imazheve Trickplay';

  @override
  String get adminLibTrickplayDuringScan =>
      'Nxirr imazhet Trickplay gjatë skanimit të bibliotekës';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'Ruaj imazhet Trickplay në dosjet e medias';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'Bashko automatikisht serialet që janë shpërndarë nëpër disa dosje';

  @override
  String get adminLibSeasonZeroName => 'Emri i shfaqjes së sezonit zero';

  @override
  String get adminLibLufsScan =>
      'Aktivizo skanimin LUFS për normalizimin e audios';

  @override
  String get adminLibPreferNonstandardArtist =>
      'Parapëlqe etiketën jostandarde të artistëve';

  @override
  String get adminLibAutoAddToCollection =>
      'Shto automatikisht filmat në koleksione';

  @override
  String get adminLibraryNameRequired => 'Kërkohet emri i bibliotekës';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'Krijimi i bibliotekës dështoi: $error';
  }

  @override
  String get adminLibraryName => 'Emri i bibliotekës';

  @override
  String get adminSelectedPaths => 'Shtigjet e zgjedhura:';

  @override
  String get adminCreateLibrary => 'Krijo Bibliotekë';

  @override
  String get paths => 'Shtigjet:';

  @override
  String get adminDisableUser => 'Çaktivizo Përdoruesin';

  @override
  String get adminEnableUser => 'Aktivizo Përdoruesin';

  @override
  String adminDisableUserConfirm(String name) {
    return 'Të çaktivizohet $name? Nuk do të mund të hyjë.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return 'Të aktivizohet $name? Do të mund të hyjë sërish.';
  }

  @override
  String adminUserDisabled(String name) {
    return 'Përdoruesi \"$name\" u çaktivizua';
  }

  @override
  String adminUserEnabled(String name) {
    return 'Përdoruesi \"$name\" u aktivizua';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'Përditësimi i politikës së përdoruesit dështoi: $error';
  }

  @override
  String get adminUsersLoadFailed => 'Ngarkimi i përdoruesve dështoi';

  @override
  String get adminSearchUsers => 'Kërkoni përdoruesit';

  @override
  String get adminEditUser => 'Redakto përdoruesin';

  @override
  String get adminAddUser => 'Shto përdorues';

  @override
  String adminUserCreateFailed(String error) {
    return 'Krijimi i përdoruesit dështoi: $error';
  }

  @override
  String get adminCreateUser => 'Krijo përdorues';

  @override
  String get adminPasswordOptional => 'Fjalëkalimi (opsionale)';

  @override
  String get adminUsernameRequired =>
      'Emri i përdoruesit nuk mund të jetë bosh';

  @override
  String adminSaveFailed(String error) {
    return 'Ruajtja dështoi: $error';
  }

  @override
  String get adminPasswordsMismatch => 'Fjalëkalimet nuk përputhen';

  @override
  String adminFailed(String error) {
    return 'Dështoi: $error';
  }

  @override
  String get adminUserLoadFailed => 'Ngarkimi i përdoruesit dështoi';

  @override
  String get adminDeleteUser => 'Fshi përdoruesin';

  @override
  String get admin => 'Administrator';

  @override
  String get adminFullAccessWarning =>
      'Administratorët kanë akses të plotë në server. Jepni me kujdes.';

  @override
  String get administrator => 'Administratori';

  @override
  String get adminHiddenUser => 'Përdorues i fshehur';

  @override
  String get adminAllowMediaPlayback => 'Lejo riprodhimin e medias';

  @override
  String get adminAllowAudioTranscoding => 'Lejo transkodimin e audios';

  @override
  String get adminAllowVideoTranscoding => 'Lejo transkodimin e videos';

  @override
  String get adminAllowRemuxing => 'Lejo ripërtëritjen';

  @override
  String get adminForceRemoteTranscoding =>
      'Forco transkodimin e burimit në distancë';

  @override
  String get adminAllowContentDownloading => 'Lejo shkarkimin e përmbajtjes';

  @override
  String get adminAllowPublicSharing => 'Lejo ndarjen publike';

  @override
  String get adminAllowRemoteControl =>
      'Lejo kontrollin në distancë të përdoruesve të tjerë';

  @override
  String get adminAllowSharedDeviceControl =>
      'Lejo kontrollin e pajisjes së përbashkët';

  @override
  String get adminAllowRemoteAccess => 'Lejo qasje në distancë';

  @override
  String get adminLeaveEmptyNoLimit => 'Lëreni bosh pa kufi';

  @override
  String get adminMaxActiveSessions => 'Maksimumi i seancave aktive';

  @override
  String get adminAllowLiveTvAccess => 'Lejo qasjen në TV drejtpërdrejt';

  @override
  String get adminAllowLiveTvManagement => 'Lejo menaxhimin e TV drejtpërdrejt';

  @override
  String get adminAllowCollectionManagement => 'Lejo menaxhimin e grumbullimit';

  @override
  String get adminAllowSubtitleManagement => 'Lejo menaxhimin e titrave';

  @override
  String get adminAllowLyricManagement => 'Lejo menaxhimin e lirikës';

  @override
  String get adminEnableAllLibraryAccess =>
      'Aktivizo qasjen në të gjitha bibliotekat';

  @override
  String get adminChangePassword => 'Ndrysho fjalëkalimin';

  @override
  String get adminNewPassword => 'Fjalëkalim i ri';

  @override
  String get adminConfirmPassword => 'Konfirmo fjalëkalimin';

  @override
  String get adminSetPassword => 'Vendosni fjalëkalimin';

  @override
  String get adminResetPassword => 'Rivendos fjalëkalimin';

  @override
  String get adminPasswordReset => 'Rivendosja e fjalëkalimit';

  @override
  String get adminPasswordUpdated => 'Fjalëkalimi u përditësua';

  @override
  String get adminUserSettings => 'Cilësimet e përdoruesit';

  @override
  String get adminLibraryAccess => 'Qasja në bibliotekë';

  @override
  String get adminEnableAllDevices => 'Aktivizo qasjen në të gjitha pajisjet';

  @override
  String get adminEnableAllChannels => 'Aktivizo qasjen në të gjitha kanalet';

  @override
  String get adminParentalControl => 'Kontrolli prindëror';

  @override
  String get adminMaxParentalRating =>
      'Klasifikimi maksimal prindëror i lejuar';

  @override
  String get adminMaxParentalRatingHint =>
      'Përmbajtja me klasifikim më të lartë do t\'i fshihet këtij përdoruesi.';

  @override
  String get adminParentalRatingNone => 'Asnjë';

  @override
  String get adminBlockUnratedItems =>
      'Blloko artikujt pa informacion klasifikimi ose me klasifikim të panjohur';

  @override
  String get adminUnratedBook => 'Libra';

  @override
  String get adminUnratedChannelContent => 'Kanale';

  @override
  String get adminUnratedLiveTvChannel => 'TV drejtpërdrejt';

  @override
  String get adminUnratedMovie => 'Filma';

  @override
  String get adminUnratedMusic => 'Muzikë';

  @override
  String get adminUnratedTrailer => 'Trailerat';

  @override
  String get adminUnratedSeries => 'Seriale';

  @override
  String get adminAccessSchedules => 'Oraret e aksesit';

  @override
  String get adminAccessSchedulesHint =>
      'Lejo aksesin vetëm gjatë orareve të planifikuara më poshtë. Aksesi lejohet gjatë gjithë ditës kur nuk është caktuar asnjë orar.';

  @override
  String get adminAddSchedule => 'Shto orar';

  @override
  String get adminScheduleDay => 'Dita';

  @override
  String get adminScheduleStart => 'Fillimi';

  @override
  String get adminScheduleEnd => 'Fundi';

  @override
  String get adminDayEveryday => 'Çdo ditë';

  @override
  String get adminDayWeekday => 'Ditë jave';

  @override
  String get adminDayWeekend => 'Fundjavë';

  @override
  String get adminDaySunday => 'E diel';

  @override
  String get adminDayMonday => 'E hënë';

  @override
  String get adminDayTuesday => 'E martë';

  @override
  String get adminDayWednesday => 'E mërkurë';

  @override
  String get adminDayThursday => 'E enjte';

  @override
  String get adminDayFriday => 'E premte';

  @override
  String get adminDaySaturday => 'E shtunë';

  @override
  String get adminAllowedTags => 'Etiketat e lejuara';

  @override
  String get adminAllowedTagsHint =>
      'Shfaqet vetëm përmbajtja me këto etiketa. Lëre bosh për të lejuar të gjitha.';

  @override
  String get adminBlockedTags => 'Etiketat e bllokuara';

  @override
  String get adminBlockedTagsHint =>
      'Përmbajtja me këto etiketa i fshihet këtij përdoruesi.';

  @override
  String get adminAddTag => 'Shto etiketë';

  @override
  String get adminAuthProvider => 'Ofruesi i vërtetimit';

  @override
  String get adminPasswordResetProvider =>
      'Ofruesi i rivendosjes së fjalëkalimit';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'Numri maksimal i tentativave të dështuara para bllokimit';

  @override
  String get adminLoginAttemptsHint =>
      'Vendos 0 për parazgjedhjen, ose -1 për të çaktivizuar bllokimin.';

  @override
  String get adminSyncPlayAccess => 'Aksesi në SyncPlay';

  @override
  String get adminSyncPlayCreateAndJoin =>
      'Lejo krijimin e grupeve dhe bashkimin me to';

  @override
  String get adminSyncPlayJoin => 'Lejo bashkimin me grupe';

  @override
  String get adminSyncPlayNone => 'Pa akses';

  @override
  String get adminContentDeletionFolders => 'Lejo fshirjen e përmbajtjes nga';

  @override
  String get adminResetPasswordWarning =>
      'Kjo do të heqë fjalëkalimin. Përdoruesi do të jetë në gjendje të identifikohet pa një fjalëkalim.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'Serveri ktheu HTTP $status';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'Jeni i sigurt që doni të fshini $name?';
  }

  @override
  String adminUserDeleted(String name) {
    return 'Përdoruesi \"$name\" u fshi';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'Fshirja e përdoruesit dështoi: $error';
  }

  @override
  String get adminCreateApiKey => 'Krijo çelësin API';

  @override
  String get adminAppName => 'Emri i aplikacionit';

  @override
  String get adminApiKeyCreated => 'U krijua çelësi API';

  @override
  String get adminApiKeyCreatedNoToken =>
      'Çelësi u krijua me sukses. Serveri nuk e ktheu tokenin. Kontrolloni çelësat API të serverit.';

  @override
  String get adminKeyCopied => 'Tasti u kopjua në kujtesën e fragmenteve';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'Krijimi i çelësit dështoi: $error';
  }

  @override
  String get adminKeyTokenMissing =>
      'Shenja kyçe mungon nga përgjigja e serverit';

  @override
  String get adminRevokeApiKey => 'Revoko çelësin e API-së';

  @override
  String adminRevokeKeyConfirm(String name) {
    return 'Të revokohet çelësi për $name?';
  }

  @override
  String get adminApiKeyRevoked => 'Çelësi API u anulua';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'Revokimi i çelësit dështoi: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'Ngarkimi i çelësave API dështoi';

  @override
  String get adminApiKeysTitle => 'Çelësat API';

  @override
  String get adminCreateKey => 'Krijo çelës';

  @override
  String get adminNoApiKeys => 'Nuk u gjetën çelësa API';

  @override
  String get adminUnknownApp => 'Aplikacion i panjohur';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'Token: $token\\nKrijuar: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'Krijo kopje rezervë';

  @override
  String get adminBackupDatabase => 'Baza e të dhënave';

  @override
  String get adminBackupDatabaseAlways => 'Përfshihet gjithmonë';

  @override
  String get adminBackupMetadata => 'Metadata';

  @override
  String get adminBackupSubtitles => 'Titrat';

  @override
  String get adminBackupTrickplay => 'Imazhet Trickplay';

  @override
  String get adminCreatingBackup => 'Po krijon kopje rezervë...';

  @override
  String get adminBackupCreated => 'Rezervimi u krijua me sukses';

  @override
  String adminBackupCreateFailed(String error) {
    return 'Krijimi i kopjes rezervë dështoi: $error';
  }

  @override
  String get adminBackupPathMissing =>
      'Mungon rruga rezervë në përgjigjen e serverit';

  @override
  String adminBackupManifest(String name) {
    return 'Manifesti: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'Ngarkimi i manifestit dështoi: $error';
  }

  @override
  String get adminConfirmRestore => 'Konfirmo Restore';

  @override
  String get adminRestoringBackup => 'Po restaurohet rezervimi...';

  @override
  String adminRestoreFailed(String error) {
    return 'Rikthimi i kopjes rezervë dështoi: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'Ngarkimi i kopjeve rezervë dështoi';

  @override
  String get adminCreateBackup => 'Krijo kopje rezervë';

  @override
  String get adminNoBackups => 'Nuk u gjet asnjë kopje rezervë';

  @override
  String get adminViewDetails => 'Shiko Detajet';

  @override
  String get restore => 'Rivendos';

  @override
  String get adminLogsLoadFailed =>
      'Ngarkimi i regjistrave të serverit dështoi';

  @override
  String get adminNoLogFiles => 'Nuk u gjet asnjë skedar log';

  @override
  String get adminLogCopied => 'Regjistri u kopjua në kujtesën e fragmenteve';

  @override
  String get adminSaveLogFile => 'Ruaj skedarin e regjistrit';

  @override
  String adminSavedTo(String path) {
    return 'U ruajt te $path';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'Ruajtja e skedarit dështoi: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return 'Ngarkimi i $fileName dështoi';
  }

  @override
  String get adminSearchInLog => 'Kërko në log';

  @override
  String get adminNoMatchingLines => 'Nuk ka rreshta që përputhen';

  @override
  String adminTasksLoadFailed(String error) {
    return 'Ngarkimi i detyrave dështoi: $error';
  }

  @override
  String get adminNoScheduledTasks => 'Nuk u gjetën detyra të planifikuara';

  @override
  String get adminNoTasksMatchFilter =>
      'Asnjë detyrë nuk përputhet me filtrin aktual';

  @override
  String adminTaskStartFailed(String error) {
    return 'Nisja e detyrës dështoi: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'Ndalimi i detyrës dështoi: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'Ngarkimi i detyrës dështoi: $error';
  }

  @override
  String get adminRunNow => 'Vraponi tani';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'Heqja e nxitësit dështoi: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'Shtimi i nxitësit dështoi: $error';
  }

  @override
  String get adminLastExecution => 'Ekzekutimi i fundit';

  @override
  String get adminTriggers => 'Shkaqet';

  @override
  String get adminAddTrigger => 'Shto këmbëzën';

  @override
  String get adminNoTriggers => 'Asnjë shkaktar nuk është konfiguruar';

  @override
  String get adminTriggerType => 'Lloji i këmbëzës';

  @override
  String get adminNoLimit => 'Nuk ka kufi';

  @override
  String adminHours(String hours) {
    return '$hours orë';
  }

  @override
  String get adminDayOfWeek => 'Dita e javës';

  @override
  String get adminSearchPlugins => 'Kërko shtojcat...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'Ndryshimi i gjendjes së shtojcës dështoi: $error';
  }

  @override
  String get adminUninstallPlugin => 'Çinstaloni shtesën';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'Jeni i sigurt që doni të çinstaloni \"$name\"?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'Çinstalimi i shtojcës dështoi: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'Instalimi i paketës dështoi: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'Instalimi i përditësimit dështoi: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'Ngarkimi i shtojcave dështoi: $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'Asnjë shtojcë nuk përputhet me kërkimin tuaj';

  @override
  String get adminNoPluginsInstalled => 'Asnjë shtojcë e instaluar';

  @override
  String adminInstallUpdate(String version) {
    return 'Instalo përditësimin (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'Ngarkimi i katalogut dështoi: $error';
  }

  @override
  String get adminNoPackagesMatchSearch =>
      'Asnjë paketë nuk përputhet me kërkimin tuaj';

  @override
  String get adminNoPackagesAvailable => 'Nuk ka paketa në dispozicion';

  @override
  String get adminExperimentalIntegration => 'Integrimi Eksperimental';

  @override
  String get adminExperimentalWarning =>
      'Integrimi i cilësimeve të shtojcave është ende eksperimental. Disa nga faqet e cilësimeve mund të mos paraqiten siç duhet.';

  @override
  String get continueAction => 'Vazhdoni';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return '\"$name\" do të hiqet pas rinisjes së serverit';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'Çinstalimi dështoi: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return 'Po përditësohet \"$name\" në v$version...';
  }

  @override
  String adminPluginLoadFailed(String error) {
    return 'Ngarkimi i shtojcës dështoi: $error';
  }

  @override
  String get adminPluginNotFound => 'Shtojca nuk u gjet';

  @override
  String adminPluginVersion(String version) {
    return 'Versioni $version';
  }

  @override
  String get adminEnablePlugin => 'Aktivizo Plugin';

  @override
  String get adminPluginSettingsPage => 'Faqja e cilësimeve të shtojcave';

  @override
  String get adminRevisionHistory => 'Historia e rishikimit';

  @override
  String get adminNoChangelog => 'Nuk disponohet regjistër i ndryshimeve.';

  @override
  String get adminRemoveRepository => 'Hiq depo';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'Jeni i sigurt që doni të hiqni \"$name\"?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'Ruajtja e depove dështoi: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'Ngarkimi i depove dështoi: $error';
  }

  @override
  String get adminRepositoryNameHint => 'p.sh. Jellyfin Stable';

  @override
  String get adminRepositoryUrl => 'URL e depove';

  @override
  String get adminAddEntry => 'Shto hyrje';

  @override
  String get adminInvalidUrl => 'URL e pavlefshme';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'Cilësimet e shtojcës nuk mund të ngarkohen: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return 'Nuk u hap dot $uri';
  }

  @override
  String get adminOpenInBrowser => 'Hapni në Browser';

  @override
  String get adminOpenExternally => 'Hapni nga jashtë';

  @override
  String get adminGeneralSettings => 'Cilësimet e përgjithshme';

  @override
  String get adminServerName => 'Emri i serverit';

  @override
  String get adminPreferredMetadataCountry =>
      'Vendi i preferuar i meta të dhënave';

  @override
  String get adminCachePath => 'Rruga e cache-it';

  @override
  String get adminMetadataPath => 'Rruga e meta të dhënave';

  @override
  String get adminLibraryScanConcurrency =>
      'Konkurrenca e skanimit të bibliotekës';

  @override
  String get adminParallelImageEncodingLimit =>
      'Kufiri i kodimit paralel të imazhit';

  @override
  String get adminSlowResponseThreshold => 'Pragu i ngadaltë i përgjigjes (ms)';

  @override
  String get adminBrandingLoadFailed =>
      'Ngarkimi i cilësimeve të markës dështoi';

  @override
  String get adminLoginDisclaimer => 'Mohim identifikimi';

  @override
  String get adminLoginDisclaimerHint =>
      'HTML shfaqet poshtë formularit të hyrjes';

  @override
  String get adminCustomCss => 'CSS e personalizuar';

  @override
  String get adminCustomCssHint =>
      'CSS e personalizuar e aplikuar në ndërfaqen e uebit';

  @override
  String get adminEnableSplashScreen => 'Aktivizo spërkatjen e ekranit';

  @override
  String get adminStreamingLoadFailed =>
      'Ngarkimi i cilësimeve të transmetimit dështoi';

  @override
  String get adminStreamingDescription =>
      'Vendosni kufijtë globalë të shpejtësisë së transmetimit për lidhjet në distancë.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'Kufiri i shpejtësisë së biteve të klientit në distancë (Mbps)';

  @override
  String get adminLeaveEmptyForUnlimited =>
      'Lëreni bosh ose 0 për të pakufizuar';

  @override
  String get adminPlaybackLoadFailed =>
      'Ngarkimi i cilësimeve të luajtjes dështoi';

  @override
  String get adminHardwareAcceleration => 'Përshpejtimi i harduerit';

  @override
  String get adminVaapiDevice => 'Pajisja VA-API';

  @override
  String get adminEnableHardwareEncoding => 'Aktivizo kodimin e harduerit';

  @override
  String get adminEnableHardwareDecoding =>
      'Aktivizo dekodimin e harduerit për:';

  @override
  String get adminEncodingThreads => 'Temat e kodimit';

  @override
  String get adminAutomatic => '0 = automatik';

  @override
  String get adminTranscodingTempPath => 'Rruga e transkodimit të temperaturës';

  @override
  String get adminEnableFallbackFont => 'Aktivizo fontin e dytë';

  @override
  String get adminFallbackFontPath => 'Rruga e kthimit të shkronjave';

  @override
  String get adminAllowSegmentDeletion => 'Lejo fshirjen e segmentit';

  @override
  String get adminSegmentKeepSeconds => 'Ruajtja e segmentit (sekonda)';

  @override
  String get adminThrottleBuffering => 'Mbyllja e mbytjes';

  @override
  String get adminTrickplayLoadFailed =>
      'Ngarkimi i cilësimeve të Trickplay dështoi';

  @override
  String get adminEnableHardwareAcceleration =>
      'Aktivizo përshpejtimin e harduerit';

  @override
  String get adminEnableKeyFrameExtraction =>
      'Aktivizo nxjerrjen vetëm të kornizës së çelësit';

  @override
  String get adminKeyFrameSubtitle => 'Saktësi më e shpejtë por më e ulët';

  @override
  String get adminScanBehavior => 'Skanoni sjelljen';

  @override
  String get adminProcessPriority => 'Prioriteti i procesit';

  @override
  String get adminImageSettings => 'Cilësimet e imazhit';

  @override
  String get adminIntervalMs => 'Intervali (ms)';

  @override
  String get adminCaptureFrameSubtitle => 'Sa shpesh për të kapur korniza';

  @override
  String get adminWidthResolutions => 'Rezolucionet e gjerësisë';

  @override
  String get adminTileWidth => 'Gjerësia e pllakës';

  @override
  String get adminTileHeight => 'Lartësia e pllakave';

  @override
  String get adminQualitySubtitle =>
      'Vlerat më të ulëta = cilësi më të mirë, skedarë më të mëdhenj';

  @override
  String get adminProcessThreads => 'Përpunoni fijet';

  @override
  String get adminResumeLoadFailed => 'Ngarkimi i cilësimeve të rinisë dështoi';

  @override
  String get adminResumeDescription =>
      'Konfiguro kur përmbajtja duhet të shënohet si pjesërisht e luajtur ose e luajtur plotësisht.';

  @override
  String get adminMinResumePercentage => 'Përqindja minimale e rinisë';

  @override
  String get adminMinResumeSubtitle =>
      'Përmbajtja duhet të luhet përtej kësaj përqindje për të kursyer përparimin';

  @override
  String get adminMaxResumePercentage => 'Përqindja maksimale e rinisë';

  @override
  String get adminMaxResumeSubtitle =>
      'Përmbajtja konsiderohet e luajtur plotësisht pas kësaj përqindje';

  @override
  String get adminMinResumeDuration =>
      'Kohëzgjatja minimale e rifillimit (sekonda)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'Artikujt më të shkurtër se kjo nuk mund të rifillohen';

  @override
  String get adminMinAudiobookResume =>
      'Përqindja minimale e rifillimit të librit audio';

  @override
  String get adminMaxAudiobookResume =>
      'Përqindja maksimale e rifillimit të librit audio';

  @override
  String get adminNetworkingLoadFailed =>
      'Ngarkimi i cilësimeve të rrjetit dështoi';

  @override
  String get adminNetworkingWarning =>
      'Ndryshimet në cilësimet e rrjetit mund të kërkojnë rinisjen e serverit.';

  @override
  String get adminEnableRemoteAccess => 'Aktivizo qasjen në distancë';

  @override
  String get ports => 'Portet';

  @override
  String get adminHttpPort => 'Porta HTTP';

  @override
  String get adminHttpsPort => 'Porta HTTPS';

  @override
  String get adminPublicHttpsPort => 'Porta publike HTTPS';

  @override
  String get adminBaseUrl => 'URL-ja bazë';

  @override
  String get adminBaseUrlHint => 'p.sh. /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'Aktivizo HTTPS';

  @override
  String get adminLocalNetwork => 'Rrjeti lokal';

  @override
  String get adminLocalNetworkAddresses => 'Adresat e rrjetit lokal';

  @override
  String get adminKnownProxies => 'përfaqësues të njohur';

  @override
  String get adminRemoteIpFilter => 'Filtri IP në distancë';

  @override
  String get adminRemoteIpFilterEntries => 'Filtri IP në distancë';

  @override
  String get adminCertificatePath => 'Rruga e certifikatës';

  @override
  String get whitelist => 'Lista e bardhë';

  @override
  String get blacklist => 'Lista e zezë';

  @override
  String get notSet => 'Nuk është vendosur';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'Ngarkimi i metadatave dështoi: $error';
  }

  @override
  String get adminRefreshMetadata => 'Rifresko të dhënat meta';

  @override
  String get recursive => 'Rekursive';

  @override
  String get adminReplaceAllMetadata => 'Zëvendësoni të gjitha meta të dhënat';

  @override
  String get adminMetadataRefreshRequested =>
      'Kërkohet rifreskim i meta të dhënave';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'Rifreskimi i metadatave dështoi: $error';
  }

  @override
  String get adminNoRemoteMatches => 'Nuk u gjet asnjë përputhje në distancë';

  @override
  String get adminRemoteResults => 'Rezultatet në distancë';

  @override
  String get adminRemoteMetadataApplied =>
      'U aplikuan të dhënat meta në distancë';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'Kërkimi në largësi dështoi: $error';
  }

  @override
  String get adminUpdateContentType => 'Përditëso llojin e përmbajtjes';

  @override
  String get adminContentType => 'Lloji i përmbajtjes';

  @override
  String get adminContentTypeUpdated => 'Lloji i përmbajtjes u përditësua';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'Përditësimi i llojit të përmbajtjes dështoi: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'Ngarkimi i redaktuesit të meta të dhënave dështoi';

  @override
  String get adminNoPeopleEntries => 'Nuk ka hyrje të njerëzve';

  @override
  String get adminNoExternalIds => 'Nuk disponohen ID të jashtme';

  @override
  String adminImageUpdated(String imageType) {
    return 'Imazhi $imageType u përditësua';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'Shkarkimi i imazhit dështoi: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'Format i pambështetur i imazhit';

  @override
  String get adminImageReadFailed => 'Leximi i imazhit të zgjedhur dështoi';

  @override
  String adminImageUploaded(String imageType) {
    return 'Imazhi $imageType u ngarkua';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'Ngarkimi i imazhit dështoi: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return 'Fshi imazhin $imageType';
  }

  @override
  String adminImageDeleted(String imageType) {
    return 'Imazhi $imageType u fshi';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'Fshirja e imazhit dështoi: $error';
  }

  @override
  String get adminAllProviders => 'Të gjithë ofruesit';

  @override
  String get adminNoRemoteImages => 'Nuk u gjetën imazhe në distancë';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'Zbulimi i tunerit dështoi: $error';
  }

  @override
  String get adminTunerTypeM3u => 'Tuner M3U';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'Skedar ose URL';

  @override
  String get adminTunerIpAddress => 'Adresa IP e tunerit';

  @override
  String get adminTunerFriendlyName => 'Emri miqësor';

  @override
  String get adminTunerUserAgent => 'Agjenti i përdoruesit';

  @override
  String get adminTunerCount => 'Kufiri i lidhjeve të njëkohshme';

  @override
  String get adminTunerCountHelp =>
      'Numri maksimal i transmetimeve që lejon tuneri njëkohësisht. Vendos 0 për të pakufizuar.';

  @override
  String get adminTunerFallbackBitrate =>
      'Bitrate-i maksimal rezervë i transmetimit';

  @override
  String get adminTunerImportFavoritesOnly =>
      'Importo vetëm kanalet e preferuara';

  @override
  String get adminTunerAllowHwTranscoding => 'Lejo transkodimin harduerik';

  @override
  String get adminTunerAllowFmp4 => 'Lejo kontejnerin e transkodimit fMP4';

  @override
  String get adminTunerAllowStreamSharing => 'Lejo ndarjen e transmetimit';

  @override
  String get adminTunerEnableStreamLooping =>
      'Aktivizo përsëritjen e transmetimit';

  @override
  String get adminTunerIgnoreDts => 'Shpërfill DTS';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'Lexo hyrjen me shpejtësinë origjinale të kuadrove';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'Skedar ose URL';

  @override
  String get adminXmltvMoviePrefix => 'Parashtesa e filmit';

  @override
  String get adminXmltvMovieCategories => 'Kategoritë e filmave';

  @override
  String get adminXmltvCategoriesHelp =>
      'Ndaji kategoritë e shumta me një vijë vertikale.';

  @override
  String get adminXmltvKidsCategories => 'Kategoritë për fëmijë';

  @override
  String get adminXmltvNewsCategories => 'Kategoritë e lajmeve';

  @override
  String get adminXmltvSportsCategories => 'Kategoritë sportive';

  @override
  String get adminSdUsername => 'Emri i përdoruesit';

  @override
  String get adminSdPassword => 'Fjalëkalimi';

  @override
  String get adminSdCountry => 'Shteti';

  @override
  String get adminSdCountrySelect => 'Zgjidh një shtet';

  @override
  String get adminSdPostalCode => 'Kodi postar';

  @override
  String get adminEnableAllTuners => 'Aktivizo të gjithë tunerët';

  @override
  String adminTunerRemoveFailed(String error) {
    return 'Heqja e tunerit dështoi: $error';
  }

  @override
  String adminProviderRemoveFailed(String error) {
    return 'Heqja e ofruesit dështoi: $error';
  }

  @override
  String get adminSeriesRecordingPath => 'Rruga e regjistrimit të serisë';

  @override
  String get adminMovieRecordingPath => 'Shtegu i regjistrimit të filmave';

  @override
  String get adminGuideDaysAuto => 'Automatik';

  @override
  String get adminRecordingPostProcessor =>
      'Shtegu i aplikacionit të pas-përpunimit';

  @override
  String get adminRecordingPostProcessorArgs => 'Argumentet e pas-përpunuesit';

  @override
  String get adminSaveRecordingNfo => 'Ruaj metadatat NFO të regjistrimit';

  @override
  String get adminSaveRecordingImages => 'Ruaj imazhet e regjistrimit';

  @override
  String get adminLiveTvSectionPaths => 'Shtigjet e regjistrimit';

  @override
  String get adminLiveTvSectionPostProcessing => 'Pas-përpunimi';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'Ruajtja e cilësimeve dështoi: $error';
  }

  @override
  String get adminLiveTvLoadFailed =>
      'Ngarkimi i administrimit të TV drejtpërdrejt dështoi';

  @override
  String get adminTunerDevices => 'Pajisjet sintonizuese';

  @override
  String get adminNoTunerHosts =>
      'Asnjë pritës sintonizues nuk është konfiguruar';

  @override
  String get adminGuideProviders => 'Ofruesit e udhëzuesve';

  @override
  String get adminGuideRefreshStarted =>
      'Rifreskimi i të dhënave të udhëzuesit filloi';

  @override
  String get adminGuideRefreshUnavailable =>
      'Detyra e rifreskimit të udhëzuesit nuk ofrohet në këtë server.';

  @override
  String get adminNoListingProviders =>
      'Asnjë ofrues listimi nuk është konfiguruar';

  @override
  String get adminSettingsSaved => 'Cilësimet u ruajtën';

  @override
  String get adminBackupsNotAvailable =>
      'Rezervimet nuk disponohen në këtë version të serverit.';

  @override
  String get adminRestoreWarning1 =>
      'Rivendosja do të zëvendësojë TË GJITHA të dhënat aktuale të serverit me të dhënat rezervë.';

  @override
  String get adminRestoreWarning2 =>
      'Cilësimet aktuale të serverit, përdoruesit dhe të dhënat e bibliotekës do të mbishkruhen.';

  @override
  String get adminRestoreWarning3 => 'Serveri do të riniset pas restaurimit.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'Të rikthehet tani kopja rezervë $name?';
  }

  @override
  String get adminBackupsTitle => 'Rezervimet';

  @override
  String get adminUnknownDate => 'Data e panjohur';

  @override
  String get adminUnnamedBackup => 'Rezervimi pa emër';

  @override
  String get adminApply => 'Zbato';

  @override
  String get adminLogsTitle => 'Regjistrat e Serverit';

  @override
  String get adminLogsNewestFirst => 'Më të rejat e para';

  @override
  String get adminLogsOldestFirst => 'I pari më i vjetër';

  @override
  String get adminLogsJustNow => 'Vetëm tani';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return '$minutes min më parë';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return '$hours orë më parë';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return '$days ditë më parë';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return 'Ngarkimi i $fileName dështoi';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count përputhje';
  }

  @override
  String get adminLogViewerNoMatches => 'Nuk ka rreshta që përputhen';

  @override
  String get adminMetadataEditorTitle => 'Redaktori i meta të dhënave';

  @override
  String get adminMetadataIdentify => 'Identifiko';

  @override
  String get adminMetadataType => 'Lloji';

  @override
  String get adminMetadataDetails => 'Detajet';

  @override
  String get adminMetadataExternalIds => 'ID e jashtme';

  @override
  String get adminMetadataImages => 'Imazhet';

  @override
  String get adminMetadataFieldTitle => 'Titulli';

  @override
  String get adminMetadataFieldSortTitle => 'Rendit titullin';

  @override
  String get adminMetadataFieldOriginalTitle => 'Titulli origjinal';

  @override
  String get adminMetadataFieldPremiereDate => 'Data e premierës (VVVV-MM-DD)';

  @override
  String get adminMetadataFieldEndDate => 'Data e përfundimit (VVVV-MM-DD)';

  @override
  String get adminMetadataFieldProductionYear => 'Viti i prodhimit';

  @override
  String get adminMetadataFieldOfficialRating => 'Vlerësimi zyrtar';

  @override
  String get adminMetadataFieldCommunityRating => 'Vlerësimi i komunitetit';

  @override
  String get adminMetadataFieldCriticRating => 'Vlerësimi kritik';

  @override
  String get adminMetadataFieldCustomRating => 'Custom rating';

  @override
  String get adminMetadataFieldTagline => 'Slogani';

  @override
  String get adminMetadataFieldOverview => 'Vështrim i përgjithshëm';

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
  String get adminMetadataPersonKindAuthor => 'Autori';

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
  String get adminMetadataLockFieldName => 'Emri';

  @override
  String get adminMetadataLockFieldOverview => 'Vështrim i përgjithshëm';

  @override
  String get adminMetadataLockFieldGenres => 'Zhanret';

  @override
  String get adminMetadataLockFieldOfficialRating => 'Parental rating';

  @override
  String get adminMetadataLockFieldCast => 'Personat';

  @override
  String get adminMetadataLockFieldProductionLocations =>
      'Production locations';

  @override
  String get adminMetadataLockFieldBirthLocation => 'Birth location';

  @override
  String get adminMetadataLockFieldRuntime => 'Koha e ekzekutimit';

  @override
  String get adminMetadataLockFieldStudios => 'Studiot';

  @override
  String get adminMetadataLockFieldTags => 'Etiketat';

  @override
  String get adminMetadataGenres => 'Zhanret';

  @override
  String get adminMetadataTags => 'Etiketat';

  @override
  String get adminMetadataStudios => 'Studiot';

  @override
  String get adminMetadataPeople => 'Njerëzit';

  @override
  String get adminMetadataAddGenre => 'Shto zhanër';

  @override
  String get adminMetadataAddTag => 'Shto etiketë';

  @override
  String get adminMetadataAddStudio => 'Shto studio';

  @override
  String get adminMetadataAddPerson => 'Shto person';

  @override
  String get adminMetadataEditPerson => 'Redakto personin';

  @override
  String get adminMetadataRole => 'Roli';

  @override
  String get adminMetadataImagePrimary => 'fillore';

  @override
  String get adminMetadataImageBackdrop => 'Sfondi';

  @override
  String get adminMetadataImageLogo => 'Logo';

  @override
  String get adminMetadataImageBanner => 'Baner';

  @override
  String get adminMetadataImageThumb => 'Gishti i madh';

  @override
  String get adminMetadataProvider => 'Ofruesi';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return 'Imazhi $imageType u përditësua';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return 'Imazhi $imageType u ngarkua';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return 'Imazhi $imageType u fshi';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'Shkarkimi i imazhit dështoi: $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'Leximi i imazhit të zgjedhur dështoi';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'Ngarkimi i imazhit dështoi: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return 'Fshi imazhin $imageType';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'Kjo heq imazhin aktual nga artikulli.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'Fshirja e imazhit dështoi: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return 'Zgjidh imazhin $imageType';
  }

  @override
  String get adminMetadataUpload => 'Ngarko';

  @override
  String get adminMetadataUpdate => 'Përditëso';

  @override
  String get adminMetadataRemoteImage => 'Imazhi në distancë';

  @override
  String get adminPluginsInstalled => 'Instaluar';

  @override
  String get adminPluginsCatalog => 'Katalogu';

  @override
  String get adminPluginsActive => 'Aktiv';

  @override
  String get adminPluginsRestart => 'Rinis';

  @override
  String get adminPluginsRestartRequired => 'Restart required';

  @override
  String get adminPluginsNoSearchResults =>
      'Asnjë shtojcë nuk përputhet me kërkimin tuaj';

  @override
  String get adminPluginsNoneInstalled => 'Asnjë shtojcë e instaluar';

  @override
  String get adminPluginsNoneActive => 'No active plugins';

  @override
  String get adminPluginsNoneRequireRestart =>
      'No plugins require a server restart';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'Përditësim i disponueshëm: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'Ofrohet përditësim';

  @override
  String get adminPluginsPendingRemoval => 'Në pritje të heqjes pas rinisjes';

  @override
  String get adminPluginsChangesPending => 'Ndryshimet në pritje të rinisjes';

  @override
  String get adminPluginsEnable => 'Aktivizo';

  @override
  String get adminPluginsDisable => 'Çaktivizo';

  @override
  String get adminPluginsInstallUpdate => 'Instalo përditësimin';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'Instalo përditësimin (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'Asnjë paketë nuk përputhet me kërkimin tuaj';

  @override
  String get adminPluginsCatalogEmpty => 'Nuk ka paketa në dispozicion';

  @override
  String adminPluginsInstalling(String name) {
    return '\"$name\" po instalohet...';
  }

  @override
  String get adminPluginDetailExperimental => 'Integrimi Eksperimental';

  @override
  String get adminPluginDetailExperimentalContent =>
      'Integrimi i cilësimeve të shtojcave është ende eksperimental. Disa fusha ose paraqitje mund të mos paraqiten ende si duhet.';

  @override
  String get adminPluginDetailToggle404 =>
      'Ndërrimi i pjesës shtesë dështoi. Serveri nuk mund ta gjente këtë version të shtojcës. Provoni të rifreskoni shtojcat, më pas riprovoni.';

  @override
  String get adminPluginDetailToggleDioError =>
      'Ndërrimi i pjesës shtesë dështoi. Ju lutemi kontrolloni regjistrat e serverit për detaje.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return 'Cilësimet e $name';
  }

  @override
  String get adminPluginDetailDetails => 'Detajet';

  @override
  String get adminPluginDetailDeveloper => 'Zhvilluesi';

  @override
  String get adminPluginDetailRepository => 'Depoja';

  @override
  String get adminPluginDetailBundled => 'Të paketuara';

  @override
  String get adminPluginDetailEnablePlugin => 'Aktivizo Plugin';

  @override
  String get adminPluginDetailRestartRequired =>
      'Kërkohet një rinisje e serverit që ndryshimet të hyjnë në fuqi.';

  @override
  String get adminPluginDetailRemovalPending =>
      'Kjo shtojcë do të hiqet pas rinisjes së serverit.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'Kjo shtojcë ka mosfunksionuar dhe mund të mos funksionojë siç duhet.';

  @override
  String get adminPluginDetailNotSupported =>
      'Kjo shtojcë nuk mbështetet nga versioni aktual i serverit.';

  @override
  String get adminPluginDetailSuperseded =>
      'Kjo shtojcë është zëvendësuar nga një version më i ri.';

  @override
  String adminReposLoadFailed(String error) {
    return 'Ngarkimi i depove dështoi: $error';
  }

  @override
  String get adminReposRemoveTitle => 'Hiq depo';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'Jeni i sigurt që doni të hiqni \"$name\"?';
  }

  @override
  String get adminReposRemove => 'Hiq';

  @override
  String adminReposSaveFailed(String error) {
    return 'Ruajtja e depove dështoi: $error';
  }

  @override
  String get adminReposEmpty => 'Asnjë depo nuk është konfiguruar';

  @override
  String get adminReposEmptySubtitle =>
      'Shto një depo për të shfletuar shtojcat e disponueshme';

  @override
  String get adminReposUnnamed => '(pa emër)';

  @override
  String get adminReposEditTitle => 'Redakto depo';

  @override
  String get adminReposAddTitle => 'Shto depo';

  @override
  String get adminReposUrl => 'URL e depove';

  @override
  String get adminReposNameHint => 'p.sh. Jellyfin Stable';

  @override
  String get adminPluginSettingsInvalidUrl => 'URL e pavlefshme';

  @override
  String get adminGeneralSettingsTitle => 'Cilësimet e përgjithshme';

  @override
  String get adminGeneralMetadataLanguage =>
      'Gjuha e preferuar e meta të dhënave';

  @override
  String get adminGeneralMetadataLanguageHint => 'p.sh. en, de, fr';

  @override
  String get adminGeneralMetadataCountry =>
      'Vendi i preferuar i meta të dhënave';

  @override
  String get adminGeneralMetadataCountryHint => 'p.sh. SHBA, DE, FR';

  @override
  String get adminGeneralLibraryScanConcurrency =>
      'Konkurrenca e skanimit të bibliotekës';

  @override
  String get adminGeneralImageEncodingLimit =>
      'Kufiri i kodimit paralel të imazhit';

  @override
  String get adminUnknownError => 'Gabim i panjohur';

  @override
  String get adminBrowse => 'Shfletoni';

  @override
  String get adminCloseBrowser => 'Mbyll shfletuesin';

  @override
  String get adminNetworkingTitle => 'Rrjetëzimi';

  @override
  String get adminNetworkingRestartWarning =>
      'Ndryshimet në cilësimet e rrjetit mund të kërkojnë rinisjen e serverit.';

  @override
  String get adminNetworkingEnableHttps => 'Aktivizo HTTPS';

  @override
  String get adminNetworkingAddressHint => 'p.sh. 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'përfaqësues të njohur';

  @override
  String get adminNetworkingProxyHint => 'p.sh. 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'Lista e bardhë';

  @override
  String get adminNetworkingBlacklist => 'Lista e zezë';

  @override
  String get adminNetworkingAddEntry => 'Shto hyrje';

  @override
  String get adminBrandingTitle => 'Markimi';

  @override
  String get adminBrandingLoginDisclaimer => 'Mohim identifikimi';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'HTML shfaqet poshtë formularit të hyrjes';

  @override
  String get adminBrandingCustomCss => 'CSS e personalizuar';

  @override
  String get adminBrandingCustomCssHint =>
      'CSS e personalizuar e aplikuar në ndërfaqen e uebit';

  @override
  String get adminBrandingEnableSplash => 'Aktivizo spërkatjen e ekranit';

  @override
  String get adminBrandingSplashUpload => 'Ngarko imazh';

  @override
  String get adminBrandingSplashUploaded => 'Ekrani i nisjes u përditësua';

  @override
  String get adminBrandingSplashUploadFailed =>
      'Ngarkimi i ekranit të nisjes dështoi';

  @override
  String get adminBrandingSplashDeleted => 'Ekrani i nisjes u hoq';

  @override
  String get adminBrandingNoSplash => 'Pa ekran nisjeje të personalizuar';

  @override
  String get adminPlaybackHwAccel => 'Përshpejtimi i harduerit';

  @override
  String get adminPlaybackHwAccelLabel => 'Përshpejtimi i harduerit';

  @override
  String get adminPlaybackEnableHwEncoding => 'Aktivizo kodimin e harduerit';

  @override
  String get adminPlaybackQsvDevice => 'Pajisja QSV';

  @override
  String get adminPlaybackEnhancedNvdec =>
      'Aktivizo dekoduesin e përmirësuar NVDEC';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'Parapëlqe dekoduesin harduerik origjinal të sistemit';

  @override
  String get adminPlaybackColorDepth10Hevc => 'Dekodim HEVC 10-bit';

  @override
  String get adminPlaybackColorDepth10Vp9 => 'Dekodim VP9 10-bit';

  @override
  String get adminPlaybackColorDepth10HevcRext => 'Dekodim HEVC RExt 8/10-bit';

  @override
  String get adminPlaybackColorDepth12HevcRext => 'Dekodim HEVC RExt 12-bit';

  @override
  String get adminPlaybackHwEncodingSection => 'Kodimi harduerik';

  @override
  String get adminPlaybackAllowHevcEncoding => 'Lejo kodimin HEVC';

  @override
  String get adminPlaybackAllowAv1Encoding => 'Lejo kodimin AV1';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Aktivizo koduesin Intel H.264 me konsum të ulët';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Aktivizo koduesin Intel HEVC me konsum të ulët';

  @override
  String get adminPlaybackToneMapping => 'Hartëzimi i toneve';

  @override
  String get adminPlaybackEnableTonemapping => 'Aktivizo hartëzimin e toneve';

  @override
  String get adminPlaybackEnableVppTonemapping =>
      'Aktivizo hartëzimin e toneve VPP';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'Aktivizo hartëzimin e toneve VideoToolbox';

  @override
  String get adminPlaybackTonemappingAlgorithm =>
      'Algoritmi i hartëzimit të toneve';

  @override
  String get adminPlaybackTonemappingMode =>
      'Modaliteti i hartëzimit të toneve';

  @override
  String get adminPlaybackTonemappingRange => 'Gama e hartëzimit të toneve';

  @override
  String get adminPlaybackTonemappingDesat => 'Çngopja e hartëzimit të toneve';

  @override
  String get adminPlaybackTonemappingPeak => 'Kulmi i hartëzimit të toneve';

  @override
  String get adminPlaybackTonemappingParam =>
      'Parametri i hartëzimit të toneve';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'Ndriçimi i hartëzimit të toneve VPP';

  @override
  String get adminPlaybackVppTonemappingContrast =>
      'Kontrasti i hartëzimit të toneve VPP';

  @override
  String get adminPlaybackEncoderPreset => 'Paracaktimi i koduesit';

  @override
  String get adminPlaybackH264Crf => 'CRF i kodimit H.264';

  @override
  String get adminPlaybackH265Crf => 'CRF i kodimit H.265 (HEVC)';

  @override
  String get adminPlaybackDeinterlaceMethod => 'Metoda e çndërthurjes';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'Dyfisho shpejtësinë e kuadrove gjatë çndërthurjes';

  @override
  String get adminPlaybackAudioSection => 'Audio';

  @override
  String get adminPlaybackEnableAudioVbr => 'Aktivizo kodimin audio VBR';

  @override
  String get adminPlaybackDownmixBoost =>
      'Forcimi i përzierjes poshtë të audios';

  @override
  String get adminPlaybackDownmixAlgorithm =>
      'Algoritmi i përzierjes poshtë në stereo';

  @override
  String get adminPlaybackMaxMuxingQueue =>
      'Madhësia maksimale e radhës së multipleksimit';

  @override
  String get adminPlaybackAutoOption => 'Auto';

  @override
  String get adminPlaybackEncoding => 'Kodimi';

  @override
  String get adminPlaybackEncodingThreads => 'Temat e kodimit';

  @override
  String get adminPlaybackFallbackFont => 'Aktivizo fontin e dytë';

  @override
  String get adminPlaybackFallbackFontPath => 'Rruga e kthimit të shkronjave';

  @override
  String get adminPlaybackStreaming => 'Transmetim';

  @override
  String get adminResumeVideo => 'Video';

  @override
  String get adminResumeAudiobooks => 'Audiolibra';

  @override
  String get adminStreamingBitrateLimit =>
      'Kufiri i shpejtësisë së biteve të klientit në distancë (Mbps)';

  @override
  String get adminStreamingBitrateLimitHint =>
      'Lëreni bosh ose 0 për të pakufizuar';

  @override
  String get adminTrickplayHwAccel => 'Aktivizo përshpejtimin e harduerit';

  @override
  String get adminTrickplayHwEncoding => 'Aktivizo kodimin e harduerit';

  @override
  String get adminTrickplayKeyFrameOnly =>
      'Aktivizo nxjerrjen vetëm të kornizës së çelësit';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle =>
      'Saktësi më e shpejtë por më e ulët';

  @override
  String get adminTrickplayNonBlocking => 'Jo bllokues';

  @override
  String get adminTrickplayBlocking => 'Bllokimi';

  @override
  String get adminTrickplayPriorityHigh => 'Lartë';

  @override
  String get adminTrickplayPriorityAboveNormal => 'Mbi normalen';

  @override
  String get adminTrickplayPriorityNormal => 'Normale';

  @override
  String get adminTrickplayPriorityBelowNormal => 'Nën normale';

  @override
  String get adminTrickplayPriorityIdle => 'I papunë';

  @override
  String get adminTrickplayImageSettings => 'Cilësimet e imazhit';

  @override
  String get adminTrickplayInterval => 'Intervali (ms)';

  @override
  String get adminTrickplayIntervalSubtitle => 'Sa shpesh për të kapur korniza';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'Gjerësia e pikselëve të ndara me presje (p.sh. 320)';

  @override
  String get adminTrickplayQuality => 'Cilësia';

  @override
  String get adminTrickplayQScale => 'Shkalla e cilësisë';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'Vlerat më të ulëta = cilësi më të mirë, skedarë më të mëdhenj';

  @override
  String get adminTrickplayJpegQuality => 'Cilësi JPEG';

  @override
  String get adminTrickplayProcessing => 'Përpunimi';

  @override
  String get adminTasksEmpty => 'Nuk u gjetën detyra të planifikuara';

  @override
  String get adminTasksNoFilterMatch =>
      'Asnjë detyrë nuk përputhet me filtrin aktual';

  @override
  String get adminTaskCancelling => 'Po anulohet...';

  @override
  String get adminTaskRunning => 'Duke vrapuar...';

  @override
  String get adminTaskNeverRun => 'Mos vraponi kurrë';

  @override
  String get adminTaskStop => 'Ndalo';

  @override
  String get adminRunningTasks => 'Detyrat në ekzekutim';

  @override
  String get adminTaskRun => 'Vraponi';

  @override
  String get adminTaskDetailLastExecution => 'Ekzekutimi i fundit';

  @override
  String get adminTaskDetailStarted => 'Filloi';

  @override
  String get adminTaskDetailEnded => 'Përfundoi';

  @override
  String get adminTaskDetailDuration => 'Kohëzgjatja';

  @override
  String get adminTaskDetailErrorLabel => 'Gabim:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'Çdo ditë në $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'Çdo $day në $time';
  }

  @override
  String get adminTaskTriggerStartup => 'Në fillimin e aplikacionit';

  @override
  String get adminTaskTriggerTypeDaily => 'Ditore';

  @override
  String get adminTaskTriggerTypeWeekly => 'Javore';

  @override
  String get adminTaskTriggerTypeInterval => 'Në një interval';

  @override
  String get adminTaskTriggerIntervalLabel => 'Intervali';

  @override
  String get adminTaskTriggerEveryHour => 'Çdo orë';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count orë',
      one: '1 orë',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'Koha';

  @override
  String get adminActivityJustNow => 'Vetëm tani';

  @override
  String get adminActivityLastHour => 'Ora e fundit';

  @override
  String get adminActivityToday => 'Sot';

  @override
  String get adminActivityYesterday => 'Dje';

  @override
  String get adminActivityOlder => 'Më të vjetër';

  @override
  String adminActivityDaysAgo(int days) {
    return '$days ditë më parë';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return '$hours orë më parë';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return '$minutes min më parë';
  }

  @override
  String get adminActivityNow => 'tani';

  @override
  String adminActivityMinutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String adminActivityHoursShort(int hours) {
    return '$hours orë';
  }

  @override
  String adminActivityDaysShort(int days) {
    return '$days ditë';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$month/$day';
  }

  @override
  String get adminTrickplayDescription =>
      'Konfiguro gjenerimin e imazheve Trickplay për miniaturat e paraparjes gjatë lëvizjes.';

  @override
  String get adminNetworkingPublicHttpsPort => 'Porta publike HTTPS';

  @override
  String get adminNetworkingBaseUrl => 'URL-ja bazë';

  @override
  String get adminNetworkingBaseUrlHint => 'p.sh. /jellyfin';

  @override
  String get adminNetworkingPublicHttpPort => 'Porta publike HTTP';

  @override
  String get adminNetworkingRequireHttps => 'Kërko HTTPS';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'Ridrejto të gjitha kërkesat në largësi drejt HTTPS. Nuk ka efekt nëse serveri nuk ka certifikatë të vlefshme.';

  @override
  String get adminNetworkingCertPassword => 'Fjalëkalimi i certifikatës';

  @override
  String get adminNetworkingEnableIpv4 => 'Aktivizo IPv4';

  @override
  String get adminNetworkingEnableIpv6 => 'Aktivizo IPv6';

  @override
  String get adminNetworkingLocalSubnets => 'Rrjetet LAN';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'Filtri IP në distancë';

  @override
  String get adminPlaybackVaapiDevice => 'Pajisja VA-API';

  @override
  String get adminPlaybackAutomatic => '0 = automatik';

  @override
  String get adminPlaybackTranscodeTempPath =>
      'Rruga e transkodimit të temperaturës';

  @override
  String get adminPlaybackSegmentDeletion => 'Lejo fshirjen e segmentit';

  @override
  String get adminPlaybackSegmentKeep => 'Ruajtja e segmentit (sekonda)';

  @override
  String get adminPlaybackThrottleBuffering => 'Mbyllja e mbytjes';

  @override
  String get adminPlaybackThrottleDelay => 'Vonesa e kufizimit (sekonda)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'Lejo nxjerrjen e titrave në çast';

  @override
  String get adminResumeMinPct => 'Përqindja minimale e rinisë';

  @override
  String get adminResumeMinPctSubtitle =>
      'Përmbajtja duhet të luhet përtej kësaj përqindje për të kursyer përparimin';

  @override
  String get adminResumeMaxPct => 'Përqindja maksimale e rinisë';

  @override
  String get adminResumeMaxPctSubtitle =>
      'Përmbajtja konsiderohet e luajtur plotësisht pas kësaj përqindje';

  @override
  String get adminResumeMinDuration =>
      'Kohëzgjatja minimale e rifillimit (sekonda)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'Artikujt më të shkurtër se kjo nuk mund të rifillohen';

  @override
  String get adminTrickplayScanBehavior => 'Skanoni sjelljen';

  @override
  String get adminTrickplayProcessPriority => 'Prioriteti i procesit';

  @override
  String get adminTrickplayTileWidth => 'Gjerësia e pllakës';

  @override
  String get adminTrickplayTileHeight => 'Lartësia e pllakave';

  @override
  String get adminTrickplayProcessThreads => 'Përpunoni fijet';

  @override
  String get adminTrickplayWidthResolutions => 'Rezolucionet e gjerësisë';

  @override
  String get adminMetadataDefault => 'E paracaktuar';

  @override
  String get adminMetadataContentTypeUpdated =>
      'Lloji i përmbajtjes u përditësua';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'Përditësimi i llojit të përmbajtjes dështoi: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold =>
      'Pragu i ngadaltë i përgjigjes (ms)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'Aktivizo paralajmërimet për përgjigje të ngadalta';

  @override
  String get adminGeneralQuickConnect => 'Aktivizo Quick Connect';

  @override
  String get adminGeneralSectionServer => 'Serveri';

  @override
  String get adminGeneralSectionMetadata => 'Metadata';

  @override
  String get adminGeneralSectionPaths => 'Shtigjet';

  @override
  String get adminGeneralSectionPerformance => 'Performanca';

  @override
  String get adminGeneralCachePath => 'Rruga e cache-it';

  @override
  String get adminGeneralMetadataPath => 'Rruga e meta të dhënave';

  @override
  String get adminGeneralServerName => 'Emri i serverit';

  @override
  String get adminGeneralDisplayLanguage => 'Gjuha e parapëlqyer e shfaqjes';

  @override
  String get adminSettingsLoadFailed => 'Ngarkimi i cilësimeve dështoi';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'Përditësimi i hartëzimeve dështoi: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'Kufiri kohor: $duration';
  }

  @override
  String get folders => 'Dosjet';

  @override
  String get libraries => 'Bibliotekat';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay është çaktivizuar';

  @override
  String get syncPlayDisabledMessage =>
      'Aktivizo SyncPlay te Cilësimet për të përdorur riprodhimin e sinkronizuar.';

  @override
  String get syncPlayServerUnsupportedTitle => 'Serveri nuk mbështetet';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'SyncPlay kërkon një server Jellyfin. Serveri aktual nuk e mbështet atë.';

  @override
  String get syncPlayGroupFallbackName => 'Grupi SyncPlay';

  @override
  String get syncPlayGroupTooltip => 'Grupi SyncPlay';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# pjesëmarrës',
      one: '# pjesëmarrës',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'Injoro pritjen';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'Mos e mbani grupin lart ndërsa kjo pajisje është në bufer';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'Vazhdoni në nivel lokal pa pritur anëtarë të ngadaltë';

  @override
  String get syncPlayRepeat => 'Përsëriteni';

  @override
  String get syncPlayRepeatSubtitle => 'Replay one item or the whole queue';

  @override
  String get syncPlayRepeatOne => 'Një';

  @override
  String get syncPlayShuffleSubtitle => 'Play the queue in order or shuffled';

  @override
  String get syncPlayShuffleModeShuffled => 'Përzihet';

  @override
  String get syncPlayShuffleModeSorted => 'Të renditura';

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
      'Sinkronizoni radhën aktuale të riprodhimit';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'Zëvendësoni radhën e grupit me atë që po luhet në nivel lokal';

  @override
  String get syncPlayLeaveGroup => 'Largohu nga grupi';

  @override
  String get syncPlayGroupQueue => 'Radha e grupit';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'Artikulli $index';
  }

  @override
  String get syncPlayPlayNow => 'Luaj tani';

  @override
  String get syncPlayCreateNewGroup => 'Krijo një grup të ri';

  @override
  String get syncPlayCreateGroupSubtitle =>
      'Watch together with everyone who joins';

  @override
  String get syncPlayGroupName => 'Emri i grupit';

  @override
  String get syncPlayDefaultGroupName => 'Grupi im SyncPlay';

  @override
  String get syncPlayCreateGroup => 'Krijo grup';

  @override
  String get syncPlayAvailableGroups => 'Grupet e disponueshme';

  @override
  String syncPlayAvailableGroupsCount(int count) {
    return 'Available groups · $count';
  }

  @override
  String get syncPlayNoGroupsAvailable => 'Nuk ka grupe të disponueshme';

  @override
  String get syncPlayNoGroupsAvailableHint =>
      'Groups other people create on this server will show up here.';

  @override
  String get syncPlayJoinGroupQuestion => 'Bashkohu me grupin SyncPlay?';

  @override
  String get syncPlayJoinGroupWarning =>
      'Bashkimi në një grup SyncPlay mund të zëvendësojë radhën tuaj aktuale të riprodhimit. Të vazhdohet?';

  @override
  String get syncPlayJoinReplacesQueueNote =>
      'Joining a group may replace your current playback queue.';

  @override
  String get syncPlayJoin => 'Bashkohu';

  @override
  String get syncPlayStateIdle => 'I papunë';

  @override
  String get syncPlayStateWaiting => 'Në pritje';

  @override
  String get syncPlayStatePaused => 'Në pauzë';

  @override
  String get syncPlayStatePlaying => 'Duke luajtur';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName u bashkua me grupin SyncPlay';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName u largua nga grupi SyncPlay';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'Qasja në SyncPlay u refuzua';

  @override
  String get syncPlayAccessDeniedMessage =>
      'Ju nuk keni akses në një ose më shumë artikuj në këtë grup SyncPlay. Kërkojini pronarit të grupit të verifikojë lejet e bibliotekës ose të zgjedhë një radhë tjetër.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'Po sinkronizohet luajtja me $groupName';
  }

  @override
  String get voiceSearchUnavailable => 'Kërkimi zanor nuk ofrohet.';

  @override
  String get dolbyVisionDirectPlayFailedTitle =>
      'Luajtja e drejtpërdrejtë e Dolby Vision dështoi';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'Luajtja direkte dështoi në fillimin e këtij transmetimi Dolby Vision. Riprovoni të përdorni transkodin e serverit?';

  @override
  String get retryWithTranscode => 'Provo sërish me transkod';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Vision nuk mbështetet';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'Kjo pajisje nuk mund të dekodojë drejtpërdrejt përmbajtjen e Dolby Vision. Përdorni HDR10 rezervë ose kërkoni transkodimin e serverit.';

  @override
  String get rememberMyChoice => 'Mbani mend zgjedhjen time';

  @override
  String get playHdr10Fallback => 'Luaj HDR10 rikthim';

  @override
  String get requestTranscode => 'Kërko transkod';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# rreshta të zbuluar',
      one: '# rresht i zbuluar',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Shih të gjitha';

  @override
  String get noItems => 'Nuk ka artikuj';

  @override
  String get switchUser => 'Ndërro përdorues';

  @override
  String get remoteControl => 'Telekomandë';

  @override
  String get mediaBarLoading => 'Shiriti i medias po ngarkohet...';

  @override
  String get mediaBarError => 'Shiriti i medias nuk u ngarkua';

  @override
  String get offlineServerUnavailable =>
      'Lidhur me internetin, por serveri aktual nuk është i disponueshëm.';

  @override
  String get offlineNoInternet =>
      'Ju jeni jashtë linje. Vetëm përmbajtja e shkarkuar është e disponueshme.';

  @override
  String get offlineFileNotAvailable => 'Skedari nuk disponohet';

  @override
  String get offlineSwitchServer => 'Ndërroni serverin';

  @override
  String get offlineSavedMedia => 'Media e ruajtur';

  @override
  String get offlineBannerTitle => 'Jeni jashtë linje';

  @override
  String get offlineBannerSubtitle => 'Po shfaqen shkarkimet tuaja';

  @override
  String get serverUnreachableBannerTitle => 'Serveri juaj nuk arrihet';

  @override
  String get serverUnreachableBannerSubtitle =>
      'Po luhet nga shkarkimet derisa të rikthehet';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'Riprodhimi në distancë';

  @override
  String castControlFailed(String error) {
    return 'Kontrolli i transmetimit dështoi: $error';
  }

  @override
  String castKindControls(String kind) {
    return 'Kontrollet e $kind';
  }

  @override
  String get castDeviceVolume => 'Volumi i pajisjes';

  @override
  String get castVolumeUnavailable => 'I padisponueshëm';

  @override
  String castStopKind(String kind) {
    return 'Ndalo $kind';
  }

  @override
  String get audioLabel => 'Audio';

  @override
  String get subtitlesLabel => 'Titra';

  @override
  String get pinConfirmTitle => 'Konfirmo PIN-in';

  @override
  String get pinSetTitle => 'Cakto PIN';

  @override
  String get pinEnterTitle => 'Fut kodin PIN';

  @override
  String get pinReenterToConfirm => 'Rifusni kodin PIN për ta konfirmuar';

  @override
  String pinEnterNDigit(int length) {
    return 'Vendosni një PIN me $length shifra';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'Vendosni PIN-in tuaj me $length shifra';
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
  String get pinIncorrect => 'PIN i pasaktë';

  @override
  String pinTryAgainIn(String wait) {
    return 'Too many attempts. Try again in $wait.';
  }

  @override
  String get pinMismatch => 'PIN-et nuk përputhen';

  @override
  String get pinForgot => 'Keni harruar kodin PIN?';

  @override
  String get pinClear => 'Pastro';

  @override
  String get pinBackspace => 'Kthim prapa';

  @override
  String get quickConnectAuthorized => 'Kërkesa Quick Connect u autorizua.';

  @override
  String get quickConnectInvalidOrExpired =>
      'Kodi Quick Connect është i pavlefshëm ose ka skaduar.';

  @override
  String get quickConnectNotSupported =>
      'Quick Connect nuk mbështetet në këtë server.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Autorizimi i kodit Quick Connect dështoi.';

  @override
  String get quickConnectDisabled =>
      'Quick Connect është i çaktivizuar në këtë server.';

  @override
  String get quickConnectForbidden =>
      'Llogaria juaj nuk mund ta autorizojë këtë kërkesë Quick Connect.';

  @override
  String get quickConnectNotFound =>
      'Kodi Quick Connect nuk u gjet. Provo një kod të ri.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Quick Connect dështoi: $message';
  }

  @override
  String get quickConnectEnterCode => 'Fut kodin';

  @override
  String get quickConnectAuthorize => 'Autorizoni';

  @override
  String remoteCommandFailed(String error) {
    return 'Komanda dështoi: $error';
  }

  @override
  String get remoteControlTitle => 'Telekomandë';

  @override
  String get remoteFailedToLoadSessions => 'Ngarkimi i seancave dështoi';

  @override
  String get remoteNoSessions => 'Nuk ka seanca të kontrollueshme';

  @override
  String get remoteStartPlayback => 'Filloni riprodhimin në një pajisje tjetër';

  @override
  String get unknownUser => 'E panjohur';

  @override
  String get unknownItem => 'E panjohur';

  @override
  String get remoteNothingPlaying => 'Asgjë nuk luhet në këtë seancë';

  @override
  String get castingStarted => 'Transmetimi filloi në pajisjen e zgjedhur';

  @override
  String castingFailed(String error) {
    return 'Nisja e transmetimit dështoi: $error';
  }

  @override
  String get noRemoteDevices =>
      'Nuk disponohen pajisje riprodhimi në distancë.';

  @override
  String get noRemoteDevicesIos =>
      'Nuk disponohen pajisje riprodhimi në distancë.\n\nNë iOS, objektivat e AirPlay mund të mos jenë të disponueshëm në simulator.';

  @override
  String get trackActionPlayNext => 'Luaj Tjetra';

  @override
  String get trackActionViewDetails => 'Shiko Detajet';

  @override
  String get trackActionAddToQueue => 'Shto në radhë';

  @override
  String get trackActionAddToPlaylist => 'Shto në listën e luajtjes';

  @override
  String get trackActionCancelDownload => 'Anulo shkarkimin';

  @override
  String get trackActionDeleteFromPlaylist => 'Fshi nga lista e luajtjes';

  @override
  String get trackActionMoveUp => 'Lëviz lart';

  @override
  String get trackActionMoveDown => 'Lëvizni Poshtë';

  @override
  String get trackActionRemoveFromFavorites => 'Hiq nga të preferuarat';

  @override
  String get trackActionAddToFavorites => 'Shto në të preferuarat';

  @override
  String get trackActionGoToAlbum => 'Shkoni te Albumi';

  @override
  String get trackActionGoToArtist => 'Shkoni te Artisti';

  @override
  String trackActionDownloading(String name) {
    return 'Po shkarkohet $name...';
  }

  @override
  String get trackActionDeletedFile => 'Skedari i shkarkuar u fshi';

  @override
  String get trackActionDeleteFileFailed =>
      'Skedari i shkarkuar nuk mund të fshihej';

  @override
  String get shuffleBy => 'Përzierje By';

  @override
  String get shuffleLibrary => 'Biblioteka';

  @override
  String get shuffleGenre => 'Zhanri';

  @override
  String get posterDisplayTitle => 'Ekrani';

  @override
  String get posterImageType => 'Lloji i imazhit';

  @override
  String get imageTypePoster => 'Poster';

  @override
  String get imageTypeThumbnail => 'Miniatura';

  @override
  String get imageTypeBanner => 'Baner';

  @override
  String get playlistAddFailed => 'Shtimi në listën e luajtjes dështoi';

  @override
  String get playlistCreateFailed => 'Krijimi i listës për luajtje dështoi';

  @override
  String get playlistNew => 'Lista e re e luajtjes';

  @override
  String get playlistCreate => 'Krijo';

  @override
  String get playlistCreateNew => 'Krijo listë të re dëgjimi';

  @override
  String get playlistNoneFound => 'Nuk u gjet asnjë listë për luajtje';

  @override
  String get addToPlaylist => 'Shto në listën e luajtjes';

  @override
  String get removeFromPlaylist => 'Remove from Playlist';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return 'Remove $item from $playlist?';
  }

  @override
  String get removeFromPlaylistFailed => 'Failed to remove from playlist';

  @override
  String get lyricsNotAvailable => 'Nuk ka tekste të disponueshme';

  @override
  String get upNext => 'Në vazhdim';

  @override
  String get playNext => 'Luaj Tjetra';

  @override
  String get stillWatchingContent =>
      'Riprodhimi është ndërprerë. A jeni ende duke parë?';

  @override
  String get stillWatchingStop => 'Ndalo';

  @override
  String get stillWatchingContinue => 'Vazhdoni';

  @override
  String skipSegment(String segment) {
    return 'Kapërce $segment';
  }

  @override
  String get liveTv => 'TV drejtpërdrejt';

  @override
  String get continueWatchingAndNextUp => 'Vazhdo të shikosh dhe më pas';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'Po shkarkohet $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return 'Po shkarkohet $fileName';
  }

  @override
  String get nextEpisode => 'Episodi i radhës';

  @override
  String get moreFromThisSeason => 'Më shumë nga ky sezon';

  @override
  String get playerTooltipPlaybackSpeed => 'Shpejtësia e riprodhimit';

  @override
  String get playerTooltipCastControls => 'Kontrollet e Cast';

  @override
  String get playerTooltipPlaybackQuality => 'Shpejtësia e biteve';

  @override
  String get playerTooltipEnterFullscreen => 'Hyni në ekran të plotë';

  @override
  String get playerTooltipExitFullscreen => 'Dilni nga ekrani i plotë';

  @override
  String get playerTooltipFloatOnTop => 'Notoni në krye';

  @override
  String get playerTooltipExitFloatOnTop => 'Çaktivizoni notimin në krye';

  @override
  String get playerTooltipPictureInPicture => 'Picture-in-picture';

  @override
  String get playerTooltipExitPictureInPicture => 'Exit picture-in-picture';

  @override
  String get playerPlayingInPictureInPicture => 'Playing in picture-in-picture';

  @override
  String get playerTooltipLockLandscape => 'Peizazhi i bllokimit';

  @override
  String get playerTooltipUnlockOrientation => 'Lejo rrotullimin';

  @override
  String get playerTooltipPrevious => 'E mëparshmja';

  @override
  String get playerTooltipSeekBack => 'Kërkoni prapa';

  @override
  String get playerTooltipSeekForward => 'Kërkoni përpara';

  @override
  String get playerTooltipMinimize => 'Minimize player';

  @override
  String get miniPlayerOpenPlayer => 'Open player';

  @override
  String get contextMenuMarkWatched => 'Shënoni si të shikuar';

  @override
  String get contextMenuMarkUnwatched => 'Shëno si të pashikuar';

  @override
  String get contextMenuAddToFavorites => 'Shto në të preferuarat';

  @override
  String get contextMenuRemoveFromFavorites => 'Hiq nga të preferuarat';

  @override
  String get contextMenuGoToSeason => 'Go to Season';

  @override
  String get contextMenuGoToSeries => 'Shkoni te Seria';

  @override
  String get contextMenuHideFromContinueWatching =>
      'Fshih nga \"Vazhdo shikimin\"';

  @override
  String get contextMenuHideFromNextUp => 'Fshih nga \"Në vijim\"';

  @override
  String get contextMenuAddToCollection => 'Shto në koleksion';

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
      'Hyni në panelin e administrimit të serverit';

  @override
  String get settingsDynamicContent => 'Përmbajtja dinamike';

  @override
  String get settingsDynamicContentSubtitle =>
      'Shiriti i medias dhe mbivendosja vizuale';

  @override
  String get settingsAboutSubtitle =>
      'Versioni i aplikacionit, informacioni ligjor dhe kreditet';

  @override
  String get settingsSortServersBy => 'Rendit serverët sipas';

  @override
  String get settingsLastUsed => 'Përdorimi i fundit';

  @override
  String get settingsAlphabetical => 'Alfabetike';

  @override
  String get settingsAllowSelfSignedCerts =>
      'Lejo certifikatat e vetënënshkruara';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'Beso serverët që përdorin certifikata TLS të vetënënshkruara ose me CA private. Aktivizoje vetëm për serverët që kontrollon vetë. Kjo çaktivizon vlerësimin e certifikatave për të gjitha lidhjet.';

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
  String get settingsHomePage => 'Faqja kryesore';

  @override
  String get settingsTwentyFourHourClock => 'Ora 24-orëshe';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Përdorni formatimin e orës 24-orëshe kudo që të shfaqet ora';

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
      'Shfaq butonin e përzierjes në shiritin e navigimit';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'Shfaq butonin e zhanreve në shiritin e navigimit';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'Shfaq butonin e të preferuarave në shiritin e navigimit';

  @override
  String get settingsShowLiveTvButtonInNavigation =>
      'Show the Live TV button in the navigation bar when the server has a Live TV library';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'Shfaq butonin e bibliotekave në shiritin e navigimit';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'Shfaq butonin Seerr në shiritin e navigimit';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'Shfaq gjithmonë etiketat e tekstit në shiritin e sipërm të navigimit';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'Ndrysho dukshmërinë e faqes kryesore për bibliotekë. Rinisni Moonfin që ndryshimet të hyjnë në fuqi.';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'Shiriti i medias dhe pamjet paraprake lokale';

  @override
  String get settingsVisualOverlays => 'Mbivendosjet vizuale';

  @override
  String get settingsSeasonalSurprise => 'Surpriza sezonale';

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
  String get emulatorCoreDownloading => 'Po shkarkohet';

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
  String get settingsHigh => 'Lartë';

  @override
  String get settingsLow => 'E ulët';

  @override
  String get settingsCustomPath => 'Shtegu i personalizuar';

  @override
  String get settingsEnterDownloadFolderPath =>
      'Futni rrugën e dosjes së shkarkimit';

  @override
  String get settingsConcurrentDownloads => 'Shkarkime të njëkohshme';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'Numri maksimal i artikujve për t\'u shkarkuar menjëherë.';

  @override
  String get settingsAppInfo => 'INFO APP';

  @override
  String get settingsReportAnIssue => 'Raportoni një problem';

  @override
  String get settingsReportAnIssueSubtitle =>
      'Hapni gjurmuesin e problemeve në GitHub';

  @override
  String get settingsJoinDiscord => 'Bashkohuni me Discord';

  @override
  String get settingsJoinDiscordSubtitle => 'Bisedoni me komunitetin';

  @override
  String get settingsJoinTheDiscord => 'Bashkohuni me Discord';

  @override
  String get settingsSupportMoonfin => 'Mbështet Moonfin';

  @override
  String get settingsSupportMoonfinSubtitle => 'Dhuro një kafe për zhvilluesin';

  @override
  String get settingsLegal => 'LIGJORE';

  @override
  String get settingsLicenses => 'Licencat';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'Njoftimet e licencës me burim të hapur';

  @override
  String get settingsPrivacyPolicy => 'Politika e privatësisë';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Si i trajton Moonfin të dhënat tuaja';

  @override
  String get settingsCheckForUpdates => 'Kontrolloni për përditësime';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'Kontrolloni për versionin më të fundit të Moonfin';

  @override
  String get settingsBoth => 'te dyja';

  @override
  String get settingsShuffleContentTypeFilter =>
      'Përzierja e filtrit të llojit të përmbajtjes';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'Gjurmët audio, përpunimin dhe opsionet e kalimit';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'Riprodhimi dhe renditja e automatizuar';

  @override
  String get settingsSyncplaySubtitle =>
      'Logjika e sinkronizimit për seancat në grup';

  @override
  String get settingsSkipIntrosAndOutros => 'Të kapërcehen hyrjet dhe daljet?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return '$segment Segments';
  }

  @override
  String get settingsMediaSegmentCountdown =>
      'Numërimi mbrapsht i segmentit të medias';

  @override
  String get settingsProgressBar => 'Shiriti i progresit';

  @override
  String get settingsTimer => 'Kohëmatësi';

  @override
  String get settingsNone => 'Asnjë';

  @override
  String get settingsSkipButtonAutoHide => 'Auto Hide Skip Button';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Automatically dismiss the skip intro and outro button after a few seconds.';

  @override
  String get settingsPromptUser => 'Përdoruesi i shpejtë';

  @override
  String get settingsSkip => 'Kapërce';

  @override
  String get settingsDoNothing => 'Mos bëni asgjë';

  @override
  String get settingsMaxBitrateDescription =>
      'Mbulo shpejtësinë e transmetimit. Përmbajtja mbi këtë prag do të transkodohet për t\'u përshtatur.';

  @override
  String get settingsMaxResolutionDescription =>
      'Kufizoni rezolucionin maksimal që do të kërkojë lojtari. Përmbajtja me rezolucion më të lartë do të transkodohet.';

  @override
  String get settingsPlayerZoomDescription =>
      'Si duhet të shkallëzohet video për t\'iu përshtatur ekranit.';

  @override
  String get settingsPlaybackEngineAndroidTv =>
      'Motorri i luajtjes (Android TV)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Zgjidhni motorin e parazgjedhur të riprodhimit në pajisjet Android TV. Ndryshimet zbatohen në seancën tjetër të riprodhimit.';

  @override
  String get settingsPlaybackEngineMedia3Recommended => 'Media3 (rekomandohet)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (trashëgimia)';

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
  String get settingsDolbyVisionFallback => 'Rikthim i Dolby Vision';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Sjellja për titujt Dolby Vision në pajisjet pa dekodim Dolby Vision.';

  @override
  String get settingsAskEachTime => 'Pyetni çdo herë';

  @override
  String get settingsPreferHdr10Fallback => 'Preferoni kthimin HDR10';

  @override
  String get settingsPreferServerTranscode => 'Preferoni transkodin e serverit';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision Profile 7 Luaj direkt';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Kontrollon nëse transmetimet e nivelit të përmirësimit të profilit Dolby Vision 7 duhet të drejtojnë luajtjen.';

  @override
  String get settingsAutoAftkrtEnabled => 'Auto';

  @override
  String get settingsEnabledOnThisDevice => 'Aktivizuar';

  @override
  String get settingsDisabledPreferTranscode => 'Fikur';

  @override
  String get settingsResumeRewindDescription =>
      'Kur rifilloni riprodhimin (nga Vazhdo shikimin ose një faqe e artikullit mediatik), sa sekonda duhet të rikthehen?';

  @override
  String get settingsUnpauseRewindDescription =>
      'Kur rifilloni riprodhimin pas shtypjes së butonit të pauzës, sa sekonda duhet të kthehen?';

  @override
  String get settingsSkipBackLengthDescription =>
      'Sa sekonda për të kërcyer mbrapa pasi të keni shtypur butonin e kthimit prapa.';

  @override
  String get settingsOneSecond => '1 sekondë';

  @override
  String get settingsThreeSeconds => '3 sekonda';

  @override
  String get settingsFortyFiveSeconds => '45 sekonda';

  @override
  String get settingsSixtySeconds => '60 sekonda';

  @override
  String get settingsSkipForwardLengthDescription =>
      'Sa sekonda për të kërcyer përpara pasi të keni shtypur butonin e shpejtë përpara.';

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
      'Bitstream AC3 në dekoder të jashtëm';

  @override
  String get settingsCinemaMode => 'Modaliteti i kinemasë';

  @override
  String get settingsCinemaModeSubtitle =>
      'Luaj trailers/prorolla para një veçorie kryesore';

  @override
  String get settingsCinemaModeEpisodes => 'Cinema Mode for episodes';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Also play prerolls before TV episodes';

  @override
  String get settingsNextUpDisplayDescription =>
      'Extended tregon një kartë të plotë me vepra arti dhe përshkrim të episodit. Minimali tregon një mbivendosje kompakte të numërimit mbrapsht. Çaktivizuar fsheh plotësisht kërkesën.';

  @override
  String get settingsShort => 'E shkurtër';

  @override
  String get settingsLong => 'E gjatë';

  @override
  String get settingsVeryLong => 'Shumë e gjatë';

  @override
  String get settingsVideoStartDelay => 'Vonesa e fillimit të videos';

  @override
  String settingsMillisecondsValue(int value) {
    return '$value ms';
  }

  @override
  String get settingsLiveTvDirect => 'Direkt TV drejtpërdrejt';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'Aktivizo luajtjen e drejtpërdrejtë për TV drejtpërdrejt';

  @override
  String get settingsOpenGroups => 'Hap Grupet';

  @override
  String get settingsOpenGroupsSubtitle =>
      'Krijoni, bashkohuni ose menaxhoni grupet e SyncPlay';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay u aktivizua';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'Aktivizo veçoritë e shikimit në grup';

  @override
  String get settingsSyncplayButton => 'Butoni SyncPlay';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'Shfaq butonin SyncPlay në shiritin e navigimit';

  @override
  String get settingsSyncplayAdvancedCorrection => 'Korrigjim i avancuar';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'Aktivizo logjikën e sinkronizimit të imët';

  @override
  String get settingsSyncplaySyncCorrection => 'Korrigjimi i sinkronizimit';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'Rregullo automatikisht riprodhimin për të qëndruar në sinkron';

  @override
  String get settingsSyncplaySpeedToSync => 'Shpejtësia për të sinkronizuar';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'Përdorni rregullimin e shpejtësisë së luajtjes për të sinkronizuar';

  @override
  String get settingsSyncplaySkipToSync => 'Kalo te \"Sinkronizimi\".';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'Përdorni kërkimin për të sinkronizuar';

  @override
  String get settingsSyncplayMinimumSpeedDelay =>
      'Vonesa minimale e shpejtësisë';

  @override
  String get settingsSyncplayMaximumSpeedDelay =>
      'Vonesa e shpejtësisë maksimale';

  @override
  String get settingsSyncplaySpeedDuration => 'Kohëzgjatja e shpejtësisë';

  @override
  String get settingsSyncplayMinimumSkipDelay => 'Vonesa minimale e kapërcimit';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay Kompensim shtesë';

  @override
  String get onNow => 'Në Tani';

  @override
  String get collections => 'Koleksionet';

  @override
  String get lastPlayed => 'Luajtur së fundi';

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
    return '$libraryName të publikuara së fundmi';
  }

  @override
  String get autoplayNextEpisode => 'Luaj automatikisht episodin tjetër';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'Luaj automatikisht episodin tjetër kur është i disponueshëm.';

  @override
  String get skipSilenceTitle => 'Kapërce heshtjen';

  @override
  String get skipSilenceSubtitle =>
      'Kapërce automatikisht segmentet e heshtura audio kur mbështeten nga transmetimi.';

  @override
  String get allowExternalAudioEffectsTitle => 'Lejo efektet e jashtme audio';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'Lejo aplikacionet e ekualizuesit dhe efekteve (p.sh. Wavelet) të lidhen me sesionet e luajtjes Media3.';

  @override
  String get disableTunnelingTitle => 'Çaktivizo tunelizimin';

  @override
  String get disableTunnelingSubtitle =>
      'Detyro luajtjen pa tunelizim. E dobishme në pajisje me shkëputje audio/video gjatë tunelizimit.';

  @override
  String get enableTunnelingTitle => 'Aktivizo tunelizimin';

  @override
  String get enableTunnelingSubtitle =>
      'I avancuar. Kalon audion dhe videon përmes një shtegu harduerik të bashkuar. I çaktivizuar si parazgjedhje sepse shkakton ndërprerje audio/video në disa pajisje.';

  @override
  String get mapDolbyVisionP7Title =>
      'Harto profilin 7 të Dolby Vision në HEVC';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'Luaj transmetimet e profilit 7 të Dolby Vision si HEVC të pajtueshëm me HDR10 në pajisjet jo-DV.';

  @override
  String get stripDolbyVisionHdr10PlusTitle =>
      'Play Dolby Vision with HDR10+ as HDR10+';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'Drop the Dolby Vision layer from videos that also have HDR10+. Turn this on if those videos play with sound but a black screen.';

  @override
  String get subtitlesUseEmbeddedStyles =>
      'Përdor stilet e integruara të titrave';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'Zbato ngjyrat, fontet dhe pozicionimin e integruar në pistën e titrave. Çaktivizoje për të përdorur preferencat e tua të stilit të titrave.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'Përdor madhësitë e integruara të fontit të titrave';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'Zbato sugjerimet e madhësisë së fontit të integruara në pistën e titrave. Çaktivizoje për të përdorur madhësinë e titrave nga preferencat e tua të stilit.';

  @override
  String get showMediaDetailsOnLibraryPage => 'Shfaq detajet e medias';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'Shfaq detajet e artikullit të zgjedhur në krye të faqeve të Bibliotekës.';

  @override
  String get libraryCardTitles => 'Titles Under Posters';

  @override
  String get libraryCardTitlesDescription =>
      'Show each item\'s title and details below its artwork in library grids.';

  @override
  String get useDetailedSubHeadings => 'Përdor nëntituj të detajuar';

  @override
  String get useDetailedSubHeadingsDescription =>
      'Shfaq nënrresht të detajuar ose minimal në faqet e Bibliotekës.';

  @override
  String get savedThemesDeleteDialogTitle => 'Të fshihet tema e ruajtur?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'Të hiqet \"$themeName\" nga memoria e fshehtë e kësaj pajisjeje?';
  }

  @override
  String get themeStore => 'Dyqani i temave';

  @override
  String get themeStoreSubtitle => 'Shfleto dhe ruaj temat e komunitetit';

  @override
  String get themeStoreDescription =>
      'Ruaj një temë për ta përdorur si temat e tua të tjera të ruajtura.';

  @override
  String get themeStoreEmpty => 'Për momentin nuk ofrohet asnjë temë.';

  @override
  String get themeStoreLoadFailed =>
      'Dyqani i temave nuk u ngarkua dot. Kontrollo lidhjen dhe provo sërish.';

  @override
  String get themeStoreSave => 'Ruaj';

  @override
  String get themeStoreSaveAndApply => 'Ruaj dhe zbato';

  @override
  String get themeStoreSaved => 'U ruajt';

  @override
  String get themeStoreInvalidMessage => 'Kjo temë nuk u ngarkua dot.';

  @override
  String get themeStoreNetworkErrorMessage =>
      'Couldn\'t download this theme. Check your connection and try again.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return '\"$themeName\" u ruajt.';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return '\"$themeName\" u fshi nga kjo pajisje.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return '\"$themeName\" nuk u fshi dot.';
  }

  @override
  String get savedThemesTitle => 'Temat e ruajtura';

  @override
  String get savedThemesEmpty =>
      'Nuk u gjet asnjë temë e ruajtur për këtë server.';

  @override
  String get savedThemesListDescription =>
      'Themes from your server and the ones you saved from the Theme Store. Only Theme Store themes can be deleted here.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • Aktualisht aktive';
  }

  @override
  String get savedThemesDeleteTooltip => 'Fshi temën e ruajtur';

  @override
  String get savedThemesManageSubtitle =>
      'Menaxho temat e shkarkuara të shtojcës në këtë pajisje';

  @override
  String get themePreview => 'Preview';

  @override
  String get themePreviewKeep => 'Mbaj';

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
  String get themeEditor => 'Redaktuesi i temave';

  @override
  String get themeEditorSubtitle =>
      'Hap Redaktuesin e temave të Moonfin në shfletuesin tuaj';

  @override
  String get homeScreen => 'Ekrani kryesor';

  @override
  String get bottomBar => 'Shiriti i poshtëm';

  @override
  String get homeRowsStyleClassic => 'Klasik';

  @override
  String get homeRowsStyleModern => 'Moderne';

  @override
  String get homeRowsStyleCarousel => 'Carousel';

  @override
  String get homeRowsSection => 'Rreshtat e kreut';

  @override
  String get rowsType => 'Rows Type';

  @override
  String get rowsTypeDescription =>
      'Klasik ruan llojin e imazhit për çdo rresht dhe mbishtresën e informacionit. Moderne përdor rreshta nga portreti te sfondi.';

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
  String get homeRowOptions => 'Opsionet';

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
  String get displayFavoritesRows => 'Shfaq rreshtat e të preferuarave';

  @override
  String get displayFavoritesRowsSubtitle =>
      'Shfaq Filmat e preferuar, Serialet dhe rreshta të tjerë të preferuar në Seksionet e kreut.';

  @override
  String get favoritesRowSorting => 'Renditja e rreshtit të të preferuarave';

  @override
  String get favoritesRowSortingDescription =>
      'Rendit rreshtat e të preferuarave sipas datës së shtimit, datës së publikimit, alfabetit dhe më shumë.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Sort Favorites rows in ascending or descending order.';

  @override
  String get displayCollectionsRows => 'Shfaq rreshtat e koleksioneve';

  @override
  String get displayCollectionsRowsSubtitle =>
      'Shfaq rreshtat e Koleksioneve në Seksionet e kreut.';

  @override
  String get collectionsRowSorting => 'Renditja e rreshtit të koleksioneve';

  @override
  String get collectionsRowSortingDescription =>
      'Rendit rreshtat e Koleksioneve sipas datës së shtimit, datës së publikimit, alfabetit dhe më shumë.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Sort Collections rows in ascending or descending order.';

  @override
  String get collectionsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayGenresRows => 'Shfaq rreshtat e zhanreve';

  @override
  String get displayGenresRowsSubtitle =>
      'Shfaq rreshtat e Zhanreve në Seksionet e kreut.';

  @override
  String get genresRowSorting => 'Renditja e rreshtit të zhanreve';

  @override
  String get genresRowSortingDescription =>
      'Rendit rreshtat e Zhanreve sipas datës së shtimit, datës së publikimit, alfabetit dhe më shumë.';

  @override
  String get genresRowSortOrderDescription =>
      'Sort Genres rows in ascending or descending order.';

  @override
  String get genresRowItems => 'Artikujt e rreshtit të zhanreve';

  @override
  String get genresRowItemsDescription =>
      'Shfaq Filma, Seriale ose të dyja në rreshtat e Zhanreve.';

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
  String get sinceYouWatchedSourceOnline => 'Ngjashmëria TMDb';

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
  String get selectAllStudios => 'Zgjidhni Të gjitha';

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
  String get filtersHeader => 'Filtrat';

  @override
  String get showHeader => 'Show';

  @override
  String get displayPlaylistsRows => 'Shfaq rreshtat e listave të luajtjes';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'Shfaq rreshtat e Listave të luajtjes në Seksionet e kreut.';

  @override
  String get playlistsRowSorting =>
      'Renditja e rreshtit të listave të luajtjes';

  @override
  String get playlistsRowSortingDescription =>
      'Rendit rreshtat e Listave të luajtjes sipas datës së shtimit, datës së publikimit, alfabetit dhe më shumë.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Sort Playlist rows in ascending or descending order.';

  @override
  String get playlistsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayAudioRows => 'Shfaq rreshtat audio';

  @override
  String get displayAudioRowsSubtitle =>
      'Shfaq rreshtat Audio në Seksionet e kreut.';

  @override
  String get audioRowsSorting => 'Renditja e rreshtave audio';

  @override
  String get audioRowsSortingDescription =>
      'Rendit rreshtat audio sipas datës së shtimit, datës së publikimit, alfabetit dhe më shumë.';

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
  String get externalRowSortName => 'Emri';

  @override
  String get externalRowSortReleaseDate => 'Data e publikimit';

  @override
  String get externalRowSortRating => 'Rating';

  @override
  String get externalRowSortPopularity => 'Popularity';

  @override
  String get externalRowSortShuffle => 'Përziej';

  @override
  String get audioPlaylists => 'Listat e luajtjes audio';

  @override
  String get appearance => 'Pamja';

  @override
  String get layout => 'Paraqitja';

  @override
  String get theme => 'Tema';

  @override
  String get keyboard => 'Tastiera';

  @override
  String get navButtons => 'Butonat';

  @override
  String get rendering => 'Renderimi';

  @override
  String get mpvConfiguration => 'Konfigurimi i MPV';

  @override
  String get cardSize => 'Card Size';

  @override
  String get externalPlayerApp => 'Aplikacioni i luajtësit të jashtëm';

  @override
  String get externalPlayerAppDescription =>
      'Cakto luajtësin e jashtëm për të aktivizuar opsionin e luajtjes me shtypje të gjatë';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'Shfaq zgjedhësin e aplikacioneve kur fillon luajtja.';

  @override
  String get loadingInstalledPlayers => 'Po ngarkohen luajtësit e instaluar...';

  @override
  String get connection => 'Lidhja';

  @override
  String get locallyDecodedCodecs => 'Locally Decoded Codecs';

  @override
  String get transcodeTargetCodecs => 'Transcode Target Codecs';

  @override
  String get passthrough => 'Kalim i drejtpërdrejtë';

  @override
  String get supportedOnThisDevice => 'Mbështetet në këtë pajisje';

  @override
  String get notSupportedOnThisDevice => 'Nuk mbështetet në këtë pajisje';

  @override
  String get mediaPlayerBehavior => 'Sjellja e luajtësit të medias';

  @override
  String get playbackEnhancements => 'Përmirësimet e luajtjes';

  @override
  String get alwaysOn => 'Gjithmonë aktiv.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'Zëvendëso \"Kapërce fundin\" me shfaqjen \"Në vijim\"';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'Shfaq mbishtresën \"Në vijim\" në vend të butonit \"Kapërce fundin\".';

  @override
  String get playerRouting => 'Drejtimi i luajtësit';

  @override
  String get preferSoftwareDecoders => 'Parapëlqe dekoduesit softuerikë';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'Përdor FFmpeg (audio) dhe libgav1 (AV1) para dekoduesve harduerikë. Çaktivizoje nëse kalimi i drejtpërdrejtë i audios HDMI prishet.';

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
      'Hap luajtjen e videos në aplikacionin e jashtëm të zgjedhur në Android TV.';

  @override
  String get externalPlayerLiveTvOnly => 'Live TV Only';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'Use the external player for Live TV and keep everything else in the built-in player.';

  @override
  String get automaticQueuing => 'Radhitja automatike';

  @override
  String get preferSdhSubtitles => 'Parapëlqe titrat SDH';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Jepu përparësi pistave të titrave SDH/CC gjatë zgjedhjes automatike.';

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
  String get webDiagnostics => 'Diagnostikimi i uebit';

  @override
  String get webDiagnosticsTitle => 'Diagnostikimi i uebit të Moonfin';

  @override
  String get webDiagnosticsIntro =>
      'Përdore këtë faqe për të diagnostikuar problemet e lidhjes së shfletuesit (CORS, përmbajtje e përzier dhe cilësimet e zbulimit).';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'U zbulua dështim për shkak të përmbajtjes së përzier';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'U zbulua dështim CORS/Preflight';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Moonfin zbuloi një faqe HTTPS që po përpiqet të thërrasë një URL serveri HTTP. Shfletuesit e bllokojnë këtë kërkesë para se të arrijë te serveri juaj.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Moonfin zbuloi një dështim kërkese në nivel shfletuesi, që zakonisht shkaktohet nga mungesa e kokave CORS ose preflight në serverin e medias.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'URL-ja e synuar: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'Detaji: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext =>
      'Konteksti aktual i ekzekutimit';

  @override
  String get webDiagnosticsOrigin => 'Origjina';

  @override
  String get webDiagnosticsScheme => 'Skema';

  @override
  String get webDiagnosticsPluginMode => 'Modaliteti i shtojcës';

  @override
  String get webDiagnosticsWebRtcScan => 'Skanimi WebRTC';

  @override
  String get webDiagnosticsForcedServerUrl => 'URL-ja e detyruar e serverit';

  @override
  String get webDiagnosticsDefaultServerUrl =>
      'URL-ja e parazgjedhur e serverit';

  @override
  String get webDiagnosticsDiscoveryProxyUrl => 'URL-ja e proxy-t të zbulimit';

  @override
  String get notConfigured => 'nuk është konfiguruar';

  @override
  String get webDiagnosticsMixedContent => 'Përmbajtje e përzier';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'Kjo faqe është ngarkuar përmes HTTPS, por një ose më shumë URL të konfiguruara janë HTTP. Shfletuesit i bllokojnë faqet HTTPS që thërrasin API HTTP.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'Zgjidhja: shërbeje serverin e medias ose pikëmbarimin e proxy-t përmes HTTPS, ose ngarkoje Moonfin përmes HTTP vetëm në rrjete lokale të besuara.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'Nuk u zbulua asnjë konfigurim i dukshëm me përmbajtje të përzier nga cilësimet aktuale të ekzekutimit.';

  @override
  String get webDiagnosticsCorsChecklist => 'Lista e kontrollit CORS';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Lejo origjinën e shfletuesit në Access-Control-Allow-Origin.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Përfshi Authorization, X-Emby-Authorization dhe X-Emby-Token në Access-Control-Allow-Headers.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• Ekspozo Content-Range dhe Accept-Ranges për transmetimin dhe sjelljen e lëvizjes.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• Kthe 204 për kërkesat preflight OPTIONS.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'Shembull fragmenti kokash (stil nginx)';

  @override
  String get note => 'Shënim';

  @override
  String get webDiagnosticsNonWebNote =>
      'Kjo rrugë diagnostikimi është menduar për ndërtimet e uebit. Nëse po e shihni në një platformë tjetër, këto kontrolle mund të mos zbatohen.';

  @override
  String get backToServerSelect => 'Kthehu te zgjedhja e serverit';

  @override
  String get signOutAllUsers => 'Dil nga të gjithë përdoruesit';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'Leja e mikrofonit është refuzuar përgjithmonë. Aktivizoje te cilësimet e sistemit.';

  @override
  String get voiceSearchPermissionRequired =>
      'Leja e mikrofonit kërkohet për kërkimin me zë.';

  @override
  String get voiceSearchNoMatch => 'Nuk u kuptua. Provo sërish.';

  @override
  String get voiceSearchNoSpeechDetected => 'Nuk u zbulua asnjë e folur.';

  @override
  String get voiceSearchMicrophoneError => 'Gabim i mikrofonit.';

  @override
  String get voiceSearchNeedsInternet =>
      'Kërkimi me zë ka nevojë për internet.';

  @override
  String get voiceSearchServiceBusy =>
      'Shërbimi i zërit është i zënë. Provo sërish.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'Leja e mikrofonit është refuzuar përgjithmonë.';

  @override
  String get microphonePermissionDenied => 'Leja e mikrofonit është refuzuar.';

  @override
  String get speechRecognitionUnavailable =>
      'Njohja e të folurit nuk ofrohet në këtë pajisje.';

  @override
  String get openIosRoutePicker => 'Hap zgjedhësin e rrugëve të iOS';

  @override
  String get airPlayRoutePickerUnavailable =>
      'Zgjedhësi i rrugëve AirPlay nuk ofrohet në këtë pajisje.';

  @override
  String get videos => 'Video';

  @override
  String get programs => 'Programet';

  @override
  String get songs => 'Këngët';

  @override
  String get photoAlbums => 'Albumet e fotove';

  @override
  String get photos => 'Fotot';

  @override
  String get people => 'Personat';

  @override
  String get recentlyReleasedEpisodes => 'Episodet e publikuara së fundmi';

  @override
  String get watchAgain => 'Shiko sërish';

  @override
  String get guestAppearances => 'Paraqitje si i ftuar';

  @override
  String get appearancesSeerr => 'Paraqitjet (Seerr)';

  @override
  String get crewContributionsSeerr => 'Kontributet e ekipit (Seerr)';

  @override
  String get personWebsite => 'Official website';

  @override
  String get watchWithGroup => 'Shiko me grupin';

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
  String get watchPartyType => 'Lloji';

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
  String get disk => 'Disku';

  @override
  String get openInBrowser => 'Hap në shfletues';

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
    return '+$count të tjera';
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
  String get achievementsDailyQuests => 'Ditore';

  @override
  String get achievementsWeeklyQuests => 'Javore';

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
  String get achievementsAppearance => 'Pamja';

  @override
  String get achievementsAppearanceSubtitle =>
      'The avatar and title on your profile';

  @override
  String get achievementsAvatars => 'Avatars';

  @override
  String get achievementsTitles => 'Titujt';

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
  String get achievementsStatsWatched => 'Të shikuara';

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
  String get achievementsStatUsers => 'Përdoruesit';

  @override
  String get achievementsStatBadgesUnlocked => 'Badges unlocked';

  @override
  String get achievementsStatScoreEarned => 'Score earned';

  @override
  String get achievementsStatCommonBadge => 'Most common badge';

  @override
  String get achievementsActivity => 'Aktiviteti';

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
  String get friendsDecline => 'Rënia';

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
  String get chatGroupName => 'Emri i grupit';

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
  String get chatAdmin => 'Administrator';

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
  String get chatLeave => 'Largohu nga grupi';

  @override
  String get chatLeaveBody =>
      'Leave this group? Someone will have to add you back to rejoin.';

  @override
  String get chatCreate => 'Krijo grup';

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
      'Shfletuesi i integruar nuk ofrohet në këtë platformë.';

  @override
  String get adminRestartServerConfirmation =>
      'Jeni i sigurt që doni ta rinisni serverin?';

  @override
  String get adminShutdownServerConfirmation =>
      'Jeni i sigurt që doni ta fikni serverin? Do t\'ju duhet ta rinisni manualisht.';

  @override
  String get internal => 'I brendshëm';

  @override
  String get idle => 'Në pritje';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'Nuk u gjet asnjë përdorues';

  @override
  String get adminNoUsersMatchSearch =>
      'Asnjë përdorues nuk përputhet me kërkimin tuaj';

  @override
  String get adminNoDevicesFound => 'Nuk u gjet asnjë pajisje';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'Asnjë pajisje nuk përputhet me filtrat aktualë';

  @override
  String get remoteAccess => 'Akses në largësi';

  @override
  String get localOnly => 'Vetëm lokal';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'Ngarkimi i analitikës së medias dështoi';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'Analitikë e kombinuar për të gjitha bibliotekat e medias.';

  @override
  String get analyticsTopArtists => 'Artistët kryesorë';

  @override
  String get analyticsTopAuthors => 'Autorët kryesorë';

  @override
  String get analyticsTopContributors => 'Kontribuuesit kryesorë';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Biblioteka',
      one: '1 Bibliotekë',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'Ende nuk ofrohen totale të medias së indeksuar për këtë përzgjedhje.';

  @override
  String get analyticsLibraryDetails => 'Detajet e bibliotekës';

  @override
  String get analyticsLibraryBreakdown => 'Ndarja e bibliotekës';

  @override
  String get analyticsNoLibrariesAvailable => 'Nuk ofrohet asnjë bibliotekë.';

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
  String get adminServerAdministrationTitle => 'Administrimi i serverit';

  @override
  String get adminServerPathData => 'Të dhënat';

  @override
  String get adminServerPathImageCache => 'Memoria e fshehtë e imazheve';

  @override
  String get adminServerPathCache => 'Memoria e fshehtë';

  @override
  String get adminServerPathLogs => 'Regjistrat';

  @override
  String get adminServerPathMetadata => 'Metadata';

  @override
  String get adminServerPathTranscode => 'Transkodimi';

  @override
  String get adminServerPathWeb => 'Web';

  @override
  String get adminNoServerPathsReturned =>
      'Ky server nuk ktheu asnjë shteg serveri.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% të përdorura';
  }

  @override
  String get userActivity => 'Aktiviteti i përdoruesve';

  @override
  String get systemEvents => 'Ngjarjet e sistemit';

  @override
  String get needsAttention => 'Kërkon vëmendje';

  @override
  String get homeVideos => 'Video shtëpiake';

  @override
  String get mixedContent => 'Përmbajtje e përzier';

  @override
  String get homeVideosAndPhotos => 'Video dhe foto shtëpiake';

  @override
  String get mixedMoviesAndShows => 'Filma dhe seriale të përzier';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'Nuk u gjet asnjë regjistrim';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return 'Nuk u gjet asnjë faqe imazhi brenda arkivit .$extension.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'Renderuesi i integruar dështoi ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'Renderuesi EPUB dështoi ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'Mungon skedari lokal për lexuesin: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return 'HTTP $status gjatë hapjes së të dhënave të librit nga $uri';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'Nuk ofrohet asnjë pikëmbarim i lexueshëm libri';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'Format arkivi komiku i pambështetur: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'Shtojca e nxjerrjes CBR nuk ofrohet në këtë platformë.';

  @override
  String get failedToExtractCbrArchive => 'Nxjerrja e arkivit .cbr dështoi.';

  @override
  String get cb7ExtractionUnavailable =>
      'Nxjerrja CB7 nuk ofrohet në këtë platformë.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'Shtojca e nxjerrjes CB7 nuk ofrohet në këtë platformë.';

  @override
  String get autoHdrSwitching => 'Ndërrimi automatik i HDR';

  @override
  String get autoHdrSwitchingDescription =>
      'Aktivizo automatikisht HDR për luajtjen e videove HDR dhe rikthe modalitetin e ekranit në dalje.';

  @override
  String get whenFullscreen => 'Kur është në ekran të plotë';

  @override
  String get changeArtwork => 'Ndrysho grafikën';

  @override
  String get missing => 'Mungon';

  @override
  String get clearAllArtworkButton => 'Të pastrohen të gjitha grafikat?';

  @override
  String get clearAllArtworkWarning =>
      'Jeni i sigurt që doni të pastroni të gjitha grafikat e shkarkuara?';

  @override
  String get confirmClear => 'Konfirmo pastrimin';

  @override
  String confirmClearMessage(String itemType) {
    return 'Jeni i sigurt që doni ta pastroni këtë $itemType?';
  }

  @override
  String get uploadButton => 'Të ngarkohet?';

  @override
  String get resolutionLabel => 'Rezolucioni: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'Shfaq grafikat vetëm në gjuhën e ndërfaqes';

  @override
  String get confirmClearAll => 'Konfirmo pastrimin e të gjithave';

  @override
  String get imageUploadSuccess => 'Imazhi u ngarkua me sukses!';

  @override
  String imageUploadFailed(String error) {
    return 'Ngarkimi i imazhit dështoi: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'Caktimi i imazhit dështoi: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'Fshirja e imazhit dështoi: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'Pastrimi i të gjitha grafikave dështoi: $error';
  }

  @override
  String get yes => 'Po';

  @override
  String get posterCategory => 'Poster';

  @override
  String get backdropsCategory => 'Sfonde';

  @override
  String get bannerCategory => 'Baner';

  @override
  String get logoCategory => 'Logo';

  @override
  String get thumbnailCategory => 'Miniaturë';

  @override
  String get artCategory => 'Grafikë';

  @override
  String get discArtCategory => 'Grafika e diskut';

  @override
  String get screenshotCategory => 'Pamje ekrani';

  @override
  String get boxCoverCategory => 'Kapaku i kutisë';

  @override
  String get boxRearCoverCategory => 'Kapaku i pasmë i kutisë';

  @override
  String get menuArtCategory => 'Grafika e menysë';

  @override
  String get confirmItemPoster => 'poster';

  @override
  String get confirmItemBackdrop => 'sfond';

  @override
  String get confirmItemBanner => 'baner';

  @override
  String get confirmItemLogo => 'logo';

  @override
  String get confirmItemThumbnail => 'miniaturë';

  @override
  String get confirmItemArt => 'grafikë';

  @override
  String get confirmItemDiscArt => 'grafikë disku';

  @override
  String get confirmItemScreenshot => 'pamje ekrani';

  @override
  String get confirmItemBoxCover => 'kapak kutie';

  @override
  String get confirmItemBoxRearCover => 'kapak i pasmë kutie';

  @override
  String get confirmItemMenuArt => 'grafikë menyje';

  @override
  String get resolutionAll => 'Të gjitha';

  @override
  String get resolutionHigh => 'E lartë (1080p+)';

  @override
  String get resolutionMedium => 'Mesatare (720p)';

  @override
  String get resolutionLow => 'E ulët (<720p)';

  @override
  String get sources => 'Burimet';

  @override
  String get audiobookChapters => 'Kapitujt';

  @override
  String get audiobookBookmarks => 'Faqeshënuesit';

  @override
  String get audiobookNotes => 'Shënimet';

  @override
  String get audiobookQueue => 'Radha';

  @override
  String get audiobookTimeline => 'Vija kohore';

  @override
  String get audiobookTimelineEmpty => 'Vija kohore është bosh';

  @override
  String get audiobookFocusedTimeline => 'Vija kohore e fokusuar';

  @override
  String get audiobookFullTimeline => 'Full Timeline';

  @override
  String get audiobookExportBookmarks => 'Eksporto faqeshënuesit';

  @override
  String get audiobookExportNotes => 'Eksporto shënimet';

  @override
  String get audiobookExportAll => 'Eksporto të gjitha';

  @override
  String audiobookExportSuccess(String path) {
    return 'U eksportua te $path';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'Eksportimi dështoi: $error';
  }

  @override
  String get audiobookLyrics => 'Tekstet';

  @override
  String get audiobookAddBookmark => 'Shto faqeshënues';

  @override
  String get audiobookAddNote => 'Shto shënim';

  @override
  String get audiobookEditNote => 'Redakto shënimin';

  @override
  String get audiobookNoteHint => 'Shkruaj një shënim për këtë moment';

  @override
  String get audiobookSleepTimer => 'Kohëmatësi i gjumit';

  @override
  String get audiobookSleepOff => 'Fikur';

  @override
  String get audiobookSleepEndOfChapter => 'Fundi i kapitullit';

  @override
  String get audiobookSleepCustom => 'I personalizuar';

  @override
  String audiobookSleepRemaining(String remaining) {
    return '$remaining të mbetura';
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
  String get audiobookPlaybackSpeed => 'Shpejtësia e luajtjes';

  @override
  String get audiobookRemainingTime => 'Të mbetura';

  @override
  String get audiobookElapsedTime => 'Të kaluara';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return 'Prapa ${seconds}s';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return 'Përpara ${seconds}s';
  }

  @override
  String get audiobookPreviousChapter => 'Kapitulli i mëparshëm';

  @override
  String get audiobookNextChapter => 'Kapitulli tjetër';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'Kapitulli $current nga $total';
  }

  @override
  String get audiobookNoChapters => 'Pa kapituj';

  @override
  String get audiobookNoBookmarks => 'Ende pa faqeshënues';

  @override
  String get audiobookNoNotes => 'Ende pa shënime';

  @override
  String audiobookBookmarkAdded(String position) {
    return 'Faqeshënuesi u shtua te $position';
  }

  @override
  String get audiobookSpeedReset => 'Rivendos në 1.0x';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'Ruaj';

  @override
  String get audiobookCancel => 'Anulo';

  @override
  String get audiobookDelete => 'Fshi';

  @override
  String get subtitlePreferencesDescription =>
      'Ndrysho modalitetet e titrave, gjuhët e parazgjedhura, pamjen dhe opsionet e renderimit.';

  @override
  String get subtitleRendering => 'Renderimi i titrave';

  @override
  String get displayOptions => 'Opsionet e shfaqjes';

  @override
  String get releaseDateAscending => 'Data e publikimit (Në rritje)';

  @override
  String get releaseDateDescending => 'Data e publikimit (Në zbritje)';

  @override
  String get groupContributions => 'Grupo kontributet';

  @override
  String get groupMultipleRoles => 'Grupo rolet e shumta';

  @override
  String get libraryWriteAccessWarningTitle =>
      'Paralajmërim për aksesin e shkrimit në bibliotekë';

  @override
  String get libraryWriteAccessHowToFix => 'Si ta rregulloni këtë:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. Jepini leje shkrimi përdoruesit të shërbimit Jellyfin (p.sh. jellyfin ose PUID/PGID i Docker) për dosjet e bibliotekës suaj të medias në server.\n\n2. Ose shkoni te Paneli i Jellyfin -> Bibliotekat, redaktoni këtë bibliotekë dhe çaktivizoni \'Ruaj grafikat në dosjet e medias\' për t\'i ruajtur grafikat në bazën e brendshme të të dhënave të Jellyfin.';

  @override
  String get dismiss => 'Mbyll';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'Biblioteka juaj \"$libraryName\" është konfiguruar t\'i ruajë grafikat drejtpërdrejt në dosjet e medias (\'Ruaj grafikat në dosjet e medias\' është aktiv). Megjithatë, Jellyfin testoi aksesin e shkrimit dhe nuk ka leje të shkruajë skedarë në këtë direktori:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Duket se Jellyfin nuk arriti t\'i përditësojë grafikat. Biblioteka juaj është konfiguruar t\'i ruajë grafikat drejtpërdrejt në dosjet e medias (\'Ruaj grafikat në dosjet e medias\' është aktiv). Ky gabim zakonisht ndodh kur procesi i serverit Jellyfin nuk ka leje të shkruajë skedarë në direktoritë tuaja të medias.';

  @override
  String get replay => 'Luaj sërish';

  @override
  String get fileInformation => 'Informacioni i skedarit';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'Madhësia: $size  •  Formati: $format';
  }

  @override
  String dateCreatedFormat(Object date) {
    return 'Date Added: $date';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'Shfaq të gjitha ($count) pistat audio';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'Shfaq të gjitha ($count) pistat e titrave';
  }

  @override
  String get checkingDirectPlay =>
      'Po kontrollohet aftësia e luajtjes së drejtpërdrejtë...';

  @override
  String get directPlayCapabilityLabel =>
      'Aftësia e luajtjes së drejtpërdrejtë: ';

  @override
  String get forced => 'Të detyruara';

  @override
  String get transcodeContainerNotSupported =>
      'Formati i kontejnerit nuk mbështetet nga luajtësi.';

  @override
  String get transcodeVideoCodecNotSupported =>
      'Kodeku i videos nuk mbështetet.';

  @override
  String get transcodeAudioCodecNotSupported =>
      'Kodeku i audios nuk mbështetet.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'Formati i titrave nuk mbështetet (kërkon djegie mbi video).';

  @override
  String get transcodeAudioProfileNotSupported =>
      'Profili i audios nuk mbështetet.';

  @override
  String get transcodeVideoProfileNotSupported =>
      'Profili i videos nuk mbështetet.';

  @override
  String get transcodeVideoLevelNotSupported =>
      'Niveli i videos nuk mbështetet.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'Rezolucioni i videos nuk mbështetet nga kjo pajisje.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'Thellësia e bitit të videos nuk mbështetet.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'Shpejtësia e kuadrove të videos nuk mbështetet.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'Bitrate-i i skedarit e tejkalon kufirin e transmetimit të luajtësit.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'Bitrate-i i videos e tejkalon kufirin e transmetimit.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'Bitrate-i i audios e tejkalon kufirin e transmetimit.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'Numri i kanaleve audio nuk mbështetet.';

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
  String get sortAlphabetical => 'Alfabetike';

  @override
  String get sortReleaseAscending => 'Renditja e publikimit (Në rritje)';

  @override
  String get sortReleaseDescending => 'Renditja e publikimit (Në zbritje)';

  @override
  String get sortCustomDragDrop => 'E personalizuar (Tërhiq dhe lësho)';

  @override
  String sortCurrent(String option) {
    return 'Sort: $option';
  }

  @override
  String get playlistSortOptions =>
      'Opsionet e renditjes së listës së luajtjes';

  @override
  String playlistSortPill(String sort) {
    return 'Sort: $sort';
  }

  @override
  String playlistFilterPill(String filter) {
    return 'Filter: $filter';
  }

  @override
  String get resetSort => 'Rivendos renditjen';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'Shiko sërish S$season:E$episode';
  }

  @override
  String get rewatchPlaylist => 'Shiko sërish listën e luajtjes';

  @override
  String get noSubtitlesFound => 'Nuk u gjet asnjë titër.';

  @override
  String get adminControls => 'Kontrollet e administratorit';

  @override
  String get impellerRendering => 'Motori i renderimit (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller është renderuesi modern i GPU-së i Flutter për animacione më të buta dhe më pak ndërprerje. Në disa TV box dhe GPU të vjetra mund të shkaktojë defekte ose video të zezë; çaktivizoje nëse i vëren. Automatik zgjedh parazgjedhjen më të mirë për pajisjen tuaj. Rinis Moonfin për ta zbatuar.';

  @override
  String get impellerAuto => 'Automatik';

  @override
  String get impellerOn => 'Ndezur';

  @override
  String get impellerOff => 'Fikur';

  @override
  String get impellerRestartTitle => 'Kërkohet rinisje';

  @override
  String get impellerRestartMessage =>
      'Moonfin duhet të rinisë për të ndryshuar motorin e renderimit. Mbylle aplikacionin tani, pastaj hape sërish për ta zbatuar.';

  @override
  String get impellerCloseNow => 'Mbyll aplikacionin tani';

  @override
  String get adminRefreshLibrary => 'Rifresko bibliotekën';

  @override
  String get adminRefreshAllLibraries => 'Rifresko të gjitha bibliotekat';

  @override
  String get adminRepoSortDateOldest =>
      'Data e shtimit (Më të vjetrat në fillim)';

  @override
  String get adminRepoSortDateNewest =>
      'Data e shtimit (Më të rejat në fillim)';

  @override
  String get adminRepoSortNameAsc => 'Alfabetike (A deri Z)';

  @override
  String get adminRepoSortNameDesc => 'Alfabetike (Z deri A)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'Po ngarkohet analitika e serverit... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'Përputh me burimin';

  @override
  String get imdbTop250Movies => '250 filmat më të mirë në IMDb';

  @override
  String get imdbTop250TvShows => '250 serialet më të mira në IMDb';

  @override
  String get imdbMostPopularMovies => 'Filmat më popullorë në IMDb';

  @override
  String get imdbMostPopularTvShows => 'Serialet më popullore në IMDb';

  @override
  String get imdbLowestRatedMovies => 'Filmat me vlerësimin më të ulët në IMDb';

  @override
  String get imdbTopEnglishMovies => 'Filmat anglisht më të vlerësuar në IMDb';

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
  String get playlistTypeAudiobook => 'Audiolibër';

  @override
  String get playlistTypeBook => 'Libër';

  @override
  String get playlistTypePhoto => 'Photo';

  @override
  String get playlistTypeMixed => 'Mixed';

  @override
  String get videoPlaylistsSection => 'Video Playlists';

  @override
  String get musicVideoPlaylistsSection => 'Music Video Playlists';

  @override
  String get audioPlaylistsSection => 'Listat e luajtjes audio';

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
  String get filterTrailers => 'Trailerat';

  @override
  String get filterExtras => 'Ekstra';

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
  String get seerrOriginalLanguage => 'Gjuha origjinale';

  @override
  String get seerrRuntime => 'Koha e ekzekutimit';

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
  String get setupStyleClassic => 'Klasik';

  @override
  String get setupStyleModern => 'Moderne';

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
  String get setupStylePremiere => 'Premiera';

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
  String get autoDownloadKeepAll => 'Të gjitha';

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
  String get autoDownloadDeleteNever => 'kurrë';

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
  String get downloadNotificationRunning => 'Po shkarkohet';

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
  String get animationSpeedMedium => 'E mesme';

  @override
  String get animationSpeedFast => 'Fast';

  @override
  String get animationSpeedOff => 'Fikur';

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
  String get bottomNavbarTabsAutomatic => 'Automatik';

  @override
  String get bottomNavbarTabsPinned => 'Pinned';

  @override
  String get bottomNavbarTabsAvailable => 'Në dispozicion';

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
  String get integrations => 'Integrimet';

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
  String get settingsAdvancedSection => 'Të avancuara';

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
  String get playlistSortReleaseDate => 'Data e publikimit';

  @override
  String get playlistSortCriticRating => 'Critic Rating';

  @override
  String get playlistSortRuntime => 'Koha e ekzekutimit';

  @override
  String get playlistSortLastPlayed => 'Luajtur së fundi';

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
  String get librarySortAlbum => 'Albumi';

  @override
  String get librarySortArtist => 'Artist';

  @override
  String get librarySortTrackNumber => 'Track Number';

  @override
  String get librarySortGenre => 'Zhanri';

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
  String get detailsBackdropFit => 'Përshtatet';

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
  String get recordPromptNow => 'Tani';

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
  String get siloApproveSignInApprove => 'Mirato';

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
  String get calendarSettingsView => 'Shiko';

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
  String get calendarSettingsSpecials => 'Speciale';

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
  String get calendarSettingsColorByType => 'Lloji';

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
  String get calendarSettingsActions => 'Veprimet';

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
  String get afterHoursPlay => 'Luaj';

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
  String get afterHoursStart => 'Fillimi';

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
  String get afterHoursCastStatic => 'Statik';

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
  String get topNavbarStyleClassic => 'Klasik';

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
  String get sidebarStyleClassic => 'Klasik';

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
  String get sharedKeep => 'Mbaj';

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
  String get originalTitleModeOff => 'Fikur';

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
  String get readerThemeOriginal => 'Origjinale';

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
  String get readerFontBook => 'Libër';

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
