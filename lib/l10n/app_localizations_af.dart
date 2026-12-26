// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Afrikaans (`af`).
class AppLocalizationsAf extends AppLocalizations {
  AppLocalizationsAf([String locale = 'af']) : super(locale);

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
  String get animeMarkerPending => 'Hangende';

  @override
  String get animeMarkerRecap => 'Recap';

  @override
  String get interfaceLanguage => 'Koppelvlaktaal';

  @override
  String get systemLanguageDefault => 'Stelselverstek';

  @override
  String get signIn => 'Meld aan';

  @override
  String get signingIn => 'Signing in...';

  @override
  String get empty => 'Leeg';

  @override
  String connectingToServer(String serverName) {
    return 'Koppel tans aan $serverName';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'Wagwoord';

  @override
  String get username => 'Gebruikersnaam';

  @override
  String get email => 'E-pos';

  @override
  String get quickConnectInstruction =>
      'Voer hierdie kode op jou bediener se webkontroleskerm in:';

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
  String get waitingForAuthorization => 'Wag tans vir magtiging …';

  @override
  String get back => 'Terug';

  @override
  String get serverUnavailable => 'Bediener is nie beskikbaar nie';

  @override
  String get loginFailed => 'Kon nie aanmeld nie';

  @override
  String get loginForbidden =>
      'This account can\'t sign in right now. It may be outside its allowed hours, locked or disabled. Try again later or ask an administrator.';

  @override
  String quickConnectUnavailable(String detail) {
    return 'QuickConnect nie beskikbaar nie: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'QuickConnect nie beskikbaar nie ($status): $detail';
  }

  @override
  String get whosWatching => 'Wie kyk?';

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
  String get accountActive => 'Aktief';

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
  String get avatarPickerPeople => 'Mense';

  @override
  String get avatarPickerAnimals => 'Animals';

  @override
  String get avatarPickerUse => 'Use this avatar';

  @override
  String get avatarPickerUpdated => 'Profile picture updated';

  @override
  String get avatarPickerUploadPhoto => 'Upload a photo';

  @override
  String get avatarPickerNow => 'Nou';

  @override
  String get avatarPickerNew => 'New';

  @override
  String get avatarPickerYourPicture => 'Your picture now';

  @override
  String get avatarPickerKeepCurrent => 'Keep your current picture';

  @override
  String get addUser => 'Voeg gebruiker by';

  @override
  String get selectServer => 'Kies Bediener';

  @override
  String appVersionFooter(String version) {
    return 'Moonfin weergawe $version';
  }

  @override
  String get savedServers => 'Gestoorde bedieners';

  @override
  String get discoveredServers => 'Ontdekte bedieners';

  @override
  String get noneFound => 'Geen gevind nie';

  @override
  String get unableToConnectToServer => 'Kan nie aan bediener koppel nie';

  @override
  String get addServer => 'Voeg bediener by';

  @override
  String get embyConnect => 'Emby Koppel';

  @override
  String get removeServer => 'Verwyder bediener';

  @override
  String removeServerConfirmation(String serverName) {
    return 'Verwyder \"$serverName\" van jou bedieners?';
  }

  @override
  String get cancel => 'Kanselleer';

  @override
  String get remove => 'Verwyder';

  @override
  String get connectToServer => 'Koppel aan bediener';

  @override
  String get serverAddress => 'Bedieneradres';

  @override
  String get serverAddressHint => 'https://jou-bediener.voorbeeld.com';

  @override
  String get connect => 'Koppel';

  @override
  String get secureStorageUnavailable => 'Veilige berging nie beskikbaar nie';

  @override
  String get secureStorageUnavailableMessage =>
      'Moonfin kon nie toegang tot jou stelselsleutelring kry nie. Aanmelding kan voortgaan, maar veilige tokenberging is dalk onbeskikbaar totdat die sleutelring ontsluit is.';

  @override
  String get ok => 'OK';

  @override
  String get settingsAppearanceTheme => 'App Tema';

  @override
  String get detailScreenStyle => 'Besonderhedeskermstyl';

  @override
  String get detailScreenStyleSubtitle =>
      'Klassiek is die oorspronklike gesentreerde Moonfin-uitleg. Modern is \'n responsiewe filmiese uitleg.';

  @override
  String detailScreenStyleTreeDescription(String themeName) {
    return 'Used for music, books and playlists while $themeName\'s layout is on';
  }

  @override
  String get detailScreenStyleMoonfin => 'Klassiek';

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
  String get spotlightCollectionsCard => 'Versamelings';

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
  String get detailScreenStylePremiere => 'Première';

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
  String get expandedTabs => 'Uitgebreide oortjies';

  @override
  String get expandedTabsSubtitle =>
      'Wys oortjie-inhoud outomaties terwyl jy deur die oortjies blaai. Skakel af om elke oortjie self oop en toe te maak.';

  @override
  String get showTechnicalDetails => 'Wys tegniese besonderhede?';

  @override
  String get showTechnicalDetailsSubtitle =>
      'Wys kodek-, resolusie- en stroominligting in die baniersamevatting';

  @override
  String get detailShowFullDate => 'Show Full Date';

  @override
  String get detailShowFullDateSubtitle =>
      'Show the full release or air date instead of only the year on details pages';

  @override
  String get recommendationSystem => 'Aanbevelingstelsel';

  @override
  String get recommendationSystemSubtitle =>
      'Gebruik die Moonfin Recommends-algoritme vir jou plaaslike biblioteek of TMDb se aanlyn ooreenkomsmetrieke. Let wel: aanlyn aanbevelings vereis Seerr-integrasie.';

  @override
  String get recommendationSystemMoonfin => 'Moonfin Recommends';

  @override
  String get recommendationSystemJellyfin => 'Server Recommends';

  @override
  String get recommendationSystemTmdb => 'TMDb-ooreenkoms';

  @override
  String get recommendationSystemHybrid => 'Hybrid';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'Beperk volgens ouderdomsgradering?';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'Beperk Moonfin Recommends-voorstelle volgens die ouderdomsgradering van die teikenmedia';

  @override
  String get interfaceStyle => 'Koppelvlakstyl';

  @override
  String get interfaceStyleSubtitle =>
      'Outomaties pas by jou toestel aan. Kies Apple of Material om \'n spesifieke voorkoms af te dwing.';

  @override
  String get appIcon => 'App Icon';

  @override
  String get appIconClassic => 'Klassiek';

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
  String get interfaceStyleAutomatic => 'Outomaties';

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
  String get interfaceLayoutAutomatic => 'Outomaties';

  @override
  String get interfaceLayoutTv => 'TV';

  @override
  String get interfaceLayoutDesktop => 'Rekenaar';

  @override
  String get interfaceLayoutPhone => 'Phone';

  @override
  String get glassQuality => 'Glaskwaliteit';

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
      'Outo kies die beste glaseffek vir hierdie toestel. Vol dwing werklike vervaging af; Verminderd gebruik \'n ligte glas wat GPU-krag spaar.';

  @override
  String get glassQualityAuto => 'Outo';

  @override
  String get glassQualityFull => 'Vol';

  @override
  String get glassQualityReduced => 'Verminderd';

  @override
  String get performanceMode => 'Werkverrigting';

  @override
  String get performanceModeSubtitle =>
      'Auto measures this device and holds back on the ones short on memory, which keeps fewer images in memory and leaves trailers as still images. Takes full effect on the next launch.';

  @override
  String get performanceModeAuto => 'Outo';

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
  String get rendererModeAuto => 'Outo';

  @override
  String get rendererModeSkia => 'Skia';

  @override
  String get trailerPreviewHeldBack =>
      'Off because Performance is set to Reduced for this device';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'Skakel tussen Moonfin en Neon Pulse sonder om die toepassing te herbegin';

  @override
  String get customThemeTitle => 'Pasgemaakte tema';

  @override
  String get customThemeSubtitle =>
      'Pasgemaakte temas verander visuele elemente regoor Moonfin. Kies een van hierdie opsies wat by jou styl pas.';

  @override
  String get keyboardStyle => 'Keyboard Style';

  @override
  String get keyboardStyleDescription =>
      'Native uses your TV\'s own keyboard. Classic is the original Moonfin keyboard. Glass is a frosted panel with larger keys. Docked fills the bottom of the screen and shows what you type above the keys.';

  @override
  String get keyboardStyleNative => 'Native';

  @override
  String get keyboardStyleClassic => 'Klassiek';

  @override
  String get keyboardStyleGlass => 'Glas';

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
      'Huidige Moonfin-voorkoms waarvan jy almal begin hou het';

  @override
  String get themeNeonPulse => 'Neon polsslag';

  @override
  String get themeNeonPulseSubtitle =>
      'Synthwave-stilering met magenta-gloed, siaan-teks en sterker chroomkontras';

  @override
  String get themeGlass => 'Glas';

  @override
  String get themeGlassSubtitle =>
      'Vloeibare-glas-styl met \'n drywende gradiëntagtergrond, gevroste oppervlakke en \'n Apple-blou aksent';

  @override
  String get theme8BitHero => '8-bit-held';

  @override
  String get theme8BitHeroSubtitle =>
      'Retro pixelkuns-styl met \'n growwe palet, blokkerige rande, harde valskaduwees en \'n pixel-lettertipe';

  @override
  String get embyConnectSignInSubtitle =>
      'Meld aan met jou Emby Connect-rekening';

  @override
  String get emailOrUsername => 'E-pos of Gebruikersnaam';

  @override
  String get selectAServer => 'Kies \'n bediener';

  @override
  String get tryAgain => 'Probeer weer';

  @override
  String get noLinkedServers =>
      'Geen bedieners gekoppel aan hierdie Emby Connect-rekening nie';

  @override
  String get invalidEmbyConnectCredentials =>
      'Ongeldige Emby Connect-eiebewyse';

  @override
  String get invalidEmbyConnectLogin =>
      'Ongeldige Emby Connect-gebruikernaam of wagwoord';

  @override
  String get embyConnectExchangeNotSupported =>
      'Bediener ondersteun nie Emby Connect-uitruil nie';

  @override
  String get embyConnectNetworkError =>
      'Netwerkfout tydens kontak met Emby Connect of die geselekteerde bediener';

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
  String get loadingLinkedServers => 'Laai tans gekoppelde bedieners...';

  @override
  String get connectingToServerEllipsis => 'Koppel tans aan bediener …';

  @override
  String get noReachableAddress => 'Geen bereikbare adres verskaf nie';

  @override
  String get invalidServerExchangeResponse =>
      'Ongeldige antwoord vanaf bedieneruitruileindpunt';

  @override
  String unableToConnectTo(String target) {
    return 'Kan nie aan $target koppel nie';
  }

  @override
  String get exitApp => 'Verlaat Moonfin?';

  @override
  String get exitAppConfirmation => 'Is jy seker jy wil uitgaan?';

  @override
  String get exit => 'Verlaat';

  @override
  String get gameMenu => 'Kieslys';

  @override
  String get gamePaused => 'Gepouseer';

  @override
  String get gameSaveState => 'Stoor toestand';

  @override
  String get games => 'Speletjies';

  @override
  String get gameLoadState => 'Laai toestand';

  @override
  String get gameFastForward => 'Vinnig vorentoe';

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
  String get gameEmulatorSettings => 'Emulator-instellings';

  @override
  String get gameNoCoreOptions =>
      'Hierdie kern het geen verstelbare opsies nie.';

  @override
  String get gameHoldToOpenMenu => 'Hou in om die kieslys oop te maak';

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
      'Speletjies word nog nie op hierdie toestel ondersteun nie.';

  @override
  String get noHomeRowsLoaded => 'Geen tuisrye kon gelaai word nie';

  @override
  String get noHomeRowsHint =>
      'Probeer aktiewe huisafdelings verfris of verminder.';

  @override
  String get retryHomeRows => 'Herprobeer Tuisrye';

  @override
  String get guide => 'Gids';

  @override
  String get recordings => 'Opnames';

  @override
  String get schedule => 'Skedule';

  @override
  String get series => 'Reekse';

  @override
  String get noItemsFound => 'Geen items gevind nie';

  @override
  String get home => 'Tuis';

  @override
  String get browseAll => 'Blaai deur alles';

  @override
  String get genres => 'Genres';

  @override
  String get collectionPlaceholder => 'Versamelingitems sal hier verskyn';

  @override
  String get browseByLetter => 'Blaai per letter';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'Alfabetiese blaai sal hier verskyn';

  @override
  String get suggestions => 'Voorstelle';

  @override
  String get suggestionsPlaceholder => 'Voorgestelde items sal hier verskyn';

  @override
  String get failedToLoadLibraries => 'Kon nie biblioteke laai nie';

  @override
  String get noLibrariesFound => 'Geen biblioteke gevind nie';

  @override
  String get library => 'Biblioteek';

  @override
  String get displaySettings => 'Vertoon instellings';

  @override
  String get allGenres => 'Alle genres';

  @override
  String get noGenresFound => 'Geen genres gevind nie';

  @override
  String failedToLoadFolderError(String error) {
    return 'Kon nie vouer laai nie: $error';
  }

  @override
  String get thisFolderIsEmpty => 'Hierdie vouer is leeg';

  @override
  String itemCountLabel(int count) {
    return '$count items';
  }

  @override
  String get failedToLoadFavorites => 'Kon nie gunstelinge laai nie';

  @override
  String get retry => 'Probeer weer';

  @override
  String get noFavoritesYet => 'Nog geen gunstelinge nie';

  @override
  String get favorites => 'Gunstelinge';

  @override
  String totalCountItems(int count) {
    return '$count Items';
  }

  @override
  String get continuing => 'Gaan voort';

  @override
  String get ended => 'Geëindig';

  @override
  String get seriesStatusUnreleased => 'Unreleased';

  @override
  String get sortAndFilter => 'Sorteer & Filter';

  @override
  String get type => 'Tik';

  @override
  String get sortBy => 'Sorteer volgens';

  @override
  String get display => 'Vertoon';

  @override
  String get imageType => 'Tipe beeld';

  @override
  String get posterSize => 'Plakkaat Grootte';

  @override
  String get small => 'Klein';

  @override
  String get medium => 'Medium';

  @override
  String get large => 'Groot';

  @override
  String get extraLarge => 'Ekstra groot';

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
  String get views => 'Uitsigte';

  @override
  String get albums => 'Albums';

  @override
  String get albumArtists => 'Album Kunstenaars';

  @override
  String get artists => 'Kunstenaars';

  @override
  String get bookmarks => 'Boekmerke';

  @override
  String get noSavedBookmarks =>
      'Nog geen gestoorde boekmerke vir hierdie titel nie.';

  @override
  String get openBook => 'Maak Boek oop';

  @override
  String get chapter => 'Hoofstuk';

  @override
  String get page => 'Bladsy';

  @override
  String get bookmark => 'Boekmerk';

  @override
  String get justNow => 'Netnou';

  @override
  String minutesAgo(int count) {
    return '${count}m gelede';
  }

  @override
  String hoursAgo(int count) {
    return '${count}h gelede';
  }

  @override
  String daysAgo(int count) {
    return '${count}d gelede';
  }

  @override
  String get discoverySubjects => 'Ontdekkingsonderwerpe';

  @override
  String get apply => 'Pas toe';

  @override
  String get openLink => 'Maak skakel oop';

  @override
  String get scanWithYourPhone => 'Skandeer met jou foon';

  @override
  String get audiobookGenres => 'Oudioboek genres';

  @override
  String get scrollLeft => 'Blaai links';

  @override
  String get scrollRight => 'Blaai regs';

  @override
  String get scrollToTop => 'Scroll to top';

  @override
  String get couldNotLoadGenre =>
      'Kon nie hierdie genre op die oomblik laai nie.';

  @override
  String get continueReading => 'Lees verder';

  @override
  String get savedHighlights => 'Gestoorde hoogtepunte';

  @override
  String get continueListening => 'Hou aan luister';

  @override
  String get listen => 'Luister';

  @override
  String get resume => 'Hervat';

  @override
  String get failedToLoadLibrary => 'Kon nie biblioteek laai nie';

  @override
  String get popularNow => 'Gewild Nou';

  @override
  String get savedForLater => 'Gestoor vir later';

  @override
  String get topListens => 'Top luister';

  @override
  String get unreadDiscoveries => 'Ongeleesde ontdekkings';

  @override
  String get pickUpAgain => 'Tel weer op';

  @override
  String get bookHighlightsDescription =>
      'Jou boeke met hoogtepunte, gunstelinge of leesvordering.';

  @override
  String get handPickedFromLibrary => 'Met die hand gekies uit jou biblioteek.';

  @override
  String get handPickedFromListeningQueue =>
      'Met die hand gekies uit jou luisterry.';

  @override
  String get booksWithHighlights =>
      'Boeke met hoogtepunte, gunstelinge of leesvordering.';

  @override
  String get jumpBackNarration =>
      'Spring terug in vertelling sonder om na jou plek te soek.';

  @override
  String get unreadBooksReady =>
      'Ongeleesde boeke gereed vir die volgende stil uur.';

  @override
  String get quickAccessFavorites =>
      'Vinnige toegang tot die boeke waarna jy telkens terugkom.';

  @override
  String get searchAudiobooks => 'Soek oudioboeke';

  @override
  String get searchYourLibrary => 'Soek jou biblioteek';

  @override
  String get pickUpStory => 'Tel die storie op waar jy opgehou het';

  @override
  String get savedPlacesChapters =>
      'Jou gestoorde plekke en onvoltooide hoofstukke';

  @override
  String authorsCount(int count) {
    return '$count skrywers';
  }

  @override
  String genresCount(int count) {
    return '$count genres';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent% voltooi';
  }

  @override
  String get readyWhenYouAre => 'Klaar wanneer jy is';

  @override
  String get details => 'Besonderhede';

  @override
  String get listeningRoom => 'Luisterkamer';

  @override
  String get bookmarksAndProgress => 'Boekmerke en vordering';

  @override
  String titlesArrangedForBrowsing(int count) {
    return '$count titels gereël vir lees-eerste blaai.';
  }

  @override
  String get titles => 'Titels';

  @override
  String get allTitles => 'Alle titels';

  @override
  String get authors => 'Skrywers';

  @override
  String get browseByAuthor => 'Blaai deur Skrywer';

  @override
  String get browseByGenre => 'Blaai deur Genre';

  @override
  String get discover => 'Ontdek';

  @override
  String get noBookmarkedItems => 'Nog geen geboekmerkte items nie';

  @override
  String get nothingMatchesSection =>
      'Niks pas nog by hierdie afdeling nie. Probeer \'n ander oortjie of kom terug nadat die biblioteeksinkronisering voltooi is.';

  @override
  String get audiobooks => 'Oudioboeke';

  @override
  String noLabelFound(String label) {
    return 'Geen $label gevind nie';
  }

  @override
  String get folder => 'Vouer';

  @override
  String get filters => 'Filters';

  @override
  String get readingStatus => 'Leesstatus';

  @override
  String get playedStatus => 'Gespeel Status';

  @override
  String get readStatus => 'Lees';

  @override
  String get watched => 'Gekyk';

  @override
  String get unread => 'Ongelees';

  @override
  String get unwatched => 'Ongekyk';

  @override
  String get seriesStatus => 'Reeks Status';

  @override
  String get allLibraries => 'Alle biblioteke';

  @override
  String get books => 'Boeke';

  @override
  String get latestBooks => 'Nuutste boeke';

  @override
  String get latestAudiobooks => 'Nuutste oudioboeke';

  @override
  String get latestComics => 'Latest Comics';

  @override
  String get comics => 'Comics';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count boeke',
      one: '1 boek',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'Boek';

  @override
  String get bookFormatAudiobook => 'Oudioboek';

  @override
  String get bookFormatComic => 'Comic';

  @override
  String get noBooksFound => 'Geen boeke vir hierdie skrywer gevind nie.';

  @override
  String get noBooksFoundDescription =>
      'This library does not contain any books, audiobooks, or comics yet.';

  @override
  String bookPercentRead(int percent) {
    return '$percent% gelees';
  }

  @override
  String bookTimeLeft(String time) {
    return '$time oor';
  }

  @override
  String get bookHeroRead => 'Lees';

  @override
  String get bookHeroListen => 'Luister';

  @override
  String get author => 'Skrywer';

  @override
  String get unknownAuthor => 'Onbekende skrywer';

  @override
  String get uncategorized => 'Ongekategoriseer';

  @override
  String get overview => 'Oorsig';

  @override
  String get noLibrivoxDescription =>
      'Geen beskrywing verskaf deur LibriVox vir hierdie titel nog nie.';

  @override
  String get readers => 'Lesers';

  @override
  String get openLinks => 'Maak skakels oop';

  @override
  String get librivoxPage => 'LibriVox-bladsy';

  @override
  String get internetArchive => 'Internet Argief';

  @override
  String get rssFeed => 'RSS-stroom';

  @override
  String get downloadZip => 'Laai Zip af';

  @override
  String sectionCountLabel(int count) {
    return '$count afdelings';
  }

  @override
  String firstPublished(int year) {
    return 'Eerste gepubliseer $year';
  }

  @override
  String get noOpenLibraryOverview =>
      'Geen oorsig beskikbaar vanaf Open Library vir hierdie titel nog nie.';

  @override
  String get subjects => 'Vakke';

  @override
  String get all => 'Almal';

  @override
  String booksCount(int count) {
    return '$count boeke';
  }

  @override
  String get couldNotLoadSubject =>
      'Kon nie hierdie onderwerp op die oomblik laai nie.';

  @override
  String get audiobookDetails => 'Oudioboekbesonderhede';

  @override
  String authorsCountTitle(int count) {
    return '$count Skrywers';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count oudioboeke',
      one: '1 oudioboek',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'Snitlys';

  @override
  String get itemListPlaceholder => 'Itemlys sal hier verskyn';

  @override
  String get failedToLoad => 'Kon nie laai nie';

  @override
  String get delete => 'Skrap';

  @override
  String get save => 'Stoor';

  @override
  String get moreLikeThis => 'Meer soos hierdie';

  @override
  String get castAndCrew => 'Rolverdeling en span';

  @override
  String get collection => 'Versameling';

  @override
  String get episodes => 'Episodes';

  @override
  String get nextUp => 'Volgende';

  @override
  String get seasons => 'Seisoene';

  @override
  String get chapters => 'Hoofstukke';

  @override
  String get features => 'Kenmerke';

  @override
  String get movies => 'Flieks';

  @override
  String get musicVideos => 'Musiekvideo\'s';

  @override
  String get other => 'Ander';

  @override
  String get discography => 'Diskografie';

  @override
  String get similarArtists => 'Soortgelyke kunstenaars';

  @override
  String get tableOfContents => 'Inhoudsopgawe';

  @override
  String get tracklist => 'Snitlys';

  @override
  String discNumber(int number) {
    return 'Skyf $number';
  }

  @override
  String get biography => 'Biografie';

  @override
  String get authorDetails => 'Skrywer besonderhede';

  @override
  String get noOverviewAvailable =>
      'Nog geen oorsig beskikbaar vir hierdie titel nie.';

  @override
  String get noBiographyAvailable =>
      'Geen biografie beskikbaar vir hierdie skrywer nie.';

  @override
  String get unableToLoadAuthorDetails =>
      'Kan nie nou outeurbesonderhede laai nie.';

  @override
  String published(int year) {
    return 'Gepubliseer $year';
  }

  @override
  String get publicationDateUnknown => 'Publikasiedatum onbekend';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Seisoene',
      one: '1 Seisoen',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return 'Eindig by $time';
  }

  @override
  String get items => 'Items';

  @override
  String get extras => 'Ekstras';

  @override
  String get additionalParts => 'Additional Parts';

  @override
  String get behindTheScenes => 'Agter die skerms';

  @override
  String get deletedScenes => 'Geskrapte tonele';

  @override
  String get featurettes => 'Featurettes';

  @override
  String get interviews => 'Onderhoude';

  @override
  String get scenes => 'Tonele';

  @override
  String get shorts => 'Kortfilms';

  @override
  String get trailers => 'Lokprente';

  @override
  String timeRemaining(String time) {
    return '$time oor';
  }

  @override
  String endsIn(String time) {
    return 'Eindig oor $time';
  }

  @override
  String get view => 'Uitsig';

  @override
  String get resumeReading => 'Hervat lees';

  @override
  String get read => 'Lees';

  @override
  String resumeFrom(String position) {
    return 'Hervat vanaf $position';
  }

  @override
  String get play => 'Speel';

  @override
  String get startOver => 'Begin oor';

  @override
  String get restart => 'Herbegin';

  @override
  String get readOffline => 'Lees Vanlyn';

  @override
  String get playOffline => 'Speel vanlyn';

  @override
  String get audio => 'Oudio';

  @override
  String get subtitles => 'Onderskrifte';

  @override
  String get version => 'Weergawe';

  @override
  String get cast => 'Cast';

  @override
  String get castMembers => 'Cast';

  @override
  String get trailer => 'Lokprent';

  @override
  String get finished => 'Klaar';

  @override
  String get favorited => 'Gunsteling';

  @override
  String get favorite => 'Gunsteling';

  @override
  String get playlist => 'Snitlys';

  @override
  String get downloaded => 'Afgelaai';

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
  String get downloadAll => 'Laai Alles af';

  @override
  String get download => 'Laai af';

  @override
  String get deleteDownloaded => 'Vee afgelaai uit';

  @override
  String get goToSeries => 'Gaan na Reeks';

  @override
  String get goToAlbum => 'Gaan na Album';

  @override
  String get goToArtist => 'Gaan na Kunstenaar';

  @override
  String get goToAlbumOrArtist => 'Go to Album or Artist';

  @override
  String get editMetadata => 'Wysig metadata';

  @override
  String get less => 'Minder';

  @override
  String get more => 'Meer';

  @override
  String get deleteItem => 'Vee Item uit';

  @override
  String get deletePlaylist => 'Vee snitlys uit';

  @override
  String get deletePlaylistMessage =>
      'Vee hierdie snitlys van die bediener uit?';

  @override
  String get deleteItemMessage => 'Vee hierdie item van die bediener af?';

  @override
  String get failedToDeletePlaylist => 'Kon nie snitlys uitvee nie';

  @override
  String get failedToDeleteItem => 'Kon nie item uitvee nie';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'Deletion operation failed with the following error: $error';
  }

  @override
  String get renamePlaylist => 'Hernoem snitlys';

  @override
  String get playlistName => 'Snitlys naam';

  @override
  String get deleteDownloadedAlbum => 'Vee afgelaaide album uit';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return 'Vee afgelaaide snitte vir \"$title\" uit?';
  }

  @override
  String get downloadedTracksDeleted => 'Afgelaaide snitte is uitgevee';

  @override
  String get downloadedTracksDeleteFailed =>
      'Sommige afgelaaide snitte kon nie uitgevee word nie';

  @override
  String get noTracksLoaded => 'Geen snitte gelaai nie';

  @override
  String noItemsLoaded(String itemLabel) {
    return 'Geen $itemLabel gelaai nie';
  }

  @override
  String downloadingTitle(String title, int count) {
    return 'Laai tans $title ($count items af) af...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'Is jy seker jy wil \"$name\" van die bediener verwyder? Hierdie handeling kan nie ontdoen word nie.';
  }

  @override
  String get itemDeleted => 'Item is uitgevee';

  @override
  String get noPlayableTrailerFound => 'Geen speelbare lokprent gevind nie.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'Ongesteunde boekformaat: .$extension';
  }

  @override
  String get audioTrack => 'Oudiosnit';

  @override
  String get noOtherAudioTracks => 'No other audio tracks';

  @override
  String get subtitleTrack => 'Ondertitelsnit';

  @override
  String get none => 'Geen';

  @override
  String get downloadSubtitlesLabel => 'Laai onderskrifte af...';

  @override
  String get searchOpenSubtitlesPlugin => 'Soek met die OpenSubtitles-inprop';

  @override
  String get downloadSubtitles => 'Laai onderskrifte af';

  @override
  String get searchingSubtitles => 'Searching for subtitles…';

  @override
  String get fetchingSubtitles => 'Fetching subtitles';

  @override
  String get downloadingSubtitle => 'Downloading subtitle…';

  @override
  String get selectedSubtitleInvalid =>
      'Die geselekteerde onderskrif is ongeldig.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'Ondertitel afgelaai en gekies: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'Onderskrif afgelaai. Dit kan \'n oomblik neem om te verskyn terwyl Jellyfin die item verfris.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return 'Geen afgeleë onderskrifte gevind vir $language nie.';
  }

  @override
  String get selectVersion => 'Kies Weergawe';

  @override
  String versionNumber(int number) {
    return 'Weergawe $number';
  }

  @override
  String get downloadAllQuality => 'Laai alles af - kwaliteit';

  @override
  String get downloadQuality => 'Aflaai Kwaliteit';

  @override
  String get downloadQualityHigh => 'High';

  @override
  String get downloadQualityMedium => 'Medium';

  @override
  String get downloadQualityLow => 'Low';

  @override
  String get downloadQualityMobile => 'Selfoon';

  @override
  String get originalFileNoReencoding =>
      'Oorspronklike lêer, geen herkodering nie';

  @override
  String get originalFilesNoReencoding =>
      'Oorspronklike lêers, geen herkodering nie';

  @override
  String get noEpisodesLoaded => 'Geen episodes gelaai nie';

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
    return 'Laai tans $name af ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'Vee afgelaaide lêers uit';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return 'Vee plaaslike lêers vir $typeLabel uit?\n\nDit sal stoorplek vrystel. Jy kan later weer aflaai.';
  }

  @override
  String get downloadedFilesDeleted => 'Afgelaaide lêers is uitgevee';

  @override
  String get failedToDeleteFiles => 'Kon nie lêers uitvee nie';

  @override
  String get deleteFiles => 'Vee lêers uit';

  @override
  String get director => 'DIREKTEUR';

  @override
  String get starring => 'STARRING';

  @override
  String get directors => 'REGISSEURS';

  @override
  String get writer => 'SKRYWER';

  @override
  String get writers => 'SKRYWERS';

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
    return '+$count meer';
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
    return 'Hoofstuk $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count snitte',
      one: '1 snit',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hoofstukke',
      one: '1 hoofstuk',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'Gebore $date';
  }

  @override
  String died(String date) {
    return 'Oorlede $date';
  }

  @override
  String age(int age) {
    return 'Ouderdom $age';
  }

  @override
  String get showLess => 'Wys minder';

  @override
  String get readMore => 'Lees meer';

  @override
  String get shuffle => 'Skommel';

  @override
  String get shuffleAll => 'Shuffle All';

  @override
  String get shuffleAllMusic => 'Skommel alle musiek';

  @override
  String get carSignInPrompt => 'Meld op jou foon by Moonfin aan';

  @override
  String get carServerUnreachable => 'Kan nie jou bediener bereik nie';

  @override
  String get carListenNow => 'Listen Now';

  @override
  String get carRecentlyPlayed => 'Recently Played';

  @override
  String get carInstantMix => 'Instant Mix';

  @override
  String downloadsCount(int count) {
    return '$count aflaaie';
  }

  @override
  String get perfectMatch => 'Perfekte pasmaat';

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
    return 'Afgeleë onderskrif $action vereis die Jellyfin onderskrifbestuurtoestemming vir hierdie gebruiker.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'Hierdie item kon nie op die bediener vir afgeleë onderskrif $action gevind word nie.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'Afgeleë onderskrif $action het misluk: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'Afgeleë onderskrif $action het misluk (HTTP $status).';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'Kon nie $action afgeleë onderskrifte gebruik nie.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return 'alle afgelaaide episodes vir \"$name\"';
  }

  @override
  String get deleteSeasonFiles => 'alle afgelaaide episodes in hierdie seisoen';

  @override
  String get stillWatching => 'Kyk nog steeds?';

  @override
  String get unableToLoadTrailerStream => 'Kan nie sleepwastroom laai nie.';

  @override
  String get trailerTimedOut => 'Sleepwa het uitgetel tydens laai.';

  @override
  String get playbackFailedForTrailer =>
      'Terugspeel het vir hierdie lokprent misluk.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'Uitsaai is nie beskikbaar tydens vanlyn terugspeel nie.';

  @override
  String castActionFailed(String label, String error) {
    return '$label aksie het misluk: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'Kon nie rolverdelingsvolume stel nie: $error';
  }

  @override
  String castControlsTitle(String label) {
    return '$label Kontroles';
  }

  @override
  String get deviceVolume => 'Toestelvolume';

  @override
  String get unavailable => 'Onbeskikbaar';

  @override
  String get pause => 'Onderbreek';

  @override
  String get syncPosition => 'Sinkroniseer posisie';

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
  String get queueIsEmpty => 'Die tou is leeg';

  @override
  String trackNumber(int number) {
    return 'Volg $number';
  }

  @override
  String get remotePlayback => 'Afstandweergawe';

  @override
  String get castingToGoogleCast => 'Saai tans uit na Google Cast';

  @override
  String get castingViaAirPlay => 'Uitsaai via AirPlay';

  @override
  String get castingViaDlna => 'Uitsaai via DLNA';

  @override
  String secondsCount(int seconds) {
    return '$seconds sekondes';
  }

  @override
  String get longPressToUnlock => 'Druk lank om te ontsluit';

  @override
  String get off => 'Af';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'Outo';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps Mbps';
  }

  @override
  String bitrateValueKbps(int kbps) {
    return '$kbps kbps';
  }

  @override
  String get audioDelay => 'Oudio Vertraging';

  @override
  String delayMinusMs(int value) {
    return '-${value}ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+${value}ms';
  }

  @override
  String get subtitleDelay => 'Subtitel vertraging';

  @override
  String get reset => 'Herstel';

  @override
  String get unknown => 'Onbekend';

  @override
  String get unknownSize => 'Unknown Size';

  @override
  String get unknownCodec => 'Unknown Codec';

  @override
  String get playbackInformation => 'Afspeel inligting';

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
  String get keyNameDelete => 'Skrap';

  @override
  String get keyNamePageUp => 'Page Up';

  @override
  String get keyNamePageDown => 'Page Down';

  @override
  String get keyNameHome => 'Tuis';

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
  String get playback => 'Afspeel';

  @override
  String get playMethod => 'Speel metode';

  @override
  String get directPlay => 'Direkte speel';

  @override
  String get directStream => 'Direkte stroom';

  @override
  String get transcoding => 'Transkodering';

  @override
  String get transcodeReasons => 'Transkodeerredes';

  @override
  String get player => 'Speler';

  @override
  String get container => 'Houer';

  @override
  String get bitrate => 'Bitsnelheid';

  @override
  String get video => 'Video';

  @override
  String get resolution => 'Resolusie';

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
  String get track => 'Snit';

  @override
  String get channels => 'Kanale';

  @override
  String get format => 'Formaat';

  @override
  String get external => 'Ekstern';

  @override
  String get embedded => 'Ingebed';

  @override
  String castSessionError(String protocol) {
    return '$protocol sessiefout';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'Kon nie boekbesonderhede laai nie: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'EPUB-weergawe inprogram is nog nie op hierdie platform beskikbaar nie.';

  @override
  String get bookReadingUnavailableTitle => 'Books can\'t be read on Apple TV';

  @override
  String get bookReadingUnavailableMessage =>
      'Open it in Moonfin on a phone, tablet or computer to read it. Audiobooks still play here.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'Hierdie formaat (.$extension) kan nog nie in die toepassing gelewer word nie.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'Ingeboude dokumentweergawe is nie op hierdie platform beskikbaar nie.';

  @override
  String get couldNotOpenExternalViewer =>
      'Kon nie eksterne kyker oopmaak nie.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'Kon nie inprogram-leser oopmaak nie: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'Boekmerk is reeds gestoor by $label.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'Boekmerk bygevoeg: $label';
  }

  @override
  String get noBookmarksYet =>
      'Nog geen boekmerke nie.\nTik die boekmerkikoon terwyl jy lees om jou posisie te stoor.';

  @override
  String get noTableOfContentsAvailable => 'Geen inhoudsopgawe beskikbaar nie';

  @override
  String pageLabel(int number) {
    return 'Bladsy $number';
  }

  @override
  String get position => 'Posisie';

  @override
  String get bookReader => 'Boekleser';

  @override
  String formatExtension(String extension) {
    return 'Formaat: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent% gelees';
  }

  @override
  String get updating => 'Dateer tans op …';

  @override
  String get markUnread => 'Merk ongelees';

  @override
  String get markAsRead => 'Merk as gelees';

  @override
  String get reloadReader => 'Herlaai leser';

  @override
  String get noPagesFound => 'Geen bladsye gevind nie.';

  @override
  String get failedToDecodePageImage => 'Kon nie bladsyprent dekodeer nie.';

  @override
  String resetZoom(String zoom) {
    return 'Stel zoom terug (${zoom}x)';
  }

  @override
  String get singlePage => 'Enkel bladsy';

  @override
  String get twoPageSpread => 'Twee-bladsy verspreiding';

  @override
  String get addBookmark => 'Voeg boekmerk by';

  @override
  String get bookmarksEllipsis => 'Boekmerke...';

  @override
  String get markedAsRead => 'Gemerk as gelees';

  @override
  String get markedAsUnread => 'Gemerk as ongelees';

  @override
  String failedToUpdateReadState(String error) {
    return 'Kon nie leesstatus opdateer nie: $error';
  }

  @override
  String get themeSystem => 'Tema: Stelsel';

  @override
  String get themeLight => 'Tema: Lig';

  @override
  String get themeDark => 'Tema: Donker';

  @override
  String get themeSepia => 'Tema: Sepia';

  @override
  String get invertColorsFixedLayout => 'Keer kleure om (vaste uitleg)';

  @override
  String get invertColorsPdf => 'Keer kleure om (PDF)';

  @override
  String get preparingInAppReader => 'Berei tans inprogram-leser voor...';

  @override
  String get pdfDataNotAvailable => 'PDF-data nie beskikbaar nie.';

  @override
  String get readerFallbackModeActive => 'Leser-terugvalmodus aktief';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'Hierdie platform kan nie die ingebedde dokumentenjin vir $extension-lêers huisves nie.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'Gebruik Reload Reader nadat jy na \'n ondersteunde platformteiken oorgeskakel het (Android, iOS, macOS).';

  @override
  String get openExternally => 'Maak ekstern oop';

  @override
  String get noEpubChaptersFound => 'Geen EPUB-hoofstukke gevind nie.';

  @override
  String get readerNotReady => 'Leser nie gereed nie.';

  @override
  String get seriesRecordings => 'Reeks opnames';

  @override
  String get now => 'Nou';

  @override
  String get sports => 'Sport';

  @override
  String get news => 'Nuus';

  @override
  String get kids => 'Kinders';

  @override
  String get premiere => 'Première';

  @override
  String get guideRepeatBadge => 'Herhaal';

  @override
  String get guideTimeline => 'Gids Tydlyn';

  @override
  String failedToLoadGuide(String error) {
    return 'Kon nie gids laai nie: $error';
  }

  @override
  String get noChannelsFound => 'Geen kanale gevind nie';

  @override
  String get noProgramData => 'No program data';

  @override
  String get liveBadge => 'LEEF';

  @override
  String get liveTvJumpToLive => 'Jump to Live';

  @override
  String guideNextProgram(String time, String title) {
    return 'Volgende: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return '${minutes}m oor';
  }

  @override
  String guideHoursLeft(int hours) {
    return '${hours}u oor';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return '${hours}u ${minutes}m oor';
  }

  @override
  String get movie => 'Fliek';

  @override
  String get removedFromFavoriteChannels => 'Van gunsteling kanale verwyder';

  @override
  String get addedToFavoriteChannels => 'By gunsteling kanale gevoeg';

  @override
  String get failedToUpdateFavoriteChannel =>
      'Kon nie gunstelingkanaal opdateer nie';

  @override
  String get unfavoriteChannel => 'Ongegunste kanaal';

  @override
  String get favoriteChannel => 'Gunsteling kanaal';

  @override
  String get record => 'Neem op';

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
  String get seriesRecordingAllEpisodes => 'Alle episodes';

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
  String get cancelRecordingAction => 'Kanselleer opname';

  @override
  String get programSetToRecord => 'Program gestel om op te neem';

  @override
  String get recordingCancelled => 'Opname gekanselleer';

  @override
  String get unableToCreateRecording => 'Kan nie opname skep nie';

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
  String get watch => 'Kyk';

  @override
  String get watchChannelLive => 'Watch channel live';

  @override
  String get liveTvWatchFromStart => 'Watch from the start';

  @override
  String get liveTvRecordingFromStartPrompt =>
      'This program is being recorded, so you can watch it from the beginning.';

  @override
  String get close => 'Maak toe';

  @override
  String failedToPlayChannel(String name) {
    return 'Kon nie $name speel nie';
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
  String get failedToLoadRecordings => 'Kon nie opnames laai nie';

  @override
  String get scheduledInNext24Hours => 'Geskeduleer in volgende 24 uur';

  @override
  String get recentRecordings => 'Onlangse opnames';

  @override
  String get tvSeries => 'TV-reeks';

  @override
  String get failedToLoadSchedule => 'Kon nie skedule laai nie';

  @override
  String get noScheduledRecordings => 'Geen geskeduleerde opnames nie';

  @override
  String get cancelRecording => 'Kanselleer opname?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return 'Kanselleer geskeduleerde opname van \"$name\"?';
  }

  @override
  String get no => 'Nee';

  @override
  String get yesCancel => 'Ja, kanselleer';

  @override
  String get failedToCancelRecording => 'Kon nie opname kanselleer nie';

  @override
  String get failedToLoadSeriesRecordings => 'Kon nie reeksopnames laai nie';

  @override
  String get noSeriesRecordings => 'Geen reeksopnames nie';

  @override
  String get cancelSeriesRecording => 'Kanselleer reeksopname';

  @override
  String get cancelSeriesRecordingQuestion => 'Kanselleer reeksopname?';

  @override
  String stopRecordingName(String name) {
    return 'Hou op om \"$name\" op te neem?';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'Kon nie reeksopname kanselleer nie';

  @override
  String get searchThisLibrary => 'Deursoek hierdie biblioteek...';

  @override
  String get searchEllipsis => 'Soek...';

  @override
  String noResultsForQuery(String query) {
    return 'Geen resultate vir \"$query\"';
  }

  @override
  String searchFailedError(String error) {
    return 'Soek het misluk: $error';
  }

  @override
  String searchStillSearching(String sources) {
    return 'Still searching $sources';
  }

  @override
  String get seerr => 'Seerr';

  @override
  String get seerrAccountType => 'Seerr Rekening Tipe';

  @override
  String get jellyfinAccount => 'Jellyfin';

  @override
  String get localAccount => 'Plaaslik';

  @override
  String get savedMedia => 'Gestoorde media';

  @override
  String get tvShows => 'TV-programme';

  @override
  String get music => 'Musiek';

  @override
  String get musicAlbums => 'Musiek Albums';

  @override
  String get noMediaInFilter => 'Geen media in hierdie filter nie';

  @override
  String get noDownloadedMediaYet => 'Nog geen afgelaaide media nie';

  @override
  String get browseLibrary => 'Blaai deur biblioteek';

  @override
  String get deleteDownload => 'Vee aflaai uit';

  @override
  String removeItemAndFiles(String name) {
    return 'Verwyder \"$name\" en sy lêers?';
  }

  @override
  String tracksCount(int count) {
    return '$count snitte';
  }

  @override
  String get album => 'Album';

  @override
  String get playAlbum => 'Speel Album';

  @override
  String failedToLoadAlbum(String error) {
    return 'Kon nie album laai nie: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return 'Geen afgelaaide snitte gevind vir $name nie.';
  }

  @override
  String get season => 'Seisoen';

  @override
  String get errorLoadingEpisodes => 'Kon nie episodes laai nie';

  @override
  String get noDownloadedEpisodes => 'Geen afgelaaide episodes nie';

  @override
  String get deleteEpisode => 'Vee episode uit';

  @override
  String removeName(String name) {
    return 'Verwyder \"$name\"?';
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
  String get seriesNotFound => 'Reeks nie gevind nie';

  @override
  String get errorLoadingSeries => 'Kon nie reeks laai nie';

  @override
  String get downloadedEpisodes => 'Afgelaaide episodes';

  @override
  String seasonNumber(int number) {
    return 'Seisoen $number';
  }

  @override
  String seasonChip(int number) {
    return 'S$number';
  }

  @override
  String get specials => 'Spesiale aanbiedinge';

  @override
  String get deleteSeason => 'Vee seisoen uit';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return 'Vee alle afgelaaide episodes in $season uit?';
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
  String get storageManagement => 'Bergingbestuur';

  @override
  String get storageBreakdown => 'Berging uiteensetting';

  @override
  String get downloadedItems => 'Afgelaaide items';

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
  String get savedMediaRead => 'Lees';

  @override
  String get savedMediaCancelDownload => 'Cancel download';

  @override
  String get sortBySize => 'Size';

  @override
  String get sortByName => 'Naam';

  @override
  String get sortByDateAdded => 'Date added';

  @override
  String get storageLimit => 'Bergingslimiet';

  @override
  String get noLimit => 'Geen beperking nie';

  @override
  String get deleteAllDownloads => 'Vee alle aflaaie uit';

  @override
  String get deleteAllDownloadsWarning =>
      'Dit sal alle afgelaaide medialêers verwyder en kan nie ontdoen word nie.';

  @override
  String get deleteAll => 'Vee alles uit';

  @override
  String get deleteSelected => 'Vee geselekteerde uit';

  @override
  String deleteSelectedCount(int count) {
    return 'Vee $count afgelaaide items uit?';
  }

  @override
  String get musicAndAudiobooks => 'Musiek en oudioboeke';

  @override
  String get images => 'Beelde';

  @override
  String get database => 'Databasis';

  @override
  String ofStorageLimit(String limit) {
    return 'van $limit limiet';
  }

  @override
  String get settings => 'Instellings';

  @override
  String get settingsSearchHint => 'Search settings';

  @override
  String get authentication => 'Stawing';

  @override
  String get autoLoginServerManagement => 'Outo-aanmelding, bedienerbestuur';

  @override
  String get pinCode => 'PIN-kode';

  @override
  String get setUpPinCodeProtection => 'Stel PIN-kodebeskerming op';

  @override
  String get parentalControls => 'Ouerkontroles';

  @override
  String get contentRatingRestrictions => 'Beperkings vir inhoudgradering';

  @override
  String get bitRateResolutionBehavior => 'Bitsnelheid, resolusie, gedrag';

  @override
  String get languageSizeAppearance => 'Taal, grootte, voorkoms';

  @override
  String get qualityStorage => 'Kwaliteit, berging';

  @override
  String get mediaRequestIntegration => 'Mediaversoekintegrasie';

  @override
  String get switchServer => 'Skakel bediener';

  @override
  String get signOut => 'Teken uit';

  @override
  String get versionLicenses => 'Weergawe, lisensies';

  @override
  String get account => 'Rekening';

  @override
  String get signInAndSecurity => 'Aanmelding en sekuriteit';

  @override
  String get administration => 'Administrasie';

  @override
  String get serverSettingsUsersLibraries =>
      'Bedienerinstellings, gebruikers, biblioteke';

  @override
  String get customization => 'Pasmaak';

  @override
  String get themeAndLayout => 'Tema en uitleg';

  @override
  String get videoAndSubtitles => 'Video en onderskrifte';

  @override
  String get pluginAndRequests => 'Inprop en versoeke';

  @override
  String get customizeAccountPlaybackInterface =>
      'Pas rekening-, afspeel- en koppelvlakgedrag aan';

  @override
  String optionsCount(int count) {
    return '$count opsies';
  }

  @override
  String get themeAndAppearance => 'Tema & Voorkoms';

  @override
  String get focusBorderColor => 'Fokus grenskleur';

  @override
  String get focusColorThemeDefault => 'Theme Default';

  @override
  String get watchedIndicators => 'Gekyk aanwysers';

  @override
  String get showPosterLabels => 'Poster Labels';

  @override
  String get showPosterLabelsSubtitle =>
      'Show the labels on posters, such as 4K or HDR.';

  @override
  String get always => 'Altyd';

  @override
  String get mixedRowsOnly => 'Mixed rows only';

  @override
  String get hideUnwatched => 'Versteek ongekyk';

  @override
  String get episodesOnly => 'Slegs episodes';

  @override
  String get never => 'Nooit nie';

  @override
  String get focusExpansionAnimation => 'Fokus Uitbreidingsanimasie';

  @override
  String get desktopUiScale => 'Desktop UI-skaal';

  @override
  String get scaleFocusedCards =>
      'Skaal gefokusde of gesweefde kaarte en teëls';

  @override
  String get seriesThumbnails => 'Reeks-kleinkiekies';

  @override
  String get seriesThumbnailsDescription =>
      'Slegs episodes: gebruik reekskunswerk wat by elke ry-beeldtipe pas';

  @override
  String get homeRowInfoOverlay => 'Tuisry-inligting-oorleg';

  @override
  String get showTitleMetadataOnHomeRows =>
      'Wys titel en metadata wanneer u tuisrye blaai';

  @override
  String get clockDisplay => 'Horlosie vertoon';

  @override
  String get inMenus => 'In spyskaarte';

  @override
  String get inVideo => 'In video';

  @override
  String get seasonalEffects => 'Seisoenale effekte';

  @override
  String get seasonalEffectsDescription =>
      'Visuele effekte en seisoenale versierings';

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
  String get loadingAnimationSizeThumbnail => 'Kleinkiekie';

  @override
  String get loadingAnimationSizeSmall => 'Klein';

  @override
  String get loadingAnimationSizeMedium => 'Medium';

  @override
  String get loadingAnimationSizeLarge => 'Groot';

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
  String get loadingAnimationPositionBouncing => 'Bonsend';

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
  String get snow => 'Sneeu';

  @override
  String get fireworks => 'Vuurwerke';

  @override
  String get confetti => 'Konfetti';

  @override
  String get fallingLeaves => 'Vallende blare';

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
  String get seasonalDensityNormal => 'Normaal';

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
  String get seasonalRowCountry => 'Land';

  @override
  String get seasonalRowCountryAuto => 'Outomaties';

  @override
  String get countryUnitedStates => 'United States';

  @override
  String get countryCanada => 'Canada';

  @override
  String get seasonalRowCountryOther => 'Ander';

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
  String get themeMusic => 'Tema Musiek';

  @override
  String get playThemeMusicOnDetailPages => 'Speel temamusiek op detailbladsye';

  @override
  String get themeMusicVolume => 'Tema Musiek Volume';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'Temamusiek op Tuisrye';

  @override
  String get playWhenBrowsingHomeScreen => 'Speel wanneer u tuisskerm blaai';

  @override
  String get loopThemeMusic => 'Herhaal temamusiek';

  @override
  String get loopThemeMusicSubtitle =>
      'Herhaal die snit in plaas daarvan om dit net een keer te speel';

  @override
  String get detailsBackgroundBlur => 'Besonderhede Agtergrond vervaag';

  @override
  String get detailsBackgroundOpacity => 'Background Opacity';

  @override
  String pixelValue(int value) {
    return '${value}px';
  }

  @override
  String get browsingBackgroundBlur => 'Blaai-agtergrondvervaag';

  @override
  String get maxStreamingBitrate => 'Maksimum stroom bitsnelheid';

  @override
  String get maxResolution => 'Maksimum resolusie';

  @override
  String get playerZoomMode => 'Spelerzoemmodus';

  @override
  String get settingsScrollWheelAction => 'Muis-rolwiel';

  @override
  String get settingsScrollWheelActionDescription =>
      'Kies wat gebeur wanneer jy die muiswiel tydens terugspeel oor die video rol.';

  @override
  String get scrollWheelActionOff => 'Af';

  @override
  String get scrollWheelActionSeek => 'Spring (vorentoe / terug)';

  @override
  String get scrollWheelActionVolume => 'Volume';

  @override
  String get playerTooltipVolume => 'Volume';

  @override
  String get fit => 'Gepas';

  @override
  String get autoCrop => 'Outo-snoei';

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
  String get stretch => 'Strek';

  @override
  String get refreshRateSwitching => 'Verfriskoerswisseling';

  @override
  String get disabled => 'Gedeaktiveer';

  @override
  String get manual => 'Manual';

  @override
  String get autoDetect => 'Auto Detect';

  @override
  String get scaleOnTv => 'Skaal op TV';

  @override
  String get scaleOnDevice => 'Skaal op toestel';

  @override
  String get trickPlay => 'Truuk Speel';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'Wys voorskou-kleinkiekies wanneer jy soek';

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
  String get showDescriptionOnPause => 'Wys beskrywing op pouse';

  @override
  String get dimVideoShowOverview =>
      'Verduister video en wys oorsigteks terwyl dit onderbreek word';

  @override
  String get showChapterMarkers => 'Chapter Marks';

  @override
  String get showChapterMarkersDescription =>
      'Mark where each chapter starts on the seek bar';

  @override
  String get osdLockButton => 'OSD-slotknoppie';

  @override
  String get osdLockButtonDescription =>
      'Wys \'n sluitknoppie wat aanraakinvoer blokkeer totdat dit lank ingedruk word';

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
  String get detailMetadataStatus => 'Reeks Status';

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
  String get detailSectionGroupOther => 'Ander';

  @override
  String get detailSectionLogo => 'Logo';

  @override
  String get detailSectionLogoSubtitle => 'Shows the title as text when off';

  @override
  String get detailSectionTagline => 'Byskrif';

  @override
  String get detailSectionPoster => 'Plakkaat';

  @override
  String get detailSectionVersionBadge => 'Version badge';

  @override
  String get detailSectionUpNext => 'Volgende';

  @override
  String get detailSectionLyrics => 'Lirieke';

  @override
  String get detailSectionCast => 'Cast';

  @override
  String get detailSectionCastSubtitle => 'Also on collection pages';

  @override
  String get detailSectionCrew => 'Directors & writers';

  @override
  String get detailSectionStudios => 'Ateljees';

  @override
  String get detailSectionChapters => 'Hoofstukke';

  @override
  String get detailSectionExtras => 'Ekstras';

  @override
  String get detailSectionCollections => 'Versamelings';

  @override
  String get detailSectionMoreLikeThis => 'Meer soos hierdie';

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
  String get detailSectionSeerrRecommendations => 'Aanbevelings';

  @override
  String get detailSectionSeerrSimilar => 'Similar titles';

  @override
  String get detailSectionSeerrCollection => 'Collection banner';

  @override
  String get detailSectionSeerrPersonAppearances => 'Verskynings';

  @override
  String get detailSectionSeerrPersonCrew => 'Crew credits';

  @override
  String get detailSectionPersonPagesSubtitle => 'On person pages';

  @override
  String get detailSectionBiography => 'Biografie';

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
  String get upcomingEpisodeToday => 'Vandag';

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
  String get moveUp => 'Beweeg op';

  @override
  String get moveDown => 'Beweeg af';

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
  String get audioBehavior => 'Oudiogedrag';

  @override
  String get downmixToStereo => 'Downmix na Stereo';

  @override
  String get defaultAudioLanguage => 'Standaard oudiotaal';

  @override
  String get fallbackAudioLanguage => 'Terugvaltaal vir oudio';

  @override
  String get preferDefaultAudioTrack => 'Verkies verstek-oudiosnit';

  @override
  String get preferFileDefaultAudioTrackDescription =>
      'Pick the track the file marks as default before matching languages.';

  @override
  String get preferAudioDescription => 'Verkies oudiobeskrywingsnitte';

  @override
  String get preferAudioDescriptionDescription =>
      'Verkies oudiobeskrywingsnitte bo gewone snitte.';

  @override
  String get autoServerDefault => 'Outo (bedienerverstek)';

  @override
  String get english => 'Engels';

  @override
  String get spanish => 'Spaans';

  @override
  String get french => 'Frans';

  @override
  String get german => 'Duits';

  @override
  String get italian => 'Italiaans';

  @override
  String get portuguese => 'Portugees';

  @override
  String get japanese => 'Japannese';

  @override
  String get korean => 'Koreaans';

  @override
  String get chinese => 'Sjinees';

  @override
  String get russian => 'Russies';

  @override
  String get arabic => 'Arabies';

  @override
  String get hindi => 'Hindi';

  @override
  String get dutch => 'Nederlands';

  @override
  String get swedish => 'Sweeds';

  @override
  String get norwegian => 'Noors';

  @override
  String get danish => 'Deens';

  @override
  String get finnish => 'Fins';

  @override
  String get polish => 'Pools';

  @override
  String get ac3Passthrough => 'AC3 deurlaat';

  @override
  String get dtsPassthrough => 'DTS deurlaat';

  @override
  String get trueHdSupport => 'TrueHD Ondersteuning';

  @override
  String get enableDtsPassthrough =>
      'Bitstream DTS klank slegs na AVR; vereis ontvangerondersteuning en DTS-bronspoor';

  @override
  String get settingsAudioFallbackCodec => 'Oudio-terugvalkodek';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'Kies die teikenformaat waarna multikanaal-oudio getranskodeer word wanneer die bronstroom nie direk gespeel of deurgegee kan word nie.';

  @override
  String get transcodeAudioCodecs => 'Transcode Audio Codecs';

  @override
  String get transcodeAudioCodecsDescription =>
      'The server converts audio in these formats instead of sending it as is.';

  @override
  String get settingsAudioFallbackCodecAuto => 'Outospeur\n(Aanbeveel)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(Verstek)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(Slegs stereo)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(Doeltreffend)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(Verliesloos)';

  @override
  String get settingsMaxAudioChannels => 'Maksimum oudiokanale';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'Stel die maksimum kanale van jou oudio-opstelling. Multikanaalstrome wat hierdie limiet oorskry, word afgemeng of getranskodeer.';

  @override
  String get settingsMaxAudioChannelsAuto => 'Outospeur\n(Hardeware-verstek)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 Mono';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 Stereo';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 Omringklank';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 Kwadrofonies';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 Omringklank';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 Omringklank';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 Omringklank';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 Omringklank';

  @override
  String get settingsAudioPassthroughAdvanced => 'Deurloop (Gevorderd)';

  @override
  String get settingsAudioCodecPassthrough => 'Kodek deurlaat';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'Aktiveer slegs formate wat jou AVR of HDMI-wasbak ondersteun.';

  @override
  String get settingsAudioEac3Passthrough => 'EAC3 deurlaat';

  @override
  String get settingsAudioDtsCorePassthrough => 'DTS Core Deurvoer';

  @override
  String get settingsAudioDtsHdPassthrough => 'DTS-HD MA deurlaat';

  @override
  String get settingsAudioPassthroughMode => 'Deurloop';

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
  String get settingsAudioTrueHdPassthrough => 'TrueHD deurlaat';

  @override
  String get settingsDetectedAudioCapabilities => 'Bespeur oudio-vermoëns';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'Nog geen momentopname van looptydvermoë beskikbaar nie.';

  @override
  String get settingsAudioRouteLabel => 'Roete';

  @override
  String get settingsAudioDecodeLabel => 'Dekodeer';

  @override
  String get settingsAudioPassthroughLabel => 'Deurloop';

  @override
  String get settingsAudioHdRoute => 'HD klank roete';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'Spreker';

  @override
  String get settingsAudioRouteHeadphones => 'Kopfone';

  @override
  String settingsAudioPcmChannels(int count) {
    return '${count}ch PCM';
  }

  @override
  String get nightMode => 'Nagmodus';

  @override
  String get compressDynamicRange => 'Druk dinamiese reeks saam';

  @override
  String get advancedMpv => 'Gevorderde mpv';

  @override
  String get enableCustomMpvConf => 'Aktiveer pasgemaakte mpv.conf';

  @override
  String get applyMpvConfBeforePlayback =>
      'Pas \'n gebruiker-gespesifiseerde mpv.conf toe voordat afspeel begin';

  @override
  String get unsafeAdvancedMpvOptions => 'Onveilige Gevorderde mpv-opsies';

  @override
  String get unsafeMpvOptionsDescription =>
      'Laat \'n wyer stel mpv-opsies toe. Kan afspeelgedrag verbreek.';

  @override
  String get hardwareDecoding => 'Hardeware dekodering';

  @override
  String get hardwareDecodingSubtitle =>
      'Kan werkverrigting verbeter, maar kan afspeelprobleme op sommige toestelle veroorsaak.';

  @override
  String get nextUpAndQueuing => 'Volgende op & tou';

  @override
  String get nextUpDisplay => 'Volgende Vertoon';

  @override
  String get extended => 'Uitgebreid';

  @override
  String get minimal => 'Minimaal';

  @override
  String get nextUpTimeout => 'Volgende Time-out';

  @override
  String secondsValue(int value) {
    return '${value}s';
  }

  @override
  String get mediaQueuing => 'Media toustaan';

  @override
  String get autoQueueNextEpisodes =>
      'Stel volgende episodes outomaties in tou';

  @override
  String get stillWatchingPrompt => 'Kyk steeds na prompt';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return 'Na $episodes episodes / ${hours}h';
  }

  @override
  String get resumeAndSkip => 'Hervat & Slaan oor';

  @override
  String get resumeRewind => 'Hervat Terugspoel';

  @override
  String get unpauseRewind => 'Hervat Terugspoel';

  @override
  String get fiveSeconds => '5 sekondes';

  @override
  String get tenSeconds => '10 sekondes';

  @override
  String get fifteenSeconds => '15 sekondes';

  @override
  String get thirtySeconds => '30 sekondes';

  @override
  String get skipBackLength => 'Slaan Terug Lengte';

  @override
  String get skipForwardLength => 'Slaan Voorwaartse Lengte oor';

  @override
  String get customMpvConfPath => 'Pasgemaakte mpv.conf-pad';

  @override
  String get notSetMpvConf =>
      'Nie gestel nie. Moonfin sal \'n verstek mpv.conf in app/data-vouers probeer.';

  @override
  String get selectMpvConf => 'Kies mpv.conf';

  @override
  String get pathToMpvConf => '/pad/na/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'Stylinstellings (grootte, kleur, offset) is van toepassing op teksgebaseerde onderskrifte (SRT, VTT, TTML). ASS/SSA-onderskrifte gebruik hul eie ingeboude stilering tensy \"ASS/SSA Direct Play\" afgeskakel is. Bitmap-onderskrifte (PGS, DVB, VobSub) kan nie herstileer word nie.';

  @override
  String get defaultSubtitleLanguage => 'Verstek ondertiteltaal';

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
  String get defaultToNoSubtitles => 'Verstek op Geen onderskrifte';

  @override
  String get turnOffSubtitlesByDefault => 'Skakel onderskrifte by verstek af';

  @override
  String get subtitleSize => 'Onderskrif grootte';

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
  String get textFillColor => 'Teksvulkleur';

  @override
  String get backgroundColor => 'Agtergrondkleur';

  @override
  String get textStrokeColor => 'Teksslagkleur';

  @override
  String get subtitleCustomization => 'Onderskrifaanpassing';

  @override
  String get subtitleCustomizationDescription => 'Pas subtitel voorkoms aan';

  @override
  String get subtitleMode => 'Onderskrifmodus';

  @override
  String get subtitleModeFlagged => 'Gemerk';

  @override
  String get subtitleModeAlways => 'Altyd';

  @override
  String get subtitleModeForeign => 'Vreemdtalig';

  @override
  String get subtitleModeForced => 'Geforseer';

  @override
  String get subtitleModeFlaggedDescription =>
      'Speel snitte wat in die medialêer se metadata intern as \"default\" of \"forced\" gemerk is.';

  @override
  String get subtitleModeAlwaysDescription =>
      'Laai en wys onderskrifte outomaties elke keer wanneer \'n video begin.';

  @override
  String get subtitleModeForeignDescription =>
      'Skakel onderskrifte outomaties aan as die verstek-oudiosnit in \'n vreemde taal is.';

  @override
  String get subtitleModeForcedDescription =>
      'Laai slegs onderskrifte wat uitdruklik met die \"forced\"-metadatamerker gemerk is.';

  @override
  String get subtitleModeNoneDescription =>
      'Skakel outomatiese laai van onderskrifte heeltemal af.';

  @override
  String get fallbackSubtitleLanguage => 'Terugvaltaal vir onderskrifte';

  @override
  String get subtitleStream => 'Onderskrifstroom';

  @override
  String get subtitlePreviewText =>
      'Die vinnige bruin jakkals spring oor die lui hond';

  @override
  String get verticalOffset => 'Vertikale offset';

  @override
  String get pgsDirectPlay => 'PGS Direkte Speel';

  @override
  String get directPlayPgsSubtitles => 'Direkte speel PGS-onderskrifte';

  @override
  String get assSsaDirectPlay => 'ASS/SSA Direct Play';

  @override
  String get directPlayAssSsaSubtitles => 'Direkte speel ASS/SSA onderskrifte';

  @override
  String get white => 'Wit';

  @override
  String get black => 'Swart';

  @override
  String get yellow => 'Geel';

  @override
  String get green => 'Groen';

  @override
  String get cyan => 'Siaan';

  @override
  String get red => 'Rooi';

  @override
  String get transparent => 'Deursigtig';

  @override
  String get semiTransparentBlack => 'Semi-deursigtige Swart';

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
  String get global => 'Wêreldwyd';

  @override
  String get desktop => 'Rekenaar';

  @override
  String get mobile => 'Selfoon';

  @override
  String get tv => 'TV';

  @override
  String loadedProfileSettings(String profile) {
    return '$profile profielinstellings gelaai.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return 'Kon nie $profile profielinstellings laai nie.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'Gesinkroniseer plaaslike instellings met $profile profiel.';
  }

  @override
  String get syncing => 'Sinkroniseer tans …';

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
  String get profileSyncHidden => 'Profielsinkronisering versteek';

  @override
  String get enablePluginSyncDescription =>
      'Aktiveer Server Plugin Sync in Plugin-instellings om profielkontroles hier te wys.';

  @override
  String get quality => 'Kwaliteit';

  @override
  String get defaultDownloadQuality => 'Standaard aflaaikwaliteit';

  @override
  String get network => 'Netwerk';

  @override
  String get wifiOnlyDownloads => 'Slegs WiFi-aflaaie';

  @override
  String get tvOfflineDownloads => 'Enable Offline Downloads';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Show download actions on item pages';

  @override
  String get reportDownloadsActivity => 'Wys aflaaie op die bediener';

  @override
  String get reportDownloadsActivitySubtitle =>
      'Laat die bedieneradministrateur jou getranskodeerde aflaaie in die kontrolepaneel sien';

  @override
  String get onlyDownloadOnWifi =>
      'Laai slegs af wanneer dit aan WiFi gekoppel is';

  @override
  String get storage => 'Berging';

  @override
  String get storageUsed => 'Berging gebruik';

  @override
  String get manage => 'Bestuur';

  @override
  String get calculating => 'Bereken tans …';

  @override
  String get downloadLocation => 'Laai ligging af';

  @override
  String get defaultLabel => 'Verstek';

  @override
  String get sdCard => 'SD card';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android only lets Moonfin write to the folders it owns, and this device has no removable storage. Turn on Save to Downloads folder above to keep downloads somewhere other apps can reach.';

  @override
  String get saveToDownloadsFolder => 'Stoor in Downloads-lêergids';

  @override
  String get downloadsVisibleToOtherApps =>
      'Aflaaie/Moonfin — sigbaar vir ander toepassings';

  @override
  String get dangerZone => 'Gevaarsone';

  @override
  String get clearAllDownloads => 'Vee alle aflaaie uit';

  @override
  String get original => 'Oorspronklik';

  @override
  String get changeDownloadLocation => 'Verander aflaai-ligging';

  @override
  String get changeDownloadLocationDescription =>
      'Nuwe aflaaie sal in die geselekteerde vouer gestoor word. Bestaande aflaaie sal in hul huidige ligging bly en kan vanaf Berging-instellings bestuur word.';

  @override
  String get confirm => 'Bevestig';

  @override
  String get cannotWriteToFolder =>
      'Kan nie na geselekteerde vouer skryf nie. Kies asseblief \'n ander ligging of gee bergingtoestemmings.';

  @override
  String get saveToDownloadsFolderQuestion => 'Stoor in Downloads-lêergids?';

  @override
  String get saveToDownloadsFolderDescription =>
      'Afgelaaide media sal na Downloads/Moonfin op jou toestel gestoor word. Hierdie lêers sal sigbaar wees vir ander programme soos jou gallery of musiekspeler.\n\nBestaande aflaaie sal op hul huidige ligging bly.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Transcoding: Time Remaining Unavailable';

  @override
  String get enable => 'Aktiveer';

  @override
  String get clearAllDownloadsWarning =>
      'Dit sal alle afgelaaide media uitvee en kan nie ontdoen word nie.';

  @override
  String get clearAll => 'Vee alles uit';

  @override
  String get navigationStyle => 'Navigasie styl';

  @override
  String get topBar => 'Boonste balk';

  @override
  String get leftSidebar => 'Linkersybalk';

  @override
  String get showShuffleButton => 'Wys Skommel-knoppie';

  @override
  String get showGenresButton => 'Wys Genres-knoppie';

  @override
  String get showFavoritesButton => 'Wys gunstelinge-knoppie';

  @override
  String get showLiveTvButton => 'Show Live TV Button';

  @override
  String get showDownloadsButton => 'Show Downloads Button';

  @override
  String get showLibrariesInButton => 'Wys biblioteke in Toolbar';

  @override
  String get showLibrariesIndividually => 'Show Libraries Individually';

  @override
  String get showLibrariesIndividuallySubtitle =>
      'Show each library as its own button in the navigation bar instead of in the Libraries menu';

  @override
  String get navbarAlwaysExpanded => 'Wys navigasie-etikette altyd';

  @override
  String get showSeerrButton => 'Wys Seerr-knoppie';

  @override
  String get navbarOpacity => 'Navbar Ondeursigtigheid';

  @override
  String get navbarColor => 'Navbar kleur';

  @override
  String get mediaBarOverlayColor => 'Overlay Color';

  @override
  String get mediaBarOverlayOpacity => 'Overlay Opacity';

  @override
  String get gray => 'Grys';

  @override
  String get darkBlue => 'Donkerblou';

  @override
  String get purple => 'Pers';

  @override
  String get teal => 'Blauwgroen';

  @override
  String get navy => 'Vloot';

  @override
  String get charcoal => 'Houtskool';

  @override
  String get brown => 'Bruin';

  @override
  String get darkRed => 'Donker rooi';

  @override
  String get darkGreen => 'Donkergroen';

  @override
  String get slate => 'Leisteen';

  @override
  String get indigo => 'Indigo';

  @override
  String get libraryDisplay => 'Biblioteekvertoning';

  @override
  String get posterLabel => 'Plakkaat';

  @override
  String get thumbnailLabel => 'Kleinkiekie';

  @override
  String get bannerLabel => 'Banier';

  @override
  String get overridePerLibrarySettings =>
      'Ignoreer Per-biblioteek-instellings';

  @override
  String get applyImageTypeToAllLibraries =>
      'Pas beeldtipe toe op alle biblioteke';

  @override
  String get multiServerLibraries => 'Multi-bediener biblioteke';

  @override
  String get showLibrariesFromAllServers =>
      'Wys biblioteke vanaf alle gekoppelde bedieners';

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
  String get libraryStyleClassic => 'Klassiek';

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
  String get bookLibraryStyleClassic => 'Klassiek';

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
  String get musicLibraryStyleClassic => 'Klassiek';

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
  String get groupItemsIntoCollections => 'Groepeer items in versamelings';

  @override
  String get hideCollectionAssociatedItems =>
      'Versteek biblioteekitems wat aan \'n versameling behoort wanneer jy deur biblioteke blaai';

  @override
  String get groupItemsIntoCollectionsDialogTitle =>
      'Kennisgewing oor biblioteekgroepering';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'Om hierdie instelling te gebruik, maak seker dat die biblioteekinstellings \"Groepeer flieks in versamelings\" en/of \"Groepeer reekse in versamelings\" onder jou biblioteek se Vertoon-instellings op jou Jellyfin- of Emby-bediener geaktiveer is.';

  @override
  String get libraryVisibility => 'Biblioteeksigbaarheid';

  @override
  String get libraryVisibilityDescription =>
      'Wissel tuisbladsigbaarheid per biblioteek. Herbegin Moonfin vir veranderinge om in werking te tree.';

  @override
  String get showInNavigation => 'Wys in navigasie';

  @override
  String get showInLatestMedia => 'Wys in nuutste media';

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
  String get sourceLibraries => 'Bron biblioteke';

  @override
  String get sourceCollections => 'Bronversamelings';

  @override
  String get excludedGenres => 'Uitgesluit genres';

  @override
  String get selectAll => 'Kies Alles';

  @override
  String itemsSelected(int count) {
    return '$count gekies';
  }

  @override
  String get mediaBar => 'Mediabalk';

  @override
  String get mediaSources => 'Media bronne';

  @override
  String get behavior => 'Gedrag';

  @override
  String get seconds => 'sekondes';

  @override
  String get mediaBarMode => 'Media Bar Styl';

  @override
  String get mediaBarModeDescription =>
      'Kies tussen verskeie mediabalkstyle, of skakel die mediabalk af';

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
  String get mediaBarModeOff => 'Af';

  @override
  String get mediaBarModeBookshelf => 'Bookshelf';

  @override
  String get mediaBarModeGallery => 'Gallery';

  @override
  String get mediaBarModeBanner => 'Banier';

  @override
  String get mediaBarModeAya => 'Aya';

  @override
  String get enableMediaBar => 'Aktiveer mediabalk';

  @override
  String get showFeaturedContentSlideshow =>
      'Wys vertoon-inhoud-skyfievertoning by die huis';

  @override
  String get contentType => 'Tipe inhoud';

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
  String get mediaBarSortDateAddedNewest => 'Datum bygevoeg (nuutste eerste)';

  @override
  String get mediaBarSortDateAddedOldest => 'Datum bygevoeg (oudste eerste)';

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
  String get moviesAndTvShows => 'Flieks en TV-programme';

  @override
  String get moviesOnly => 'Slegs films';

  @override
  String get tvShowsOnly => 'Slegs TV-programme';

  @override
  String get itemCount => 'Item telling';

  @override
  String get noneSelected => 'Geen gekies nie';

  @override
  String get noneExcluded => 'Geen uitgesluit nie';

  @override
  String get autoAdvance => 'Outo-wissel';

  @override
  String get autoAdvanceSlides => 'Gaan outomaties na die volgende skyfie';

  @override
  String get autoAdvanceInterval => 'Outo-wisselinterval';

  @override
  String get trailerPreview => 'Voorskou van die sleepwa';

  @override
  String get autoPlayTrailers =>
      'Speel sleepwaens outomaties in die mediabalk na 3 sekondes';

  @override
  String get trailerAudio => 'Lokprent-oudio';

  @override
  String get enableTrailerAudio =>
      'Aktiveer oudio vir lokprente in die mediabalk';

  @override
  String get trailerVolume => 'Trailer Volume';

  @override
  String get trailerVolumeDescription => 'How loud media bar trailers play';

  @override
  String get trailerCaptions => 'Trailer Captions';

  @override
  String get trailerCaptionsDescription => 'Show captions on YouTube trailers';

  @override
  String get episodePreview => 'Episode Voorskou';

  @override
  String get mediaPreview => 'Mediavoorskou';

  @override
  String get episodePreviewDescription =>
      'Speel \'n 30-sekonde-inlynvoorskou op gefokusde, gesweefde of langgedrukte kaarte';

  @override
  String get mediaPreviewDescription =>
      'Speel \'n 30-sekonde-inlynvoorskou op gefokusde, gesweefde of langgedrukte kaarte';

  @override
  String get previewAudio => 'Voorskou oudio';

  @override
  String get enablePreviewAudio =>
      'Aktiveer oudio vir voorskou- en episodevoorskoue';

  @override
  String get previewVolume => 'Preview Volume';

  @override
  String get previewVolumeDescription =>
      'How loud media previews on cards play';

  @override
  String get latestMedia => 'Nuutste media';

  @override
  String get recentlyReleased => 'Onlangs vrygestel';

  @override
  String get recentlyReleasedSeriesType => 'Recently Released Series Sort By';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Sort Recently Released Series home rows by series, latest season, or latest episode air date';

  @override
  String get myMedia => 'My media';

  @override
  String get myMediaSmall => 'My media (klein)';

  @override
  String get continueWatching => 'Hou aan kyk';

  @override
  String get resumeAudio => 'Hervat oudio';

  @override
  String get resumeBooks => 'Hervat Boeke';

  @override
  String get activeRecordings => 'Aktiewe opnames';

  @override
  String get playlists => 'Snitlyste';

  @override
  String get liveTV => 'Regstreekse TV';

  @override
  String get favoriteChannels => 'Favorite Channels';

  @override
  String get resetToDefaults => 'Stel terug na verstek';

  @override
  String get homeRowPosterSize => 'Tuisry-plakkaatgrootte';

  @override
  String get configureImageTypeForEachRow =>
      'Stel prenttipe op vir elke geaktiveerde tuisry';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'Voeg saam Gaan voort kyk en volgende';

  @override
  String get combineBothRows =>
      'Kombineer albei rye in \'n enkele huisafdeling';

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
  String get fullScreenRows => 'Uitgebreide tuisrye';

  @override
  String get fullScreenRowsDescription => 'Beperk tuisrye tot 1 ry per skerm';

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
  String get homeRowsExternalLists => 'Eksterne lyste';

  @override
  String get homeRowsStreamingServices => 'Streaming Services';

  @override
  String get perRowSettings => 'Per-ry-instellings';

  @override
  String get autoLogin => 'Outo-aanmelding';

  @override
  String get lastUser => 'Laaste gebruiker';

  @override
  String get currentUser => 'Huidige gebruiker';

  @override
  String get alwaysAuthenticate => 'Verifieer altyd';

  @override
  String get requirePasswordWithToken =>
      'Vereis wagwoord selfs met gestoor token';

  @override
  String get confirmExit => 'Bevestig uitgang';

  @override
  String get showConfirmationBeforeExiting =>
      'Toon bevestiging voor jy verlaat';

  @override
  String get blockContentWithRatings =>
      'Blokkeer inhoud met die volgende graderings:';

  @override
  String get noContentRatingsFound =>
      'Geen inhoudgraderings is nog op hierdie bediener gevind nie.';

  @override
  String get couldNotLoadServerRatings =>
      'Kon nie bedienergraderings laai nie. Wys tans net gestoorde graderings.';

  @override
  String get couldNotRefreshRatings =>
      'Kon nie graderings vanaf bediener herlaai nie. Wys tans gestoorde graderings.';

  @override
  String get enablePinCode => 'Aktiveer PIN-kode';

  @override
  String get pinSynced => 'PIN synced';

  @override
  String get pinResetFailed =>
      'The PIN on the server could not be cleared. If it is still set, ask a server administrator to remove it.';

  @override
  String get requirePinToAccess =>
      'Vereis \'n PIN om toegang tot jou rekening te kry';

  @override
  String get changePin => 'Verander PIN';

  @override
  String get setNewPinCode => 'Stel \'n nuwe PIN-kode';

  @override
  String get removePin => 'Verwyder PIN';

  @override
  String get removePinProtection => 'Verwyder PIN-kodebeskerming';

  @override
  String get screensaver => 'Skermbeveiliging';

  @override
  String get inAppScreensaver => 'In-App skermbewaarder';

  @override
  String get enableBuiltInScreensaver =>
      'Aktiveer die ingeboude skermbewaarder';

  @override
  String get mode => 'Modus';

  @override
  String get libraryArt => 'Biblioteekkuns';

  @override
  String get logo => 'Logo';

  @override
  String get clock => 'Horlosie';

  @override
  String get timeout => 'Uitteltyd';

  @override
  String minutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get dimmingLevel => 'Verduistering Vlak';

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
  String get maxAgeRating => 'Maksimum ouderdomsgradering';

  @override
  String get any => 'Enige';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'Vereis ouderdomsgradering';

  @override
  String get onlyShowRatedContent => 'Wys slegs gegradeerde inhoud';

  @override
  String get displayClockDuringScreensaver =>
      'Vertoon klok tydens skermbewaarder';

  @override
  String get clockModeStatic => 'Staties';

  @override
  String get clockModeBouncing => 'Bonsend';

  @override
  String get screensaverGeneralSettings => 'Algemene instellings';

  @override
  String get screensaverVisualComponents => 'Visual Components';

  @override
  String get screensaverLibraryContent => 'Library Content';

  @override
  String get screensaverBackdrop => 'Agtergrond';

  @override
  String get screensaverBackdropBlack => 'Swart';

  @override
  String get screensaverBackdropMoonfin => 'Moonfin';

  @override
  String get screensaverBackdropCalm => 'Calm';

  @override
  String get screensaverBackdropNeonPulse => 'Neon polsslag';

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
  String get rottenTomatoesCritics => 'Vrot tamaties (kritici)';

  @override
  String get rottenTomatoesAudience => 'Vrot tamaties (gehoor)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'Metakritiek';

  @override
  String get metacriticUser => 'Metakritiek (gebruiker)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'Letterboxd';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'AniList';

  @override
  String get communityRating => 'Gemeenskapgradering';

  @override
  String get ratings => 'Graderings';

  @override
  String get additionalRatings => 'Bykomende graderings';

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
  String get showMdbListAndTmdbRatings => 'Wys MDBList- en TMDB-graderings';

  @override
  String get ratingLabels => 'Graderingsetikette';

  @override
  String get showLabelsNextToIcons => 'Wys etikette langs gradering-ikone';

  @override
  String get ratingBadges => 'Graderingskentekens';

  @override
  String get showDecorativeBadges =>
      'Wys dekoratiewe kentekens agter graderings';

  @override
  String get episodeRatings => 'Episode Graderings';

  @override
  String get showRatingsOnEpisodes => 'Wys graderings op individuele episodes';

  @override
  String get ratingSources => 'Beoordeling Bronne';

  @override
  String get ratingSourcesDescription =>
      'Aktiveer en herrangskik die graderingsbronne wat regdeur die toepassing gewys word';

  @override
  String get pluginDetected => 'Inprop bespeur';

  @override
  String get pluginNotDetected => 'Inprop nie opgespoor nie';

  @override
  String get pluginNotDetectedDescription =>
      'Bedienerinprop word nie tans bespeur nie. Plaaslike instellings gebruik steeds hul gestoorde waardes of ingeboude verstekke.';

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
  String get recentRequests => 'Onlangse versoeke';

  @override
  String get recentlyAdded => 'Onlangs bygevoeg';

  @override
  String get trending => 'Tans gewild';

  @override
  String get popularMovies => 'Gewilde flieks';

  @override
  String get movieGenres => 'Fliek Genres';

  @override
  String get upcomingMovies => 'Komende flieks';

  @override
  String get studios => 'Ateljees';

  @override
  String get popularSeries => 'Gewilde reeks';

  @override
  String get seriesGenres => 'Reeks Genres';

  @override
  String get upcomingSeries => 'Komende reeks';

  @override
  String get networks => 'Netwerke';

  @override
  String get tags => 'Merkers';

  @override
  String get genresAndTags => 'Genres and Tags';

  @override
  String get seerrDiscoveryRows => 'Seerr-ontdekkingsrye';

  @override
  String get seerrDiscoverSliders => 'Seerr Discover Sliders';

  @override
  String get yourWatchlist => 'Your Watchlist';

  @override
  String get resetRowsToDefaults => 'Stel rye terug na verstek';

  @override
  String get enableSeerr => 'Aktiveer Seerr';

  @override
  String get showSeerrInNavigation =>
      'Wys Seerr in navigasie (vereis bedienerinprop)';

  @override
  String get seerrUnavailable =>
      'Onbeskikbaar omdat bedienerinprop Seerr-ondersteuning gedeaktiveer is.';

  @override
  String get nsfwFilter => 'NSFW-filter';

  @override
  String get hideAdultContent => 'Versteek volwasse inhoud in resultate';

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
  String get seerrNotificationsSection => 'Kennisgewings';

  @override
  String get seerrNotifyNewRequestsTitle => 'Kennisgewings vir nuwe versoeke';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'Stel my in kennis wanneer iemand \'n versoek indien';

  @override
  String get seerrNotifyLibraryAddedTitle => 'Versoekopdaterings';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'Goedgekeur, afgekeur en by jou biblioteek gevoeg';

  @override
  String get seerrNotifyIssuesTitle => 'Kwessie-opdaterings';

  @override
  String get seerrNotifyIssuesSubtitle =>
      'Nuwe kwessies, antwoorde en oplossings';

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
  String get notificationsTitle => 'Kennisgewings';

  @override
  String get notificationsSettingsSubtitle =>
      'Alerts from your server, quiet hours, and history';

  @override
  String get notificationsSeerrLink =>
      'Choose which request, issue, and library alerts you get';

  @override
  String get notificationsLibrarySection => 'Biblioteek';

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
  String get notificationsRecordings => 'Opnames';

  @override
  String get notificationsRecordingsSubtitle =>
      'When a recording you scheduled finishes or fails';

  @override
  String get notificationsOtherSection => 'Ander';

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
  String get notificationChannelGeneral => 'Algemeen';

  @override
  String get notificationChannelRequests => 'New requests';

  @override
  String get notificationChannelRequestUpdates => 'Request updates';

  @override
  String get notificationChannelIssues => 'Kwessies';

  @override
  String get notificationChannelNewMedia => 'New media';

  @override
  String get notificationChannelReminders => 'Reminders';

  @override
  String get notificationChannelMessages => 'Server messages';

  @override
  String get notificationChannelWatchParty => 'Watch parties';

  @override
  String get notificationChannelRecordings => 'Opnames';

  @override
  String loggedInAs(String username) {
    return 'Aangeteken as: $username';
  }

  @override
  String get discoverRows => 'Seerr-ontdekkingsbladsy';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Aktiveer rye om op die Seerr-hoofblad te sien. Sleep om te herrangskik. Pasgemaakte volgorde sinkroniseer met Moonbase.';

  @override
  String get discoverRowsDescription =>
      'Aktiveer rye om op die Seerr-hoofblad te sien. Sleep om te herrangskik. Pasgemaakte volgorde sinkroniseer met Moonbase.';

  @override
  String get enabled => 'Geaktiveer';

  @override
  String get hidden => 'Versteek';

  @override
  String get aboutTitle => 'Oor';

  @override
  String versionValue(String version) {
    return 'Weergawe $version';
  }

  @override
  String get openSourceLicenses => 'Oopbron-lisensies';

  @override
  String get sourceCode => 'Bronkode';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'Kyk nou vir opdaterings';

  @override
  String get checksLatestDesktopRelease =>
      'Gaan die nuutste rekenaarvrystelling vir hierdie platform na';

  @override
  String get youAreUpToDate => 'Jy is op datum.';

  @override
  String get couldNotCheckForUpdates => 'Kon nie nou vir opdaterings kyk nie.';

  @override
  String get noCompatibleUpdate =>
      'Geen versoenbare opdateringspakket vir hierdie platform gevind nie.';

  @override
  String get updateChecksNotSupported =>
      'Opdateringskontroles word nie op hierdie platform ondersteun nie.';

  @override
  String get updateNotificationsDisabled =>
      'Opdateringskennisgewings is gedeaktiveer.';

  @override
  String get pleaseWaitBeforeChecking => 'Wag asseblief voor jy weer nagaan.';

  @override
  String get latestUpdateAlreadyShown => 'Jongste opdatering is reeds gewys.';

  @override
  String get updateAvailable => 'Opdatering beskikbaar.';

  @override
  String updateAvailableVersion(String version) {
    return 'Opdatering beskikbaar: v$version';
  }

  @override
  String get updateNotifications => 'Dateer kennisgewings op';

  @override
  String get showWhenUpdatesAvailable =>
      'Wys wanneer opdaterings beskikbaar is';

  @override
  String updateAvailableTitle(String version) {
    return 'v$version Beskikbaar';
  }

  @override
  String get readReleaseNotes => 'Lees vrystellingsnotas';

  @override
  String get downloadingUpdate => 'Laai tans opdatering af...';

  @override
  String get updateDownloadFailed =>
      'Kon nie opdateer aflaai nie. Probeer asseblief weer.';

  @override
  String get openReleasesPage => 'Maak vrystellingsbladsy oop';

  @override
  String get navigation => 'Navigasie';

  @override
  String get watchedIndicatorsBackdrops => 'Gekykte aanwysers, agtergronde';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'Fokuskleur, gekykte aanwysers, agtergronde';

  @override
  String get navbarStyleToolbarAppearance =>
      'Navbar styl, nutsbalk knoppies, voorkoms';

  @override
  String get featuredContentAppearance => 'Uitgestalte inhoud, voorkoms';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'Beeldkas-limiet';

  @override
  String get clearImageCache => 'Maak beeldkas skoon';

  @override
  String get imageCacheCleared => 'Beeldkas skoongemaak';

  @override
  String get clear => 'Vee uit';

  @override
  String get browse => 'Blaai deur';

  @override
  String get noResults => 'Geen resultate nie';

  @override
  String get seerrAvailableStatus => 'Beskikbaar';

  @override
  String get seerrRequestedStatus => 'Versoek';

  @override
  String get seerrDownloading => 'Laai tans af';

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
    return 'Laai af · $percent%';
  }

  @override
  String get seerrImportingStatus => 'Voer in';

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
  String get seerrSettings => 'Seerr-instellings';

  @override
  String get requestMore => 'Versoek meer';

  @override
  String get requestMore4k => 'Request More in 4K';

  @override
  String get request => 'Versoek';

  @override
  String get request4k => 'Request 4K';

  @override
  String get requested4k => '4K Requested';

  @override
  String get cancelRequest => 'Kanselleer versoek';

  @override
  String get cancelRequest4k => 'Cancel 4K Request';

  @override
  String get playInMoonfin => 'Speel in Moonfin';

  @override
  String get requestedByLabel => 'Requested by';

  @override
  String requestedByName(String name) {
    return 'Versoek deur $name';
  }

  @override
  String get manageRequests => 'Manage Requests';

  @override
  String get watchlist => 'Watchlist';

  @override
  String get onWatchlist => 'On Watchlist';

  @override
  String get approve => 'Keur goed';

  @override
  String get declineAction => 'Weier';

  @override
  String get similar => 'Soortgelyk';

  @override
  String get recommendations => 'Aanbevelings';

  @override
  String cancelRequestForTitle(String title) {
    return 'Kanselleer versoek vir \"$title\"?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return 'Kanselleer $count versoeke vir \"$title\"?';
  }

  @override
  String get keep => 'Hou';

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
      'Item nie in jou Moonfin-biblioteek gevind nie';

  @override
  String get errorSearchingLibrary => 'Kon nie biblioteek soek nie';

  @override
  String budgetAmount(String amount) {
    return 'Begroting: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'Inkomste: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return 'Versoek $type';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Request 4K $type';
  }

  @override
  String get submitRequest => 'Dien Versoek in';

  @override
  String get allSeasons => 'Alle Seisoene';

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
  String get advancedOptions => 'Gevorderde Opsies';

  @override
  String get noServiceServersConfigured =>
      'Geen diensbedieners is opgestel nie';

  @override
  String get server => 'Bediener';

  @override
  String get qualityProfile => 'Kwaliteit profiel';

  @override
  String get rootFolder => 'Wortelgids';

  @override
  String get showMore => 'Wys meer';

  @override
  String get appearances => 'Verskynings';

  @override
  String get crewSection => 'Bemanning';

  @override
  String get noRequests => 'Geen versoeke nie';

  @override
  String get pendingStatus => 'Hangende';

  @override
  String get declinedStatus => 'Geweier';

  @override
  String get partiallyAvailable => 'Gedeeltelik beskikbaar';

  @override
  String get downloadingStatus => 'Laai tans af';

  @override
  String get approvedStatus => 'Goedgekeur';

  @override
  String get notRequestedStatus => 'Nie versoek nie';

  @override
  String get blocklistedStatus => 'Geblokkeer';

  @override
  String get deletedStatus => 'Geskrap';

  @override
  String get failedStatus => 'Misluk';

  @override
  String get processingStatus => 'Verwerk tans';

  @override
  String modifiedByName(String name) {
    return 'Gewysig deur $name';
  }

  @override
  String get completedStatus => 'Voltooi';

  @override
  String get requestErrorDuplicate => 'Hierdie titel is reeds versoek';

  @override
  String get requestErrorQuota => 'Versoeklimiet bereik';

  @override
  String get requestErrorBlocklisted => 'Hierdie titel is geblokkeer';

  @override
  String get requestErrorNoSeasons => 'Geen seisoene oor om te versoek nie';

  @override
  String get requestErrorPermission =>
      'Jy het nie toestemming om hierdie versoek te maak nie';

  @override
  String get seerrRequestsTitle => 'Versoeke';

  @override
  String get seerrIssuesTitle => 'Kwessies';

  @override
  String get sortNewest => 'Nuutste';

  @override
  String get sortLastModified => 'Laas gewysig';

  @override
  String get noIssues => 'Geen kwessies nie';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return '$remaining van $limit fliekversoeke oor';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return '$remaining van $limit seisoenversoeke oor';
  }

  @override
  String partOfCollectionName(String name) {
    return 'Deel van $name';
  }

  @override
  String get viewCollection => 'Bekyk versameling';

  @override
  String get requestCollection => 'Versoek versameling';

  @override
  String requestMoviesCount(int count) {
    return 'Versoek $count flieks';
  }

  @override
  String requestingProgress(int current, int total) {
    return 'Versoek tans $current van $total...';
  }

  @override
  String requestedMoviesCount(int count) {
    return '$count flieks versoek';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return '$ok van $total flieks versoek';
  }

  @override
  String get reportIssue => 'Rapporteer kwessie';

  @override
  String get issueTypeVideo => 'Video';

  @override
  String get issueTypeAudio => 'Oudio';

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
  String get whatsWrong => 'Wat is verkeerd?';

  @override
  String get allEpisodes => 'Alle episodes';

  @override
  String get episode => 'Episode';

  @override
  String get openStatus => 'Oop';

  @override
  String get resolvedStatus => 'Opgelos';

  @override
  String get resolveAction => 'Los op';

  @override
  String get reopenAction => 'Heropen';

  @override
  String reportedByName(String name) {
    return 'Gerapporteer deur $name';
  }

  @override
  String commentsCount(int count) {
    return '$count kommentare';
  }

  @override
  String get addComment => 'Voeg \'n kommentaar by';

  @override
  String get deleteIssueConfirm => 'Vee hierdie kwessie uit?';

  @override
  String get submitReport => 'Dien verslag in';

  @override
  String get tmdbScore => 'TMDB-telling';

  @override
  String get releaseDateLabel => 'Vrystellingsdatum';

  @override
  String get firstAirDateLabel => 'Eerste lugdatum';

  @override
  String get revenueLabel => 'Inkomste';

  @override
  String get runtimeLabel => 'Looptyd';

  @override
  String get budgetLabel => 'Begroting';

  @override
  String get originalLanguageLabel => 'Oorspronklike taal';

  @override
  String get seasonsLabel => 'Seisoene';

  @override
  String get episodesLabel => 'Episodes';

  @override
  String get access => 'Toegang';

  @override
  String get add => 'Voeg by';

  @override
  String get address => 'Adres';

  @override
  String get analytics => 'Ontleding';

  @override
  String get catalog => 'Katalogus';

  @override
  String get content => 'Inhoud';

  @override
  String get copy => 'Kopieer';

  @override
  String get create => 'Skep';

  @override
  String get disable => 'Deaktiveer';

  @override
  String get done => 'Klaar';

  @override
  String get edit => 'Wysig';

  @override
  String get encoding => 'Enkodering';

  @override
  String get error => 'Fout';

  @override
  String get forward => 'Vorentoe';

  @override
  String get general => 'Algemeen';

  @override
  String get go => 'Gaan';

  @override
  String get install => 'Installeer';

  @override
  String get installed => 'Geïnstalleer';

  @override
  String get interval => 'Interval';

  @override
  String get name => 'Naam';

  @override
  String get networking => 'Netwerk';

  @override
  String get next => 'Volgende';

  @override
  String get path => 'Pad';

  @override
  String get paused => 'Onderbreek';

  @override
  String get permissions => 'Toestemmings';

  @override
  String get processing => 'Verwerking';

  @override
  String get profile => 'Profiel';

  @override
  String get provider => 'Verskaffer';

  @override
  String get refresh => 'Verfris';

  @override
  String get remote => 'Afstandsbeheer';

  @override
  String get rename => 'Hernoem';

  @override
  String get revoke => 'Herroep';

  @override
  String get role => 'Rol';

  @override
  String get root => 'Wortel';

  @override
  String get run => 'Hardloop';

  @override
  String get search => 'Soek';

  @override
  String get select => 'Kies';

  @override
  String get send => 'Stuur';

  @override
  String get sessions => 'Sessies';

  @override
  String get set => 'Stel';

  @override
  String get status => 'Status';

  @override
  String get stop => 'Stop';

  @override
  String get streaming => 'Stroom';

  @override
  String get time => 'Tyd';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'Deïnstalleer';

  @override
  String get up => 'Op';

  @override
  String get update => 'Dateer op';

  @override
  String get upload => 'Laai op';

  @override
  String get unmute => 'Ontdemp';

  @override
  String get mute => 'Demp';

  @override
  String get branding => 'Handelsmerk';

  @override
  String get adminDrawerDashboard => 'Kontrolepaneel';

  @override
  String get adminDrawerAnalytics => 'Ontleding';

  @override
  String get adminDrawerSettings => 'Instellings';

  @override
  String get adminDrawerBranding => 'Handelsmerk';

  @override
  String get adminDrawerUsers => 'Gebruikers';

  @override
  String get adminDrawerLibraries => 'Biblioteke';

  @override
  String get adminDrawerDisplay => 'Vertoon';

  @override
  String get adminDrawerMetadata => 'Metadata';

  @override
  String get adminDrawerNfo => 'NFO-instellings';

  @override
  String get adminDrawerTranscoding => 'Transkodering';

  @override
  String get adminDrawerResume => 'Hervat';

  @override
  String get adminDrawerStreaming => 'Stroom';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'Toestelle';

  @override
  String get adminDrawerActivity => 'Aktiwiteit';

  @override
  String get adminDrawerNetworking => 'Netwerk';

  @override
  String get adminDrawerApiKeys => 'API-sleutels';

  @override
  String get adminDrawerBackups => 'Rugsteun';

  @override
  String get adminDrawerLogs => 'Logboeke';

  @override
  String get adminDrawerScheduledTasks => 'Geskeduleerde take';

  @override
  String get adminDrawerPlugins => 'Inproppe';

  @override
  String get adminDrawerRepositories => 'Bewaarplekke';

  @override
  String get adminDrawerLiveTv => 'Regstreekse TV';

  @override
  String get adminExitTooltip => 'Verlaat Admin';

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
  String get adminEmbyConnect => 'Emby Koppel';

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
  String get adminTranscodingHwaAdvanced => 'Gevorderd';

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
  String get adminExternalIdTypeBook => 'Boek';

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
  String get adminImageTypeMenu => 'Kieslys';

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
  String get adminMetadataFieldArtists => 'Kunstenaars';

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
  String get adminMetadataSectionRatings => 'Graderings';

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
  String get adminLiveTvTabRecordings => 'Opnames';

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
  String get adminLogLevelNone => 'Geen';

  @override
  String get adminActivityAllUsers => 'All users';

  @override
  String adminTaskLastRan(String time, String duration) {
    return 'Last ran $time, taking $duration.';
  }

  @override
  String get adminTaskResultFailed => 'Misluk';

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
  String get adminLogWatch => 'Kyk';

  @override
  String get adminLogStopWatching => 'Stop watching';

  @override
  String get adminPluginInstallConfirmTitle => 'Confirm plugin installation';

  @override
  String get adminPluginInstallDisclaimer =>
      'Installing a third party plugin carries risks. It may contain unstable or malicious code, and it can change at any time. Only install plugins from authors you trust, and know what they can do, such as query outside services, slow down library scans or add background work.';

  @override
  String get adminGroupOverview => 'Oorsig';

  @override
  String get adminGroupLibrary => 'Biblioteek';

  @override
  String get adminGroupPlayback => 'Afspeel';

  @override
  String get adminGroupPeople => 'Mense';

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
  String get adminDashboardLoadFailed => 'Kon nie kontroleskerm laai nie';

  @override
  String get adminMediaOverview => 'Media-oorsig';

  @override
  String get adminMediaTotalsError => 'Kon nie bedienermediatotale laai nie.';

  @override
  String get adminMediaOverviewSubtitle =>
      '\'n Vinnige lees oor hoeveel inhoud op hierdie bediener is.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'Inpropopdaterings beskikbaar: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'Inproppe wat herbegin vereis: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'Mislukte geskeduleerde take: $count';
  }

  @override
  String get analyticsMediaDistribution => 'Mediaverspreiding';

  @override
  String get analyticsVideoCodecs => 'Video-kodeks';

  @override
  String get analyticsAudioCodecs => 'Oudio-kodeks';

  @override
  String get analyticsContainers => 'Houers';

  @override
  String get analyticsTopGenres => 'Topgenres';

  @override
  String get analyticsReleaseYears => 'Vrystellingsjare';

  @override
  String get analyticsContentRatings => 'Inhoudgraderings';

  @override
  String get analyticsRuntimeBuckets => 'Runtime Emmers';

  @override
  String get analyticsFileFormats => 'Lêerformate';

  @override
  String get analyticsNoData => 'Geen data beskikbaar nie.';

  @override
  String get adminServerInfo => 'Bediener inligting';

  @override
  String get adminRestartPending => 'Herbegin Hangende';

  @override
  String get adminServerPaths => 'Bedienerpaaie';

  @override
  String get adminServerActions => 'Bedieneraksies';

  @override
  String get adminRestartServer => 'Herbegin bediener';

  @override
  String get adminShutdownServer => 'Sluit bediener af';

  @override
  String get adminLibraryScanStarted => 'Biblioteekskandering het begin';

  @override
  String errorGeneric(String error) {
    return 'Fout: $error';
  }

  @override
  String get adminServerRebootInProgress => 'Bediener herlaai aan die gang';

  @override
  String get adminServerRebootMessage =>
      'Bediener herlaai aan die gang, herbegin asseblief Moonfin';

  @override
  String get adminActiveSessions => 'Aktiewe sessies';

  @override
  String get adminSessionsLoadFailed => 'Kon nie sessies laai nie';

  @override
  String get adminNoActiveSessions => 'Geen aktiewe sessies nie';

  @override
  String get adminRecentActivity => 'Onlangse aktiwiteit';

  @override
  String get adminNoRecentActivity => 'Geen onlangse aktiwiteit nie';

  @override
  String adminCommandFailed(String error) {
    return 'Opdrag misluk: $error';
  }

  @override
  String get adminSendMessage => 'Stuur Boodskap';

  @override
  String get adminMessageTextHint => 'Boodskap teks';

  @override
  String get adminSetVolume => 'Stel volume';

  @override
  String get sessionPrev => 'Vorige';

  @override
  String get sessionRewind => 'Spoel terug';

  @override
  String get sessionForward => 'Vorentoe';

  @override
  String get sessionNext => 'Volgende';

  @override
  String get sessionVolumeDown => 'Vol -';

  @override
  String get sessionVolumeUp => 'Vol +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'Speel nou';

  @override
  String get volume => 'Volume';

  @override
  String get actions => 'Aksies';

  @override
  String get videoCodec => 'Video-kodek';

  @override
  String get audioCodec => 'Oudio-kodek';

  @override
  String get hwAccel => 'HW-versnelling';

  @override
  String get completion => 'Voltooiing';

  @override
  String get adminClearDates => 'Duidelike datums';

  @override
  String get adminActivitySeverityAll => 'Alle ernsgrade';

  @override
  String get adminActivityDateRange => 'Datumreeks';

  @override
  String adminActivityLoadFailed(String error) {
    return 'Kon nie aktiwiteitlogboek laai nie: $error';
  }

  @override
  String get adminNoActivityEntries => 'Geen aktiwiteitsinskrywings nie';

  @override
  String get adminEditDeviceName => 'Wysig Toestelnaam';

  @override
  String get adminCustomName => 'Gepasmaakte naam';

  @override
  String get adminDeviceNameUpdated => 'Toestelnaam is opgedateer';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'Kon nie toestel opdateer nie: $error';
  }

  @override
  String get adminDeleteDevice => 'Vee Toestel uit';

  @override
  String get adminDeviceDeleted => 'Toestel is uitgevee';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'Kon nie toestel uitvee nie: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'Verwyder toestel \"$name\"? Die gebruiker sal weer op hierdie toestel moet aanmeld.';
  }

  @override
  String get adminDeleteAllDevices => 'Vee alle toestelle uit';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return 'Verwyder $count toestelle? Geaffekteerde gebruikers sal weer moet aanmeld. Jou huidige toestel word nie geraak nie.';
  }

  @override
  String get adminDevicesDeletedAll => 'Toestelle verwyder';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'Sommige toestelle is verwyder; $count kon nie verwyder word nie.';
  }

  @override
  String get adminDevicesLoadFailed => 'Kon nie toestelle laai nie';

  @override
  String get adminSearchDevices => 'Soek toestelle';

  @override
  String get adminThisDevice => 'Hierdie Toestel';

  @override
  String get adminEditName => 'Wysig Naam';

  @override
  String get adminLibrariesLoadFailed => 'Kon nie biblioteke laai nie';

  @override
  String get adminNoLibraries => 'Geen biblioteke opgestel nie';

  @override
  String get adminScanAllLibraries => 'Skandeer alle biblioteke';

  @override
  String get adminAddLibrary => 'Voeg biblioteek by';

  @override
  String adminScanFailed(String error) {
    return 'Kon nie skandering begin nie: $error';
  }

  @override
  String get adminRenameLibrary => 'Hernoem biblioteek';

  @override
  String get adminNewName => 'Nuwe naam';

  @override
  String adminLibraryRenamed(String name) {
    return 'Biblioteek hernoem na \"$name\"';
  }

  @override
  String adminRenameFailed(String error) {
    return 'Kon nie hernoem nie: $error';
  }

  @override
  String get adminDeleteLibrary => 'Vee biblioteek uit';

  @override
  String adminLibraryDeleted(String name) {
    return 'Biblioteek \"$name\" is uitgevee';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'Kon nie biblioteek uitvee nie: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'Kon nie pad byvoeg nie: $error';
  }

  @override
  String get adminRemovePath => 'Verwyder Pad';

  @override
  String adminRemovePathConfirm(String path) {
    return 'Verwyder \"$path\" uit hierdie biblioteek?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'Kon nie pad verwyder nie: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'Kon nie biblioteek laai nie';

  @override
  String get adminNoMediaPaths => 'Geen mediapaaie is opgestel nie';

  @override
  String get adminAddPath => 'Voeg pad by';

  @override
  String get adminBrowseFilesystem => 'Blaai deur bedienerlêerstelsel:';

  @override
  String get adminPreferredMetadataLanguage => 'Voorkeur metadatataal';

  @override
  String get adminMetadataLanguageHint => 'bv. en, de, fr';

  @override
  String get adminMetadataCountryCode => 'Metadata landkode';

  @override
  String get adminMetadataCountryHint => 'bv. VSA, DE, FR';

  @override
  String get adminLibraryTabPaths => 'Paaie';

  @override
  String get adminLibraryTabOptions => 'Opsies';

  @override
  String get adminLibraryTabDownloaders => 'Aflaaiers';

  @override
  String get adminLibMetadataSavers => 'Metadata-stoorders';

  @override
  String get adminLibSubtitleDownloaders => 'Onderskrif-aflaaiers';

  @override
  String get adminLibLyricDownloaders => 'Lirieke-aflaaiers';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'Metadata-aflaaiers: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'Beeldophalers: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'Hierdie bediener bied geen aflaaiers vir hierdie biblioteektipe nie.';

  @override
  String get adminLibrarySectionGeneral => 'Algemeen';

  @override
  String get adminLibrarySectionMetadata => 'Metadata';

  @override
  String get adminLibrarySectionEmbedded => 'Ingebedde inligting';

  @override
  String get adminLibrarySectionSubtitles => 'Onderskrifte';

  @override
  String get adminLibrarySectionImages => 'Beelde';

  @override
  String get adminLibrarySectionSeries => 'Reekse';

  @override
  String get adminLibrarySectionMusic => 'Musiek';

  @override
  String get adminLibrarySectionMovies => 'Flieks';

  @override
  String get adminLibRealtimeMonitor => 'Aktiveer intydse monitering';

  @override
  String get adminLibRealtimeMonitorHint =>
      'Bespeur lêerveranderinge en verwerk hulle outomaties.';

  @override
  String get adminLibEnablePhotos => 'Wys foto\'s';

  @override
  String get adminLibSaveLocalMetadata => 'Stoor kunswerk in mediavouers';

  @override
  String get adminLibRefreshInterval => 'Outomatiese metadata-verfrissing';

  @override
  String get adminLibRefreshNever => 'Nooit';

  @override
  String get adminLibDefault => 'Verstek';

  @override
  String get adminLibDisplayTitle => 'Vertoon';

  @override
  String get adminLibDisplaySection => 'Biblioteekvertoning';

  @override
  String get adminLibFolderView =>
      'Wys \'n vouer-aansig om gewone mediavouers te vertoon';

  @override
  String get adminLibSpecialsInSeasons =>
      'Wys spesiale episodes binne die seisoene waarin hulle uitgesaai is';

  @override
  String get adminLibGroupMovies => 'Groepeer flieks in versamelings';

  @override
  String get adminLibGroupShows => 'Groepeer reekse in versamelings';

  @override
  String get adminLibExternalSuggestions => 'Wys eksterne inhoud in voorstelle';

  @override
  String get adminLibDateAddedSection => 'Gedrag van datum bygevoeg';

  @override
  String get adminLibDateAddedLabel => 'Gebruik datum bygevoeg vanaf';

  @override
  String get adminLibDateAddedImport =>
      'Datum waarop dit in die biblioteek geskandeer is';

  @override
  String get adminLibDateAddedFile => 'Datum waarop die lêer geskep is';

  @override
  String get adminLibMetadataTitle => 'Metadata en beelde';

  @override
  String get adminLibMetadataLangSection => 'Voorkeurtaal vir metadata';

  @override
  String get adminLibChaptersSection => 'Hoofstukke';

  @override
  String get adminLibDummyChapterDuration =>
      'Duur van plekhouer-hoofstukke (sekondes)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'Lengte van hoofstukke wat geskep word vir media wat geen het nie. Stel op 0 om af te skakel.';

  @override
  String get adminLibChapterImageResolution => 'Resolusie van hoofstukbeelde';

  @override
  String get adminLibNfoTitle => 'NFO-instellings';

  @override
  String get adminLibNfoHelp =>
      'NFO-metadata is versoenbaar met Kodi en soortgelyke kliënte. Instellings geld vir alle biblioteke wat NFO-metadata stoor.';

  @override
  String get adminLibKodiUser =>
      'Gebruiker vir wie kykdata in NFO-lêers gestoor word';

  @override
  String get adminLibSaveImagePaths => 'Stoor beeldpaaie in NFO-lêers';

  @override
  String get adminLibPathSubstitution =>
      'Aktiveer padvervanging vir NFO-beeldpaaie';

  @override
  String get adminLibExtraThumbs =>
      'Kopieer extrafanart-beelde na \'n extrathumbs-vouer';

  @override
  String get adminLibNone => 'Geen';

  @override
  String adminLibRefreshDays(int days) {
    return '$days dae';
  }

  @override
  String get adminLibEmbeddedTitles => 'Gebruik ingebedde titels';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'Gebruik ingebedde titels vir ekstras';

  @override
  String get adminLibEmbeddedEpisodeInfos =>
      'Gebruik ingebedde episode-inligting';

  @override
  String get adminLibAllowEmbeddedSubtitles =>
      'Laat ingebedde onderskrifte toe';

  @override
  String get adminLibEmbeddedAllowAll => 'Laat alles toe';

  @override
  String get adminLibEmbeddedAllowText => 'Slegs teks';

  @override
  String get adminLibEmbeddedAllowImage => 'Slegs beeld';

  @override
  String get adminLibEmbeddedAllowNone => 'Geen';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'Slaan aflaai oor as ingebedde onderskrifte teenwoordig is';

  @override
  String get adminLibSkipIfAudioMatches =>
      'Slaan aflaai oor as die oudiosnit met die aflaaitaal ooreenstem';

  @override
  String get adminLibRequirePerfectMatch =>
      'Vereis \'n perfekte onderskrif-passing';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'Stoor onderskrifte in mediavouers';

  @override
  String get adminLibChapterImageExtraction => 'Onttrek hoofstukbeelde';

  @override
  String get adminLibChapterImagesDuringScan =>
      'Onttrek hoofstukbeelde tydens die biblioteekskandering';

  @override
  String get adminLibTrickplayExtraction =>
      'Aktiveer onttrekking van Trickplay-beelde';

  @override
  String get adminLibTrickplayDuringScan =>
      'Onttrek Trickplay-beelde tydens die biblioteekskandering';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'Stoor Trickplay-beelde in mediavouers';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'Voeg reekse wat oor verskeie vouers versprei is outomaties saam';

  @override
  String get adminLibSeasonZeroName => 'Vertoonnaam vir seisoen nul';

  @override
  String get adminLibLufsScan =>
      'Aktiveer LUFS-skandering vir oudionormalisering';

  @override
  String get adminLibPreferNonstandardArtist =>
      'Verkies nie-standaard kunstenaarsetiket';

  @override
  String get adminLibAutoAddToCollection =>
      'Voeg flieks outomaties by versamelings';

  @override
  String get adminLibraryNameRequired => 'Biblioteeknaam word vereis';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'Kon nie biblioteek skep nie: $error';
  }

  @override
  String get adminLibraryName => 'Biblioteek Naam';

  @override
  String get adminSelectedPaths => 'Geselekteerde paaie:';

  @override
  String get adminCreateLibrary => 'Skep biblioteek';

  @override
  String get paths => 'Paadjies:';

  @override
  String get adminDisableUser => 'Deaktiveer gebruiker';

  @override
  String get adminEnableUser => 'Aktiveer gebruiker';

  @override
  String adminDisableUserConfirm(String name) {
    return 'Deaktiveer $name? Hulle sal nie kan aanmeld nie.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return 'Aktiveer $name? Hulle sal weer kan aanmeld.';
  }

  @override
  String adminUserDisabled(String name) {
    return 'Gebruiker \"$name\" gedeaktiveer';
  }

  @override
  String adminUserEnabled(String name) {
    return 'Gebruiker \"$name\" geaktiveer';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'Kon nie gebruikersbeleid opdateer nie: $error';
  }

  @override
  String get adminUsersLoadFailed => 'Kon nie gebruikers laai nie';

  @override
  String get adminSearchUsers => 'Soek gebruikers';

  @override
  String get adminEditUser => 'Wysig gebruiker';

  @override
  String get adminAddUser => 'Voeg gebruiker by';

  @override
  String adminUserCreateFailed(String error) {
    return 'Kon nie gebruiker skep nie: $error';
  }

  @override
  String get adminCreateUser => 'Skep gebruiker';

  @override
  String get adminPasswordOptional => 'Wagwoord (opsioneel)';

  @override
  String get adminUsernameRequired => 'Gebruikersnaam kan nie leeg wees nie';

  @override
  String adminSaveFailed(String error) {
    return 'Kon nie stoor nie: $error';
  }

  @override
  String get adminPasswordsMismatch => 'Wagwoorde stem nie ooreen nie';

  @override
  String adminFailed(String error) {
    return 'Misluk: $error';
  }

  @override
  String get adminUserLoadFailed => 'Kon nie gebruiker laai nie';

  @override
  String get adminDeleteUser => 'Vee gebruiker uit';

  @override
  String get admin => 'Admin';

  @override
  String get adminFullAccessWarning =>
      'Administrateurs het volledige toegang tot die bediener. Gee met omsigtigheid.';

  @override
  String get administrator => 'Administrateur';

  @override
  String get adminHiddenUser => 'Versteekte gebruiker';

  @override
  String get adminAllowMediaPlayback => 'Laat mediaterugspeel toe';

  @override
  String get adminAllowAudioTranscoding => 'Laat oudio-transkodering toe';

  @override
  String get adminAllowVideoTranscoding => 'Laat video-transkodering toe';

  @override
  String get adminAllowRemuxing => 'Laat hermenging toe';

  @override
  String get adminForceRemoteTranscoding =>
      'Dwing afgeleë brontranskodering af';

  @override
  String get adminAllowContentDownloading => 'Laat inhoud aflaai toe';

  @override
  String get adminAllowPublicSharing => 'Laat publieke deling toe';

  @override
  String get adminAllowRemoteControl =>
      'Laat afstandbeheer van ander gebruikers toe';

  @override
  String get adminAllowSharedDeviceControl => 'Laat gedeelde toestelbeheer toe';

  @override
  String get adminAllowRemoteAccess => 'Laat afstandtoegang toe';

  @override
  String get adminLeaveEmptyNoLimit => 'Laat leeg vir geen beperking nie';

  @override
  String get adminMaxActiveSessions => 'Maksimum aktiewe sessies';

  @override
  String get adminAllowLiveTvAccess => 'Laat regstreekse TV-toegang toe';

  @override
  String get adminAllowLiveTvManagement => 'Laat regstreekse TV-bestuur toe';

  @override
  String get adminAllowCollectionManagement => 'Laat versamelingsbestuur toe';

  @override
  String get adminAllowSubtitleManagement => 'Laat onderskrifbestuur toe';

  @override
  String get adminAllowLyricManagement => 'Laat liriekbestuur toe';

  @override
  String get adminEnableAllLibraryAccess =>
      'Aktiveer toegang tot alle biblioteke';

  @override
  String get adminChangePassword => 'Verander wagwoord';

  @override
  String get adminNewPassword => 'Nuwe wagwoord';

  @override
  String get adminConfirmPassword => 'Bevestig wagwoord';

  @override
  String get adminSetPassword => 'Stel wagwoord in';

  @override
  String get adminResetPassword => 'Stel wagwoord terug';

  @override
  String get adminPasswordReset => 'Wagwoord herstel';

  @override
  String get adminPasswordUpdated => 'Wagwoord is opgedateer';

  @override
  String get adminUserSettings => 'Gebruikerinstellings';

  @override
  String get adminLibraryAccess => 'Biblioteektoegang';

  @override
  String get adminEnableAllDevices => 'Aktiveer toegang tot alle toestelle';

  @override
  String get adminEnableAllChannels => 'Aktiveer toegang tot alle kanale';

  @override
  String get adminParentalControl => 'Ouerbeheer';

  @override
  String get adminMaxParentalRating => 'Maksimum toegelate ouderdomsgradering';

  @override
  String get adminMaxParentalRatingHint =>
      'Inhoud met \'n hoër gradering word vir hierdie gebruiker versteek.';

  @override
  String get adminParentalRatingNone => 'Geen';

  @override
  String get adminBlockUnratedItems =>
      'Blokkeer items sonder of met onherkenbare graderingsinligting';

  @override
  String get adminUnratedBook => 'Boeke';

  @override
  String get adminUnratedChannelContent => 'Kanale';

  @override
  String get adminUnratedLiveTvChannel => 'Regstreekse TV';

  @override
  String get adminUnratedMovie => 'Flieks';

  @override
  String get adminUnratedMusic => 'Musiek';

  @override
  String get adminUnratedTrailer => 'Lokprente';

  @override
  String get adminUnratedSeries => 'Reekse';

  @override
  String get adminAccessSchedules => 'Toegangskedules';

  @override
  String get adminAccessSchedulesHint =>
      'Laat toegang slegs gedurende die geskeduleerde tye hieronder toe. Wanneer geen skedule gestel is nie, word toegang die hele dag toegelaat.';

  @override
  String get adminAddSchedule => 'Voeg skedule by';

  @override
  String get adminScheduleDay => 'Dag';

  @override
  String get adminScheduleStart => 'Begin';

  @override
  String get adminScheduleEnd => 'Einde';

  @override
  String get adminDayEveryday => 'Elke dag';

  @override
  String get adminDayWeekday => 'Weeksdag';

  @override
  String get adminDayWeekend => 'Naweek';

  @override
  String get adminDaySunday => 'Sondag';

  @override
  String get adminDayMonday => 'Maandag';

  @override
  String get adminDayTuesday => 'Dinsdag';

  @override
  String get adminDayWednesday => 'Woensdag';

  @override
  String get adminDayThursday => 'Donderdag';

  @override
  String get adminDayFriday => 'Vrydag';

  @override
  String get adminDaySaturday => 'Saterdag';

  @override
  String get adminAllowedTags => 'Toegelate etikette';

  @override
  String get adminAllowedTagsHint =>
      'Slegs inhoud met hierdie etikette word gewys. Los leeg om alles toe te laat.';

  @override
  String get adminBlockedTags => 'Geblokkeerde etikette';

  @override
  String get adminBlockedTagsHint =>
      'Inhoud met hierdie etikette word vir hierdie gebruiker versteek.';

  @override
  String get adminAddTag => 'Voeg etiket by';

  @override
  String get adminAuthProvider => 'Verifikasieverskaffer';

  @override
  String get adminPasswordResetProvider => 'Verskaffer vir wagwoordherstel';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'Maksimum mislukte aanmeldpogings voor uitsluiting';

  @override
  String get adminLoginAttemptsHint =>
      'Stel op 0 vir die verstek, of -1 om uitsluiting af te skakel.';

  @override
  String get adminSyncPlayAccess => 'SyncPlay-toegang';

  @override
  String get adminSyncPlayCreateAndJoin =>
      'Laat toe om groepe te skep en by groepe aan te sluit';

  @override
  String get adminSyncPlayJoin => 'Laat toe om by groepe aan te sluit';

  @override
  String get adminSyncPlayNone => 'Geen toegang';

  @override
  String get adminContentDeletionFolders => 'Laat inhoud uitgevee word uit';

  @override
  String get adminResetPasswordWarning =>
      'Dit sal die wagwoord verwyder. Die gebruiker sal sonder \'n wagwoord kan aanmeld.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'Bediener het HTTP $status teruggestuur';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'Is jy seker jy wil $name uitvee?';
  }

  @override
  String adminUserDeleted(String name) {
    return 'Gebruiker \"$name\" is uitgevee';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'Kon nie gebruiker uitvee nie: $error';
  }

  @override
  String get adminCreateApiKey => 'Skep API-sleutel';

  @override
  String get adminAppName => 'Programnaam';

  @override
  String get adminApiKeyCreated => 'API-sleutel geskep';

  @override
  String get adminApiKeyCreatedNoToken =>
      'Sleutel suksesvol geskep. Die bediener het nie die token teruggestuur nie. Gaan bediener API-sleutels na.';

  @override
  String get adminKeyCopied => 'Sleutel is na knipbord gekopieer';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'Kon nie sleutel skep nie: $error';
  }

  @override
  String get adminKeyTokenMissing =>
      'Sleuteltoken ontbreek in bedienerantwoord';

  @override
  String get adminRevokeApiKey => 'Herroep API-sleutel';

  @override
  String adminRevokeKeyConfirm(String name) {
    return 'Herroep sleutel vir $name?';
  }

  @override
  String get adminApiKeyRevoked => 'API-sleutel herroep';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'Kon nie sleutel herroep nie: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'Kon nie API-sleutels laai nie';

  @override
  String get adminApiKeysTitle => 'API-sleutels';

  @override
  String get adminCreateKey => 'Skep sleutel';

  @override
  String get adminNoApiKeys => 'Geen API-sleutels gevind nie';

  @override
  String get adminUnknownApp => 'Onbekende toepassing';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'Teken: $token\\nGeskep: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'Skep rugsteun';

  @override
  String get adminBackupDatabase => 'Databasis';

  @override
  String get adminBackupDatabaseAlways => 'Altyd ingesluit';

  @override
  String get adminBackupMetadata => 'Metadata';

  @override
  String get adminBackupSubtitles => 'Onderskrifte';

  @override
  String get adminBackupTrickplay => 'Trickplay-beelde';

  @override
  String get adminCreatingBackup => 'Skep tans rugsteun …';

  @override
  String get adminBackupCreated => 'Rugsteun suksesvol geskep';

  @override
  String adminBackupCreateFailed(String error) {
    return 'Kon nie rugsteun skep nie: $error';
  }

  @override
  String get adminBackupPathMissing =>
      'Rugsteunpad ontbreek in bedienerantwoord';

  @override
  String adminBackupManifest(String name) {
    return 'Manifes: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'Kon nie manifes laai nie: $error';
  }

  @override
  String get adminConfirmRestore => 'Bevestig herstel';

  @override
  String get adminRestoringBackup => 'Laai tans rugsteun terug …';

  @override
  String adminRestoreFailed(String error) {
    return 'Kon nie rugsteun herstel nie: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'Kon nie rugsteune laai nie';

  @override
  String get adminCreateBackup => 'Skep rugsteun';

  @override
  String get adminNoBackups => 'Geen rugsteun gevind nie';

  @override
  String get adminViewDetails => 'Bekyk besonderhede';

  @override
  String get restore => 'Herstel';

  @override
  String get adminLogsLoadFailed => 'Kon nie bedienerloglêers laai nie';

  @override
  String get adminNoLogFiles => 'Geen loglêers gevind nie';

  @override
  String get adminLogCopied => 'Logboek is na knipbord gekopieer';

  @override
  String get adminSaveLogFile => 'Stoor loglêer';

  @override
  String adminSavedTo(String path) {
    return 'Gestoor na $path';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'Kon nie lêer stoor nie: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return 'Kon nie $fileName laai nie';
  }

  @override
  String get adminSearchInLog => 'Soek in log';

  @override
  String get adminNoMatchingLines => 'Geen ooreenstemmende lyne nie';

  @override
  String adminTasksLoadFailed(String error) {
    return 'Kon nie take laai nie: $error';
  }

  @override
  String get adminNoScheduledTasks => 'Geen geskeduleerde take gevind nie';

  @override
  String get adminNoTasksMatchFilter =>
      'Geen take pas by die huidige filter nie';

  @override
  String adminTaskStartFailed(String error) {
    return 'Kon nie taak begin nie: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'Kon nie taak stop nie: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'Kon nie taak laai nie: $error';
  }

  @override
  String get adminRunNow => 'Hardloop nou';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'Kon nie sneller verwyder nie: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'Kon nie sneller byvoeg nie: $error';
  }

  @override
  String get adminLastExecution => 'Laaste uitvoering';

  @override
  String get adminTriggers => 'Snellers';

  @override
  String get adminAddTrigger => 'Voeg sneller by';

  @override
  String get adminNoTriggers => 'Geen snellers is opgestel nie';

  @override
  String get adminTriggerType => 'Sneller tipe';

  @override
  String get adminNoLimit => 'Geen beperking nie';

  @override
  String adminHours(String hours) {
    return '$hours uur(te)';
  }

  @override
  String get adminDayOfWeek => 'Dag van die week';

  @override
  String get adminSearchPlugins => 'Soek inproppe...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'Kon nie inprop verander nie: $error';
  }

  @override
  String get adminUninstallPlugin => 'Verwyder inprop';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'Is jy seker jy wil \"$name\" deïnstalleer?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'Kon nie inprop deïnstalleer nie: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'Kon nie pakket installeer: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'Kon nie opdatering installeer nie: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'Kon nie inproppe laai nie: $error';
  }

  @override
  String get adminNoPluginsMatchSearch => 'Geen plugins pas by jou soektog nie';

  @override
  String get adminNoPluginsInstalled => 'Geen plugins geïnstalleer nie';

  @override
  String adminInstallUpdate(String version) {
    return 'Installeer opdatering (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'Kon nie katalogus laai nie: $error';
  }

  @override
  String get adminNoPackagesMatchSearch =>
      'Geen pakkette pas by jou soektog nie';

  @override
  String get adminNoPackagesAvailable => 'Geen pakkette beskikbaar nie';

  @override
  String get adminExperimentalIntegration => 'Eksperimentele integrasie';

  @override
  String get adminExperimentalWarning =>
      'Inpropinstellingsintegrasie is steeds eksperimenteel. Sommige instellingsbladsye sal dalk nie korrek weergee nie.';

  @override
  String get continueAction => 'Gaan voort';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return '\"$name\" sal verwyder word nadat bediener herbegin het';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'Kon nie deïnstalleer nie: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return 'Dateer tans \"$name\" op na v$version...';
  }

  @override
  String adminPluginLoadFailed(String error) {
    return 'Kon nie inprop laai nie: $error';
  }

  @override
  String get adminPluginNotFound => 'Inprop nie gevind nie';

  @override
  String adminPluginVersion(String version) {
    return 'Weergawe $version';
  }

  @override
  String get adminEnablePlugin => 'Aktiveer inprop';

  @override
  String get adminPluginSettingsPage => 'Inpropinstellingsbladsy';

  @override
  String get adminRevisionHistory => 'Hersieningsgeskiedenis';

  @override
  String get adminNoChangelog => 'Geen veranderingslog beskikbaar nie.';

  @override
  String get adminRemoveRepository => 'Verwyder bewaarplek';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'Is jy seker jy wil \"$name\" verwyder?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'Kon nie bewaarplekke stoor nie: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'Kon nie bewaarplekke laai nie: $error';
  }

  @override
  String get adminRepositoryNameHint => 'bv. Jellyfin Stabiel';

  @override
  String get adminRepositoryUrl => 'Bewaar-URL';

  @override
  String get adminAddEntry => 'Voeg inskrywing by';

  @override
  String get adminInvalidUrl => 'Ongeldige URL';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'Kan nie inpropinstellings laai nie: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return 'Kon nie $uri oopmaak nie';
  }

  @override
  String get adminOpenInBrowser => 'Maak oop in blaaier';

  @override
  String get adminOpenExternally => 'Maak ekstern oop';

  @override
  String get adminGeneralSettings => 'Algemene instellings';

  @override
  String get adminServerName => 'Bediener naam';

  @override
  String get adminPreferredMetadataCountry => 'Voorkeur metadata-land';

  @override
  String get adminCachePath => 'Kas pad';

  @override
  String get adminMetadataPath => 'Metadata pad';

  @override
  String get adminLibraryScanConcurrency => 'Biblioteekskandering gelyktydig';

  @override
  String get adminParallelImageEncodingLimit =>
      'Parallelle prentenkoderingslimiet';

  @override
  String get adminSlowResponseThreshold => 'Stadige reaksie drempel (ms)';

  @override
  String get adminBrandingLoadFailed =>
      'Kon nie handelsmerkinstellings laai nie';

  @override
  String get adminLoginDisclaimer => 'Teken in vrywaring';

  @override
  String get adminLoginDisclaimerHint =>
      'HTML wat onder die aanmeldvorm vertoon word';

  @override
  String get adminCustomCss => 'Pasgemaakte CSS';

  @override
  String get adminCustomCssHint =>
      'Pasgemaakte CSS toegepas op die webkoppelvlak';

  @override
  String get adminEnableSplashScreen => 'Aktiveer plonsskerm';

  @override
  String get adminStreamingLoadFailed => 'Kon nie strominginstellings laai nie';

  @override
  String get adminStreamingDescription =>
      'Stel globale stroom-bitsnelheidlimiete vir afgeleë verbindings.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'Afgeleë kliënt bitsnelheid limiet (Mbps)';

  @override
  String get adminLeaveEmptyForUnlimited => 'Laat leeg of 0 vir onbeperk';

  @override
  String get adminPlaybackLoadFailed =>
      'Kon nie terugspeelinstellings laai nie';

  @override
  String get adminHardwareAcceleration => 'Hardeware versnelling';

  @override
  String get adminVaapiDevice => 'VA-API toestel';

  @override
  String get adminEnableHardwareEncoding => 'Aktiveer hardeware-kodering';

  @override
  String get adminEnableHardwareDecoding =>
      'Aktiveer hardeware-dekodering vir:';

  @override
  String get adminEncodingThreads => 'Enkodering drade';

  @override
  String get adminAutomatic => '0 = outomaties';

  @override
  String get adminTranscodingTempPath => 'Transkodering temp pad';

  @override
  String get adminEnableFallbackFont => 'Aktiveer terugvalfont';

  @override
  String get adminFallbackFontPath => 'Terugval font pad';

  @override
  String get adminAllowSegmentDeletion => 'Laat segmentuitvee toe';

  @override
  String get adminSegmentKeepSeconds => 'Segment hou (sekondes)';

  @override
  String get adminThrottleBuffering => 'Beperk buffering';

  @override
  String get adminTrickplayLoadFailed =>
      'Kon nie trickplay-instellings laai nie';

  @override
  String get adminEnableHardwareAcceleration => 'Aktiveer hardewareversnelling';

  @override
  String get adminEnableKeyFrameExtraction =>
      'Aktiveer slegs sleutelraam-onttrekking';

  @override
  String get adminKeyFrameSubtitle => 'Vinniger maar laer akkuraatheid';

  @override
  String get adminScanBehavior => 'Skandeer gedrag';

  @override
  String get adminProcessPriority => 'Proses prioriteit';

  @override
  String get adminImageSettings => 'Beeldinstellings';

  @override
  String get adminIntervalMs => 'Interval (ms)';

  @override
  String get adminCaptureFrameSubtitle => 'Hoe gereeld om rame vas te vang';

  @override
  String get adminWidthResolutions => 'Breedte resolusies';

  @override
  String get adminTileWidth => 'Teël breedte';

  @override
  String get adminTileHeight => 'Teël hoogte';

  @override
  String get adminQualitySubtitle =>
      'Laer waardes = beter kwaliteit, groter lêers';

  @override
  String get adminProcessThreads => 'Verwerk drade';

  @override
  String get adminResumeLoadFailed => 'Kon nie CV-instellings laai nie';

  @override
  String get adminResumeDescription =>
      'Stel op wanneer inhoud gemerk moet word as gedeeltelik gespeel of volledig gespeel.';

  @override
  String get adminMinResumePercentage => 'Minimum hervat persentasie';

  @override
  String get adminMinResumeSubtitle =>
      'Inhoud moet verby hierdie persentasie gespeel word om vordering te bespaar';

  @override
  String get adminMaxResumePercentage => 'Maksimum hervat persentasie';

  @override
  String get adminMaxResumeSubtitle =>
      'Inhoud word beskou as volledig gespeel na hierdie persentasie';

  @override
  String get adminMinResumeDuration => 'Minimum duur van hervat (sekondes)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'Items korter as dit kan nie hervat word nie';

  @override
  String get adminMinAudiobookResume => 'Minimum oudioboek hervat persentasie';

  @override
  String get adminMaxAudiobookResume => 'Maksimum oudioboek hervat persentasie';

  @override
  String get adminNetworkingLoadFailed => 'Kon nie netwerkinstellings laai nie';

  @override
  String get adminNetworkingWarning =>
      'Veranderinge aan netwerkinstellings kan dalk \'n bediener herbegin vereis.';

  @override
  String get adminEnableRemoteAccess => 'Aktiveer afstandtoegang';

  @override
  String get ports => 'Hawens';

  @override
  String get adminHttpPort => 'HTTP-poort';

  @override
  String get adminHttpsPort => 'HTTPS-poort';

  @override
  String get adminPublicHttpsPort => 'Openbare HTTPS-poort';

  @override
  String get adminBaseUrl => 'Basis URL';

  @override
  String get adminBaseUrlHint => 'bv. /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'Aktiveer HTTPS';

  @override
  String get adminLocalNetwork => 'Plaaslike netwerk';

  @override
  String get adminLocalNetworkAddresses => 'Plaaslike netwerkadresse';

  @override
  String get adminKnownProxies => 'Bekende gevolmagtigdes';

  @override
  String get adminRemoteIpFilter => 'Afgeleë IP-filter';

  @override
  String get adminRemoteIpFilterEntries => 'Afgeleë IP-filter';

  @override
  String get adminCertificatePath => 'Sertifikaat pad';

  @override
  String get whitelist => 'Witlys';

  @override
  String get blacklist => 'Swartlys';

  @override
  String get notSet => 'Nie gestel nie';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'Kon nie metadata laai nie: $error';
  }

  @override
  String get adminRefreshMetadata => 'Herlaai metadata';

  @override
  String get recursive => 'Rekursief';

  @override
  String get adminReplaceAllMetadata => 'Vervang alle metadata';

  @override
  String get adminMetadataRefreshRequested => 'Metadata-herlaai is versoek';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'Kon nie metadata herlaai nie: $error';
  }

  @override
  String get adminNoRemoteMatches => 'Geen afstandpassings gevind nie';

  @override
  String get adminRemoteResults => 'Afgeleë resultate';

  @override
  String get adminRemoteMetadataApplied => 'Afgeleë metadata toegepas';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'Afstandsoektog het misluk: $error';
  }

  @override
  String get adminUpdateContentType => 'Dateer inhoudtipe op';

  @override
  String get adminContentType => 'Inhoud tipe';

  @override
  String get adminContentTypeUpdated => 'Inhoudtipe opgedateer';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'Kon nie inhoudtipe opdateer nie: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'Kon nie metadataredigeerder laai nie';

  @override
  String get adminNoPeopleEntries => 'Geen mense inskrywings nie';

  @override
  String get adminNoExternalIds => 'Geen eksterne ID\'s beskikbaar nie';

  @override
  String adminImageUpdated(String imageType) {
    return '$imageType beeld opgedateer';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'Kon nie prent aflaai nie: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'Onondersteunde prentformaat';

  @override
  String get adminImageReadFailed => 'Kon nie geselekteerde prent lees nie';

  @override
  String adminImageUploaded(String imageType) {
    return '$imageType prent opgelaai';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'Kon nie prent oplaai nie: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return 'Vee $imageType prent uit';
  }

  @override
  String adminImageDeleted(String imageType) {
    return '$imageType prent uitgevee';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'Kon nie prent uitvee nie: $error';
  }

  @override
  String get adminAllProviders => 'Alle verskaffers';

  @override
  String get adminNoRemoteImages => 'Geen afgeleë prente gevind nie';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'Ontdekking van ontvanger het misluk: $error';
  }

  @override
  String get adminTunerTypeM3u => 'M3U-tuner';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'Lêer of URL';

  @override
  String get adminTunerIpAddress => 'Tuner se IP-adres';

  @override
  String get adminTunerFriendlyName => 'Vriendelike naam';

  @override
  String get adminTunerUserAgent => 'Gebruikeragent';

  @override
  String get adminTunerCount => 'Limiet vir gelyktydige verbindings';

  @override
  String get adminTunerCountHelp =>
      'Die maksimum aantal strome wat die tuner gelyktydig toelaat. Stel op 0 vir onbeperk.';

  @override
  String get adminTunerFallbackBitrate => 'Terugval-maksimum stroom-bistempo';

  @override
  String get adminTunerImportFavoritesOnly => 'Voer slegs gunsteling-kanale in';

  @override
  String get adminTunerAllowHwTranscoding => 'Laat hardeware-transkodering toe';

  @override
  String get adminTunerAllowFmp4 => 'Laat fMP4-transkoderingshouer toe';

  @override
  String get adminTunerAllowStreamSharing => 'Laat stroomdeling toe';

  @override
  String get adminTunerEnableStreamLooping => 'Aktiveer stroomherhaling';

  @override
  String get adminTunerIgnoreDts => 'Ignoreer DTS';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'Lees inset teen inheemse raamtempo';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'Lêer of URL';

  @override
  String get adminXmltvMoviePrefix => 'Fliekvoorvoegsel';

  @override
  String get adminXmltvMovieCategories => 'Fliekkategorieë';

  @override
  String get adminXmltvCategoriesHelp =>
      'Skei veelvuldige kategorieë met \'n vertikale streep.';

  @override
  String get adminXmltvKidsCategories => 'Kinderkategorieë';

  @override
  String get adminXmltvNewsCategories => 'Nuuskategorieë';

  @override
  String get adminXmltvSportsCategories => 'Sportkategorieë';

  @override
  String get adminSdUsername => 'Gebruikersnaam';

  @override
  String get adminSdPassword => 'Wagwoord';

  @override
  String get adminSdCountry => 'Land';

  @override
  String get adminSdCountrySelect => 'Kies \'n land';

  @override
  String get adminSdPostalCode => 'Poskode';

  @override
  String get adminEnableAllTuners => 'Aktiveer alle tuners';

  @override
  String adminTunerRemoveFailed(String error) {
    return 'Kon nie ontvanger verwyder nie: $error';
  }

  @override
  String adminProviderRemoveFailed(String error) {
    return 'Kon nie verskaffer verwyder nie: $error';
  }

  @override
  String get adminSeriesRecordingPath => 'Reeks opname pad';

  @override
  String get adminMovieRecordingPath => 'Opnamepad vir flieks';

  @override
  String get adminGuideDaysAuto => 'Outomaties';

  @override
  String get adminRecordingPostProcessor => 'Pad na naverwerkingstoepassing';

  @override
  String get adminRecordingPostProcessorArgs => 'Naverwerker-argumente';

  @override
  String get adminSaveRecordingNfo => 'Stoor NFO-metadata vir opnames';

  @override
  String get adminSaveRecordingImages => 'Stoor opnamebeelde';

  @override
  String get adminLiveTvSectionPaths => 'Opnamepaaie';

  @override
  String get adminLiveTvSectionPostProcessing => 'Naverwerking';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'Kon nie instellings stoor nie: $error';
  }

  @override
  String get adminLiveTvLoadFailed =>
      'Kon nie regstreekse TV-administrasie laai nie';

  @override
  String get adminTunerDevices => 'Tuner toestelle';

  @override
  String get adminNoTunerHosts => 'Geen ontvangergashere is opgestel nie';

  @override
  String get adminGuideProviders => 'Gidsverskaffers';

  @override
  String get adminGuideRefreshStarted => 'Verfrissing van gidsdata het begin';

  @override
  String get adminGuideRefreshUnavailable =>
      'Die taak om die gids te verfris is nie op hierdie bediener beskikbaar nie.';

  @override
  String get adminNoListingProviders => 'Geen lysverskaffers is opgestel nie';

  @override
  String get adminSettingsSaved => 'Instellings gestoor';

  @override
  String get adminBackupsNotAvailable =>
      'Rugsteun is nie beskikbaar op hierdie bedienerbou nie.';

  @override
  String get adminRestoreWarning1 =>
      'Herstel sal ALLE huidige bedienerdata vervang met die rugsteundata.';

  @override
  String get adminRestoreWarning2 =>
      'Huidige bedienerinstellings, gebruikers en biblioteekdata sal oorskryf word.';

  @override
  String get adminRestoreWarning3 => 'Die bediener sal na herstel herbegin.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'Herstel rugsteun $name nou?';
  }

  @override
  String get adminBackupsTitle => 'Rugsteun';

  @override
  String get adminUnknownDate => 'Onbekende datum';

  @override
  String get adminUnnamedBackup => 'Naamlose rugsteun';

  @override
  String get adminApply => 'Pas toe';

  @override
  String get adminLogsTitle => 'Bediener logs';

  @override
  String get adminLogsNewestFirst => 'Nuutste Eerste';

  @override
  String get adminLogsOldestFirst => 'Oudste Eerste';

  @override
  String get adminLogsJustNow => 'Netnou';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return '${minutes}m gelede';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return '${hours}h gelede';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return '${days}d gelede';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return 'Kon nie $fileName laai nie';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count pas by';
  }

  @override
  String get adminLogViewerNoMatches => 'Geen ooreenstemmende lyne nie';

  @override
  String get adminMetadataEditorTitle => 'Metadata-redigeerder';

  @override
  String get adminMetadataIdentify => 'Identifiseer';

  @override
  String get adminMetadataType => 'Tik';

  @override
  String get adminMetadataDetails => 'Besonderhede';

  @override
  String get adminMetadataExternalIds => 'Eksterne ID\'s';

  @override
  String get adminMetadataImages => 'Beelde';

  @override
  String get adminMetadataFieldTitle => 'Titel';

  @override
  String get adminMetadataFieldSortTitle => 'Sorteer titel';

  @override
  String get adminMetadataFieldOriginalTitle => 'Oorspronklike titel';

  @override
  String get adminMetadataFieldPremiereDate => 'Premièredatum (JJJJ-MM-DD)';

  @override
  String get adminMetadataFieldEndDate => 'Einddatum (JJJJ-MM-DD)';

  @override
  String get adminMetadataFieldProductionYear => 'Produksie jaar';

  @override
  String get adminMetadataFieldOfficialRating => 'Amptelike gradering';

  @override
  String get adminMetadataFieldCommunityRating => 'Gemeenskapsgradering';

  @override
  String get adminMetadataFieldCriticRating => 'Kritici gradering';

  @override
  String get adminMetadataFieldCustomRating => 'Custom rating';

  @override
  String get adminMetadataFieldTagline => 'Byskrif';

  @override
  String get adminMetadataFieldOverview => 'Oorsig';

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
  String get adminMetadataPersonKindAuthor => 'Skrywer';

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
  String get adminMetadataLockFieldName => 'Naam';

  @override
  String get adminMetadataLockFieldOverview => 'Oorsig';

  @override
  String get adminMetadataLockFieldGenres => 'Genres';

  @override
  String get adminMetadataLockFieldOfficialRating => 'Parental rating';

  @override
  String get adminMetadataLockFieldCast => 'Mense';

  @override
  String get adminMetadataLockFieldProductionLocations =>
      'Production locations';

  @override
  String get adminMetadataLockFieldBirthLocation => 'Birth location';

  @override
  String get adminMetadataLockFieldRuntime => 'Looptyd';

  @override
  String get adminMetadataLockFieldStudios => 'Ateljees';

  @override
  String get adminMetadataLockFieldTags => 'Merkers';

  @override
  String get adminMetadataGenres => 'Genres';

  @override
  String get adminMetadataTags => 'Merkers';

  @override
  String get adminMetadataStudios => 'Ateljees';

  @override
  String get adminMetadataPeople => 'Mense';

  @override
  String get adminMetadataAddGenre => 'Voeg genre by';

  @override
  String get adminMetadataAddTag => 'Voeg merker by';

  @override
  String get adminMetadataAddStudio => 'Voeg ateljee by';

  @override
  String get adminMetadataAddPerson => 'Voeg persoon by';

  @override
  String get adminMetadataEditPerson => 'Wysig persoon';

  @override
  String get adminMetadataRole => 'Rol';

  @override
  String get adminMetadataImagePrimary => 'Primêr';

  @override
  String get adminMetadataImageBackdrop => 'Agtergrond';

  @override
  String get adminMetadataImageLogo => 'Logo';

  @override
  String get adminMetadataImageBanner => 'Banier';

  @override
  String get adminMetadataImageThumb => 'Duim';

  @override
  String get adminMetadataProvider => 'Verskaffer';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return '$imageType beeld opgedateer';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return '$imageType prent opgelaai';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return '$imageType prent uitgevee';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'Kon nie prent aflaai nie: $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'Kon nie geselekteerde prent lees nie';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'Kon nie prent oplaai nie: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return 'Vee $imageType prent uit';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'Dit verwyder die huidige prent van die item.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'Kon nie prent uitvee nie: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return 'Kies $imageType prent';
  }

  @override
  String get adminMetadataUpload => 'Laai op';

  @override
  String get adminMetadataUpdate => 'Dateer op';

  @override
  String get adminMetadataRemoteImage => 'Afgeleë beeld';

  @override
  String get adminPluginsInstalled => 'Geïnstalleer';

  @override
  String get adminPluginsCatalog => 'Katalogus';

  @override
  String get adminPluginsActive => 'Aktief';

  @override
  String get adminPluginsRestart => 'Herbegin';

  @override
  String get adminPluginsRestartRequired => 'Restart required';

  @override
  String get adminPluginsNoSearchResults =>
      'Geen plugins pas by jou soektog nie';

  @override
  String get adminPluginsNoneInstalled => 'Geen plugins geïnstalleer nie';

  @override
  String get adminPluginsNoneActive => 'No active plugins';

  @override
  String get adminPluginsNoneRequireRestart =>
      'No plugins require a server restart';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'Opdatering beskikbaar: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'Opdatering beskikbaar';

  @override
  String get adminPluginsPendingRemoval => 'Hangende verwydering na herbegin';

  @override
  String get adminPluginsChangesPending => 'Veranderinge hangende herbegin';

  @override
  String get adminPluginsEnable => 'Aktiveer';

  @override
  String get adminPluginsDisable => 'Deaktiveer';

  @override
  String get adminPluginsInstallUpdate => 'Installeer opdatering';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'Installeer opdatering (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'Geen pakkette pas by jou soektog nie';

  @override
  String get adminPluginsCatalogEmpty => 'Geen pakkette beskikbaar nie';

  @override
  String adminPluginsInstalling(String name) {
    return '\"$name\" word geïnstalleer...';
  }

  @override
  String get adminPluginDetailExperimental => 'Eksperimentele integrasie';

  @override
  String get adminPluginDetailExperimentalContent =>
      'Inpropinstellingsintegrasie is steeds eksperimenteel. Sommige velde of uitlegte sal dalk nog nie korrek weergee nie.';

  @override
  String get adminPluginDetailToggle404 =>
      'Kon nie inprop verander nie. Die bediener kon nie hierdie inpropweergawe vind nie. Probeer plugins te verfris en probeer dan weer.';

  @override
  String get adminPluginDetailToggleDioError =>
      'Kon nie inprop verander nie. Gaan asseblief bedienerlogs na vir besonderhede.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return '$name Instellings';
  }

  @override
  String get adminPluginDetailDetails => 'Besonderhede';

  @override
  String get adminPluginDetailDeveloper => 'Ontwikkelaar';

  @override
  String get adminPluginDetailRepository => 'Bewaarplek';

  @override
  String get adminPluginDetailBundled => 'Gebondel';

  @override
  String get adminPluginDetailEnablePlugin => 'Aktiveer inprop';

  @override
  String get adminPluginDetailRestartRequired =>
      '\'n Bediener herbegin word vereis vir veranderinge om in werking te tree.';

  @override
  String get adminPluginDetailRemovalPending =>
      'Hierdie inprop sal verwyder word nadat die bediener herbegin het.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'Hierdie inprop het wanfunksioneer en sal dalk nie reg werk nie.';

  @override
  String get adminPluginDetailNotSupported =>
      'Hierdie inprop word nie deur die huidige bedienerweergawe ondersteun nie.';

  @override
  String get adminPluginDetailSuperseded =>
      'Hierdie inprop is vervang deur \'n nuwer weergawe.';

  @override
  String adminReposLoadFailed(String error) {
    return 'Kon nie bewaarplekke laai nie: $error';
  }

  @override
  String get adminReposRemoveTitle => 'Verwyder bewaarplek';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'Is jy seker jy wil \"$name\" verwyder?';
  }

  @override
  String get adminReposRemove => 'Verwyder';

  @override
  String adminReposSaveFailed(String error) {
    return 'Kon nie bewaarplekke stoor nie: $error';
  }

  @override
  String get adminReposEmpty => 'Geen bewaarplekke opgestel nie';

  @override
  String get adminReposEmptySubtitle =>
      'Voeg \'n bewaarplek by om deur beskikbare inproppe te blaai';

  @override
  String get adminReposUnnamed => '(onnaam)';

  @override
  String get adminReposEditTitle => 'Wysig bewaarplek';

  @override
  String get adminReposAddTitle => 'Voeg bewaarplek by';

  @override
  String get adminReposUrl => 'Bewaar-URL';

  @override
  String get adminReposNameHint => 'bv. Jellyfin Stabiel';

  @override
  String get adminPluginSettingsInvalidUrl => 'Ongeldige URL';

  @override
  String get adminGeneralSettingsTitle => 'Algemene instellings';

  @override
  String get adminGeneralMetadataLanguage => 'Voorkeur metadatataal';

  @override
  String get adminGeneralMetadataLanguageHint => 'bv. en, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'Voorkeur metadata-land';

  @override
  String get adminGeneralMetadataCountryHint => 'bv. VSA, DE, FR';

  @override
  String get adminGeneralLibraryScanConcurrency =>
      'Biblioteekskandering gelyktydig';

  @override
  String get adminGeneralImageEncodingLimit =>
      'Parallelle prentenkoderingslimiet';

  @override
  String get adminUnknownError => 'Onbekende fout';

  @override
  String get adminBrowse => 'Blaai deur';

  @override
  String get adminCloseBrowser => 'Maak blaaier toe';

  @override
  String get adminNetworkingTitle => 'Netwerk';

  @override
  String get adminNetworkingRestartWarning =>
      'Veranderinge aan netwerkinstellings kan dalk \'n bediener herbegin vereis.';

  @override
  String get adminNetworkingEnableHttps => 'Aktiveer HTTPS';

  @override
  String get adminNetworkingAddressHint => 'bv. 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'Bekende gevolmagtigdes';

  @override
  String get adminNetworkingProxyHint => 'bv. 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'Witlys';

  @override
  String get adminNetworkingBlacklist => 'Swartlys';

  @override
  String get adminNetworkingAddEntry => 'Voeg inskrywing by';

  @override
  String get adminBrandingTitle => 'Handelsmerk';

  @override
  String get adminBrandingLoginDisclaimer => 'Teken in vrywaring';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'HTML wat onder die aanmeldvorm vertoon word';

  @override
  String get adminBrandingCustomCss => 'Pasgemaakte CSS';

  @override
  String get adminBrandingCustomCssHint =>
      'Pasgemaakte CSS toegepas op die webkoppelvlak';

  @override
  String get adminBrandingEnableSplash => 'Aktiveer plonsskerm';

  @override
  String get adminBrandingSplashUpload => 'Laai beeld op';

  @override
  String get adminBrandingSplashUploaded => 'Plonsskerm opgedateer';

  @override
  String get adminBrandingSplashUploadFailed => 'Kon nie plonsskerm oplaai nie';

  @override
  String get adminBrandingSplashDeleted => 'Plonsskerm verwyder';

  @override
  String get adminBrandingNoSplash => 'Geen pasgemaakte plonsskerm';

  @override
  String get adminPlaybackHwAccel => 'Hardeware versnelling';

  @override
  String get adminPlaybackHwAccelLabel => 'Hardeware versnelling';

  @override
  String get adminPlaybackEnableHwEncoding => 'Aktiveer hardeware-kodering';

  @override
  String get adminPlaybackQsvDevice => 'QSV-toestel';

  @override
  String get adminPlaybackEnhancedNvdec =>
      'Aktiveer verbeterde NVDEC-dekodeerder';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'Verkies die stelsel se inheemse hardeware-dekodeerder';

  @override
  String get adminPlaybackColorDepth10Hevc => '10-bis HEVC-dekodering';

  @override
  String get adminPlaybackColorDepth10Vp9 => '10-bis VP9-dekodering';

  @override
  String get adminPlaybackColorDepth10HevcRext =>
      'HEVC RExt 8/10-bis-dekodering';

  @override
  String get adminPlaybackColorDepth12HevcRext => 'HEVC RExt 12-bis-dekodering';

  @override
  String get adminPlaybackHwEncodingSection => 'Hardeware-enkodering';

  @override
  String get adminPlaybackAllowHevcEncoding => 'Laat HEVC-enkodering toe';

  @override
  String get adminPlaybackAllowAv1Encoding => 'Laat AV1-enkodering toe';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Aktiveer Intel se laekrag-H.264-enkodeerder';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Aktiveer Intel se laekrag-HEVC-enkodeerder';

  @override
  String get adminPlaybackToneMapping => 'Toonkartering';

  @override
  String get adminPlaybackEnableTonemapping => 'Aktiveer toonkartering';

  @override
  String get adminPlaybackEnableVppTonemapping => 'Aktiveer VPP-toonkartering';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'Aktiveer VideoToolbox-toonkartering';

  @override
  String get adminPlaybackTonemappingAlgorithm => 'Toonkarteringsalgoritme';

  @override
  String get adminPlaybackTonemappingMode => 'Toonkarteringsmodus';

  @override
  String get adminPlaybackTonemappingRange => 'Toonkarteringsbereik';

  @override
  String get adminPlaybackTonemappingDesat => 'Toonkartering-ontversadiging';

  @override
  String get adminPlaybackTonemappingPeak => 'Toonkarteringspiek';

  @override
  String get adminPlaybackTonemappingParam => 'Toonkarteringsparameter';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'VPP-toonkartering se helderheid';

  @override
  String get adminPlaybackVppTonemappingContrast =>
      'VPP-toonkartering se kontras';

  @override
  String get adminPlaybackEncoderPreset => 'Enkodeerder-voorinstelling';

  @override
  String get adminPlaybackH264Crf => 'H.264-enkodering se CRF';

  @override
  String get adminPlaybackH265Crf => 'H.265 (HEVC)-enkodering se CRF';

  @override
  String get adminPlaybackDeinterlaceMethod => 'Ontvlegtingsmetode';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'Verdubbel die raamtempo tydens ontvlegting';

  @override
  String get adminPlaybackAudioSection => 'Oudio';

  @override
  String get adminPlaybackEnableAudioVbr => 'Aktiveer VBR-enkodering vir oudio';

  @override
  String get adminPlaybackDownmixBoost => 'Versterking vir oudio-afmenging';

  @override
  String get adminPlaybackDownmixAlgorithm => 'Algoritme vir stereo-afmenging';

  @override
  String get adminPlaybackMaxMuxingQueue => 'Maksimum grootte van muxing-tou';

  @override
  String get adminPlaybackAutoOption => 'Outo';

  @override
  String get adminPlaybackEncoding => 'Enkodering';

  @override
  String get adminPlaybackEncodingThreads => 'Enkodering drade';

  @override
  String get adminPlaybackFallbackFont => 'Aktiveer terugvalfont';

  @override
  String get adminPlaybackFallbackFontPath => 'Terugval font pad';

  @override
  String get adminPlaybackStreaming => 'Stroom';

  @override
  String get adminResumeVideo => 'Video';

  @override
  String get adminResumeAudiobooks => 'Oudioboeke';

  @override
  String get adminStreamingBitrateLimit =>
      'Afgeleë kliënt bitsnelheid limiet (Mbps)';

  @override
  String get adminStreamingBitrateLimitHint => 'Laat leeg of 0 vir onbeperk';

  @override
  String get adminTrickplayHwAccel => 'Aktiveer hardewareversnelling';

  @override
  String get adminTrickplayHwEncoding => 'Aktiveer hardeware-kodering';

  @override
  String get adminTrickplayKeyFrameOnly =>
      'Aktiveer slegs sleutelraam-onttrekking';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle =>
      'Vinniger maar laer akkuraatheid';

  @override
  String get adminTrickplayNonBlocking => 'Nie-Blokkering';

  @override
  String get adminTrickplayBlocking => 'Blokkering';

  @override
  String get adminTrickplayPriorityHigh => 'Hoog';

  @override
  String get adminTrickplayPriorityAboveNormal => 'Bo Normaal';

  @override
  String get adminTrickplayPriorityNormal => 'Normaal';

  @override
  String get adminTrickplayPriorityBelowNormal => 'Onder Normaal';

  @override
  String get adminTrickplayPriorityIdle => 'Ledig';

  @override
  String get adminTrickplayImageSettings => 'Beeldinstellings';

  @override
  String get adminTrickplayInterval => 'Interval (ms)';

  @override
  String get adminTrickplayIntervalSubtitle =>
      'Hoe gereeld om rame vas te vang';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'Komma-geskeide piekselwydtes (bv. 320)';

  @override
  String get adminTrickplayQuality => 'Kwaliteit';

  @override
  String get adminTrickplayQScale => 'Kwaliteit skaal';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'Laer waardes = beter kwaliteit, groter lêers';

  @override
  String get adminTrickplayJpegQuality => 'JPEG kwaliteit';

  @override
  String get adminTrickplayProcessing => 'Verwerking';

  @override
  String get adminTasksEmpty => 'Geen geskeduleerde take gevind nie';

  @override
  String get adminTasksNoFilterMatch =>
      'Geen take pas by die huidige filter nie';

  @override
  String get adminTaskCancelling => 'Kanselleer tans …';

  @override
  String get adminTaskRunning => 'Aan die gang...';

  @override
  String get adminTaskNeverRun => 'Moet nooit hardloop nie';

  @override
  String get adminTaskStop => 'Stop';

  @override
  String get adminRunningTasks => 'Lopende take';

  @override
  String get adminTaskRun => 'Hardloop';

  @override
  String get adminTaskDetailLastExecution => 'Laaste uitvoering';

  @override
  String get adminTaskDetailStarted => 'Het begin';

  @override
  String get adminTaskDetailEnded => 'Geëindig';

  @override
  String get adminTaskDetailDuration => 'Duur';

  @override
  String get adminTaskDetailErrorLabel => 'Fout:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'Daagliks by $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'Elke $day by $time';
  }

  @override
  String get adminTaskTriggerStartup => 'By die opstart van die toepassing';

  @override
  String get adminTaskTriggerTypeDaily => 'Daagliks';

  @override
  String get adminTaskTriggerTypeWeekly => 'Weekliks';

  @override
  String get adminTaskTriggerTypeInterval => 'Op \'n interval';

  @override
  String get adminTaskTriggerIntervalLabel => 'Interval';

  @override
  String get adminTaskTriggerEveryHour => 'Elke uur';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ure',
      one: '1 uur',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'Tyd';

  @override
  String get adminActivityJustNow => 'Netnou';

  @override
  String get adminActivityLastHour => 'Laaste uur';

  @override
  String get adminActivityToday => 'Vandag';

  @override
  String get adminActivityYesterday => 'Gister';

  @override
  String get adminActivityOlder => 'Ouer';

  @override
  String adminActivityDaysAgo(int days) {
    return '${days}d gelede';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return '${hours}h gelede';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return '${minutes}m gelede';
  }

  @override
  String get adminActivityNow => 'nou';

  @override
  String adminActivityMinutesShort(int minutes) {
    return '${minutes}m';
  }

  @override
  String adminActivityHoursShort(int hours) {
    return '${hours}u';
  }

  @override
  String adminActivityDaysShort(int days) {
    return '${days}d';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$day/$month';
  }

  @override
  String get adminTrickplayDescription =>
      'Stel trickplay-beeldgenerering op vir soekvoorskou-kleinkiekies.';

  @override
  String get adminNetworkingPublicHttpsPort => 'Openbare HTTPS-poort';

  @override
  String get adminNetworkingBaseUrl => 'Basis URL';

  @override
  String get adminNetworkingBaseUrlHint => 'bv. /jellyfin';

  @override
  String get adminNetworkingPublicHttpPort => 'Openbare HTTP-poort';

  @override
  String get adminNetworkingRequireHttps => 'Vereis HTTPS';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'Herlei alle afgeleë versoeke na HTTPS. Het geen effek as die bediener nie \'n geldige sertifikaat het nie.';

  @override
  String get adminNetworkingCertPassword => 'Sertifikaatwagwoord';

  @override
  String get adminNetworkingEnableIpv4 => 'Aktiveer IPv4';

  @override
  String get adminNetworkingEnableIpv6 => 'Aktiveer IPv6';

  @override
  String get adminNetworkingLocalSubnets => 'LAN-netwerke';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'Afgeleë IP-filter';

  @override
  String get adminPlaybackVaapiDevice => 'VA-API toestel';

  @override
  String get adminPlaybackAutomatic => '0 = outomaties';

  @override
  String get adminPlaybackTranscodeTempPath => 'Transkodering temp pad';

  @override
  String get adminPlaybackSegmentDeletion => 'Laat segmentuitvee toe';

  @override
  String get adminPlaybackSegmentKeep => 'Segment hou (sekondes)';

  @override
  String get adminPlaybackThrottleBuffering => 'Beperk buffering';

  @override
  String get adminPlaybackThrottleDelay => 'Beperkingsvertraging (sekondes)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'Laat intydse onttrekking van onderskrifte toe';

  @override
  String get adminResumeMinPct => 'Minimum hervat persentasie';

  @override
  String get adminResumeMinPctSubtitle =>
      'Inhoud moet verby hierdie persentasie gespeel word om vordering te bespaar';

  @override
  String get adminResumeMaxPct => 'Maksimum hervat persentasie';

  @override
  String get adminResumeMaxPctSubtitle =>
      'Inhoud word beskou as volledig gespeel na hierdie persentasie';

  @override
  String get adminResumeMinDuration => 'Minimum duur van hervat (sekondes)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'Items korter as dit kan nie hervat word nie';

  @override
  String get adminTrickplayScanBehavior => 'Skandeer gedrag';

  @override
  String get adminTrickplayProcessPriority => 'Proses prioriteit';

  @override
  String get adminTrickplayTileWidth => 'Teël breedte';

  @override
  String get adminTrickplayTileHeight => 'Teël hoogte';

  @override
  String get adminTrickplayProcessThreads => 'Verwerk drade';

  @override
  String get adminTrickplayWidthResolutions => 'Breedte resolusies';

  @override
  String get adminMetadataDefault => 'Verstek';

  @override
  String get adminMetadataContentTypeUpdated => 'Inhoudtipe opgedateer';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'Kon nie inhoudtipe opdateer nie: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold =>
      'Stadige reaksie drempel (ms)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'Aktiveer waarskuwings oor stadige response';

  @override
  String get adminGeneralQuickConnect => 'Aktiveer Quick Connect';

  @override
  String get adminGeneralSectionServer => 'Bediener';

  @override
  String get adminGeneralSectionMetadata => 'Metadata';

  @override
  String get adminGeneralSectionPaths => 'Paaie';

  @override
  String get adminGeneralSectionPerformance => 'Werkverrigting';

  @override
  String get adminGeneralCachePath => 'Kas pad';

  @override
  String get adminGeneralMetadataPath => 'Metadata pad';

  @override
  String get adminGeneralServerName => 'Bediener naam';

  @override
  String get adminGeneralDisplayLanguage => 'Voorkeurtaal vir vertoning';

  @override
  String get adminSettingsLoadFailed => 'Kon nie instellings laai nie';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'Kon nie kartering opdateer nie: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'Tydsbeperking: $duration';
  }

  @override
  String get folders => 'Dopsies';

  @override
  String get libraries => 'Biblioteke';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay gedeaktiveer';

  @override
  String get syncPlayDisabledMessage =>
      'Aktiveer SyncPlay in Instellings om gesinchroniseerde terugspeel te gebruik.';

  @override
  String get syncPlayServerUnsupportedTitle =>
      'Bediener word nie ondersteun nie';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'SyncPlay vereis \'n Jellyfin-bediener. Die huidige bediener ondersteun dit nie.';

  @override
  String get syncPlayGroupFallbackName => 'SyncPlay Groep';

  @override
  String get syncPlayGroupTooltip => 'SyncPlay-groep';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# deelnemers',
      one: '# deelnemer',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'Ignoreer wag';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'Moenie die groep omhoog hou terwyl hierdie toestel buffer nie';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'Gaan plaaslik voort sonder om te wag vir stadige lede';

  @override
  String get syncPlayRepeat => 'Herhaal';

  @override
  String get syncPlayRepeatSubtitle => 'Replay one item or the whole queue';

  @override
  String get syncPlayRepeatOne => 'Een';

  @override
  String get syncPlayShuffleSubtitle => 'Play the queue in order or shuffled';

  @override
  String get syncPlayShuffleModeShuffled => 'Geskommel';

  @override
  String get syncPlayShuffleModeSorted => 'Gesorteer';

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
  String get syncPlaySyncCurrentQueue => 'Sinkroniseer huidige afspeelwag';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'Vervang die groep tou met wat plaaslik speel';

  @override
  String get syncPlayLeaveGroup => 'Verlaat groep';

  @override
  String get syncPlayGroupQueue => 'Groep tou';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'Item $index';
  }

  @override
  String get syncPlayPlayNow => 'Speel nou';

  @override
  String get syncPlayCreateNewGroup => 'Skep \'n nuwe groep';

  @override
  String get syncPlayCreateGroupSubtitle =>
      'Watch together with everyone who joins';

  @override
  String get syncPlayGroupName => 'Groepnaam';

  @override
  String get syncPlayDefaultGroupName => 'My SyncPlay-groep';

  @override
  String get syncPlayCreateGroup => 'Skep groep';

  @override
  String get syncPlayAvailableGroups => 'Beskikbare groepe';

  @override
  String syncPlayAvailableGroupsCount(int count) {
    return 'Available groups · $count';
  }

  @override
  String get syncPlayNoGroupsAvailable => 'Geen groepe beskikbaar nie';

  @override
  String get syncPlayNoGroupsAvailableHint =>
      'Groups other people create on this server will show up here.';

  @override
  String get syncPlayJoinGroupQuestion => 'Sluit aan by SyncPlay-groep?';

  @override
  String get syncPlayJoinGroupWarning =>
      'Om by \'n SyncPlay-groep aan te sluit, kan dalk jou huidige terugspeelwaglys vervang. Gaan voort?';

  @override
  String get syncPlayJoinReplacesQueueNote =>
      'Joining a group may replace your current playback queue.';

  @override
  String get syncPlayJoin => 'Sluit aan';

  @override
  String get syncPlayStateIdle => 'Ledig';

  @override
  String get syncPlayStateWaiting => 'Wag';

  @override
  String get syncPlayStatePaused => 'Onderbreek';

  @override
  String get syncPlayStatePlaying => 'Speel';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName het by SyncPlay-groep aangesluit';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName links SyncPlay groep';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'SyncPlay-toegang geweier';

  @override
  String get syncPlayAccessDeniedMessage =>
      'Jy het nie toegang tot een of meer items in hierdie SyncPlay-groep nie. Vra die groepeienaar om biblioteektoestemmings te verifieer of om \'n ander tou te kies.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'Sinkroniseer tans terugspeel na $groupName';
  }

  @override
  String get voiceSearchUnavailable => 'Stemsoektog is nie beskikbaar nie.';

  @override
  String get dolbyVisionDirectPlayFailedTitle =>
      'Dolby Vision Direct Play het misluk';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'Direkte speel kon nie vir hierdie Dolby Vision-stroom begin nie. Probeer weer om bedienertranskodeer te gebruik?';

  @override
  String get retryWithTranscode => 'Probeer weer met transkodeer';

  @override
  String get dolbyVisionNotSupportedTitle =>
      'Dolby Vision word nie ondersteun nie';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'Hierdie toestel kan nie Dolby Vision-inhoud direk dekodeer nie. Gebruik HDR10-terugval of versoek bedienertranskodering.';

  @override
  String get rememberMyChoice => 'Onthou my keuse';

  @override
  String get playHdr10Fallback => 'Speel HDR10 terugval';

  @override
  String get requestTranscode => 'Versoek transkodeer';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# rye ontdek',
      one: '# ry ontdek',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Sien Alles';

  @override
  String get noItems => 'Geen items nie';

  @override
  String get switchUser => 'Verander gebruiker';

  @override
  String get remoteControl => 'Afstandbeheer';

  @override
  String get mediaBarLoading => 'Laai tans mediabalk …';

  @override
  String get mediaBarError => 'Mediabalk kon nie laai nie';

  @override
  String get offlineServerUnavailable =>
      'Gekoppel aan die internet, maar die huidige bediener is nie beskikbaar nie.';

  @override
  String get offlineNoInternet =>
      'Jy is vanlyn. Slegs afgelaaide inhoud is beskikbaar.';

  @override
  String get offlineFileNotAvailable => 'Lêer nie beskikbaar nie';

  @override
  String get offlineSwitchServer => 'Skakel bediener';

  @override
  String get offlineSavedMedia => 'Gestoorde media';

  @override
  String get offlineBannerTitle => 'Jy is aflyn';

  @override
  String get offlineBannerSubtitle => 'Wys jou aflaaie';

  @override
  String get serverUnreachableBannerTitle => 'Kan nie jou bediener bereik nie';

  @override
  String get serverUnreachableBannerSubtitle =>
      'Speel uit jou aflaaie totdat dit terug is';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'Afstandweergawe';

  @override
  String castControlFailed(String error) {
    return 'Uitsaaibeheer het misluk: $error';
  }

  @override
  String castKindControls(String kind) {
    return '$kind Kontroles';
  }

  @override
  String get castDeviceVolume => 'Toestelvolume';

  @override
  String get castVolumeUnavailable => 'Onbeskikbaar';

  @override
  String castStopKind(String kind) {
    return 'Stop $kind';
  }

  @override
  String get audioLabel => 'Oudio';

  @override
  String get subtitlesLabel => 'Onderskrifte';

  @override
  String get pinConfirmTitle => 'Bevestig PIN';

  @override
  String get pinSetTitle => 'Stel PIN';

  @override
  String get pinEnterTitle => 'Voer PIN in';

  @override
  String get pinReenterToConfirm => 'Voer jou PIN weer in om te bevestig';

  @override
  String pinEnterNDigit(int length) {
    return 'Voer \'n $length-syfer-PIN in';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'Voer jou $length-syfer-PIN in';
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
  String get pinIncorrect => 'Verkeerde PIN';

  @override
  String pinTryAgainIn(String wait) {
    return 'Too many attempts. Try again in $wait.';
  }

  @override
  String get pinMismatch => 'PIN\'s stem nie ooreen nie';

  @override
  String get pinForgot => 'PIN vergeet?';

  @override
  String get pinClear => 'Vee uit';

  @override
  String get pinBackspace => 'Terugvee';

  @override
  String get quickConnectAuthorized => 'Quick Connect-versoek gemagtig.';

  @override
  String get quickConnectInvalidOrExpired =>
      'Quick Connect-kode is ongeldig of het verval.';

  @override
  String get quickConnectNotSupported =>
      'Quick Connect word nie op hierdie bediener ondersteun nie.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Kon nie Quick Connect-kode magtig nie.';

  @override
  String get quickConnectDisabled =>
      'Quick Connect is op hierdie bediener gedeaktiveer.';

  @override
  String get quickConnectForbidden =>
      'Jou rekening kan nie hierdie Quick Connect-versoek magtig nie.';

  @override
  String get quickConnectNotFound =>
      'Quick Connect-kode is nie gevind nie. Probeer \'n nuwe kode.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Quick Connect het misluk: $message';
  }

  @override
  String get quickConnectEnterCode => 'Voer kode in';

  @override
  String get quickConnectAuthorize => 'Magtig';

  @override
  String remoteCommandFailed(String error) {
    return 'Opdrag misluk: $error';
  }

  @override
  String get remoteControlTitle => 'Afstandbeheer';

  @override
  String get remoteFailedToLoadSessions => 'Kon nie sessies laai nie';

  @override
  String get remoteNoSessions => 'Geen beheerbare sessies nie';

  @override
  String get remoteStartPlayback => 'Begin afspeel op \'n ander toestel';

  @override
  String get unknownUser => 'Onbekend';

  @override
  String get unknownItem => 'Onbekend';

  @override
  String get remoteNothingPlaying => 'Niks speel op hierdie sessie nie';

  @override
  String get castingStarted => 'Uitsaai het op geselekteerde toestel begin';

  @override
  String castingFailed(String error) {
    return 'Kon nie begin uitsaai nie: $error';
  }

  @override
  String get noRemoteDevices => 'Geen afgeleë afspeeltoestelle beskikbaar nie.';

  @override
  String get noRemoteDevicesIos =>
      'Geen afgeleë afspeeltoestelle beskikbaar nie.\n\nOp iOS kan AirPlay-teikens dalk nie in die simulator beskikbaar wees nie.';

  @override
  String get trackActionPlayNext => 'Speel Volgende';

  @override
  String get trackActionViewDetails => 'Bekyk besonderhede';

  @override
  String get trackActionAddToQueue => 'Voeg by waglys';

  @override
  String get trackActionAddToPlaylist => 'Voeg by snitlys';

  @override
  String get trackActionCancelDownload => 'Kanselleer aflaai';

  @override
  String get trackActionDeleteFromPlaylist => 'Vee uit snitlys';

  @override
  String get trackActionMoveUp => 'Beweeg op';

  @override
  String get trackActionMoveDown => 'Beweeg af';

  @override
  String get trackActionRemoveFromFavorites => 'Verwyder uit gunstelinge';

  @override
  String get trackActionAddToFavorites => 'Voeg by gunstelinge';

  @override
  String get trackActionGoToAlbum => 'Gaan na Album';

  @override
  String get trackActionGoToArtist => 'Gaan na Kunstenaar';

  @override
  String trackActionDownloading(String name) {
    return 'Laai tans $name af...';
  }

  @override
  String get trackActionDeletedFile => 'Het afgelaaide lêer uitgevee';

  @override
  String get trackActionDeleteFileFailed =>
      'Kon nie afgelaaide lêer uitvee nie';

  @override
  String get shuffleBy => 'Skommel deur';

  @override
  String get shuffleLibrary => 'Biblioteek';

  @override
  String get shuffleGenre => 'Genre';

  @override
  String get posterDisplayTitle => 'Vertoon';

  @override
  String get posterImageType => 'Tipe beeld';

  @override
  String get imageTypePoster => 'Plakkaat';

  @override
  String get imageTypeThumbnail => 'Kleinkiekie';

  @override
  String get imageTypeBanner => 'Banier';

  @override
  String get playlistAddFailed => 'Kon nie by snitlys voeg nie';

  @override
  String get playlistCreateFailed => 'Kon nie snitlys skep nie';

  @override
  String get playlistNew => 'Nuwe snitlys';

  @override
  String get playlistCreate => 'Skep';

  @override
  String get playlistCreateNew => 'Skep nuwe snitlys';

  @override
  String get playlistNoneFound => 'Geen snitlyste gevind nie';

  @override
  String get addToPlaylist => 'Voeg by snitlys';

  @override
  String get removeFromPlaylist => 'Remove from Playlist';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return 'Remove $item from $playlist?';
  }

  @override
  String get removeFromPlaylistFailed => 'Failed to remove from playlist';

  @override
  String get lyricsNotAvailable => 'Geen lirieke beskikbaar nie';

  @override
  String get upNext => 'Volgende';

  @override
  String get playNext => 'Speel Volgende';

  @override
  String get stillWatchingContent => 'Afspeel is onderbreek. Kyk jy nog?';

  @override
  String get stillWatchingStop => 'Stop';

  @override
  String get stillWatchingContinue => 'Gaan voort';

  @override
  String skipSegment(String segment) {
    return 'Slaan $segment oor';
  }

  @override
  String get liveTv => 'Regstreekse TV';

  @override
  String get continueWatchingAndNextUp => 'Hou aan kyk en volgende';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'Laai tans af $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return 'Laai tans af $fileName';
  }

  @override
  String get nextEpisode => 'Volgende episode';

  @override
  String get moreFromThisSeason => 'Meer van hierdie seisoen';

  @override
  String get playerTooltipPlaybackSpeed => 'Speelspoed';

  @override
  String get playerTooltipCastControls => 'Cast kontroles';

  @override
  String get playerTooltipPlaybackQuality => 'Bitsnelheid';

  @override
  String get playerTooltipEnterFullscreen => 'Voer volskerm in';

  @override
  String get playerTooltipExitFullscreen => 'Verlaat volskerm';

  @override
  String get playerTooltipFloatOnTop => 'Vryf bo-op';

  @override
  String get playerTooltipExitFloatOnTop => 'Deaktiveer vlotter bo-op';

  @override
  String get playerTooltipPictureInPicture => 'Picture-in-picture';

  @override
  String get playerTooltipExitPictureInPicture => 'Exit picture-in-picture';

  @override
  String get playerPlayingInPictureInPicture => 'Playing in picture-in-picture';

  @override
  String get playerTooltipLockLandscape => 'Sluit landskap';

  @override
  String get playerTooltipUnlockOrientation => 'Laat rotasie toe';

  @override
  String get playerTooltipPrevious => 'Vorige';

  @override
  String get playerTooltipSeekBack => 'Soek terug';

  @override
  String get playerTooltipSeekForward => 'Soek vorentoe';

  @override
  String get playerTooltipMinimize => 'Minimize player';

  @override
  String get miniPlayerOpenPlayer => 'Open player';

  @override
  String get contextMenuMarkWatched => 'Merk as gekyk';

  @override
  String get contextMenuMarkUnwatched => 'Merk as ongekyk';

  @override
  String get contextMenuAddToFavorites => 'Voeg by gunstelinge';

  @override
  String get contextMenuRemoveFromFavorites => 'Verwyder uit gunstelinge';

  @override
  String get contextMenuGoToSeason => 'Go to Season';

  @override
  String get contextMenuGoToSeries => 'Gaan na Reeks';

  @override
  String get contextMenuHideFromContinueWatching => 'Versteek uit Hou aan kyk';

  @override
  String get contextMenuHideFromNextUp => 'Versteek uit Volgende';

  @override
  String get contextMenuAddToCollection => 'Voeg by versameling';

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
      'Toegang tot die bedieneradministrasiepaneel';

  @override
  String get settingsDynamicContent => 'Dinamiese inhoud';

  @override
  String get settingsDynamicContentSubtitle =>
      'Mediabalk en visuele oorlegsels';

  @override
  String get settingsAboutSubtitle =>
      'Programweergawe, regsinligting en krediete';

  @override
  String get settingsSortServersBy => 'Sorteer bedieners volgens';

  @override
  String get settingsLastUsed => 'Laas gebruik';

  @override
  String get settingsAlphabetical => 'Alfabeties';

  @override
  String get settingsAllowSelfSignedCerts =>
      'Laat selfondertekende sertifikate toe';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'Vertrou bedieners wat selfondertekende of privaat-CA TLS-sertifikate gebruik. Aktiveer dit slegs vir bedieners wat jy self beheer. Dit skakel sertifikaatvalidering vir alle verbindings af.';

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
  String get settingsHomePage => 'Tuisblad';

  @override
  String get settingsTwentyFourHourClock => '24-uur klok';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Gebruik 24-uur tydformatering waar ook al die horlosie gewys word';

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
      'Wys die skuifknoppie in die navigasiebalk';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'Wys die genres-knoppie in die navigasiebalk';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'Wys die gunstelinge-knoppie in die navigasiebalk';

  @override
  String get settingsShowLiveTvButtonInNavigation =>
      'Show the Live TV button in the navigation bar when the server has a Live TV library';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'Wys die biblioteke-knoppie in die navigasiebalk';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'Wys die Seerr-knoppie in die navigasiebalk';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'Wys altyd teksetikette in die boonste navigasiebalk';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'Wissel tuisbladsigbaarheid per biblioteek. Herbegin Moonfin vir veranderinge om in werking te tree.';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'Mediabalk en plaaslike voorskoue';

  @override
  String get settingsVisualOverlays => 'Visuele oorlegsels';

  @override
  String get settingsSeasonalSurprise => 'Seisoenale verrassing';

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
  String get emulatorCoreDownloading => 'Laai tans af';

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
  String get settingsHigh => 'Hoog';

  @override
  String get settingsLow => 'Laag';

  @override
  String get settingsCustomPath => 'Pasgemaakte pad';

  @override
  String get settingsEnterDownloadFolderPath => 'Voer aflaai-vouerpad in';

  @override
  String get settingsConcurrentDownloads => 'Gelyktydige aflaaie';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'Maksimum aantal items om gelyktydig af te laai.';

  @override
  String get settingsAppInfo => 'APP INLIGTING';

  @override
  String get settingsReportAnIssue => 'Rapporteer \'n probleem';

  @override
  String get settingsReportAnIssueSubtitle =>
      'Maak die probleemspoorder op GitHub oop';

  @override
  String get settingsJoinDiscord => 'Sluit aan by Discord';

  @override
  String get settingsJoinDiscordSubtitle => 'Gesels met die gemeenskap';

  @override
  String get settingsJoinTheDiscord => 'Sluit aan by die Discord';

  @override
  String get settingsSupportMoonfin => 'Ondersteun Moonfin';

  @override
  String get settingsSupportMoonfinSubtitle =>
      'Skenk \'n koffie aan die ontwikkelaar';

  @override
  String get settingsLegal => 'WETLIK';

  @override
  String get settingsLicenses => 'Lisensies';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'Oopbron lisensie kennisgewings';

  @override
  String get settingsPrivacyPolicy => 'Privaatheidsbeleid';

  @override
  String get settingsPrivacyPolicySubtitle => 'Hoe Moonfin jou data hanteer';

  @override
  String get settingsCheckForUpdates => 'Kyk vir opdaterings';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'Kyk vir die nuutste Moonfin-vrystelling';

  @override
  String get settingsBoth => 'Albei';

  @override
  String get settingsShuffleContentTypeFilter => 'Skommel inhoudtipe filter';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'Oudiosnitte, verwerking en deurlaatopsies';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'Outomatiese afspeel en volgordebepaling';

  @override
  String get settingsSyncplaySubtitle =>
      'Sinchronisasie logika vir groepsessies';

  @override
  String get settingsSkipIntrosAndOutros => 'Slaan Intro\'s en Outros oor?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return '$segment Segments';
  }

  @override
  String get settingsMediaSegmentCountdown => 'Aftelling vir mediasegmente';

  @override
  String get settingsProgressBar => 'Vorderingsbalk';

  @override
  String get settingsTimer => 'Tydteller';

  @override
  String get settingsNone => 'Geen';

  @override
  String get settingsSkipButtonAutoHide => 'Auto Hide Skip Button';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Automatically dismiss the skip intro and outro button after a few seconds.';

  @override
  String get settingsPromptUser => 'Vinnige gebruiker';

  @override
  String get settingsSkip => 'Slaan oor';

  @override
  String get settingsDoNothing => 'Doen niks';

  @override
  String get settingsMaxBitrateDescription =>
      'Beperk die stroom-bitsnelheid. Inhoud bo hierdie drempel sal getranskodeer word om te pas.';

  @override
  String get settingsMaxResolutionDescription =>
      'Beperk die maksimum resolusie wat die speler sal versoek. Hoër resolusie inhoud sal af getranskodeer word.';

  @override
  String get settingsPlayerZoomDescription =>
      'Hoe video geskaal moet word om by die skerm te pas.';

  @override
  String get settingsPlaybackEngineAndroidTv => 'Afspeel-enjin (Android TV)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Kies die verstekterugspeelenjin op Android TV-toestelle. Veranderinge geld vir die volgende terugspeelsessie.';

  @override
  String get settingsPlaybackEngineMedia3Recommended => 'Media3 (aanbeveel)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (nalatenskap)';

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
  String get settingsDolbyVisionFallback => 'Dolby Vision Terugval';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Gedrag vir Dolby Vision-titels op toestelle sonder Dolby Vision-dekodering.';

  @override
  String get settingsAskEachTime => 'Vra elke keer';

  @override
  String get settingsPreferHdr10Fallback => 'Verkies HDR10-terugval';

  @override
  String get settingsPreferServerTranscode => 'Verkies bediener transkodeer';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision Profiel 7 Direkte speel';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Beheer of Dolby Vision-profiel 7-verbeteringslaagstrome speel moet rig.';

  @override
  String get settingsAutoAftkrtEnabled => 'Outo';

  @override
  String get settingsEnabledOnThisDevice => 'Geaktiveer';

  @override
  String get settingsDisabledPreferTranscode => 'Af';

  @override
  String get settingsResumeRewindDescription =>
      'Hoeveel sekondes moet teruggedraai word wanneer terugspeel (vanaf Hou aan kyk of \'n media-itembladsy af) hervat word?';

  @override
  String get settingsUnpauseRewindDescription =>
      'Hoeveel sekondes moet teruggedraai word wanneer die afspeel hervat word nadat die pouse-knoppie gedruk is?';

  @override
  String get settingsSkipBackLengthDescription =>
      'Hoeveel sekondes om terug te spring nadat jy die terugspoelknoppie gedruk het.';

  @override
  String get settingsOneSecond => '1 sekonde';

  @override
  String get settingsThreeSeconds => '3 sekondes';

  @override
  String get settingsFortyFiveSeconds => '45 sekondes';

  @override
  String get settingsSixtySeconds => '60 sekondes';

  @override
  String get settingsSkipForwardLengthDescription =>
      'Hoeveel sekondes om vorentoe te spring nadat jy die vinnig vorentoe-knoppie gedruk het.';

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
      'Bitstroom AC3 na eksterne dekodeerder';

  @override
  String get settingsCinemaMode => 'Bioskoopmodus';

  @override
  String get settingsCinemaModeSubtitle =>
      'Speel lokprente/prerolls voor \'n hoofkenmerk';

  @override
  String get settingsCinemaModeEpisodes => 'Cinema Mode for episodes';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Also play prerolls before TV episodes';

  @override
  String get settingsNextUpDisplayDescription =>
      'Uitgebreid wys \'n volledige kaart met episodekunswerk en beskrywing. Minimaal toon \'n kompakte aftelling-oorleg. Gedeaktiveer versteek die boodskap heeltemal.';

  @override
  String get settingsShort => 'Kort';

  @override
  String get settingsLong => 'Lank';

  @override
  String get settingsVeryLong => 'Baie lank';

  @override
  String get settingsVideoStartDelay => 'Video begin vertraging';

  @override
  String settingsMillisecondsValue(int value) {
    return '$value ms';
  }

  @override
  String get settingsLiveTvDirect => 'Regstreekse TV';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'Aktiveer direkte speel vir regstreekse TV';

  @override
  String get settingsOpenGroups => 'Maak Groepe oop';

  @override
  String get settingsOpenGroupsSubtitle =>
      'Skep, sluit aan of bestuur SyncPlay-groepe';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay geaktiveer';

  @override
  String get settingsSyncplayEnabledSubtitle => 'Aktiveer groepkykkenmerke';

  @override
  String get settingsSyncplayButton => 'SyncPlay-knoppie';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'Wys die SyncPlay-knoppie op die navigasiebalk';

  @override
  String get settingsSyncplayAdvancedCorrection => 'Gevorderde regstelling';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'Aktiveer fynkorrelige sinkroniseringslogika';

  @override
  String get settingsSyncplaySyncCorrection => 'Sinkronisering regstelling';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'Pas afspeel outomaties aan om gesinchroniseer te bly';

  @override
  String get settingsSyncplaySpeedToSync => 'Spoed om te sinkroniseer';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'Gebruik terugspeelspoedaanpassing om te sinkroniseer';

  @override
  String get settingsSyncplaySkipToSync => 'Slaan oor na sinkronisering';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'Gebruik soek om te sinkroniseer';

  @override
  String get settingsSyncplayMinimumSpeedDelay => 'Minimum spoed vertraging';

  @override
  String get settingsSyncplayMaximumSpeedDelay => 'Maksimum spoed vertraging';

  @override
  String get settingsSyncplaySpeedDuration => 'Spoed Duur';

  @override
  String get settingsSyncplayMinimumSkipDelay => 'Minimum oorslaan vertraging';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay Ekstra offset';

  @override
  String get onNow => 'Aan Nou';

  @override
  String get collections => 'Versamelings';

  @override
  String get lastPlayed => 'Laas gespeel';

  @override
  String libraryNameWithServer(String libraryName, String serverName) {
    return '$libraryName ($serverName)';
  }

  @override
  String latestLibraryName(String libraryName) {
    return 'Nuutste $libraryName';
  }

  @override
  String recentlyReleasedLibraryName(String libraryName) {
    return 'Onlangs vrygestelde $libraryName';
  }

  @override
  String get autoplayNextEpisode => 'Outospeel volgende episode';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'Speel die volgende episode outomaties wanneer beskikbaar.';

  @override
  String get skipSilenceTitle => 'Slaan stilte oor';

  @override
  String get skipSilenceSubtitle =>
      'Slaan stil oudio-segmente outomaties oor wanneer dit deur die stroom ondersteun word.';

  @override
  String get allowExternalAudioEffectsTitle =>
      'Laat eksterne oudio-effekte toe';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'Laat gelykmaker- en effekteprogramme (bv. Wavelet) toe om aan Media3 terugspeelsessies te heg.';

  @override
  String get disableTunnelingTitle => 'Deaktiveer tonnel';

  @override
  String get disableTunnelingSubtitle =>
      'Forseer nie-getonnelde afspeel. Nuttig op toestelle met klank-/videodiskontinuïteite.';

  @override
  String get enableTunnelingTitle => 'Aktiveer tonneling';

  @override
  String get enableTunnelingSubtitle =>
      'Gevorderd. Stuur oudio en video deur \'n gekoppelde hardewarepad. Standaard af, want dit veroorsaak oudio-/videowegvalle op sommige toestelle.';

  @override
  String get mapDolbyVisionP7Title => 'Kaart Dolby Vision profiel 7 aan HEVC';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'Speel Dolby Vision profiel 7-strome as HDR10-versoenbare HEVC op nie-DV-toestelle.';

  @override
  String get stripDolbyVisionHdr10PlusTitle =>
      'Play Dolby Vision with HDR10+ as HDR10+';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'Drop the Dolby Vision layer from videos that also have HDR10+. Turn this on if those videos play with sound but a black screen.';

  @override
  String get subtitlesUseEmbeddedStyles => 'Gebruik ingebedde onderskrifstyle';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'Pas kleure, lettertipes en posisionering toe wat in die ondertitelsnit ingebed is. Deaktiveer om eerder jou onderskrifstylvoorkeure te gebruik.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'Gebruik ingeboude onderskriflettertipes';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'Pas lettergrootte-wenke toe wat in die onderskrifsnit ingebed is. Deaktiveer om die ondertitelgrootte van jou stylvoorkeure te gebruik.';

  @override
  String get showMediaDetailsOnLibraryPage => 'Wys mediabesonderhede';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'Wys besonderhede van die gekose item boaan biblioteekbladsye.';

  @override
  String get libraryCardTitles => 'Titles Under Posters';

  @override
  String get libraryCardTitlesDescription =>
      'Show each item\'s title and details below its artwork in library grids.';

  @override
  String get useDetailedSubHeadings => 'Gebruik gedetailleerde subopskrifte';

  @override
  String get useDetailedSubHeadingsDescription =>
      'Wys gedetailleerde of minimale subry op Biblioteekbladsye.';

  @override
  String get savedThemesDeleteDialogTitle => 'Vee gestoorde tema uit?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'Verwyder \"$themeName\" uit hierdie toestelkas?';
  }

  @override
  String get themeStore => 'Temawinkel';

  @override
  String get themeStoreSubtitle => 'Blaai deur en stoor gemeenskapstemas';

  @override
  String get themeStoreDescription =>
      'Stoor \'n tema om dit soos jou ander gestoorde temas te gebruik.';

  @override
  String get themeStoreEmpty => 'Geen temas is tans beskikbaar nie.';

  @override
  String get themeStoreLoadFailed =>
      'Kon nie die Temawinkel laai nie. Gaan jou verbinding na en probeer weer.';

  @override
  String get themeStoreSave => 'Stoor';

  @override
  String get themeStoreSaveAndApply => 'Stoor en pas toe';

  @override
  String get themeStoreSaved => 'Gestoor';

  @override
  String get themeStoreInvalidMessage =>
      'Hierdie tema kon nie gelaai word nie.';

  @override
  String get themeStoreNetworkErrorMessage =>
      'Couldn\'t download this theme. Check your connection and try again.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return '\"$themeName\" gestoor.';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return 'Het \"$themeName\" van hierdie toestel uitgevee.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return 'Kon nie \"$themeName\" uitvee nie.';
  }

  @override
  String get savedThemesTitle => 'Gestoorde temas';

  @override
  String get savedThemesEmpty =>
      'Geen gestoorde temas is vir hierdie bediener gevind nie.';

  @override
  String get savedThemesListDescription =>
      'Themes from your server and the ones you saved from the Theme Store. Only Theme Store themes can be deleted here.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • Tans aktief';
  }

  @override
  String get savedThemesDeleteTooltip => 'Vee gestoorde tema uit';

  @override
  String get savedThemesManageSubtitle =>
      'Bestuur afgelaaide inprop-temas op hierdie toestel';

  @override
  String get themePreview => 'Preview';

  @override
  String get themePreviewKeep => 'Hou';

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
  String get themeEditor => 'Tema Editor';

  @override
  String get themeEditorSubtitle =>
      'Maak die Moonfin Theme Editor in jou blaaier oop';

  @override
  String get homeScreen => 'Tuisskerm';

  @override
  String get bottomBar => 'Onderste balk';

  @override
  String get homeRowsStyleClassic => 'Klassiek';

  @override
  String get homeRowsStyleModern => 'Moderne';

  @override
  String get homeRowsStyleCarousel => 'Carousel';

  @override
  String get homeRowsSection => 'Tuis Rye';

  @override
  String get rowsType => 'Tipe rye';

  @override
  String get rowsTypeDescription =>
      'Klassiek hou per-ry beeldtipe en inligting-oorleg. Moderne gebruik portret-na-agtergrond-rye.';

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
  String get homeRowOptions => 'Opsies';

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
  String get displayFavoritesRows => 'Wys gunstelinge-rye';

  @override
  String get displayFavoritesRowsSubtitle =>
      'Wys gunstelingflieks, -reekse en ander gunstelingrye in Tuisafdelings.';

  @override
  String get favoritesRowSorting => 'Gunstelinge ry sortering';

  @override
  String get favoritesRowSortingDescription =>
      'Sorteer gunstelinge-rye volgens bygevoegde datum, vrystellingdatum, alfabeties, en meer.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Sort Favorites rows in ascending or descending order.';

  @override
  String get displayCollectionsRows => 'Wys versamelingsrye';

  @override
  String get displayCollectionsRowsSubtitle =>
      'Wys versamelingsrye in tuisafdelings.';

  @override
  String get collectionsRowSorting => 'Versamelings ry sortering';

  @override
  String get collectionsRowSortingDescription =>
      'Sorteer versamelingsrye volgens bygevoegde datum, vrystellingdatum, alfabeties, en meer.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Sort Collections rows in ascending or descending order.';

  @override
  String get collectionsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayGenresRows => 'Wys Genres Rye';

  @override
  String get displayGenresRowsSubtitle => 'Wys Genres-rye in Tuisafdelings.';

  @override
  String get genresRowSorting => 'Genres Ry Sorteer';

  @override
  String get genresRowSortingDescription =>
      'Sorteer Genres-rye volgens bygevoegde datum, vrystellingsdatum, alfabeties, en meer.';

  @override
  String get genresRowSortOrderDescription =>
      'Sort Genres rows in ascending or descending order.';

  @override
  String get genresRowItems => 'Genres ry-items';

  @override
  String get genresRowItemsDescription =>
      'Wys flieks, reekse of albei in genres-rye.';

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
  String get sinceYouWatchedSourceOnline => 'TMDb-ooreenkoms';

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
  String get selectAllStudios => 'Kies Alles';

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
  String get displayPlaylistsRows => 'Wys snitlysrye';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'Wys snitlysrye in Tuis-afdelings.';

  @override
  String get playlistsRowSorting => 'Sortering van snitlysrye';

  @override
  String get playlistsRowSortingDescription =>
      'Sorteer snitlysrye volgens datum bygevoeg, vrystellingsdatum, alfabeties en meer.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Sort Playlist rows in ascending or descending order.';

  @override
  String get playlistsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayAudioRows => 'Wys oudiorye';

  @override
  String get displayAudioRowsSubtitle => 'Wys oudiorye in Tuis-afdelings.';

  @override
  String get audioRowsSorting => 'Sortering van oudiorye';

  @override
  String get audioRowsSortingDescription =>
      'Sorteer oudiorye volgens datum bygevoeg, vrystellingsdatum, alfabeties en meer.';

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
  String get externalRowSortName => 'Naam';

  @override
  String get externalRowSortReleaseDate => 'Vrystellingsdatum';

  @override
  String get externalRowSortRating => 'Rating';

  @override
  String get externalRowSortPopularity => 'Popularity';

  @override
  String get externalRowSortShuffle => 'Skommel';

  @override
  String get audioPlaylists => 'Oudio-snitlyste';

  @override
  String get appearance => 'Voorkoms';

  @override
  String get layout => 'Uitleg';

  @override
  String get theme => 'Tema';

  @override
  String get keyboard => 'Sleutelbord';

  @override
  String get navButtons => 'Knoppies';

  @override
  String get rendering => 'Weergee';

  @override
  String get mpvConfiguration => 'MPV-konfigurasie';

  @override
  String get cardSize => 'Kaart grootte';

  @override
  String get externalPlayerApp => 'Eksterne speler-app';

  @override
  String get externalPlayerAppDescription =>
      'Stel \'n eksterne speler om die lang-druk-speel-opsie te aktiveer';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'Wys programkieser wanneer afspeel begin.';

  @override
  String get loadingInstalledPlayers => 'Laai tans geïnstalleerde spelers...';

  @override
  String get connection => 'Verbinding';

  @override
  String get locallyDecodedCodecs => 'Locally Decoded Codecs';

  @override
  String get transcodeTargetCodecs => 'Transcode Target Codecs';

  @override
  String get passthrough => 'Deurloop';

  @override
  String get supportedOnThisDevice => 'Ondersteun op hierdie toestel';

  @override
  String get notSupportedOnThisDevice =>
      'Word nie op hierdie toestel ondersteun nie';

  @override
  String get mediaPlayerBehavior => 'Mediaspeler-gedrag';

  @override
  String get playbackEnhancements => 'Terugspeelverbeterings';

  @override
  String get alwaysOn => 'Altyd aan.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'Vervang Skip Outro met Next Up Display';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'Wys die Next Up-oorleg in plaas van die Skip Outro-knoppie.';

  @override
  String get playerRouting => 'Spelerroetering';

  @override
  String get preferSoftwareDecoders => 'Verkies sagteware-dekodeerders';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'Gebruik FFmpeg (klank) en libgav1 (AV1) voor hardeware-dekodeerders. Deaktiveer as HDMI-oudio-deurlaat breek.';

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
  String get useExternalPlayer => 'Gebruik eksterne speler';

  @override
  String get useExternalPlayerSubtitle =>
      'Maak videoterugspeel oop in jou geselekteerde eksterne toepassing op Android TV.';

  @override
  String get externalPlayerLiveTvOnly => 'Live TV Only';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'Use the external player for Live TV and keep everything else in the built-in player.';

  @override
  String get automaticQueuing => 'Outomatiese toustaan';

  @override
  String get preferSdhSubtitles => 'Verkies SDH-onderskrifte';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Prioritiseer SDH/CC-onderskrifsnitte wanneer u outomaties kies.';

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
  String get webDiagnostics => 'Web diagnostiek';

  @override
  String get webDiagnosticsTitle => 'Moonfin Webdiagnostiek';

  @override
  String get webDiagnosticsIntro =>
      'Gebruik hierdie bladsy om blaaierverbindingskwessies (CORS, gemengde inhoud en ontdekkinginstellings) te diagnoseer.';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'Bespeur gemengde inhoud mislukking';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'Bespeur CORS/Voorvlug-mislukking';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Moonfin het \'n HTTPS-bladsy bespeur wat probeer om \'n HTTP-bediener-URL te bel. Blaaiers blokkeer hierdie versoek voordat dit jou bediener bereik.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Moonfin het \'n blaaiervlakversoekfout bespeur wat algemeen veroorsaak word deur ontbrekende CORS of voorafvlugopskrifte op die mediabediener.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'Teiken-URL: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'Besonderhede: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext => 'Huidige looptydkonteks';

  @override
  String get webDiagnosticsOrigin => 'Oorsprong';

  @override
  String get webDiagnosticsScheme => 'Skema';

  @override
  String get webDiagnosticsPluginMode => 'Inpropmodus';

  @override
  String get webDiagnosticsWebRtcScan => 'WebRTC-skandering';

  @override
  String get webDiagnosticsForcedServerUrl => 'Geforseerde bediener-URL';

  @override
  String get webDiagnosticsDefaultServerUrl => 'Verstek bediener URL';

  @override
  String get webDiagnosticsDiscoveryProxyUrl => 'URL vir ontdekkingsproksi';

  @override
  String get notConfigured => 'nie gekonfigureer nie';

  @override
  String get webDiagnosticsMixedContent => 'Gemengde inhoud';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'Hierdie bladsy word oor HTTPS gelaai, maar een of meer gekonfigureerde URL\'s is HTTP. Blaaiers blokkeer HTTPS-bladsye om HTTP API\'s te roep.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'Stel reg: bedien jou mediabediener of instaanbediener-eindpunt via HTTPS, of laai Moonfin slegs oor HTTP op vertroude plaaslike netwerke.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'Geen ooglopende konfigurasie vir gemengde inhoud bespeur vanaf huidige looptydinstellings nie.';

  @override
  String get webDiagnosticsCorsChecklist => 'CORS Kontrolelys';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Laat die blaaier oorsprong toe in Access-Control-Allow-Origin.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Sluit magtiging, X-Emby-Magtiging en X-Emby-token in by Access-Control-Allow-Headers.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• Ontbloot Inhoud-reeks en Aanvaar-reekse vir stroom- en soekgedrag.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• Stel 204 terug na OPTIONS voorafvlugversoeke.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'Voorbeeldkopkopstuk (nginx-styl)';

  @override
  String get note => 'Let wel';

  @override
  String get webDiagnosticsNonWebNote =>
      'Hierdie diagnostiese roete is bedoel vir webbou. As jy dit op \'n ander platform sien, is hierdie tjeks dalk nie van toepassing nie.';

  @override
  String get backToServerSelect => 'Terug na bediener kies';

  @override
  String get signOutAllUsers => 'Meld alle gebruikers uit';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'Mikrofoontoestemming word permanent geweier. Aktiveer dit in stelselinstellings.';

  @override
  String get voiceSearchPermissionRequired =>
      'Mikrofoontoestemming word vereis vir stemsoektog.';

  @override
  String get voiceSearchNoMatch => 'Het dit nie gevang nie. Probeer weer.';

  @override
  String get voiceSearchNoSpeechDetected => 'Geen spraak bespeur nie.';

  @override
  String get voiceSearchMicrophoneError => 'Mikrofoonfout.';

  @override
  String get voiceSearchNeedsInternet => 'Stemsoektog benodig internet.';

  @override
  String get voiceSearchServiceBusy => 'Stemdiens is besig. Probeer weer.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'Mikrofoontoestemming word permanent geweier.';

  @override
  String get microphonePermissionDenied => 'Mikrofoontoestemming word geweier.';

  @override
  String get speechRecognitionUnavailable =>
      'Spraakherkenning is nie op hierdie toestel beskikbaar nie.';

  @override
  String get openIosRoutePicker => 'Maak iOS-roetekieser oop';

  @override
  String get airPlayRoutePickerUnavailable =>
      'AirPlay roetekieser is nie op hierdie toestel beskikbaar nie.';

  @override
  String get videos => 'Video\'s';

  @override
  String get programs => 'Programme';

  @override
  String get songs => 'Liedjies';

  @override
  String get photoAlbums => 'Foto Albums';

  @override
  String get photos => 'Foto\'s';

  @override
  String get people => 'Mense';

  @override
  String get recentlyReleasedEpisodes => 'Onlangs vrygestelde episodes';

  @override
  String get watchAgain => 'Kyk weer';

  @override
  String get guestAppearances => 'Gasverskynings';

  @override
  String get appearancesSeerr => 'Verskynings (Seerr)';

  @override
  String get crewContributionsSeerr => 'Spanbydraes (Seerr)';

  @override
  String get personWebsite => 'Official website';

  @override
  String get watchWithGroup => 'Kyk saam met die groep';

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
  String get watchPartyType => 'Tik';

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
  String get disk => 'Skyf';

  @override
  String get openInBrowser => 'Maak oop in blaaier';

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
    return '+$count meer';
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
  String get achievementsDailyQuests => 'Daagliks';

  @override
  String get achievementsWeeklyQuests => 'Weekliks';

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
  String get achievementsAppearance => 'Voorkoms';

  @override
  String get achievementsAppearanceSubtitle =>
      'The avatar and title on your profile';

  @override
  String get achievementsAvatars => 'Avatars';

  @override
  String get achievementsTitles => 'Titels';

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
  String get achievementsStatsWatched => 'Gekyk';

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
  String get achievementsStatUsers => 'Gebruikers';

  @override
  String get achievementsStatBadgesUnlocked => 'Badges unlocked';

  @override
  String get achievementsStatScoreEarned => 'Score earned';

  @override
  String get achievementsStatCommonBadge => 'Most common badge';

  @override
  String get achievementsActivity => 'Aktiwiteit';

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
  String get friendsDecline => 'Weier';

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
  String get chatGroupName => 'Groepnaam';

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
  String get chatLeave => 'Verlaat groep';

  @override
  String get chatLeaveBody =>
      'Leave this group? Someone will have to add you back to rejoin.';

  @override
  String get chatCreate => 'Skep groep';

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
      'Ingebedde blaaier is nie op hierdie platform beskikbaar nie.';

  @override
  String get adminRestartServerConfirmation =>
      'Is jy seker jy wil die bediener herbegin?';

  @override
  String get adminShutdownServerConfirmation =>
      'Is jy seker jy wil die bediener afskakel? Jy sal dit handmatig moet herbegin.';

  @override
  String get internal => 'Intern';

  @override
  String get idle => 'Ledig';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'Geen gebruikers gevind nie';

  @override
  String get adminNoUsersMatchSearch =>
      'Geen gebruikers pas by jou soektog nie';

  @override
  String get adminNoDevicesFound => 'Geen toestelle gevind nie';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'Geen toestelle pas by die huidige filters nie';

  @override
  String get remoteAccess => 'Afstandtoegang';

  @override
  String get localOnly => 'Slegs plaaslik';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'Kon nie mediaontledings laai nie';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'Gekombineerde analise oor alle mediabiblioteke.';

  @override
  String get analyticsTopArtists => 'Top kunstenaars';

  @override
  String get analyticsTopAuthors => 'Top Skrywers';

  @override
  String get analyticsTopContributors => 'Top bydraers';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Biblioteke',
      one: '1 Biblioteek',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'Geen geïndekseerde mediatotale is nog vir hierdie keuse beskikbaar nie.';

  @override
  String get analyticsLibraryDetails => 'Biblioteekbesonderhede';

  @override
  String get analyticsLibraryBreakdown => 'Biblioteek-ontleding';

  @override
  String get analyticsNoLibrariesAvailable =>
      'Geen biblioteke is beskikbaar nie.';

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
  String get adminServerAdministrationTitle => 'Bedieneradministrasie';

  @override
  String get adminServerPathData => 'Data';

  @override
  String get adminServerPathImageCache => 'Beeldkas';

  @override
  String get adminServerPathCache => 'Kas';

  @override
  String get adminServerPathLogs => 'Logboeke';

  @override
  String get adminServerPathMetadata => 'Metadata';

  @override
  String get adminServerPathTranscode => 'Transkodeer';

  @override
  String get adminServerPathWeb => 'Web';

  @override
  String get adminNoServerPathsReturned =>
      'Geen bedienerpaaie word deur hierdie bediener teruggestuur nie.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% gebruik';
  }

  @override
  String get userActivity => 'Gebruikersaktiwiteit';

  @override
  String get systemEvents => 'Stelselgebeurtenisse';

  @override
  String get needsAttention => 'Benodig aandag';

  @override
  String get homeVideos => 'Tuisvideo\'s';

  @override
  String get mixedContent => 'Gemengde inhoud';

  @override
  String get homeVideosAndPhotos => 'Tuisvideo\'s en foto\'s';

  @override
  String get mixedMoviesAndShows => 'Gemengde flieks en programme';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'Geen opnames gevind nie';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return 'Geen beeldbladsye in .$extension-argief gevind nie.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'Ingebedde weergawe het misluk ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'EPUB-weergawe het misluk ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'Ontbrekende plaaslike lêer vir leser: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return 'HTTP $status terwyl boekdata vanaf $uri oopgemaak word';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'Geen leesbare boekeindpunt beskikbaar nie';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'Onondersteunde strokiesprentargiefformaat: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'CBR-onttrekking-inprop is nie op hierdie platform beskikbaar nie.';

  @override
  String get failedToExtractCbrArchive => 'Kon nie .cbr-argief onttrek nie.';

  @override
  String get cb7ExtractionUnavailable =>
      'CB7-onttrekking is nie op hierdie platform beskikbaar nie.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'CB7-onttrekking-inprop is nie op hierdie platform beskikbaar nie.';

  @override
  String get autoHdrSwitching => 'Outo-HDR-skakeling';

  @override
  String get autoHdrSwitchingDescription =>
      'Aktiveer HDR outomaties vir HDR-videoterugspeel en herstel vertoonmodus by uitgang.';

  @override
  String get whenFullscreen => 'Wanneer volskerm';

  @override
  String get changeArtwork => 'Verander kunswerk';

  @override
  String get missing => 'Ontbreek';

  @override
  String get clearAllArtworkButton => 'Vee alle kunswerk uit?';

  @override
  String get clearAllArtworkWarning =>
      'Is jy seker jy wil alle afgelaaide kunswerk uitvee?';

  @override
  String get confirmClear => 'Bevestig uitvee';

  @override
  String confirmClearMessage(String itemType) {
    return 'Is jy seker jy wil hierdie $itemType uitvee?';
  }

  @override
  String get uploadButton => 'Laai op?';

  @override
  String get resolutionLabel => 'Resolusie: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'Wys slegs kunswerk in die koppelvlaktaal';

  @override
  String get confirmClearAll => 'Bevestig om alles uit te vee';

  @override
  String get imageUploadSuccess => 'Beeld suksesvol opgelaai!';

  @override
  String imageUploadFailed(String error) {
    return 'Kon nie beeld oplaai nie: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'Kon nie beeld stel nie: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'Kon nie beeld uitvee nie: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'Kon nie alle kunswerk uitvee nie: $error';
  }

  @override
  String get yes => 'Ja';

  @override
  String get posterCategory => 'Plakkaat';

  @override
  String get backdropsCategory => 'Agtergronde';

  @override
  String get bannerCategory => 'Banier';

  @override
  String get logoCategory => 'Logo';

  @override
  String get thumbnailCategory => 'Duimnael';

  @override
  String get artCategory => 'Kuns';

  @override
  String get discArtCategory => 'Skyfkuns';

  @override
  String get screenshotCategory => 'Skermkiekie';

  @override
  String get boxCoverCategory => 'Voorblad';

  @override
  String get boxRearCoverCategory => 'Agterblad';

  @override
  String get menuArtCategory => 'Kieslyskuns';

  @override
  String get confirmItemPoster => 'plakkaat';

  @override
  String get confirmItemBackdrop => 'agtergrond';

  @override
  String get confirmItemBanner => 'banier';

  @override
  String get confirmItemLogo => 'logo';

  @override
  String get confirmItemThumbnail => 'duimnael';

  @override
  String get confirmItemArt => 'kuns';

  @override
  String get confirmItemDiscArt => 'skyfkuns';

  @override
  String get confirmItemScreenshot => 'skermkiekie';

  @override
  String get confirmItemBoxCover => 'voorblad';

  @override
  String get confirmItemBoxRearCover => 'agterblad';

  @override
  String get confirmItemMenuArt => 'kieslyskuns';

  @override
  String get resolutionAll => 'Alle';

  @override
  String get resolutionHigh => 'Hoog (1080p+)';

  @override
  String get resolutionMedium => 'Medium (720p)';

  @override
  String get resolutionLow => 'Laag (<720p)';

  @override
  String get sources => 'Bronne';

  @override
  String get audiobookChapters => 'Hoofstukke';

  @override
  String get audiobookBookmarks => 'Boekmerke';

  @override
  String get audiobookNotes => 'Notas';

  @override
  String get audiobookQueue => 'Tou';

  @override
  String get audiobookTimeline => 'Tydlyn';

  @override
  String get audiobookTimelineEmpty => 'Die tydlyn is leeg';

  @override
  String get audiobookFocusedTimeline => 'Gefokusde tydlyn';

  @override
  String get audiobookFullTimeline => 'Full Timeline';

  @override
  String get audiobookExportBookmarks => 'Voer boekmerke uit';

  @override
  String get audiobookExportNotes => 'Voer notas uit';

  @override
  String get audiobookExportAll => 'Voer alles uit';

  @override
  String audiobookExportSuccess(String path) {
    return 'Uitgevoer na $path';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'Uitvoer het misluk: $error';
  }

  @override
  String get audiobookLyrics => 'Lirieke';

  @override
  String get audiobookAddBookmark => 'Voeg boekmerk by';

  @override
  String get audiobookAddNote => 'Voeg nota by';

  @override
  String get audiobookEditNote => 'Wysig nota';

  @override
  String get audiobookNoteHint => 'Skryf \'n nota vir hierdie oomblik';

  @override
  String get audiobookSleepTimer => 'Slaaptydteller';

  @override
  String get audiobookSleepOff => 'Af';

  @override
  String get audiobookSleepEndOfChapter => 'Einde van hoofstuk';

  @override
  String get audiobookSleepCustom => 'Pasgemaak';

  @override
  String audiobookSleepRemaining(String remaining) {
    return '$remaining oor';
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
  String get audiobookPlaybackSpeed => 'Terugspeelspoed';

  @override
  String get audiobookRemainingTime => 'Oor';

  @override
  String get audiobookElapsedTime => 'Verloop';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return '${seconds}s terug';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return '${seconds}s vorentoe';
  }

  @override
  String get audiobookPreviousChapter => 'Vorige hoofstuk';

  @override
  String get audiobookNextChapter => 'Volgende hoofstuk';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'Hoofstuk $current van $total';
  }

  @override
  String get audiobookNoChapters => 'Geen hoofstukke';

  @override
  String get audiobookNoBookmarks => 'Nog geen boekmerke nie';

  @override
  String get audiobookNoNotes => 'Nog geen notas nie';

  @override
  String audiobookBookmarkAdded(String position) {
    return 'Boekmerk by $position bygevoeg';
  }

  @override
  String get audiobookSpeedReset => 'Stel terug na 1.0x';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'Stoor';

  @override
  String get audiobookCancel => 'Kanselleer';

  @override
  String get audiobookDelete => 'Skrap';

  @override
  String get subtitlePreferencesDescription =>
      'Verander onderskrifmodusse, verstektale, voorkoms en weergee-opsies.';

  @override
  String get subtitleRendering => 'Weergee van onderskrifte';

  @override
  String get displayOptions => 'Vertoonopsies';

  @override
  String get releaseDateAscending => 'Vrystellingsdatum (opgaande)';

  @override
  String get releaseDateDescending => 'Vrystellingsdatum (afgaande)';

  @override
  String get groupContributions => 'Groepeer bydraes';

  @override
  String get groupMultipleRoles => 'Groepeer veelvuldige rolle';

  @override
  String get libraryWriteAccessWarningTitle =>
      'Waarskuwing oor skryftoegang tot biblioteek';

  @override
  String get libraryWriteAccessHowToFix => 'Hoe om dit reg te stel:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. Gee skryfregte aan die Jellyfin-diensgebruiker (bv. jellyfin of Docker PUID/PGID) vir jou mediabiblioteek-vouers op die bediener.\n\n2. Of gaan na jou Jellyfin-kontrolepaneel -> Biblioteke, wysig hierdie biblioteek en deaktiveer \'Stoor kunswerk in mediavouers\' om kunswerk in Jellyfin se interne databasis te stoor.';

  @override
  String get dismiss => 'Maak toe';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'Jou \"$libraryName\"-biblioteek is opgestel om kunswerk direk in die mediavouers te stoor (\'Stoor kunswerk in mediavouers\' is geaktiveer). Jellyfin het egter skryftoegang getoets en het nie toestemming om lêers na hierdie gids te skryf nie:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Dit lyk of Jellyfin nie die kunswerk kon opdateer nie. Jou biblioteek is opgestel om kunswerk direk in die mediavouers te stoor (\'Stoor kunswerk in mediavouers\' is geaktiveer). Hierdie fout gebeur gewoonlik wanneer die Jellyfin-bedienerproses nie toestemming het om lêers na jou mediagidse te skryf nie.';

  @override
  String get replay => 'Speel weer';

  @override
  String get fileInformation => 'Lêerinligting';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'Grootte: $size  •  Formaat: $format';
  }

  @override
  String dateCreatedFormat(Object date) {
    return 'Date Added: $date';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'Wys al ($count) die oudiosnitte';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'Wys al ($count) die onderskrifsnitte';
  }

  @override
  String get checkingDirectPlay => 'Kontroleer Direct Play-vermoë...';

  @override
  String get directPlayCapabilityLabel => 'Direct Play-vermoë: ';

  @override
  String get forced => 'Geforseer';

  @override
  String get transcodeContainerNotSupported =>
      'Die houerformaat word nie deur die speler ondersteun nie.';

  @override
  String get transcodeVideoCodecNotSupported =>
      'Die videokodek word nie ondersteun nie.';

  @override
  String get transcodeAudioCodecNotSupported =>
      'Die oudiokodek word nie ondersteun nie.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'Die onderskrifformaat word nie ondersteun nie (moet ingebrand word).';

  @override
  String get transcodeAudioProfileNotSupported =>
      'Die oudioprofiel word nie ondersteun nie.';

  @override
  String get transcodeVideoProfileNotSupported =>
      'Die videoprofiel word nie ondersteun nie.';

  @override
  String get transcodeVideoLevelNotSupported =>
      'Die videovlak word nie ondersteun nie.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'Die videoresolusie word nie deur hierdie toestel ondersteun nie.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'Die video se bisdiepte word nie ondersteun nie.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'Die video se raamtempo word nie ondersteun nie.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'Die lêer se bistempo oorskry die speler se stroomlimiet.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'Die video se bistempo oorskry die stroomlimiet.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'Die oudio se bistempo oorskry die stroomlimiet.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'Die aantal oudiokanale word nie ondersteun nie.';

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
  String get sortAlphabetical => 'Alfabeties';

  @override
  String get sortReleaseAscending => 'Vrystellingsvolgorde (opgaande)';

  @override
  String get sortReleaseDescending => 'Vrystellingsvolgorde (afgaande)';

  @override
  String get sortCustomDragDrop => 'Pasgemaak (sleep-en-los)';

  @override
  String sortCurrent(String option) {
    return 'Sort: $option';
  }

  @override
  String get playlistSortOptions => 'Snitlys-sorteeropsies';

  @override
  String playlistSortPill(String sort) {
    return 'Sort: $sort';
  }

  @override
  String playlistFilterPill(String filter) {
    return 'Filter: $filter';
  }

  @override
  String get resetSort => 'Stel sortering terug';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'Kyk S$season:E$episode weer';
  }

  @override
  String get rewatchPlaylist => 'Kyk snitlys weer';

  @override
  String get noSubtitlesFound => 'Geen onderskrifte gevind nie.';

  @override
  String get adminControls => 'Adminkontroles';

  @override
  String get impellerRendering => 'Weergee-enjin (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller is Flutter se moderne GPU-weergeër vir gladder animasies en minder hakkel. Op sommige TV-bokse en ouer GPU\'s kan dit foute of swart video veroorsaak; skakel dit af as jy dit sien. Outomaties kies die beste verstek vir jou toestel. Herbegin Moonfin om dit toe te pas.';

  @override
  String get impellerAuto => 'Outomaties';

  @override
  String get impellerOn => 'Aan';

  @override
  String get impellerOff => 'Af';

  @override
  String get impellerRestartTitle => 'Herbegin vereis';

  @override
  String get impellerRestartMessage =>
      'Moonfin moet herbegin om die weergee-enjin te verander. Maak die app nou toe en heropen dit om die verandering toe te pas.';

  @override
  String get impellerCloseNow => 'Maak app nou toe';

  @override
  String get adminRefreshLibrary => 'Verfris biblioteek';

  @override
  String get adminRefreshAllLibraries => 'Verfris alle biblioteke';

  @override
  String get adminRepoSortDateOldest => 'Datum bygevoeg (oudste eerste)';

  @override
  String get adminRepoSortDateNewest => 'Datum bygevoeg (nuutste eerste)';

  @override
  String get adminRepoSortNameAsc => 'Alfabeties (A tot Z)';

  @override
  String get adminRepoSortNameDesc => 'Alfabeties (Z tot A)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'Laai bediener-analise... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'Pas by bron';

  @override
  String get imdbTop250Movies => 'IMDb se top 250 flieks';

  @override
  String get imdbTop250TvShows => 'IMDb se top 250 TV-reekse';

  @override
  String get imdbMostPopularMovies => 'IMDb se gewildste flieks';

  @override
  String get imdbMostPopularTvShows => 'IMDb se gewildste TV-reekse';

  @override
  String get imdbLowestRatedMovies => 'IMDb se laagsgegradeerde flieks';

  @override
  String get imdbTopEnglishMovies => 'IMDb se topgegradeerde Engelse flieks';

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
  String get playlistTypeAudiobook => 'Oudioboek';

  @override
  String get playlistTypeBook => 'Boek';

  @override
  String get playlistTypePhoto => 'Photo';

  @override
  String get playlistTypeMixed => 'Mixed';

  @override
  String get videoPlaylistsSection => 'Video Playlists';

  @override
  String get musicVideoPlaylistsSection => 'Music Video Playlists';

  @override
  String get audioPlaylistsSection => 'Oudio-snitlyste';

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
  String get filterTrailers => 'Lokprente';

  @override
  String get filterExtras => 'Ekstras';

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
  String get seerrOriginalLanguage => 'Oorspronklike taal';

  @override
  String get seerrRuntime => 'Looptyd';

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
  String get setupStyleClassic => 'Klassiek';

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
  String get setupStylePremiere => 'Première';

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
  String get autoDownloadKeepAll => 'Almal';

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
  String get autoDownloadDeleteNever => 'Nooit nie';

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
  String get downloadNotificationRunning => 'Laai tans af';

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
  String get animationSpeedOff => 'Af';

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
  String get bottomNavbarTabsAutomatic => 'Outomaties';

  @override
  String get bottomNavbarTabsPinned => 'Pinned';

  @override
  String get bottomNavbarTabsAvailable => 'Beskikbaar';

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
  String get integrations => 'Integrasies';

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
  String get settingsAdvancedSection => 'Gevorderd';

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
  String get playlistSortReleaseDate => 'Vrystellingsdatum';

  @override
  String get playlistSortCriticRating => 'Critic Rating';

  @override
  String get playlistSortRuntime => 'Looptyd';

  @override
  String get playlistSortLastPlayed => 'Laas gespeel';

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
  String get detailsBackdropFit => 'Gepas';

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
  String get recordPromptNow => 'Nou';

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
  String get siloApproveSignInApprove => 'Keur goed';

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
  String get calendarSettingsView => 'Uitsig';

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
  String get calendarSettingsSpecials => 'Spesiale aanbiedinge';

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
  String get calendarSettingsColorByType => 'Tik';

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
  String get calendarSettingsActions => 'Aksies';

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
  String get afterHoursPlay => 'Speel';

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
  String get afterHoursStart => 'Begin';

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
  String get afterHoursCastStatic => 'Staties';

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
  String get topNavbarStyleClassic => 'Klassiek';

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
  String get sidebarStyleClassic => 'Klassiek';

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
  String get sharedKeep => 'Hou';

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
  String get originalTitleModeOff => 'Af';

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
  String get readerThemeOriginal => 'Oorspronklik';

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
  String get readerFontBook => 'Boek';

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
