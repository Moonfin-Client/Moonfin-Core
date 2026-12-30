// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get appTitle => 'Moonfin';

  @override
  String get animeMarkerFiller => 'Filler';

  @override
  String get animeMarkerMixed => 'Verschillend';

  @override
  String get animeMarkerAnimeCanon => 'Anime Canon';

  @override
  String get animeMarkerMangaCanon => 'Manga Canon';

  @override
  String get animeMarkerSubbed => 'Ondertiteld';

  @override
  String get animeMarkerDubbed => 'Nagesynchroniseerd';

  @override
  String get animeMarkerSubbedAndDubbed => 'Ondertiteld/Nagesynchroniseerd';

  @override
  String get animeMarkerSubbedShort => 'Sub';

  @override
  String get animeMarkerDubbedShort => 'Dub';

  @override
  String get animeMarkerSubbedAndDubbedShort => 'Sub/Dub';

  @override
  String get animeMarkerPending => 'In behandeling';

  @override
  String get animeMarkerRecap => 'Samenvatting';

  @override
  String get interfaceLanguage => 'Interfacetaal';

  @override
  String get systemLanguageDefault => 'Systeemstandaard';

  @override
  String get signIn => 'Inloggen';

  @override
  String get signingIn => 'Inloggen…';

  @override
  String get empty => 'Leeg';

  @override
  String connectingToServer(String serverName) {
    return 'Verbinden met $serverName';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'Wachtwoord';

  @override
  String get username => 'Gebruikersnaam';

  @override
  String get email => 'E-mail';

  @override
  String get quickConnectInstruction =>
      'Voer deze code in op het webdashboard van uw server:';

  @override
  String get quickConnectScanHint =>
      'Of scan dit met een telefoon die is ingelogd op je server';

  @override
  String get quickConnectTapOrScanHint =>
      'Tik om goed te keuren in je browser, of scan dit met een ander apparaat';

  @override
  String get timesUpTitle => 'De tijd is om';

  @override
  String get timesUpMessage => 'Dit account is momenteel niet beschikbaar.';

  @override
  String timesUpMessageNamed(String name) {
    return 'Het account van $name is momenteel niet beschikbaar.';
  }

  @override
  String timesUpBackIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Over $minutes minuten weer beschikbaar',
      one: 'Over 1 minuut weer beschikbaar',
    );
    return '$_temp0';
  }

  @override
  String timesUpResumesToday(String time) {
    return 'Je kunt het vandaag om $time weer gebruiken.';
  }

  @override
  String timesUpResumesTomorrow(String time) {
    return 'Je kunt het morgen om $time weer gebruiken.';
  }

  @override
  String timesUpResumesOn(String day, String time) {
    return 'Je kunt het $day om $time weer gebruiken.';
  }

  @override
  String get waitingForAuthorization => 'Wachten op toestemming...';

  @override
  String get back => 'Terug';

  @override
  String get serverUnavailable => 'Server is niet beschikbaar';

  @override
  String get loginFailed => 'Inloggen mislukt';

  @override
  String get loginForbidden =>
      'Dit account kan nu niet inloggen. Mogelijk valt dit buiten de toegestane tijden of is het account vergrendeld of uitgeschakeld. Probeer het later opnieuw of neem contact op met een beheerder.';

  @override
  String quickConnectUnavailable(String detail) {
    return 'QuickConnect niet beschikbaar: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'QuickConnect niet beschikbaar ($status): $detail';
  }

  @override
  String get whosWatching => 'Wie kijkt er?';

  @override
  String get signedInOnThisDevice => 'Ingelogd op dit apparaat';

  @override
  String get pinRequired => 'PIN vereist';

  @override
  String get passwordRequired => 'Wachtwoord vereist';

  @override
  String continueAsUser(String name) {
    return 'Doorgaan als $name';
  }

  @override
  String switchToUser(String name) {
    return 'Wisselen naar $name';
  }

  @override
  String signedInAsOnServer(String user, String server) {
    return 'Ingelogd als $user op $server';
  }

  @override
  String get accountActive => 'Actief';

  @override
  String get profilePictureChange => 'Afbeelding wijzigen';

  @override
  String get profilePictureRemove => 'Afbeelding verwijderen';

  @override
  String get profilePictureEditHint => 'Profielfoto wijzigen';

  @override
  String profilePictureUnsupported(String server) {
    return 'Deze afbeelding kan niet als profielfoto worden gebruikt op $server';
  }

  @override
  String get profilePictureFailed => 'Kon de profielfoto niet bijwerken';

  @override
  String get avatarPickerTitle => 'Avatar kiezen';

  @override
  String get avatarPickerSubtitle => 'Dit wordt je profielfoto op deze server.';

  @override
  String get avatarPickerPeople => 'Mensen';

  @override
  String get avatarPickerAnimals => 'Dieren';

  @override
  String get avatarPickerUse => 'Deze avatar gebruiken';

  @override
  String get avatarPickerUpdated => 'Profielfoto bijgewerkt';

  @override
  String get avatarPickerUploadPhoto => 'Foto uploaden';

  @override
  String get avatarPickerNow => 'Nu';

  @override
  String get avatarPickerNew => 'Nieuw';

  @override
  String get avatarPickerYourPicture => 'Je huidige foto';

  @override
  String get avatarPickerKeepCurrent => 'Huidige foto behouden';

  @override
  String get addUser => 'Gebruiker toevoegen';

  @override
  String get selectServer => 'Selecteer Server';

  @override
  String appVersionFooter(String version) {
    return 'Moonfin versie $version';
  }

  @override
  String get savedServers => 'Opgeslagen servers';

  @override
  String get discoveredServers => 'Ontdekte servers';

  @override
  String get noneFound => 'Geen gevonden';

  @override
  String get unableToConnectToServer =>
      'Kan geen verbinding maken met de server';

  @override
  String get addServer => 'Server toevoegen';

  @override
  String get embyConnect => 'Emby Verbinden';

  @override
  String get removeServer => 'Server verwijderen';

  @override
  String removeServerConfirmation(String serverName) {
    return '\"$serverName\" uit uw servers verwijderen?';
  }

  @override
  String get cancel => 'Annuleren';

  @override
  String get remove => 'Verwijderen';

  @override
  String get connectToServer => 'Maak verbinding met de server';

  @override
  String get serverAddress => 'Serveradres';

  @override
  String get serverAddressHint => 'https://uw-server.voorbeeld.com';

  @override
  String get connect => 'Verbinden';

  @override
  String get secureStorageUnavailable => 'Veilige opslag niet beschikbaar';

  @override
  String get secureStorageUnavailableMessage =>
      'Moonfin heeft geen toegang tot uw systeemsleutel. Inloggen kan doorgaan, maar veilige tokenopslag is mogelijk niet beschikbaar totdat de sleutel wordt ontgrendeld.';

  @override
  String get ok => 'OK';

  @override
  String get settingsAppearanceTheme => 'App-thema';

  @override
  String get detailScreenStyle => 'Stijl van detailscherm';

  @override
  String get detailScreenStyleSubtitle =>
      'Klassiek is de oorspronkelijke gecentreerde Moonfin-lay-out. Modern is een responsieve, filmische lay-out.';

  @override
  String detailScreenStyleTreeDescription(String themeName) {
    return 'Gebruikt voor muziek, boeken en afspeellijsten zolang de indeling van $themeName aanstaat';
  }

  @override
  String get detailScreenStyleMoonfin => 'Klassiek';

  @override
  String get detailScreenStyleModern => 'Modern';

  @override
  String get detailScreenStyleSpotlight => 'Spotlight';

  @override
  String get spotlightMoreActions => 'Meer acties';

  @override
  String get spotlightCastCrewStudios => 'Cast, crew en studio\'s';

  @override
  String get spotlightChaptersExtras => 'Hoofdstukken en extra\'s';

  @override
  String get spotlightFileDetails => 'Bestandsgegevens';

  @override
  String get spotlightSimilarRecommendations =>
      'Vergelijkbaar en aanbevelingen';

  @override
  String get spotlightSeasonsEpisodes => 'Seizoenen en afleveringen';

  @override
  String get spotlightMoreEpisodes => 'Meer afleveringen';

  @override
  String get spotlightFilmography => 'Filmografie';

  @override
  String get spotlightCollectionsCard => 'Collecties';

  @override
  String get spotlightPlaylistOrder => 'Volgorde afspeellijst';

  @override
  String get spotlightMoviesAndShows => 'Films & series';

  @override
  String get spotlightSimilarSeerr => 'Vergelijkbaar (Seerr)';

  @override
  String get spotlightRecommendationsSeerr => 'Aanbevelingen (Seerr)';

  @override
  String spotlightPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count personen',
      one: '1 persoon',
    );
    return '$_temp0';
  }

  @override
  String spotlightFactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count feiten',
      one: '1 feit',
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
      other: '$count studio\'s',
      one: '1 studio',
    );
    return '$_temp0';
  }

  @override
  String spotlightChaptersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hoofdstukken',
      one: '1 hoofdstuk',
    );
    return '$_temp0';
  }

  @override
  String spotlightExtrasCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count extra\'s',
      one: '1 extra',
    );
    return '$_temp0';
  }

  @override
  String spotlightSeasonsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count seizoenen',
      one: '1 seizoen',
    );
    return '$_temp0';
  }

  @override
  String spotlightEpisodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count afleveringen',
      one: '1 aflevering',
    );
    return '$_temp0';
  }

  @override
  String spotlightMoviesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count films',
      one: '1 film',
    );
    return '$_temp0';
  }

  @override
  String spotlightShowsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count series',
      one: '1 serie',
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
      other: '$count collecties',
      one: '1 collectie',
    );
    return '$_temp0';
  }

  @override
  String spotlightTitlesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count titels',
      one: '1 titel',
    );
    return '$_temp0';
  }

  @override
  String get detailScreenStyleNouveau => 'Nouveau';

  @override
  String get detailScreenStyleMinimalist => 'Minimalistisch';

  @override
  String get detailScreenStyleStage => 'Stage';

  @override
  String get detailScreenStylePremiere => 'Première';

  @override
  String get detailScreenStyleQuickLook => 'Snelle weergave';

  @override
  String get detailScreenStyleFrost => 'Matglas';

  @override
  String get detailScreenStyleMarquee => 'Marquee';

  @override
  String get quickLookOpenFullPage => 'Volledige pagina openen';

  @override
  String get quickLookBackToClose => 'Terug om te sluiten';

  @override
  String quickLookSeasonPlayed(int played, int total) {
    return '$played van $total';
  }

  @override
  String get expandedTabs => 'Uitgeklapte tabbladen';

  @override
  String get expandedTabsSubtitle =>
      'Toon tabbladinhoud automatisch tijdens het bladeren. Zet dit uit om elk tabblad handmatig te openen en te sluiten.';

  @override
  String get showTechnicalDetails => 'Technische details tonen?';

  @override
  String get showTechnicalDetailsSubtitle =>
      'Toon codec-, resolutie- en streaminformatie in de bannersamenvatting';

  @override
  String get detailShowFullDate => 'Volledige datum tonen';

  @override
  String get detailShowFullDateSubtitle =>
      'Toon op detailpagina\'s de volledige release- of uitzenddatum in plaats van alleen het jaar';

  @override
  String get recommendationSystem => 'Aanbevelingssysteem';

  @override
  String get recommendationSystemSubtitle =>
      'Gebruik het lokale bibliotheekalgoritme van Moonfin Recommends of de online gelijkeniswaarden van TMDb. Let op: online aanbevelingen vereisen Seerr-integratie.';

  @override
  String get recommendationSystemMoonfin => 'Aanbeveling Moonfin';

  @override
  String get recommendationSystemJellyfin => 'Aanbevolen door server';

  @override
  String get recommendationSystemTmdb => 'TMDb-gelijkenis';

  @override
  String get recommendationSystemHybrid => 'Hybride';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'Leeftijdsclassificatielimiet toepassen?';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'Beperk suggesties van Moonfin Recommends op basis van de leeftijdsclassificatie van de betreffende media';

  @override
  String get interfaceStyle => 'Interfacestijl';

  @override
  String get interfaceStyleSubtitle =>
      'Automatisch past zich aan uw apparaat aan. Kies Apple of Material om een vaste look af te dwingen.';

  @override
  String get appIcon => 'Appsymbool';

  @override
  String get appIconClassic => 'Klassiek';

  @override
  String get appIconDeepSea => 'Diepzee';

  @override
  String get appIconPearl => 'Parel';

  @override
  String get appIconAurora => 'Aurora';

  @override
  String get appIconDusk => 'Schemering';

  @override
  String get appIconEmber => 'Gloed';

  @override
  String get appIconLagoon => 'Lagune';

  @override
  String get appIconGilded => 'Verguld';

  @override
  String get appIconNeon => 'Neon';

  @override
  String get appIconGraphite => 'Grafiet';

  @override
  String get appIconBlossom => 'Bloesem';

  @override
  String get appIconStarlight => 'Sterrenlicht';

  @override
  String get appIconAndroidCloses =>
      'Moonfin wordt gesloten om het symbool te wijzigen. Open de app opnieuw via het nieuwe symbool.';

  @override
  String get interfaceStyleAutomatic => 'Automatisch';

  @override
  String get interfaceStyleApple => 'Apple';

  @override
  String get interfaceStyleMaterial => 'Material';

  @override
  String get interfaceLayout => 'Interfacelay-out';

  @override
  String get interfaceLayoutSubtitle =>
      'De gedetecteerde lay-out overschrijven als dit apparaat onjuist wordt gelezen. Start Moonfin opnieuw op om de wijzigingen door te voeren.';

  @override
  String get interfaceLayoutAutomatic => 'Automatisch';

  @override
  String get interfaceLayoutTv => 'TV';

  @override
  String get interfaceLayoutDesktop => 'Desktop';

  @override
  String get interfaceLayoutPhone => 'Telefoon';

  @override
  String get glassQuality => 'Glaskwaliteit';

  @override
  String get oledMode => 'OLED-modus';

  @override
  String get oledModeSubtitle =>
      'Maak zwarttinten en kleuren duidelijker. Werkt het best op OLED-schermen.';

  @override
  String get oledModeSubtle => 'Subtiel';

  @override
  String get oledModeVivid => 'Levendig';

  @override
  String get glassQualitySubtitle =>
      'Auto kiest het beste glaseffect voor dit apparaat. Volledig dwingt echte vervaging af; beperkt gebruikt een lichtgewicht glas dat GPU-vermogen bespaart.';

  @override
  String get glassQualityAuto => 'Automatisch';

  @override
  String get glassQualityFull => 'Volledig';

  @override
  String get glassQualityReduced => 'Beperkt';

  @override
  String get performanceMode => 'Prestaties';

  @override
  String get performanceModeSubtitle =>
      'Automatisch test dit apparaat en ontziet modellen met weinig geheugen, zodat er minder afbeeldingen worden bewaard en trailers als stilstaande beelden worden getoond. Wordt volledig toegepast bij de volgende start.';

  @override
  String get performanceModeAuto => 'Auto';

  @override
  String get performanceModeStandard => 'Standaard';

  @override
  String get performanceModeReduced => 'Beperkt';

  @override
  String get rendererMode => 'Renderer';

  @override
  String get rendererModeSubtitle =>
      'Automatisch gebruikt Impeller op apparaten waarop dit soepel draait en verder Skia. Kies Skia als animaties of video er vreemd uitzien. Wordt toegepast bij de volgende start.';

  @override
  String get rendererModeAuto => 'Auto';

  @override
  String get rendererModeSkia => 'Skia';

  @override
  String get trailerPreviewHeldBack =>
      'Uit omdat Prestaties voor dit apparaat op Beperkt staat';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'Pas een volledig aangepast thema toe en schakel tussen een op Apple of Material Design geïnspireerde gebruikersinterface.';

  @override
  String get customThemeTitle => 'Aangepast thema';

  @override
  String get customThemeSubtitle =>
      'Aangepaste thema\'s veranderen visuele elementen in heel Moonfin. Kies een van deze opties die bij uw stijl past.';

  @override
  String get keyboardStyle => 'Toetsenbordstijl';

  @override
  String get keyboardStyleDescription =>
      'Systeemeigen gebruikt het eigen toetsenbord van je tv. Klassiek is het originele Moonfin-toetsenbord. Glas is een matglazen paneel met grotere toetsen. Vastgezet vult de onderkant van het scherm en laat boven de toetsen zien wat je typt.';

  @override
  String get keyboardStyleNative => 'Systeemeigen';

  @override
  String get keyboardStyleClassic => 'Klassiek';

  @override
  String get keyboardStyleGlass => 'Glas';

  @override
  String get keyboardStyleDocked => 'Vastgezet';

  @override
  String get keyboardSpace => 'spatie';

  @override
  String get keyboardHoldForAccents => 'ingedrukt houden voor accenten';

  @override
  String get keyboardClose => 'sluiten';

  @override
  String get controller => 'Controller';

  @override
  String get gamepadNavigation => 'Gamepad-navigatie';

  @override
  String get gamepadNavigationDescription =>
      'Laat een aangesloten gamecontroller de focus verplaatsen en items selecteren';

  @override
  String get themeMoonfin => 'Moonfin';

  @override
  String get themeMoonfinSubtitle => 'De originele, schone Moonfin-standaard.';

  @override
  String get themeNeonPulse => 'Neonpuls';

  @override
  String get themeNeonPulseSubtitle =>
      'Synthwave-stijl met magenta gloed, cyaan tekst en sterker chroomcontrast';

  @override
  String get themeGlass => 'Glas';

  @override
  String get themeGlassSubtitle =>
      'Liquid glass-styling met een zwevende gradiëntachtergrond, matglazen oppervlakken en een Apple-blauw accent';

  @override
  String get theme8BitHero => '8-bit Hero';

  @override
  String get theme8BitHeroSubtitle =>
      'Retro pixelart-styling met een stevig palet, blokkerige randen, harde slagschaduwen en een pixellettertype';

  @override
  String get embyConnectSignInSubtitle =>
      'Meld u aan met uw Emby Connect-account';

  @override
  String get emailOrUsername => 'E-mail of gebruikersnaam';

  @override
  String get selectAServer => 'Selecteer een server';

  @override
  String get tryAgain => 'Probeer het opnieuw';

  @override
  String get noLinkedServers =>
      'Er zijn geen servers gekoppeld aan dit Emby Connect-account';

  @override
  String get invalidEmbyConnectCredentials =>
      'Ongeldige Emby Connect-inloggegevens';

  @override
  String get invalidEmbyConnectLogin =>
      'Ongeldige Emby Connect-gebruikersnaam of wachtwoord';

  @override
  String get embyConnectExchangeNotSupported =>
      'Server ondersteunt geen Emby Connect-uitwisseling';

  @override
  String get embyConnectNetworkError =>
      'Netwerkfout tijdens het verbinden met Emby Connect of de geselecteerde server';

  @override
  String get signInWithPlex => 'Inloggen met Plex';

  @override
  String get plexLinkInstructions =>
      'Ga op een willekeurig apparaat naar plex.tv/link en voer deze code in';

  @override
  String get plexOpenLink => 'plex.tv/link openen';

  @override
  String get plexWaitingForApproval => 'Wachten tot je de code goedkeurt...';

  @override
  String get plexSignInWithPassword => 'Inloggen met een wachtwoord';

  @override
  String get plexVerificationCode => 'Verificatiecode';

  @override
  String get plexNoServers => 'Geen Plex-servers gevonden op dit account';

  @override
  String get loadingLinkedServers => 'Gekoppelde servers laden...';

  @override
  String get connectingToServerEllipsis => 'Verbinding maken met server...';

  @override
  String get noReachableAddress => 'Er is geen bereikbaar adres opgegeven';

  @override
  String get invalidServerExchangeResponse =>
      'Ongeldig antwoord van serveruitwisselingseindpunt';

  @override
  String unableToConnectTo(String target) {
    return 'Kan geen verbinding maken met $target';
  }

  @override
  String get exitApp => 'Moonfin verlaten?';

  @override
  String get exitAppConfirmation => 'Weet u zeker dat u wilt afsluiten?';

  @override
  String get exit => 'Afsluiten';

  @override
  String get gameMenu => 'Menu';

  @override
  String get gamePaused => 'Gepauzeerd';

  @override
  String get gameSaveState => 'Status opslaan';

  @override
  String get games => 'Games';

  @override
  String get gameLoadState => 'Status laden';

  @override
  String get gameFastForward => 'Vooruitspoelen';

  @override
  String get gameOrientation => 'Game-oriëntatie';

  @override
  String get gameOrientationSubtitle =>
      'Schermstand tijdens het spelen van games';

  @override
  String get landscape => 'Liggend';

  @override
  String get portrait => 'Staand';

  @override
  String get gameEmulatorSettings => 'Emulatorinstellingen';

  @override
  String get gameNoCoreOptions => 'Deze core heeft geen aanpasbare opties.';

  @override
  String get gameHoldToOpenMenu => 'Houd ingedrukt om het menu te openen';

  @override
  String get gameKeepPlaying => 'Verder spelen';

  @override
  String get gameSaveAndExit => 'Opslaan en afsluiten';

  @override
  String get gameExitGame => 'Game afsluiten';

  @override
  String get gameSavingBeforeExit => 'Opslaan…';

  @override
  String get gameSaveFailedStillPlaying =>
      'Status kon niet worden opgeslagen. De game loopt door.';

  @override
  String get gamePlaybackUnsupported =>
      'Games afspelen wordt op dit apparaat nog niet ondersteund.';

  @override
  String get noHomeRowsLoaded => 'Er konden geen startrijen worden geladen';

  @override
  String get noHomeRowsHint =>
      'Probeer actieve startgedeelten te vernieuwen of te verminderen.';

  @override
  String get retryHomeRows => 'Probeer de startrijen opnieuw';

  @override
  String get guide => 'Gids';

  @override
  String get recordings => 'Opnames';

  @override
  String get schedule => 'Schema';

  @override
  String get series => 'Series';

  @override
  String get noItemsFound => 'Geen artikelen gevonden';

  @override
  String get home => 'Home';

  @override
  String get browseAll => 'Blader door alles';

  @override
  String get genres => 'Genres';

  @override
  String get collectionPlaceholder => 'Hier verschijnen collectie-items';

  @override
  String get browseByLetter => 'Blader per letter';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'Alfabetisch bladeren verschijnt hier';

  @override
  String get suggestions => 'Suggesties';

  @override
  String get suggestionsPlaceholder =>
      'Voorgestelde items worden hier weergegeven';

  @override
  String get failedToLoadLibraries => 'Kan bibliotheken niet laden';

  @override
  String get noLibrariesFound => 'Geen bibliotheken gevonden';

  @override
  String get library => 'Bibliotheek';

  @override
  String get displaySettings => 'Weergave-instellingen';

  @override
  String get allGenres => 'Alle genres';

  @override
  String get noGenresFound => 'Geen genres gevonden';

  @override
  String failedToLoadFolderError(String error) {
    return 'Kan map niet laden: $error';
  }

  @override
  String get thisFolderIsEmpty => 'Deze map is leeg';

  @override
  String itemCountLabel(int count) {
    return '$count items';
  }

  @override
  String get failedToLoadFavorites => 'Kan favorieten niet laden';

  @override
  String get retry => 'Opnieuw proberen';

  @override
  String get noFavoritesYet => 'Nog geen favorieten';

  @override
  String get favorites => 'Favorieten';

  @override
  String totalCountItems(int count) {
    return '$count Items';
  }

  @override
  String get continuing => 'Loopt nog';

  @override
  String get ended => 'Beëindigd';

  @override
  String get seriesStatusUnreleased => 'Onuitgebracht';

  @override
  String get sortAndFilter => 'Sorteren en filteren';

  @override
  String get type => 'Type';

  @override
  String get sortBy => 'Sorteer op';

  @override
  String get display => 'Weergave';

  @override
  String get imageType => 'Afbeeldingstype';

  @override
  String get posterSize => 'Posterformaat';

  @override
  String get small => 'Klein';

  @override
  String get medium => 'Medium';

  @override
  String get large => 'Groot';

  @override
  String get extraLarge => 'Extra groot';

  @override
  String get uiScaleGrandparents => 'Grootouders';

  @override
  String get uiScaleGreatGrandparents => 'Overgrootouders';

  @override
  String get scrollDirection => 'Scrolrichting';

  @override
  String get scrollDirectionVertical => 'Verticaal';

  @override
  String get scrollDirectionHorizontal => 'Horizontaal';

  @override
  String libraryGenresTitle(String name) {
    return '$name — Genres';
  }

  @override
  String get views => 'Bekeken';

  @override
  String get albums => 'Albums';

  @override
  String get albumArtists => 'Albumartiesten';

  @override
  String get artists => 'Artiesten';

  @override
  String get bookmarks => 'Bladwijzers';

  @override
  String get noSavedBookmarks =>
      'Er zijn nog geen opgeslagen bladwijzers voor deze titel.';

  @override
  String get openBook => 'Boek openen';

  @override
  String get chapter => 'Hoofdstuk';

  @override
  String get page => 'Pagina';

  @override
  String get bookmark => 'Bladwijzer';

  @override
  String get justNow => 'Zojuist';

  @override
  String minutesAgo(int count) {
    return '${count}m geleden';
  }

  @override
  String hoursAgo(int count) {
    return '${count}u geleden';
  }

  @override
  String daysAgo(int count) {
    return '${count}d geleden';
  }

  @override
  String get discoverySubjects => 'Ontdekkingsonderwerpen';

  @override
  String get apply => 'Toepassen';

  @override
  String get openLink => 'Link openen';

  @override
  String get scanWithYourPhone => 'Scan met uw telefoon';

  @override
  String get audiobookGenres => 'Luisterboek-genres';

  @override
  String get scrollLeft => 'Scrol naar links';

  @override
  String get scrollRight => 'Scrol naar rechts';

  @override
  String get scrollToTop => 'Scrol naar boven';

  @override
  String get couldNotLoadGenre => 'Kan dit genre momenteel niet laden.';

  @override
  String get continueReading => 'Ga door met lezen';

  @override
  String get savedHighlights => 'Opgeslagen hoogtepunten';

  @override
  String get continueListening => 'Ga door met luisteren';

  @override
  String get listen => 'Luisteren';

  @override
  String get resume => 'Hervatten';

  @override
  String get failedToLoadLibrary => 'Kan bibliotheek niet laden';

  @override
  String get popularNow => 'Nu populair';

  @override
  String get savedForLater => 'Bewaard voor later';

  @override
  String get topListens => 'Top luistert';

  @override
  String get unreadDiscoveries => 'Ongelezen ontdekkingen';

  @override
  String get pickUpAgain => 'Opnieuw ophalen';

  @override
  String get bookHighlightsDescription =>
      'Je boeken met hoogtepunten, favorieten of leesvoortgang.';

  @override
  String get handPickedFromLibrary => 'Uitgekozen uit uw bibliotheek.';

  @override
  String get handPickedFromListeningQueue =>
      'Uitgekozen uit uw luisterwachtrij.';

  @override
  String get booksWithHighlights =>
      'Boeken met hoogtepunten, favorieten of leesvoortgang.';

  @override
  String get jumpBackNarration =>
      'Spring terug in het verhaal zonder op zoek te gaan naar je plaats.';

  @override
  String get unreadBooksReady =>
      'Ongelezen boeken klaar voor het volgende rustige uurtje.';

  @override
  String get quickAccessFavorites =>
      'Snelle toegang tot de boeken waar je steeds weer naar terugkomt.';

  @override
  String get searchAudiobooks => 'Zoek audioboeken';

  @override
  String get searchYourLibrary => 'Zoek in uw bibliotheek';

  @override
  String get pickUpStory => 'Ga verder met het verhaal waar je was gebleven';

  @override
  String get savedPlacesChapters =>
      'Je opgeslagen plaatsen en onvoltooide hoofdstukken';

  @override
  String authorsCount(int count) {
    return '$count auteurs';
  }

  @override
  String genresCount(int count) {
    return '$count genres';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent% voltooid';
  }

  @override
  String get readyWhenYouAre => 'Klaar wanneer jij dat bent';

  @override
  String get details => 'Details';

  @override
  String get listeningRoom => 'Luisterkamer';

  @override
  String get bookmarksAndProgress => 'Bladwijzers en voortgang';

  @override
  String titlesArrangedForBrowsing(int count) {
    return '$count titels, geordend om lezend te bladeren.';
  }

  @override
  String get titles => 'Titels';

  @override
  String get allTitles => 'Alle titels';

  @override
  String get authors => 'Auteurs';

  @override
  String get browseByAuthor => 'Blader op auteur';

  @override
  String get browseByGenre => 'Blader op genre';

  @override
  String get discover => 'Ontdekken';

  @override
  String get noBookmarkedItems => 'Er zijn nog geen items met bladwijzers';

  @override
  String get nothingMatchesSection =>
      'Er is nog niets dat overeenkomt met deze sectie. Probeer een ander tabblad of kom terug nadat de bibliotheeksynchronisatie is voltooid.';

  @override
  String get audiobooks => 'Luisterboeken';

  @override
  String noLabelFound(String label) {
    return '$label niet gevonden';
  }

  @override
  String get folder => 'Map';

  @override
  String get filters => 'Filters';

  @override
  String get readingStatus => 'Leesstatus';

  @override
  String get playedStatus => 'Afgespeelde status';

  @override
  String get readStatus => 'Lezen';

  @override
  String get watched => 'Bekeken';

  @override
  String get unread => 'Ongelezen';

  @override
  String get unwatched => 'Niet bekeken';

  @override
  String get seriesStatus => 'Seriestatus';

  @override
  String get allLibraries => 'Alle bibliotheken';

  @override
  String get books => 'Boeken';

  @override
  String get latestBooks => 'Nieuwste boeken';

  @override
  String get latestAudiobooks => 'Nieuwste luisterboeken';

  @override
  String get latestComics => 'Nieuwste strips';

  @override
  String get comics => 'Strips';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count boeken',
      one: '1 boek',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'Boek';

  @override
  String get bookFormatAudiobook => 'Luisterboek';

  @override
  String get bookFormatComic => 'Strip';

  @override
  String get noBooksFound => 'Er zijn geen boeken gevonden voor deze auteur.';

  @override
  String get noBooksFoundDescription =>
      'Deze bibliotheek bevat nog geen boeken, luisterboeken of strips.';

  @override
  String bookPercentRead(int percent) {
    return '$percent% gelezen';
  }

  @override
  String bookTimeLeft(String time) {
    return 'Nog $time';
  }

  @override
  String get bookHeroRead => 'Lezen';

  @override
  String get bookHeroListen => 'Luisteren';

  @override
  String get author => 'Auteur';

  @override
  String get unknownAuthor => 'Onbekende auteur';

  @override
  String get uncategorized => 'Niet gecategoriseerd';

  @override
  String get overview => 'Overzicht';

  @override
  String get noLibrivoxDescription =>
      'Er is nog geen beschrijving gegeven door LibriVox voor deze titel.';

  @override
  String get readers => 'Lezers';

  @override
  String get openLinks => 'Koppelingen openen';

  @override
  String get librivoxPage => 'LibriVox-pagina';

  @override
  String get internetArchive => 'Internetarchief';

  @override
  String get rssFeed => 'RSS-feed';

  @override
  String get downloadZip => 'Download als Zip';

  @override
  String sectionCountLabel(int count) {
    return '$count secties';
  }

  @override
  String firstPublished(int year) {
    return 'Eerste uitgave $year';
  }

  @override
  String get noOpenLibraryOverview =>
      'Er is nog geen overzicht beschikbaar vanaf Open Library voor deze titel.';

  @override
  String get subjects => 'Onderwerpen';

  @override
  String get all => 'Alle';

  @override
  String booksCount(int count) {
    return '$count boeken';
  }

  @override
  String get couldNotLoadSubject => 'Kan dit onderwerp nu niet laden.';

  @override
  String get audiobookDetails => 'Luisterboekdetails';

  @override
  String authorsCountTitle(int count) {
    return '$count Auteurs';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count audioboeken',
      one: '1 audioboek',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'Tracklijst';

  @override
  String get itemListPlaceholder => 'De itemlijst verschijnt hier';

  @override
  String get failedToLoad => 'Kan niet laden';

  @override
  String get delete => 'Verwijderen';

  @override
  String get save => 'Opslaan';

  @override
  String get moreLikeThis => 'Meer zoals dit';

  @override
  String get castAndCrew => 'Cast & Crew';

  @override
  String get collection => 'Verzameling';

  @override
  String get episodes => 'Afleveringen';

  @override
  String get nextUp => 'Volgende';

  @override
  String get seasons => 'Seizoenen';

  @override
  String get chapters => 'Hoofdstukken';

  @override
  String get features => 'Functies';

  @override
  String get movies => 'Films';

  @override
  String get musicVideos => 'Videoclips';

  @override
  String get other => 'Ander';

  @override
  String get discography => 'Discografie';

  @override
  String get similarArtists => 'Soortgelijke artiesten';

  @override
  String get tableOfContents => 'Inhoudsopgave';

  @override
  String get tracklist => 'Tracklijst';

  @override
  String discNumber(int number) {
    return 'Schijf $number';
  }

  @override
  String get biography => 'Biografie';

  @override
  String get authorDetails => 'Auteurgegevens';

  @override
  String get noOverviewAvailable =>
      'Er is nog geen overzicht beschikbaar voor deze titel.';

  @override
  String get noBiographyAvailable =>
      'Er is geen biografie beschikbaar van deze auteur.';

  @override
  String get unableToLoadAuthorDetails =>
      'Kan auteursgegevens momenteel niet laden.';

  @override
  String published(int year) {
    return 'Uitgegeven in $year';
  }

  @override
  String get publicationDateUnknown => 'Datum van publicatie onbekend';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count seizoenen',
      one: '1 seizoen',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return 'Eindigt om $time';
  }

  @override
  String get items => 'Items';

  @override
  String get extras => 'Extra\'s';

  @override
  String get additionalParts => 'Extra delen';

  @override
  String get behindTheScenes => 'Achter de schermen';

  @override
  String get deletedScenes => 'Verwijderde scènes';

  @override
  String get featurettes => 'Featurettes';

  @override
  String get interviews => 'Interviews';

  @override
  String get scenes => 'Scènes';

  @override
  String get shorts => 'Korte films';

  @override
  String get trailers => 'Trailers';

  @override
  String timeRemaining(String time) {
    return 'Nog $time';
  }

  @override
  String endsIn(String time) {
    return 'Eindigt over $time';
  }

  @override
  String get view => 'Weergave';

  @override
  String get resumeReading => 'Hervat het lezen';

  @override
  String get read => 'Lezen';

  @override
  String resumeFrom(String position) {
    return 'Hervatten vanaf $position';
  }

  @override
  String get play => 'Afspelen';

  @override
  String get startOver => 'Begin opnieuw';

  @override
  String get restart => 'Opnieuw starten';

  @override
  String get readOffline => 'Offline lezen';

  @override
  String get playOffline => 'Speel offline';

  @override
  String get audio => 'Audio';

  @override
  String get subtitles => 'Ondertitels';

  @override
  String get version => 'Versie';

  @override
  String get cast => 'Casten';

  @override
  String get castMembers => 'Cast';

  @override
  String get trailer => 'Trailer';

  @override
  String get finished => 'Afgerond';

  @override
  String get favorited => 'Favoriet';

  @override
  String get favorite => 'Favoriet';

  @override
  String get playlist => 'Afspeellijst';

  @override
  String get downloaded => 'Gedownload';

  @override
  String get finalizingDownload => 'Afronden…';

  @override
  String get queuedDownload => 'In de wachtrij';

  @override
  String queuedMoreCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nog $count in de wachtrij',
      one: 'Nog 1 in de wachtrij',
    );
    return '$_temp0';
  }

  @override
  String get downloadAll => 'Alles downloaden';

  @override
  String get download => 'Downloaden';

  @override
  String get deleteDownloaded => 'Downloads verwijderen';

  @override
  String get goToSeries => 'Ga naar Serie';

  @override
  String get goToAlbum => 'Ga naar Album';

  @override
  String get goToArtist => 'Ga naar Artiest';

  @override
  String get goToAlbumOrArtist => 'Ga naar album of artiest';

  @override
  String get editMetadata => 'Metagegevens bewerken';

  @override
  String get less => 'Minder';

  @override
  String get more => 'Meer';

  @override
  String get deleteItem => 'Item verwijderen';

  @override
  String get deletePlaylist => 'Afspeellijst verwijderen';

  @override
  String get deletePlaylistMessage =>
      'Deze afspeellijst van de server verwijderen?';

  @override
  String get deleteItemMessage => 'Dit item van de server verwijderen?';

  @override
  String get failedToDeletePlaylist => 'Kan afspeellijst niet verwijderen';

  @override
  String get failedToDeleteItem => 'Kan item niet verwijderen';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'De verwijdering is mislukt met de volgende foutmelding: $error';
  }

  @override
  String get renamePlaylist => 'Hernoem de afspeellijst';

  @override
  String get playlistName => 'Naam van afspeellijst';

  @override
  String get deleteDownloadedAlbum => 'Verwijder het gedownloade album';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return 'Gedownloade nummers voor \"$title\" verwijderen?';
  }

  @override
  String get downloadedTracksDeleted => 'Gedownloade nummers verwijderd';

  @override
  String get downloadedTracksDeleteFailed =>
      'Sommige gedownloade nummers konden niet worden verwijderd';

  @override
  String get noTracksLoaded => 'Er zijn geen nummers geladen';

  @override
  String noItemsLoaded(String itemLabel) {
    return 'Geen $itemLabel geladen';
  }

  @override
  String downloadingTitle(String title, int count) {
    return '$title downloaden ($count items)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'Weet u zeker dat u \"$name\" van de server wilt verwijderen? Deze actie kan niet ongedaan worden gemaakt.';
  }

  @override
  String get itemDeleted => 'Item verwijderd';

  @override
  String get noPlayableTrailerFound => 'Geen afspeelbare trailer gevonden.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'Niet-ondersteund boekformaat: .$extension';
  }

  @override
  String get audioTrack => 'Audiotrack';

  @override
  String get noOtherAudioTracks => 'Geen andere audiotracks';

  @override
  String get subtitleTrack => 'Ondertiteltrack';

  @override
  String get none => 'Geen';

  @override
  String get downloadSubtitlesLabel => 'Ondertitels downloaden...';

  @override
  String get searchOpenSubtitlesPlugin =>
      'Zoek met behulp van de OpenSubtitles-plug-in';

  @override
  String get downloadSubtitles => 'Ondertitels downloaden';

  @override
  String get searchingSubtitles => 'Naar ondertitels aan het zoeken…';

  @override
  String get fetchingSubtitles => 'Ondertiteling ophalen';

  @override
  String get downloadingSubtitle => 'Ondertitels downloaden…';

  @override
  String get selectedSubtitleInvalid =>
      'De geselecteerde ondertitel is ongeldig.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'Ondertitel gedownload en geselecteerd: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'Ondertitel gedownload. Het kan even duren voordat Jellyfin het item vernieuwt.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return 'Geen externe ondertitels gevonden voor $language.';
  }

  @override
  String get selectVersion => 'Selecteer Versie';

  @override
  String versionNumber(int number) {
    return 'Versie $number';
  }

  @override
  String get downloadAllQuality => 'Alles downloaden - Kwaliteit';

  @override
  String get downloadQuality => 'Kwaliteit downloaden';

  @override
  String get downloadQualityHigh => 'Hoog';

  @override
  String get downloadQualityMedium => 'Medium';

  @override
  String get downloadQualityLow => 'Laag';

  @override
  String get downloadQualityMobile => 'Mobiel';

  @override
  String get originalFileNoReencoding => 'Origineel bestand, geen hercodering';

  @override
  String get originalFilesNoReencoding =>
      'Originele bestanden, geen hercodering';

  @override
  String get noEpisodesLoaded => 'Er zijn geen afleveringen geladen';

  @override
  String get downloadScopeTitle => 'Kies wat je wilt downloaden';

  @override
  String get downloadAllEpisodes => 'Alle afleveringen';

  @override
  String get downloadUnwatchedEpisodes => 'Alle niet-bekeken afleveringen';

  @override
  String get downloadAllMovies => 'Alle films';

  @override
  String get downloadUnwatchedMovies => 'Alle niet-bekeken films';

  @override
  String get downloadAllItems => 'Alle items';

  @override
  String get downloadUnwatchedItems => 'Alle niet-bekeken items';

  @override
  String get downloadScopeLoading => 'Items laden...';

  @override
  String get downloadScopeLoadFailed =>
      'Items om te downloaden konden niet worden geladen';

  @override
  String downloadEstimateTotal(String size) {
    return '~$size in totaal';
  }

  @override
  String downloadBytesOfTotal(String received, String total) {
    return '$received van $total';
  }

  @override
  String downloadSpeed(String speed) {
    return '$speed/s';
  }

  @override
  String downloadSizeTotal(String size) {
    return '$size in totaal';
  }

  @override
  String downloadEstimateUnknownCount(int count) {
    return '$count onbekend';
  }

  @override
  String downloadingItem(String name, String quality) {
    return '$name downloaden ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'Verwijder gedownloade bestanden';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return 'Lokale bestanden voor $typeLabel verwijderen?\n\nDit maakt opslagruimte vrij. U kunt ze later opnieuw downloaden.';
  }

  @override
  String get downloadedFilesDeleted => 'Gedownloade bestanden verwijderd';

  @override
  String get failedToDeleteFiles => 'Kan bestanden niet verwijderen';

  @override
  String get deleteFiles => 'Bestanden verwijderen';

  @override
  String get director => 'REGISSEUR';

  @override
  String get starring => 'Met in de hoofdrol';

  @override
  String get directors => 'REGISSEURS';

  @override
  String get writer => 'SCHRIJVER';

  @override
  String get writers => 'SCHRIJVERS';

  @override
  String get episodeDirector => 'Afleveringsregisseur';

  @override
  String episodeDirectorWithRole(String role) {
    return '$role (Afleveringsregisseur)';
  }

  @override
  String get episodeWriter => 'Afleveringsschrijver';

  @override
  String episodeWriterWithRole(String role) {
    return '$role (Afleveringsschrijver)';
  }

  @override
  String get guestStar => 'Gastrol';

  @override
  String guestStarWithRole(String role) {
    return '$role (Gastrol)';
  }

  @override
  String get studio => 'STUDIO';

  @override
  String studioMoreCount(int count) {
    return '+$count meer';
  }

  @override
  String totalEpisodes(int count) {
    return '$count Afleveringen';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return 'Aflevering $number';
  }

  @override
  String chapterNumber(int number) {
    return 'Hoofdstuk $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nummers',
      one: '1 nummer',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hoofdstukken',
      one: '1 hoofdstuk',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'Geboren $date';
  }

  @override
  String died(String date) {
    return 'Overleden $date';
  }

  @override
  String age(int age) {
    return 'Leeftijd $age';
  }

  @override
  String get showLess => 'Toon minder';

  @override
  String get readMore => 'Lees meer';

  @override
  String get shuffle => 'Willekeurig';

  @override
  String get shuffleAll => 'Shuffle alles';

  @override
  String get shuffleAllMusic => 'Alle muziek willekeurig afspelen';

  @override
  String get carSignInPrompt => 'Meld u aan bij Moonfin op uw telefoon';

  @override
  String get carServerUnreachable => 'Kan uw server niet bereiken';

  @override
  String get carListenNow => 'Luister nu';

  @override
  String get carRecentlyPlayed => 'Recent afgespeeld';

  @override
  String get carInstantMix => 'Directe mix';

  @override
  String downloadsCount(int count) {
    return '$count downloads';
  }

  @override
  String get perfectMatch => 'Perfecte wedstrijd';

  @override
  String get aiTranslated => 'AI-vertaald';

  @override
  String get machineTranslated => 'Machine-vertaald';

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
    return 'Voor $action van externe ondertitels is de Jellyfin-machtiging voor ondertitelbeheer vereist voor deze gebruiker.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'Dit item kon niet op de server worden gevonden voor $action van externe ondertitels.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return '$action van externe ondertitels mislukt: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return '$action van externe ondertitels mislukt (HTTP $status).';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'Kan externe ondertitels niet $action.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return 'alle gedownloade afleveringen van \"$name\"';
  }

  @override
  String get deleteSeasonFiles =>
      'alle gedownloade afleveringen van dit seizoen';

  @override
  String get stillWatching => 'Nog steeds aan het kijken?';

  @override
  String get unableToLoadTrailerStream => 'Kan trailerstream niet laden.';

  @override
  String get trailerTimedOut =>
      'Er is een time-out opgetreden tijdens het laden van de trailer.';

  @override
  String get playbackFailedForTrailer =>
      'Het afspelen van deze trailer is mislukt.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'Casten is niet beschikbaar tijdens offline afspelen.';

  @override
  String castActionFailed(String label, String error) {
    return 'Actie $label mislukt: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'Kan castvolume niet instellen: $error';
  }

  @override
  String castControlsTitle(String label) {
    return '$label-bediening';
  }

  @override
  String get deviceVolume => 'Apparaatvolume';

  @override
  String get unavailable => 'Niet beschikbaar';

  @override
  String get pause => 'Pauzeren';

  @override
  String get syncPosition => 'Synchroniseer positie';

  @override
  String stopCast(String label) {
    return '$label stoppen';
  }

  @override
  String get playerQueue => 'Afspeelwachtrij';

  @override
  String get playerPreviousQueueItem => 'Vorig item in wachtrij';

  @override
  String get playerNextQueueItem => 'Volgend item in wachtrij';

  @override
  String get queueIsEmpty => 'Wachtrij is leeg';

  @override
  String trackNumber(int number) {
    return 'Nummer $number';
  }

  @override
  String get remotePlayback => 'Afspelen op afstand';

  @override
  String get castingToGoogleCast => 'Casten naar Google Cast';

  @override
  String get castingViaAirPlay => 'Casten via AirPlay';

  @override
  String get castingViaDlna => 'Casten via DLNA';

  @override
  String secondsCount(int seconds) {
    return '$seconds seconden';
  }

  @override
  String get longPressToUnlock => 'Lang indrukken om te ontgrendelen';

  @override
  String get off => 'Uit';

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
  String get audioDelay => 'Audiovertraging';

  @override
  String delayMinusMs(int value) {
    return '-${value}ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+${value}ms';
  }

  @override
  String get subtitleDelay => 'Ondertitelvertraging';

  @override
  String get reset => 'Resetten';

  @override
  String get unknown => 'Onbekend';

  @override
  String get unknownSize => 'Onbekende grootte';

  @override
  String get unknownCodec => 'Onbekende codec';

  @override
  String get playbackInformation => 'Afspeelinformatie';

  @override
  String get showMpvStats => 'mpv-statistieken tonen (Shift+I)';

  @override
  String get hideMpvStats => 'mpv-statistieken verbergen (Shift+I)';

  @override
  String get showPlaybackStats => 'Afspeelstatistieken tonen';

  @override
  String get hidePlaybackStats => 'Afspeelstatistieken verbergen';

  @override
  String get playbackStatsNetworkActivity => 'Netwerkactiviteit';

  @override
  String get playbackStatsBufferHealth => 'Bufferstatus';

  @override
  String get playbackStatsBufferMemory => 'Buffergeheugen';

  @override
  String get playbackStatsRebuffers => 'Herbufferingen';

  @override
  String get keyboardShortcutsTitle => 'Sneltoetsen';

  @override
  String get keyboardShortcutsSubtitle =>
      'Toetsen voor de app, videospeler en reader';

  @override
  String get keyboardShortcutsPlayerHint =>
      'Druk op ? of F1 terwijl een video speelt om deze lijst te bekijken zonder de speler te verlaten.';

  @override
  String get keyboardShortcutsSectionApp => 'Overal';

  @override
  String get keyboardShortcutsSectionAppScope => 'Op elk scherm';

  @override
  String get keyboardShortcutsSectionPlayer => 'Videospeler';

  @override
  String get keyboardShortcutsSectionPlayerScope =>
      'Terwijl een video openstaat, afspeelt of is gepauzeerd';

  @override
  String get keyboardShortcutsSectionReader => 'Boek- en stripreader';

  @override
  String get keyboardShortcutsSectionReaderScope =>
      'Tijdens het lezen van een boek of strip';

  @override
  String get keyNameArrowKeys => 'Pijltoetsen';

  @override
  String get keyNameSpace => 'Spatie';

  @override
  String get keyNameEnter => 'Enter';

  @override
  String get keyNameEsc => 'Esc';

  @override
  String get keyNameBackspace => 'Backspace';

  @override
  String get keyNameDelete => 'Verwijderen';

  @override
  String get keyNamePageUp => 'Page Up';

  @override
  String get keyNamePageDown => 'Page Down';

  @override
  String get keyNameHome => 'Home';

  @override
  String get keyNameEnd => 'Einde';

  @override
  String get keyNameShift => 'Shift';

  @override
  String get keyNameCtrl => 'Ctrl';

  @override
  String get keyNameAlt => 'Alt';

  @override
  String get keyNameScrollWheel => 'Scrollwiel';

  @override
  String get shortcutMoveFocus => 'Tussen items navigeren';

  @override
  String get shortcutActivate => 'Geselecteerd item openen';

  @override
  String get shortcutGoBack => 'Teruggaan';

  @override
  String get shortcutToggleFullscreen => 'Volledig scherm aan of uit';

  @override
  String get shortcutQuit => 'Moonfin afsluiten';

  @override
  String get shortcutPlayPause => 'Afspelen of pauzeren';

  @override
  String get shortcutShowControlsOrPlayPause =>
      'Bediening tonen, of afspelen/pauzeren indien zichtbaar';

  @override
  String get shortcutSeekBack =>
      'Terugspoelen (ingedrukt houden voor grotere sprongen)';

  @override
  String get shortcutSeekForward =>
      'Vooruitspoelen (ingedrukt houden voor grotere sprongen)';

  @override
  String get shortcutVolumeUp => 'Volume omhoog';

  @override
  String get shortcutVolumeDown => 'Volume omlaag';

  @override
  String get shortcutMute => 'Geluid dempen of inschakelen';

  @override
  String get shortcutToggleSubtitles => 'Ondertiteling aan of uit';

  @override
  String get shortcutSlower => 'Vertragen';

  @override
  String get shortcutFaster => 'Versnellen';

  @override
  String get shortcutPlaybackInfo => 'Afspeelinformatie tonen';

  @override
  String get shortcutMpvStats => 'mpv-statistieken aan of uit';

  @override
  String get shortcutRecropBlackBars => 'Zwarte balken opnieuw bijsnijden';

  @override
  String get shortcutLeaveFullscreenOrStop =>
      'Volledig scherm verlaten, of stoppen buiten volledig scherm';

  @override
  String get shortcutHideControls => 'Bediening verbergen';

  @override
  String get shortcutStopPlayback => 'Afspelen stoppen';

  @override
  String get shortcutNextItem => 'Volgend item';

  @override
  String get shortcutPreviousItem => 'Vorig item';

  @override
  String get shortcutSkipSegment =>
      'Intro of aftiteling overslaan wanneer beschikbaar';

  @override
  String get shortcutShowShortcuts => 'Deze lijst tonen';

  @override
  String get shortcutNextPage => 'Volgende pagina';

  @override
  String get shortcutPreviousPage => 'Vorige pagina';

  @override
  String get shortcutScrollPage => 'Door de pagina scrollen (e-books)';

  @override
  String get shortcutFirstPage => 'Eerste pagina, of begin van hoofdstuk';

  @override
  String get shortcutLastPage => 'Laatste pagina, of einde van hoofdstuk';

  @override
  String get shortcutZoom => 'In- of uitzoomen (strips)';

  @override
  String get shortcutResetZoom => 'Zoom herstellen (strips)';

  @override
  String get playback => 'Afspelen';

  @override
  String get playMethod => 'Speelmethode';

  @override
  String get directPlay => 'Direct afspelen';

  @override
  String get directStream => 'Directe stroom';

  @override
  String get transcoding => 'Transcoderen';

  @override
  String get transcodeReasons => 'Redenen voor transcoderen';

  @override
  String get player => 'Speler';

  @override
  String get container => 'Houder';

  @override
  String get bitrate => 'Bitsnelheid';

  @override
  String get video => 'Video';

  @override
  String get resolution => 'Oplossing';

  @override
  String get hdr => 'HDR';

  @override
  String get videoRenderer => 'Videorenderer';

  @override
  String get videoRendererDescription =>
      'Eigen venster zorgt voor de vloeiendste weergave en stuurt HDR ongewijzigd naar het scherm. Probeer een andere optie als de video niet goed werkt.';

  @override
  String get videoRendererNativeWindow => 'Eigen venster (aanbevolen)';

  @override
  String get videoRendererNativeHdrOnly => 'Eigen venster alleen voor HDR';

  @override
  String get videoRendererInApp => 'In-app (verouderd)';

  @override
  String get track => 'Nummer';

  @override
  String get channels => 'Kanalen';

  @override
  String get format => 'Formaat';

  @override
  String get external => 'Extern';

  @override
  String get embedded => 'Ingebed';

  @override
  String castSessionError(String protocol) {
    return 'Fout in $protocol-sessie';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'Kan boekgegevens niet laden: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'EPUB-rendering in-app is nog niet beschikbaar op dit platform.';

  @override
  String get bookReadingUnavailableTitle =>
      'Boeken kunnen niet worden gelezen op Apple TV';

  @override
  String get bookReadingUnavailableMessage =>
      'Open dit in Moonfin op een telefoon, tablet of computer om het te lezen. Luisterboeken worden hier nog wel afgespeeld.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'Dit formaat (.$extension) kan nog niet in de app worden weergegeven.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'Ingebedde documentweergave is niet beschikbaar op dit platform.';

  @override
  String get couldNotOpenExternalViewer => 'Kan externe viewer niet openen.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'Kan de ingebouwde lezer niet openen: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'Er is al een bladwijzer opgeslagen bij $label.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'Bladwijzer toegevoegd: $label';
  }

  @override
  String get noBookmarksYet =>
      'Nog geen bladwijzers.\nTik tijdens het lezen op het bladwijzerpictogram om uw positie op te slaan.';

  @override
  String get noTableOfContentsAvailable => 'Geen inhoudsopgave beschikbaar';

  @override
  String pageLabel(int number) {
    return 'Pagina $number';
  }

  @override
  String get position => 'Positie';

  @override
  String get bookReader => 'Boeklezer';

  @override
  String formatExtension(String extension) {
    return 'Formaat: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent% gelezen';
  }

  @override
  String get updating => 'Updaten...';

  @override
  String get markUnread => 'Markeer als ongelezen';

  @override
  String get markAsRead => 'Markeer als gelezen';

  @override
  String get reloadReader => 'Laad Lezer opnieuw';

  @override
  String get noPagesFound => 'Geen pagina\'s gevonden.';

  @override
  String get failedToDecodePageImage =>
      'Kan de paginaafbeelding niet decoderen.';

  @override
  String resetZoom(String zoom) {
    return 'Zoom herstellen (${zoom}x)';
  }

  @override
  String get singlePage => 'Enkele pagina';

  @override
  String get twoPageSpread => 'Twee pagina\'s verspreid';

  @override
  String get addBookmark => 'Voeg bladwijzer toe';

  @override
  String get bookmarksEllipsis => 'Bladwijzers...';

  @override
  String get markedAsRead => 'Gemarkeerd als gelezen';

  @override
  String get markedAsUnread => 'Gemarkeerd als ongelezen';

  @override
  String failedToUpdateReadState(String error) {
    return 'Kan leesstatus niet bijwerken: $error';
  }

  @override
  String get themeSystem => 'Thema: Systeem';

  @override
  String get themeLight => 'Thema: Licht';

  @override
  String get themeDark => 'Thema: Donker';

  @override
  String get themeSepia => 'Thema: Sepia';

  @override
  String get invertColorsFixedLayout => 'Kleuren omkeren (vaste lay-out)';

  @override
  String get invertColorsPdf => 'Kleuren omkeren (PDF)';

  @override
  String get preparingInAppReader => 'In-app-lezer voorbereiden...';

  @override
  String get pdfDataNotAvailable => 'PDF-gegevens niet beschikbaar.';

  @override
  String get readerFallbackModeActive => 'Lezer fallback-modus actief';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'Dit platform kan de ingesloten documentengine voor $extension-bestanden niet uitvoeren.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'Gebruik Reader opnieuw laden nadat u bent overgeschakeld naar een ondersteund platformdoel (Android, iOS, macOS).';

  @override
  String get openExternally => 'Extern openen';

  @override
  String get noEpubChaptersFound => 'Geen EPUB-hoofdstukken gevonden.';

  @override
  String get readerNotReady => 'Lezer niet klaar.';

  @override
  String get seriesRecordings => 'Serie opnames';

  @override
  String get now => 'Nu';

  @override
  String get sports => 'Sport';

  @override
  String get news => 'Nieuws';

  @override
  String get kids => 'Kinderen';

  @override
  String get premiere => 'Première';

  @override
  String get guideRepeatBadge => 'Herhalen';

  @override
  String get guideTimeline => 'Gids Tijdlijn';

  @override
  String failedToLoadGuide(String error) {
    return 'Kan gids niet laden: $error';
  }

  @override
  String get noChannelsFound => 'Geen kanalen gevonden';

  @override
  String get noProgramData => 'Geen programmagegevens';

  @override
  String get liveBadge => 'LIVE';

  @override
  String get liveTvJumpToLive => 'Naar live';

  @override
  String guideNextProgram(String time, String title) {
    return 'Straks: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return 'Nog ${minutes}m';
  }

  @override
  String guideHoursLeft(int hours) {
    return 'Nog ${hours}u';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return 'Nog ${hours}u ${minutes}m';
  }

  @override
  String get movie => 'Film';

  @override
  String get removedFromFavoriteChannels => 'Verwijderd uit favoriete kanalen';

  @override
  String get addedToFavoriteChannels => 'Toegevoegd aan favoriete kanalen';

  @override
  String get failedToUpdateFavoriteChannel =>
      'Kan favoriete kanaal niet updaten';

  @override
  String get unfavoriteChannel => 'Onfavoriet kanaal';

  @override
  String get favoriteChannel => 'Favoriete kanaal';

  @override
  String get record => 'Opnemen';

  @override
  String nextSeriesRecording(String dateTime) {
    return 'Volgende serie-opname: $dateTime';
  }

  @override
  String get noUpcomingSeriesRecording =>
      'De serie-opname is ingepland, maar de gids bevat geen aankomende afleveringen';

  @override
  String get seriesRecordingSkipsShowing =>
      'De serieopname slaat deze uitzending over';

  @override
  String get seriesRecordingEpisodesQuestion =>
      'Welke afleveringen wil je opnemen?';

  @override
  String get seriesRecordingAllEpisodes => 'Alle afleveringen';

  @override
  String get seriesRecordingAllEpisodesDescription =>
      'Elke uitzending, inclusief herhalingen';

  @override
  String get seriesRecordingNotRecordedEpisodes =>
      'Nog niet opgenomen afleveringen';

  @override
  String get seriesRecordingNotRecordedEpisodesDescription =>
      'Slaat afleveringen over die al in je bibliotheek staan en neemt elke aflevering één keer op';

  @override
  String get seriesRecordingNewEpisodesOnly => 'Alleen nieuwe afleveringen';

  @override
  String get seriesRecordingNewEpisodesOnlyDescription =>
      'Alleen eerste uitzendingen, geen herhalingen';

  @override
  String get seriesRecordingSettings => 'Serie-instellingen';

  @override
  String get seriesRecordingUpdated => 'Serie-opname bijgewerkt';

  @override
  String get failedToUpdateSeriesRecording => 'Kan serieopname niet bijwerken';

  @override
  String get recordCurrentEpisode => 'Deze aflevering opnemen';

  @override
  String get recordCurrentProgram => 'Dit programma opnemen';

  @override
  String get cancelCurrentRecording => 'Deze opname annuleren';

  @override
  String get cancelRecordingAction => 'Opname annuleren';

  @override
  String get programSetToRecord => 'Programma wordt opgenomen';

  @override
  String get recordingCancelled => 'Opname geannuleerd';

  @override
  String get unableToCreateRecording => 'Kan opname niet aanmaken';

  @override
  String get recordSeries => 'Serie opnemen';

  @override
  String get seriesSetToRecord => 'Serie wordt opgenomen';

  @override
  String get seriesRecordingCancelled => 'Serie-opname geannuleerd';

  @override
  String get unableToCreateSeriesRecording => 'Serie-opname aanmaken mislukt';

  @override
  String get watch => 'Kijken';

  @override
  String get watchChannelLive => 'Zender live kijken';

  @override
  String get liveTvWatchFromStart => 'Vanaf het begin kijken';

  @override
  String get liveTvRecordingFromStartPrompt =>
      'Dit programma wordt opgenomen, dus je kunt het vanaf het begin bekijken.';

  @override
  String get close => 'Sluiten';

  @override
  String failedToPlayChannel(String name) {
    return 'Kan $name niet afspelen';
  }

  @override
  String get playbackStreamLost =>
      'Afspelen is gestopt en kon niet worden hersteld.';

  @override
  String get playbackVideoUnsupported =>
      'Dit apparaat kan het formaat van deze video niet afspelen. Probeer een externe speler.';

  @override
  String liveReconnecting(int attempt, int total) {
    return 'Opnieuw verbinden… ($attempt van $total)';
  }

  @override
  String playerMatchingDisplayRate(String fps) {
    return 'Beeldscherm afstemmen op $fps fps…';
  }

  @override
  String get playerLoadingStream => 'Stream laden...';

  @override
  String get playerStoppingPrevious => 'Vorige weergave stoppen...';

  @override
  String get playerRestoringPosition => 'Positie herstellen...';

  @override
  String get failedToLoadRecordings => 'Kan opnamen niet laden';

  @override
  String get scheduledInNext24Hours => 'Gepland in de komende 24 uur';

  @override
  String get recentRecordings => 'Recente opnames';

  @override
  String get tvSeries => 'TV-serie';

  @override
  String get failedToLoadSchedule => 'Kan het schema niet laden';

  @override
  String get noScheduledRecordings => 'Geen geplande opnames';

  @override
  String get cancelRecording => 'Opname annuleren?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return 'Geplande opname van \"$name\" annuleren?';
  }

  @override
  String get no => 'Nee';

  @override
  String get yesCancel => 'Ja, annuleren';

  @override
  String get failedToCancelRecording => 'Kan de opname niet annuleren';

  @override
  String get failedToLoadSeriesRecordings => 'Kan serieopnamen niet laden';

  @override
  String get noSeriesRecordings => 'Geen serie-opnames';

  @override
  String get cancelSeriesRecording => 'Serie-opname annuleren';

  @override
  String get cancelSeriesRecordingQuestion => 'Serie-opname annuleren?';

  @override
  String stopRecordingName(String name) {
    return 'Opname van \"$name\" stoppen?';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'Kan de serie-opname niet annuleren';

  @override
  String get searchThisLibrary => 'Doorzoek deze bibliotheek...';

  @override
  String get searchEllipsis => 'Zoeken...';

  @override
  String noResultsForQuery(String query) {
    return 'Geen resultaten voor \"$query\"';
  }

  @override
  String searchFailedError(String error) {
    return 'Zoeken mislukt: $error';
  }

  @override
  String searchStillSearching(String sources) {
    return 'Nog aan het zoeken in $sources';
  }

  @override
  String get seerr => 'Seerr';

  @override
  String get seerrAccountType => 'Seerr-accounttype';

  @override
  String get jellyfinAccount => 'Jellyfin';

  @override
  String get localAccount => 'Lokaal';

  @override
  String get savedMedia => 'Opgeslagen media';

  @override
  String get tvShows => 'TV-programma\'s';

  @override
  String get music => 'Muziek';

  @override
  String get musicAlbums => 'Muziekalbums';

  @override
  String get noMediaInFilter => 'Geen media in dit filter';

  @override
  String get noDownloadedMediaYet => 'Nog geen gedownloade media';

  @override
  String get browseLibrary => 'Blader door de bibliotheek';

  @override
  String get deleteDownload => 'Downloaden verwijderen';

  @override
  String removeItemAndFiles(String name) {
    return '\"$name\" en de bijbehorende bestanden verwijderen?';
  }

  @override
  String tracksCount(int count) {
    return '$count nummers';
  }

  @override
  String get album => 'Album';

  @override
  String get playAlbum => 'Album afspelen';

  @override
  String failedToLoadAlbum(String error) {
    return 'Kan album niet laden: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return 'Geen gedownloade tracks gevonden voor $name.';
  }

  @override
  String get season => 'Seizoen';

  @override
  String get errorLoadingEpisodes => 'Fout bij het laden van afleveringen';

  @override
  String get noDownloadedEpisodes => 'Geen gedownloade afleveringen';

  @override
  String get deleteEpisode => 'Aflevering verwijderen';

  @override
  String removeName(String name) {
    return '\"$name\" verwijderen?';
  }

  @override
  String durationMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String seasonEpisodeLabel(int season, int episode) {
    return 'S$season A$episode';
  }

  @override
  String seasonEpisodeRangeLabel(int season, int first, int last) {
    return 'S$season:A$first-$last';
  }

  @override
  String episodeNumber(int number) {
    return 'Aflevering $number';
  }

  @override
  String episodeRangeLabel(int first, int last) {
    return 'Aflevering $first-$last';
  }

  @override
  String get seriesNotFound => 'Serie niet gevonden';

  @override
  String get errorLoadingSeries => 'Fout bij laden van serie';

  @override
  String get downloadedEpisodes => 'Gedownloade afleveringen';

  @override
  String seasonNumber(int number) {
    return 'Seizoen $number';
  }

  @override
  String seasonChip(int number) {
    return 'S$number';
  }

  @override
  String get specials => 'Speciale aanbiedingen';

  @override
  String get deleteSeason => 'Seizoen verwijderen';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return 'Alle gedownloade afleveringen in $season verwijderen?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count afleveringen',
      one: '1 aflevering',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'Opslagbeheer';

  @override
  String get storageBreakdown => 'Opslagverdeling';

  @override
  String get downloadedItems => 'Gedownloade items';

  @override
  String get activeDownloads => 'Actieve downloads';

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
    return '$used van $limit';
  }

  @override
  String get savedMediaSelectItems => 'Items selecteren';

  @override
  String get savedMediaNoDownloads => 'Nog niets opgeslagen';

  @override
  String get savedMediaNoDownloadsDetail =>
      'Downloads die je start, verschijnen hier en zijn zonder verbinding af te spelen.';

  @override
  String get savedMediaNoActiveDownloads =>
      'Er wordt momenteel niets gedownload';

  @override
  String get savedMediaNoResults =>
      'Geen downloads gevonden voor deze zoekopdracht';

  @override
  String get savedMediaPlayFromStart => 'Vanaf begin afspelen';

  @override
  String get savedMediaGoToDetails => 'Naar details';

  @override
  String get savedMediaDeleteDownload => 'Download verwijderen';

  @override
  String savedMediaDeleteSeason(String season) {
    return '$season verwijderen';
  }

  @override
  String savedMediaDeleteEpisodes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count afleveringen verwijderen',
      one: '1 aflevering verwijderen',
    );
    return '$_temp0';
  }

  @override
  String get savedMediaOpenShow => 'Serie openen';

  @override
  String get savedMediaPlayNextUnwatched =>
      'Volgende niet-bekeken aflevering afspelen';

  @override
  String get savedMediaRead => 'Lezen';

  @override
  String get savedMediaCancelDownload => 'Download annuleren';

  @override
  String get sortBySize => 'Grootte';

  @override
  String get sortByName => 'Naam';

  @override
  String get sortByDateAdded => 'Datum toegevoegd';

  @override
  String get storageLimit => 'Opslaglimiet';

  @override
  String get noLimit => 'Geen limiet';

  @override
  String get deleteAllDownloads => 'Verwijder alle downloads';

  @override
  String get deleteAllDownloadsWarning =>
      'Hiermee worden alle gedownloade mediabestanden verwijderd en dit kan niet ongedaan worden gemaakt.';

  @override
  String get deleteAll => 'Alles verwijderen';

  @override
  String get deleteSelected => 'Geselecteerde verwijderen';

  @override
  String deleteSelectedCount(int count) {
    return '$count gedownloade items verwijderen?';
  }

  @override
  String get musicAndAudiobooks => 'Muziek en audioboeken';

  @override
  String get images => 'Afbeeldingen';

  @override
  String get database => 'Database';

  @override
  String ofStorageLimit(String limit) {
    return 'van $limit limiet';
  }

  @override
  String get settings => 'Instellingen';

  @override
  String get settingsSearchHint => 'Zoekinstellingen';

  @override
  String get authentication => 'Authenticatie';

  @override
  String get autoLoginServerManagement => 'Automatisch inloggen, serverbeheer';

  @override
  String get pinCode => 'PIN-code';

  @override
  String get setUpPinCodeProtection => 'Stel pincodebeveiliging in';

  @override
  String get parentalControls => 'Ouderlijk toezicht';

  @override
  String get contentRatingRestrictions => 'Beperkingen voor inhoudsbeoordeling';

  @override
  String get bitRateResolutionBehavior => 'Bitrate, resolutie, gedrag';

  @override
  String get languageSizeAppearance => 'Taal, grootte, uiterlijk';

  @override
  String get qualityStorage => 'Kwaliteit, opslag';

  @override
  String get mediaRequestIntegration => 'Integratie van mediaverzoeken';

  @override
  String get switchServer => 'Wissel van server';

  @override
  String get signOut => 'Uitloggen';

  @override
  String get versionLicenses => 'Versie, licenties';

  @override
  String get account => 'Account';

  @override
  String get signInAndSecurity => 'Inloggen en beveiliging';

  @override
  String get administration => 'Administratie';

  @override
  String get serverSettingsUsersLibraries =>
      'Serverinstellingen, gebruikers, bibliotheken';

  @override
  String get customization => 'Maatwerk';

  @override
  String get themeAndLayout => 'Thema en lay-out';

  @override
  String get videoAndSubtitles => 'Video en ondertitels';

  @override
  String get pluginAndRequests => 'Plug-in en verzoeken';

  @override
  String get customizeAccountPlaybackInterface =>
      'Pas account-, afspeel- en interfacegedrag aan';

  @override
  String optionsCount(int count) {
    return '$count opties';
  }

  @override
  String get themeAndAppearance => 'Thema & Uiterlijk';

  @override
  String get focusBorderColor => 'Randkleur focus';

  @override
  String get focusColorThemeDefault => 'Themastandaard';

  @override
  String get watchedIndicators => 'Indicatoren bekeken';

  @override
  String get showPosterLabels => 'Posterlabels';

  @override
  String get showPosterLabelsSubtitle =>
      'Toon de labels op posters, zoals 4K of HDR.';

  @override
  String get always => 'Altijd';

  @override
  String get mixedRowsOnly => 'Alleen gemengde rijen';

  @override
  String get hideUnwatched => 'Onbewaakt verbergen';

  @override
  String get episodesOnly => 'Alleen afleveringen';

  @override
  String get never => 'Nooit';

  @override
  String get focusExpansionAnimation => 'Animatie voor focusuitbreiding';

  @override
  String get desktopUiScale => 'Desktop UI-schaal';

  @override
  String get scaleFocusedCards =>
      'Schaal gefocuste of zwevende kaarten en tegels';

  @override
  String get seriesThumbnails => 'Serieminiaturen';

  @override
  String get seriesThumbnailsDescription =>
      'Bij TV-series: gebruik afbeeldingen die overeenkomen met elke thumbnail.';

  @override
  String get homeRowInfoOverlay => 'Info-overlay voor startrij';

  @override
  String get showTitleMetadataOnHomeRows =>
      'Toon titel en metagegevens wanneer u door de startrijen bladert';

  @override
  String get clockDisplay => 'Klokweergave';

  @override
  String get inMenus => 'In Menu\'s';

  @override
  String get inVideo => 'Op video';

  @override
  String get seasonalEffects => 'Seizoenseffecten';

  @override
  String get seasonalEffectsDescription =>
      'Visuele effecten en seizoensdecoraties';

  @override
  String get loadingAnimation => 'Laadanimatie';

  @override
  String get loadingAnimationDescription =>
      'Pas de laadanimaties aan die in heel Moonfin worden gebruikt';

  @override
  String get loadingAnimationConfiguration => 'Instellingen voor laadanimatie';

  @override
  String get loadingAnimationImage => 'Afbeelding';

  @override
  String get loadingAnimationImageMoonfinLogo => 'Moonfin-logo';

  @override
  String get loadingAnimationImageSpinner => 'Spinner';

  @override
  String get loadingAnimationImageRunner => 'Hardloper';

  @override
  String get loadingAnimationImageMoonPhases => 'Maanfasen';

  @override
  String get loadingAnimationImageMoonfinPhases => 'Moonfin-fasen';

  @override
  String get loadingAnimationImageNeonfinPhases => 'Neonfin-fasen';

  @override
  String get loadingAnimationSize => 'Animatiegrootte';

  @override
  String get loadingAnimationSizeThumbnail => 'Miniatuur';

  @override
  String get loadingAnimationSizeSmall => 'Klein';

  @override
  String get loadingAnimationSizeMedium => 'Medium';

  @override
  String get loadingAnimationSizeLarge => 'Groot';

  @override
  String get loadingAnimationPosition => 'Animatiepositie';

  @override
  String get loadingAnimationPositionTopLeft => 'Linksboven';

  @override
  String get loadingAnimationPositionTopCenter => 'Middenboven';

  @override
  String get loadingAnimationPositionTopRight => 'Rechtsboven';

  @override
  String get loadingAnimationPositionMiddleLeft => 'Midden-links';

  @override
  String get loadingAnimationPositionMiddle => 'Midden';

  @override
  String get loadingAnimationPositionMiddleRight => 'Midden-rechts';

  @override
  String get loadingAnimationPositionBottomLeft => 'Linksonder';

  @override
  String get loadingAnimationPositionBottomCenter => 'Middenonder';

  @override
  String get loadingAnimationPositionBottomRight => 'Rechtsonder';

  @override
  String get loadingAnimationPositionBouncing => 'Stuiterend';

  @override
  String get loadingAnimationSpeed => 'Animatiesnelheid';

  @override
  String get loadingAnimationSpeedSlow => 'Langzaam';

  @override
  String get loadingAnimationSpeedModerate => 'Gemiddeld';

  @override
  String get loadingAnimationSpeedFast => 'Snel';

  @override
  String get loadingAnimationSpeedUltra => 'Ultra';

  @override
  String get showLoadingAnimationText => 'Tekst tonen';

  @override
  String get loadingAnimationPreview => 'Voorbeeld';

  @override
  String get snow => 'Sneeuw';

  @override
  String get fireworks => 'Vuurwerk';

  @override
  String get confetti => 'Confetti';

  @override
  String get fallingLeaves => 'Vallende bladeren';

  @override
  String get seasonalChristmas => 'Kerst';

  @override
  String get seasonalPetals => 'Lentebloesem';

  @override
  String get seasonalFireflies => 'Vuurvliegjes';

  @override
  String get seasonalHalloween => 'Halloween';

  @override
  String get seasonalDensity => 'Dichtheid';

  @override
  String get seasonalDensityLight => 'Licht';

  @override
  String get seasonalDensityNormal => 'Normaal';

  @override
  String get seasonalDensityHeavy => 'Zwaar';

  @override
  String get seasonalFollower => 'Focusvolger';

  @override
  String get seasonalFollowerDescription =>
      'Een feestelijk figuurtje, zoals de planchette van Halloween, volgt wat je selecteert op Home';

  @override
  String get seasonalFollowerPointerDescription =>
      'Een feestdagicoon, zoals de Halloween-planchette, vervangt de muisaanwijzer op Home';

  @override
  String get seasonalRow => 'Seizoensrij';

  @override
  String get seasonalRowDescription =>
      'Toon een rij met feestdagenfilms uit je bibliotheek, aangevuld met Seerr-suggesties indien beschikbaar.';

  @override
  String get seasonalRowSubtitle => 'Seizoensgebonden';

  @override
  String get seasonalRowCountry => 'Land';

  @override
  String get seasonalRowCountryAuto => 'Automatisch';

  @override
  String get countryUnitedStates => 'Verenigde Staten';

  @override
  String get countryCanada => 'Canada';

  @override
  String get seasonalRowCountryOther => 'Ander';

  @override
  String get seasonalRowHolidays => 'Feestdagen';

  @override
  String get seasonalRowHolidaysHint =>
      'Vink een feestdag uit om de bijbehorende rij te verbergen.';

  @override
  String get seasonalRowAllYear => 'Het hele jaar tonen';

  @override
  String get seasonalRowAllYearDescription =>
      'Toon ook buiten de feestdagen een feestdagenrij, met elke dag een andere aangevinkte feestdag.';

  @override
  String get holidayNewYear => 'Nieuwjaar';

  @override
  String get holidayValentines => 'Valentijnsdag';

  @override
  String get holidayEaster => 'Pasen';

  @override
  String get holidayPride => 'Pride';

  @override
  String get holidayHalloween => 'Halloween';

  @override
  String get holidayThanksgiving => 'Thanksgiving';

  @override
  String get holidayChristmas => 'Kerstfilms';

  @override
  String get holidayLunarNewYear => 'Maannieuwjaar';

  @override
  String get holidayDiwali => 'Diwali';

  @override
  String get themeMusic => 'Thema Muziek';

  @override
  String get playThemeMusicOnDetailPages =>
      'Speel themamuziek af op detailpagina\'s';

  @override
  String get themeMusicVolume => 'Themamuziekvolume';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'Themamuziek op de thuisrijen';

  @override
  String get playWhenBrowsingHomeScreen =>
      'Speel af tijdens het bladeren door het startscherm';

  @override
  String get loopThemeMusic => 'Themamuziek herhalen';

  @override
  String get loopThemeMusicSubtitle =>
      'Herhaal de track in plaats van hem één keer af te spelen';

  @override
  String get detailsBackgroundBlur => 'Details Achtergrondvervaging';

  @override
  String get detailsBackgroundOpacity => 'Achtergronddoorzichtigheid Details';

  @override
  String pixelValue(int value) {
    return '${value}px';
  }

  @override
  String get browsingBackgroundBlur =>
      'Achtergrondvervaging tijdens het browsen';

  @override
  String get maxStreamingBitrate => 'Maximale streaming-bitsnelheid';

  @override
  String get maxResolution => 'Maximale resolutie';

  @override
  String get playerZoomMode => 'Spelerzoommodus';

  @override
  String get settingsScrollWheelAction => 'Muiswiel';

  @override
  String get settingsScrollWheelActionDescription =>
      'Kies wat scrollen met het muiswiel over de video doet tijdens het afspelen.';

  @override
  String get scrollWheelActionOff => 'Uit';

  @override
  String get scrollWheelActionSeek => 'Spoelen (vooruit / achteruit)';

  @override
  String get scrollWheelActionVolume => 'Volume';

  @override
  String get playerTooltipVolume => 'Volume';

  @override
  String get fit => 'Fit';

  @override
  String get autoCrop => 'Automatisch bijsnijden';

  @override
  String get cropBlackBars => 'Zwarte balken bijsnijden';

  @override
  String get settingsCropBlackBarsDescription =>
      'Detecteer ingebakken zwarte balken nadat het afspelen start, snijd ze bij en vul het scherm. Snijd opnieuw bij via de zoomknop in de speler.';

  @override
  String get cropBlackBarsRecropInterval => 'Interval voor opnieuw bijsnijden';

  @override
  String get cropBlackBarsOnce => 'Eenmaal bij start';

  @override
  String get cropBlackBarsEverySecond => 'Elke seconde';

  @override
  String get settingsCropBlackBarsIntervalDescription =>
      'Volg wijzigingen in de beeldverhouding tijdens het afspelen.';

  @override
  String get playerRecroppingBlackBars => 'Zwarte balken opnieuw bijsnijden';

  @override
  String get playerBlackBarsCropped => 'Zwarte balken bijgesneden';

  @override
  String get playerNoBlackBarsFound => 'Geen zwarte balken gevonden';

  @override
  String get playerBlackBarsNotDetected =>
      'Kon geen zwarte balken detecteren. Probeer het opnieuw in een lichtere scène';

  @override
  String get stretch => 'Strek';

  @override
  String get refreshRateSwitching => 'Wisselen van vernieuwingsfrequentie';

  @override
  String get disabled => 'Uitgeschakeld';

  @override
  String get manual => 'Handmatig';

  @override
  String get autoDetect => 'Autodetecteren';

  @override
  String get scaleOnTv => 'Schaal op tv';

  @override
  String get scaleOnDevice => 'Schaal op apparaat';

  @override
  String get trickPlay => 'TrickPlay';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'Toon voorbeeldminiaturen tijdens het zoeken';

  @override
  String get trickplayDisplayStyleSingle => 'Enkele miniatuur';

  @override
  String get trickplayDisplayStyleStrip => 'Filmstrook';

  @override
  String get trickplayModeFull => 'Volledig scherm';

  @override
  String get trickplaySettingsPreviewHint =>
      'Schuif de schuifregelaar om een voorbeeld van het schrobben te zien';

  @override
  String get trickplayPreviewScale => 'Voorbeeldgrootte';

  @override
  String get trickplayVerticalOffset => 'Afstand van de zoekbalk';

  @override
  String get trickplayFollowScrubPosition => 'Schrobpositie volgen';

  @override
  String get trickplayFollowScrubPositionSubtitle =>
      'Geef voorbeelddia\'s langs de zoekbalk tijdens het schrobben, in plaats van het te centreren';

  @override
  String get trickplayPauseWhileScrubbing => 'Pauzeren tijdens spoelen';

  @override
  String get trickplayPauseWhileScrubbingSubtitle =>
      'Het afspelen wordt gepauzeerd tijdens het spoelen en hervat zodra je op afspelen drukt. Schakel dit uit om door te spelen en direct naar het nieuwe punt te springen';

  @override
  String get showDescriptionOnPause => 'Beschrijving weergeven bij pauze';

  @override
  String get dimVideoShowOverview =>
      'Video dimmen en overzichtstekst weergeven tijdens pauze';

  @override
  String get showChapterMarkers => 'Hoofdstukmarkeringen';

  @override
  String get showChapterMarkersDescription =>
      'Markeer op de zoekbalk waar elk hoofdstuk begint';

  @override
  String get osdLockButton => 'OSD-vergrendelknop';

  @override
  String get osdLockButtonDescription =>
      'Toon een vergrendelknop die aanraakinvoer blokkeert totdat deze lang wordt ingedrukt';

  @override
  String get playerSwipeGestures => 'Volume- en helderheidsveegbewegingen';

  @override
  String get playerSwipeGesturesDescription =>
      'Schuif links naar boven of naar beneden in de speler om helderheid te veranderen en rechts om volume te veranderen';

  @override
  String get playerSwipeSeek => 'Vegen om te spoelen';

  @override
  String get playerSwipeSeekDescription =>
      'Veeg naar links of rechts op de speler om terug of vooruit te spoelen terwijl de bediening verborgen is';

  @override
  String get invertGestureIndicators => 'Gebaarindicatoren omkeren';

  @override
  String get invertGestureIndicatorsDescription =>
      'Plaats de indicatoren voor helderheid en volume aan dezelfde of de tegenovergestelde kant van het scherm als je veegbeweging';

  @override
  String get gestureIndicatorSame => 'Zelfde';

  @override
  String get gestureIndicatorInverted => 'Omgekeerd';

  @override
  String get osdButtons => 'Afspeelknoppen';

  @override
  String get osdButtonsDescription => 'Kies welke knop de speler laat zien';

  @override
  String get osdButtonsSectionDescription =>
      'De afspeelbediening wordt altijd getoond. Alles daaronder kun je bewerken; elk apparaat slaat de eigen keuzes op.';

  @override
  String get detailButtons => 'Actieknoppen';

  @override
  String get detailButtonsDescription =>
      'Kies welke knoppen op het detailscherm worden getoond';

  @override
  String get detailButtonsSectionDescription =>
      'De afspeelknop staat als eerst en de vergrendelde knoppen worden altijd getoond. De rest kun je zelf bepalen; elk apparaat bewaart de eigen instellingen.';

  @override
  String get actionButtonsOnScreen => 'Actieknoppen op scherm';

  @override
  String get actionButtonsOnScreenDescription =>
      'Pas aan hoeveel actieknoppen worden getoond voordat de rest in het menu Meer acties wordt geplaatst.';

  @override
  String get actionButtonsOnScreenCappedDescription =>
      'Stage toont maximaal 5 knoppen, Quick Look 6 en Frost 5 of 6, afhankelijk van het scherm. De rest staat onder Meer.';

  @override
  String get actionButtonsOnScreenAuto => 'Automatisch (themastandaard)';

  @override
  String get actionButtonsOnScreenPlayOnly => '1 (Alleen afspelen)';

  @override
  String get actionButtonsOnScreenAll => 'Alle (horizontaal scrollen)';

  @override
  String get detailMetadata => 'Metadatarij';

  @override
  String get detailMetadataDescription =>
      'Kies welke metadata op het detailscherm wordt weergegeven en pas de volgorde aan';

  @override
  String get detailMetadataSectionDescription =>
      'Schakel metadata-items in of uit en bepaal de volgorde waarin ze op het detailscherm verschijnen. Elk apparaattype heeft een eigen lijst.';

  @override
  String get detailMetadataYear => 'Uitgavejaar';

  @override
  String get detailMetadataParentalRating => 'Kijkwijzer';

  @override
  String get detailMetadataRuntimeAndSeasons => 'Speelduur & seizoenen';

  @override
  String get detailMetadataStatus => 'Seriestatus';

  @override
  String get detailMetadataStatusSubtitle =>
      'Toont of de serie nog loopt, is beëindigd of terugkeert';

  @override
  String get detailMetadataGenres => 'Genres';

  @override
  String get detailMetadataSeerrAvailability => 'Seerr-beschikbaarheid';

  @override
  String get detailMetadataSeerrAvailabilitySubtitle =>
      'Toont de aanvraag- en beschikbaarheidsstatus vanuit Seerr';

  @override
  String get detailMetadataUpcomingEpisodeDate => 'Aankomende afleveringen';

  @override
  String get detailMetadataUpcomingEpisodeDateSubtitle =>
      'Gebruikt Sonarr en TMDB om aankomende releasedatums te tonen';

  @override
  String get detailSections => 'Secties';

  @override
  String get detailSectionsDescription =>
      'Kies welke onderdelen van het detailscherm worden weergegeven';

  @override
  String get detailSectionsScreenDescription =>
      'Alleen secties die de huidige stijl van het detailscherm kan tonen, staan hier. Als je een sectie verbergt, wordt deze verborgen in elke stijl waarin die voorkomt.';

  @override
  String get detailSectionGroupHeader => 'Koptekst';

  @override
  String get detailSectionGroupSections => 'Secties';

  @override
  String get detailSectionGroupPerson => 'Persoonspagina\'s';

  @override
  String get detailSectionGroupCollection => 'Collectiepagina\'s';

  @override
  String get detailSectionGroupOther => 'Ander';

  @override
  String get detailSectionLogo => 'Logo';

  @override
  String get detailSectionLogoSubtitle =>
      'Toont de titel als tekst wanneer uitgeschakeld';

  @override
  String get detailSectionTagline => 'Slogan';

  @override
  String get detailSectionPoster => 'Poster';

  @override
  String get detailSectionVersionBadge => 'Versiebadge';

  @override
  String get detailSectionUpNext => 'Volgende';

  @override
  String get detailSectionLyrics => 'Songteksten';

  @override
  String get detailSectionCast => 'Cast';

  @override
  String get detailSectionCastSubtitle => 'Ook op collectiepagina\'s';

  @override
  String get detailSectionCrew => 'Regisseurs en schrijvers';

  @override
  String get detailSectionStudios => 'Studio\'s';

  @override
  String get detailSectionChapters => 'Hoofdstukken';

  @override
  String get detailSectionExtras => 'Extra\'s';

  @override
  String get detailSectionCollections => 'Collecties';

  @override
  String get detailSectionMoreLikeThis => 'Meer zoals dit';

  @override
  String get detailSectionMoreLikeThisSubtitle =>
      'Ook vergelijkbare albums en artiesten';

  @override
  String get detailSectionMoreEpisodes => 'Meer afleveringen';

  @override
  String get detailSectionMoreEpisodesSubtitle => 'Op afleveringspagina\'s';

  @override
  String get detailSectionMediaInfo => 'Media-info';

  @override
  String get detailSectionMediaInfoSubtitle =>
      'Bestand, streams en controle op Direct afspelen';

  @override
  String get detailSectionSeerrGenresTags => 'Genres en tags';

  @override
  String get detailSectionSeerrStats => 'Statistieken';

  @override
  String get detailSectionSeerrStreaming => 'Streamingdiensten';

  @override
  String get seerrStreamingOn => 'Te streamen op';

  @override
  String get detailSectionSeerrRecommendations => 'Aanbevelingen';

  @override
  String get detailSectionSeerrSimilar => 'Vergelijkbare titels';

  @override
  String get detailSectionSeerrCollection => 'Collectiebanner';

  @override
  String get detailSectionSeerrPersonAppearances => 'Optredens';

  @override
  String get detailSectionSeerrPersonCrew => 'Crewcredits';

  @override
  String get detailSectionPersonPagesSubtitle => 'Op persoonspagina\'s';

  @override
  String get detailSectionBiography => 'Biografie';

  @override
  String get detailSectionBirthplace => 'Geboorteplaats';

  @override
  String get detailSectionPersonLinks => 'Links';

  @override
  String get detailSectionPersonLinksSubtitle => 'IMDb, TMDB en sociale media';

  @override
  String get detailSectionMinimalistFallbackSubtitle =>
      'Weergegeven op pagina\'s die Minimalist overlaat aan Spotlight';

  @override
  String get detailSectionGuestAppearances => 'Gastoptredens';

  @override
  String get detailSectionMusicVideos => 'Muziekvideo\'s';

  @override
  String get detailSectionPlaylistOrder => 'Volgorde van afspeellijst';

  @override
  String get detailSectionBookGenres => 'Boekgenres';

  @override
  String get detailSectionPhotoExif => 'Fotodetails';

  @override
  String upcomingEpisodeNext(String date, int season, int episode) {
    return 'Volgende: $date (S$season:A$episode)';
  }

  @override
  String get upcomingEpisodeToday => 'Vandaag';

  @override
  String get upcomingEpisodeTomorrow => 'Morgen';

  @override
  String get radarrCalendarRow => 'Aankomende films (Radarr)';

  @override
  String get sonarrCalendarRow => 'Aankomende series (Sonarr)';

  @override
  String get mergedCalendarRow => 'Aankomende releases';

  @override
  String get arrCalendarsRowSubtitle => 'Radarr- en Sonarr-kalenders';

  @override
  String get radarrCalendarRowSubtitle => 'Radarr-kalender';

  @override
  String get sonarrCalendarRowSubtitle => 'Sonarr-agenda';

  @override
  String calendarReleaseIn(int days, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Over $days dagen',
      one: 'Morgen',
      zero: 'Vandaag',
    );
    return '$_temp0 ($date)';
  }

  @override
  String get calendarReleaseCinema => 'Bioscoop';

  @override
  String get calendarReleaseDigital => 'Digitaal';

  @override
  String get calendarReleasePhysical => 'Fysiek';

  @override
  String get upcomingCalendars => 'Releasekalenders';

  @override
  String get upcomingCalendarsDescription =>
      'Kies wat de rijen Radarr en Sonarr tonen.';

  @override
  String get radarrCalendarShowCinema => 'Aankomende bioscoopreleases tonen';

  @override
  String get radarrCalendarShowDigital => 'Aankomende digitale releases tonen';

  @override
  String get radarrCalendarShowPhysical => 'Aankomende fysieke releases tonen';

  @override
  String get calendarShowReleaseDate => 'Releasedatum op het Home-scherm tonen';

  @override
  String get radarrCalendarHideDownloaded =>
      'Films verbergen die al op de server staan';

  @override
  String get sonarrCalendarShowEpisodeInfo => 'Afleveringsinformatie tonen';

  @override
  String get sonarrCalendarHideDownloaded =>
      'Afleveringen verbergen die al op de server staan';

  @override
  String get mergeRadarrSonarrCalendars =>
      'Sonarr- en Radarr-kalenders samenvoegen';

  @override
  String get moveUp => 'Ga omhoog';

  @override
  String get moveDown => 'Ga omlaag';

  @override
  String get buttonOrderHint =>
      'Gebruik de pijltjes om de volgorde aan te passen. Op een afstandsbediening verplaatsen links en rechts te oplichtende knop. Zet je er eentje uit, dan komt deze onderaan de lijst te staan.';

  @override
  String get buttonShownInSyncPlayGroup =>
      'Alleen zichtbaar tijdens een gezamenlijke kijksessie';

  @override
  String get orientationLock => 'Vergrendeling schermstand';

  @override
  String get fullscreen => 'Volledig scherm';

  @override
  String get audioBehavior => 'Audio-gedrag';

  @override
  String get downmixToStereo => 'Downmixen naar stereo';

  @override
  String get defaultAudioLanguage => 'Standaard audiotaal';

  @override
  String get fallbackAudioLanguage => 'Terugvaltaal voor audio';

  @override
  String get preferDefaultAudioTrack => 'Voorkeur voor standaard audiotrack';

  @override
  String get preferFileDefaultAudioTrackDescription =>
      'Kies het standaardspoor van het bestand voordat talen worden vergeleken.';

  @override
  String get preferAudioDescription => 'Voorkeur voor audiodescriptietracks';

  @override
  String get preferAudioDescriptionDescription =>
      'Geef de voorkeur aan audiodescriptietracks boven normale tracks.';

  @override
  String get autoServerDefault => 'Automatisch (serverstandaard)';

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
  String get japanese => 'Japanse';

  @override
  String get korean => 'Koreaans';

  @override
  String get chinese => 'Chinees';

  @override
  String get russian => 'Russisch';

  @override
  String get arabic => 'Arabisch';

  @override
  String get hindi => 'Hindi';

  @override
  String get dutch => 'Nederlands';

  @override
  String get swedish => 'Zweeds';

  @override
  String get norwegian => 'Noors';

  @override
  String get danish => 'Deens';

  @override
  String get finnish => 'Fins';

  @override
  String get polish => 'Pools';

  @override
  String get ac3Passthrough => 'AC3-doorvoer';

  @override
  String get dtsPassthrough => 'DTS-doorvoer';

  @override
  String get trueHdSupport => 'TrueHD-ondersteuning';

  @override
  String get enableDtsPassthrough =>
      'Bitstream DTS-audio alleen naar AVR; vereist ontvangerondersteuning en DTS-brontrack';

  @override
  String get settingsAudioFallbackCodec => 'Terugvalcodec voor audio';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'Selecteer het doelformaat waarnaar meerkanaalsaudio wordt getranscodeerd wanneer de bronstream niet direct kan worden afgespeeld of doorgegeven.';

  @override
  String get transcodeAudioCodecs => 'Audiocodecs voor transcodering';

  @override
  String get transcodeAudioCodecsDescription =>
      'De server zet audio in deze indelingen om in plaats van die ongewijzigd door te sturen.';

  @override
  String get settingsAudioFallbackCodecAuto =>
      'Automatisch detecteren\n(Aanbevolen)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(Standaard)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(Alleen stereo)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(Efficiënt)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(Verliesvrij)';

  @override
  String get settingsMaxAudioChannels => 'Max. audiokanalen';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'Stel het maximale aantal kanalen van uw audio-opstelling in. Meerkanaalsstreams die deze limiet overschrijden worden gedownmixt of getranscodeerd.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'Automatisch detecteren\n(Hardwarestandaard)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 Mono';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 Stereo';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 Surround';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 Quadrafonisch';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 Surround';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 Surround';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 Surround';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 Surround';

  @override
  String get settingsAudioPassthroughAdvanced => 'Passthrough (geavanceerd)';

  @override
  String get settingsAudioCodecPassthrough => 'Codec-passthrough';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'Schakel alleen formaten in die uw AVR of HDMI-apparaat ondersteunt.';

  @override
  String get settingsAudioEac3Passthrough => 'EAC3-passthrough';

  @override
  String get settingsAudioDtsCorePassthrough => 'DTS Core-passthrough';

  @override
  String get settingsAudioDtsHdPassthrough => 'DTS-HD MA-passthrough';

  @override
  String get settingsAudioPassthroughMode => 'Direct doorsturen';

  @override
  String get settingsAudioPassthroughModeDescription =>
      'Hoe gecomprimeerde audio naar je TV of ontvanger wordt gestuurd.';

  @override
  String get settingsAudioDelayDecoded => 'Audiovertraging (gedecodeerd)';

  @override
  String get settingsAudioDelayDecodedDescription =>
      'Wordt toegepast op elke video wanneer dit apparaat de audio decodeert. Een negatieve waarde speelt het geluid eerder af.';

  @override
  String get settingsAudioDelayPassthrough => 'Audiovertraging (passthrough)';

  @override
  String get settingsAudioDelayPassthroughDescription =>
      'Wordt toegepast op elke video wanneer de audio via passthrough naar je tv of receiver gaat. Een negatieve waarde speelt het geluid eerder af.';

  @override
  String get settingsAudioPassthroughModeDisabled =>
      'Uit (altijd ontcijferen op dit apparaat)';

  @override
  String get settingsAudioPassthroughModeAuto =>
      'Automatisch (kijkt per apparaat of ontcijferen nodig is)';

  @override
  String get settingsAudioPassthroughModeManual => 'Handmatig (kies hieronder)';

  @override
  String get settingsAudioPassthroughSystemNote =>
      'Je Apple-apparaat bepaalt zelf welke audio ongewijzigd naar je receiver gaat. DTS en TrueHD worden altijd eerst op het apparaat gedecodeerd.';

  @override
  String get settingsAudioPassthroughOutput => 'Passthrough-uitvoer';

  @override
  String get settingsAudioPassthroughOutputDescription =>
      'Bepaalt wat de bitstreams verpakt voor de HDMI-verbinding. Probeer de app-packer als passthrough op dit apparaat geen geluid geeft of hapert.';

  @override
  String get settingsAudioPassthroughOutputPlatform =>
      'Automatisch, systeempacker (AudioTrack RAW)';

  @override
  String get settingsAudioPassthroughOutputIec => 'App-packer (AudioTrack IEC)';

  @override
  String get settingsAudioPassthroughOutputIecLabel => 'App (IEC)';

  @override
  String get settingsAudioPassthroughOutputIecTrueHd =>
      'App-packer alleen voor TrueHD';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdLabel =>
      'App (alleen TrueHD)';

  @override
  String get settingsAudioPassthroughOutputPlatformHint =>
      'Werkt met de meeste tv\'s en receivers. Begin hier.';

  @override
  String get settingsAudioPassthroughOutputIecHint =>
      'Probeer dit als passthrough geen geluid geeft of hapert met Automatisch.';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdHint =>
      'Probeer dit als TrueHD op Automatisch zonder Atmos wordt afgespeeld, maar andere formaten niet starten met de app-packer.';

  @override
  String get settingsAudioPassthroughFallback => 'Stille passthrough decoderen';

  @override
  String get settingsAudioPassthroughFallbackDescription =>
      'Als de uitvoer een passthrough-track niet kan afspelen en stil blijft, decodeer deze dan op dit apparaat.';

  @override
  String get settingsDownmixToStereoDescription =>
      'Mix alle audio naar twee kanalen.';

  @override
  String get settingsAudioEac3IncludesAtmos =>
      'Bitstream E-AC-3, met Dolby Atmos (JOC).';

  @override
  String get settingsAudioDtsHdIncludesDtsX => 'Bitstream DTS-HD, met DTS:X.';

  @override
  String get settingsAudioTrueHdIncludesAtmos =>
      'Bitstream TrueHD, met Dolby Atmos.';

  @override
  String get settingsAudioTrueHdPassthrough => 'TrueHD-passthrough';

  @override
  String get settingsDetectedAudioCapabilities =>
      'Gedetecteerde audiomogelijkheden';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'Nog geen momentopname van runtimemogelijkheden beschikbaar.';

  @override
  String get settingsAudioRouteLabel => 'Route';

  @override
  String get settingsAudioDecodeLabel => 'Decoderen';

  @override
  String get settingsAudioPassthroughLabel => 'Passthrough';

  @override
  String get settingsAudioHdRoute => 'HD-audioroute';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'Luidspreker';

  @override
  String get settingsAudioRouteHeadphones => 'Koptelefoon';

  @override
  String settingsAudioPcmChannels(int count) {
    return '$count kan. PCM';
  }

  @override
  String get nightMode => 'Nachtmodus';

  @override
  String get compressDynamicRange => 'Dynamisch bereik comprimeren';

  @override
  String get advancedMpv => 'Geavanceerde mpv';

  @override
  String get enableCustomMpvConf => 'Schakel Aangepaste mpv.conf in';

  @override
  String get applyMpvConfBeforePlayback =>
      'Pas een door de gebruiker opgegeven mpv.conf toe voordat het afspelen begint';

  @override
  String get unsafeAdvancedMpvOptions => 'Onveilige geavanceerde mpv-opties';

  @override
  String get unsafeMpvOptionsDescription =>
      'Sta een bredere reeks mpv-opties toe. Kan het afspeelgedrag verstoren.';

  @override
  String get hardwareDecoding => 'Hardware-decodering';

  @override
  String get hardwareDecodingSubtitle =>
      'Kan de prestaties verbeteren, maar kan op sommige apparaten afspeelproblemen veroorzaken.';

  @override
  String get nextUpAndQueuing => 'Volgende en in de rij staan';

  @override
  String get nextUpDisplay => 'Volgende scherm';

  @override
  String get extended => 'Verlengd';

  @override
  String get minimal => 'Minimaal';

  @override
  String get nextUpTimeout => 'Time-out volgende keer';

  @override
  String secondsValue(int value) {
    return '${value}s';
  }

  @override
  String get mediaQueuing => 'Mediawachtrij';

  @override
  String get autoQueueNextEpisodes =>
      'Zet volgende afleveringen automatisch in de wachtrij';

  @override
  String get stillWatchingPrompt => 'Kijk nog steeds naar Prompt';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return 'Na $episodes afleveringen / $hours u';
  }

  @override
  String get resumeAndSkip => 'Hervatten en overslaan';

  @override
  String get resumeRewind => 'Hervat terugspoelen';

  @override
  String get unpauseRewind => 'Hervat terugspoelen';

  @override
  String get fiveSeconds => '5 seconden';

  @override
  String get tenSeconds => '10 seconden';

  @override
  String get fifteenSeconds => '15 seconden';

  @override
  String get thirtySeconds => '30 seconden';

  @override
  String get skipBackLength => 'Lengte overslaan';

  @override
  String get skipForwardLength => 'Lengte vooruit overslaan';

  @override
  String get customMpvConfPath => 'Aangepast mpv.conf-pad';

  @override
  String get notSetMpvConf =>
      'Niet ingesteld. Moonfin zal een standaard mpv.conf proberen in app/data-mappen.';

  @override
  String get selectMpvConf => 'Selecteer mpv.conf';

  @override
  String get pathToMpvConf => '/pad/naar/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'Stijlinstellingen (grootte, kleur, offset) zijn van toepassing op tekstgebaseerde ondertitels (SRT, VTT, TTML). ASS/SSA-ondertitels gebruiken hun eigen ingebouwde stijl, tenzij \"ASS/SSA Direct Play\" is uitgeschakeld. Bitmap-ondertitels (PGS, DVB, VobSub) kunnen niet worden gerestyled.';

  @override
  String get defaultSubtitleLanguage => 'Standaard ondertiteltaal';

  @override
  String get subtitleDownloadLanguages => 'Downloadtalen voor ondertiteling';

  @override
  String get subtitleDownloadLanguagesDescription =>
      'Talen waarin wordt gezocht bij het downloaden van ondertiteling, maximaal 5. Automatisch zoekt één taal op basis van je standaardtaal voor ondertiteling of de video.';

  @override
  String get preferredSecondarySubtitleLanguage =>
      'Voorkeurstaal voor tweede ondertiteling';

  @override
  String get secondarySubtitlesEnabledSubtitle =>
      'Toon tegelijk een tweede ondertitelspoor. Het ondertitelingsmenu vraagt dan eerst om het primaire of secundaire spoor';

  @override
  String get defaultToNoSubtitles => 'Standaard ingesteld op Geen ondertitels';

  @override
  String get turnOffSubtitlesByDefault => 'Schakel ondertitels standaard uit';

  @override
  String get subtitleSize => 'Grootte ondertiteling';

  @override
  String get primarySubtitleSlot => 'Primaire track';

  @override
  String get secondarySubtitleSlot => 'Secundaire track';

  @override
  String get secondarySubtitleTrack => 'Secundaire ondertiteling';

  @override
  String get secondaryDelayAdjustment => 'Aanpassing secundaire vertraging';

  @override
  String decreaseValue(String setting) {
    return '$setting verlagen';
  }

  @override
  String increaseValue(String setting) {
    return '$setting verhogen';
  }

  @override
  String get textFillColor => 'Tekstvulkleur';

  @override
  String get backgroundColor => 'Achtergrondkleur';

  @override
  String get textStrokeColor => 'Tekstlijnkleur';

  @override
  String get subtitleCustomization => 'Aanpassing van ondertitels';

  @override
  String get subtitleCustomizationDescription =>
      'Pas de weergave van ondertitels aan';

  @override
  String get subtitleMode => 'Ondertitelmodus';

  @override
  String get subtitleModeFlagged => 'Gemarkeerd';

  @override
  String get subtitleModeAlways => 'Altijd';

  @override
  String get subtitleModeForeign => 'Anderstalig';

  @override
  String get subtitleModeForced => 'Geforceerd';

  @override
  String get subtitleModeFlaggedDescription =>
      'Speelt tracks af die in de metagegevens van het mediabestand intern zijn gemarkeerd als \"default\" of \"forced\".';

  @override
  String get subtitleModeAlwaysDescription =>
      'Laadt en toont automatisch ondertitels telkens wanneer een video start.';

  @override
  String get subtitleModeForeignDescription =>
      'Schakelt ondertitels automatisch in als de standaard audiotrack in een vreemde taal is.';

  @override
  String get subtitleModeForcedDescription =>
      'Laadt alleen ondertitels die expliciet zijn gemarkeerd met de forced-metagegevensvlag.';

  @override
  String get subtitleModeNoneDescription =>
      'Schakelt het automatisch laden van ondertitels volledig uit.';

  @override
  String get fallbackSubtitleLanguage => 'Terugvaltaal voor ondertitels';

  @override
  String get subtitleStream => 'Ondertitelstream';

  @override
  String get subtitlePreviewText =>
      'De snelle bruine vos springt over de luie hond heen';

  @override
  String get verticalOffset => 'Verticale verschuiving';

  @override
  String get pgsDirectPlay => 'PGS Direct afspelen';

  @override
  String get directPlayPgsSubtitles => 'Direct afspelen van PGS-ondertitels';

  @override
  String get assSsaDirectPlay => 'ASS/SSA Direct afspelen';

  @override
  String get directPlayAssSsaSubtitles =>
      'Direct afspelen van ASS/SSA-ondertitels';

  @override
  String get white => 'Wit';

  @override
  String get black => 'Zwart';

  @override
  String get yellow => 'Geel';

  @override
  String get green => 'Groen';

  @override
  String get cyan => 'Cyaan';

  @override
  String get red => 'Rood';

  @override
  String get transparent => 'Transparant';

  @override
  String get semiTransparentBlack => 'Semi-transparant zwart';

  @override
  String get semiTransparentWhite => 'Halftransparant wit';

  @override
  String get lightGray => 'Lichtgrijs';

  @override
  String get darkGray => 'Donkergrijs';

  @override
  String get blue => 'Blauw';

  @override
  String get magenta => 'Magenta';

  @override
  String get global => 'Globaal';

  @override
  String get desktop => 'Bureaublad';

  @override
  String get mobile => 'Mobiel';

  @override
  String get tv => 'TV';

  @override
  String loadedProfileSettings(String profile) {
    return 'Profielinstellingen van $profile geladen.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return 'Kan profielinstellingen van $profile niet laden.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'Lokale instellingen gesynchroniseerd met profiel $profile.';
  }

  @override
  String get syncing => 'Synchroniseren...';

  @override
  String resetProfileTitle(String profile) {
    return 'Reset $profile?';
  }

  @override
  String resetProfileDescription(String profile) {
    return 'Dit verwijdert het profiel $profile van de server en zet alle opgeslagen instellingen op dit apparaat naar de standaardinstellingen.';
  }

  @override
  String get resetGlobalProfileDescription =>
      'Dit verwijdert elk opgeslagen profiel van de server en zet alle opgeslagen instellingen op dit apparaat naar de standaardinstellingen.';

  @override
  String profileReset(String profile) {
    return 'Reset het profiel $profile naar de standaardinstellingen.';
  }

  @override
  String get resetRatingsTitle => 'Reset de beoordelingen?';

  @override
  String get resetRatingsDescription =>
      'Dit zet alle beoordelingen naar de standaardinstellingen, ook de zoektermen en de volgordes.';

  @override
  String get ratingsReset =>
      'Reset de beoordelingen naar de standaardinstellingen.';

  @override
  String failedToResetProfile(String profile) {
    return 'Mislukt om het profiel $profile te resetten.';
  }

  @override
  String get profileSyncHidden => 'Profielsynchronisatie verborgen';

  @override
  String get enablePluginSyncDescription =>
      'Schakel Server Plugin Sync in Plugin-instellingen in om hier profielinstellingen weer te geven.';

  @override
  String get quality => 'Kwaliteit';

  @override
  String get defaultDownloadQuality => 'Standaard downloadkwaliteit';

  @override
  String get network => 'Netwerk';

  @override
  String get wifiOnlyDownloads => 'Alleen wifi-downloads';

  @override
  String get tvOfflineDownloads => 'Schakel offline-downloads in';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Laat downloadacties zien op itempagina\'s';

  @override
  String get reportDownloadsActivity => 'Downloads op de server tonen';

  @override
  String get reportDownloadsActivitySubtitle =>
      'Laat de serverbeheerder uw getranscodeerde downloads in het dashboard zien';

  @override
  String get onlyDownloadOnWifi =>
      'Alleen downloaden wanneer verbonden met WiFi';

  @override
  String get storage => 'Opslag';

  @override
  String get storageUsed => 'Opslag gebruikt';

  @override
  String get manage => 'Beheren';

  @override
  String get calculating => 'Berekenen...';

  @override
  String get downloadLocation => 'Locatie downloaden';

  @override
  String get defaultLabel => 'Standaard';

  @override
  String get sdCard => 'SD-kaart';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android laat Moonfin alleen toe in de folders die door Moonfin gemaakt zijn. Dit apparaat heeft geen verwijderbare opslag. Zet \'opslaan naar downloadmap\' aan om de downloads op te slaan op een plek waar Moonfin bij kan.';

  @override
  String get saveToDownloadsFolder => 'Opslaan in de map Downloads';

  @override
  String get downloadsVisibleToOtherApps =>
      'Downloads/Moonfin — zichtbaar voor andere apps';

  @override
  String get dangerZone => 'Gevarenzone';

  @override
  String get clearAllDownloads => 'Wis alle downloads';

  @override
  String get original => 'Origineel';

  @override
  String get changeDownloadLocation => 'Wijzig de downloadlocatie';

  @override
  String get changeDownloadLocationDescription =>
      'Nieuwe downloads worden in de geselecteerde map opgeslagen. Bestaande downloads blijven op hun huidige locatie en kunnen worden beheerd via Opslaginstellingen.';

  @override
  String get confirm => 'Bevestigen';

  @override
  String get cannotWriteToFolder =>
      'Kan niet naar de geselecteerde map schrijven. Kies een andere locatie of verleen opslagrechten.';

  @override
  String get saveToDownloadsFolderQuestion => 'Opslaan in de map Downloads?';

  @override
  String get saveToDownloadsFolderDescription =>
      'Gedownloade media worden opgeslagen in Downloads/Moonfin op uw apparaat. Deze bestanden zijn zichtbaar voor andere apps, zoals uw galerij of muziekspeler.\n\nBestaande downloads blijven op hun huidige locatie.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Transcoderen: resterende tijd niet beschikbaar';

  @override
  String get enable => 'Inschakelen';

  @override
  String get clearAllDownloadsWarning =>
      'Hiermee worden alle gedownloade media verwijderd en dit kan niet ongedaan worden gemaakt.';

  @override
  String get clearAll => 'Alles wissen';

  @override
  String get navigationStyle => 'Navigatiestijl';

  @override
  String get topBar => 'Bovenste balk';

  @override
  String get leftSidebar => 'Linker zijbalk';

  @override
  String get showShuffleButton => 'Shuffle-knop weergeven';

  @override
  String get showGenresButton => 'Knop Genres weergeven';

  @override
  String get showFavoritesButton => 'Knop Favorieten tonen';

  @override
  String get showLiveTvButton => 'Knop voor live-tv tonen';

  @override
  String get showDownloadsButton => 'Knop Downloads tonen';

  @override
  String get showLibrariesInButton => 'Bibliotheken weergeven in de werkbalk';

  @override
  String get showLibrariesIndividually => 'Bibliotheken apart tonen';

  @override
  String get showLibrariesIndividuallySubtitle =>
      'Elke bibliotheek als eigen knop in de navigatiebalk tonen in plaats van in het menu Bibliotheken';

  @override
  String get navbarAlwaysExpanded => 'Navigatiebalklabels altijd uitklappen';

  @override
  String get showSeerrButton => 'Seerr-knop tonen';

  @override
  String get navbarOpacity => 'Navigatiebalkdekking';

  @override
  String get navbarColor => 'Navigatiebalk Kleur';

  @override
  String get mediaBarOverlayColor => 'Overlaykleur';

  @override
  String get mediaBarOverlayOpacity => 'Overlaydekking';

  @override
  String get gray => 'Grijs';

  @override
  String get darkBlue => 'Donkerblauw';

  @override
  String get purple => 'Paars';

  @override
  String get teal => 'Wintertaling';

  @override
  String get navy => 'Marine';

  @override
  String get charcoal => 'Houtskool';

  @override
  String get brown => 'Bruin';

  @override
  String get darkRed => 'Donkerrood';

  @override
  String get darkGreen => 'Donkergroen';

  @override
  String get slate => 'Leisteen';

  @override
  String get indigo => 'Indigo';

  @override
  String get libraryDisplay => 'Bibliotheekvertoning';

  @override
  String get posterLabel => 'Poster';

  @override
  String get thumbnailLabel => 'Miniatuur';

  @override
  String get bannerLabel => 'Banier';

  @override
  String get overridePerLibrarySettings =>
      'Instellingen per bibliotheek overschrijven';

  @override
  String get applyImageTypeToAllLibraries =>
      'Pas het afbeeldingstype toe op alle bibliotheken';

  @override
  String get multiServerLibraries => 'Bibliotheken met meerdere servers';

  @override
  String get showLibrariesFromAllServers =>
      'Toon bibliotheken van alle verbonden servers';

  @override
  String get mergeLibrariesByType =>
      'Bibliotheken voor films en series samenvoegen';

  @override
  String get mergeLibrariesByTypeDescription =>
      'Als bibliotheken voor meerdere servers aanstaan, wordt voor alle servers één bibliotheek Films en één bibliotheek Series getoond. Een titel die op meerdere servers staat, wordt één keer weergegeven.';

  @override
  String mergedServerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Op $count servers',
    );
    return '$_temp0';
  }

  @override
  String mergedCopiesNotChanged(String servers) {
    return 'Niet gewijzigd op $servers';
  }

  @override
  String get recentlyAddedAndReleased => 'Recent toegevoegd en uitgebracht';

  @override
  String get hideWatchedInRecentRows => 'Bekeken verbergen';

  @override
  String get hideWatchedInRecentRowsDescription =>
      'Verberg bekeken content in de rijen Onlangs toegevoegd en Onlangs uitgebracht op Home.';

  @override
  String get mergeRecentRowsByType =>
      'Voeg de recente items bij elkaar per type';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Voeg verschillende bibliotheken met dezelfde categorie samen bij de balken \'Recent toegevoegd\' en \'Recent uitgekomen\'.';

  @override
  String get libraryView => 'Bibliotheekmodus';

  @override
  String get libraryStyle => 'Stijl van videobibliotheek';

  @override
  String get libraryStyleDescription =>
      'Klassiek is de originele kopbalk met pictogramknoppen. Modern zet zoeken en knoppen met label voor sorteren, groeperen en filteren in één balk. Vastgezet verplaatst de bediening en de letters naar een zijpaneel.';

  @override
  String get libraryStyleDescriptionPhone =>
      'Klassiek is de originele kopbalk met pictogramknoppen. Modern voegt chips met label voor sorteren, groeperen en filteren toe onder de zoekbalk. Vastgezet houdt de bediening in een balk onderaan het scherm.';

  @override
  String get libraryStyleClassic => 'Klassiek';

  @override
  String get libraryStyleModern => 'Modern';

  @override
  String get libraryStyleDocked => 'Vastgezet';

  @override
  String get bookLibraryStyle => 'Stijl voor boekenbibliotheek';

  @override
  String get bookLibraryStyleDescription =>
      'Klassiek toont de oorspronkelijke rijen onder een uitgelichte titel. Leesruimte opent met wat je leest op grote kaarten. Boekwinkel laat je de hele bibliotheek in een raster doorbladeren.';

  @override
  String get bookLibraryStyleClassic => 'Klassiek';

  @override
  String get bookLibraryStyleReadingRoom => 'Leeszaal';

  @override
  String get bookLibraryStyleBookstore => 'Boekhandel';

  @override
  String get musicLibraryStyle => 'Stijl van muziekbibliotheek';

  @override
  String get musicLibraryStyleDescription =>
      'Klassiek toont de oorspronkelijke rijen onder een kaart om verder te luisteren. Snelle toegang begint met een raster van je recente albums en afspeellijsten. Meeslepend opent met het album waarnaar je luistert.';

  @override
  String get musicLibraryStyleClassic => 'Klassiek';

  @override
  String get musicLibraryStyleQuickAccess => 'Snelle toegang';

  @override
  String get musicLibraryStyleImmersive => 'Meeslepend';

  @override
  String get jumpBackIn => 'Verder luisteren';

  @override
  String get yourPlaylists => 'Jouw afspeellijsten';

  @override
  String get fromThisAlbum => 'Van dit album';

  @override
  String get searchMusic => 'Muziek zoeken';

  @override
  String bookSeriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count series',
      one: '1 serie',
    );
    return '$_temp0';
  }

  @override
  String bookInProgressCount(int count) {
    return '$count bezig';
  }

  @override
  String bookBrowseAllTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Alle $count titels bekijken',
      one: '1 titel bekijken',
    );
    return '$_temp0';
  }

  @override
  String get searchBooks => 'Boeken zoeken';

  @override
  String get libraryShowLabel => 'Laat zien';

  @override
  String get libraryAToZ => 'A tot Z';

  @override
  String get libraryJumpToLetter => 'Ga naar letter';

  @override
  String get groupItemsIntoCollections => 'Items groeperen in collecties';

  @override
  String get hideCollectionAssociatedItems =>
      'Verberg bibliotheekitems die bij een collectie horen tijdens het bladeren door bibliotheken';

  @override
  String get groupItemsIntoCollectionsDialogTitle =>
      'Melding over bibliotheekgroepering';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'Om deze instelling te gebruiken, moet u ervoor zorgen dat de bibliotheekinstellingen \"Group movies into collections\" en/of \"Group shows into collections\" zijn ingeschakeld onder de weergave-instellingen van uw bibliotheek op uw Jellyfin- of Emby-server.';

  @override
  String get libraryVisibility => 'Zichtbaarheid van de bibliotheek';

  @override
  String get libraryVisibilityDescription =>
      'Schakel de zichtbaarheid van de startpagina per bibliotheek in. Start Moonfin opnieuw op zodat de wijzigingen van kracht worden.';

  @override
  String get showInNavigation => 'Toon in navigatie';

  @override
  String get showInLatestMedia =>
      'Toon in de recentelijke toegevoegd/vrijgegeven media';

  @override
  String get libraryOrder => 'Bibliotheekvolgorde';

  @override
  String get libraryOrderSubtitle => 'Kies de volgorde van je bibliotheken';

  @override
  String get libraryOrderDescription =>
      'Je bibliotheken verschijnen in deze volgorde bij Mijn media, de rijen met recent toegevoegde items en de navigatiebalk. De volgorde wordt opgeslagen in je serveraccount, zodat andere apps waarop je inlogt deze ook gebruiken.';

  @override
  String get libraryOrderTvHint =>
      'Druk op links of rechts om de gemarkeerde bibliotheek te verplaatsen.';

  @override
  String get libraryOrderSaveFailed =>
      'Kon de bibliotheekvolgorde niet opslaan';

  @override
  String get sourceLibraries => 'Bronbibliotheken';

  @override
  String get sourceCollections => 'Broncollecties';

  @override
  String get excludedGenres => 'Uitgesloten genres';

  @override
  String get selectAll => 'Selecteer Alles';

  @override
  String itemsSelected(int count) {
    return '$count geselecteerd';
  }

  @override
  String get mediaBar => 'Mediabalk';

  @override
  String get mediaSources => 'Mediabronnen';

  @override
  String get behavior => 'Gedrag';

  @override
  String get seconds => 'seconden';

  @override
  String get mediaBarMode => 'Mediabalkstijl';

  @override
  String get mediaBarModeDescription =>
      'Kies uit verschillende stijlen voor de mediabalk of schakel de mediabalk uit';

  @override
  String get peekHomeRows => 'Home-rijen gedeeltelijk tonen';

  @override
  String get peekHomeRowsDescription =>
      'Toon de bovenste helft van de eerste rij langs de onderkant van de mediabalk';

  @override
  String get mediaBarModeMoonfin => 'Moonfin';

  @override
  String get mediaBarModeMakd => 'MakD';

  @override
  String get mediaBarModeOff => 'Uit';

  @override
  String get mediaBarModeBookshelf => 'Boekenplank';

  @override
  String get mediaBarModeGallery => 'Gallerij';

  @override
  String get mediaBarModeBanner => 'Banner';

  @override
  String get mediaBarModeAya => 'Aya';

  @override
  String get enableMediaBar => 'Mediabalk inschakelen';

  @override
  String get showFeaturedContentSlideshow =>
      'Toon diavoorstelling met uitgelichte inhoud op Home';

  @override
  String get contentType => 'Inhoudstype';

  @override
  String get mediaBarSourceType => 'Bron';

  @override
  String get mediaBarSourceRandom => 'Willekeurig';

  @override
  String get mediaBarSortOrder => 'Sorteervolgorde';

  @override
  String get mediaBarSortOrderDescription =>
      'Volgorde waarin geselecteerde dia\'s op de mediabalk worden weergegeven';

  @override
  String get mediaBarSortDefault => 'Bronstandaard';

  @override
  String get mediaBarSortRandom => 'Willekeurig';

  @override
  String get mediaBarSortDateAddedNewest => 'Datum toegevoegd (nieuwste eerst)';

  @override
  String get mediaBarSortDateAddedOldest => 'Datum toegevoegd (oudste eerst)';

  @override
  String get mediaBarSortReleaseDateNewest => 'Releasedatum (nieuwste eerst)';

  @override
  String get mediaBarSortReleaseDateOldest => 'Releasedatum (oudste eerst)';

  @override
  String get mediaBarNewReleaseBanner => 'Banner voor nieuwe releases';

  @override
  String get mediaBarNewReleaseDaysDescription =>
      'Hoe lang een aflevering na uitzending nog als nieuw telt.';

  @override
  String get mediaBarNewSeries => 'Nieuwe serie';

  @override
  String get mediaBarNewSeason => 'Nieuw seizoen';

  @override
  String get mediaBarNewEpisode => 'Nieuwe aflevering';

  @override
  String get mediaBarNewEpisodes => 'Nieuwe afleveringen';

  @override
  String get mediaBarNewMovie => 'Nieuwe film';

  @override
  String get mediaBarNewReleasesSection => 'Nieuwe releases';

  @override
  String get mediaBarSourceNewReleasesAll => 'Nieuwe releases';

  @override
  String get mediaBarNewReleaseBannerAllDescription =>
      'Markeer nieuwe series, seizoenen, afleveringen en films.';

  @override
  String get mediaBarNewReleaseKinds => 'Labels';

  @override
  String get mediaBarNewEpisodeDays => 'Periode voor nieuwe afleveringen';

  @override
  String get mediaBarNewMovieDays => 'Periode voor nieuwe films';

  @override
  String get mediaBarNewMovieDaysDescription =>
      'Hoe lang een film nieuw blijft na verschijnen. Bioscoopfilms staan vaak pas een tijd na de release op servers, dus stel dit langer in dan voor afleveringen.';

  @override
  String get mediaBarNewMovieDetail => 'Tagline tonen';

  @override
  String get mediaBarNewMovieDetailDescription =>
      'Toon onder Nieuwe film de tagline van de film. Als er geen tagline is, wordt alleen het label getoond.';

  @override
  String get mediaBarFollowedFirst => 'Gevolgde series eerst';

  @override
  String get mediaBarFollowedFirstDescription =>
      'Series waaraan je bent begonnen of die je als favoriet hebt gemarkeerd, komen eerst.';

  @override
  String get moviesAndTvShows => 'Films en tv-programma\'s';

  @override
  String get moviesOnly => 'Alleen films';

  @override
  String get tvShowsOnly => 'Alleen tv-programma\'s';

  @override
  String get itemCount => 'Aantal artikelen';

  @override
  String get noneSelected => 'Geen geselecteerd';

  @override
  String get noneExcluded => 'Geen uitgesloten';

  @override
  String get autoAdvance => 'Automatische voortgang';

  @override
  String get autoAdvanceSlides => 'Automatisch doorgaan naar de volgende dia';

  @override
  String get autoAdvanceInterval => 'Interval voor automatisch vooruitgaan';

  @override
  String get trailerPreview => 'Trailervoorbeeld';

  @override
  String get autoPlayTrailers =>
      'Trailers worden na 3 seconden automatisch afgespeeld in de mediabalk';

  @override
  String get trailerAudio => 'Traileraudio';

  @override
  String get enableTrailerAudio =>
      'Audio inschakelen voor trailers in de mediabalk';

  @override
  String get trailerVolume => 'Trailervolume';

  @override
  String get trailerVolumeDescription =>
      'Hoe luid trailers in de mediabalk worden afgespeeld';

  @override
  String get trailerCaptions => 'Trailerondertitels';

  @override
  String get trailerCaptionsDescription =>
      'Laat ondertitels zien in de YouTube-trailers in de mediabalk';

  @override
  String get episodePreview => 'Afleveringsvoorbeeld';

  @override
  String get mediaPreview => 'Mediavoorbeeld';

  @override
  String get episodePreviewDescription =>
      'Speel een inline preview van 30 seconden op gefocuste, zwevende of lang ingedrukte kaarten';

  @override
  String get mediaPreviewDescription =>
      'Speel een inline preview van 30 seconden op gefocuste, zwevende of lang ingedrukte kaarten';

  @override
  String get previewAudio => 'Voorbeeld van audio';

  @override
  String get enablePreviewAudio => 'Schakel audio in voor previews van media';

  @override
  String get previewVolume => 'Previewvolume';

  @override
  String get previewVolumeDescription =>
      'Hoe luid mediapreviews op kaarten worden afgespeeld';

  @override
  String get latestMedia => 'Recent toegevoegde media';

  @override
  String get recentlyReleased => 'Onlangs uitgebracht';

  @override
  String get recentlyReleasedSeriesType =>
      'Recent uitgebrachte series sorteren';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Sorteer recent uitgebrachte serie thuisrijen naar serie, nieuwste seizoen, of meeste recente uitzending';

  @override
  String get myMedia => 'Mijn media';

  @override
  String get myMediaSmall => 'Mijn media (klein)';

  @override
  String get continueWatching => 'Ga door met kijken';

  @override
  String get resumeAudio => 'Audio hervatten';

  @override
  String get resumeBooks => 'Hervat boeken';

  @override
  String get activeRecordings => 'Actieve opnames';

  @override
  String get playlists => 'Afspeellijsten';

  @override
  String get liveTV => 'Live-tv';

  @override
  String get favoriteChannels => 'Favoriete kanalen';

  @override
  String get resetToDefaults => 'Terugzetten naar standaardwaarden';

  @override
  String get homeRowPosterSize => 'Posterformaat thuisrij';

  @override
  String get configureImageTypeForEachRow =>
      'Configureer het afbeeldingstype voor elke ingeschakelde thuisrij';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'Samenvoegen, doorgaan met kijken en volgende';

  @override
  String get combineBothRows => 'Combineer beide rijen tot één startgedeelte';

  @override
  String get continueWatchingDefaultAction => 'Standaardactie';

  @override
  String get continueWatchingDefaultActionDescription =>
      'Wat er gebeurt als je een item uit Verder kijken of Hierna selecteert';

  @override
  String get goToDetailsScreen => 'Ga naar details';

  @override
  String get playImmediately => 'Meteen afspelen';

  @override
  String get nextUpMaxDays => 'Maximaal aantal dagen in \'Volgende\'';

  @override
  String get nextUpMaxDaysDescription =>
      'Hoe lang een aflevering blijft staan bij \'Volgende\' nadat je het voor het laatst bekeken hebt';

  @override
  String daysValue(int days) {
    return '$days dagen';
  }

  @override
  String get fullScreenRows => 'Uitgeklapte startrijen';

  @override
  String get fullScreenRowsDescription =>
      'Beperk startrijen tot 1 rij per scherm';

  @override
  String get homeRowsPadding => 'Thuisrij vulling';

  @override
  String get homeRowsPaddingDescription =>
      'Vulling tussen thuisrijen aanpassen';

  @override
  String get homeRowsPaddingClassic => 'Tussenruimte klassieke rijen';

  @override
  String get homeRowsPaddingModern => 'Tussenruimte moderne rijen';

  @override
  String get homeRowsGenresAndStudios => 'Genres en studio\'s';

  @override
  String get homeRowsExternalLists => 'Externe lijsten';

  @override
  String get homeRowsStreamingServices => 'Streamingdiensten';

  @override
  String get perRowSettings => 'Instellingen per rij';

  @override
  String get autoLogin => 'Automatisch inloggen';

  @override
  String get lastUser => 'Laatste gebruiker';

  @override
  String get currentUser => 'Huidige gebruiker';

  @override
  String get alwaysAuthenticate => 'Altijd authenticeren';

  @override
  String get requirePasswordWithToken =>
      'Wachtwoord vereisen, zelfs met opgeslagen token';

  @override
  String get confirmExit => 'Bevestig Afsluiten';

  @override
  String get showConfirmationBeforeExiting =>
      'Toon bevestiging voordat u afsluit';

  @override
  String get blockContentWithRatings =>
      'Blokkeer inhoud met de volgende beoordelingen:';

  @override
  String get noContentRatingsFound =>
      'Er zijn nog geen inhoudsbeoordelingen gevonden op deze server.';

  @override
  String get couldNotLoadServerRatings =>
      'Kan serverbeoordelingen niet laden. Alleen opgeslagen beoordelingen worden weergegeven.';

  @override
  String get couldNotRefreshRatings =>
      'Kan de beoordelingen van de server niet vernieuwen. Opgeslagen beoordelingen weergeven.';

  @override
  String get enablePinCode => 'Pincode inschakelen';

  @override
  String get pinSynced => 'PIN gesynchroniseerd';

  @override
  String get pinResetFailed =>
      'De PIN op de server kon niet worden gewist. Als deze nog is ingesteld, vraag een serverbeheerder om deze te verwijderen.';

  @override
  String get requirePinToAccess =>
      'Een pincode vereisen voor toegang tot uw account';

  @override
  String get changePin => 'Wijzig pincode';

  @override
  String get setNewPinCode => 'Stel een nieuwe pincode in';

  @override
  String get removePin => 'Pincode verwijderen';

  @override
  String get removePinProtection => 'Verwijder de pincodebeveiliging';

  @override
  String get screensaver => 'Schermbeveiliging';

  @override
  String get inAppScreensaver => 'In-app-screensaver';

  @override
  String get enableBuiltInScreensaver => 'Schakel de ingebouwde screensaver in';

  @override
  String get mode => 'Modus';

  @override
  String get libraryArt => 'Bibliotheek kunst';

  @override
  String get logo => 'Logo';

  @override
  String get clock => 'Klok';

  @override
  String get timeout => 'Time-out';

  @override
  String minutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get dimmingLevel => 'Dimniveau';

  @override
  String get screensaverDuringAudio => 'Tonen tijdens muziek en luisterboeken';

  @override
  String get screensaverDuringAudioDescription =>
      'Laat de screensaver starten terwijl er audio wordt afgespeeld, zodat de hoesafbeelding niet urenlang in beeld blijft staan.';

  @override
  String get sleepAfterIdle => 'Tv laten slapen na';

  @override
  String get sleepAfterIdleDescriptionAndroid =>
      'Sluit Moonfin na deze tijd zonder knopdruk, zodat de screensaver en slaaptimer van je tv het kunnen overnemen. Alles wat gepauzeerd is, wordt eerst gestopt zodat het hervatpunt behouden blijft.';

  @override
  String get sleepAfterIdleDescriptionAppleTv =>
      'Geef het scherm na deze tijd zonder knopdruk terug aan de eigen screensaver en sluimerstand van je Apple TV. Moonfin blijft open, dus je gaat precies verder waar je gebleven was.';

  @override
  String get maxAgeRating => 'Maximale leeftijdsclassificatie';

  @override
  String get any => 'Elk';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'Leeftijdsclassificatie vereisen';

  @override
  String get onlyShowRatedContent => 'Toon alleen beoordeelde inhoud';

  @override
  String get displayClockDuringScreensaver =>
      'Klok weergeven tijdens screensaver';

  @override
  String get clockModeStatic => 'Statisch';

  @override
  String get clockModeBouncing => 'Stuiterend';

  @override
  String get screensaverGeneralSettings => 'Algemene instellingen';

  @override
  String get screensaverVisualComponents => 'Visuele onderdelen';

  @override
  String get screensaverLibraryContent => 'Bibliotheekinhoud';

  @override
  String get screensaverBackdrop => 'Achtergrond';

  @override
  String get screensaverBackdropBlack => 'Zwart';

  @override
  String get screensaverBackdropMoonfin => 'Moonfin';

  @override
  String get screensaverBackdropCalm => 'Rustig';

  @override
  String get screensaverBackdropNeonPulse => 'Neonpuls';

  @override
  String get screensaverBackdropAurora => 'Aurora';

  @override
  String get screensaverAdditionalComponent => 'Extra onderdeel';

  @override
  String get screensaverComponentMoonfinLogo => 'Moonfin-logo';

  @override
  String get screensaverComponentRunner => 'Hardloper';

  @override
  String get screensaverComponentMovement => 'Beweging van onderdelen';

  @override
  String get screensaverComponentPosition => 'Positie van onderdelen';

  @override
  String get screensaverComponentSize => 'Grootte van onderdelen';

  @override
  String get screensaverSourceLibrariesDefault => 'Alle (standaard)';

  @override
  String get rottenTomatoesCritics => 'Rotten Tomatoes (critici)';

  @override
  String get rottenTomatoesAudience => 'Rotten Tomatoes (Publiek)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'Metacritisch';

  @override
  String get metacriticUser => 'Metacritic (gebruiker)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'Letterboxd';

  @override
  String get myAnimeList => 'MijnAnimeLijst';

  @override
  String get aniList => 'AniList';

  @override
  String get communityRating => 'Gemeenschapsbeoordeling';

  @override
  String get ratings => 'Beoordelingen';

  @override
  String get additionalRatings => 'Aanvullende beoordelingen';

  @override
  String get mdblistWatchingNow => 'Bekeken op MDBList';

  @override
  String watchingNowWatchersCount(int count) {
    return '$count aan het kijken';
  }

  @override
  String watchingNowLiveSummary(String users, String movies, String shows) {
    return '$users kijken nu · $movies films · $shows series';
  }

  @override
  String watchingNowLiveSummaryToday(
    String users,
    String movies,
    String shows,
  ) {
    return '$users keken vandaag · $movies films · $shows series';
  }

  @override
  String get showMdbListAndTmdbRatings => 'Toon MDBList- en TMDB-beoordelingen';

  @override
  String get ratingLabels => 'Beoordelingslabels';

  @override
  String get showLabelsNextToIcons =>
      'Toon labels naast beoordelingspictogrammen';

  @override
  String get ratingBadges => 'Beoordelingsbadges';

  @override
  String get showDecorativeBadges =>
      'Toon decoratieve badges achter beoordelingen';

  @override
  String get episodeRatings => 'Afleveringsbeoordelingen';

  @override
  String get showRatingsOnEpisodes =>
      'Toon beoordelingen voor afzonderlijke afleveringen';

  @override
  String get ratingSources => 'Beoordelingsbronnen';

  @override
  String get ratingSourcesDescription =>
      'Schakel de beoordelingsbronnen in die in de app worden weergegeven en herschik ze';

  @override
  String get pluginDetected => 'Plug-in gedetecteerd';

  @override
  String get pluginNotDetected => 'Plug-in niet gedetecteerd';

  @override
  String get pluginNotDetectedDescription =>
      'Serverplug-in wordt momenteel niet gedetecteerd. Lokale instellingen gebruiken nog steeds hun opgeslagen waarden of ingebouwde standaardinstellingen.';

  @override
  String get moonbaseAddress => 'Moonbase-adres';

  @override
  String get pluginConnected => 'Verbonden';

  @override
  String pluginConnectedVersion(String version) {
    return 'Verbonden, versie $version';
  }

  @override
  String get pluginSyncOn => 'Synchronisatie aan';

  @override
  String get pluginSyncOff => 'Synchronisatie uit';

  @override
  String get syncProfileDescription =>
      'Dit apparaat synchroniseert met het gekozen profiel totdat je een ander profiel kiest.';

  @override
  String get profileAppliesEverywhere => 'Overal toegepast';

  @override
  String get profileOverridesGlobal => 'Overschrijft globaal';

  @override
  String get profileThisDevice => 'Dit apparaat';

  @override
  String get profileLoad => 'Laden';

  @override
  String get profileLoadSubtitle => 'Server naar dit apparaat';

  @override
  String get profileSaveSubtitle => 'Dit apparaat naar server';

  @override
  String resetNamedProfile(String profile) {
    return 'Profiel $profile herstellen';
  }

  @override
  String get recentRequests => 'Recente verzoeken';

  @override
  String get recentlyAdded => 'Recent toegevoegd';

  @override
  String get trending => 'Populair';

  @override
  String get popularMovies => 'Populaire films';

  @override
  String get movieGenres => 'Filmgenres';

  @override
  String get upcomingMovies => 'Aankomende films';

  @override
  String get studios => 'Studio\'s';

  @override
  String get popularSeries => 'Populaire serie';

  @override
  String get seriesGenres => 'Serie-genres';

  @override
  String get upcomingSeries => 'Aankomende serie';

  @override
  String get networks => 'Netwerken';

  @override
  String get tags => 'Tags';

  @override
  String get genresAndTags => 'Genres en tags';

  @override
  String get seerrDiscoveryRows => 'Seerr-ontdekkingsrijen';

  @override
  String get seerrDiscoverSliders => 'Seerr-sliders voor Ontdekken';

  @override
  String get yourWatchlist => 'Jouw kijklijst';

  @override
  String get resetRowsToDefaults => 'Zet rijen terug naar de standaardwaarden';

  @override
  String get enableSeerr => 'Schakel Seerr in';

  @override
  String get showSeerrInNavigation =>
      'Seerr weergeven in navigatie (vereist serverplug-in)';

  @override
  String get seerrUnavailable =>
      'Niet beschikbaar omdat de serverplug-in Seerr-ondersteuning is uitgeschakeld.';

  @override
  String get nsfwFilter => 'NSFW-filter';

  @override
  String get hideAdultContent =>
      'Inhoud voor volwassenen verbergen in de resultaten';

  @override
  String get showMissingCollectionItems => 'Ontbrekende collectie-items tonen';

  @override
  String get showMissingCollectionItemsDesc =>
      'Ontbrekende items opnemen op collectiepagina\'s';

  @override
  String get showSeerrAvailabilityBadges =>
      'Beschikbaarheidsbadges van Seerr tonen';

  @override
  String get showSeerrAvailabilityBadgesDescription =>
      'De Seerr-status tonen op posters en seizoenen in de hele app';

  @override
  String get seerrBadgeStyle => 'Badgestijl';

  @override
  String get seerrBadgeStyleDescription =>
      'Bij Badge staat de stip van Seerr in een hoek. Bij Banner loopt de status langs de bovenkant van de poster.';

  @override
  String get seerrBadgeStyleBadge => 'Badge';

  @override
  String get seerrNotificationsSection => 'Meldingen';

  @override
  String get seerrNotifyNewRequestsTitle => 'Meldingen voor nieuwe verzoeken';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'Waarschuw mij wanneer iemand een verzoek indient';

  @override
  String get seerrNotifyLibraryAddedTitle => 'Verzoekupdates';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'Goedgekeurd, afgewezen en toegevoegd aan uw bibliotheek';

  @override
  String get seerrNotifyIssuesTitle => 'Probleemupdates';

  @override
  String get seerrNotifyIssuesSubtitle =>
      'Nieuwe problemen, reacties en oplossingen';

  @override
  String get seerrNotifyNewMediaTitle => 'Nieuwe media toegevoegd';

  @override
  String get seerrNotifyNewMediaSubtitle =>
      'Alle nieuwe media toegevoegd aan de serverbibliotheek';

  @override
  String get seerrTestNotification => 'Testmelding sturen';

  @override
  String get seerrTestNotificationDesc =>
      'Controleer pushmeldingen in de app en op de achtergrond';

  @override
  String seerrTestNotificationSentBody(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString apparaten',
      one: '1 apparaat',
    );
    return 'Verzonden naar $_temp0.';
  }

  @override
  String get seerrTestNotificationPushDisabled =>
      'Melding in de app verzonden. Pushmeldingen via de server zijn niet ingeschakeld.';

  @override
  String get seerrTestNotificationFailed => 'Testmelding sturen mislukt';

  @override
  String get seerrPushServerStatus => 'Serverpush';

  @override
  String get seerrPushDeviceStatus => 'Apparaatpush';

  @override
  String get seerrPushDeviceRegistered => 'Geregistreerd';

  @override
  String get seerrPushDeviceNotRegistered => 'Niet geregistreerd';

  @override
  String get notificationsTitle => 'Meldingen';

  @override
  String get notificationsSettingsSubtitle =>
      'Meldingen van je server, stille uren en geschiedenis';

  @override
  String get notificationsSeerrLink =>
      'Kies welke meldingen over aanvragen, problemen en de bibliotheek je ontvangt';

  @override
  String get notificationsLibrarySection => 'Bibliotheek';

  @override
  String get notificationsNewEpisodes => 'Nieuwe afleveringen';

  @override
  String get notificationsNewEpisodesDescription =>
      'Voor films ontvang je altijd een melding. Series die je kijkt, zijn series die je als favoriet hebt gemarkeerd of waaraan je bent begonnen.';

  @override
  String get notificationsNewEpisodesAll => 'Alle series';

  @override
  String get notificationsNewEpisodesWatching => 'Alleen series die ik kijk';

  @override
  String get notificationsRecordings => 'Opnames';

  @override
  String get notificationsRecordingsSubtitle =>
      'Wanneer een geplande opname klaar is of mislukt';

  @override
  String get notificationsOtherSection => 'Ander';

  @override
  String get quietHours => 'Stille uren';

  @override
  String get quietHoursSubtitle =>
      'Houd telefoonmeldingen tegen en stuur één overzicht zodra de stille uren voorbij zijn';

  @override
  String get quietHoursStart => 'Begint';

  @override
  String get quietHoursEnd => 'Eindigt';

  @override
  String get notificationHistory => 'Meldingsgeschiedenis';

  @override
  String notificationHistoryUnread(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ongelezen',
      one: '1 ongelezen',
      zero: 'Niets ongelezen',
    );
    return '$_temp0';
  }

  @override
  String get notificationHistoryEmpty => 'Nog geen meldingen';

  @override
  String testNotificationSent(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString apparaten',
      one: '1 apparaat',
    );
    return 'Verzonden naar $_temp0.';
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
      other:
          '$countString apparaten zijn niet meer geregistreerd en zijn verwijderd.',
      one: '1 apparaat is niet meer geregistreerd en is verwijderd.',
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
      other: '$countString apparaten konden niet worden bereikt.',
      one: '1 apparaat kon niet worden bereikt.',
    );
    return '$_temp0';
  }

  @override
  String get testNotificationNoDevices =>
      'In-appmelding verzonden. Er zijn geen apparaten geregistreerd voor pushmeldingen.';

  @override
  String get notificationChannelGeneral => 'Algemeen';

  @override
  String get notificationChannelRequests => 'Nieuwe aanvragen';

  @override
  String get notificationChannelRequestUpdates => 'Updates over aanvragen';

  @override
  String get notificationChannelIssues => 'Problemen';

  @override
  String get notificationChannelNewMedia => 'Nieuwe media';

  @override
  String get notificationChannelReminders => 'Herinneringen';

  @override
  String get notificationChannelMessages => 'Serverberichten';

  @override
  String get notificationChannelWatchParty => 'Watchparty\'s';

  @override
  String get notificationChannelRecordings => 'Opnames';

  @override
  String loggedInAs(String username) {
    return 'Ingelogd als: $username';
  }

  @override
  String get discoverRows => 'Seerr-ontdekkingspagina';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Schakel de rijen in die je op de hoofdpagina van Seerr wilt zien. Sleep om de volgorde te wijzigen. De aangepaste volgorde wordt gesynchroniseerd met Moonbase.';

  @override
  String get discoverRowsDescription =>
      'Schakel de rijen in die je op de hoofdpagina van Seerr wilt zien. Sleep om de volgorde te wijzigen. De aangepaste volgorde wordt gesynchroniseerd met Moonbase.';

  @override
  String get enabled => 'Ingeschakeld';

  @override
  String get hidden => 'Verborgen';

  @override
  String get aboutTitle => 'Over';

  @override
  String versionValue(String version) {
    return 'Versie $version';
  }

  @override
  String get openSourceLicenses => 'Open Source-licenties';

  @override
  String get sourceCode => 'Broncode';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'Controleer nu op updates';

  @override
  String get checksLatestDesktopRelease =>
      'Controleert de nieuwste desktopversie voor dit platform';

  @override
  String get youAreUpToDate => 'Je bent op de hoogte.';

  @override
  String get couldNotCheckForUpdates =>
      'Kan momenteel niet controleren op updates.';

  @override
  String get noCompatibleUpdate =>
      'Er is geen compatibel updatepakket gevonden voor dit platform.';

  @override
  String get updateChecksNotSupported =>
      'Updatecontroles worden niet ondersteund op dit platform.';

  @override
  String get updateNotificationsDisabled =>
      'Updatemeldingen zijn uitgeschakeld.';

  @override
  String get pleaseWaitBeforeChecking =>
      'Wacht even voordat u opnieuw controleert.';

  @override
  String get latestUpdateAlreadyShown => 'Laatste update werd al getoond.';

  @override
  String get updateAvailable => 'Update beschikbaar.';

  @override
  String updateAvailableVersion(String version) {
    return 'Update beschikbaar: v$version';
  }

  @override
  String get updateNotifications => 'Meldingen bijwerken';

  @override
  String get showWhenUpdatesAvailable =>
      'Laat zien wanneer er updates beschikbaar zijn';

  @override
  String updateAvailableTitle(String version) {
    return 'v$version beschikbaar';
  }

  @override
  String get readReleaseNotes => 'Lees de releaseopmerkingen';

  @override
  String get downloadingUpdate => 'Update downloaden...';

  @override
  String get updateDownloadFailed =>
      'Updatedownload mislukt. Probeer het opnieuw.';

  @override
  String get openReleasesPage => 'Open de Releasepagina';

  @override
  String get navigation => 'Navigatie';

  @override
  String get watchedIndicatorsBackdrops => 'Bekeken indicatoren, achtergronden';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'Focuskleur, bekeken indicatoren, achtergronden';

  @override
  String get navbarStyleToolbarAppearance =>
      'Navigatiebalkstijl, werkbalkknoppen, uiterlijk';

  @override
  String get featuredContentAppearance => 'Uitgelichte inhoud, uiterlijk';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'Limiet afbeeldingscache';

  @override
  String get clearImageCache => 'Afbeeldingscache wissen';

  @override
  String get imageCacheCleared => 'Afbeeldingscache gewist';

  @override
  String get clear => 'Wissen';

  @override
  String get browse => 'Blader';

  @override
  String get noResults => 'Geen resultaten';

  @override
  String get seerrAvailableStatus => 'Beschikbaar';

  @override
  String get seerrRequestedStatus => 'Gevraagd';

  @override
  String get seerrDownloading => 'Downloaden';

  @override
  String seerrDownloadingSize(String done, String total) {
    return 'Downloaden · $done / $total';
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
    return 'Downloaden · $percent%';
  }

  @override
  String get seerrImportingStatus => 'Importeren';

  @override
  String get seerrWaitingForImport => 'Gedownload, wacht op import';

  @override
  String get seerrDownloadStalled => 'Vastgelopen';

  @override
  String get seerrDownloadFailed => 'Download mislukt';

  @override
  String get seerrImportBlocked => 'Import geblokkeerd';

  @override
  String get seerrNotFoundYet => 'Nog niet gevonden';

  @override
  String get seerrSearchingIndexers => 'Indexers doorzoeken';

  @override
  String seerrNotFoundYetSearched(String when) {
    return 'Nog niet gevonden · gezocht $when';
  }

  @override
  String get seerrNotAvailableYet => 'Nog niet beschikbaar';

  @override
  String seerrAvailableOn(String date) {
    return 'Beschikbaar op $date';
  }

  @override
  String seerrNextEpisodeOn(String date) {
    return 'Volgende aflevering op $date';
  }

  @override
  String get seerrGetDifferentRelease => 'Andere release ophalen';

  @override
  String seerrGetDifferentReleaseConfirm(String service, String release) {
    return '$service verwijdert $release uit de downloadclient, blokkeert deze zodat die niet opnieuw wordt opgehaald en zoekt naar een andere release.';
  }

  @override
  String seerrGetDifferentReleaseDone(String service) {
    return 'Verwijderd. $service zoekt naar een andere release.';
  }

  @override
  String get seerrGetDifferentReleaseFailed =>
      'Kon de download niet verwijderen';

  @override
  String itemsCount(int count) {
    return '$count Items';
  }

  @override
  String get seerrSettings => 'Seerr-instellingen';

  @override
  String get requestMore => 'Vraag meer aan';

  @override
  String get requestMore4k => 'Vraag om meer in 4K-resolutie';

  @override
  String get request => 'Verzoek';

  @override
  String get request4k => 'Vraag om 4K';

  @override
  String get requested4k => '4K aangevraagd';

  @override
  String get cancelRequest => 'Aanvraag annuleren';

  @override
  String get cancelRequest4k => 'Verwijder de 4K-vraag';

  @override
  String get playInMoonfin => 'Speel in Moonfin';

  @override
  String get requestedByLabel => 'Aangevraagd door';

  @override
  String requestedByName(String name) {
    return 'Aangevraagd door $name';
  }

  @override
  String get manageRequests => 'Bewerk aanvragen';

  @override
  String get watchlist => 'Kijklijst';

  @override
  String get onWatchlist => 'Op de kijklijst';

  @override
  String get approve => 'Goedkeuren';

  @override
  String get declineAction => 'Afwijzen';

  @override
  String get similar => 'Vergelijkbaar';

  @override
  String get recommendations => 'Aanbevelingen';

  @override
  String cancelRequestForTitle(String title) {
    return 'Verzoek voor \"$title\" annuleren?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return '$count verzoeken voor \"$title\" annuleren?';
  }

  @override
  String get keep => 'Houden';

  @override
  String get removeRequest => 'Aanvraag verwijderen';

  @override
  String removeFailedRequestForTitle(String title) {
    return 'Je mislukte aanvraag voor \"$title\" wordt verwijderd. Je kunt deze later opnieuw aanvragen.';
  }

  @override
  String get removeFailedRequestRefused =>
      'De aanvraag is niet verwijderd. Deze is opnieuw geprobeerd of een deel ervan is binnengekomen.';

  @override
  String removeOthersFailedRequestForTitle(String title, String name) {
    return 'De mislukte aanvraag voor \"$title\" van $name wordt verwijderd. Diegene kan de titel later opnieuw aanvragen.';
  }

  @override
  String get removeFailedRequestError =>
      'Kon de aanvraag niet verwijderen. Probeer het opnieuw.';

  @override
  String get itemNotFoundInLibrary =>
      'Item niet gevonden in uw Moonfin-bibliotheek';

  @override
  String get errorSearchingLibrary => 'Fout bij zoeken in bibliotheek';

  @override
  String budgetAmount(String amount) {
    return 'Budget: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'Opbrengst: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return '$type aanvragen';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Vraag om 4K $type';
  }

  @override
  String get submitRequest => 'Verzoek indienen';

  @override
  String get allSeasons => 'Alle seizoenen';

  @override
  String get seerrSeriesContinuing =>
      'Serie gaat verder - Toekomstige seizoenen kunnen aangevraagd worden';

  @override
  String get seerrSeriesMatchDescription =>
      'We konden deze serie niet automatisch koppelen. Kies hieronder de juiste.';

  @override
  String get seerrSeriesNoMatch =>
      'We konden geen match voor deze serie vinden, dus deze kan niet worden aangevraagd.';

  @override
  String get seerrSeriesMatchFailed =>
      'Sonarr kon geen match voor deze serie vinden of was niet bereikbaar. Probeer het opnieuw of controleer de serie op Seerr.';

  @override
  String get advancedOptions => 'Geavanceerde opties';

  @override
  String get noServiceServersConfigured => 'Geen serviceservers geconfigureerd';

  @override
  String get server => 'Server';

  @override
  String get qualityProfile => 'Kwaliteitsprofiel';

  @override
  String get rootFolder => 'Hoofdmap';

  @override
  String get showMore => 'Toon meer';

  @override
  String get appearances => 'Optredens';

  @override
  String get crewSection => 'Bemanning';

  @override
  String get noRequests => 'Geen verzoeken';

  @override
  String get pendingStatus => 'In behandeling';

  @override
  String get declinedStatus => 'Afgewezen';

  @override
  String get partiallyAvailable => 'Gedeeltelijk beschikbaar';

  @override
  String get downloadingStatus => 'Downloaden';

  @override
  String get approvedStatus => 'Goedgekeurd';

  @override
  String get notRequestedStatus => 'Niet aangevraagd';

  @override
  String get blocklistedStatus => 'Geblokkeerd';

  @override
  String get deletedStatus => 'Verwijderd';

  @override
  String get failedStatus => 'Mislukt';

  @override
  String get processingStatus => 'Wordt verwerkt';

  @override
  String modifiedByName(String name) {
    return 'Gewijzigd door $name';
  }

  @override
  String get completedStatus => 'Voltooid';

  @override
  String get requestErrorDuplicate => 'Deze titel is al aangevraagd';

  @override
  String get requestErrorQuota => 'Verzoeklimiet bereikt';

  @override
  String get requestErrorBlocklisted => 'Deze titel staat op de blokkeerlijst';

  @override
  String get requestErrorNoSeasons => 'Geen seizoenen meer om aan te vragen';

  @override
  String get requestErrorPermission =>
      'U hebt geen toestemming om dit verzoek te doen';

  @override
  String get seerrRequestsTitle => 'Verzoeken';

  @override
  String get seerrIssuesTitle => 'Problemen';

  @override
  String get sortNewest => 'Nieuwste';

  @override
  String get sortLastModified => 'Laatst gewijzigd';

  @override
  String get noIssues => 'Geen problemen';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return 'Nog $remaining van $limit filmverzoeken over';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return 'Nog $remaining van $limit seizoensverzoeken over';
  }

  @override
  String partOfCollectionName(String name) {
    return 'Onderdeel van $name';
  }

  @override
  String get viewCollection => 'Collectie bekijken';

  @override
  String get requestCollection => 'Collectie aanvragen';

  @override
  String requestMoviesCount(int count) {
    return '$count films aanvragen';
  }

  @override
  String requestingProgress(int current, int total) {
    return '$current van $total aanvragen...';
  }

  @override
  String requestedMoviesCount(int count) {
    return '$count films aangevraagd';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return '$ok van $total films aangevraagd';
  }

  @override
  String get reportIssue => 'Probleem melden';

  @override
  String get issueTypeVideo => 'Video';

  @override
  String get issueTypeAudio => 'Audio';

  @override
  String get issueTypeMetadata => 'Details of afbeeldingen';

  @override
  String get issueTypeVersion => 'Verkeerde versie of editie';

  @override
  String get issueDetailsOptional => 'Details (optioneel)';

  @override
  String get issueDetailsRequiredHint =>
      'Beschrijf het probleem om het onder Overig te melden.';

  @override
  String issueDetailsTooLong(int max) {
    return 'Gebruik maximaal $max tekens.';
  }

  @override
  String get issueReportPrivate =>
      'Alleen jij en de beheerders kunnen je melding zien.';

  @override
  String get issueReportSharedWithTracker =>
      'Alleen jij en de beheerders kunnen je melding in Silo zien. Deze wordt ook met je naam doorgestuurd naar de issuetracker die de beheerders gebruiken.';

  @override
  String get issueReported => 'Probleem gemeld';

  @override
  String get issueStatusDismissed => 'Afgewezen';

  @override
  String issueReportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count meldingen',
      one: '1 melding',
    );
    return '$_temp0';
  }

  @override
  String reportedByNameAndOthers(String name, int count) {
    return 'Gemeld door $name en nog $count';
  }

  @override
  String get issueCommentSharedWithTracker =>
      'Reacties gaan ook naar de issuetracker die de beheerders van je server gebruiken.';

  @override
  String get withdrawIssueAction => 'Probleem intrekken';

  @override
  String get withdrawIssueConfirm =>
      'Dit probleem intrekken? Je melding en reacties worden verwijderd.';

  @override
  String get deleteSiloIssueConfirm =>
      'Dit probleem verwijderen? De bijbehorende meldingen en tijdlijn worden verwijderd. Een eventuele kopie in de issuetracker blijft behouden.';

  @override
  String get issueReportDisabled =>
      'Problemen melden is uitgeschakeld op deze server.';

  @override
  String get issueReportUnavailable =>
      'Deze titel is niet meer voor je beschikbaar.';

  @override
  String get issueReportQuota =>
      'Je hebt te veel openstaande meldingen. Je kunt weer nieuwe melden zodra er een paar zijn opgelost.';

  @override
  String get issueReportLater =>
      'Je kunt momenteel geen problemen meer melden. Probeer het later opnieuw.';

  @override
  String get issueReportFailed =>
      'Kon dit probleem niet melden. Probeer het opnieuw.';

  @override
  String get issueActionFailed =>
      'Kon dit probleem niet bijwerken. Probeer het opnieuw.';

  @override
  String get whatsWrong => 'Wat is er mis?';

  @override
  String get allEpisodes => 'Alle afleveringen';

  @override
  String get episode => 'Aflevering';

  @override
  String get openStatus => 'Open';

  @override
  String get resolvedStatus => 'Opgelost';

  @override
  String get resolveAction => 'Oplossen';

  @override
  String get reopenAction => 'Heropenen';

  @override
  String reportedByName(String name) {
    return 'Gemeld door $name';
  }

  @override
  String commentsCount(int count) {
    return '$count reacties';
  }

  @override
  String get addComment => 'Een reactie toevoegen';

  @override
  String get deleteIssueConfirm => 'Dit probleem verwijderen?';

  @override
  String get submitReport => 'Melding verzenden';

  @override
  String get tmdbScore => 'TMDB-score';

  @override
  String get releaseDateLabel => 'Releasedatum';

  @override
  String get firstAirDateLabel => 'Eerste uitzenddatum';

  @override
  String get revenueLabel => 'Winst';

  @override
  String get runtimeLabel => 'Looptijd';

  @override
  String get budgetLabel => 'Begroting';

  @override
  String get originalLanguageLabel => 'Originele taal';

  @override
  String get seasonsLabel => 'Seizoenen';

  @override
  String get episodesLabel => 'Afleveringen';

  @override
  String get access => 'Toegang';

  @override
  String get add => 'Toevoegen';

  @override
  String get address => 'Adres';

  @override
  String get analytics => 'Analyses';

  @override
  String get catalog => 'Catalogus';

  @override
  String get content => 'Inhoud';

  @override
  String get copy => 'Kopiëren';

  @override
  String get create => 'Creëren';

  @override
  String get disable => 'Uitzetten';

  @override
  String get done => 'Klaar';

  @override
  String get edit => 'Bewerken';

  @override
  String get encoding => 'Codering';

  @override
  String get error => 'Fout';

  @override
  String get forward => 'Vooruit';

  @override
  String get general => 'Algemeen';

  @override
  String get go => 'Gaan';

  @override
  String get install => 'Installeren';

  @override
  String get installed => 'Geïnstalleerd';

  @override
  String get interval => 'Interval';

  @override
  String get name => 'Naam';

  @override
  String get networking => 'Netwerken';

  @override
  String get next => 'Volgende';

  @override
  String get path => 'Pad';

  @override
  String get paused => 'Gepauzeerd';

  @override
  String get permissions => 'Machtigingen';

  @override
  String get processing => 'Verwerking';

  @override
  String get profile => 'Profiel';

  @override
  String get provider => 'Aanbieder';

  @override
  String get refresh => 'Vernieuwen';

  @override
  String get remote => 'Afstandsbediening';

  @override
  String get rename => 'Hernoemen';

  @override
  String get revoke => 'Herroepen';

  @override
  String get role => 'Rol';

  @override
  String get root => 'Root';

  @override
  String get run => 'Uitvoeren';

  @override
  String get search => 'Zoeken';

  @override
  String get select => 'Selecteer';

  @override
  String get send => 'Versturen';

  @override
  String get sessions => 'Sessies';

  @override
  String get set => 'Set';

  @override
  String get status => 'Status';

  @override
  String get stop => 'Stoppen';

  @override
  String get streaming => 'Streamen';

  @override
  String get time => 'Tijd';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'Verwijderen';

  @override
  String get up => 'Omhoog';

  @override
  String get update => 'Bijwerken';

  @override
  String get upload => 'Uploaden';

  @override
  String get unmute => 'Dempen opheffen';

  @override
  String get mute => 'Dempen';

  @override
  String get branding => 'Merk';

  @override
  String get adminDrawerDashboard => 'Dashboard';

  @override
  String get adminDrawerAnalytics => 'Analyses';

  @override
  String get adminDrawerSettings => 'Instellingen';

  @override
  String get adminDrawerBranding => 'Merk';

  @override
  String get adminDrawerUsers => 'Gebruikers';

  @override
  String get adminDrawerLibraries => 'Bibliotheken';

  @override
  String get adminDrawerDisplay => 'Weergave';

  @override
  String get adminDrawerMetadata => 'Metagegevens';

  @override
  String get adminDrawerNfo => 'NFO-instellingen';

  @override
  String get adminDrawerTranscoding => 'Transcoderen';

  @override
  String get adminDrawerResume => 'Hervatten';

  @override
  String get adminDrawerStreaming => 'Streamen';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'Apparaten';

  @override
  String get adminDrawerActivity => 'Activiteit';

  @override
  String get adminDrawerNetworking => 'Netwerken';

  @override
  String get adminDrawerApiKeys => 'API-sleutels';

  @override
  String get adminDrawerBackups => 'Back-ups';

  @override
  String get adminDrawerLogs => 'Logboeken';

  @override
  String get adminDrawerScheduledTasks => 'Geplande taken';

  @override
  String get adminDrawerPlugins => 'Plug-ins';

  @override
  String get adminDrawerRepositories => 'Opslagplaatsen';

  @override
  String get adminDrawerLiveTv => 'Live-tv';

  @override
  String get adminExitTooltip => 'Sluit beheerder af';

  @override
  String get adminPremiereNoteLiveTv =>
      'Voor live-tv is Emby Premiere nodig. Zonder dit abonnement importeert de server geen zenders en maakt deze geen opnames.';

  @override
  String get adminPremiereNoteBackups =>
      'Voor Backup & Restore is Emby Premiere nodig zodra de proefperiode afloopt.';

  @override
  String get adminGeneralRunAtStartup => 'Server uitvoeren bij opstarten';

  @override
  String get adminGeneralLaunchWebApp =>
      'Open de webapp in een browser wanneer de server start';

  @override
  String get adminGeneralBannerText => 'Bannertekst op startscherm';

  @override
  String get adminGeneralBannerTextHelp =>
      'Wordt voor elke gebruiker op het startscherm getoond';

  @override
  String get adminGeneralSectionMaintenance => 'Onderhoudsmodus';

  @override
  String get adminGeneralMaintenanceMode =>
      'Zet de server in de onderhoudsmodus';

  @override
  String get adminGeneralMaintenanceModeHelp =>
      'Gebruikers zien alleen het onderhoudsbericht.';

  @override
  String get adminGeneralMaintenanceMessage => 'Onderhoudsbericht';

  @override
  String get adminGeneralMaintenanceMessageHelp =>
      'Laat dit leeg voor een algemeen bericht in de taal van elke gebruiker.';

  @override
  String get adminGeneralSectionUpdates => 'Automatische updates';

  @override
  String get adminGeneralAutoUpdate => 'Server automatisch bijwerken';

  @override
  String get adminGeneralAutoRestart =>
      'Automatisch opnieuw opstarten om updates toe te passen';

  @override
  String get adminGeneralAutoRestartHelp =>
      'De server start alleen opnieuw op wanneer er geen gebruikers actief zijn.';

  @override
  String adminTaskTriggerSystemEvent(String event) {
    return 'Na een systeemgebeurtenis ($event)';
  }

  @override
  String get adminPluginNeedsPremiere =>
      'Vereist Emby Premiere na een gratis proefperiode van 14 dagen';

  @override
  String get adminEmbyBackupsHelp =>
      'Emby maakt back-ups via de plug-in Backup & Restore.';

  @override
  String get adminEmbyBackupsNoPlugin =>
      'De plug-in Backup & Restore is niet geïnstalleerd. Installeer deze vanuit de plug-incatalogus om een back-up van deze server te maken.';

  @override
  String get adminEmbyBackupNow => 'Nu een back-up maken';

  @override
  String get adminEmbyFullBackup => 'Volledige back-up';

  @override
  String get adminEmbyLightBackups => 'Databaseback-ups';

  @override
  String adminEmbyBackupServerVersion(String version) {
    return 'Emby $version';
  }

  @override
  String adminEmbyRestoreConfirm(String name) {
    return '$name herstellen? Hiermee worden de bibliotheken, instellingen, gebruikers en wachtwoorden van deze server vervangen, en de server wordt daarna afgesloten. Mogelijk moet je deze zelf opnieuw starten.';
  }

  @override
  String get adminEmbyRestoreServerId => 'Server-ID herstellen';

  @override
  String get adminEmbyRestoreServerIdHelp =>
      'Schakel dit uit als je dezelfde back-up op meerdere servers herstelt.';

  @override
  String get adminEmbyRestoreShuttingDown =>
      'Het herstellen is voltooid en de server wordt afgesloten. Start de server opnieuw als deze niet vanzelf herstart.';

  @override
  String get adminHiddenRemotely =>
      'Verbergen op inlogschermen bij een externe verbinding';

  @override
  String get adminHiddenFromUnusedDevices =>
      'Verbergen op inlogschermen op apparaten waarop deze gebruiker nooit heeft ingelogd';

  @override
  String get adminSimultaneousStreamLimitHelp =>
      'Beperkt hoeveel video\'s deze gebruiker tegelijk kan afspelen.';

  @override
  String get adminUnlimited => 'Onbeperkt';

  @override
  String get adminAutoRemoteQuality => 'Automatische externe kwaliteit (Mbps)';

  @override
  String get adminAutoRemoteQualityHelp =>
      'Wordt extern gebruikt wanneer de speler op automatische kwaliteit staat. Laat leeg om dit te detecteren.';

  @override
  String get adminAllowCameraUpload => 'Camera-upload toestaan';

  @override
  String get adminAllowSubtitleDownloading =>
      'Ondertiteling downloaden toestaan';

  @override
  String get adminAllowMediaConversion => 'Mediaconversie toestaan';

  @override
  String get adminAllowSyncTranscoding =>
      'Downloads toestaan waarvoor transcodering nodig is';

  @override
  String get adminAllowSharingPersonalItems =>
      'Delen van afspeellijsten met andere gebruikers toestaan';

  @override
  String get adminAllowPreferenceAccess =>
      'Wijzigen van eigen wachtwoord en profielafbeelding toestaan';

  @override
  String get adminTagMode => 'Tagmodus';

  @override
  String get adminEmbyConnect => 'Emby Verbinden';

  @override
  String get adminEmbyConnectUser =>
      'Gebruikersnaam of e-mailadres voor Emby Connect';

  @override
  String get adminEmbyConnectHelp =>
      'Laat deze gebruiker inloggen vanuit elke Emby-app zonder het serveradres te kennen.';

  @override
  String get adminEmbyConnectLink => 'Koppelen';

  @override
  String get adminEmbyConnectUnlink => 'Ontkoppelen';

  @override
  String get adminEmbyConnectLinked => 'Gekoppeld aan Emby Connect';

  @override
  String get adminEmbyConnectPending =>
      'Uitnodiging verzonden. De koppeling wordt gemaakt zodra de uitnodiging is geaccepteerd.';

  @override
  String get adminEmbyConnectUnlinked =>
      'Koppeling met Emby Connect verwijderd';

  @override
  String get adminEmbyConnectNotFound =>
      'Er is geen Emby Connect-account met die gebruikersnaam of dat e-mailadres.';

  @override
  String get adminLibImportPlaylists => 'Afspeellijstbestanden importeren';

  @override
  String get adminLibExcludeFromSearch => 'Uitsluiten van globaal zoeken';

  @override
  String get adminLibForcedSubtitlesOnly =>
      'Alleen geforceerde ondertiteling downloaden';

  @override
  String get adminLibImportCollections =>
      'Collecties importeren uit metadatadownloaders';

  @override
  String get adminLibThumbnailInterval => 'Interval voor voorbeeldminiaturen';

  @override
  String adminLibThumbnailEverySeconds(int count) {
    return 'Om de $count seconden';
  }

  @override
  String get adminLibThumbnailAtChapters => 'Bij hoofdstukmarkeringen';

  @override
  String get adminLibSaveThumbnailsWithMedia =>
      'Voorbeeldminiaturen opslaan in mediamappen';

  @override
  String get adminLibrarySectionMarkers => 'Intromarkeringen';

  @override
  String get adminLibIntroDetection => 'Intro\'s detecteren';

  @override
  String get adminLibIntroDetectionDuringScan =>
      'Intro\'s detecteren tijdens de bibliotheekscan';

  @override
  String get adminProviderEmbyGuide => 'Emby-gidsgegevens';

  @override
  String get adminLiveTvEmbyGuideSelectLineup =>
      'Selecteer een zenderoverzicht. Controleer de postcode als er geen in de lijst staat. Voor zenderoverzichten is Emby Premiere vereist.';

  @override
  String get adminLiveTvWakeServer => 'Server wekken voor opnames';

  @override
  String get adminDrawerLiveTvChannels => 'Live-tv-zenders';

  @override
  String get adminPageDescLiveTvChannels =>
      'Zenders in- en uitschakelen en de volgorde instellen';

  @override
  String get adminLiveTvChannelsEmpty =>
      'Nog geen zenders. Ze verschijnen hier zodra een tuner is ingesteld en de server de zenders heeft geïmporteerd.';

  @override
  String get adminTranscodingHwaAdvanced => 'Geavanceerd';

  @override
  String get adminTranscodingHwaHelp =>
      'Met Geavanceerd kun je de hardwarecodecs kiezen en ordenen.';

  @override
  String get adminTranscodingHwDecoders => 'Gewenste hardwaredecoders';

  @override
  String get adminTranscodingHwEncoders => 'Gewenste hardware-encoders';

  @override
  String get adminTranscodingTempPathHelp =>
      'Waar de transcoder de werkbestanden bewaart. Laat dit leeg om de gegevensmap van de server te gebruiken.';

  @override
  String get adminTranscodingThrottleHelp =>
      'Vertraagt het transcoderen zodra er genoeg is gebufferd om het CPU-gebruik te verlagen.';

  @override
  String get adminTranscodingDownmixHelp =>
      'Verhoogt het volume wanneer audio wordt gedownmixt. Met 1 blijft het oorspronkelijke volume behouden.';

  @override
  String get adminTranscodingFontExtraction =>
      'Direct extraheren van lettertypen toestaan';

  @override
  String get adminTranscodingMaxResolution =>
      'Maximale transcoderingsresolutie';

  @override
  String get adminTranscodingMaxResolutionHelp =>
      'Een limiet voor elke transcodering, ongeacht de kwaliteit die de app aanvraagt.';

  @override
  String get adminTranscodingToneMapSoftware =>
      'Tonemapping bij softwaretranscodering';

  @override
  String get adminTranscodingToneMapHardware =>
      'Tonemapping bij hardwaretranscodering';

  @override
  String get adminTranscodingToneMapHelp =>
      'Voorkomt dat HDR-video er dof en flets uitziet bij het transcoderen.';

  @override
  String get adminNetworkingLocalAddress => 'Lokaal IP-adres';

  @override
  String get adminNetworkingLocalAddressHelp =>
      'Het lokale adres dat de server aan apps doorgeeft. Laat dit leeg om het automatisch te detecteren.';

  @override
  String get adminNetworkingBehindProxy =>
      'HTTPS wordt afgehandeld door een reverse proxy';

  @override
  String get adminNetworkingExternalDomain => 'Extern domein';

  @override
  String get adminNetworkingExternalDomainHelp =>
      'Een domein of dynamische DNS-naam voor externe verbindingen, zonder protocol of poort. Dit is vereist voor een aangepast certificaat.';

  @override
  String get adminNetworkingUpnp => 'Automatische poorttoewijzing inschakelen';

  @override
  String get adminNetworkingUpnpHelp =>
      'Probeert de openbare poort via UPnP aan de lokale poort toe te wijzen. Sommige routers ondersteunen dit niet.';

  @override
  String get adminNetworkingProxyHeaders =>
      'Proxyheaders uitlezen voor clientadressen';

  @override
  String get adminNetworkingProxyHeadersHelp =>
      'Gebruikt headers zoals X-Forwarded-For om het adres van elke client te achterhalen. Schakel dit alleen in achter een reverse proxy.';

  @override
  String get adminNetworkingProxyHeadersRemote =>
      'Alleen wanneer ze externe adressen bevatten';

  @override
  String get adminNetworkingIpv4Only =>
      'IPv4 gebruiken voor uitgaande verzoeken';

  @override
  String get adminNetworkingIpv4OnlyHelp =>
      'Voor als metadataproviders en andere diensten niet bereikbaar zijn via IPv6.';

  @override
  String get adminOnePerLine => 'Eén per regel';

  @override
  String get adminStreamingStreamLimit =>
      'Max. aantal gelijktijdige videostreams';

  @override
  String get adminStreamingStreamLimitHelp =>
      'Hoeveel video\'s er tegelijk op de server kunnen worden afgespeeld. 0 betekent geen limiet.';

  @override
  String get adminSyncJobsConversions => 'Conversietaken';

  @override
  String get adminSyncJobsDownloads => 'Downloadtaken';

  @override
  String get adminSyncJobsEmpty => 'Geen taken';

  @override
  String get adminSyncJobCancel => 'Taak annuleren';

  @override
  String adminSyncJobCancelConfirm(String name) {
    return '$name annuleren en uit de lijst verwijderen?';
  }

  @override
  String get adminSyncJobConverting => 'Converteren';

  @override
  String get adminSyncJobReady => 'Klaar om over te dragen';

  @override
  String get adminSyncJobTransferring => 'Overdragen';

  @override
  String get adminSyncJobCompletedWithError => 'Voltooid met fouten';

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
  String get adminPageDescDatabase => 'Cachegrootte en onderhoud';

  @override
  String get adminDatabaseWarning =>
      'Dit zijn geavanceerde opties. Laat ze op de standaardwaarden staan, tenzij je een reden hebt om ze te wijzigen.';

  @override
  String get adminDatabaseCacheSize => 'Grootte van databasecache (MB)';

  @override
  String get adminDatabaseCacheSizeHelp =>
      'Hoeveel van elk databasebestand de server in het geheugen houdt. Meer kan de server sneller maken. Wordt van kracht na een herstart.';

  @override
  String get adminDatabaseOptimize =>
      'Database optimaliseren bij het afsluiten van de server';

  @override
  String get adminDatabaseOptimizeHelp =>
      'Meestal doet dit niets, maar af en toe wordt er een analyse uitgevoerd die de query\'s van de server verbetert. Het afsluiten kan langer duren.';

  @override
  String get adminDatabaseAnalysisLimit => 'Rijlimiet voor analyse';

  @override
  String get adminDatabaseAnalysisLimitHelp =>
      'Ongeveer hoeveel rijen van elke index de optimalisatiestap leest. Meer rijen werkt beter, maar kan het afsluiten vertragen.';

  @override
  String get adminDatabaseVacuum =>
      'Database opschonen (VACUUM) bij de volgende keer opstarten';

  @override
  String get adminDatabaseVacuumHelp =>
      'Bouwt het databasebestand opnieuw op zodat het zo min mogelijk ruimte inneemt, wat de prestaties kan verbeteren. De server is ondertussen niet bruikbaar en toont geen voortgang, dus sluit hem niet geforceerd af. Deze optie wordt na die keer opstarten automatisch weer uitgeschakeld.';

  @override
  String get adminDrawerCinemaIntros => 'Bioscoopintro\'s';

  @override
  String get adminPageDescCinemaIntros =>
      'Trailers en intro\'s vóór het afspelen';

  @override
  String get adminCinemaIntrosPlayBefore => 'Intro\'s afspelen vóór';

  @override
  String get adminCinemaIntrosUpcoming =>
      'Trailers van nieuwe en aankomende films opnemen';

  @override
  String get adminCinemaIntrosOlder => 'Trailers van oudere films opnemen';

  @override
  String get adminCinemaIntrosLibrary =>
      'Trailers van films in mijn bibliotheken opnemen';

  @override
  String get adminCinemaIntrosLibraryHelp =>
      'Hiervoor moeten lokale trailers zijn ingesteld.';

  @override
  String get adminCinemaIntrosCount => 'Aantal af te spelen trailers';

  @override
  String get adminCinemaIntrosParental => 'Slim ouderlijk toezicht';

  @override
  String get adminCinemaIntrosParentalHelp =>
      'Kiest alleen trailers met dezelfde of een lagere leeftijdsclassificatie dan wat er wordt gekeken.';

  @override
  String get adminCinemaIntrosUnwatchedOnly =>
      'Intro\'s alleen afspelen vóór niet-bekeken content';

  @override
  String get adminCinemaIntrosSimilarOnly =>
      'Alleen trailers afspelen die lijken op wat er wordt gekeken';

  @override
  String get adminCinemaIntrosSimilarOnlyHelp =>
      'Op basis van gedeelde genres, tags, studio\'s enzovoort.';

  @override
  String get adminCinemaIntrosCustom => 'Aangepaste intro\'s';

  @override
  String get adminCinemaIntrosCustomPath => 'Map voor aangepaste intro\'s';

  @override
  String get adminCinemaIntrosCustomPathHelp =>
      'Een map met video\'s. Na de trailers wordt er willekeurig één gekozen en afgespeeld.';

  @override
  String get adminCinemaIntrosCodecPath => 'Map voor codec-intro\'s';

  @override
  String get adminCinemaIntrosCodecPathHelp =>
      'Een map met video\'s. Een video waarvan de bestandsnaam overeenkomt met de videocodec, de audiocodec, het audioprofiel of een tag, wordt vóór de hoofdfilm afgespeeld.';

  @override
  String get adminDrawerDlna => 'DLNA';

  @override
  String get adminPageDescDlna => 'Play To en de DLNA-server';

  @override
  String get adminDlnaPlayTo => 'DLNA Play To inschakelen';

  @override
  String get adminDlnaPlayToHelp =>
      'Emby kan apparaten in je netwerk vinden en op afstand bedienen.';

  @override
  String get adminDlnaServer => 'DLNA-server inschakelen';

  @override
  String get adminDlnaServerHelp =>
      'Laat de server media streamen naar DLNA-apparaten.';

  @override
  String get adminDlnaDefaultUser => 'Standaardgebruiker';

  @override
  String get adminDlnaDefaultUserHelp =>
      'Bepaalt welke bibliotheken verbonden apparaten zien. Een apparaatprofiel kan dit overschrijven.';

  @override
  String get adminDlnaDebugLog => 'DLNA-debuglogboek inschakelen';

  @override
  String get adminDlnaDebugLogHelp =>
      'Maakt grote logbestanden aan. Schakel dit alleen in tijdens het oplossen van problemen.';

  @override
  String get adminDrawerCameraUpload => 'Camera-upload';

  @override
  String get adminPageDescCameraUpload =>
      'Waar foto\'s van telefoons worden opgeslagen';

  @override
  String get adminCameraUploadPath => 'Map voor camera-upload';

  @override
  String get adminCameraUploadPathHelp =>
      'Laat dit leeg om de standaardmap te gebruiken. Een aangepaste map moet ook als bibliotheek worden toegevoegd.';

  @override
  String get adminCameraUploadSubfolders => 'Submap maken voor elk apparaat';

  @override
  String get adminDrawerConversions => 'Conversies';

  @override
  String get adminPageDescConversions => 'Geconverteerde media en downloads';

  @override
  String get adminConversionsTempPath => 'Map voor tijdelijke bestanden';

  @override
  String get adminConversionsTempPathHelp =>
      'Waar media worden bewaard tijdens het converteren.';

  @override
  String get adminConversionsFullSpeed => 'Converteren op volle snelheid';

  @override
  String get adminConversionsFullSpeedHelp =>
      'Conversies worden standaard langzaam uitgevoerd om de belasting laag te houden.';

  @override
  String get adminDrawerPremiere => 'Emby Premiere';

  @override
  String get adminPageDescPremiere => 'Licentiestatus en sleutel';

  @override
  String get adminPremiereActive => 'Premiere is actief op deze server.';

  @override
  String get adminPremiereInactive =>
      'Deze server heeft geen Premiere-sleutel.';

  @override
  String get adminPremiereKeyInvalid =>
      'Er is een sleutel ingesteld, maar deze is niet actief. Mogelijk is de sleutel verkeerd getypt of verlopen.';

  @override
  String get adminPremiereCurrentKey => 'Huidige sleutel';

  @override
  String get adminPremiereNewKey => 'Nieuwe sleutel';

  @override
  String get adminPremiereNewKeyHint =>
      'Plak de sleutel uit je e-mail van Emby Premiere.';

  @override
  String get adminPremiereSaveKey => 'Sleutel opslaan';

  @override
  String get adminPremiereRemoveKey => 'Sleutel verwijderen';

  @override
  String get adminPremiereKeyRejected =>
      'Emby heeft de sleutel opgeslagen, maar niet geaccepteerd.';

  @override
  String get adminPremiereLoadFailed => 'Kan de Premiere-status niet laden';

  @override
  String get embyPremiereRequiredTitle => 'Emby Premiere vereist';

  @override
  String get embyPremiereRequiredBody =>
      'Hiervoor is een actief Emby Premiere-abonnement op de server vereist.';

  @override
  String get embyPremiereRequiredSaveBody =>
      'Hiervoor is een actief Emby Premiere-abonnement vereist. Emby bewaart de instelling, maar gebruikt deze pas zodra Premiere actief is.';

  @override
  String get embyPremiereLearnMore => 'Meer informatie';

  @override
  String get embyPremiereSaveAnyway => 'Toch opslaan';

  @override
  String get embyPremiereEnterKey => 'Sleutel invoeren';

  @override
  String get adminPremiereNote =>
      'Hiervoor is Emby Premiere vereist. De server bewaart deze instelling, maar gebruikt deze pas zodra Premiere actief is.';

  @override
  String adminExternalIdLabel(String name) {
    return '$name-ID';
  }

  @override
  String get adminExternalIdTypePerson => 'Persoon';

  @override
  String get adminExternalIdTypeArtist => 'Artiest';

  @override
  String get adminExternalIdTypeAlbumArtist => 'Albumartiest';

  @override
  String get adminExternalIdTypeOtherArtist => 'Andere artiest';

  @override
  String get adminExternalIdTypeReleaseGroup => 'Releasegroep';

  @override
  String get adminExternalIdTypeBook => 'Boek';

  @override
  String get adminPlaybackHwAccelWarning =>
      'Hardwareversnelling kan op sommige systemen instabiel zijn. Houd het besturingssysteem en de videodrivers up-to-date en zet dit terug op Geen als video niet meer wordt afgespeeld.';

  @override
  String get adminLibMetadataChangeHelp =>
      'Wijzigingen in metadata-instellingen gelden voor nieuwe content. Vernieuw bestaande content op de detailpagina of vernieuw de bibliotheek om deze bij te werken.';

  @override
  String get adminLibFetcherSettings => 'Ophaalinstellingen';

  @override
  String adminLibImageOptionsTitle(String type) {
    return 'Afbeeldingsopties voor $type';
  }

  @override
  String get adminLibFetchImages => 'Afbeeldingen ophalen';

  @override
  String get adminLibMaxBackdrops => 'Maximumaantal achtergronden per item';

  @override
  String get adminLibMinBackdropWidth =>
      'Minimale downloadbreedte voor achtergronden';

  @override
  String get adminImageTypeArt => 'Clearart';

  @override
  String get adminImageTypeBox => 'Box';

  @override
  String get adminImageTypeBoxRear => 'Box (achterkant)';

  @override
  String get adminImageTypeDisc => 'Disc';

  @override
  String get adminImageTypeMenu => 'Menu';

  @override
  String get adminActivityMediaDetails => 'Mediadetails';

  @override
  String get adminNetworkingOtherPublishedUriHint =>
      'bijv. 192.168.1.0/24=http://192.168.1.5:8096';

  @override
  String get adminMetadataFieldOriginalLanguage => 'Originele taal';

  @override
  String get adminMetadataFieldDateAdded => 'Datum toegevoegd';

  @override
  String get adminMetadataFieldArtists => 'Artiesten';

  @override
  String get adminMetadataFieldAlbumArtists => 'Albumartiesten';

  @override
  String get adminMetadataFieldAlbum => 'Album';

  @override
  String get adminMetadataFieldSeriesName => 'Serienaam';

  @override
  String get adminMetadataFieldEpisodeNumber => 'Afleveringsnummer';

  @override
  String get adminMetadataFieldSeasonNumber => 'Seizoensnummer';

  @override
  String get adminMetadataFieldTrackNumber => 'Tracknummer';

  @override
  String get adminMetadataFieldDiscNumber => 'Discnummer';

  @override
  String get adminMetadataFieldAirTime => 'Uitzendtijd';

  @override
  String get adminMetadataFieldRuntime => 'Speelduur in minuten';

  @override
  String get adminMetadataFieldPlaceOfBirth => 'Geboorteplaats';

  @override
  String get adminMetadataFieldBirthDate => 'Geboortedatum';

  @override
  String get adminMetadataFieldBirthYear => 'Geboortejaar';

  @override
  String get adminMetadataFieldDeathDate => 'Overlijdensdatum';

  @override
  String get adminMetadataFieldAspectRatio => 'Originele beeldverhouding';

  @override
  String get adminMetadataFieldAirsBeforeSeason => 'Uitgezonden voor seizoen';

  @override
  String get adminMetadataFieldAirsAfterSeason => 'Uitgezonden na seizoen';

  @override
  String get adminMetadataFieldAirsBeforeEpisode =>
      'Uitgezonden voor aflevering';

  @override
  String get adminMetadataNamesHelp =>
      'Scheid meerdere namen met een puntkomma.';

  @override
  String get adminMetadataSectionRatings => 'Beoordelingen';

  @override
  String get adminMetadataItemLocked =>
      'De metadata van dit item is vergrendeld. Ontgrendel deze voordat je het item identificeert.';

  @override
  String get adminMetadataNameOrIdRequired =>
      'Voer een naam of een extern ID in.';

  @override
  String get adminLibMetadataReaders => 'Metadatalezers';

  @override
  String adminLibSimilarProvidersFor(String type) {
    return 'Aanbieders van vergelijkbare items: $type';
  }

  @override
  String get adminLibMediaSegmentProviders => 'Aanbieders van mediasegmenten';

  @override
  String get adminLibEnableLibrary => 'Bibliotheek inschakelen';

  @override
  String get adminLibEnableLibraryHelp =>
      'Als je de bibliotheek uitschakelt, wordt deze verborgen in alle gebruikersweergaven.';

  @override
  String get adminLibSaveLyricsWithMedia =>
      'Songteksten opslaan in mediamappen';

  @override
  String get adminLibUseCustomTagDelimiters =>
      'Aangepast scheidingsteken voor tags gebruiken';

  @override
  String get adminLibCustomTagDelimiters =>
      'Aangepast scheidingsteken voor tags';

  @override
  String get adminLibCustomTagDelimitersHelp =>
      'Tekens die als scheidingsteken worden gebruikt om tags te splitsen.';

  @override
  String get adminLibDelimiterWhitelist => 'Whitelist voor scheidingstekens';

  @override
  String get adminLibDelimiterWhitelistHelp =>
      'Items die worden uitgezonderd van tagsplitsing, één per regel.';

  @override
  String get adminLibDownloadLanguages => 'Downloadtalen';

  @override
  String get adminLibraryFolderRequired =>
      'Voeg minimaal één map toe aan deze bibliotheek.';

  @override
  String get adminRenameLibraryWarning =>
      'Als je een bibliotheek hernoemt, gaat alle metadata verloren. Ga voorzichtig te werk.';

  @override
  String adminDeleteLibraryConfirm(String name) {
    return 'De bibliotheek \"$name\" verwijderen? Bestanden op de schijf worden niet verwijderd.';
  }

  @override
  String get adminDeleteLibraryLocations =>
      'Deze medialocaties worden uit de bibliotheek verwijderd:';

  @override
  String get adminRefreshMode => 'Vernieuwingsmodus';

  @override
  String get adminRefreshModeScan =>
      'Scannen naar nieuwe en bijgewerkte bestanden';

  @override
  String get adminRefreshModeMissing => 'Zoeken naar ontbrekende metadata';

  @override
  String get adminReplaceTrickplayImages =>
      'Bestaande trickplay-afbeeldingen vervangen';

  @override
  String get adminRefreshDialogHelp =>
      'Metadata wordt vernieuwd op basis van de instellingen en internetservices die in het dashboard zijn ingeschakeld.';

  @override
  String adminActivityCount(String shown, String total) {
    return '$shown van $total';
  }

  @override
  String get adminLiveTvTabSources => 'Tuners en gids';

  @override
  String get adminLiveTvTabRecordings => 'Opnames';

  @override
  String get adminLiveTvAddTuner => 'Tunerapparaat toevoegen';

  @override
  String get adminLiveTvEditTuner => 'Tunerapparaat bewerken';

  @override
  String get adminLiveTvTunerType => 'Tunertype';

  @override
  String get adminLiveTvDetectDevices => 'Mijn apparaten detecteren';

  @override
  String get adminLiveTvNoNewDevices => 'Geen nieuwe apparaten gevonden';

  @override
  String get adminLiveTvDrmNote => 'Zenders met DRM worden niet geïmporteerd.';

  @override
  String get adminLiveTvTunerSaved => 'Tuner opgeslagen';

  @override
  String get adminLiveTvDeleteTuner => 'Tunerapparaat verwijderen';

  @override
  String get adminLiveTvDeleteTunerConfirm =>
      'Weet je zeker dat je dit tunerapparaat wilt verwijderen?';

  @override
  String get adminLiveTvDeleteProvider => 'Gidsaanbieder verwijderen';

  @override
  String get adminLiveTvDeleteProviderConfirm =>
      'Weet je zeker dat je deze gidsaanbieder wilt verwijderen?';

  @override
  String get adminLiveTvProviderSaved => 'Gidsaanbieder opgeslagen';

  @override
  String get adminLiveTvAddProvider => 'Aanbieder toevoegen';

  @override
  String get adminLiveTvRefreshGuide => 'Gidsgegevens vernieuwen';

  @override
  String get adminLiveTvMapChannels => 'Zenders koppelen';

  @override
  String get adminLiveTvNoTunerChannels => 'Geen tunerzenders gevonden';

  @override
  String get adminLiveTvXmltvPathHelp =>
      'Een pad of URL naar een XMLTV-bestand. De server leest het en controleert op updates. Je bent zelf verantwoordelijk voor het maken en bijwerken van het bestand.';

  @override
  String adminLiveTvSdCreateAccount(String url) {
    return 'Maak een account aan op $url';
  }

  @override
  String get adminLiveTvSdSignIn => 'Inloggen';

  @override
  String get adminLiveTvSdLineup => 'Zenderoverzicht';

  @override
  String get adminLiveTvSdSelectLineup =>
      'Selecteer een zenderoverzicht. Als er geen wordt weergegeven, controleer dan je gebruikersnaam, wachtwoord en postcode.';

  @override
  String get adminLiveTvGuideDays =>
      'Aantal dagen met gidsgegevens om te downloaden';

  @override
  String get adminLiveTvGuideDaysHelp =>
      'Met meer dagen kun je verder vooruit plannen en meer programma\'s bekijken, maar het downloaden duurt langer. Automatisch kiest een waarde op basis van het aantal zenders.';

  @override
  String get adminLiveTvRecordingPath => 'Standaard opnamepad';

  @override
  String get adminLiveTvRecordingPathHelp =>
      'Waar opnames worden opgeslagen. Als dit leeg is, wordt de map met programmagegevens van de server gebruikt.';

  @override
  String get adminLiveTvStartWhenPossible => 'Starten zodra mogelijk';

  @override
  String get adminLiveTvStopWhenPossible => 'Stoppen zodra mogelijk';

  @override
  String get adminLiveTvMinutesBefore => 'minuten eerder';

  @override
  String get adminLiveTvMinutesAfter => 'minuten later';

  @override
  String get adminLiveTvSectionGuide => 'Gidsgegevens';

  @override
  String get adminLiveTvSectionDefaultRecording =>
      'Standaard opname-instellingen';

  @override
  String get adminLiveTvSectionMetadata => 'Opnamemetadata';

  @override
  String adminUserLastActivity(String time) {
    return 'Laatste activiteit $time';
  }

  @override
  String get adminCurrentPassword => 'Huidig wachtwoord';

  @override
  String get adminChannelAccess => 'Zendertoegang';

  @override
  String get adminDeviceAccess => 'Apparaattoegang';

  @override
  String get adminDeleteFromAllLibraries => 'Alle bibliotheken';

  @override
  String get adminUserDisabledBanner =>
      'Deze gebruiker is uitgeschakeld. Schakel Uitgeschakeld uit onder Machtigingen om de gebruiker weer te laten inloggen.';

  @override
  String get adminNewPasswordEmpty => 'Nieuw wachtwoord mag niet leeg zijn';

  @override
  String get adminScheduleStartBeforeEnd =>
      'De begintijd moet vóór de eindtijd liggen';

  @override
  String get adminDashboardAlerts => 'Meldingen';

  @override
  String get adminSessionGoHome => 'Ga naar het homescherm';

  @override
  String get adminPlayMethodRemux => 'Remuxen';

  @override
  String get adminPlayMethodDirectStream => 'Direct streamen';

  @override
  String get adminPlayMethodDirectPlay => 'Direct afspelen';

  @override
  String get adminLogLevelTrace => 'Trace';

  @override
  String get adminLogLevelDebug => 'Debug';

  @override
  String get adminLogLevelInformation => 'Informatie';

  @override
  String get adminLogLevelWarning => 'Waarschuwing';

  @override
  String get adminLogLevelError => 'Fout';

  @override
  String get adminLogLevelCritical => 'Kritiek';

  @override
  String get adminLogLevelNone => 'Geen';

  @override
  String get adminActivityAllUsers => 'Alle gebruikers';

  @override
  String adminTaskLastRan(String time, String duration) {
    return 'Laatst uitgevoerd $time, duur: $duration.';
  }

  @override
  String get adminTaskResultFailed => 'Mislukt';

  @override
  String get adminTaskResultCancelled => 'Geannuleerd';

  @override
  String get adminTaskResultAborted => 'Afgebroken door afsluiten van server';

  @override
  String adminDurationSecondsShort(String seconds) {
    return '${seconds}s';
  }

  @override
  String get adminDeleteTaskTrigger => 'Taaktrigger verwijderen';

  @override
  String get adminDeleteTaskTriggerConfirm =>
      'Weet je zeker dat je deze taaktrigger wilt verwijderen?';

  @override
  String adminTaskTriggerEveryMinutes(String minutes) {
    return 'Om de $minutes minuten';
  }

  @override
  String adminTaskTriggerEveryHours(String hours) {
    return 'Om de $hours uur';
  }

  @override
  String adminTaskMinutesValue(String minutes) {
    return '$minutes minuten';
  }

  @override
  String adminTaskHoursValue(String hours) {
    return '$hours uur';
  }

  @override
  String get adminTimeLimitHours => 'Tijdslimiet (uur)';

  @override
  String get adminTranscodingDecodingFor =>
      'Hardwaredecodering inschakelen voor';

  @override
  String get adminTranscodingThreadCountHelp =>
      'Het maximale aantal threads dat een transcodering mag gebruiken. Minder threads verlagen het CPU-gebruik, maar kunnen te traag zijn voor vloeiend afspelen.';

  @override
  String get adminTranscodingThreadMax => 'Max';

  @override
  String get adminTranscodingFfmpegPath => 'FFmpeg-pad';

  @override
  String get adminTranscodingFfmpegPathHelp =>
      'De FFmpeg-versie die de server uitvoert. Dit wordt op de server ingesteld, niet hier.';

  @override
  String get adminTranscodingAudioSeek => 'Zoekstrategie voor audio';

  @override
  String get adminTranscodingAudioSeekHelp =>
      'Hoe de server omgaat met audio wanneer je vooruit- of terugspoelt in een HLS-stream.';

  @override
  String get adminTranscodingTrimCopiedAudio => 'Gekopieerde audio inkorten';

  @override
  String get adminTranscodingTranscodeAudio => 'Audio transcoderen';

  @override
  String get adminResumeMinAudiobookMinutes =>
      'Minimale afspeelduur om luisterboek te hervatten (minuten)';

  @override
  String get adminResumeMinAudiobookHelp =>
      'Luisterboeken die vóór dit punt worden gestopt, tellen als niet afgespeeld.';

  @override
  String get adminResumeAudiobookRemaining =>
      'Resterende minuten om luisterboek te hervatten';

  @override
  String get adminResumeAudiobookRemainingHelp =>
      'Luisterboeken die met minder dan dit aantal resterende minuten worden gestopt, tellen als afgespeeld.';

  @override
  String get adminBrandingSplashSection => 'Opstartscherm';

  @override
  String get adminBrandingSectionWebClient => 'Webclient';

  @override
  String get adminBrandingSplashSizeHint =>
      'Aangepaste afbeeldingen moeten een beeldverhouding van 16x9 en een minimale grootte van 1920x1080 hebben.';

  @override
  String get adminNetworkingSectionServerAddress =>
      'Instellingen voor serveradres';

  @override
  String get adminNetworkingSectionHttps => 'HTTPS-instellingen';

  @override
  String get adminNetworkingSectionRemoteAccess =>
      'Instellingen voor externe toegang';

  @override
  String get adminNetworkingSectionIpProtocols => 'IP-protocollen';

  @override
  String get adminNetworkingSectionDiscovery => 'Netwerkdetectie';

  @override
  String get adminNetworkingSectionFirewall =>
      'Firewall- en proxy-instellingen';

  @override
  String get adminNetworkingLocalHttpPort => 'Lokaal HTTP-poortnummer';

  @override
  String get adminNetworkingLocalHttpPortHelp =>
      'Het TCP-poortnummer voor de HTTP-server.';

  @override
  String get adminNetworkingEnableHttpsHelp =>
      'Luister op de HTTPS-poort. Er moet ook een geldig certificaat zijn ingesteld om dit te laten werken.';

  @override
  String get adminNetworkingLocalHttpsPort => 'Lokaal HTTPS-poortnummer';

  @override
  String get adminNetworkingLocalHttpsPortHelp =>
      'Het TCP-poortnummer voor de HTTPS-server.';

  @override
  String get adminNetworkingBaseUrlHelp =>
      'Voegt een submap toe aan de server-URL, bijvoorbeeld https://example.com/jellyfin.';

  @override
  String get adminNetworkingBindAddress => 'Koppelen aan lokaal netwerkadres';

  @override
  String get adminNetworkingBindAddressHelp =>
      'Overschrijft het lokale IP-adres van de HTTP-server. Laat dit leeg om aan alle adressen te koppelen. Voor een wijziging is een herstart nodig.';

  @override
  String get adminNetworkingLanNetworksHelp =>
      'IP-adressen of IP/netmasker-vermeldingen van netwerken die als lokaal gelden voor limieten voor bandbreedte en externe toegang. Laat dit leeg om alle RFC1918-adressen als lokaal te beschouwen.';

  @override
  String get adminNetworkingKnownProxiesHelp =>
      'IP-adressen of hostnamen van de proxy\'s vóór deze server. Nodig om X-Forwarded-For-headers uit te lezen. Voor een wijziging is een herstart nodig.';

  @override
  String get adminNetworkingCustomCertPath =>
      'Pad naar aangepast SSL-certificaat';

  @override
  String get adminNetworkingCertPathHelp =>
      'Pad naar een PKCS #12-bestand met een certificaat en privésleutel, voor TLS op een aangepast domein.';

  @override
  String get adminNetworkingCertPasswordHelp =>
      'Voer het wachtwoord in als je certificaat er een nodig heeft.';

  @override
  String get adminNetworkingAllowRemote =>
      'Externe verbindingen met deze server toestaan';

  @override
  String get adminNetworkingAllowRemoteHelp =>
      'Wanneer dit uitstaat, worden alle externe verbindingen geblokkeerd.';

  @override
  String get adminNetworkingRemoteIpFilterHelp =>
      'IP-adressen of IP/netmasker-vermeldingen van externe netwerken. Laat dit leeg om elk extern adres toe te staan.';

  @override
  String get adminNetworkingRemoteIpFilterMode =>
      'Filtermodus voor externe IP-adressen';

  @override
  String get adminNetworkingPublicHttpPortHelp =>
      'De openbare poort die is gekoppeld aan de lokale HTTP-poort.';

  @override
  String get adminNetworkingPublicHttpsPortHelp =>
      'De openbare poort die is gekoppeld aan de lokale HTTPS-poort.';

  @override
  String get adminNetworkingAutoDiscoveryLabel =>
      'Automatische detectie inschakelen';

  @override
  String get adminNetworkingAutoDiscoveryHelp =>
      'Laat apps deze server vinden op UDP-poort 7359.';

  @override
  String get adminNetworkingSamePublishedUri =>
      'Dezelfde gepubliceerde server-URI gebruiken voor interne en externe toegang';

  @override
  String get adminNetworkingPublishedUri => 'Gepubliceerde server-URI';

  @override
  String get adminNetworkingPublishedUriHelp =>
      'Overschrijft de URI die de server uitgeeft, op basis van de interface of het IP-adres van de client.';

  @override
  String get adminNetworkingInternalUri => 'Interne URI';

  @override
  String get adminNetworkingInternalUriHelp =>
      'Gepubliceerde server-URI voor interne toegang.';

  @override
  String get adminNetworkingExternalUri => 'Externe URI';

  @override
  String get adminNetworkingExternalUriHelp =>
      'Gepubliceerde server-URI voor externe toegang.';

  @override
  String get adminNetworkingOtherPublishedUris =>
      'Overige gepubliceerde URI\'s';

  @override
  String get adminNetworkingOtherPublishedUrisHelp =>
      'URI\'s voor één subnet of interface, geschreven als subnet=URI.';

  @override
  String get adminBackupsHelp =>
      'Maak en herstel momentopnames van je server. Deze kunnen de database, metadata, ondertiteling en trickplay-afbeeldingen bevatten.';

  @override
  String get adminBackupDisclaimer =>
      'Afhankelijk van de grootte van je bibliotheek kan de back-up even duren.';

  @override
  String get adminBackupTasksWarningTitle => 'Geplande taken worden uitgevoerd';

  @override
  String get adminBackupTasksWarning =>
      'Stop deze taken of wacht tot ze klaar zijn voordat je een back-up maakt.';

  @override
  String get adminBackupArchiveNotFound =>
      'De server kon dit back-uparchief niet vinden.';

  @override
  String get adminRestoreInProgress => 'Bezig met herstellen';

  @override
  String get adminRestoreWaitingForServer =>
      'Wachten tot de server weer online is.';

  @override
  String get adminRestoreSucceeded => 'Herstel voltooid';

  @override
  String get adminLogWatch => 'Kijken';

  @override
  String get adminLogStopWatching => 'Stoppen met kijken';

  @override
  String get adminPluginInstallConfirmTitle =>
      'Installatie van plug-in bevestigen';

  @override
  String get adminPluginInstallDisclaimer =>
      'Het installeren van een plug-in van derden brengt risico\'s met zich mee. Deze kan onstabiele of schadelijke code bevatten en op elk moment veranderen. Installeer alleen plug-ins van auteurs die je vertrouwt en zorg dat je weet wat ze kunnen doen, zoals externe diensten raadplegen, bibliotheekscans vertragen of achtergrondtaken toevoegen.';

  @override
  String get adminGroupOverview => 'Overzicht';

  @override
  String get adminGroupLibrary => 'Bibliotheek';

  @override
  String get adminGroupPlayback => 'Afspelen';

  @override
  String get adminGroupPeople => 'Mensen';

  @override
  String get adminGroupSystem => 'Systeem';

  @override
  String get adminAreasLabel => 'Beheeronderdelen';

  @override
  String get adminPagesLabel => 'Pagina\'s';

  @override
  String get adminPageDescDashboard =>
      'Serverstatus, sessies en recente activiteit';

  @override
  String get adminPageDescAnalytics =>
      'Bibliotheekgroottes, codecs en formaten';

  @override
  String get adminPageDescActivity => 'Alles wat er op de server is gebeurd';

  @override
  String get adminPageDescTasks => 'Scans, opschoonacties en hun triggers';

  @override
  String get adminPageDescLibraries => 'Mappen, scanners en metadatabronnen';

  @override
  String get adminPageDescDisplay =>
      'Hoe bibliotheken aan gebruikers worden getoond';

  @override
  String get adminPageDescMetadata => 'Standaardtaal, land en afbeeldingen';

  @override
  String get adminPageDescNfo => 'Kodi NFO-bestanden lezen en opslaan';

  @override
  String get adminPageDescLiveTv => 'Tuners, gidsgegevens en opnames';

  @override
  String get adminPageDescTranscoding =>
      'Hardwareversnelling, encoders, tonemapping';

  @override
  String get adminPageDescResume =>
      'Wanneer items tellen als gestart of afgespeeld';

  @override
  String get adminPageDescStreaming => 'Bitratelimiet voor externe toegang';

  @override
  String get adminPageDescTrickplay =>
      'Voorbeeldminiaturen tijdens het spoelen';

  @override
  String get adminPageDescUsers => 'Accounts, toegang en ouderlijk toezicht';

  @override
  String get adminPageDescDevices => 'Ingelogde apparaten en hun namen';

  @override
  String get adminPageDescApiKeys => 'Sleutels voor apps en scripts';

  @override
  String get adminPageDescSettings => 'Servernaam, taal, paden, prestaties';

  @override
  String get adminPageDescBranding =>
      'Inlogbericht, aangepaste CSS, opstartscherm';

  @override
  String get adminPageDescNetworking =>
      'Poorten, HTTPS, LAN en externe toegang';

  @override
  String get adminPageDescPlugins => 'Geïnstalleerde plug-ins en de catalogus';

  @override
  String get adminPageDescRepositories => 'Waar plug-ins vandaan komen';

  @override
  String get adminPageDescBackups => 'Serverback-ups maken en herstellen';

  @override
  String get adminPageDescLogs => 'Logbestanden van de server';

  @override
  String adminSearchSettingsHint(int count) {
    return 'Zoeken in $count instellingen';
  }

  @override
  String get adminSearchNoResults => 'Geen overeenkomende instellingen';

  @override
  String get adminSearchClear => 'Zoekopdracht wissen';

  @override
  String get adminUnsavedChanges => 'Niet-opgeslagen wijzigingen';

  @override
  String get adminDiscard => 'Verwerpen';

  @override
  String get adminLeaveTitle => 'Niet-opgeslagen wijzigingen verwerpen?';

  @override
  String get adminLeaveMessage =>
      'De wijzigingen op deze pagina zijn nog niet opgeslagen.';

  @override
  String get adminKeepEditing => 'Verder bewerken';

  @override
  String get adminDashboardLoadFailed => 'Kan dashboard niet laden';

  @override
  String get adminMediaOverview => 'Media-overzicht';

  @override
  String get adminMediaTotalsError =>
      'Kan de mediatotalen van de server niet laden.';

  @override
  String get adminMediaOverviewSubtitle =>
      'Lees snel hoeveel inhoud er op deze server staat.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'Beschikbare plug-in-updates: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'Plug-ins die opnieuw opstarten vereisen: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'Mislukte geplande taken: $count';
  }

  @override
  String get analyticsMediaDistribution => 'Mediadistributie';

  @override
  String get analyticsVideoCodecs => 'Videocodecs';

  @override
  String get analyticsAudioCodecs => 'Audiocodecs';

  @override
  String get analyticsContainers => 'Containers';

  @override
  String get analyticsTopGenres => 'Topgenres';

  @override
  String get analyticsReleaseYears => 'Release jaren';

  @override
  String get analyticsContentRatings => 'Inhoudsbeoordelingen';

  @override
  String get analyticsRuntimeBuckets => 'Runtime-buckets';

  @override
  String get analyticsFileFormats => 'Bestandsformaten';

  @override
  String get analyticsNoData => 'Geen gegevens beschikbaar.';

  @override
  String get adminServerInfo => 'Serverinfo';

  @override
  String get adminRestartPending => 'Opnieuw starten in behandeling';

  @override
  String get adminServerPaths => 'Serverpaden';

  @override
  String get adminServerActions => 'Serveracties';

  @override
  String get adminRestartServer => 'Start de server opnieuw';

  @override
  String get adminShutdownServer => 'Server afsluiten';

  @override
  String get adminLibraryScanStarted => 'Bibliotheekscan gestart';

  @override
  String errorGeneric(String error) {
    return 'Fout: $error';
  }

  @override
  String get adminServerRebootInProgress =>
      'Het opnieuw opstarten van de server wordt uitgevoerd';

  @override
  String get adminServerRebootMessage =>
      'Het opnieuw opstarten van de server wordt uitgevoerd. Start Moonfin opnieuw op';

  @override
  String get adminActiveSessions => 'Actieve sessies';

  @override
  String get adminSessionsLoadFailed => 'Kan sessies niet laden';

  @override
  String get adminNoActiveSessions => 'Geen actieve sessies';

  @override
  String get adminRecentActivity => 'Recente activiteit';

  @override
  String get adminNoRecentActivity => 'Geen recente activiteit';

  @override
  String adminCommandFailed(String error) {
    return 'Opdracht mislukt: $error';
  }

  @override
  String get adminSendMessage => 'Bericht verzenden';

  @override
  String get adminMessageTextHint => 'Berichttekst';

  @override
  String get adminSetVolume => 'Volume instellen';

  @override
  String get sessionPrev => 'Vorige';

  @override
  String get sessionRewind => 'Terugspoelen';

  @override
  String get sessionForward => 'Vooruit';

  @override
  String get sessionNext => 'Volgende';

  @override
  String get sessionVolumeDown => 'Vol-';

  @override
  String get sessionVolumeUp => 'Vol+';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'Nu aan het spelen';

  @override
  String get volume => 'Volume';

  @override
  String get actions => 'Acties';

  @override
  String get videoCodec => 'Videocodec';

  @override
  String get audioCodec => 'Audiocodec';

  @override
  String get hwAccel => 'HW-versnelling';

  @override
  String get completion => 'Voltooiing';

  @override
  String get adminClearDates => 'Duidelijke data';

  @override
  String get adminActivitySeverityAll => 'Alle ernstniveaus';

  @override
  String get adminActivityDateRange => 'Datumbereik';

  @override
  String adminActivityLoadFailed(String error) {
    return 'Kan activiteitenlogboek niet laden: $error';
  }

  @override
  String get adminNoActivityEntries => 'Geen activiteiteninvoer';

  @override
  String get adminEditDeviceName => 'Apparaatnaam bewerken';

  @override
  String get adminCustomName => 'Aangepaste naam';

  @override
  String get adminDeviceNameUpdated => 'Apparaatnaam bijgewerkt';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'Kan apparaat niet bijwerken: $error';
  }

  @override
  String get adminDeleteDevice => 'Apparaat verwijderen';

  @override
  String get adminDeviceDeleted => 'Apparaat verwijderd';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'Kan apparaat niet verwijderen: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'Apparaat \"$name\" verwijderen? De gebruiker moet zich op dit apparaat opnieuw aanmelden.';
  }

  @override
  String get adminDeleteAllDevices => 'Alle apparaten verwijderen';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return '$count apparaten verwijderen? Betrokken gebruikers moeten zich opnieuw aanmelden. Uw huidige apparaat wordt niet beïnvloed.';
  }

  @override
  String get adminDevicesDeletedAll => 'Apparaten verwijderd';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'Enkele apparaten verwijderd; $count konden niet worden verwijderd.';
  }

  @override
  String get adminDevicesLoadFailed => 'Kan apparaten niet laden';

  @override
  String get adminSearchDevices => 'Zoek apparaten';

  @override
  String get adminThisDevice => 'Dit apparaat';

  @override
  String get adminEditName => 'Naam bewerken';

  @override
  String get adminLibrariesLoadFailed => 'Kan bibliotheken niet laden';

  @override
  String get adminNoLibraries => 'Geen bibliotheken geconfigureerd';

  @override
  String get adminScanAllLibraries => 'Scan alle bibliotheken';

  @override
  String get adminAddLibrary => 'Bibliotheek toevoegen';

  @override
  String adminScanFailed(String error) {
    return 'Kan scan niet starten: $error';
  }

  @override
  String get adminRenameLibrary => 'Naam bibliotheek wijzigen';

  @override
  String get adminNewName => 'Nieuwe naam';

  @override
  String adminLibraryRenamed(String name) {
    return 'Bibliotheek hernoemd naar \"$name\"';
  }

  @override
  String adminRenameFailed(String error) {
    return 'Hernoemen mislukt: $error';
  }

  @override
  String get adminDeleteLibrary => 'Bibliotheek verwijderen';

  @override
  String adminLibraryDeleted(String name) {
    return 'Bibliotheek \"$name\" verwijderd';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'Kan bibliotheek niet verwijderen: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'Kan pad niet toevoegen: $error';
  }

  @override
  String get adminRemovePath => 'Pad verwijderen';

  @override
  String adminRemovePathConfirm(String path) {
    return '\"$path\" uit deze bibliotheek verwijderen?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'Kan pad niet verwijderen: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'Kan bibliotheek niet laden';

  @override
  String get adminNoMediaPaths => 'Geen mediapaden geconfigureerd';

  @override
  String get adminAddPath => 'Pad toevoegen';

  @override
  String get adminBrowseFilesystem => 'Blader door het serverbestandssysteem:';

  @override
  String get adminPreferredMetadataLanguage => 'Voorkeurstaal voor metadata';

  @override
  String get adminMetadataLanguageHint => 'bijv. nl, de, fr';

  @override
  String get adminMetadataCountryCode => 'Metagegevens landcode';

  @override
  String get adminMetadataCountryHint => 'bijv. VS, DE, FR';

  @override
  String get adminLibraryTabPaths => 'Paden';

  @override
  String get adminLibraryTabOptions => 'Opties';

  @override
  String get adminLibraryTabDownloaders => 'Downloaders';

  @override
  String get adminLibMetadataSavers => 'Metagegevensbewaarders';

  @override
  String get adminLibSubtitleDownloaders => 'Ondertiteldownloaders';

  @override
  String get adminLibLyricDownloaders => 'Songtekstdownloaders';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'Metagegevensdownloaders: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'Afbeeldingsophalers: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'Deze server biedt geen downloaders voor dit bibliotheektype.';

  @override
  String get adminLibrarySectionGeneral => 'Algemeen';

  @override
  String get adminLibrarySectionMetadata => 'Metagegevens';

  @override
  String get adminLibrarySectionEmbedded => 'Ingesloten informatie';

  @override
  String get adminLibrarySectionSubtitles => 'Ondertitels';

  @override
  String get adminLibrarySectionImages => 'Afbeeldingen';

  @override
  String get adminLibrarySectionSeries => 'Series';

  @override
  String get adminLibrarySectionMusic => 'Muziek';

  @override
  String get adminLibrarySectionMovies => 'Films';

  @override
  String get adminLibRealtimeMonitor => 'Realtimemonitoring inschakelen';

  @override
  String get adminLibRealtimeMonitorHint =>
      'Detecteer bestandswijzigingen en verwerk ze automatisch.';

  @override
  String get adminLibEnablePhotos => 'Foto\'s weergeven';

  @override
  String get adminLibSaveLocalMetadata => 'Afbeeldingen opslaan in mediamappen';

  @override
  String get adminLibRefreshInterval => 'Metagegevens automatisch vernieuwen';

  @override
  String get adminLibRefreshNever => 'Nooit';

  @override
  String get adminLibDefault => 'Standaard';

  @override
  String get adminLibDisplayTitle => 'Weergave';

  @override
  String get adminLibDisplaySection => 'Bibliotheekweergave';

  @override
  String get adminLibFolderView =>
      'Een mapweergave tonen voor gewone mediamappen';

  @override
  String get adminLibSpecialsInSeasons =>
      'Specials tonen binnen het seizoen waarin ze zijn uitgezonden';

  @override
  String get adminLibGroupMovies => 'Films groeperen in collecties';

  @override
  String get adminLibGroupShows => 'Series groeperen in collecties';

  @override
  String get adminLibExternalSuggestions =>
      'Externe inhoud tonen bij suggesties';

  @override
  String get adminLibDateAddedSection => 'Gedrag van datum toegevoegd';

  @override
  String get adminLibDateAddedLabel => 'Datum toegevoegd overnemen van';

  @override
  String get adminLibDateAddedImport =>
      'Datum waarop het in de bibliotheek is gescand';

  @override
  String get adminLibDateAddedFile => 'Datum waarop het bestand is aangemaakt';

  @override
  String get adminLibMetadataTitle => 'Metagegevens en afbeeldingen';

  @override
  String get adminLibMetadataLangSection => 'Voorkeurstaal voor metadata';

  @override
  String get adminLibChaptersSection => 'Hoofdstukken';

  @override
  String get adminLibDummyChapterDuration =>
      'Duur van tijdelijke hoofdstukken (seconden)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'Lengte van hoofdstukken die worden gegenereerd voor media zonder hoofdstukken. Stel in op 0 om uit te schakelen.';

  @override
  String get adminLibChapterImageResolution =>
      'Resolutie van hoofdstukafbeeldingen';

  @override
  String get adminLibNfoTitle => 'NFO-instellingen';

  @override
  String get adminLibNfoHelp =>
      'NFO-metagegevens zijn compatibel met Kodi en vergelijkbare clients. Instellingen gelden voor alle bibliotheken die NFO-metagegevens opslaan.';

  @override
  String get adminLibKodiUser =>
      'Gebruiker van wie kijkgegevens in NFO-bestanden worden opgeslagen';

  @override
  String get adminLibSaveImagePaths =>
      'Afbeeldingspaden opslaan in NFO-bestanden';

  @override
  String get adminLibPathSubstitution =>
      'Padvervanging inschakelen voor NFO-afbeeldingspaden';

  @override
  String get adminLibExtraThumbs =>
      'extrafanart-afbeeldingen kopiëren naar een extrathumbs-map';

  @override
  String get adminLibNone => 'Geen';

  @override
  String adminLibRefreshDays(int days) {
    return '$days dagen';
  }

  @override
  String get adminLibEmbeddedTitles => 'Ingesloten titels gebruiken';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'Ingesloten titels gebruiken voor extra\'s';

  @override
  String get adminLibEmbeddedEpisodeInfos =>
      'Ingesloten afleveringsinformatie gebruiken';

  @override
  String get adminLibAllowEmbeddedSubtitles =>
      'Ingesloten ondertitels toestaan';

  @override
  String get adminLibEmbeddedAllowAll => 'Alles toestaan';

  @override
  String get adminLibEmbeddedAllowText => 'Alleen tekst';

  @override
  String get adminLibEmbeddedAllowImage => 'Alleen afbeeldingen';

  @override
  String get adminLibEmbeddedAllowNone => 'Geen';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'Download overslaan als er ingesloten ondertitels aanwezig zijn';

  @override
  String get adminLibSkipIfAudioMatches =>
      'Download overslaan als de audiotrack overeenkomt met de downloadtaal';

  @override
  String get adminLibRequirePerfectMatch =>
      'Een perfecte ondertitelovereenkomst vereisen';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'Ondertitels opslaan in mediamappen';

  @override
  String get adminLibChapterImageExtraction =>
      'Hoofdstukafbeeldingen extraheren';

  @override
  String get adminLibChapterImagesDuringScan =>
      'Hoofdstukafbeeldingen extraheren tijdens de bibliotheekscan';

  @override
  String get adminLibTrickplayExtraction =>
      'Extractie van trickplay-afbeeldingen inschakelen';

  @override
  String get adminLibTrickplayDuringScan =>
      'Trickplay-afbeeldingen extraheren tijdens de bibliotheekscan';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'Trickplay-afbeeldingen opslaan in mediamappen';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'Series die over meerdere mappen zijn verspreid automatisch samenvoegen';

  @override
  String get adminLibSeasonZeroName => 'Weergavenaam voor seizoen nul';

  @override
  String get adminLibLufsScan => 'LUFS-scan inschakelen voor audionormalisatie';

  @override
  String get adminLibPreferNonstandardArtist =>
      'Voorkeur voor niet-standaard artiesten-tag';

  @override
  String get adminLibAutoAddToCollection =>
      'Films automatisch aan collecties toevoegen';

  @override
  String get adminLibraryNameRequired => 'Bibliotheeknaam is vereist';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'Kan bibliotheek niet aanmaken: $error';
  }

  @override
  String get adminLibraryName => 'Bibliotheeknaam';

  @override
  String get adminSelectedPaths => 'Geselecteerde paden:';

  @override
  String get adminCreateLibrary => 'Bibliotheek maken';

  @override
  String get paths => 'Paden:';

  @override
  String get adminDisableUser => 'Gebruiker uitschakelen';

  @override
  String get adminEnableUser => 'Gebruiker inschakelen';

  @override
  String adminDisableUserConfirm(String name) {
    return '$name uitschakelen? Deze gebruiker kan zich dan niet meer aanmelden.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return '$name inschakelen? Deze gebruiker kan zich dan weer aanmelden.';
  }

  @override
  String adminUserDisabled(String name) {
    return 'Gebruiker \"$name\" uitgeschakeld';
  }

  @override
  String adminUserEnabled(String name) {
    return 'Gebruiker \"$name\" ingeschakeld';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'Kan gebruikersbeleid niet bijwerken: $error';
  }

  @override
  String get adminUsersLoadFailed => 'Kan gebruikers niet laden';

  @override
  String get adminSearchUsers => 'Zoek gebruikers';

  @override
  String get adminEditUser => 'Gebruiker bewerken';

  @override
  String get adminAddUser => 'Gebruiker toevoegen';

  @override
  String adminUserCreateFailed(String error) {
    return 'Kan gebruiker niet aanmaken: $error';
  }

  @override
  String get adminCreateUser => 'Gebruiker aanmaken';

  @override
  String get adminPasswordOptional => 'Wachtwoord (optioneel)';

  @override
  String get adminUsernameRequired => 'Gebruikersnaam mag niet leeg zijn';

  @override
  String adminSaveFailed(String error) {
    return 'Opslaan mislukt: $error';
  }

  @override
  String get adminPasswordsMismatch => 'Wachtwoorden komen niet overeen';

  @override
  String adminFailed(String error) {
    return 'Mislukt: $error';
  }

  @override
  String get adminUserLoadFailed => 'Kan gebruiker niet laden';

  @override
  String get adminDeleteUser => 'Gebruiker verwijderen';

  @override
  String get admin => 'Beheerder';

  @override
  String get adminFullAccessWarning =>
      'Beheerders hebben volledige toegang tot de server. Wees voorzichtig.';

  @override
  String get administrator => 'Beheerder';

  @override
  String get adminHiddenUser => 'Verborgen gebruiker';

  @override
  String get adminAllowMediaPlayback => 'Media afspelen toestaan';

  @override
  String get adminAllowAudioTranscoding => 'Sta audiotranscodering toe';

  @override
  String get adminAllowVideoTranscoding => 'Sta videotranscodering toe';

  @override
  String get adminAllowRemuxing => 'Remuxing toestaan';

  @override
  String get adminForceRemoteTranscoding =>
      'Transcodering van externe bronnen forceren';

  @override
  String get adminAllowContentDownloading =>
      'Sta het downloaden van inhoud toe';

  @override
  String get adminAllowPublicSharing => 'Openbaar delen toestaan';

  @override
  String get adminAllowRemoteControl =>
      'Sta afstandsbediening van andere gebruikers toe';

  @override
  String get adminAllowSharedDeviceControl => 'Sta gedeeld apparaatbeheer toe';

  @override
  String get adminAllowRemoteAccess => 'Sta externe toegang toe';

  @override
  String get adminLeaveEmptyNoLimit => 'Laat leeg voor geen limiet';

  @override
  String get adminMaxActiveSessions => 'Max. actieve sessies';

  @override
  String get adminAllowLiveTvAccess => 'Sta live tv-toegang toe';

  @override
  String get adminAllowLiveTvManagement => 'Live TV-beheer toestaan';

  @override
  String get adminAllowCollectionManagement => 'Laat collectiebeheer toe';

  @override
  String get adminAllowSubtitleManagement => 'Ondertitelbeheer toestaan';

  @override
  String get adminAllowLyricManagement => 'Songtekstbeheer toestaan';

  @override
  String get adminEnableAllLibraryAccess =>
      'Schakel toegang tot alle bibliotheken in';

  @override
  String get adminChangePassword => 'Wachtwoord wijzigen';

  @override
  String get adminNewPassword => 'Nieuw wachtwoord';

  @override
  String get adminConfirmPassword => 'Bevestig wachtwoord';

  @override
  String get adminSetPassword => 'Wachtwoord instellen';

  @override
  String get adminResetPassword => 'Wachtwoord opnieuw instellen';

  @override
  String get adminPasswordReset => 'Wachtwoord opnieuw instellen';

  @override
  String get adminPasswordUpdated => 'Wachtwoord bijgewerkt';

  @override
  String get adminUserSettings => 'Gebruikersinstellingen';

  @override
  String get adminLibraryAccess => 'Toegang tot bibliotheek';

  @override
  String get adminEnableAllDevices => 'Schakel toegang tot alle apparaten in';

  @override
  String get adminEnableAllChannels => 'Schakel toegang tot alle kanalen in';

  @override
  String get adminParentalControl => 'Ouderlijk toezicht';

  @override
  String get adminMaxParentalRating =>
      'Maximaal toegestane leeftijdsclassificatie';

  @override
  String get adminMaxParentalRatingHint =>
      'Inhoud met een hogere classificatie wordt voor deze gebruiker verborgen.';

  @override
  String get adminParentalRatingNone => 'Geen';

  @override
  String get adminBlockUnratedItems =>
      'Items zonder of met onbekende classificatie blokkeren';

  @override
  String get adminUnratedBook => 'Boeken';

  @override
  String get adminUnratedChannelContent => 'Kanalen';

  @override
  String get adminUnratedLiveTvChannel => 'Live TV';

  @override
  String get adminUnratedMovie => 'Films';

  @override
  String get adminUnratedMusic => 'Muziek';

  @override
  String get adminUnratedTrailer => 'Trailers';

  @override
  String get adminUnratedSeries => 'Series';

  @override
  String get adminAccessSchedules => 'Toegangsschema\'s';

  @override
  String get adminAccessSchedulesHint =>
      'Sta alleen toegang toe tijdens de onderstaande geplande tijden. Als er geen schema is ingesteld, is toegang de hele dag toegestaan.';

  @override
  String get adminAddSchedule => 'Schema toevoegen';

  @override
  String get adminScheduleDay => 'Dag';

  @override
  String get adminScheduleStart => 'Begin';

  @override
  String get adminScheduleEnd => 'Einde';

  @override
  String get adminDayEveryday => 'Elke dag';

  @override
  String get adminDayWeekday => 'Doordeweeks';

  @override
  String get adminDayWeekend => 'Weekend';

  @override
  String get adminDaySunday => 'Zondag';

  @override
  String get adminDayMonday => 'Maandag';

  @override
  String get adminDayTuesday => 'Dinsdag';

  @override
  String get adminDayWednesday => 'Woensdag';

  @override
  String get adminDayThursday => 'Donderdag';

  @override
  String get adminDayFriday => 'Vrijdag';

  @override
  String get adminDaySaturday => 'Zaterdag';

  @override
  String get adminAllowedTags => 'Toegestane tags';

  @override
  String get adminAllowedTagsHint =>
      'Alleen inhoud met deze tags wordt getoond. Laat leeg om alles toe te staan.';

  @override
  String get adminBlockedTags => 'Geblokkeerde tags';

  @override
  String get adminBlockedTagsHint =>
      'Inhoud met deze tags wordt voor deze gebruiker verborgen.';

  @override
  String get adminAddTag => 'Tag toevoegen';

  @override
  String get adminAuthProvider => 'Authenticatieprovider';

  @override
  String get adminPasswordResetProvider => 'Provider voor wachtwoordherstel';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'Maximumaantal mislukte aanmeldpogingen vóór blokkering';

  @override
  String get adminLoginAttemptsHint =>
      'Stel in op 0 voor de standaardwaarde, of op -1 om blokkering uit te schakelen.';

  @override
  String get adminSyncPlayAccess => 'SyncPlay-toegang';

  @override
  String get adminSyncPlayCreateAndJoin =>
      'Groepen aanmaken en eraan deelnemen toestaan';

  @override
  String get adminSyncPlayJoin => 'Deelnemen aan groepen toestaan';

  @override
  String get adminSyncPlayNone => 'Geen toegang';

  @override
  String get adminContentDeletionFolders => 'Inhoud verwijderen toestaan uit';

  @override
  String get adminResetPasswordWarning =>
      'Hiermee wordt het wachtwoord verwijderd. De gebruiker kan inloggen zonder wachtwoord.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'Server gaf HTTP $status terug';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'Weet u zeker dat u $name wilt verwijderen?';
  }

  @override
  String adminUserDeleted(String name) {
    return 'Gebruiker \"$name\" verwijderd';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'Kan gebruiker niet verwijderen: $error';
  }

  @override
  String get adminCreateApiKey => 'Maak een API-sleutel';

  @override
  String get adminAppName => 'App-naam';

  @override
  String get adminApiKeyCreated => 'API-sleutel gemaakt';

  @override
  String get adminApiKeyCreatedNoToken =>
      'Sleutel succesvol aangemaakt. De server heeft het token niet geretourneerd. Controleer de API-sleutels van de server.';

  @override
  String get adminKeyCopied => 'Sleutel gekopieerd naar klembord';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'Kan sleutel niet aanmaken: $error';
  }

  @override
  String get adminKeyTokenMissing => 'Sleuteltoken ontbreekt in serverreactie';

  @override
  String get adminRevokeApiKey => 'API-sleutel intrekken';

  @override
  String adminRevokeKeyConfirm(String name) {
    return 'Sleutel voor $name intrekken?';
  }

  @override
  String get adminApiKeyRevoked => 'API-sleutel ingetrokken';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'Kan sleutel niet intrekken: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'Kan API-sleutels niet laden';

  @override
  String get adminApiKeysTitle => 'API-sleutels';

  @override
  String get adminCreateKey => 'Sleutel maken';

  @override
  String get adminNoApiKeys => 'Geen API-sleutels gevonden';

  @override
  String get adminUnknownApp => 'Onbekende app';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'Token: $token\\nAangemaakt: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'Back-up maken';

  @override
  String get adminBackupDatabase => 'Database';

  @override
  String get adminBackupDatabaseAlways => 'Altijd opgenomen';

  @override
  String get adminBackupMetadata => 'Metagegevens';

  @override
  String get adminBackupSubtitles => 'Ondertitels';

  @override
  String get adminBackupTrickplay => 'Trickplay-afbeeldingen';

  @override
  String get adminCreatingBackup => 'Back-up maken...';

  @override
  String get adminBackupCreated => 'Back-up is succesvol gemaakt';

  @override
  String adminBackupCreateFailed(String error) {
    return 'Kan back-up niet maken: $error';
  }

  @override
  String get adminBackupPathMissing => 'Back-uppad ontbreekt in serverreactie';

  @override
  String adminBackupManifest(String name) {
    return 'Manifest: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'Kan manifest niet laden: $error';
  }

  @override
  String get adminConfirmRestore => 'Bevestig Herstellen';

  @override
  String get adminRestoringBackup => 'Back-up herstellen...';

  @override
  String adminRestoreFailed(String error) {
    return 'Kan back-up niet herstellen: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'Kan back-ups niet laden';

  @override
  String get adminCreateBackup => 'Maak een back-up';

  @override
  String get adminNoBackups => 'Geen back-ups gevonden';

  @override
  String get adminViewDetails => 'Details bekijken';

  @override
  String get restore => 'Herstellen';

  @override
  String get adminLogsLoadFailed => 'Kan serverlogboeken niet laden';

  @override
  String get adminNoLogFiles => 'Geen logbestanden gevonden';

  @override
  String get adminLogCopied => 'Logboek gekopieerd naar klembord';

  @override
  String get adminSaveLogFile => 'Logbestand opslaan';

  @override
  String adminSavedTo(String path) {
    return 'Opgeslagen in $path';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'Kan bestand niet opslaan: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return 'Kan $fileName niet laden';
  }

  @override
  String get adminSearchInLog => 'Zoek in logboek';

  @override
  String get adminNoMatchingLines => 'Geen bijpassende lijnen';

  @override
  String adminTasksLoadFailed(String error) {
    return 'Kan taken niet laden: $error';
  }

  @override
  String get adminNoScheduledTasks => 'Geen geplande taken gevonden';

  @override
  String get adminNoTasksMatchFilter =>
      'Er zijn geen taken die overeenkomen met het huidige filter';

  @override
  String adminTaskStartFailed(String error) {
    return 'Kan taak niet starten: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'Kan taak niet stoppen: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'Kan taak niet laden: $error';
  }

  @override
  String get adminRunNow => 'Ren nu';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'Kan trigger niet verwijderen: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'Kan trigger niet toevoegen: $error';
  }

  @override
  String get adminLastExecution => 'Laatste executie';

  @override
  String get adminTriggers => 'Triggers';

  @override
  String get adminAddTrigger => 'Trigger toevoegen';

  @override
  String get adminNoTriggers => 'Geen triggers geconfigureerd';

  @override
  String get adminTriggerType => 'Triggertype';

  @override
  String get adminNoLimit => 'Geen limiet';

  @override
  String adminHours(String hours) {
    return '$hours uur';
  }

  @override
  String get adminDayOfWeek => 'Dag van de week';

  @override
  String get adminSearchPlugins => 'Plug-ins zoeken...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'Kan plug-in niet in-/uitschakelen: $error';
  }

  @override
  String get adminUninstallPlugin => 'Plug-in verwijderen';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'Weet u zeker dat u \"$name\" wilt verwijderen?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'Kan plug-in niet verwijderen: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'Kan pakket niet installeren: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'Kan update niet installeren: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'Kan plug-ins niet laden: $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'Er zijn geen plug-ins die overeenkomen met uw zoekopdracht';

  @override
  String get adminNoPluginsInstalled => 'Geen plug-ins geïnstalleerd';

  @override
  String adminInstallUpdate(String version) {
    return 'Update installeren (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'Kan catalogus niet laden: $error';
  }

  @override
  String get adminNoPackagesMatchSearch =>
      'Er zijn geen pakketten die overeenkomen met uw zoekopdracht';

  @override
  String get adminNoPackagesAvailable => 'Geen pakketten beschikbaar';

  @override
  String get adminExperimentalIntegration => 'Experimentele integratie';

  @override
  String get adminExperimentalWarning =>
      'De integratie van plug-ininstellingen is nog experimenteel. Sommige instellingenpagina\'s worden mogelijk niet correct weergegeven.';

  @override
  String get continueAction => 'Doorgaan';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return '\"$name\" wordt verwijderd nadat de server opnieuw is opgestart';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'Verwijderen mislukt: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return '\"$name\" bijwerken naar v$version...';
  }

  @override
  String adminPluginLoadFailed(String error) {
    return 'Kan plug-in niet laden: $error';
  }

  @override
  String get adminPluginNotFound => 'Plug-in niet gevonden';

  @override
  String adminPluginVersion(String version) {
    return 'Versie $version';
  }

  @override
  String get adminEnablePlugin => 'Plug-in inschakelen';

  @override
  String get adminPluginSettingsPage => 'Pagina met plug-ininstellingen';

  @override
  String get adminRevisionHistory => 'Revisiegeschiedenis';

  @override
  String get adminNoChangelog => 'Geen changelog beschikbaar.';

  @override
  String get adminRemoveRepository => 'Verwijder de opslagplaats';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'Weet u zeker dat u \"$name\" wilt verwijderen?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'Kan repository\'s niet opslaan: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'Kan repository\'s niet laden: $error';
  }

  @override
  String get adminRepositoryNameHint => 'bijv. Jellyfin-stal';

  @override
  String get adminRepositoryUrl => 'Repository-URL';

  @override
  String get adminAddEntry => 'Vermelding toevoegen';

  @override
  String get adminInvalidUrl => 'Ongeldige URL';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'Kan plug-in-instellingen niet laden: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return 'Kan $uri niet openen';
  }

  @override
  String get adminOpenInBrowser => 'Openen in browser';

  @override
  String get adminOpenExternally => 'Extern openen';

  @override
  String get adminGeneralSettings => 'Algemene instellingen';

  @override
  String get adminServerName => 'Servernaam';

  @override
  String get adminPreferredMetadataCountry => 'Voorkeur land voor metadata';

  @override
  String get adminCachePath => 'Cache-pad';

  @override
  String get adminMetadataPath => 'Metagegevenspad';

  @override
  String get adminLibraryScanConcurrency =>
      'Gelijktijdigheid van bibliotheekscans';

  @override
  String get adminParallelImageEncodingLimit =>
      'Coderingslimiet voor parallelle afbeeldingen';

  @override
  String get adminSlowResponseThreshold => 'Drempel voor langzame respons (ms)';

  @override
  String get adminBrandingLoadFailed => 'Kan brandinginstellingen niet laden';

  @override
  String get adminLoginDisclaimer => 'Disclaimer voor inloggen';

  @override
  String get adminLoginDisclaimerHint =>
      'HTML weergegeven onder het inlogformulier';

  @override
  String get adminCustomCss => 'Aangepaste CSS';

  @override
  String get adminCustomCssHint =>
      'Aangepaste CSS toegepast op de webinterface';

  @override
  String get adminEnableSplashScreen => 'Schakel het splash-scherm in';

  @override
  String get adminStreamingLoadFailed => 'Kan streaminginstellingen niet laden';

  @override
  String get adminStreamingDescription =>
      'Stel globale streaming-bitratelimieten in voor externe verbindingen.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'Bitsnelheidlimiet voor externe client (Mbps)';

  @override
  String get adminLeaveEmptyForUnlimited => 'Laat leeg of 0 voor onbeperkt';

  @override
  String get adminPlaybackLoadFailed => 'Kan afspeelinstellingen niet laden';

  @override
  String get adminHardwareAcceleration => 'Hardwareversnelling';

  @override
  String get adminVaapiDevice => 'VA-API-apparaat';

  @override
  String get adminEnableHardwareEncoding => 'Schakel hardwarecodering in';

  @override
  String get adminEnableHardwareDecoding =>
      'Schakel hardwaredecodering in voor:';

  @override
  String get adminEncodingThreads => 'Coderen van threads';

  @override
  String get adminAutomatic => '0 = automatisch';

  @override
  String get adminTranscodingTempPath => 'Temp-pad transcoderen';

  @override
  String get adminEnableFallbackFont => 'Schakel het fallback-lettertype in';

  @override
  String get adminFallbackFontPath => 'Terugvallettertypepad';

  @override
  String get adminAllowSegmentDeletion => 'Sta segmentverwijdering toe';

  @override
  String get adminSegmentKeepSeconds => 'Segment behouden (seconden)';

  @override
  String get adminThrottleBuffering => 'Gaspedaalbuffering';

  @override
  String get adminTrickplayLoadFailed =>
      'Kan trickplay-instellingen niet laden';

  @override
  String get adminEnableHardwareAcceleration =>
      'Schakel hardwareversnelling in';

  @override
  String get adminEnableKeyFrameExtraction =>
      'Schakel extractie van alleen sleutelframes in';

  @override
  String get adminKeyFrameSubtitle => 'Sneller maar lagere nauwkeurigheid';

  @override
  String get adminScanBehavior => 'Scangedrag';

  @override
  String get adminProcessPriority => 'Procesprioriteit';

  @override
  String get adminImageSettings => 'Beeldinstellingen';

  @override
  String get adminIntervalMs => 'Interval (ms)';

  @override
  String get adminCaptureFrameSubtitle =>
      'Hoe vaak frames moeten worden vastgelegd';

  @override
  String get adminWidthResolutions => 'Breedte resoluties';

  @override
  String get adminTileWidth => 'Tegel breedte';

  @override
  String get adminTileHeight => 'Tegel hoogte';

  @override
  String get adminQualitySubtitle =>
      'Lagere waarden = betere kwaliteit, grotere bestanden';

  @override
  String get adminProcessThreads => 'Procesdraden';

  @override
  String get adminResumeLoadFailed =>
      'Kan de hervattingsinstellingen niet laden';

  @override
  String get adminResumeDescription =>
      'Configureer wanneer inhoud moet worden gemarkeerd als gedeeltelijk afgespeeld of volledig afgespeeld.';

  @override
  String get adminMinResumePercentage => 'Minimaal hervattingspercentage';

  @override
  String get adminMinResumeSubtitle =>
      'Content moet voorbij dit percentage worden afgespeeld om voortgang te besparen';

  @override
  String get adminMaxResumePercentage => 'Maximaal hervattingspercentage';

  @override
  String get adminMaxResumeSubtitle =>
      'Na dit percentage wordt de inhoud als volledig afgespeeld beschouwd';

  @override
  String get adminMinResumeDuration => 'Minimale hervattingsduur (seconden)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'Items korter dan dit kunnen niet worden hervat';

  @override
  String get adminMinAudiobookResume => 'Minimaal audioboek-cv-percentage';

  @override
  String get adminMaxAudiobookResume =>
      'Maximaal cv-percentage voor audioboeken';

  @override
  String get adminNetworkingLoadFailed => 'Kan netwerkinstellingen niet laden';

  @override
  String get adminNetworkingWarning =>
      'Wijzigingen in de netwerkinstellingen vereisen mogelijk een herstart van de server.';

  @override
  String get adminEnableRemoteAccess => 'Schakel externe toegang in';

  @override
  String get ports => 'Poorten';

  @override
  String get adminHttpPort => 'HTTP-poort';

  @override
  String get adminHttpsPort => 'HTTPS-poort';

  @override
  String get adminPublicHttpsPort => 'Openbare HTTPS-poort';

  @override
  String get adminBaseUrl => 'Basis-URL';

  @override
  String get adminBaseUrlHint => 'bijv. /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'Schakel HTTPS in';

  @override
  String get adminLocalNetwork => 'Lokaal netwerk';

  @override
  String get adminLocalNetworkAddresses => 'Lokale netwerkadressen';

  @override
  String get adminKnownProxies => 'Bekende proxy\'s';

  @override
  String get adminRemoteIpFilter => 'Extern IP-filter';

  @override
  String get adminRemoteIpFilterEntries => 'IP-filter op afstand';

  @override
  String get adminCertificatePath => 'Certificaatpad';

  @override
  String get whitelist => 'Witte lijst';

  @override
  String get blacklist => 'Zwarte lijst';

  @override
  String get notSet => 'Niet ingesteld';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'Kan metagegevens niet laden: $error';
  }

  @override
  String get adminRefreshMetadata => 'Metagegevens vernieuwen';

  @override
  String get recursive => 'Recursief';

  @override
  String get adminReplaceAllMetadata => 'Vervang alle metagegevens';

  @override
  String get adminMetadataRefreshRequested =>
      'Vernieuwing van metagegevens aangevraagd';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'Kan metagegevens niet vernieuwen: $error';
  }

  @override
  String get adminNoRemoteMatches => 'Geen externe overeenkomsten gevonden';

  @override
  String get adminRemoteResults => 'Resultaten op afstand';

  @override
  String get adminRemoteMetadataApplied => 'Metagegevens op afstand toegepast';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'Extern zoeken mislukt: $error';
  }

  @override
  String get adminUpdateContentType => 'Inhoudstype bijwerken';

  @override
  String get adminContentType => 'Inhoudstype';

  @override
  String get adminContentTypeUpdated => 'Inhoudstype bijgewerkt';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'Kan inhoudstype niet bijwerken: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'Kan de metadata-editor niet laden';

  @override
  String get adminNoPeopleEntries => 'Geen personeninvoer';

  @override
  String get adminNoExternalIds => 'Geen externe ID\'s beschikbaar';

  @override
  String adminImageUpdated(String imageType) {
    return 'Afbeelding $imageType bijgewerkt';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'Kan afbeelding niet downloaden: $error';
  }

  @override
  String get adminUnsupportedImageFormat =>
      'Niet-ondersteund afbeeldingsformaat';

  @override
  String get adminImageReadFailed =>
      'Kan de geselecteerde afbeelding niet lezen';

  @override
  String adminImageUploaded(String imageType) {
    return 'Afbeelding $imageType geüpload';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'Kan afbeelding niet uploaden: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return 'Afbeelding $imageType verwijderen';
  }

  @override
  String adminImageDeleted(String imageType) {
    return 'Afbeelding $imageType verwijderd';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'Kan afbeelding niet verwijderen: $error';
  }

  @override
  String get adminAllProviders => 'Alle aanbieders';

  @override
  String get adminNoRemoteImages => 'Geen externe afbeeldingen gevonden';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'Zoeken naar tuners mislukt: $error';
  }

  @override
  String get adminTunerTypeM3u => 'M3U-tuner';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'Bestand of URL';

  @override
  String get adminTunerIpAddress => 'IP-adres van tuner';

  @override
  String get adminTunerFriendlyName => 'Weergavenaam';

  @override
  String get adminTunerUserAgent => 'User agent';

  @override
  String get adminTunerCount => 'Limiet voor gelijktijdige verbindingen';

  @override
  String get adminTunerCountHelp =>
      'Het maximale aantal streams dat de tuner tegelijk toestaat. Stel in op 0 voor onbeperkt.';

  @override
  String get adminTunerFallbackBitrate =>
      'Maximale streaming-bitsnelheid als terugval';

  @override
  String get adminTunerImportFavoritesOnly =>
      'Alleen favoriete kanalen importeren';

  @override
  String get adminTunerAllowHwTranscoding => 'Hardwaretranscodering toestaan';

  @override
  String get adminTunerAllowFmp4 => 'fMP4-transcodeercontainer toestaan';

  @override
  String get adminTunerAllowStreamSharing => 'Streams delen toestaan';

  @override
  String get adminTunerEnableStreamLooping =>
      'Herhalen van streams inschakelen';

  @override
  String get adminTunerIgnoreDts => 'DTS negeren';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'Invoer lezen op de oorspronkelijke framerate';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'Bestand of URL';

  @override
  String get adminXmltvMoviePrefix => 'Filmvoorvoegsel';

  @override
  String get adminXmltvMovieCategories => 'Filmcategorieën';

  @override
  String get adminXmltvCategoriesHelp =>
      'Scheid meerdere categorieën met een verticale streep.';

  @override
  String get adminXmltvKidsCategories => 'Kindercategorieën';

  @override
  String get adminXmltvNewsCategories => 'Nieuwscategorieën';

  @override
  String get adminXmltvSportsCategories => 'Sportcategorieën';

  @override
  String get adminSdUsername => 'Gebruikersnaam';

  @override
  String get adminSdPassword => 'Wachtwoord';

  @override
  String get adminSdCountry => 'Land';

  @override
  String get adminSdCountrySelect => 'Selecteer een land';

  @override
  String get adminSdPostalCode => 'Postcode';

  @override
  String get adminEnableAllTuners => 'Alle tuners inschakelen';

  @override
  String adminTunerRemoveFailed(String error) {
    return 'Kan tuner niet verwijderen: $error';
  }

  @override
  String adminProviderRemoveFailed(String error) {
    return 'Kan provider niet verwijderen: $error';
  }

  @override
  String get adminSeriesRecordingPath => 'Serie-opnamepad';

  @override
  String get adminMovieRecordingPath => 'Opnamepad voor films';

  @override
  String get adminGuideDaysAuto => 'Automatisch';

  @override
  String get adminRecordingPostProcessor => 'Pad naar nabewerkingsprogramma';

  @override
  String get adminRecordingPostProcessorArgs => 'Argumenten voor nabewerking';

  @override
  String get adminSaveRecordingNfo => 'NFO-metagegevens van opname opslaan';

  @override
  String get adminSaveRecordingImages => 'Opnameafbeeldingen opslaan';

  @override
  String get adminLiveTvSectionPaths => 'Opnamepaden';

  @override
  String get adminLiveTvSectionPostProcessing => 'Nabewerking';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'Kan instellingen niet opslaan: $error';
  }

  @override
  String get adminLiveTvLoadFailed => 'Kan Live TV-beheer niet laden';

  @override
  String get adminTunerDevices => 'Tuner-apparaten';

  @override
  String get adminNoTunerHosts => 'Geen tuner-hosts geconfigureerd';

  @override
  String get adminGuideProviders => 'Gids aanbieders';

  @override
  String get adminGuideRefreshStarted => 'Vernieuwen van gidsgegevens gestart';

  @override
  String get adminGuideRefreshUnavailable =>
      'De taak voor het vernieuwen van de gids is niet beschikbaar op deze server.';

  @override
  String get adminNoListingProviders =>
      'Er zijn geen vermeldingsproviders geconfigureerd';

  @override
  String get adminSettingsSaved => 'Instellingen opgeslagen';

  @override
  String get adminBackupsNotAvailable =>
      'Back-ups zijn niet beschikbaar op deze serverbuild.';

  @override
  String get adminRestoreWarning1 =>
      'Bij het herstellen worden ALLE huidige servergegevens vervangen door de back-upgegevens.';

  @override
  String get adminRestoreWarning2 =>
      'Huidige serverinstellingen, gebruikers en bibliotheekgegevens worden overschreven.';

  @override
  String get adminRestoreWarning3 =>
      'De server zal na herstel opnieuw opstarten.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'Back-up $name nu herstellen?';
  }

  @override
  String get adminBackupsTitle => 'Back-ups';

  @override
  String get adminUnknownDate => 'Onbekende datum';

  @override
  String get adminUnnamedBackup => 'Naamloze back-up';

  @override
  String get adminApply => 'Toepassen';

  @override
  String get adminLogsTitle => 'Serverlogboeken';

  @override
  String get adminLogsNewestFirst => 'Nieuwste eerst';

  @override
  String get adminLogsOldestFirst => 'Oudste eerst';

  @override
  String get adminLogsJustNow => 'Zojuist';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return '${minutes}m geleden';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return '${hours}h geleden';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return '${days}d geleden';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return 'Kan $fileName niet laden';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count overeenkomsten';
  }

  @override
  String get adminLogViewerNoMatches => 'Geen bijpassende lijnen';

  @override
  String get adminMetadataEditorTitle => 'Metagegevenseditor';

  @override
  String get adminMetadataIdentify => 'Identificeren';

  @override
  String get adminMetadataType => 'Type';

  @override
  String get adminMetadataDetails => 'Details';

  @override
  String get adminMetadataExternalIds => 'Externe ID\'s';

  @override
  String get adminMetadataImages => 'Afbeeldingen';

  @override
  String get adminMetadataFieldTitle => 'Titel';

  @override
  String get adminMetadataFieldSortTitle => 'Titel sorteren';

  @override
  String get adminMetadataFieldOriginalTitle => 'Originele titel';

  @override
  String get adminMetadataFieldPremiereDate => 'Premièredatum (JJJJ-MM-DD)';

  @override
  String get adminMetadataFieldEndDate => 'Einddatum (JJJJ-MM-DD)';

  @override
  String get adminMetadataFieldProductionYear => 'Productie jaar';

  @override
  String get adminMetadataFieldOfficialRating => 'Officiële beoordeling';

  @override
  String get adminMetadataFieldCommunityRating => 'Gemeenschapsbeoordeling';

  @override
  String get adminMetadataFieldCriticRating => 'Beoordeling van critici';

  @override
  String get adminMetadataFieldCustomRating => 'Aangepaste beoordeling';

  @override
  String get adminMetadataFieldTagline => 'Slogan';

  @override
  String get adminMetadataFieldOverview => 'Overzicht';

  @override
  String get adminMetadataFieldDisplayOrder => 'Weergavevolgorde';

  @override
  String get adminMetadataDisplayOrderAired => 'Uitgezonden';

  @override
  String get adminMetadataDisplayOrderOriginalAirDate =>
      'Oorspronkelijke uitzenddatum';

  @override
  String get adminMetadataDisplayOrderAbsolute => 'Absoluut';

  @override
  String get adminMetadataDisplayOrderDvd => 'DVD';

  @override
  String get adminMetadataDisplayOrderDigital => 'Digitaal';

  @override
  String get adminMetadataDisplayOrderStoryArc => 'Verhaallijn';

  @override
  String get adminMetadataDisplayOrderProduction => 'Productie';

  @override
  String get adminMetadataDisplayOrderTv => 'TV';

  @override
  String get adminMetadataDisplayOrderAlternate => 'Alternatief';

  @override
  String get adminMetadataDisplayOrderRegional => 'Regionaal';

  @override
  String get adminMetadataDisplayOrderAlternateDvd => 'Alternatieve DVD';

  @override
  String get adminMetadataDisplayOrderDateModified => 'Datum aangepast';

  @override
  String get adminMetadataDisplayOrderSortName => 'Sorteernaam';

  @override
  String get adminMetadataDisplayOrderReleaseDate => 'Releasedatum';

  @override
  String get adminMetadataSettings => 'Metadata-instellingen';

  @override
  String get adminMetadataDownloadLanguage => 'Voorkeurstaal downloads';

  @override
  String get adminMetadataCountryRegion => 'Land/Regio';

  @override
  String get adminMetadataInheritHelp =>
      'Laat dit op Standaard staan om de instelling over te nemen van een bovenliggend item of van de serverstandaard.';

  @override
  String get adminMetadataField3DFormat => '3D-formaat';

  @override
  String get adminMetadataPersonKindActor => 'Acteur';

  @override
  String get adminMetadataPersonKindDirector => 'Regisseur';

  @override
  String get adminMetadataPersonKindComposer => 'Componist';

  @override
  String get adminMetadataPersonKindWriter => 'Schrijver';

  @override
  String get adminMetadataPersonKindGuestStar => 'Gastrol';

  @override
  String get adminMetadataPersonKindProducer => 'Producent';

  @override
  String get adminMetadataPersonKindConductor => 'Dirigent';

  @override
  String get adminMetadataPersonKindLyricist => 'Tekstschrijver';

  @override
  String get adminMetadataPersonKindArranger => 'Arrangeur';

  @override
  String get adminMetadataPersonKindEngineer => 'Technicus';

  @override
  String get adminMetadataPersonKindMixer => 'Mixer';

  @override
  String get adminMetadataPersonKindRemixer => 'Remixer';

  @override
  String get adminMetadataPersonKindCreator => 'Maker';

  @override
  String get adminMetadataPersonKindArtist => 'Artiest';

  @override
  String get adminMetadataPersonKindAlbumArtist => 'Albumartiest';

  @override
  String get adminMetadataPersonKindAuthor => 'Auteur';

  @override
  String get adminMetadataPersonKindIllustrator => 'Illustrator';

  @override
  String get adminMetadataPersonKindPenciller => 'Boekmaker';

  @override
  String get adminMetadataPersonKindInker => 'Inkter';

  @override
  String get adminMetadataPersonKindColorist => 'Colorist';

  @override
  String get adminMetadataPersonKindLetterer => 'Letteraar';

  @override
  String get adminMetadataPersonKindCoverArtist => 'Coverartiest';

  @override
  String get adminMetadataPersonKindEditor => 'Redacteur';

  @override
  String get adminMetadataPersonKindTranslator => 'Vertaler';

  @override
  String get adminMetadataPersonKindNarrator => 'Verteller';

  @override
  String get adminMetadataAirDays => 'Uitzenddagen';

  @override
  String get adminMetadataLockItem =>
      'Dit item vergrendelen om toekomstige wijzigingen in metadata te voorkomen';

  @override
  String get adminMetadataEnabledFields => 'Ingeschakelde velden';

  @override
  String get adminMetadataEnabledFieldsHelp =>
      'Vink een veld uit om het te vergrendelen en te voorkomen dat de gegevens ervan worden gewijzigd.';

  @override
  String get adminMetadataLockFieldName => 'Naam';

  @override
  String get adminMetadataLockFieldOverview => 'Overzicht';

  @override
  String get adminMetadataLockFieldGenres => 'Genres';

  @override
  String get adminMetadataLockFieldOfficialRating => 'Kijkwijzer';

  @override
  String get adminMetadataLockFieldCast => 'Mensen';

  @override
  String get adminMetadataLockFieldProductionLocations => 'Productielocaties';

  @override
  String get adminMetadataLockFieldBirthLocation => 'Geboorteplek';

  @override
  String get adminMetadataLockFieldRuntime => 'Looptijd';

  @override
  String get adminMetadataLockFieldStudios => 'Studio\'s';

  @override
  String get adminMetadataLockFieldTags => 'Tags';

  @override
  String get adminMetadataGenres => 'Genres';

  @override
  String get adminMetadataTags => 'Labels';

  @override
  String get adminMetadataStudios => 'Studio\'s';

  @override
  String get adminMetadataPeople => 'Mensen';

  @override
  String get adminMetadataAddGenre => 'Genre toevoegen';

  @override
  String get adminMetadataAddTag => 'Label toevoegen';

  @override
  String get adminMetadataAddStudio => 'Studio toevoegen';

  @override
  String get adminMetadataAddPerson => 'Persoon toevoegen';

  @override
  String get adminMetadataEditPerson => 'Persoon bewerken';

  @override
  String get adminMetadataRole => 'Rol';

  @override
  String get adminMetadataImagePrimary => 'Primair';

  @override
  String get adminMetadataImageBackdrop => 'Achtergrond';

  @override
  String get adminMetadataImageLogo => 'Logo';

  @override
  String get adminMetadataImageBanner => 'Banier';

  @override
  String get adminMetadataImageThumb => 'Duim';

  @override
  String get adminMetadataProvider => 'Aanbieder';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return 'Afbeelding $imageType bijgewerkt';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return 'Afbeelding $imageType geüpload';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return 'Afbeelding $imageType verwijderd';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'Kan afbeelding niet downloaden: $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'Kan de geselecteerde afbeelding niet lezen';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'Kan afbeelding niet uploaden: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return 'Afbeelding $imageType verwijderen';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'Hiermee wordt de huidige afbeelding van het item verwijderd.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'Kan afbeelding niet verwijderen: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return 'Afbeelding $imageType kiezen';
  }

  @override
  String get adminMetadataUpload => 'Uploaden';

  @override
  String get adminMetadataUpdate => 'Bijwerken';

  @override
  String get adminMetadataRemoteImage => 'Afbeelding op afstand';

  @override
  String get adminPluginsInstalled => 'Geïnstalleerd';

  @override
  String get adminPluginsCatalog => 'Catalogus';

  @override
  String get adminPluginsActive => 'Actief';

  @override
  String get adminPluginsRestart => 'Opnieuw opstarten';

  @override
  String get adminPluginsRestartRequired => 'Opnieuw opstarten vereist';

  @override
  String get adminPluginsNoSearchResults =>
      'Er zijn geen plug-ins die overeenkomen met uw zoekopdracht';

  @override
  String get adminPluginsNoneInstalled => 'Geen plug-ins geïnstalleerd';

  @override
  String get adminPluginsNoneActive => 'Geen actieve plugins';

  @override
  String get adminPluginsNoneRequireRestart =>
      'Geen plugins hebben een serverherstart nodig';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'Update beschikbaar: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'Update beschikbaar';

  @override
  String get adminPluginsPendingRemoval =>
      'In afwachting van verwijdering na opnieuw opstarten';

  @override
  String get adminPluginsChangesPending =>
      'Wijzigingen in afwachting van herstart';

  @override
  String get adminPluginsEnable => 'Inschakelen';

  @override
  String get adminPluginsDisable => 'Uitzetten';

  @override
  String get adminPluginsInstallUpdate => 'Update installeren';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'Update installeren (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'Er zijn geen pakketten die overeenkomen met uw zoekopdracht';

  @override
  String get adminPluginsCatalogEmpty => 'Geen pakketten beschikbaar';

  @override
  String adminPluginsInstalling(String name) {
    return '\"$name\" wordt geïnstalleerd...';
  }

  @override
  String get adminPluginDetailExperimental => 'Experimentele integratie';

  @override
  String get adminPluginDetailExperimentalContent =>
      'De integratie van plug-ininstellingen is nog experimenteel. Sommige velden of lay-outs worden mogelijk nog niet correct weergegeven.';

  @override
  String get adminPluginDetailToggle404 =>
      'Kan de plug-in niet omschakelen. De server kon deze plug-inversie niet vinden. Probeer plug-ins te vernieuwen en probeer het opnieuw.';

  @override
  String get adminPluginDetailToggleDioError =>
      'Kan de plug-in niet omschakelen. Controleer de serverlogboeken voor meer informatie.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return 'Instellingen voor $name';
  }

  @override
  String get adminPluginDetailDetails => 'Details';

  @override
  String get adminPluginDetailDeveloper => 'Ontwikkelaar';

  @override
  String get adminPluginDetailRepository => 'Opslagplaats';

  @override
  String get adminPluginDetailBundled => 'Gebundeld';

  @override
  String get adminPluginDetailEnablePlugin => 'Plug-in inschakelen';

  @override
  String get adminPluginDetailRestartRequired =>
      'Om de wijzigingen door te voeren, is een herstart van de server vereist.';

  @override
  String get adminPluginDetailRemovalPending =>
      'Deze plug-in wordt verwijderd nadat de server opnieuw is opgestart.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'Deze plug-in werkt niet goed en werkt mogelijk niet correct.';

  @override
  String get adminPluginDetailNotSupported =>
      'Deze plug-in wordt niet ondersteund door de huidige serverversie.';

  @override
  String get adminPluginDetailSuperseded =>
      'Deze plug-in is vervangen door een nieuwere versie.';

  @override
  String adminReposLoadFailed(String error) {
    return 'Kan repository\'s niet laden: $error';
  }

  @override
  String get adminReposRemoveTitle => 'Verwijder de opslagplaats';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'Weet u zeker dat u \"$name\" wilt verwijderen?';
  }

  @override
  String get adminReposRemove => 'Verwijderen';

  @override
  String adminReposSaveFailed(String error) {
    return 'Kan repository\'s niet opslaan: $error';
  }

  @override
  String get adminReposEmpty => 'Geen opslagplaatsen geconfigureerd';

  @override
  String get adminReposEmptySubtitle =>
      'Voeg een repository toe om door beschikbare plug-ins te bladeren';

  @override
  String get adminReposUnnamed => '(naamloos)';

  @override
  String get adminReposEditTitle => 'Bewaarplaats bewerken';

  @override
  String get adminReposAddTitle => 'Voeg opslagplaats toe';

  @override
  String get adminReposUrl => 'Repository-URL';

  @override
  String get adminReposNameHint => 'bijv. Jellyfin-stal';

  @override
  String get adminPluginSettingsInvalidUrl => 'Ongeldige URL';

  @override
  String get adminGeneralSettingsTitle => 'Algemene instellingen';

  @override
  String get adminGeneralMetadataLanguage => 'Voorkeurstaal voor metadata';

  @override
  String get adminGeneralMetadataLanguageHint => 'bijv. nl, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'Voorkeur land voor metadata';

  @override
  String get adminGeneralMetadataCountryHint => 'bijv. VS, DE, FR';

  @override
  String get adminGeneralLibraryScanConcurrency =>
      'Gelijktijdigheid van bibliotheekscans';

  @override
  String get adminGeneralImageEncodingLimit =>
      'Coderingslimiet voor parallelle afbeeldingen';

  @override
  String get adminUnknownError => 'Onbekende fout';

  @override
  String get adminBrowse => 'Blader';

  @override
  String get adminCloseBrowser => 'Sluit browser';

  @override
  String get adminNetworkingTitle => 'Netwerken';

  @override
  String get adminNetworkingRestartWarning =>
      'Wijzigingen in de netwerkinstellingen vereisen mogelijk een herstart van de server.';

  @override
  String get adminNetworkingEnableHttps => 'Schakel HTTPS in';

  @override
  String get adminNetworkingAddressHint => 'bijv. 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'Bekende proxy\'s';

  @override
  String get adminNetworkingProxyHint => 'bijv. 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'Witte lijst';

  @override
  String get adminNetworkingBlacklist => 'Zwarte lijst';

  @override
  String get adminNetworkingAddEntry => 'Vermelding toevoegen';

  @override
  String get adminBrandingTitle => 'Merk';

  @override
  String get adminBrandingLoginDisclaimer => 'Disclaimer voor inloggen';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'HTML weergegeven onder het inlogformulier';

  @override
  String get adminBrandingCustomCss => 'Aangepaste CSS';

  @override
  String get adminBrandingCustomCssHint =>
      'Aangepaste CSS toegepast op de webinterface';

  @override
  String get adminBrandingEnableSplash => 'Schakel het splash-scherm in';

  @override
  String get adminBrandingSplashUpload => 'Afbeelding uploaden';

  @override
  String get adminBrandingSplashUploaded => 'Splashscreen bijgewerkt';

  @override
  String get adminBrandingSplashUploadFailed =>
      'Kan splashscreen niet uploaden';

  @override
  String get adminBrandingSplashDeleted => 'Splashscreen verwijderd';

  @override
  String get adminBrandingNoSplash => 'Geen aangepast splashscreen';

  @override
  String get adminPlaybackHwAccel => 'Hardwareversnelling';

  @override
  String get adminPlaybackHwAccelLabel => 'Hardwareversnelling';

  @override
  String get adminPlaybackEnableHwEncoding => 'Schakel hardwarecodering in';

  @override
  String get adminPlaybackQsvDevice => 'QSV-apparaat';

  @override
  String get adminPlaybackEnhancedNvdec =>
      'Verbeterde NVDEC-decoder inschakelen';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'Voorkeur voor de eigen hardwaredecoder van het systeem';

  @override
  String get adminPlaybackColorDepth10Hevc => '10-bits HEVC-decodering';

  @override
  String get adminPlaybackColorDepth10Vp9 => '10-bits VP9-decodering';

  @override
  String get adminPlaybackColorDepth10HevcRext =>
      'HEVC RExt 8/10-bits decodering';

  @override
  String get adminPlaybackColorDepth12HevcRext =>
      'HEVC RExt 12-bits decodering';

  @override
  String get adminPlaybackHwEncodingSection => 'Hardwarecodering';

  @override
  String get adminPlaybackAllowHevcEncoding => 'HEVC-codering toestaan';

  @override
  String get adminPlaybackAllowAv1Encoding => 'AV1-codering toestaan';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Intel low-power H.264-encoder inschakelen';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Intel low-power HEVC-encoder inschakelen';

  @override
  String get adminPlaybackToneMapping => 'Tone mapping';

  @override
  String get adminPlaybackEnableTonemapping => 'Tone mapping inschakelen';

  @override
  String get adminPlaybackEnableVppTonemapping =>
      'VPP-tone mapping inschakelen';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'VideoToolbox-tone mapping inschakelen';

  @override
  String get adminPlaybackTonemappingAlgorithm => 'Tone mapping-algoritme';

  @override
  String get adminPlaybackTonemappingMode => 'Tone mapping-modus';

  @override
  String get adminPlaybackTonemappingRange => 'Tone mapping-bereik';

  @override
  String get adminPlaybackTonemappingDesat => 'Tone mapping-desaturatie';

  @override
  String get adminPlaybackTonemappingPeak => 'Tone mapping-piek';

  @override
  String get adminPlaybackTonemappingParam => 'Tone mapping-parameter';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'VPP-tone mapping-helderheid';

  @override
  String get adminPlaybackVppTonemappingContrast => 'VPP-tone mapping-contrast';

  @override
  String get adminPlaybackEncoderPreset => 'Encoder-preset';

  @override
  String get adminPlaybackH264Crf => 'CRF voor H.264-codering';

  @override
  String get adminPlaybackH265Crf => 'CRF voor H.265 (HEVC)-codering';

  @override
  String get adminPlaybackDeinterlaceMethod => 'Deïnterlacemethode';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'De framerate verdubbelen bij deïnterlacen';

  @override
  String get adminPlaybackAudioSection => 'Audio';

  @override
  String get adminPlaybackEnableAudioVbr => 'VBR-audiocodering inschakelen';

  @override
  String get adminPlaybackDownmixBoost => 'Versterking bij audiodownmix';

  @override
  String get adminPlaybackDownmixAlgorithm => 'Algoritme voor stereodownmix';

  @override
  String get adminPlaybackMaxMuxingQueue =>
      'Maximale grootte van de muxing-wachtrij';

  @override
  String get adminPlaybackAutoOption => 'Auto';

  @override
  String get adminPlaybackEncoding => 'Codering';

  @override
  String get adminPlaybackEncodingThreads => 'Coderen van threads';

  @override
  String get adminPlaybackFallbackFont => 'Schakel het fallback-lettertype in';

  @override
  String get adminPlaybackFallbackFontPath => 'Terugvallettertypepad';

  @override
  String get adminPlaybackStreaming => 'Streamen';

  @override
  String get adminResumeVideo => 'Video';

  @override
  String get adminResumeAudiobooks => 'Audioboeken';

  @override
  String get adminStreamingBitrateLimit =>
      'Bitsnelheidlimiet voor externe client (Mbps)';

  @override
  String get adminStreamingBitrateLimitHint => 'Laat leeg of 0 voor onbeperkt';

  @override
  String get adminTrickplayHwAccel => 'Schakel hardwareversnelling in';

  @override
  String get adminTrickplayHwEncoding => 'Schakel hardwarecodering in';

  @override
  String get adminTrickplayKeyFrameOnly =>
      'Schakel extractie van alleen sleutelframes in';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle =>
      'Sneller maar lagere nauwkeurigheid';

  @override
  String get adminTrickplayNonBlocking => 'Niet-blokkerend';

  @override
  String get adminTrickplayBlocking => 'Blokkeren';

  @override
  String get adminTrickplayPriorityHigh => 'Hoog';

  @override
  String get adminTrickplayPriorityAboveNormal => 'Boven Normaal';

  @override
  String get adminTrickplayPriorityNormal => 'Normaal';

  @override
  String get adminTrickplayPriorityBelowNormal => 'Onder Normaal';

  @override
  String get adminTrickplayPriorityIdle => 'Inactief';

  @override
  String get adminTrickplayImageSettings => 'Beeldinstellingen';

  @override
  String get adminTrickplayInterval => 'Interval (ms)';

  @override
  String get adminTrickplayIntervalSubtitle =>
      'Hoe vaak frames moeten worden vastgelegd';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'Door komma\'s gescheiden pixelbreedtes (bijvoorbeeld 320)';

  @override
  String get adminTrickplayQuality => 'Kwaliteit';

  @override
  String get adminTrickplayQScale => 'Kwaliteitsschaal';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'Lagere waarden = betere kwaliteit, grotere bestanden';

  @override
  String get adminTrickplayJpegQuality => 'JPEG-kwaliteit';

  @override
  String get adminTrickplayProcessing => 'Verwerking';

  @override
  String get adminTasksEmpty => 'Geen geplande taken gevonden';

  @override
  String get adminTasksNoFilterMatch =>
      'Er zijn geen taken die overeenkomen met het huidige filter';

  @override
  String get adminTaskCancelling => 'Annuleren...';

  @override
  String get adminTaskRunning => 'Rennen...';

  @override
  String get adminTaskNeverRun => 'Nooit rennen';

  @override
  String get adminTaskStop => 'Stoppen';

  @override
  String get adminRunningTasks => 'Lopende taken';

  @override
  String get adminTaskRun => 'Uitvoeren';

  @override
  String get adminTaskDetailLastExecution => 'Laatste executie';

  @override
  String get adminTaskDetailStarted => 'Gestart';

  @override
  String get adminTaskDetailEnded => 'Beëindigd';

  @override
  String get adminTaskDetailDuration => 'Duur';

  @override
  String get adminTaskDetailErrorLabel => 'Fout:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'Dagelijks om $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'Elke $day om $time';
  }

  @override
  String get adminTaskTriggerStartup => 'Bij het opstarten van de applicatie';

  @override
  String get adminTaskTriggerTypeDaily => 'Dagelijks';

  @override
  String get adminTaskTriggerTypeWeekly => 'Wekelijks';

  @override
  String get adminTaskTriggerTypeInterval => 'Op een interval';

  @override
  String get adminTaskTriggerIntervalLabel => 'Interval';

  @override
  String get adminTaskTriggerEveryHour => 'Elk uur';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uur',
      one: '1 uur',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'Tijd';

  @override
  String get adminActivityJustNow => 'Zojuist';

  @override
  String get adminActivityLastHour => 'Laatste uur';

  @override
  String get adminActivityToday => 'Vandaag';

  @override
  String get adminActivityYesterday => 'Gisteren';

  @override
  String get adminActivityOlder => 'Ouder';

  @override
  String adminActivityDaysAgo(int days) {
    return '${days}d geleden';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return '${hours}u geleden';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return '${minutes}m geleden';
  }

  @override
  String get adminActivityNow => 'nu';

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
    return '$day-$month';
  }

  @override
  String get adminTrickplayDescription =>
      'Configureer het genereren van trickplay-afbeeldingen voor het zoeken naar voorbeeldminiaturen.';

  @override
  String get adminNetworkingPublicHttpsPort => 'Openbare HTTPS-poort';

  @override
  String get adminNetworkingBaseUrl => 'Basis-URL';

  @override
  String get adminNetworkingBaseUrlHint => 'bijv. /jellyfin';

  @override
  String get adminNetworkingPublicHttpPort => 'Openbare HTTP-poort';

  @override
  String get adminNetworkingRequireHttps => 'HTTPS vereisen';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'Leid alle externe verzoeken om naar HTTPS. Dit heeft geen effect als de server geen geldig certificaat heeft.';

  @override
  String get adminNetworkingCertPassword => 'Certificaatwachtwoord';

  @override
  String get adminNetworkingEnableIpv4 => 'IPv4 inschakelen';

  @override
  String get adminNetworkingEnableIpv6 => 'IPv6 inschakelen';

  @override
  String get adminNetworkingLocalSubnets => 'LAN-netwerken';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'IP-filter op afstand';

  @override
  String get adminPlaybackVaapiDevice => 'VA-API-apparaat';

  @override
  String get adminPlaybackAutomatic => '0 = automatisch';

  @override
  String get adminPlaybackTranscodeTempPath => 'Temp-pad transcoderen';

  @override
  String get adminPlaybackSegmentDeletion => 'Sta segmentverwijdering toe';

  @override
  String get adminPlaybackSegmentKeep => 'Segment behouden (seconden)';

  @override
  String get adminPlaybackThrottleBuffering => 'Gaspedaalbuffering';

  @override
  String get adminPlaybackThrottleDelay => 'Throttlevertraging (seconden)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'Ondertitels direct extraheren toestaan';

  @override
  String get adminResumeMinPct => 'Minimaal hervattingspercentage';

  @override
  String get adminResumeMinPctSubtitle =>
      'Content moet voorbij dit percentage worden afgespeeld om voortgang te besparen';

  @override
  String get adminResumeMaxPct => 'Maximaal hervattingspercentage';

  @override
  String get adminResumeMaxPctSubtitle =>
      'Na dit percentage wordt de inhoud als volledig afgespeeld beschouwd';

  @override
  String get adminResumeMinDuration => 'Minimale hervattingsduur (seconden)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'Items korter dan dit kunnen niet worden hervat';

  @override
  String get adminTrickplayScanBehavior => 'Scangedrag';

  @override
  String get adminTrickplayProcessPriority => 'Procesprioriteit';

  @override
  String get adminTrickplayTileWidth => 'Tegel breedte';

  @override
  String get adminTrickplayTileHeight => 'Tegel hoogte';

  @override
  String get adminTrickplayProcessThreads => 'Procesdraden';

  @override
  String get adminTrickplayWidthResolutions => 'Breedte resoluties';

  @override
  String get adminMetadataDefault => 'Standaard';

  @override
  String get adminMetadataContentTypeUpdated => 'Inhoudstype bijgewerkt';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'Kan inhoudstype niet bijwerken: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold =>
      'Drempel voor langzame respons (ms)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'Waarschuwingen voor trage reacties inschakelen';

  @override
  String get adminGeneralQuickConnect => 'Quick Connect inschakelen';

  @override
  String get adminGeneralSectionServer => 'Server';

  @override
  String get adminGeneralSectionMetadata => 'Metagegevens';

  @override
  String get adminGeneralSectionPaths => 'Paden';

  @override
  String get adminGeneralSectionPerformance => 'Prestaties';

  @override
  String get adminGeneralCachePath => 'Cache-pad';

  @override
  String get adminGeneralMetadataPath => 'Metagegevenspad';

  @override
  String get adminGeneralServerName => 'Servernaam';

  @override
  String get adminGeneralDisplayLanguage => 'Voorkeurstaal voor weergave';

  @override
  String get adminSettingsLoadFailed => 'Kan instellingen niet laden';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'Kan toewijzingen niet bijwerken: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'Tijdslimiet: $duration';
  }

  @override
  String get folders => 'Mappen';

  @override
  String get libraries => 'Bibliotheken';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay uitgeschakeld';

  @override
  String get syncPlayDisabledMessage =>
      'Schakel SyncPlay in Instellingen in om gesynchroniseerd afspelen te gebruiken.';

  @override
  String get syncPlayServerUnsupportedTitle => 'Server wordt niet ondersteund';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'Voor SyncPlay is een Jellyfin-server vereist. De huidige server ondersteunt dit niet.';

  @override
  String get syncPlayGroupFallbackName => 'SyncPlay-groep';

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
  String get syncPlayIgnoreWait => 'Negeer wachten';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'Houd de groep niet tegen terwijl dit apparaat buffert';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'Ga lokaal verder zonder te wachten op langzame leden';

  @override
  String get syncPlayRepeat => 'Herhalen';

  @override
  String get syncPlayRepeatSubtitle => 'Eén item of de hele wachtrij herhalen';

  @override
  String get syncPlayRepeatOne => 'Een';

  @override
  String get syncPlayShuffleSubtitle =>
      'De wachtrij op volgorde of willekeurig afspelen';

  @override
  String get syncPlayShuffleModeShuffled => 'Geschud';

  @override
  String get syncPlayShuffleModeSorted => 'Gesorteerd';

  @override
  String get syncPlayParticipantYou => 'Jij';

  @override
  String syncPlayGroupSubtitle(String participants, String detail) {
    return '$participants · $detail';
  }

  @override
  String get syncPlayNothingQueued => 'nog niets in de wachtrij';

  @override
  String get syncPlayOthersCanJoinHint =>
      'Anderen kunnen via hun SyncPlay-scherm deelnemen zolang deze groep bestaat.';

  @override
  String get syncPlaySyncCurrentQueue =>
      'Synchroniseer de huidige afspeelwachtrij';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'Vervang de groepswachtrij door wat lokaal wordt afgespeeld';

  @override
  String get syncPlayLeaveGroup => 'Verlaat de groep';

  @override
  String get syncPlayGroupQueue => 'Groepswachtrij';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'Item $index';
  }

  @override
  String get syncPlayPlayNow => 'Speel nu';

  @override
  String get syncPlayCreateNewGroup => 'Maak een nieuwe groep';

  @override
  String get syncPlayCreateGroupSubtitle =>
      'Kijk samen met iedereen die meedoet';

  @override
  String get syncPlayGroupName => 'Groepsnaam';

  @override
  String get syncPlayDefaultGroupName => 'Mijn SyncPlay-groep';

  @override
  String get syncPlayCreateGroup => 'Groep aanmaken';

  @override
  String get syncPlayAvailableGroups => 'Beschikbare groepen';

  @override
  String syncPlayAvailableGroupsCount(int count) {
    return 'Beschikbare groepen · $count';
  }

  @override
  String get syncPlayNoGroupsAvailable => 'Geen groepen beschikbaar';

  @override
  String get syncPlayNoGroupsAvailableHint =>
      'Groepen die anderen op deze server aanmaken, verschijnen hier.';

  @override
  String get syncPlayJoinGroupQuestion => 'Lid worden van de SyncPlay-groep?';

  @override
  String get syncPlayJoinGroupWarning =>
      'Lid worden van een SyncPlay-groep kan uw huidige afspeelwachtrij vervangen. Doorgaan?';

  @override
  String get syncPlayJoinReplacesQueueNote =>
      'Deelnemen aan een groep kan je huidige wachtrij vervangen.';

  @override
  String get syncPlayJoin => 'Meedoen';

  @override
  String get syncPlayStateIdle => 'Inactief';

  @override
  String get syncPlayStateWaiting => 'Wachten';

  @override
  String get syncPlayStatePaused => 'Gepauzeerd';

  @override
  String get syncPlayStatePlaying => 'Spelen';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName is lid geworden van de SyncPlay-groep';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName heeft de SyncPlay-groep verlaten';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'SyncPlay-toegang geweigerd';

  @override
  String get syncPlayAccessDeniedMessage =>
      'U heeft geen toegang tot een of meer items in deze SyncPlay-groep. Vraag de groepseigenaar om de bibliotheekmachtigingen te verifiëren of een andere wachtrij te kiezen.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'Afspelen synchroniseren met $groupName';
  }

  @override
  String get voiceSearchUnavailable =>
      'Gesproken zoekopdrachten zijn niet beschikbaar.';

  @override
  String get dolbyVisionDirectPlayFailedTitle =>
      'Dolby Vision Direct afspelen mislukt';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'Direct afspelen kan niet worden gestart voor deze Dolby Vision-stream. Opnieuw proberen met servertranscode?';

  @override
  String get retryWithTranscode => 'Probeer het opnieuw met transcoderen';

  @override
  String get dolbyVisionNotSupportedTitle =>
      'Dolby Vision wordt niet ondersteund';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'Dit apparaat kan Dolby Vision-inhoud niet rechtstreeks decoderen. Gebruik HDR10-fallback of vraag servertranscodering aan.';

  @override
  String get rememberMyChoice => 'Onthoud mijn keuze';

  @override
  String get playHdr10Fallback => 'Speel HDR10-fallback';

  @override
  String get requestTranscode => 'Transcode aanvragen';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# rijen gevonden',
      one: '# rij gevonden',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Bekijk alles';

  @override
  String get noItems => 'Geen artikelen';

  @override
  String get switchUser => 'Gebruiker wisselen';

  @override
  String get remoteControl => 'Afstandsbediening';

  @override
  String get mediaBarLoading => 'Mediabalk laden...';

  @override
  String get mediaBarError => 'Mediabalk kan niet worden geladen';

  @override
  String get offlineServerUnavailable =>
      'Verbonden met internet, maar de huidige server is niet beschikbaar.';

  @override
  String get offlineNoInternet =>
      'Je bent offline. Alleen gedownloade inhoud is beschikbaar.';

  @override
  String get offlineFileNotAvailable => 'Bestand niet beschikbaar';

  @override
  String get offlineSwitchServer => 'Wissel van server';

  @override
  String get offlineSavedMedia => 'Opgeslagen media';

  @override
  String get offlineBannerTitle => 'U bent offline';

  @override
  String get offlineBannerSubtitle => 'Uw downloads worden getoond';

  @override
  String get serverUnreachableBannerTitle => 'Kan uw server niet bereiken';

  @override
  String get serverUnreachableBannerSubtitle =>
      'Afspelen vanuit downloads tot hij weer bereikbaar is';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'Afspelen op afstand';

  @override
  String castControlFailed(String error) {
    return 'Cast-bediening mislukt: $error';
  }

  @override
  String castKindControls(String kind) {
    return '$kind-bediening';
  }

  @override
  String get castDeviceVolume => 'Apparaatvolume';

  @override
  String get castVolumeUnavailable => 'Niet beschikbaar';

  @override
  String castStopKind(String kind) {
    return '$kind stoppen';
  }

  @override
  String get audioLabel => 'Audio';

  @override
  String get subtitlesLabel => 'Ondertitels';

  @override
  String get pinConfirmTitle => 'Bevestig pincode';

  @override
  String get pinSetTitle => 'Pincode instellen';

  @override
  String get pinEnterTitle => 'Voer pincode in';

  @override
  String get pinReenterToConfirm =>
      'Voer uw pincode opnieuw in om te bevestigen';

  @override
  String pinEnterNDigit(int length) {
    return 'Voer een pincode van $length cijfers in';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'Voer uw pincode van $length cijfers in';
  }

  @override
  String get kidsMode => 'Kindermodus';

  @override
  String get kidsModeSubtitle =>
      'De app vereenvoudigen en het verlaten ervan vergrendelen met een PIN';

  @override
  String get kidsModeExit => 'Kindermodus verlaten';

  @override
  String get kidsModeExitSubtitle =>
      'Voer je PIN in om de volledige app te herstellen';

  @override
  String get kidsModeNoPin =>
      'Er is geen PIN voor de kindermodus op dit apparaat, dus de kindermodus blijft aan. Als je de appgegevens wist, wordt de kindermodus uitgezet.';

  @override
  String get kidsShowsTitle => 'Mijn series';

  @override
  String get kidsShowsSayIt => 'Zeg het';

  @override
  String get kidsShowsSpellIt => 'Spel het';

  @override
  String get kidsShowsEmpty => 'Nog geen series hier';

  @override
  String get kidsSpellPickLetter => 'Kies een letter';

  @override
  String kidsSpellNoMatch(String letters) {
    return 'Niets dat “$letters” heet';
  }

  @override
  String get kidsSpellTryAnother =>
      'Probeer een andere letter of kies een van deze';

  @override
  String get kidsMoviesTitle => 'Mijn films';

  @override
  String get kidsMoviesEmpty => 'Nog geen films hier';

  @override
  String get kidsGamesTitle => 'Mijn games';

  @override
  String get kidsGamesEmpty => 'Nog geen games hier';

  @override
  String kidsHomeGreeting(String name) {
    return 'Hoi, $name!';
  }

  @override
  String kidsModeAsk(String names) {
    return 'Vraag het aan $names';
  }

  @override
  String get kidsModeAskSubtitle =>
      'Stuurt een bericht om de kindermodus uit te zetten';

  @override
  String kidsModeAskOr(String first, String last) {
    return '$first of $last';
  }

  @override
  String kidsModeAskWaiting(String names) {
    return 'Wachten op antwoord van $names';
  }

  @override
  String kidsModeAskYes(String title) {
    return '$title zei ja';
  }

  @override
  String kidsModeAskNo(String title) {
    return '$title zei nu even niet';
  }

  @override
  String get kidsModeAskEnded =>
      'Niemand heeft geantwoord. Je kunt het later nog eens vragen.';

  @override
  String get kidsModeAskFailed =>
      'Het bericht is niet aangekomen. Probeer het opnieuw.';

  @override
  String kidsAskTitle(String name) {
    return '$name wil de kindermodus verlaten';
  }

  @override
  String kidsAskBody(String name) {
    return 'Door goed te keuren schakel je de kindermodus uit op het apparaat dat $name gebruikt.';
  }

  @override
  String kidsAskApproved(String name) {
    return 'Kindermodus wordt uitgeschakeld voor $name';
  }

  @override
  String kidsAskDenied(String name) {
    return 'Kindermodus blijft ingeschakeld voor $name';
  }

  @override
  String kidsAskAlreadyAnswered(String title) {
    return '$title heeft al geantwoord';
  }

  @override
  String get kidsAskGone => 'Dit verzoek is verlopen';

  @override
  String get kidsAskInKidsMode =>
      'Dit apparaat staat in de kindermodus, dus een volwassene moet op het eigen apparaat antwoorden.';

  @override
  String kidsModePinToSwitchUser(String name) {
    return 'Voer de PIN van de kindermodus in om over te schakelen naar $name';
  }

  @override
  String get kidsPlayerWords => 'Woorden op het scherm';

  @override
  String get kidsPlayerAlmostDone => 'Bijna klaar!';

  @override
  String get pinIncorrect => 'Onjuiste pincode';

  @override
  String pinTryAgainIn(String wait) {
    return 'Te veel pogingen. Probeer het over $wait opnieuw.';
  }

  @override
  String get pinMismatch => 'Pincodes komen niet overeen';

  @override
  String get pinForgot => 'Pincode vergeten?';

  @override
  String get pinClear => 'Wissen';

  @override
  String get pinBackspace => 'Backspace';

  @override
  String get quickConnectAuthorized => 'Quick Connect-verzoek geautoriseerd.';

  @override
  String get quickConnectInvalidOrExpired =>
      'Quick Connect-code is ongeldig of verlopen.';

  @override
  String get quickConnectNotSupported =>
      'Quick Connect wordt niet ondersteund op deze server.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Kan de Quick Connect-code niet autoriseren.';

  @override
  String get quickConnectDisabled =>
      'Quick Connect is uitgeschakeld op deze server.';

  @override
  String get quickConnectForbidden =>
      'Uw account kan dit Quick Connect-verzoek niet autoriseren.';

  @override
  String get quickConnectNotFound =>
      'Quick Connect-code is niet gevonden. Probeer een nieuwe code.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Quick Connect mislukt: $message';
  }

  @override
  String get quickConnectEnterCode => 'Voer code in';

  @override
  String get quickConnectAuthorize => 'Autoriseren';

  @override
  String remoteCommandFailed(String error) {
    return 'Opdracht mislukt: $error';
  }

  @override
  String get remoteControlTitle => 'Afstandsbediening';

  @override
  String get remoteFailedToLoadSessions => 'Kan sessies niet laden';

  @override
  String get remoteNoSessions => 'Geen controleerbare sessies';

  @override
  String get remoteStartPlayback => 'Start het afspelen op een ander apparaat';

  @override
  String get unknownUser => 'Onbekend';

  @override
  String get unknownItem => 'Onbekend';

  @override
  String get remoteNothingPlaying => 'Er speelt niets tijdens deze sessie';

  @override
  String get castingStarted =>
      'Het casten is gestart op het geselecteerde apparaat';

  @override
  String castingFailed(String error) {
    return 'Kan casten niet starten: $error';
  }

  @override
  String get noRemoteDevices =>
      'Er zijn geen externe afspeelapparaten beschikbaar.';

  @override
  String get noRemoteDevicesIos =>
      'Er zijn geen externe afspeelapparaten beschikbaar.\n\nOp iOS zijn AirPlay-doelen mogelijk niet beschikbaar in de simulator.';

  @override
  String get trackActionPlayNext => 'Speel Volgende';

  @override
  String get trackActionViewDetails => 'Details bekijken';

  @override
  String get trackActionAddToQueue => 'Toevoegen aan wachtrij';

  @override
  String get trackActionAddToPlaylist => 'Toevoegen aan afspeellijst';

  @override
  String get trackActionCancelDownload => 'Annuleer het downloaden';

  @override
  String get trackActionDeleteFromPlaylist => 'Verwijderen uit afspeellijst';

  @override
  String get trackActionMoveUp => 'Ga omhoog';

  @override
  String get trackActionMoveDown => 'Ga naar beneden';

  @override
  String get trackActionRemoveFromFavorites => 'Verwijderen uit Favorieten';

  @override
  String get trackActionAddToFavorites => 'Toevoegen aan Favorieten';

  @override
  String get trackActionGoToAlbum => 'Ga naar Album';

  @override
  String get trackActionGoToArtist => 'Ga naar Artiest';

  @override
  String trackActionDownloading(String name) {
    return '$name downloaden...';
  }

  @override
  String get trackActionDeletedFile => 'Gedownload bestand verwijderd';

  @override
  String get trackActionDeleteFileFailed =>
      'Kan het gedownloade bestand niet verwijderen';

  @override
  String get shuffleBy => 'Willekeurig door';

  @override
  String get shuffleLibrary => 'Bibliotheek';

  @override
  String get shuffleGenre => 'Genre';

  @override
  String get posterDisplayTitle => 'Weergave';

  @override
  String get posterImageType => 'Afbeeldingstype';

  @override
  String get imageTypePoster => 'Poster';

  @override
  String get imageTypeThumbnail => 'Miniatuur';

  @override
  String get imageTypeBanner => 'Banier';

  @override
  String get playlistAddFailed => 'Kan niet toevoegen aan afspeellijst';

  @override
  String get playlistCreateFailed => 'Kan afspeellijst niet maken';

  @override
  String get playlistNew => 'Nieuwe afspeellijst';

  @override
  String get playlistCreate => 'Creëren';

  @override
  String get playlistCreateNew => 'Maak een nieuwe afspeellijst';

  @override
  String get playlistNoneFound => 'Geen afspeellijsten gevonden';

  @override
  String get addToPlaylist => 'Toevoegen aan afspeellijst';

  @override
  String get removeFromPlaylist => 'Verwijderen uit afspeellijst';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return '$item verwijderen uit $playlist?';
  }

  @override
  String get removeFromPlaylistFailed => 'Verwijderen uit afspeellijst mislukt';

  @override
  String get lyricsNotAvailable => 'Geen songteksten beschikbaar';

  @override
  String get upNext => 'Volgende';

  @override
  String get playNext => 'Speel Volgende';

  @override
  String get stillWatchingContent =>
      'Het afspelen is gepauzeerd. Kijk je nog steeds?';

  @override
  String get stillWatchingStop => 'Stoppen';

  @override
  String get stillWatchingContinue => 'Doorgaan';

  @override
  String skipSegment(String segment) {
    return '$segment overslaan';
  }

  @override
  String get liveTv => 'Live-tv';

  @override
  String get continueWatchingAndNextUp => 'Ga door met kijken en ga verder';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return '$current/$total downloaden — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return '$fileName downloaden';
  }

  @override
  String get nextEpisode => 'Volgende aflevering';

  @override
  String get moreFromThisSeason => 'Meer uit dit seizoen';

  @override
  String get playerTooltipPlaybackSpeed => 'Afspeelsnelheid';

  @override
  String get playerTooltipCastControls => 'Cast-besturing';

  @override
  String get playerTooltipPlaybackQuality => 'Bitsnelheid';

  @override
  String get playerTooltipEnterFullscreen => 'Voer volledig scherm in';

  @override
  String get playerTooltipExitFullscreen => 'Volledig scherm afsluiten';

  @override
  String get playerTooltipFloatOnTop => 'Zweef er bovenop';

  @override
  String get playerTooltipExitFloatOnTop => 'Schakel zweven bovenaan uit';

  @override
  String get playerTooltipPictureInPicture => 'Beeld-in-beeld';

  @override
  String get playerTooltipExitPictureInPicture => 'Beeld-in-beeld sluiten';

  @override
  String get playerPlayingInPictureInPicture =>
      'Wordt afgespeeld in beeld-in-beeld';

  @override
  String get playerTooltipLockLandscape => 'Landschap vergrendelen';

  @override
  String get playerTooltipUnlockOrientation => 'Rotatie toestaan';

  @override
  String get playerTooltipPrevious => 'Vorige';

  @override
  String get playerTooltipSeekBack => 'Zoek terug';

  @override
  String get playerTooltipSeekForward => 'Zoek vooruit';

  @override
  String get playerTooltipMinimize => 'Speler minimaliseren';

  @override
  String get miniPlayerOpenPlayer => 'Speler openen';

  @override
  String get contextMenuMarkWatched => 'Markeer als bekeken';

  @override
  String get contextMenuMarkUnwatched => 'Markeer als niet bekeken';

  @override
  String get contextMenuAddToFavorites => 'Toevoegen aan Favorieten';

  @override
  String get contextMenuRemoveFromFavorites => 'Verwijderen uit Favorieten';

  @override
  String get contextMenuGoToSeason => 'Ga naar seizoen';

  @override
  String get contextMenuGoToSeries => 'Ga naar Serie';

  @override
  String get contextMenuHideFromContinueWatching =>
      'Verbergen uit Ga door met kijken';

  @override
  String get contextMenuHideFromNextUp => 'Verbergen uit Volgende omhoog';

  @override
  String get contextMenuAddToCollection => 'Toevoegen aan collectie';

  @override
  String get contextMenuRemoveFromCollection => 'Verwijderen uit collectie';

  @override
  String removeFromCollectionConfirm(String item, String collection) {
    return '$item verwijderen uit $collection? Het item blijft in je bibliotheek.';
  }

  @override
  String get removeFromCollectionFailed => 'Verwijderen uit collectie mislukt';

  @override
  String get settingsAdministrationSubtitle => 'Open het serverbeheerpaneel';

  @override
  String get settingsDynamicContent => 'Dynamische inhoud';

  @override
  String get settingsDynamicContentSubtitle => 'Mediabalk en visuele overlays';

  @override
  String get settingsAboutSubtitle =>
      'App-versie, juridische informatie en tegoeden';

  @override
  String get settingsSortServersBy => 'Sorteer servers op';

  @override
  String get settingsLastUsed => 'Laatst gebruikt';

  @override
  String get settingsAlphabetical => 'Alfabetisch';

  @override
  String get settingsAllowSelfSignedCerts =>
      'Zelfondertekende certificaten toestaan';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'Vertrouw servers die zelfondertekende of privé-CA-TLS-certificaten gebruiken. Schakel dit alleen in voor servers die u zelf beheert. Hiermee wordt certificaatvalidatie voor alle verbindingen uitgeschakeld.';

  @override
  String get untrustedServerCertificate =>
      'Het certificaat van deze server wordt niet vertrouwd. Als dit je eigen server is en deze een zelfondertekend of privécertificaat gebruikt, kun je het hier toestaan.';

  @override
  String get clientCertTitle => 'Clientcertificaat';

  @override
  String clientCertHost(String host) {
    return 'Certificaat voor $host';
  }

  @override
  String get clientCertChooseFile => 'Bestand kiezen';

  @override
  String get clientCertPassword => 'Certificaatwachtwoord';

  @override
  String get clientCertStartUpload => 'Verzenden vanaf telefoon';

  @override
  String get clientCertUploadHint =>
      'Scan deze code met je telefoon of open het adres in de browser, kies daarna het bestand en voer het wachtwoord in.';

  @override
  String get clientCertStopUpload => 'Stoppen met wachten';

  @override
  String get clientCertNoFileData =>
      'Kon het bestand niet lezen. Probeer het opnieuw.';

  @override
  String get clientCertPickFailed => 'Kon de bestandskiezer niet openen.';

  @override
  String get clientCertUploadFailed =>
      'Kon de uploadpagina niet starten. Probeer het opnieuw.';

  @override
  String get clientCertNoSecureStorage =>
      'Dit apparaat heeft geen beveiligde opslag, dus het certificaat kan niet worden opgeslagen. Installeer libsecret op Linux en probeer het opnieuw.';

  @override
  String get clientCertDecodeFailed =>
      'Kon dat bestand niet lezen als certificaat. Controleer of het een .p12- of .pfx-bestand is.';

  @override
  String get clientCertWrongPassword =>
      'Dat wachtwoord ontgrendelt dit certificaat niet.';

  @override
  String get clientCertRequired =>
      'Deze server vereist een clientcertificaat (mTLS). Voeg er een toe voor deze host om door te gaan.';

  @override
  String clientCertExpired(String date) {
    return 'Het certificaat voor deze server is op $date verlopen. Vervang het om door te gaan.';
  }

  @override
  String get clientCertAddButton => 'Clientcertificaat toevoegen';

  @override
  String get settingsClientCertificates => 'Clientcertificaten';

  @override
  String get settingsClientCertificatesSubtitle =>
      'Certificaten die deze app aanbiedt aan servers die er een vereisen (mTLS)';

  @override
  String get clientCertSubject => 'Onderwerp';

  @override
  String clientCertExpires(String date) {
    return 'Verloopt op $date';
  }

  @override
  String get clientCertReplace => 'Vervangen';

  @override
  String get clientCertAdd => 'Certificaat toevoegen';

  @override
  String get clientCertAddHostPrompt =>
      'Voor welke serverhost is een certificaat nodig?';

  @override
  String get itemBlockedByParentalControls => 'Dit is niet beschikbaar';

  @override
  String get blockedRatingsCeilingHint =>
      'Als je een classificatie blokkeert, blokkeer je ook alle hogere classificaties.';

  @override
  String get blockedRatingsUnrankedSection => 'Blokkeert alleen zichzelf';

  @override
  String get settingsHomePage => 'Startpagina';

  @override
  String get settingsTwentyFourHourClock => '24-uurs klok';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Gebruik 24-uurs tijdnotatie, waar de klok ook wordt weergegeven';

  @override
  String get settingsDateFormat => 'Datumnotatie';

  @override
  String get settingsDateFormatDescription =>
      'Kies maand-dag, dag-maand of de regiostandaard voor kalender- en verschijningsdatums';

  @override
  String get dateFormatSystem => 'Regiostandaard';

  @override
  String get dateFormatMonthDay => 'Maand / dag (nov 10)';

  @override
  String get dateFormatDayMonth => 'Dag / maand (10 nov)';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'Toon de shuffle-knop in de navigatiebalk';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'Toon de genreknop in de navigatiebalk';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'Toon de favorietenknop in de navigatiebalk';

  @override
  String get settingsShowLiveTvButtonInNavigation =>
      'De knop voor live-tv in de navigatiebalk tonen wanneer de server een live-tv-bibliotheek heeft';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'Toon de bibliothekenknop in de navigatiebalk';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'Toon de Seerr-knop in de navigatiebalk';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'Toon altijd tekstlabels in de bovenste navigatiebalk';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'Schakel de zichtbaarheid van de startpagina per bibliotheek in. Start Moonfin opnieuw op zodat de wijzigingen van kracht worden.';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'Mediabalk en lokale voorbeelden';

  @override
  String get settingsVisualOverlays => 'Visuele overlays';

  @override
  String get settingsSeasonalSurprise => 'Seizoensgebonden verrassing';

  @override
  String get useNativeEmulator => 'Ingebouwde emulatie';

  @override
  String get useNativeEmulatorSubtitle =>
      'Speel spellen met ingebouwde kernen in plaats van de EmulatorJS webspeler';

  @override
  String get emulatorCores => 'Emulatorkernen';

  @override
  String get emulatorCoresSubtitle =>
      'Download systemen om spellen ingebouwd te spelen';

  @override
  String get emulatorCoresDescription =>
      'Kies welke systemen je wilt installeren. De cores worden geleverd door het libretro-project en zorgen ervoor dat games ingebouwd kunnen worden uitgevoerd in plaats van in een browserscherm.';

  @override
  String get emulatorCoreDownloading => 'Downloaden';

  @override
  String get emulatorCoreUnavailable => 'Niet beschikbaar voor dit apparaat';

  @override
  String get emulatorCoreDownloadFailed =>
      'Het downloaden van de core is mislukt. Controleer uw internetverbinding en probeer het opnieuw.';

  @override
  String emulatorCoreResetSettings(String system) {
    return 'Zet instellingen $system terug naar standaardwaarden';
  }

  @override
  String get emulatorCoreSettingsReset =>
      'Instellingen terugzetten naar standaardwaarden.';

  @override
  String get emulatorCoreResetSettingsFailed =>
      'Kan instellingen niet opnieuw instellen. Controleer je verbinding en probeer het opnieuw.';

  @override
  String get downloadedGames => 'Gedownloade spellen';

  @override
  String get downloadedGamesSubtitle =>
      'Maak ruimte vrij die door spelbestanden wordt gebruikt';

  @override
  String get downloadedGamesDescription =>
      'De spellen worden naar dit apparaat gekopieerd voordat ze gespeeld kunnen worden. Verwijder de spellen die je hebt uitgespeeld om ruimte vrij te maken. Voortgangsbestanden worden op de server bewaard en niet verwijderd.';

  @override
  String get downloadedGamesEmpty =>
      'Er zijn nog geen spellen naar dit apparaat gedownload.';

  @override
  String downloadedGamesTotal(int count, String size) {
    return '$count spellen, $size';
  }

  @override
  String get removeAllDownloadedGames => 'Alles verwijderen';

  @override
  String removeDownloadedGameConfirm(String title) {
    return '$title van dit apparaat verwijderen? De volgende keer dat u het speelt wordt het weer gedownloadt.';
  }

  @override
  String get removeAllDownloadedGamesConfirm =>
      'Alle gedownloade spellen van dit apparaat verwijderen? Ze worden de volgende keer dat je ze speelt opnieuw gedownload.';

  @override
  String get settingsHigh => 'Hoog';

  @override
  String get settingsLow => 'Laag';

  @override
  String get settingsCustomPath => 'Aangepast pad';

  @override
  String get settingsEnterDownloadFolderPath => 'Voer het downloadmappad in';

  @override
  String get settingsConcurrentDownloads => 'Gelijktijdige downloads';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'Maximaal aantal items dat in één keer kan worden gedownload.';

  @override
  String get settingsAppInfo => 'APP-INFO';

  @override
  String get settingsReportAnIssue => 'Rapporteer een probleem';

  @override
  String get settingsReportAnIssueSubtitle => 'Open de issuetracker op GitHub';

  @override
  String get settingsJoinDiscord => 'Sluit je aan bij Discord';

  @override
  String get settingsJoinDiscordSubtitle => 'Chat met de gemeenschap';

  @override
  String get settingsJoinTheDiscord => 'Sluit je aan bij de Discord';

  @override
  String get settingsSupportMoonfin => 'Steun Moonfin';

  @override
  String get settingsSupportMoonfinSubtitle =>
      'Doneer een kop koffie aan de ontwikkelaar';

  @override
  String get settingsLegal => 'JURIDISCH';

  @override
  String get settingsLicenses => 'Licenties';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'Kennisgevingen over open-sourcelicenties';

  @override
  String get settingsPrivacyPolicy => 'Privacybeleid';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Hoe Moonfin met uw gegevens omgaat';

  @override
  String get settingsCheckForUpdates => 'Controleer op updates';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'Kijk voor de nieuwste Moonfin-release';

  @override
  String get settingsBoth => 'Beide';

  @override
  String get settingsShuffleContentTypeFilter => 'Shuffle inhoudstypefilter';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'Opties voor audiotracks, verwerking en passthrough';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'Geautomatiseerd afspelen en sequencen';

  @override
  String get settingsSyncplaySubtitle =>
      'Synchronisatielogica voor groepssessies';

  @override
  String get settingsSkipIntrosAndOutros => 'Intro\'s en Outro\'s overslaan?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return '$segment segmenten';
  }

  @override
  String get settingsMediaSegmentCountdown => 'Aftellen bij mediasegmenten';

  @override
  String get settingsProgressBar => 'Voortgangsbalk';

  @override
  String get settingsTimer => 'Timer';

  @override
  String get settingsNone => 'Geen';

  @override
  String get settingsSkipButtonAutoHide =>
      'Verberg automatisch de overslaanknop';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Haal automatisch de knop om het intro en outro over te slaan weg na een paar seconde.';

  @override
  String get settingsPromptUser => 'Vraag gebruiker';

  @override
  String get settingsSkip => 'Overslaan';

  @override
  String get settingsDoNothing => 'Doe niets';

  @override
  String get settingsMaxBitrateDescription =>
      'Beperk de streamingbitsnelheid. Inhoud boven deze drempel wordt getranscodeerd zodat deze past.';

  @override
  String get settingsMaxResolutionDescription =>
      'Beperk de maximale resolutie die de speler zal vragen. Inhoud met een hogere resolutie wordt naar beneden getranscodeerd.';

  @override
  String get settingsPlayerZoomDescription =>
      'Hoe video moet worden geschaald zodat deze op het scherm past.';

  @override
  String get settingsPlaybackEngineAndroidTv => 'Afspeelengine (Android TV)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Kies de standaard afspeelengine op Android TV-apparaten. Wijzigingen zijn van toepassing op de volgende afspeelsessie.';

  @override
  String get settingsPlaybackEngineMedia3Recommended => 'Media3 (aanbevolen)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (verouderd)';

  @override
  String get settingsRedetectDisplay => 'Scherm opnieuw detecteren';

  @override
  String get settingsRedetectDisplayDescription =>
      'Vraag de tv opnieuw welke HDR-indelingen worden ondersteund. Gebruik dit als Dolby Vision- of HDR10-titels worden getranscodeerd nadat de tv of receiver te laat is ingeschakeld.';

  @override
  String get settingsDisplayIsSdr => 'Mijn tv ondersteunt geen HDR';

  @override
  String get settingsDisplayIsSdrDescription =>
      'Geef geen HDR-ondersteuning meer door voor dit scherm. Gebruik dit alleen als detectie HDR blijft melden terwijl je tv dit niet kan weergeven.';

  @override
  String settingsDisplayRedetected(String formats) {
    return 'Scherm opnieuw gedetecteerd: $formats';
  }

  @override
  String get settingsDisplayNoHdrDetected => 'Geen HDR-indelingen gedetecteerd';

  @override
  String get settingsDisplayMarkedSdr => 'Scherm opgeslagen als SDR';

  @override
  String get settingsDolbyVisionFallback => 'Dolby Vision-terugval';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Gedrag voor Dolby Vision-titels op apparaten zonder Dolby Vision-decodering.';

  @override
  String get settingsAskEachTime => 'Vraag het elke keer';

  @override
  String get settingsPreferHdr10Fallback =>
      'Geef de voorkeur aan HDR10-fallback';

  @override
  String get settingsPreferServerTranscode =>
      'Geef de voorkeur aan servertranscode';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision-profiel 7 Direct afspelen';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Bepaalt of Dolby Vision-profiel 7-verbeteringslaagstreams het afspelen moeten sturen.';

  @override
  String get settingsAutoAftkrtEnabled => 'Automatisch';

  @override
  String get settingsEnabledOnThisDevice => 'Ingeschakeld op dit apparaat';

  @override
  String get settingsDisabledPreferTranscode => 'Uitgeschakeld';

  @override
  String get settingsResumeRewindDescription =>
      'Hoeveel seconden moeten worden teruggespoeld bij het hervatten van het afspelen (via \'Doorgaan met kijken\' of een media-itempagina)?';

  @override
  String get settingsUnpauseRewindDescription =>
      'Hoeveel seconden moeten worden teruggespoeld als u het afspelen hervat nadat u op de pauzeknop hebt gedrukt?';

  @override
  String get settingsSkipBackLengthDescription =>
      'Hoeveel seconden moet er teruggesprongen worden nadat op de terugspoelknop is gedrukt.';

  @override
  String get settingsOneSecond => '1 seconde';

  @override
  String get settingsThreeSeconds => '3 seconden';

  @override
  String get settingsFortyFiveSeconds => '45 seconden';

  @override
  String get settingsSixtySeconds => '60 seconden';

  @override
  String get settingsSkipForwardLengthDescription =>
      'Hoeveel seconden moet je vooruit springen nadat je op de knop voor vooruitspoelen hebt gedrukt.';

  @override
  String get settingsHideControlsAfter => 'Bediening verbergen na';

  @override
  String get settingsHideControlsAfterDescription =>
      'Hoelang de afspeelbediening op het scherm blijft na je laatste druk op een knop, tik of muisbeweging.';

  @override
  String get settingsHdrControlsDimming => 'Bediening dimmen bij HDR';

  @override
  String get settingsHdrControlsDimmingDescription =>
      'Wit oogt veel feller naast HDR-video, dus de spelerbediening dimt zo veel tijdens het afspelen.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'Bitstream AC3 naar externe decoder';

  @override
  String get settingsCinemaMode => 'Bioscoopmodus';

  @override
  String get settingsCinemaModeSubtitle =>
      'Speel trailers/prerolls vóór een hoofdfilm';

  @override
  String get settingsCinemaModeEpisodes => 'Bioscoopmodus voor afleveringen';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Speel ook trailers voor afleveringen af';

  @override
  String get settingsNextUpDisplayDescription =>
      'Uitgebreid toont een volledige kaart met illustraties en beschrijving van de aflevering. Minimaal toont een compacte afteloverlay. Uitgeschakeld verbergt de prompt volledig.';

  @override
  String get settingsShort => 'Kort';

  @override
  String get settingsLong => 'Lang';

  @override
  String get settingsVeryLong => 'Heel lang';

  @override
  String get settingsVideoStartDelay => 'Videostartvertraging';

  @override
  String settingsMillisecondsValue(int value) {
    return '$value ms';
  }

  @override
  String get settingsLiveTvDirect => 'Live tv rechtstreeks';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'Schakel direct afspelen voor live tv in';

  @override
  String get settingsOpenGroups => 'Groepen openen';

  @override
  String get settingsOpenGroupsSubtitle =>
      'Maak, sluit u aan bij of beheer SyncPlay-groepen';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay ingeschakeld';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'Schakel functies voor groepskijken in';

  @override
  String get settingsSyncplayButton => 'SyncPlay-knop';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'Toon de SyncPlay-knop op de navigatiebalk';

  @override
  String get settingsSyncplayAdvancedCorrection => 'Geavanceerde correctie';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'Schakel fijnmazige synchronisatielogica in';

  @override
  String get settingsSyncplaySyncCorrection => 'Synchronisatiecorrectie';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'Pas het afspelen automatisch aan om gesynchroniseerd te blijven';

  @override
  String get settingsSyncplaySpeedToSync => 'Snelheid om te synchroniseren';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'Gebruik afspeelsnelheidsaanpassing om te synchroniseren';

  @override
  String get settingsSyncplaySkipToSync => 'Ga naar Synchroniseren';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'Gebruik zoeken om te synchroniseren';

  @override
  String get settingsSyncplayMinimumSpeedDelay =>
      'Minimale snelheidsvertraging';

  @override
  String get settingsSyncplayMaximumSpeedDelay =>
      'Maximale snelheidsvertraging';

  @override
  String get settingsSyncplaySpeedDuration => 'Snelheid Duur';

  @override
  String get settingsSyncplayMinimumSkipDelay =>
      'Minimale vertraging bij overslaan';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay Extra compensatie';

  @override
  String get onNow => 'Aan nu';

  @override
  String get collections => 'Collecties';

  @override
  String get lastPlayed => 'Laatst gespeeld';

  @override
  String libraryNameWithServer(String libraryName, String serverName) {
    return '$libraryName ($serverName)';
  }

  @override
  String latestLibraryName(String libraryName) {
    return 'Recent toegevoegd $libraryName';
  }

  @override
  String recentlyReleasedLibraryName(String libraryName) {
    return 'Onlangs uitgebracht: $libraryName';
  }

  @override
  String get autoplayNextEpisode => 'Volgende aflevering automatisch afspelen';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'Speel automatisch de volgende aflevering af wanneer die beschikbaar is.';

  @override
  String get skipSilenceTitle => 'Stilte overslaan';

  @override
  String get skipSilenceSubtitle =>
      'Sla automatisch stille audiofragmenten over wanneer de stream dit ondersteunt.';

  @override
  String get allowExternalAudioEffectsTitle =>
      'Externe audio-effecten toestaan';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'Sta equalizer- en effect-apps (bijv. Wavelet) toe om te koppelen aan Media3-afspeelsessies.';

  @override
  String get disableTunnelingTitle => 'Tunneling uitschakelen';

  @override
  String get disableTunnelingSubtitle =>
      'Forceer afspelen zonder tunneling. Handig op apparaten met audio-/videohaperingen bij tunneling.';

  @override
  String get enableTunnelingTitle => 'Tunneling inschakelen';

  @override
  String get enableTunnelingSubtitle =>
      'Geavanceerd. Stuurt audio en video via een gekoppeld hardwarepad. Staat standaard uit omdat het op sommige apparaten audio-/video-uitval veroorzaakt.';

  @override
  String get mapDolbyVisionP7Title =>
      'Speel altijd Dolby Vision-profiel 7 als HDR10';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'Sla de profiel 8 conversie over en haal het Dolby Vision profiel 7 op uit streams naar een HDR10-bruikbare HEVC. Gebruik deze optie als omgezette streams er vreemd uitzien.';

  @override
  String get stripDolbyVisionHdr10PlusTitle =>
      'Dolby Vision met HDR10+ afspelen als HDR10+';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'Verwijder de Dolby Vision-laag uit video\'s die ook HDR10+ hebben. Schakel dit in als die video\'s wel geluid maar een zwart scherm geven.';

  @override
  String get subtitlesUseEmbeddedStyles =>
      'Ingesloten ondertitelstijlen gebruiken';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'Pas kleuren, lettertypen en positionering toe die in de ondertiteltrack zijn ingesloten. Schakel dit uit om in plaats daarvan uw eigen ondertitelstijlvoorkeuren te gebruiken.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'Ingesloten lettergroottes voor ondertitels gebruiken';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'Pas de lettergrootte-hints toe die in de ondertiteltrack zijn ingesloten. Schakel dit uit om de ondertitelgrootte uit uw stijlvoorkeuren te gebruiken.';

  @override
  String get showMediaDetailsOnLibraryPage => 'Mediadetails tonen';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'Toon details van het geselecteerde item bovenaan bibliotheekpagina\'s.';

  @override
  String get libraryCardTitles => 'Titels onder posters';

  @override
  String get libraryCardTitlesDescription =>
      'Toon de titel en gegevens van elk item onder de afbeelding in bibliotheekoverzichten.';

  @override
  String get useDetailedSubHeadings => 'Gedetailleerde subkoppen gebruiken';

  @override
  String get useDetailedSubHeadingsDescription =>
      'Toon een gedetailleerde of minimale subrij op bibliotheekpagina\'s.';

  @override
  String get savedThemesDeleteDialogTitle => 'Opgeslagen thema verwijderen?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return '\"$themeName\" uit de cache van dit apparaat verwijderen?';
  }

  @override
  String get themeStore => 'Themawinkel';

  @override
  String get themeStoreSubtitle =>
      'Blader door community-thema\'s en sla ze op';

  @override
  String get themeStoreDescription =>
      'Sla een thema op om het net als uw andere opgeslagen thema\'s te gebruiken.';

  @override
  String get themeStoreEmpty => 'Er zijn momenteel geen thema\'s beschikbaar.';

  @override
  String get themeStoreLoadFailed =>
      'Kan de Themawinkel niet laden. Controleer uw verbinding en probeer het opnieuw.';

  @override
  String get themeStoreSave => 'Opslaan';

  @override
  String get themeStoreSaveAndApply => 'Opslaan en toepassen';

  @override
  String get themeStoreSaved => 'Opgeslagen';

  @override
  String get themeStoreInvalidMessage => 'Dit thema kon niet worden geladen.';

  @override
  String get themeStoreNetworkErrorMessage =>
      'Kan dit thema niet downloaden. Controleer je verbinding en probeer het opnieuw.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return '\"$themeName\" opgeslagen.';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return '\"$themeName\" van dit apparaat verwijderd.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return 'Kan \"$themeName\" niet verwijderen.';
  }

  @override
  String get savedThemesTitle => 'Opgeslagen thema\'s';

  @override
  String get savedThemesEmpty =>
      'Er zijn geen opgeslagen thema\'s gevonden voor deze server.';

  @override
  String get savedThemesListDescription =>
      'Thema\'s van je server en thema\'s die je hebt opgeslagen uit de Theme Store. Alleen thema\'s uit de Theme Store kunnen hier worden verwijderd.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • Momenteel actief';
  }

  @override
  String get savedThemesDeleteTooltip => 'Opgeslagen thema verwijderen';

  @override
  String get savedThemesManageSubtitle =>
      'Beheer gedownloade plug-in-thema\'s op dit apparaat';

  @override
  String get themePreview => 'Voorbeeld';

  @override
  String get themePreviewKeep => 'Houden';

  @override
  String get themePreviewRevert => 'Terugzetten';

  @override
  String themeLayoutPromptTitle(String themeName) {
    return '$themeName heeft een eigen indeling';
  }

  @override
  String themeLayoutPromptMessage(String settings) {
    return 'Deze indeling ook op dit apparaat gebruiken? Dit wijzigt: $settings.';
  }

  @override
  String get themeLayoutUse => 'Indeling gebruiken';

  @override
  String get themeLayoutKeepMine => 'Eigen behouden';

  @override
  String get themeLayoutRestore => 'Mijn vorige indeling herstellen';

  @override
  String get themeLayoutScreens => 'Indeling van detailpagina';

  @override
  String get themeLayoutMediaBar => 'Indeling van mediabalk';

  @override
  String get themeScreenLayouts => 'Indeling van thema gebruiken';

  @override
  String themeMediaBarLayoutSubtitle(String themeName) {
    return '$themeName deelt de mediabalk op een eigen manier in, in plaats van de modus hierboven';
  }

  @override
  String themeScreenLayoutsSubtitle(String themeName) {
    return '$themeName deelt deze pagina op een eigen manier in, in plaats van de stijl hierboven';
  }

  @override
  String get themeEditor => 'Thema-editor';

  @override
  String get themeEditorSubtitle =>
      'Open de Moonfin Thema-editor in uw browser';

  @override
  String get homeScreen => 'Startscherm';

  @override
  String get bottomBar => 'Onderste balk';

  @override
  String get homeRowsStyleClassic => 'Klassiek';

  @override
  String get homeRowsStyleModern => 'Modern';

  @override
  String get homeRowsStyleCarousel => 'Carrousel';

  @override
  String get homeRowsSection => 'Startrijen';

  @override
  String get rowsType => 'Rows Type';

  @override
  String get rowsTypeDescription =>
      'Klassiek behoudt per rij het afbeeldingstype en de info-overlay. Modern gebruikt rijen die van portret naar achtergrond lopen.';

  @override
  String get modernCardsOnMyMediaRow => 'Moderne kaarten in de rij Mijn media';

  @override
  String get modernCardsOnMyMediaRowDescription =>
      'Toon aanpasbare posters die groter worden bij focus. Schakel uit om altijd een liggende miniatuur te tonen.';

  @override
  String get homeRowsAllRows => 'Alle rijen';

  @override
  String get homeRowsAllRowsTypeDescription =>
      'Rijen die \'Alle rijen volgen\' gebruiken, nemen dit over';

  @override
  String get homeRowsAllRowsImageTypeDescription =>
      'Kaartafbeelding voor rijen die \'Alle rijen volgen\' gebruiken';

  @override
  String get homeRowTypeCarouselDescription => 'Detailpaneel onder de rij';

  @override
  String get homeRowTypeModernDescription => 'Korte inforegel onder de kaart';

  @override
  String get homeRowTypeClassicDescription =>
      'Kies een afbeeldingstype, details bovenaan Home';

  @override
  String get homeRowTypeClassicPlainDescription =>
      'Kaarten behouden hun vorm, geen details';

  @override
  String get homeRowFollowAllRows => 'Alle rijen volgen';

  @override
  String homeRowFollowAllRowsNow(String type) {
    return 'Nu: $type';
  }

  @override
  String homeRowFollowAllRowsLine(String type) {
    return 'Alle rijen volgen ($type)';
  }

  @override
  String get homeRowDetailsOn => 'Details aan';

  @override
  String get homeRowDetailsOff => 'Details uit';

  @override
  String get homeRowDetailsCarouselDescription =>
      'Toon de details van het geselecteerde item in het paneel onder de rij';

  @override
  String get homeRowDetailsModernDescription =>
      'Toon de beoordelingen en beschrijving van het geselecteerde item onder de kaart';

  @override
  String get homeRowDetailsClassicDescription =>
      'Toon de details van het geselecteerde item bovenaan Home';

  @override
  String get homeRowImageTypeDescription => 'Kaartafbeelding voor deze rij';

  @override
  String get homeRowOptions => 'Opties';

  @override
  String get homeRowShowOnHome => 'Tonen op Home';

  @override
  String get homeRowMusicNote =>
      'Muziekrijen behouden vierkante hoezen en tonen nooit details, dus Carrousel, Afbeeldingstype en Details zijn hier niet beschikbaar.';

  @override
  String get homeRowMyMediaNote =>
      'Mijn media behoudt de bibliotheektegels en toont nooit details, dus Carrousel, Afbeeldingstype en Details zijn hier niet beschikbaar.';

  @override
  String get homeRowMergedNextUpNote =>
      'Samengevoegd met Verder kijken, dat de weergave van deze rij bepaalt.';

  @override
  String get sortOrder => 'Sorteervolgorde';

  @override
  String get ascending => 'Oplopend';

  @override
  String get descending => 'Aflopend';

  @override
  String get displayFavoritesRows => 'Favorietenrijen weergeven';

  @override
  String get displayFavoritesRowsSubtitle =>
      'Toon Favoriete films, series en andere favorietenrijen in Home-secties.';

  @override
  String get favoritesRowSorting => 'Sortering van favorietenrijen';

  @override
  String get favoritesRowSortingDescription =>
      'Sorteer favorietenrijen op datum toegevoegd, releasedatum, alfabetisch en meer.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Sorteer rijen met favorieten oplopend of aflopend.';

  @override
  String get displayCollectionsRows => 'Collectierijen weergeven';

  @override
  String get displayCollectionsRowsSubtitle =>
      'Toon Collectie-rijen in Home-secties.';

  @override
  String get collectionsRowSorting => 'Sortering van collectierijen';

  @override
  String get collectionsRowSortingDescription =>
      'Sorteer collectierijen op datum toegevoegd, releasedatum, alfabetisch en meer.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Sorteer rijen met collecties oplopend of aflopend.';

  @override
  String get collectionsRowShowEpisodes => 'Laat individuele afleveringen zien';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Vergroot TV shows om elke aflevering te zien.';

  @override
  String get displayGenresRows => 'Genrerijen weergeven';

  @override
  String get displayGenresRowsSubtitle => 'Toon Genre-rijen in Home-secties.';

  @override
  String get genresRowSorting => 'Sortering van genrerijen';

  @override
  String get genresRowSortingDescription =>
      'Sorteer genrerijen op datum toegevoegd, releasedatum, alfabetisch en meer.';

  @override
  String get genresRowSortOrderDescription =>
      'Sorteer rijen met genres oplopend of aflopend.';

  @override
  String get genresRowItems => 'Items in genrerijen';

  @override
  String get genresRowItemsDescription =>
      'Toon films, series of beide in genrerijen.';

  @override
  String get displayStudiosRows => 'Laat studiorij zien';

  @override
  String get displayStudiosRowsSubtitle =>
      'Laat studiorij zien in thuissecties.';

  @override
  String get sinceYouWatched => 'Omdat je hebt gekeken';

  @override
  String get sinceYouWatchedRowTitle => 'Omdat je keek';

  @override
  String sinceYouWatchedItemRowTitle(String title) {
    return 'Omdat je \"$title\" hebt bekeken';
  }

  @override
  String sinceYouWatchedRowNumber(int number) {
    return 'Rij $number – Omdat je hebt gekeken';
  }

  @override
  String get displaySinceYouWatchedRows =>
      'Rijen \'Omdat je hebt gekeken\' tonen';

  @override
  String get displaySinceYouWatchedRowsSubtitle =>
      'Toon en pas de rijen \'Omdat je hebt gekeken\' aan in Home-secties.';

  @override
  String get sinceYouWatchedSource => 'Bron voor aanbevelingen';

  @override
  String get sinceYouWatchedSourceDescription =>
      'Kies de aanbevelingsbron (Moonfin-aanbevelingen met een eigen lokaal algoritme, serveraanbevelingen van je mediaserver of de vergelijkbaarheidsstatistieken van TMDb. Let op: online aanbevelingen vereisen Seerr-integratie).';

  @override
  String get sinceYouWatchedSourceLocal => 'Aanbeveling Moonfin';

  @override
  String get sinceYouWatchedSourceServer => 'Aanbevolen door server';

  @override
  String get sinceYouWatchedSourceOnline => 'TMDb-gelijkenis';

  @override
  String get sinceYouWatchedSourceType => 'Brontype';

  @override
  String get sinceYouWatchedSourceTypeDescription =>
      'Kies het type items dat wordt aanbevolen';

  @override
  String get sinceYouWatchedSourceItem => 'Bronitem';

  @override
  String get sinceYouWatchedSourceItemDescription =>
      'Kies op welk bronitem de aanbevelingen worden gebaseerd';

  @override
  String get sinceYouWatchedRecentlyWatched => 'Recent bekeken';

  @override
  String get sinceYouWatchedNumRows => 'Aantal toe te voegen rijen';

  @override
  String get sinceYouWatchedNumRowsDescription =>
      'Kies hoeveel rijen \'Omdat je hebt gekeken\' worden weergegeven (1-5)';

  @override
  String get sinceYouWatchedIncludeWatched => 'Inclusief eerder bekeken';

  @override
  String get sinceYouWatchedIncludeWatchedSubtitle =>
      'Bekeken items opnemen in aanbevelingen';

  @override
  String get studiosRowSorting => 'Studiorij sorteren';

  @override
  String get studiosRowSortingDescription =>
      'Studiorij op naam, recent toegevoegd en meer.';

  @override
  String get studiosRowSortOrderDescription =>
      'Kies oplopende of aflopende sortering.';

  @override
  String get selectStudiosToInclude => 'Selecteer studio\'s om mee te nemen';

  @override
  String get selectStudiosToIncludeDescription =>
      'Kies welke studio\'s in de rij op Home worden opgenomen.';

  @override
  String get selectAllStudios => 'Alles selecteren';

  @override
  String get deselectAllStudios => 'Alles deselecteren';

  @override
  String get tvStudiosFilter => 'TV-studio\'s';

  @override
  String get movieStudiosFilter => 'Filmstudio\'s';

  @override
  String get selectedStudiosFilter => 'Geselecteerde studio\'s';

  @override
  String get unselectedStudiosFilter => 'Niet-geselecteerde studio\'s';

  @override
  String get filtersHeader => 'Filters';

  @override
  String get showHeader => 'Laat zien';

  @override
  String get displayPlaylistsRows => 'Afspeellijstrijen weergeven';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'Toon Afspeellijst-rijen in Home-secties.';

  @override
  String get playlistsRowSorting => 'Sortering van afspeellijstrijen';

  @override
  String get playlistsRowSortingDescription =>
      'Sorteer afspeellijstrijen op datum toegevoegd, releasedatum, alfabetisch en meer.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Sorteer rijen met afspeellijsten oplopend of aflopend.';

  @override
  String get playlistsRowShowEpisodes => 'Laat individuele afleveringen zien';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Vergroot TV shows om elke aflevering te zien.';

  @override
  String get displayAudioRows => 'Audiorijen weergeven';

  @override
  String get displayAudioRowsSubtitle => 'Toon Audio-rijen in Home-secties.';

  @override
  String get audioRowsSorting => 'Sortering van audiorijen';

  @override
  String get audioRowsSortingDescription =>
      'Sorteer audiorijen op datum toegevoegd, releasedatum, alfabetisch en meer.';

  @override
  String get audioRowsSortOrderDescription =>
      'Sorteer audiorijen oplopend of aflopend.';

  @override
  String get sorting => 'Sortering';

  @override
  String get imdbRowsSorting => 'Sortering van IMDb-rijen';

  @override
  String get imdbRowsSortingDescription =>
      'Sorteer IMDb-rijen op naam, verschijningsdatum, beoordeling en meer.';

  @override
  String get imdbRowsSortOrderDescription =>
      'Sorteer IMDb-rijen in oplopende of aflopende volgorde.';

  @override
  String get tmdbRowsSorting => 'Sortering van TMDB-rijen';

  @override
  String get tmdbRowsSortingDescription =>
      'Sorteer TMDB-rijen op naam, verschijningsdatum, beoordeling en meer.';

  @override
  String get tmdbRowsSortOrderDescription =>
      'Sorteer TMDB-rijen in oplopende of aflopende volgorde.';

  @override
  String get seerrRowsSorting => 'Sortering van Seerr-rijen';

  @override
  String get seerrRowsSortingDescription =>
      'Sorteer Seerr-rijen op naam, verschijningsdatum, beoordeling en meer.';

  @override
  String get seerrRowsSortOrderDescription =>
      'Sorteer Seerr-rijen in oplopende of aflopende volgorde.';

  @override
  String get externalRowSortDefault => 'Standaard (lijstvolgorde)';

  @override
  String get externalRowSortName => 'Naam';

  @override
  String get externalRowSortReleaseDate => 'Releasedatum';

  @override
  String get externalRowSortRating => 'Beoordeling';

  @override
  String get externalRowSortPopularity => 'Populariteit';

  @override
  String get externalRowSortShuffle => 'Willekeurig';

  @override
  String get audioPlaylists => 'Audio-afspeellijsten';

  @override
  String get appearance => 'Weergave';

  @override
  String get layout => 'Lay-out';

  @override
  String get theme => 'Thema';

  @override
  String get keyboard => 'Toetsenbord';

  @override
  String get navButtons => 'Knoppen';

  @override
  String get rendering => 'Rendering';

  @override
  String get mpvConfiguration => 'MPV-configuratie';

  @override
  String get cardSize => 'Card Size';

  @override
  String get externalPlayerApp => 'Externe speler-app';

  @override
  String get externalPlayerAppDescription =>
      'Stel een externe speler in om de afspeeloptie bij lang indrukken te activeren';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'Toon de app-kiezer wanneer het afspelen start.';

  @override
  String get loadingInstalledPlayers => 'Geïnstalleerde spelers laden...';

  @override
  String get connection => 'Verbinding';

  @override
  String get locallyDecodedCodecs => 'Lokaal gedecodeerde codecs';

  @override
  String get transcodeTargetCodecs => 'Doelcodecs voor transcodering';

  @override
  String get passthrough => 'Passthrough';

  @override
  String get supportedOnThisDevice => 'Ondersteund op dit apparaat';

  @override
  String get notSupportedOnThisDevice => 'Niet ondersteund op dit apparaat';

  @override
  String get mediaPlayerBehavior => 'Gedrag van mediaspeler';

  @override
  String get playbackEnhancements => 'Afspeelverbeteringen';

  @override
  String get alwaysOn => 'Altijd aan.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'Aftiteling overslaan vervangen door Volgende omhoog';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'Toon de overlay Volgende omhoog in plaats van de knop Aftiteling overslaan.';

  @override
  String get playerRouting => 'Spelerroutering';

  @override
  String get preferSoftwareDecoders => 'Voorkeur voor softwaredecoders';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'Gebruik FFmpeg (audio) en libgav1 (AV1) vóór hardwaredecoders. Schakel dit uit als HDMI-audiopassthrough niet werkt.';

  @override
  String get hevcSoftwareDirectPlay =>
      'HEVC direct afspelen (softwaredecodering)';

  @override
  String get hevcSoftwareDirectPlaySubtitle =>
      'Speel HEVC tot 1080p af vanuit het originele bestand in plaats van de server te laten transcoderen. Deze Apple TV decodeert dit softwarematig, dus zware 10-bits bestanden of bestanden met een hoge bitrate kunnen haperen.';

  @override
  String get av1SoftwareUhdDirectPlay =>
      '4K AV1 direct afspelen (softwaredecodering)';

  @override
  String get av1SoftwareUhdDirectPlaySubtitle =>
      'Speel AV1 boven 1080p, inclusief HDR10, af vanuit het originele bestand in plaats van de server te laten transcoderen. Dit apparaat decodeert AV1 softwarematig, dus zware 4K-bestanden of bestanden met een hoge bitrate kunnen haperen.';

  @override
  String get cadenceSlowdown => '24 fps vloeiend op een 60 Hz-tv';

  @override
  String get cadenceSlowdownSubtitle =>
      'Wanneer Pas beeldsnelheid aan uitstaat, wordt video met 24 fps 0,1% langzamer afgespeeld zodat deze zonder verloren frames op de tv past. Wordt niet gebruikt wanneer audio via passthrough naar een receiver gaat.';

  @override
  String get upscaleLowResolutionVideo => 'Video onder 1080p opschalen';

  @override
  String get upscaleLowResolutionVideoSubtitle =>
      'Verscherpt SD- en 720p-video zodat deze op je scherm past. Vereist iOS, tvOS of macOS 26 en verbruikt meer energie. HDR en Dolby Vision worden zoals gewoonlijk afgespeeld.';

  @override
  String get upscaleFullHdVideo => '1080p-video opschalen';

  @override
  String get upscaleFullHdVideoSubtitle =>
      'Verscherpt 1080p-video op schermen met een hogere resolutie dan 1080p, zoals een 4K-tv. Vereist iOS, tvOS of macOS 26 en verbruikt meer energie. Op Apple TV wordt Dolby Atmos in Dolby Digital Plus als gewone surround afgespeeld.';

  @override
  String get upscaleAnimationLineArt => 'Anime met lijnwerk opschalen';

  @override
  String get upscaleAnimationLineArtSubtitle =>
      'Gebruikt een scaler speciaal voor getekende animatie bij animatieseries en alles in het genre Anime, tot 1080p. Vereist iOS, tvOS of macOS 26 en verbruikt meer energie.';

  @override
  String get hdrToneMapping => 'HDR-tonemapping';

  @override
  String get hdrToneMappingDescription =>
      'Stel dit in op de piekhelderheid van je scherm. HDR10-titels die helderder zijn gemasterd, worden in Moonfin naar deze waarde getonemapt in plaats van door het scherm. Vereist tvOS of macOS 26. Dolby Vision en HDR10+ worden zoals gewoonlijk afgespeeld. Op Apple TV wordt Dolby Atmos in Dolby Digital Plus als gewone surround afgespeeld.';

  @override
  String get binauralHeadphones => 'Binaurale audio voor koptelefoons';

  @override
  String get binauralHeadphonesSubtitle =>
      'Speelt 5.1- en 7.1-audio af als 3D-stereo, zodat surroundgeluid om je heen klinkt. Wordt alleen gebruikt als er een koptelefoon is aangesloten.';

  @override
  String get atmosSpeakerLayout => 'Atmos-luidsprekeropstelling';

  @override
  String get atmosSpeakerLayoutDescription =>
      'Behoudt Dolby Atmos bij video\'s die de Apple TV zelf decodeert, zoals AV1. Kies de luidsprekeropstelling van je receiver of soundbar, of laat dit uit als deze geen Atmos heeft.';

  @override
  String get loudnessTarget => 'Doelluidheid';

  @override
  String get loudnessTargetDescription =>
      'Brengt zacht gemixte films en series naar een gelijkmatige luidheid. Maakt niets zachter. Zolang dit aanstaat, wordt Atmos als gewone surround afgespeeld en is passthrough uitgeschakeld.';

  @override
  String get loudnessTargetStandard => 'Standaard (-24 LUFS)';

  @override
  String get loudnessTargetLoud => 'Luid (-16 LUFS)';

  @override
  String get bufferAhead => 'Vooruitbufferen';

  @override
  String get bufferAheadDescription =>
      'Hoever een video vooruitlaadt tijdens het afspelen. Meer helpt bij een zwakke verbinding, maar gebruikt meer opslagruimte. Live-tv en getranscodeerde video\'s worden niet beïnvloed.';

  @override
  String get bufferAheadWholeVideo => 'Hele video';

  @override
  String get cadenceTipTitle => 'Pas beeldsnelheid aan inschakelen';

  @override
  String get cadenceTipMessage =>
      'Deze video kan niet vloeiend worden afgespeeld met de huidige verversingssnelheid van je tv. Open op je Apple TV Instellingen > Video en audio > Pas materiaal aan en schakel Pas beeldsnelheid aan in.';

  @override
  String get cadenceTipSlowdownHint =>
      'Of schakel 24 fps vloeiend op een 60 Hz-tv in bij Moonfin onder Afspelen > Kwaliteit & decodering.';

  @override
  String get useExternalPlayer => 'Use external player';

  @override
  String get useExternalPlayerSubtitle =>
      'Open het afspelen van video\'s in de door u gekozen externe app op Android TV.';

  @override
  String get externalPlayerLiveTvOnly => 'Alleen live-tv';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'Gebruik de externe speler voor live-tv en speel al het andere af in de ingebouwde speler.';

  @override
  String get automaticQueuing => 'Automatisch in de wachtrij plaatsen';

  @override
  String get preferSdhSubtitles => 'Voorkeur voor SDH-ondertitels';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Geef bij automatische selectie voorrang aan SDH-/CC-ondertiteltracks.';

  @override
  String get preferTextSubtitles => 'Voorkeur voor tekstondertiteling';

  @override
  String get preferTextSubtitlesSubtitle =>
      'Geef voorrang aan tekstgebaseerde ondertiteling (SRT, VTT) boven afbeeldingsindelingen (PGS, VobSub).';

  @override
  String get preferExternalSubtitles => 'Voorkeur voor externe ondertiteling';

  @override
  String get preferExternalSubtitlesSubtitle =>
      'Geef voorrang aan externe ondertitelingsbestanden boven ingebedde sporen.';

  @override
  String get rewindSubtitles => 'Ondertiteling bij kort terugspoelen';

  @override
  String get rewindSubtitlesDescription =>
      'Als de ondertiteling uitstaat, wordt deze getoond wanneer je 30 seconden of minder terugspoelt, totdat je weer bent waar je was.';

  @override
  String get quickSubtitleToggle => 'Ondertiteling snel aan/uit';

  @override
  String get quickSubtitleToggleDescriptionTv =>
      'Druk op Omhoog terwijl de bediening verborgen is of druk kort op de CC-knop van de afstandsbediening om ondertiteling in of uit te schakelen. Houd CC ingedrukt om een spoor te kiezen.';

  @override
  String get quickSubtitleToggleDescriptionMobile =>
      'Tik op de ondertitelingsknop om ondertiteling in of uit te schakelen. Houd deze ingedrukt om een spoor te kiezen.';

  @override
  String get quickSubtitleToggleDescriptionDesktop =>
      'Druk op C of klik op de ondertitelingsknop om ondertiteling in of uit te schakelen. Houd de knop ingedrukt om een spoor te kiezen.';

  @override
  String get quickSubtitleToggleToast => 'Melding bij ondertiteling aan/uit';

  @override
  String get quickSubtitleToggleToastDescription =>
      'Toon een korte melding wanneer je ondertiteling snel aan- of uitzet.';

  @override
  String get playerSubtitlesOff => 'Ondertiteling: Uit';

  @override
  String playerSubtitlesOn(String track) {
    return 'Ondertiteling: $track';
  }

  @override
  String get playerNoSubtitlesAvailable => 'Geen ondertiteling beschikbaar';

  @override
  String get webDiagnostics => 'Webdiagnostiek';

  @override
  String get webDiagnosticsTitle => 'Moonfin-webdiagnostiek';

  @override
  String get webDiagnosticsIntro =>
      'Gebruik deze pagina om verbindingsproblemen in de browser te onderzoeken (CORS, gemengde inhoud en detectie-instellingen).';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'Fout door gemengde inhoud gedetecteerd';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'CORS-/preflight-fout gedetecteerd';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Moonfin heeft gedetecteerd dat een HTTPS-pagina een HTTP-server-URL probeert aan te roepen. Browsers blokkeren dit verzoek voordat het uw server bereikt.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Moonfin heeft een verzoekfout op browserniveau gedetecteerd die meestal wordt veroorzaakt door ontbrekende CORS- of preflight-headers op de mediaserver.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'Doel-URL: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'Details: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext => 'Huidige runtimecontext';

  @override
  String get webDiagnosticsOrigin => 'Herkomst';

  @override
  String get webDiagnosticsScheme => 'Schema';

  @override
  String get webDiagnosticsPluginMode => 'Plug-in-modus';

  @override
  String get webDiagnosticsWebRtcScan => 'WebRTC-scan';

  @override
  String get webDiagnosticsForcedServerUrl => 'Afgedwongen server-URL';

  @override
  String get webDiagnosticsDefaultServerUrl => 'Standaard server-URL';

  @override
  String get webDiagnosticsDiscoveryProxyUrl => 'URL van detectieproxy';

  @override
  String get notConfigured => 'niet geconfigureerd';

  @override
  String get webDiagnosticsMixedContent => 'Gemengde inhoud';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'Deze pagina wordt via HTTPS geladen, maar een of meer geconfigureerde URL\'s zijn HTTP. Browsers blokkeren HTTPS-pagina\'s die HTTP-API\'s aanroepen.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'Oplossing: bied uw mediaserver of proxy-eindpunt via HTTPS aan, of laad Moonfin alleen via HTTP op vertrouwde lokale netwerken.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'Geen duidelijke configuratie met gemengde inhoud gevonden in de huidige runtime-instellingen.';

  @override
  String get webDiagnosticsCorsChecklist => 'CORS-checklist';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Sta de browser-origin toe in Access-Control-Allow-Origin.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Neem Authorization, X-Emby-Authorization en X-Emby-Token op in Access-Control-Allow-Headers.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• Stel Content-Range en Accept-Ranges beschikbaar voor streaming en zoekgedrag.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• Geef 204 terug op OPTIONS-preflightverzoeken.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'Voorbeeld van een headerfragment (nginx-stijl)';

  @override
  String get note => 'Let op';

  @override
  String get webDiagnosticsNonWebNote =>
      'Deze diagnostiekroute is bedoeld voor webbuilds. Als u dit op een ander platform ziet, zijn deze controles mogelijk niet van toepassing.';

  @override
  String get backToServerSelect => 'Terug naar serverselectie';

  @override
  String get signOutAllUsers => 'Alle gebruikers afmelden';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'Microfoontoestemming is permanent geweigerd. Schakel deze in bij de systeeminstellingen.';

  @override
  String get voiceSearchPermissionRequired =>
      'Microfoontoestemming is vereist voor zoeken met spraak.';

  @override
  String get voiceSearchNoMatch => 'Niet verstaan. Probeer het opnieuw.';

  @override
  String get voiceSearchNoSpeechDetected => 'Geen spraak gedetecteerd.';

  @override
  String get voiceSearchMicrophoneError => 'Microfoonfout.';

  @override
  String get voiceSearchNeedsInternet => 'Zoeken met spraak vereist internet.';

  @override
  String get voiceSearchServiceBusy =>
      'De spraakservice is bezet. Probeer het opnieuw.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'Microfoontoestemming is permanent geweigerd.';

  @override
  String get microphonePermissionDenied => 'Microfoontoestemming is geweigerd.';

  @override
  String get speechRecognitionUnavailable =>
      'Spraakherkenning is niet beschikbaar op dit apparaat.';

  @override
  String get openIosRoutePicker => 'iOS-routekiezer openen';

  @override
  String get airPlayRoutePickerUnavailable =>
      'De AirPlay-routekiezer is niet beschikbaar op dit apparaat.';

  @override
  String get videos => 'Video\'s';

  @override
  String get programs => 'Programma\'s';

  @override
  String get songs => 'Nummers';

  @override
  String get photoAlbums => 'Fotoalbums';

  @override
  String get photos => 'Foto\'s';

  @override
  String get people => 'Personen';

  @override
  String get recentlyReleasedEpisodes => 'Onlangs uitgebrachte afleveringen';

  @override
  String get watchAgain => 'Opnieuw kijken';

  @override
  String get guestAppearances => 'Gastoptredens';

  @override
  String get appearancesSeerr => 'Optredens (Seerr)';

  @override
  String get crewContributionsSeerr => 'Bijdragen van de crew (Seerr)';

  @override
  String get personWebsite => 'Officiële website';

  @override
  String get watchWithGroup => 'Samen met groep kijken';

  @override
  String get watchPartyGroupSubtitles => 'Ondertiteling voor iedereen';

  @override
  String get watchPartyOwnSubtitles => 'Keuze per persoon';

  @override
  String get watchPartyLobby => 'In de lobby';

  @override
  String get watchPartyUpNextLabel => 'Hierna';

  @override
  String get watchPartyRoomSettings => 'Kamerinstellingen';

  @override
  String get watchPartyCodeOrLink => 'Kamercode of uitnodigingslink';

  @override
  String get watchPartyCopyInvite => 'Uitnodigingslink kopiëren';

  @override
  String get watchPartyInviteCopied => 'Uitnodigingslink gekopieerd';

  @override
  String get watchPartyLetEveryoneVote => 'Iedereen laten stemmen op films';

  @override
  String get watchPartyVoteHelp =>
      'Voeg films toe waarop iedereen kan stemmen en speel daarna je keuze af. Tv-afleveringen kies je nog steeds zelf.';

  @override
  String get watchPartyGuestVoteHelp =>
      'Stem op wat je wilt kijken. De host speelt er één af.';

  @override
  String get watchPartySearchMovies => 'Films zoeken';

  @override
  String get watchPartyNoSuggestions => 'Nog geen films om op te stemmen.';

  @override
  String get watchPartySuggested => 'Toegevoegd aan de Watch Party-stemming';

  @override
  String watchPartyVoteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stemmen',
      one: '$count stem',
    );
    return '$_temp0';
  }

  @override
  String get watchParty => 'Watch Party';

  @override
  String get watchPartyUnavailable => 'Deze server biedt geen Watch Party aan.';

  @override
  String get watchPartyRoomCode => 'Kamercode';

  @override
  String get watchPartyStart => 'Watchparty starten';

  @override
  String get watchPartyPickTitle =>
      'Open een titel en kies Samen kijken om te kiezen wat iedereen kijkt.';

  @override
  String get watchPartyWaitingForHost => 'Wachten tot de host iets kiest.';

  @override
  String get watchPartyShareCode =>
      'Anderen kunnen met deze code meedoen via hun Watch Party-scherm.';

  @override
  String get watchPartyReconnecting => 'Opnieuw verbinden...';

  @override
  String get watchPartyOffline => 'offline';

  @override
  String get watchPartyStartForEveryone => 'Starten voor iedereen';

  @override
  String watchPartyResumeAt(String time) {
    return 'Hervatten vanaf $time';
  }

  @override
  String get watchPartyStartFromBeginning => 'Vanaf het begin starten';

  @override
  String watchPartyResumeWhere(String name) {
    return 'Waar $name is gebleven, het vroegste punt dat iemand hier heeft bereikt.';
  }

  @override
  String get watchPartyResumeEarliest =>
      'Het vroegste punt dat iemand hier heeft bereikt.';

  @override
  String get watchPartyResumeYours =>
      'Waar je gebleven was. Iedereen begint daar.';

  @override
  String watchPartyResumeNotStarted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count personen zijn er nog niet aan begonnen.',
      one: '1 persoon is er nog niet aan begonnen.',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyBackToLobby => 'Terug naar de lobby';

  @override
  String get watchPartyGuestsCanPause => 'Gasten mogen afspelen en pauzeren';

  @override
  String get watchPartyEnd => 'Voor iedereen beëindigen';

  @override
  String get watchPartyEnded => 'De Watch Party is beëindigd.';

  @override
  String get watchPartyStaged => 'Gekozen voor de Watch Party';

  @override
  String watchPartyUpNext(String title) {
    return 'Hierna: $title';
  }

  @override
  String get watchParties => 'SyncPlay ingeschakeld';

  @override
  String get watchPartyStartWith => 'Party\'s starten met';

  @override
  String get watchPartyServiceMoonbaseHint =>
      'Chat, reacties en stemmen. Draait op Moonbase.';

  @override
  String get watchPartyServiceSyncPlayHint =>
      'Van Jellyfin zelf. Vrienden met andere Jellyfin-apps kunnen meedoen.';

  @override
  String get watchPartyServiceNote =>
      'Je kunt deelnemen aan beide soorten kamers. Dit bepaalt alleen wat je zelf start.';

  @override
  String get watchPartyDuringParty => 'Tijdens een Watch Party';

  @override
  String get watchPartyChatOverlay => 'Chat over de video tonen';

  @override
  String get watchPartyChatOverlaySubtitle =>
      'Nieuwe berichten worden een paar seconden getoond';

  @override
  String get watchPartyAlerts => 'Partymeldingen';

  @override
  String get watchPartyAlertsSubtitle =>
      'Laat het weten als iemand op deze server er een start';

  @override
  String get watchPartyJoinWithCode => 'Deelnemen met code';

  @override
  String get watchPartyOnThisServer => 'Op deze server';

  @override
  String watchPartyCountOnServer(int count) {
    return '$count op deze server';
  }

  @override
  String get watchPartyRoomsHint =>
      'Je hebt toegang tot het item nodig om mee te doen. Een kamer sluit zodra de laatste persoon vertrekt.';

  @override
  String get watchPartyRoomsEmpty =>
      'Watch Parties die je kunt bekijken verschijnen hier. Heb je een code van iemand gekregen? Kies Deelnemen met een code.';

  @override
  String get watchPartyPasteHint =>
      'Je kunt hier ook een uitnodigingslink plakken. Op een telefoon opent de link Moonfin direct in de Watch Party.';

  @override
  String watchPartyWatchingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kijkers',
      one: '$count kijker',
    );
    return '$_temp0';
  }

  @override
  String watchPartyHostsParty(String name) {
    return 'Watch Party van $name';
  }

  @override
  String get watchPartyEveryoneControlsShort => 'Iedereen kan bedienen';

  @override
  String get watchPartyVotingNow => 'Stemmen op wat jullie gaan kijken';

  @override
  String get watchPartyNeedsMoonbase =>
      'Voor watchparty\'s is Moonbase nodig op deze server';

  @override
  String get watchPartyNeedsMoonbaseHint =>
      'Vraag de serverbeheerder om de Moonbase-plug-in te installeren. Op Jellyfin werkt SyncPlay ook zonder.';

  @override
  String get watchPartyWrongPin => 'Die PIN werkte niet. Probeer het opnieuw.';

  @override
  String get watchPartyTooManyTries => 'Te veel pogingen. Wacht een minuut.';

  @override
  String get watchPartyFull => 'Deze watchparty is vol.';

  @override
  String get watchPartyNoSuchCode => 'Er is geen kamer met die code.';

  @override
  String get watchPartyNoAccess => 'Je hebt geen toegang tot wat zij kijken.';

  @override
  String get watchPartyRemoved => 'De host heeft je uit de party verwijderd.';

  @override
  String get watchPartyYours => 'Jouw watchparty';

  @override
  String get watchPartyInviteHint =>
      'Plak de link in een willekeurige chat. Deze opent een pagina op deze server met de knop \'Openen in Moonfin\'.';

  @override
  String get watchPartySendInvite => 'Stuur de uitnodiging';

  @override
  String get watchPartyScanInvite =>
      'Scan met je telefoon om de uitnodigingslink te krijgen en verstuur die vanaf daar. Of deel gewoon de code.';

  @override
  String get watchPartyStartsTogether =>
      'Afspelen wacht maximaal 10 seconden op ieders speler en telt dan af: 3, 2, 1.';

  @override
  String get watchPartyStatusInSync => 'Gesynchroniseerd';

  @override
  String get watchPartyStatusCatchingUp => 'Aan het inhalen';

  @override
  String get watchPartyStatusBuffering => 'Bufferen';

  @override
  String get watchPartyStatusNotWatching => 'Kijkt niet';

  @override
  String get watchPartyStatusReady => 'Klaar';

  @override
  String get watchPartyStatusJoining => 'Sluit aan';

  @override
  String get watchPartyHost => 'Host';

  @override
  String watchPartyWaitingFor(String name) {
    return 'Wachten op de speler van $name';
  }

  @override
  String watchPartyWaitingForCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wachten op $count spelers',
      one: 'Wachten op $count speler',
    );
    return '$_temp0';
  }

  @override
  String watchPartyStartingAnyway(int seconds) {
    return 'Start sowieso over $seconds s';
  }

  @override
  String get watchPartyStartingTogether => 'Samen starten';

  @override
  String watchPartyToastPaused(String name) {
    return '$name heeft gepauzeerd';
  }

  @override
  String watchPartyToastResumed(String name) {
    return '$name heeft hervat';
  }

  @override
  String watchPartyToastSkipped(String name, String time) {
    return '$name is gesprongen naar $time';
  }

  @override
  String watchPartyToastJoined(String name) {
    return '$name doet mee';
  }

  @override
  String watchPartyToastLeft(String name) {
    return '$name is vertrokken';
  }

  @override
  String watchPartyToastSwitched(String name, String title) {
    return '$name is overgeschakeld naar $title';
  }

  @override
  String get watchPartyToastYouAreHost => 'Jij bent nu de host';

  @override
  String watchPartyToastNewHost(String name) {
    return '$name is nu de host';
  }

  @override
  String get watchPartyToastEveryoneControls =>
      'Iedereen kan het afspelen nu bedienen';

  @override
  String get watchPartyToastHostControls =>
      'Alleen de host bedient nu het afspelen';

  @override
  String get watchPartyOnlyHostControls =>
      'Alleen de host kan het afspelen bedienen.';

  @override
  String get watchPartyToastReconnecting => 'Opnieuw verbinden met de party...';

  @override
  String get watchPartyToastReconnected => 'Weer terug in de watchparty';

  @override
  String watchPartyToastEnded(String name) {
    return '$name heeft de Watch Party beëindigd';
  }

  @override
  String get watchPartyChat => 'Chat';

  @override
  String get watchPartySendToParty => 'Sturen naar de party';

  @override
  String get watchPartyBackToClose => 'Terug om te sluiten';

  @override
  String get watchPartyType => 'Type';

  @override
  String get watchPartyReplyHaha => 'Haha';

  @override
  String get watchPartyReplyNoWay => 'Echt niet';

  @override
  String get watchPartyReplyPausePlease => 'Even pauzeren, alsjeblieft';

  @override
  String get watchPartyReplyBrb => 'Zo terug';

  @override
  String get watchPartyReplyAgain => 'Nog een keer!';

  @override
  String get watchPartyReactionLove => 'Geweldig';

  @override
  String get watchPartyReactionHaha => 'Haha';

  @override
  String get watchPartyReactionWow => 'Wauw';

  @override
  String get watchPartyReactionSad => 'Verdrietig';

  @override
  String get watchPartyReactionFire => 'Vuur';

  @override
  String get watchPartyReactionPopcorn => 'Popcorn';

  @override
  String get watchPartyMakeHost => 'Host maken';

  @override
  String get watchPartyEveryoneControls => 'Iedereen kan het afspelen bedienen';

  @override
  String get watchPartyEveryoneControlsHint =>
      'Iedereen kan afspelen, pauzeren en overslaan';

  @override
  String get watchPartyRoomPin => 'Ruimte-PIN';

  @override
  String get watchPartyRoomPinHint =>
      'Vraag om een PIN voordat iemand kan deelnemen';

  @override
  String get watchPartyPinDigits => '4 tot 8 cijfers';

  @override
  String get watchPartyLeave => 'Verlaten';

  @override
  String watchPartyLeaveHandsOver(String name) {
    return 'Verlaten · $name wordt host';
  }

  @override
  String watchPartyStartedBy(String name) {
    return '$name heeft een watchparty gestart';
  }

  @override
  String watchPartyInLobbyCount(String title, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$title · $count in de lobby',
      one: '$title · $count in de lobby',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyFirstOnHome =>
      'Deze staat bovenaan bij Watch Parties op Home';

  @override
  String watchPartyAddServerQuestion(String address) {
    return 'Deze uitnodiging is voor een server die je nog niet hebt toegevoegd, $address. Voeg deze toe en log in om mee te doen.';
  }

  @override
  String get disk => 'Schijf';

  @override
  String get openInBrowser => 'Openen in browser';

  @override
  String get achievementBadges => 'Prestatiebadges';

  @override
  String get achievementBadgesSubtitle =>
      'Badges, rangen en missies die je verdient met wat je kijkt';

  @override
  String get achievementsBadges => 'Badges';

  @override
  String achievementsBadgeCount(int unlocked, int total) {
    return '$unlocked van $total badges';
  }

  @override
  String get achievementsUnlockToasts => 'Meldingen bij ontgrendeling';

  @override
  String get achievementsUnlockToastsSubtitle =>
      'Toon een melding wanneer je een badge ontgrendelt';

  @override
  String get achievementsUnlockedNotification => 'Prestatie ontgrendeld';

  @override
  String achievementsUnlockedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count prestaties ontgrendeld',
      one: '$count prestatie ontgrendeld',
    );
    return '$_temp0';
  }

  @override
  String achievementsUnlockedMore(int count) {
    return '+$count meer';
  }

  @override
  String get achievementsQuests => 'Missies';

  @override
  String achievementsQuestCount(int count) {
    return '$count voltooid';
  }

  @override
  String get achievementsLeaderboard => 'Ranglijst';

  @override
  String get achievementsLeaderboardSubtitle =>
      'Hoe je het doet vergeleken met andere gebruikers op deze server';

  @override
  String get achievementsRecap => 'Samenvatting';

  @override
  String get achievementsRecapSubtitle => 'Wat je onlangs hebt bekeken';

  @override
  String get achievementsLibraryCompletion => 'Bibliotheekvoortgang';

  @override
  String achievementsLibraryCount(int count) {
    return '$count bibliotheken';
  }

  @override
  String achievementsScore(int score) {
    return '$score punten';
  }

  @override
  String get achievementsScoreLabel => 'Score';

  @override
  String get achievementsTopRank => 'Hoogste rang bereikt';

  @override
  String achievementsPointsToNextRank(int points, String tier) {
    return '$points punten tot $tier';
  }

  @override
  String achievementsCurrentStreak(int days) {
    return '$days-daagse reeks';
  }

  @override
  String achievementsBestStreak(int days) {
    return 'Beste: $days dagen';
  }

  @override
  String get achievementsShowcase => 'Uitgelicht';

  @override
  String get achievementsUnlocked => 'Ontgrendeld';

  @override
  String get achievementsLocked => 'Vergrendeld';

  @override
  String get achievementsNothingHere => 'Nog niets hier.';

  @override
  String get achievementsHiddenBadge => 'Verborgen prestatie';

  @override
  String achievementsUnlockedOn(String date) {
    return 'Ontgrendeld op $date';
  }

  @override
  String achievementsPoints(int points) {
    return '$points ptn';
  }

  @override
  String get achievementsDailyQuests => 'Dagelijks';

  @override
  String get achievementsWeeklyQuests => 'Wekelijks';

  @override
  String achievementsQuestReward(int points) {
    return '+$points';
  }

  @override
  String get achievementsRerollDaily => 'Dagelijkse missies omwisselen';

  @override
  String get achievementsRerollWeekly => 'Wekelijkse missies omwisselen';

  @override
  String get achievementsRerollOffer => 'Vervang deze set door een andere';

  @override
  String get achievementsRerollSpentDaily =>
      'Vandaag gebruikt, om middernacht UTC weer beschikbaar';

  @override
  String get achievementsRerollSpentWeekly =>
      'Deze week gebruikt, maandag UTC weer beschikbaar';

  @override
  String get achievementsRerollConfirm => 'Deze missies omwisselen?';

  @override
  String get achievementsRerollConfirmBody =>
      'Je krijgt één dagelijkse en één wekelijkse reroll, en hiermee verbruik je die.';

  @override
  String get achievementsRerollFailed =>
      'Kon die missies niet opnieuw genereren.';

  @override
  String get achievementsSuggested => 'Aanbevolen om te kijken';

  @override
  String get achievementsNoSuggestions => 'Geen suggesties voor deze badge.';

  @override
  String get achievementsProgressLabel => 'Voortgang';

  @override
  String get achievementsLoadout => 'Uitrusting';

  @override
  String get achievementsLoadoutSubtitle =>
      'Beschikbare score en de boosts die je hebt';

  @override
  String get achievementsAppearance => 'Weergave';

  @override
  String get achievementsAppearanceSubtitle =>
      'De avatar en titel op je profiel';

  @override
  String get achievementsAvatars => 'Avatars';

  @override
  String get achievementsTitles => 'Titels';

  @override
  String get achievementsEquipped => 'In gebruik';

  @override
  String get achievementsOwned => 'In bezit';

  @override
  String achievementsEarnedAt(int score) {
    return 'Verdiend bij een totaalscore van $score';
  }

  @override
  String get achievementsAppearanceEmpty =>
      'Deze server heeft geen avatars of titels om te gebruiken.';

  @override
  String get achievementsAppearanceFailed =>
      'Kon het uiterlijk van het profiel niet wijzigen.';

  @override
  String get achievementsPowerUps => 'Power-ups';

  @override
  String get achievementsStats => 'Statistieken';

  @override
  String get achievementsStatsSubtitle =>
      'Je records en hoe het met de server gaat';

  @override
  String get achievementsStatsWatched => 'Bekeken';

  @override
  String get achievementsStatsBests => 'Records';

  @override
  String get achievementsStatsHabits => 'Gewoontes';

  @override
  String get achievementsStatsVariety => 'Variatie';

  @override
  String get achievementsStatsServer => 'Deze server';

  @override
  String get achievementsStatsClock => 'Wanneer je kijkt';

  @override
  String get achievementsStatItems => 'Bekeken items';

  @override
  String get achievementsStatMovies => 'Films bekeken';

  @override
  String get achievementsStatSeries => 'Voltooide series';

  @override
  String get achievementsStatHours => 'Uren gekeken';

  @override
  String get achievementsStatDays => 'Dagen gekeken';

  @override
  String get achievementsStatRewatches => 'Opnieuw bekeken';

  @override
  String get achievementsStatBestWatchStreak => 'Beste kijkreeks';

  @override
  String get achievementsStatBestLoginStreak => 'Beste inlogreeks';

  @override
  String get achievementsStatMostEpisodes => 'Meeste afleveringen op één dag';

  @override
  String get achievementsStatMostMovies => 'Meeste films op één dag';

  @override
  String get achievementsStatLongestItem => 'Langste losse item';

  @override
  String get achievementsStatBestCombo => 'Beste combo';

  @override
  String get achievementsStatLateNight => 'Nachtelijke sessies';

  @override
  String get achievementsStatEarlyMorning => 'Vroege ochtendsessies';

  @override
  String get achievementsStatWeekend => 'Weekendsessies';

  @override
  String get achievementsStatDaysSignedIn => 'Dagen ingelogd';

  @override
  String get achievementsStatLibraries => 'Bezochte bibliotheken';

  @override
  String get achievementsStatGenres => 'Bekeken genres';

  @override
  String get achievementsStatDecades => 'Decennia bekeken';

  @override
  String get achievementsStatCountries => 'Landen bekeken';

  @override
  String get achievementsStatLanguages => 'Bekeken talen';

  @override
  String get achievementsStatUsers => 'Gebruikers';

  @override
  String get achievementsStatBadgesUnlocked => 'Ontgrendelde badges';

  @override
  String get achievementsStatScoreEarned => 'Verdiende score';

  @override
  String get achievementsStatCommonBadge => 'Meest voorkomende badge';

  @override
  String get achievementsActivity => 'Activiteit';

  @override
  String get achievementsActivitySubtitle =>
      'Wat er de laatste tijd op de server is ontgrendeld';

  @override
  String achievementsActivityUnlocked(String user, String badge) {
    return '$user heeft $badge ontgrendeld';
  }

  @override
  String get achievementsShop => 'Winkel';

  @override
  String get achievementsShopSubtitle => 'Score uitgeven aan meer boosts';

  @override
  String achievementsShopPack(String name, int count) {
    return '$name ×$count';
  }

  @override
  String get achievementsShopEmpty => 'Momenteel niets te koop.';

  @override
  String get achievementsBuyConfirm => 'Dit kopen?';

  @override
  String get achievementsBuyConfirmBody =>
      'Dit gaat direct van je scorebank af.';

  @override
  String get achievementsBuyFailed => 'Kon dat niet kopen.';

  @override
  String get achievementsScoreBank => 'Scoresaldo';

  @override
  String get achievementsBoost => 'XP-boost';

  @override
  String get achievementsBoostBody =>
      'Verdubbelt je score gedurende een uur. Als je deze opnieuw gebruikt, begint het uur opnieuw.';

  @override
  String get achievementsDoubleCredit => 'Dubbel meetellen';

  @override
  String get achievementsDoubleCreditBody =>
      'Het volgende dat je afkijkt, telt dubbel mee voor badges.';

  @override
  String get achievementsStreakFreeze => 'Reeksbevriezing';

  @override
  String get achievementsStreakFreezeBody =>
      'Dekt één gemiste dag. Je kunt er maar één opsparen.';

  @override
  String achievementsPowerUpHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count in bezit',
      one: '1 in bezit',
      zero: 'Geen in bezit',
    );
    return '$_temp0';
  }

  @override
  String get achievementsPowerUpActive => 'Nu actief';

  @override
  String get achievementsUsePowerUp => 'Deze power-up gebruiken?';

  @override
  String get achievementsUsePowerUpBody =>
      'Deze wordt direct verbruikt zodra je bevestigt.';

  @override
  String get achievementsPowerUpFailed => 'Kon die power-up niet gebruiken.';

  @override
  String get achievementsHours => 'Uren';

  @override
  String get achievementsStreak => 'Reeks';

  @override
  String get achievementsPeriodWeek => 'Week';

  @override
  String get achievementsPeriodMonth => 'Maand';

  @override
  String get achievementsPeriodYear => 'Jaar';

  @override
  String achievementsDaysWatched(int count) {
    return '$count dagen gekeken';
  }

  @override
  String achievementsBadgesEarned(int count) {
    return '$count badges verdiend';
  }

  @override
  String get achievementsTopDirectors => 'Meest bekeken regisseurs';

  @override
  String get achievementsTopActors => 'Meest bekeken acteurs';

  @override
  String get achievementsLoadFailed => 'Kon je prestaties niet laden.';

  @override
  String get friends => 'Vrienden';

  @override
  String get friendsSubtitle =>
      'Zie wie er online is en chat met mensen op deze server';

  @override
  String get friendsShowButton => 'Vriendenknop tonen';

  @override
  String get friendsShowButtonSubtitle =>
      'Vrienden en chat van de Achievement Badges-plug-in';

  @override
  String get friendsMessages => 'Berichten';

  @override
  String friendsUnreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ongelezen berichten',
      one: '1 ongelezen bericht',
      zero: 'Geen ongelezen berichten',
    );
    return '$_temp0';
  }

  @override
  String get friendsRequests => 'Vriendschapsverzoeken';

  @override
  String friendsRequestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wachten op je',
      one: '1 wacht op je',
      zero: 'Niets in afwachting',
    );
    return '$_temp0';
  }

  @override
  String get friendsAdd => 'Vrienden toevoegen';

  @override
  String get friendsAddSubtitle => 'Vind mensen op deze server';

  @override
  String get friendsPrivacy => 'Privacy';

  @override
  String get friendsPrivacySubtitle => 'Wat je vrienden kunnen zien';

  @override
  String get friendsOnline => 'Online';

  @override
  String get friendsOffline => 'Offline';

  @override
  String get friendsNone =>
      'Nog geen vrienden. Voeg mensen van deze server toe om ze hier te zien.';

  @override
  String friendsWatching(String title) {
    return 'Kijkt naar $title';
  }

  @override
  String friendsLastWatched(String title) {
    return 'Laatst bekeken: $title';
  }

  @override
  String friendsLastSeen(String time) {
    return 'Laatst gezien $time';
  }

  @override
  String get friendsLoadFailed =>
      'Kon dit niet laden. Controleer je verbinding en probeer het opnieuw.';

  @override
  String get friendsActionFailed =>
      'Dat is niet gelukt. Probeer het zo opnieuw.';

  @override
  String get friendsIncoming => 'Wacht op jou';

  @override
  String get friendsOutgoing => 'Door jou verzonden';

  @override
  String get friendsNoRequests => 'Geen vriendschapsverzoeken.';

  @override
  String get friendsAccept => 'Accepteren';

  @override
  String get friendsDecline => 'Afwijzen';

  @override
  String get friendsCancelRequest => 'Verzoek annuleren';

  @override
  String friendsRequestFrom(String name) {
    return '$name wil vrienden worden';
  }

  @override
  String friendsCancelRequestBody(String name) {
    return 'Wil je het verzoek dat je naar $name hebt gestuurd intrekken?';
  }

  @override
  String get friendsSearchHint => 'Personen zoeken';

  @override
  String get friendsNoMatches => 'Niemand gevonden met die naam.';

  @override
  String friendsRequestSent(String name) {
    return 'Verzoek verzonden naar $name';
  }

  @override
  String get friendsSendRequest => 'Toevoegen als vriend';

  @override
  String get friendsSendMessage => 'Bericht sturen';

  @override
  String friendsOpenItem(String title) {
    return '$title openen';
  }

  @override
  String get friendsRemove => 'Vriend verwijderen';

  @override
  String friendsRemoveBody(String name) {
    return '$name verwijderen als vriend? Je kunt diegene later weer toevoegen.';
  }

  @override
  String get friendsBlock => 'Blokkeren';

  @override
  String get friendsUnblock => 'Deblokkeren';

  @override
  String friendsBlockBody(String name) {
    return '$name blokkeren? Jullie kunnen elkaar dan geen directe berichten meer sturen. Gedeelde groepschats blijven open.';
  }

  @override
  String friendsUnblockBody(String name) {
    return '$name deblokkeren?';
  }

  @override
  String get friendsBlocked => 'Geblokkeerde gebruikers';

  @override
  String friendsProfileHidden(String name) {
    return '$name houdt het profiel privé.';
  }

  @override
  String get friendsAppearOffline => 'Offline weergeven';

  @override
  String get friendsAppearOfflineSubtitle =>
      'Vrienden zien je altijd als offline';

  @override
  String get friendsHideNowPlaying => 'Verbergen wat ik kijk';

  @override
  String get friendsHideNowPlayingSubtitle =>
      'Vrienden zien je nog wel online, maar niet wat je afspeelt';

  @override
  String get friendsHideLastWatched => 'Laatst bekeken verbergen';

  @override
  String get friendsHideLastWatchedSubtitle =>
      'Vrienden zien niet wat je als laatste hebt bekeken als je offline bent';

  @override
  String get friendsMessageNotifications => 'Berichtmeldingen';

  @override
  String get friendsMessageNotificationsSubtitle =>
      'Toon een banner wanneer een vriend je een bericht stuurt';

  @override
  String get friendsMuteDuringPlayback => 'Dempen tijdens afspelen';

  @override
  String get friendsMuteDuringPlaybackSubtitle =>
      'Geen berichtbanners tijdens het afspelen van een video of game';

  @override
  String get friendsSaveFailed => 'Kon je instellingen niet opslaan.';

  @override
  String get chatNew => 'Nieuw bericht';

  @override
  String get chatNewSubtitle => 'Start een chat met een vriend';

  @override
  String get chatNewGroup => 'Nieuwe groep';

  @override
  String get chatNewGroupSubtitle => 'Chat met meerdere vrienden tegelijk';

  @override
  String get chatNone => 'Nog geen berichten.';

  @override
  String get chatYou => 'Jij';

  @override
  String chatYouSaid(String text) {
    return 'Jij: $text';
  }

  @override
  String get chatPhoto => 'Foto';

  @override
  String get chatEmoji => 'Emoji';

  @override
  String get chatEmojiSearch => 'Emoji\'s zoeken';

  @override
  String get chatNoRecentEmoji => 'Geen recente emoji\'s';

  @override
  String get chatViewPhoto => 'Foto bekijken';

  @override
  String get chatHint => 'Schrijf een bericht';

  @override
  String get chatAttach => 'Foto versturen';

  @override
  String get chatEdited => 'bewerkt';

  @override
  String get chatSeen => 'Gezien';

  @override
  String get chatSent => 'Verzonden';

  @override
  String get chatEditing => 'Bericht bewerken';

  @override
  String get chatMessageOptions => 'Berichtopties';

  @override
  String get chatDeleteBody => 'Dit bericht voor iedereen verwijderen?';

  @override
  String get chatClear => 'Gesprek wissen';

  @override
  String get chatClearBody =>
      'Alle berichten in deze chat voor iedereen verwijderen?';

  @override
  String get chatGroupInfo => 'Groepsinfo';

  @override
  String get chatGroupName => 'Groepsnaam';

  @override
  String chatMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count leden',
      one: '1 lid',
    );
    return '$_temp0';
  }

  @override
  String get chatOwner => 'Eigenaar';

  @override
  String get chatAdmin => 'Beheerder';

  @override
  String get chatMakeAdmin => 'Beheerder maken';

  @override
  String get chatRemoveAdmin => 'Beheerdersrechten intrekken';

  @override
  String get chatRemoveMember => 'Verwijderen uit groep';

  @override
  String get chatAddMember => 'Personen toevoegen';

  @override
  String get chatNobodyToAdd => 'Niemand meer om toe te voegen.';

  @override
  String get chatLeave => 'Verlaat de groep';

  @override
  String get chatLeaveBody =>
      'Deze groep verlaten? Iemand moet je opnieuw toevoegen om weer deel te nemen.';

  @override
  String get chatCreate => 'Groep aanmaken';

  @override
  String get chatPickMembers => 'Kies minstens twee vrienden';

  @override
  String chatNewMessageFrom(String name) {
    return 'Nieuw bericht van $name';
  }

  @override
  String get chatImageTooLarge => 'Die afbeelding is groter dan 8 MB.';

  @override
  String get chatImageUnsupported =>
      'Je kunt alleen PNG-, JPEG-, GIF- en WebP-afbeeldingen versturen.';

  @override
  String get embeddedBrowserNotAvailable =>
      'De ingebouwde browser is niet beschikbaar op dit platform.';

  @override
  String get adminRestartServerConfirmation =>
      'Weet u zeker dat u de server opnieuw wilt opstarten?';

  @override
  String get adminShutdownServerConfirmation =>
      'Weet u zeker dat u de server wilt afsluiten? U moet hem dan handmatig opnieuw opstarten.';

  @override
  String get internal => 'Intern';

  @override
  String get idle => 'Inactief';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'Geen gebruikers gevonden';

  @override
  String get adminNoUsersMatchSearch =>
      'Er zijn geen gebruikers die overeenkomen met uw zoekopdracht';

  @override
  String get adminNoDevicesFound => 'Geen apparaten gevonden';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'Er zijn geen apparaten die overeenkomen met de huidige filters';

  @override
  String get remoteAccess => 'Externe toegang';

  @override
  String get localOnly => 'Alleen lokaal';

  @override
  String get adminMediaAnalyticsLoadFailed => 'Kan media-analyses niet laden';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'Gecombineerde analyses van alle mediabibliotheken.';

  @override
  String get analyticsTopArtists => 'Topartiesten';

  @override
  String get analyticsTopAuthors => 'Topauteurs';

  @override
  String get analyticsTopContributors => 'Topbijdragers';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Bibliotheken',
      one: '1 Bibliotheek',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'Er zijn nog geen totalen van geïndexeerde media beschikbaar voor deze selectie.';

  @override
  String get analyticsLibraryDetails => 'Bibliotheekdetails';

  @override
  String get analyticsLibraryBreakdown => 'Bibliotheekoverzicht';

  @override
  String get analyticsNoLibrariesAvailable =>
      'Er zijn geen bibliotheken beschikbaar.';

  @override
  String get analyticsLibraryShare => 'Aandeel items per bibliotheek';

  @override
  String get analyticsTopRating => 'Meest voorkomende beoordeling';

  @override
  String get analyticsTypicalRuntime => 'Gebruikelijke speelduur';

  @override
  String analyticsShareOfItems(String percent) {
    return '$percent% van de items';
  }

  @override
  String get adminServerAdministrationTitle => 'Serverbeheer';

  @override
  String get adminServerPathData => 'Gegevens';

  @override
  String get adminServerPathImageCache => 'Afbeeldingscache';

  @override
  String get adminServerPathCache => 'Cache';

  @override
  String get adminServerPathLogs => 'Logboeken';

  @override
  String get adminServerPathMetadata => 'Metagegevens';

  @override
  String get adminServerPathTranscode => 'Transcodering';

  @override
  String get adminServerPathWeb => 'Web';

  @override
  String get adminNoServerPathsReturned =>
      'Deze server heeft geen serverpaden teruggegeven.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% gebruikt';
  }

  @override
  String get userActivity => 'Gebruikersactiviteit';

  @override
  String get systemEvents => 'Systeemgebeurtenissen';

  @override
  String get needsAttention => 'Vereist aandacht';

  @override
  String get homeVideos => 'Thuisvideo\'s';

  @override
  String get mixedContent => 'Gemengde inhoud';

  @override
  String get homeVideosAndPhotos => 'Thuisvideo\'s en foto\'s';

  @override
  String get mixedMoviesAndShows => 'Gemengde films en series';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'Geen opnames gevonden';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return 'Geen afbeeldingspagina\'s gevonden in het .$extension-archief.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'Ingesloten renderer mislukt ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'EPUB-renderer mislukt ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'Lokaal bestand voor de lezer ontbreekt: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return 'HTTP $status bij het openen van boekgegevens van $uri';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'Geen leesbaar boekeindpunt beschikbaar';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'Niet-ondersteund striparchiefformaat: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'De plug-in voor CBR-extractie is niet beschikbaar op dit platform.';

  @override
  String get failedToExtractCbrArchive =>
      'Kan het .cbr-archief niet uitpakken.';

  @override
  String get cb7ExtractionUnavailable =>
      'CB7-extractie is niet beschikbaar op dit platform.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'De plug-in voor CB7-extractie is niet beschikbaar op dit platform.';

  @override
  String get autoHdrSwitching => 'Automatisch schakelen naar HDR';

  @override
  String get autoHdrSwitchingDescription =>
      'Schakel HDR automatisch in bij het afspelen van HDR-video en herstel de weergavemodus bij het afsluiten.';

  @override
  String get whenFullscreen => 'In volledig scherm';

  @override
  String get changeArtwork => 'Afbeelding wijzigen';

  @override
  String get missing => 'Ontbreekt';

  @override
  String get clearAllArtworkButton => 'Alle afbeeldingen wissen?';

  @override
  String get clearAllArtworkWarning =>
      'Weet u zeker dat u alle gedownloade afbeeldingen wilt wissen?';

  @override
  String get confirmClear => 'Wissen bevestigen';

  @override
  String confirmClearMessage(String itemType) {
    return 'Weet u zeker dat u deze $itemType wilt wissen?';
  }

  @override
  String get uploadButton => 'Uploaden?';

  @override
  String get resolutionLabel => 'Resolutie: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'Alleen afbeeldingen in de interfacetaal tonen';

  @override
  String get confirmClearAll => 'Alles wissen bevestigen';

  @override
  String get imageUploadSuccess => 'Afbeelding is geüpload!';

  @override
  String imageUploadFailed(String error) {
    return 'Kan afbeelding niet uploaden: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'Kan afbeelding niet instellen: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'Kan afbeelding niet verwijderen: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'Kan niet alle afbeeldingen wissen: $error';
  }

  @override
  String get yes => 'Ja';

  @override
  String get posterCategory => 'Poster';

  @override
  String get backdropsCategory => 'Achtergronden';

  @override
  String get bannerCategory => 'Banner';

  @override
  String get logoCategory => 'Logo';

  @override
  String get thumbnailCategory => 'Miniatuur';

  @override
  String get artCategory => 'Illustratie';

  @override
  String get discArtCategory => 'Schijfillustratie';

  @override
  String get screenshotCategory => 'Schermafbeelding';

  @override
  String get boxCoverCategory => 'Voorkant doos';

  @override
  String get boxRearCoverCategory => 'Achterkant doos';

  @override
  String get menuArtCategory => 'Menu-illustratie';

  @override
  String get confirmItemPoster => 'poster';

  @override
  String get confirmItemBackdrop => 'achtergrond';

  @override
  String get confirmItemBanner => 'banner';

  @override
  String get confirmItemLogo => 'logo';

  @override
  String get confirmItemThumbnail => 'miniatuur';

  @override
  String get confirmItemArt => 'illustratie';

  @override
  String get confirmItemDiscArt => 'schijfillustratie';

  @override
  String get confirmItemScreenshot => 'schermafbeelding';

  @override
  String get confirmItemBoxCover => 'voorkant van de doos';

  @override
  String get confirmItemBoxRearCover => 'achterkant van de doos';

  @override
  String get confirmItemMenuArt => 'menu-illustratie';

  @override
  String get resolutionAll => 'Alle';

  @override
  String get resolutionHigh => 'Hoog (1080p+)';

  @override
  String get resolutionMedium => 'Gemiddeld (720p)';

  @override
  String get resolutionLow => 'Laag (<720p)';

  @override
  String get sources => 'Bronnen';

  @override
  String get audiobookChapters => 'Hoofdstukken';

  @override
  String get audiobookBookmarks => 'Bladwijzers';

  @override
  String get audiobookNotes => 'Notities';

  @override
  String get audiobookQueue => 'Wachtrij';

  @override
  String get audiobookTimeline => 'Tijdlijn';

  @override
  String get audiobookTimelineEmpty => 'De tijdlijn is leeg';

  @override
  String get audiobookFocusedTimeline => 'Gerichte tijdlijn';

  @override
  String get audiobookFullTimeline => 'Volledige tijdlijn';

  @override
  String get audiobookExportBookmarks => 'Bladwijzers exporteren';

  @override
  String get audiobookExportNotes => 'Notities exporteren';

  @override
  String get audiobookExportAll => 'Alles exporteren';

  @override
  String audiobookExportSuccess(String path) {
    return 'Geëxporteerd naar $path';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'Exporteren mislukt: $error';
  }

  @override
  String get audiobookLyrics => 'Songteksten';

  @override
  String get audiobookAddBookmark => 'Bladwijzer toevoegen';

  @override
  String get audiobookAddNote => 'Notitie toevoegen';

  @override
  String get audiobookEditNote => 'Notitie bewerken';

  @override
  String get audiobookNoteHint => 'Schrijf een notitie voor dit moment';

  @override
  String get audiobookSleepTimer => 'Slaaptimer';

  @override
  String get audiobookSleepOff => 'Uit';

  @override
  String get audiobookSleepEndOfChapter => 'Einde van hoofdstuk';

  @override
  String get audiobookSleepCustom => 'Aangepast';

  @override
  String audiobookSleepRemaining(String remaining) {
    return 'Nog $remaining';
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
  String get audiobookPlaybackSpeed => 'Afspeelsnelheid';

  @override
  String get audiobookRemainingTime => 'Resterend';

  @override
  String get audiobookElapsedTime => 'Verstreken';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return '${seconds}s terug';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return '${seconds}s vooruit';
  }

  @override
  String get audiobookPreviousChapter => 'Vorig hoofdstuk';

  @override
  String get audiobookNextChapter => 'Volgend hoofdstuk';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'Hoofdstuk $current van $total';
  }

  @override
  String get audiobookNoChapters => 'Geen hoofdstukken';

  @override
  String get audiobookNoBookmarks => 'Nog geen bladwijzers';

  @override
  String get audiobookNoNotes => 'Nog geen notities';

  @override
  String audiobookBookmarkAdded(String position) {
    return 'Bladwijzer toegevoegd bij $position';
  }

  @override
  String get audiobookSpeedReset => 'Terugzetten naar 1.0x';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'Opslaan';

  @override
  String get audiobookCancel => 'Annuleren';

  @override
  String get audiobookDelete => 'Verwijderen';

  @override
  String get subtitlePreferencesDescription =>
      'Wijzig ondertitelmodi, standaardtalen, weergave en renderopties.';

  @override
  String get subtitleRendering => 'Ondertitelweergave';

  @override
  String get displayOptions => 'Weergaveopties';

  @override
  String get releaseDateAscending => 'Releasedatum (oplopend)';

  @override
  String get releaseDateDescending => 'Releasedatum (aflopend)';

  @override
  String get groupContributions => 'Bijdragen groeperen';

  @override
  String get groupMultipleRoles => 'Meerdere rollen groeperen';

  @override
  String get libraryWriteAccessWarningTitle =>
      'Waarschuwing over schrijftoegang tot bibliotheek';

  @override
  String get libraryWriteAccessHowToFix => 'Zo lost u dit op:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. Geef de Jellyfin-servicegebruiker (bijv. jellyfin of Docker PUID/PGID) schrijfrechten voor de mappen van uw mediabibliotheek op de server.\n\n2. Of ga naar uw Jellyfin-dashboard -> Bibliotheken, bewerk deze bibliotheek en schakel \'Save artwork into media folders\' uit om afbeeldingen op te slaan in de interne database van Jellyfin.';

  @override
  String get dismiss => 'Sluiten';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'Uw bibliotheek \"$libraryName\" is ingesteld om afbeeldingen rechtstreeks in de mediamappen op te slaan (\'Save artwork into media folders\' staat aan). Jellyfin heeft de schrijftoegang echter getest en heeft geen toestemming om bestanden naar deze map te schrijven:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Het lijkt erop dat Jellyfin de afbeelding niet heeft kunnen bijwerken. Uw bibliotheek is ingesteld om afbeeldingen rechtstreeks in de mediamappen op te slaan (\'Save artwork into media folders\' staat aan). Deze fout treedt meestal op wanneer het Jellyfin-serverproces geen toestemming heeft om bestanden naar uw mediamappen te schrijven.';

  @override
  String get replay => 'Opnieuw afspelen';

  @override
  String get fileInformation => 'Bestandsinformatie';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'Grootte: $size  •  Formaat: $format';
  }

  @override
  String dateCreatedFormat(Object date) {
    return 'Datum toegevoegd: $date';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'Alle ($count) audiotracks tonen';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'Alle ($count) ondertiteltracks tonen';
  }

  @override
  String get checkingDirectPlay => 'Direct Play-mogelijkheid controleren...';

  @override
  String get directPlayCapabilityLabel => 'Direct Play-mogelijkheid: ';

  @override
  String get forced => 'Geforceerd';

  @override
  String get transcodeContainerNotSupported =>
      'Het containerformaat wordt niet ondersteund door de speler.';

  @override
  String get transcodeVideoCodecNotSupported =>
      'De videocodec wordt niet ondersteund.';

  @override
  String get transcodeAudioCodecNotSupported =>
      'De audiocodec wordt niet ondersteund.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'Het ondertitelformaat wordt niet ondersteund (moet worden ingebrand).';

  @override
  String get transcodeAudioProfileNotSupported =>
      'Het audioprofiel wordt niet ondersteund.';

  @override
  String get transcodeVideoProfileNotSupported =>
      'Het videoprofiel wordt niet ondersteund.';

  @override
  String get transcodeVideoLevelNotSupported =>
      'Het videoniveau wordt niet ondersteund.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'De videoresolutie wordt niet ondersteund door dit apparaat.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'De videobitdiepte wordt niet ondersteund.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'De videoframerate wordt niet ondersteund.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'De bitsnelheid van het bestand overschrijdt de streaminglimiet van de speler.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'De videobitsnelheid overschrijdt de streaminglimiet.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'De audiobitsnelheid overschrijdt de streaminglimiet.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'Het aantal audiokanalen wordt niet ondersteund.';

  @override
  String transcodeAudioCodecWithCodec(String codec) {
    return 'Audiocodec ($codec) wordt niet direct ondersteund.';
  }

  @override
  String transcodeAudioCodecHintPassthrough(String codec) {
    return 'Tip: Als je audioreceiver of soundbar $codec ondersteunt, schakel dan audio-passthrough in bij de audio-instellingen.';
  }

  @override
  String transcodeAudioChannelsExceeded(int channels) {
    return 'Aantal audiokanalen (${channels}ch) overschrijdt de limiet van de speler.';
  }

  @override
  String get transcodeAudioChannelsHint =>
      'Tip: Pas \'Max. audiokanalen\' of meerkanaals downmixing aan bij de audio-instellingen.';

  @override
  String get transcodeSubtitleBurnInAssDisabled =>
      'ASS/SSA-ondertiteling vereist transcodering omdat direct afspelen is uitgeschakeld.';

  @override
  String get transcodeSubtitleBurnInAssHint =>
      'Tip: Schakel \'ASS/SSA direct afspelen\' in bij de afspeelinstellingen om direct af te spelen zonder te transcoderen.';

  @override
  String get transcodeSubtitleBurnInPgsDisabled =>
      'PGS-ondertiteling vereist transcodering omdat direct afspelen is uitgeschakeld.';

  @override
  String get transcodeSubtitleBurnInPgsHint =>
      'Tip: Schakel \'PGS direct afspelen\' in bij de afspeelinstellingen om direct af te spelen zonder te transcoderen.';

  @override
  String transcodeSubtitleNotSupportedWithCodec(String codec) {
    return 'Ondertitelingsformaat ($codec) wordt niet direct ondersteund en moet worden ingebrand.';
  }

  @override
  String transcodeBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'De bestandsbitrate ($fileBitrate) overschrijdt de ingestelde streaminglimiet ($maxBitrate).';
  }

  @override
  String transcodeServerBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'De bitrate van het bestand ($fileBitrate) is hoger dan de streaminglimiet van de server ($maxBitrate).';
  }

  @override
  String get transcodeBitrateHint =>
      'Tip: Verhoog \'Max. streamingbitrate\' in de afspeelinstellingen om direct streamen toe te staan.';

  @override
  String get transcodeResolutionHint =>
      'Tip: Verhoog \'Maximale resolutie\' in de afspeelinstellingen om direct streamen toe te staan.';

  @override
  String get transcodeVideoRangeNotSupported =>
      'Het dynamisch bereik van de video (bijv. Dolby Vision / HDR) wordt niet ondersteund door dit scherm.';

  @override
  String get transcodeDolbyVisionProfile7ElDisabled =>
      'Direct afspelen van de verbeterlaag van Dolby Vision Profile 7 is uitgeschakeld.';

  @override
  String get transcodeDolbyVisionProfile7ElHint =>
      'Tip: Schakel \'Dolby Vision Profile 7 direct afspelen\' in bij de afspeelinstellingen als je scherm dit ondersteunt.';

  @override
  String get transcodeDolbyVisionFallbackPreferenceTranscode =>
      'Volgens de gebruikersinstellingen heeft transcodering de voorkeur als terugvaloptie voor Dolby Vision.';

  @override
  String get transcodeDolbyVisionFallbackHint =>
      'Tip: Zet \'Dolby Vision-terugvaloptie\' op \'Afspelen als HDR10\' in de afspeelinstellingen om transcodering te voorkomen.';

  @override
  String get transcodeDisplayReportsNoHdr =>
      'Het aangesloten scherm meldt geen ondersteuning voor HDR of Dolby Vision.';

  @override
  String get transcodeDisplayLacksHdr10ForFallback =>
      'Het aangesloten scherm ondersteunt geen HDR10, wat nodig is als terugvaloptie voor Dolby Vision.';

  @override
  String get transcodeAudioSampleRateNotSupported =>
      'Audiosamplerate wordt niet ondersteund.';

  @override
  String get transcodeAudioBitDepthNotSupported =>
      'Audiobitdiepte wordt niet ondersteund.';

  @override
  String get transcodeRefFramesNotSupported =>
      'Het aantal referentieframes van de video overschrijdt de limieten van de speler.';

  @override
  String get transcodeAnamorphicVideoNotSupported =>
      'Anamorfe video wordt niet ondersteund.';

  @override
  String get transcodeInterlacedVideoNotSupported =>
      'Interlaced video wordt niet ondersteund.';

  @override
  String get transcodeSecondaryAudioNotSupported =>
      'Secundaire audiostream moet worden getranscodeerd.';

  @override
  String get transcodeDirectPlayError =>
      'Direct afspelen wordt niet ondersteund voor dit mediaformaat.';

  @override
  String get sortServerOrder => 'Servervolgorde';

  @override
  String get sortAlphabetical => 'Alfabetisch';

  @override
  String get sortReleaseAscending => 'Releasevolgorde (oplopend)';

  @override
  String get sortReleaseDescending => 'Releasevolgorde (aflopend)';

  @override
  String get sortCustomDragDrop => 'Aangepast (slepen en neerzetten)';

  @override
  String sortCurrent(String option) {
    return 'Sorteren: $option';
  }

  @override
  String get playlistSortOptions => 'Sorteeropties voor afspeellijst';

  @override
  String playlistSortPill(String sort) {
    return 'Sorteren: $sort';
  }

  @override
  String playlistFilterPill(String filter) {
    return 'Filter: $filter';
  }

  @override
  String get resetSort => 'Sortering herstellen';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'S$season:A$episode opnieuw kijken';
  }

  @override
  String get rewatchPlaylist => 'Afspeellijst opnieuw kijken';

  @override
  String get noSubtitlesFound => 'Geen ondertitels gevonden.';

  @override
  String get adminControls => 'Beheerdersopties';

  @override
  String get impellerRendering => 'Rendering-engine (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller is de moderne GPU-renderer van Flutter voor vloeiendere animaties en minder haperingen. Op sommige tv-boxen en oudere GPU\'s kan dit glitches of zwarte video veroorzaken; zet het dan Uit. Automatisch kiest de beste standaardinstelling voor uw apparaat. Start Moonfin opnieuw op om de wijziging toe te passen.';

  @override
  String get impellerAuto => 'Automatisch';

  @override
  String get impellerOn => 'Aan';

  @override
  String get impellerOff => 'Uit';

  @override
  String get impellerRestartTitle => 'Opnieuw opstarten vereist';

  @override
  String get impellerRestartMessage =>
      'Moonfin moet opnieuw worden opgestart om de rendering-engine te wijzigen. Sluit de app nu en open hem daarna opnieuw om de wijziging toe te passen.';

  @override
  String get impellerCloseNow => 'App nu sluiten';

  @override
  String get adminRefreshLibrary => 'Bibliotheek vernieuwen';

  @override
  String get adminRefreshAllLibraries => 'Alle bibliotheken vernieuwen';

  @override
  String get adminRepoSortDateOldest => 'Datum toegevoegd (oudste eerst)';

  @override
  String get adminRepoSortDateNewest => 'Datum toegevoegd (nieuwste eerst)';

  @override
  String get adminRepoSortNameAsc => 'Alfabetisch (A tot Z)';

  @override
  String get adminRepoSortNameDesc => 'Alfabetisch (Z tot A)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'Serveranalyses laden... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'Gelijk aan bron';

  @override
  String get imdbTop250Movies => 'IMDb Top 250 films';

  @override
  String get imdbTop250TvShows => 'IMDb Top 250 series';

  @override
  String get imdbMostPopularMovies => 'IMDb populairste films';

  @override
  String get imdbMostPopularTvShows => 'IMDb populairste series';

  @override
  String get imdbLowestRatedMovies => 'IMDb laagst beoordeelde films';

  @override
  String get imdbTopEnglishMovies => 'IMDb best beoordeelde Engelstalige films';

  @override
  String get addToWatchlist => 'Voeg aan kijklijst toe';

  @override
  String get removeFromWatchlist => 'Verwijder van kijklijst';

  @override
  String get watchlistUpdateFailed => 'Kon de kijklijst niet updaten';

  @override
  String get adminSearchParameters => 'Zoek in parameters';

  @override
  String get adminCurrentMetadata => 'Huidige metadata';

  @override
  String get adminLabelYear => 'Jaar';

  @override
  String get adminReplaceImages => 'Verander bestaande afbeeldingen';

  @override
  String get adminBackToSearch => 'Terug naar zoektermen';

  @override
  String get grouping => 'Groeperen';

  @override
  String get groupByType => 'Groepeer per type';

  @override
  String get playlistTypes => 'Playlisttypes';

  @override
  String get playlistTypeVideo => 'Video';

  @override
  String get playlistTypeMusicVideo => 'Muziekvideo';

  @override
  String get playlistTypeAudio => 'Audio (Muziek)';

  @override
  String get playlistTypeAudiobook => 'Luisterboek';

  @override
  String get playlistTypeBook => 'Boek';

  @override
  String get playlistTypePhoto => 'Foto';

  @override
  String get playlistTypeMixed => 'Verschillend';

  @override
  String get videoPlaylistsSection => 'Videoafspeellijst';

  @override
  String get musicVideoPlaylistsSection => 'Muziekvideo-afspeellijsten';

  @override
  String get audioPlaylistsSection => 'Audioafspeellijst';

  @override
  String get audiobookPlaylistsSection => 'Luisterboekafspeellijst';

  @override
  String get bookPlaylistsSection => 'Boekafspeellijst';

  @override
  String get photoPlaylistsSection => 'Fotoafspeellijst';

  @override
  String get mixedPlaylistsSection => 'Algemene afspeellijst';

  @override
  String get currentTime => 'Huidige tijd';

  @override
  String get playbackTimeDisplay => 'Tijd voortgangsbalk';

  @override
  String get settingsPlaybackTimeDisplayDescription =>
      'Kies wat voor tijdsaanduiding staat naast de voortgangsbalk.';

  @override
  String get playbackTimeTotal => 'Totale speelduur';

  @override
  String get playbackTimeRemaining => 'Resterende tijd';

  @override
  String get playbackTimeEndsAt => 'Eindigt om';

  @override
  String get playbackTimeElapsed => 'Afgespeelde tijd';

  @override
  String get playbackTimeVideoSection => 'Videospeler';

  @override
  String get playbackTimeMusicSection => 'Muziekspeler';

  @override
  String get playbackTimeSlotDescription =>
      'Kies wat hier te zien is, of verberg het.';

  @override
  String get playbackTimeAboveBarLeft => 'Boven balk, links';

  @override
  String get playbackTimeAboveBarCenter => 'Boven balk, in het midden';

  @override
  String get playbackTimeAboveBarRight => 'Boven balk, rechts';

  @override
  String get playbackTimeBelowBarLeft => 'Onder balk, links';

  @override
  String get playbackTimeBelowBarCenter => 'Onder balk, in het midden';

  @override
  String get playbackTimeBelowBarRight => 'Onder balk, rechts';

  @override
  String get settingsMusicPlaybackTimeDescription =>
      'Kies wat rechts te zien is van de voortgangsbalk bij muziek.';

  @override
  String get groupByTitle => 'Groepeer op';

  @override
  String get groupByDecade => 'Decennium (jaar)';

  @override
  String get groupByParentalRating => 'Kijkwijzer';

  @override
  String get groupByStudio => 'Studio';

  @override
  String get showAlphabeticalFilters => 'Laat alfabet zien';

  @override
  String get libraryFolderView => 'Mapweergave';

  @override
  String get personalRatingStyle => 'Persoonlijke beoordelingsstijl';

  @override
  String get personalRatingThumbs => 'Vind ik (niet) leuk';

  @override
  String get personalRatingStars => '5 sterren';

  @override
  String get personalRatingNumeric => 'Getalscore tot 10';

  @override
  String get personalRatingIntervals => 'Beoordelingsstappen';

  @override
  String get personalRatingIntervalWhole => 'Heel (1)';

  @override
  String get personalRatingIntervalHalf => 'Half (0,5)';

  @override
  String get personalRatingIntervalQuarter => 'Kwart (0,25)';

  @override
  String get rate => 'Beoordeel';

  @override
  String get like => 'Vind ik leuk';

  @override
  String get dislike => 'Vind ik niet leuk';

  @override
  String get personalRatingClear => 'Haal beoordeling weg';

  @override
  String get personalRatingRated => 'Beoordeeld';

  @override
  String get personalRatingMine => 'Mijn score';

  @override
  String get personalRatingSaveFailed => 'Kon de beoordeling niet opslaan';

  @override
  String get increase => 'Verhoog';

  @override
  String get decrease => 'Verlaag';

  @override
  String personalRatingOutOfTen(String rating) {
    return '$rating / 10';
  }

  @override
  String personalRatingOutOfFive(String rating) {
    return '$rating / 5';
  }

  @override
  String get filterInProgress => 'Bezig';

  @override
  String get filterUnreleased => 'Onuitgebracht';

  @override
  String get filterTrailers => 'Trailers';

  @override
  String get filterExtras => 'Extra\'s';

  @override
  String get filterThemeSongs => 'Themaliedjes';

  @override
  String get filterThemeVideos => 'Themavideo\'s';

  @override
  String get source => 'Bron';

  @override
  String get years => 'Jaren';

  @override
  String get audioLanguage => 'Audiotaal';

  @override
  String get subtitleLanguage => 'Ondertiteltaal';

  @override
  String get clearFilters => 'Wis filters';

  @override
  String get seerrShortcutsRow => 'Seerr bladeren';

  @override
  String get seerrReleased => 'Uitgebracht';

  @override
  String get seerrMinRating => 'Minimale beoordeling';

  @override
  String get seerrMinVotes => 'Minimale stemmen';

  @override
  String get seerrOriginalLanguage => 'Oorspronkelijke taal';

  @override
  String get seerrRuntime => 'Looptijd';

  @override
  String get seerrStatusReturning => 'Terugkerend';

  @override
  String get seerrStatusPlanned => 'Gepland';

  @override
  String get seerrStatusInProduction => 'In productie';

  @override
  String get seerrStatusCanceled => 'Geannuleerd';

  @override
  String get seerrStatusPilot => 'Pilot';

  @override
  String seerrReleasedDecade(int year) {
    return '${year}s';
  }

  @override
  String seerrReleasedBefore(int year) {
    return 'Before $year';
  }

  @override
  String seerrMinimumValue(int value) {
    return '$value+';
  }

  @override
  String seerrRuntimeUnder(String duration) {
    return 'Under $duration';
  }

  @override
  String seerrRuntimeBetween(String from, String to) {
    return '$from to $to';
  }

  @override
  String seerrRuntimeOver(String duration) {
    return 'Over $duration';
  }

  @override
  String get subtitleHdrSeparate => 'Aparte HDR-stijl';

  @override
  String get subtitleHdrSeparateSubtitle =>
      'Wit is in HDR veel feller dan in SDR, dus een minder felle stijl voorkomt verblinding';

  @override
  String get subtitleBold => 'Vette tekst';

  @override
  String get subtitleStrokeWidth => 'Dikte tekstomlijning';

  @override
  String get subtitleFont => 'Lettertype';

  @override
  String get subtitleFontDescription =>
      'Lettertypen worden de eerste keer dat je ze kiest gedownload via Google Fonts';

  @override
  String subtitleFontDownloadFailed(String font) {
    return 'Kan $font niet downloaden';
  }

  @override
  String get subtitleShadow => 'Tekstschaduw';

  @override
  String get subtitleShadowIntensity => 'Schaduwintensiteit';

  @override
  String get subtitleShadowOffset => 'Schaduwafstand';

  @override
  String get subtitleShadowBlur => 'Schaduwvervaging';

  @override
  String get scrollSensitivity => 'Scrollgevoeligheid';

  @override
  String get scrollSensitivitySubtitle =>
      'Hoe ver één tik van het muiswiel scrolt';

  @override
  String get mediaDetailsAndSpoilers => 'Mediadetails en spoilers';

  @override
  String get openTrailersExternally => 'Open trailers in externe app';

  @override
  String get openTrailersExternallySubtitle =>
      'Trailers worden geopend in de YouTube-app of browser in plaats van in de ingebouwde speler';

  @override
  String get hideDetailsMediaDescription =>
      'Verberg de mediabeschrijving op de detailpagina';

  @override
  String get hideDetailsMediaDescriptionSubtitle =>
      'Verberg de beschrijving van de film of aflevering.';

  @override
  String get toggleMediaDescriptionVisibility =>
      'Mediabeschrijvingen tonen of verbergen';

  @override
  String get toggleMediaDescriptionVisibilityDescription =>
      'Verberg mediabeschrijvingen op verschillende detailpagina\'s.';

  @override
  String get mediaDescriptionVisibilityTitle =>
      'Zichtbaarheid van mediabeschrijvingen';

  @override
  String get hideMediaDescriptionMovie => 'Filmpagina\'s';

  @override
  String get hideMediaDescriptionMovieSubtitle =>
      'Beschrijvingen verbergen op detailpagina\'s van films';

  @override
  String get hideMediaDescriptionShow => 'Seriepagina\'s';

  @override
  String get hideMediaDescriptionShowSubtitle =>
      'Beschrijvingen verbergen op detailpagina\'s van tv-series';

  @override
  String get hideMediaDescriptionSeason => 'Seizoenspagina\'s';

  @override
  String get hideMediaDescriptionSeasonSubtitle =>
      'Beschrijvingen verbergen op detailpagina\'s van seizoenen';

  @override
  String get hideMediaDescriptionEpisode => 'Afleveringspagina\'s';

  @override
  String get hideMediaDescriptionEpisodeSubtitle =>
      'Beschrijvingen verbergen op detailpagina\'s van afleveringen, in afleveringslijsten van seizoenen en in het spelerspaneel';

  @override
  String get hideMediaDescriptionBoxSet => 'Collectiepagina\'s';

  @override
  String get hideMediaDescriptionBoxSetSubtitle =>
      'Beschrijvingen verbergen op collectie- en boxsetpagina\'s';

  @override
  String get detailUseSeriesThumbnails =>
      'Gebruik serieminiaturen op de detailpagina';

  @override
  String get detailUseSeriesThumbnailsSubtitle =>
      'Vervang alle miniaturen op de klassieke detailpagina door de serieminiatuur';

  @override
  String get minimalistEpisodeDetails => 'Afleveringsdetails (Minimalistisch)';

  @override
  String get minimalistEpisodeDetailsSubtitle =>
      'Toon de beschrijving, duur en voortgang van elke aflevering op de afleveringskaarten in Minimalistisch.';

  @override
  String get hideHomeMediaDescription =>
      'Verberg de mediabeschrijving op de detailpagina';

  @override
  String get hideHomeMediaDescriptionSubtitle =>
      'Verberg de beschrijving van de film of aflevering.';

  @override
  String get hideHomeWatchProgress => 'Kijkvoortgang verbergen';

  @override
  String get hideHomeWatchProgressSubtitle =>
      'Verberg de voortgangsbalk op posters van titels waar je aan bent begonnen.';

  @override
  String get hideHomeUnwatchedCount => 'Aantal niet-bekeken items verbergen';

  @override
  String get hideHomeUnwatchedCountSubtitle =>
      'Verberg de badge die toont hoeveel afleveringen je nog moet kijken.';

  @override
  String get continueWatchingAndNextUpHeader =>
      'Doorgaan met kijken en Volgende';

  @override
  String get setupSkip => 'Setup overslaan';

  @override
  String get setupNavbarQuestion => 'Waar moet de navigatie heen?';

  @override
  String get setupMediaBarQuestion =>
      'Hoe moet de bovenkant van je Home-scherm eruitzien?';

  @override
  String get setupHomeRowsQuestion => 'Hoe moeten uw rijen eruit zien?';

  @override
  String get setupDetailQuestion =>
      'Hoe moet een film of serie eruitzien als je deze opent?';

  @override
  String get setupTourQuestion => 'Alles is ingesteld. Dit zit er nog meer in.';

  @override
  String get setupPlaybackLanguages => 'Afspeeltalen';

  @override
  String get setupOptional => 'Optioneel';

  @override
  String get setupStyleClassic => 'Klassiek';

  @override
  String get setupStyleModern => 'Modern';

  @override
  String get setupRowsClassicHint =>
      'Compact. Meer rijen tegelijk op het scherm.';

  @override
  String get setupRowsModernHint => 'Grotere kaarten met titels eronder.';

  @override
  String get setupRowsCarouselHint =>
      'Posters met een groot detailpaneel eronder.';

  @override
  String get setupDetailClassicHint => 'Alles gecentreerd in een stapel.';

  @override
  String get setupDetailModernHint =>
      'Filmisch, met tabbladen voor cast en extra\'s.';

  @override
  String get setupStyleSpotlight => 'Spotlight';

  @override
  String get setupDetailSpotlightHint =>
      'Hoofdafbeelding voorop, met pop-upkaarten voor cast en extra\'s.';

  @override
  String get setupStyleNouveau => 'Nouveau';

  @override
  String get setupDetailNouveauHint =>
      'Volledig scherm, met secties onder elkaar in plaats van tabbladen.';

  @override
  String get setupStyleMinimalist => 'Minimalistisch';

  @override
  String get setupDetailMinimalistHint =>
      'Artwork, één afspeelknop en de afleveringen.';

  @override
  String get setupStyleStage => 'Stage';

  @override
  String get setupDetailStageHint =>
      'De poster op de voorgrond, met de afspeelknop eronder en de details ernaast.';

  @override
  String get setupStylePremiere => 'Première';

  @override
  String get setupDetailPremiereHint =>
      'De titel gecentreerd op een schermvullende achtergrond, met de rest verder naar beneden.';

  @override
  String get setupStyleQuickLook => 'Snelle weergave';

  @override
  String get setupDetailQuickLookHint =>
      'Een paneel over je huidige scherm met afspelen en de basisgegevens, en de volledige pagina op één druk afstand.';

  @override
  String get setupStyleFrost => 'Matglas';

  @override
  String get setupDetailFrostHint =>
      'De titel in een glazen kader op de vervaagde afbeelding, met tabbladen onder de knoppen.';

  @override
  String get setupStyleMarquee => 'Marquee';

  @override
  String get setupDetailMarqueeHint =>
      'Verlichte tabbladen boven de titel, een ticket om af te spelen en elk onderdeel van de pagina op een eigen tabblad.';

  @override
  String get marqueeNowShowing => 'Nu te zien';

  @override
  String get marqueeDirectorsWriters => 'Regisseurs en scenaristen';

  @override
  String get marqueePartOf => 'Onderdeel van';

  @override
  String marqueeEpisodeNumber(int episode) {
    return 'A$episode';
  }

  @override
  String marqueeEpisodeRange(int first, int last) {
    return 'E$first-$last';
  }

  @override
  String get marqueeDirectPlayYes => 'Direct afspelen op dit apparaat';

  @override
  String get marqueeEpisodeDetails => 'Afleveringsdetails';

  @override
  String get marqueeOpenSeason => 'Seizoen openen';

  @override
  String get marqueeNowReading => 'Nu aan het lezen';

  @override
  String marqueeSeriesBook(String series, int number) {
    return '$series, boek $number';
  }

  @override
  String marqueeChapterOf(int number, int count) {
    return 'Hoofdstuk $number van $count';
  }

  @override
  String get marqueePerson => 'Persoon';

  @override
  String marqueeInTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'In $count titels',
      one: 'In 1 titel',
    );
    return '$_temp0';
  }

  @override
  String get marqueeComingSoon => 'Binnenkort';

  @override
  String get marqueeNotInLibrary => 'Niet in je bibliotheek';

  @override
  String marqueeRequestedOn(String date) {
    return 'Aangevraagd op $date';
  }

  @override
  String get marqueeArtist => 'Artiest';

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
    return '$position van $count';
  }

  @override
  String marqueeInLibrary(int count) {
    return '$count in je bibliotheek';
  }

  @override
  String get marqueeDirectPlayNo => 'Transcodering op dit apparaat';

  @override
  String get setupNavbarStyleQuestion => 'Hoe moet de onderste balk eruitzien?';

  @override
  String get setupTopNavbarStyleQuestion => 'Hoe moet de bovenbalk eruitzien?';

  @override
  String get setupSidebarStyleQuestion => 'Hoe moet de zijbalk eruitzien?';

  @override
  String get setupNavbarStyleDockHint =>
      'Een zwevende, pilvormige balk met labels onder elk tabblad.';

  @override
  String get setupNavbarStyleSplitHint =>
      'Zoeken krijgt een eigen knop en de balk wordt kleiner tijdens het scrollen.';

  @override
  String get setupNavbarStyleStripHint =>
      'Een balk over de volledige breedte langs de onderrand.';

  @override
  String get setupPickALook => 'Kies een look';

  @override
  String get setupTourMoreHeader => 'Er is meer onder Instellingen';

  @override
  String get setupTourBulletRequests => 'Seerr-aanvragen';

  @override
  String get setupTourBulletThemes => 'Aangepaste thema\'s';

  @override
  String get setupTourBulletDownloads => 'Offline downloads';

  @override
  String get setupTourBulletMore => 'En nog veel meer';

  @override
  String setupStepOf(int current, int total) {
    return 'Stap $current van $total';
  }

  @override
  String get setupCurrent => 'Huidig';

  @override
  String get setupMoonbaseTitle => 'Voeg Moonbase toe aan je server';

  @override
  String get setupMoonbaseHint =>
      'Een gratis serverplug-in die meer van Moonfin ontgrendelt';

  @override
  String get setupMoonbaseIntro =>
      'Moonbase is gratis en draait op je server. Hiermee krijgt Moonfin:';

  @override
  String get setupMoonbaseAskAdmin =>
      'Alleen een serverbeheerder kan dit installeren. Stuur diegene deze link.';

  @override
  String get setupMoonbaseManualSteps =>
      'Voor de installatie zijn een paar stappen op je server nodig. Je vindt ze allemaal via deze link.';

  @override
  String get setupMoonbaseInstalling => 'Moonbase installeren...';

  @override
  String get setupMoonbaseInstalled =>
      'Moonbase is geïnstalleerd. De plug-in wordt actief zodra de server opnieuw opstart, waardoor alles wat nu wordt afgespeeld stopt.';

  @override
  String get setupMoonbaseRestarting =>
      'De server wordt opnieuw opgestart. Moonbase wordt ingeschakeld zodra de server weer online is.';

  @override
  String get moonbaseFeatureSync =>
      'Instellingen gesynchroniseerd op al je apparaten';

  @override
  String get moonbaseFeatureRatings => 'Extra beoordelingen en TMDB-recensies';

  @override
  String get moonbaseFeatureRows => 'Aangepaste rijen uit je favoriete lijsten';

  @override
  String get moonbaseFeatureGames =>
      'Retrogames met gesynchroniseerde opslagbestanden';

  @override
  String get moonbaseFeatureCalendar => 'Een kalender met wat eraan komt';

  @override
  String get moonbaseFeatureCollections =>
      'Je eigen volgorde voor elke collectie';

  @override
  String get moonbaseFeatureMessages => 'Berichten van je serverbeheerder';

  @override
  String setupMoonbaseInstallFailed(String error) {
    return 'Moonbase kon niet worden geïnstalleerd. $error';
  }

  @override
  String get setupTvHint =>
      'Omhoog en omlaag voor voorbeeld · OK om te kiezen · Twee keer Terug om over te slaan';

  @override
  String get setupNavbarTopHint => 'Tabbladen bovenaan het scherm.';

  @override
  String get setupNavbarLeftHint =>
      'Een smalle balk met iconen aan de linkerkant.';

  @override
  String get setupNavbarBottomHint =>
      'Tabbladen langs de onderrand, binnen bereik van je duim.';

  @override
  String get setupMediaBarMoonfinHint =>
      'Groot artwork met de titel, details en beschrijving eroverheen.';

  @override
  String get setupMediaBarMakdHint =>
      'Groot artwork met een groot titellogo als blikvanger.';

  @override
  String get setupMediaBarBookshelfHint =>
      'Titels op een rij als boekruggen, met de uitgelichte titel naar voren gedraaid.';

  @override
  String get setupMediaBarGalleryHint =>
      'De uitgelichte titel uitgevouwen, met de volgende titels ernaast.';

  @override
  String get setupMediaBarBannerHint =>
      'Een lagere banner boven je rijen, zodat er meer op het scherm passen.';

  @override
  String get setupMediaBarAyaHint =>
      'Artwork voorop in een omkaderd paneel, met je rijen direct eronder.';

  @override
  String get setupMediaBarOffHint =>
      'Geen uitgelicht gedeelte. Home opent direct met je rijen.';

  @override
  String get runSetupAgain => 'Voer de installatie opnieuw uit';

  @override
  String get serverMessages => 'Berichten';

  @override
  String get serverMessagesEmpty => 'Nog geen berichten van uw server';

  @override
  String get serverMessagesMarkAllRead => 'Alles als gelezen markeren';

  @override
  String get serverMessagesShowButton => 'Laat berichtenknop zien';

  @override
  String get serverMessagesShowButtonSubtitle =>
      'Voegt een knop toe aan het menu voor berichten van je serverbeheerder';

  @override
  String get showBookDiscoverTab => 'Ontdekken tonen in boekenbibliotheek';

  @override
  String get showBookDiscoverTabDescription =>
      'Bekijk titels van Open Library en LibriVox in je boeken- en luisterboekenbibliotheken';

  @override
  String get bookFoldersAsSeries => 'Boekmappen als series behandelen';

  @override
  String get bookFoldersAsSeriesDescription =>
      'Behandel mappen met boeken als series in plaats van af te gaan op de metadata van losse boeken';

  @override
  String get autoDownloadNewEpisodes =>
      'Nieuwe afleveringen automatisch downloaden';

  @override
  String get autoDownloadStop => 'Automatisch downloaden stoppen';

  @override
  String autoDownloadKeepUnwatchedSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Downloadt nieuwe afleveringen, maximaal $count onbekeken afleveringen tegelijk',
      one: 'Downloadt nieuwe afleveringen, maximaal 1 onbekeken aflevering tegelijk',
      zero: 'Downloadt elke nieuwe aflevering',
    );
    return '$_temp0';
  }

  @override
  String autoDownloadStopSubtitle(String quality) {
    return 'Aan • $quality';
  }

  @override
  String get autoDownloadTranscodedForegroundNote =>
      'Getranscodeerde kwaliteiten worden alleen gedownload zolang Moonfin open is. Originele kwaliteit wordt ook op de achtergrond gedownload.';

  @override
  String get autoDownloadTranscodedRunningNote =>
      'Getranscodeerde downloads kunnen na een onderbreking niet worden hervat en beginnen weer vanaf het begin. Originele kwaliteit kan wel worden hervat.';

  @override
  String get autoDownloadForegroundOnly =>
      'Downloadt alleen zolang Moonfin open is';

  @override
  String get autoDownloadQualityTitle =>
      'Kwaliteit voor automatisch downloaden';

  @override
  String autoDownloadEnabledFor(String title) {
    return 'Automatisch downloaden ingeschakeld voor $title';
  }

  @override
  String autoDownloadStoppedFor(String title) {
    return 'Automatisch downloaden gestopt voor $title';
  }

  @override
  String get smartDownloadsSection => 'Slimme downloads';

  @override
  String get smartDownloadsEnable => 'Volgende afleveringen downloaden';

  @override
  String get smartDownloadsEnableDescription =>
      'Zodra je op een apparaat een aflevering hebt afgekeken, downloadt Moonfin de volgende. Afleveringen die Moonfin downloadt, worden na het bekijken verwijderd.';

  @override
  String get smartDownloadsKeepReady => 'Aantal te bewaren afleveringen';

  @override
  String smartDownloadsKeepReadySubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Houdt de volgende $count afleveringen gedownload',
      one: 'Houdt de volgende aflevering gedownload',
    );
    return '$_temp0';
  }

  @override
  String get smartDownloadsKeepReadyLowered =>
      'Al gedownloade afleveringen blijven op je apparaat staan. Het nieuwe aantal geldt voor toekomstige downloads.';

  @override
  String get autoDownloadSection => 'Automatische downloads';

  @override
  String get autoDownloadEnable => 'Automatisch downloaden inschakelen';

  @override
  String get autoDownloadEnableSubtitle =>
      'Downloadt nieuwe afleveringen van series die je volgt. Bestaande afleveringen kun je nog steeds handmatig downloaden.';

  @override
  String get autoDownloadKeepUnwatched => 'Niet-bekeken afleveringen bewaren';

  @override
  String get autoDownloadKeepAll => 'Alle';

  @override
  String get autoDownloadDelete => 'Gedownloade afleveringen verwijderen';

  @override
  String get autoDownloadDeleteFollowedSubtitle =>
      'Wanneer afleveringen van gevolgde series worden verwijderd nadat je ze hebt bekeken';

  @override
  String get removeWatchedDownloads => 'Bekeken downloads verwijderen';

  @override
  String get removeWatchedDownloadsSubtitle =>
      'Wanneer zelf gedownloade afleveringen en films worden verwijderd. Alleen items die je bekijkt nadat je dit hebt ingeschakeld, worden verwijderd';

  @override
  String get removeWatchedAsk => 'Vraag het me';

  @override
  String get deleteFinishedDownloadTitle => 'Deze download verwijderen?';

  @override
  String deleteFinishedDownloadMessage(String title) {
    return 'Je hebt $title afgekeken. Verwijder de download om ruimte vrij te maken, of bewaar hem om deze vraag niet meer te krijgen.';
  }

  @override
  String get notNow => 'Niet nu';

  @override
  String get keepDownloaded => 'Gedownload houden';

  @override
  String get keepDownloadedSubtitle =>
      'Nooit automatisch verwijderen na het bekijken';

  @override
  String get autoDownloadDeleteNever => 'Nooit';

  @override
  String get autoDownloadDeleteImmediately => 'Direct na het bekijken';

  @override
  String get autoDownloadDeleteAfterDay => '1 dag na het bekijken';

  @override
  String get autoDownloadDeleteAfterWeek => '1 week na het bekijken';

  @override
  String get autoDownloadBackgroundRefresh => 'Controleren op de achtergrond';

  @override
  String get autoDownloadBackgroundRefreshSubtitle =>
      'Laat het systeem regelmatig controleren op nieuwe afleveringen terwijl Moonfin is gesloten';

  @override
  String get autoDownloadBackgroundRefreshDenied =>
      'Ververs op achtergrond is uitgeschakeld voor Moonfin. Schakel dit in bij de iOS-instellingen.';

  @override
  String get autoDownloadBackgroundRestrictedAndroid =>
      'Achtergrondgebruik is voor Moonfin beperkt in de Android-instellingen.';

  @override
  String get autoDownloadCheckNow => 'Nu controleren';

  @override
  String get autoDownloadChecking => 'Controleren...';

  @override
  String get autoDownloadNeverChecked => 'Nog niet gecontroleerd';

  @override
  String autoDownloadLastCheck(String when, int queued) {
    String _temp0 = intl.Intl.pluralLogic(
      queued,
      locale: localeName,
      other: '$queued afleveringen in de wachtrij',
      one: '1 aflevering in de wachtrij',
      zero: 'niets nieuws',
    );
    return 'Laatste controle $when: $_temp0';
  }

  @override
  String autoDownloadLastCheckFailed(String when, String error) {
    return 'Laatste controle $when mislukt: $error';
  }

  @override
  String get autoDownloadFollowedSeries => 'Gevolgde series';

  @override
  String get autoDownloadNoSubscriptions =>
      'Open een serie en kies \"Nieuwe afleveringen automatisch downloaden\" in het downloadmenu';

  @override
  String get autoDownloadRemove => 'Niet meer volgen';

  @override
  String get autoDownloadStorageFull => 'Onvoldoende opslagruimte';

  @override
  String get autoDownloadWaitingForWifi => 'Wachten op wifi';

  @override
  String get downloadNotificationRunning => 'Downloaden';

  @override
  String downloadNotificationRunningBatch(int done, int total) {
    return 'Downloaden ($done/$total)';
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
      other: 'Downloads voltooid',
      one: 'Download voltooid',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSaved(String name) {
    return '$name opgeslagen voor offline gebruik';
  }

  @override
  String downloadNotificationSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items offline opgeslagen',
      one: '1 item offline opgeslagen',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSeriesEpisodes(String series, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count afleveringen',
      one: '1 aflevering',
    );
    return '$series: $_temp0';
  }

  @override
  String get downloadNotificationFailedTitle => 'Download mislukt';

  @override
  String downloadNotificationFailedBody(String name, String error) {
    return '$name: $error';
  }

  @override
  String get serverMessagesNotificationTitle => 'Extern bericht';

  @override
  String get serverMessagesNotificationReceived => 'Bericht ontvangen';

  @override
  String get downloadStorageLimitReached =>
      'Opslaglimiet bereikt. Maak ruimte vrij of verhoog de limiet.';

  @override
  String downloadNotEnoughStorage(String needed, String free) {
    return 'Onvoldoende opslagruimte: $needed nodig, $free vrij';
  }

  @override
  String get autoDownloadStorageFullTitle =>
      'Onvoldoende opslagruimte voor nieuwe afleveringen';

  @override
  String autoDownloadStorageFullBody(int count, String name, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count afleveringen wachten op opslagruimte.',
      one: '$name heeft $size nodig.',
    );
    return '$_temp0 Maak ruimte vrij of verhoog de downloadlimiet.';
  }

  @override
  String get pageTransitions => 'Paginaovergangen';

  @override
  String get pageTransitionsSubtitle =>
      'Past de vervagingstijd aan bij het navigeren tussen pagina\'s';

  @override
  String get navigationSpeed => 'Navigatiesnelheid';

  @override
  String get navigationSpeedSubtitle =>
      'Past aan hoe snel de focusmarkering tussen items en rijen beweegt';

  @override
  String get modernCardsTransitionSpeed => 'Overgangssnelheid moderne kaarten';

  @override
  String get modernCardsTransitionSpeedSubtitle =>
      'Past de animatiesnelheid aan bij het vergroten van geselecteerde moderne kaarten';

  @override
  String get animationSpeedExtraSlow => 'Extra langzaam';

  @override
  String get animationSpeedSlow => 'Langzaam';

  @override
  String get animationSpeedMedium => 'Medium';

  @override
  String get animationSpeedFast => 'Snel';

  @override
  String get animationSpeedOff => 'Uit';

  @override
  String get pageTransitionFadeNone => 'Geen vervaging';

  @override
  String get pageTransitionFadeShort => 'Korte vervaging';

  @override
  String get pageTransitionFadeMedium => 'Gemiddelde vervaging';

  @override
  String get pageTransitionFadeLong => 'Lange vervaging';

  @override
  String get siriRemoteSwipeSensitivity => 'Veeggevoeligheid touchpad';

  @override
  String get siriRemoteSwipeSensitivityDescription =>
      'Hoe ver de focus beweegt per veeg over het touchpad van de Siri Remote';

  @override
  String get appleTvHomeScreen => 'Apple TV-beginscherm';

  @override
  String get topShelf => 'Top Shelf';

  @override
  String get topShelfDescription =>
      'Wat het Apple TV-beginscherm boven het Moonfin-icoon toont wanneer dit is geselecteerd. Deze instelling blijft op dit apparaat bewaard.';

  @override
  String get topShelfLatestMedia => 'Nieuwste media';

  @override
  String get topShelfAppBanner => 'Moonfin-banner';

  @override
  String get keepVideoClearOfDynamicIsland =>
      'Video vrijhouden van Dynamic Island';

  @override
  String get keepVideoClearOfDynamicIslandDescription =>
      'In liggende weergave bedekt de camerabehuizing een rand van het scherm. Hiermee blijft het beeld daarbuiten, wat alleen iets verandert voor video\'s die tot daar reiken.';

  @override
  String get bottomNavbarStyle => 'Stijl van onderbalk';

  @override
  String get bottomNavbarStyleDock => 'Dock';

  @override
  String get bottomNavbarStyleSplit => 'Gesplitst';

  @override
  String get bottomNavbarStyleStrip => 'Balk';

  @override
  String get bottomNavbarTabs => 'Tabbladen van onderbalk';

  @override
  String get bottomNavbarTabsDescription =>
      'Zet maximaal 3 tabbladen vast tussen Home en Jij. Al het andere staat in het menu van de onderbalk.';

  @override
  String get bottomNavbarTabsAutomatic => 'Automatisch';

  @override
  String get bottomNavbarTabsPinned => 'Vastgezet';

  @override
  String get bottomNavbarTabsAvailable => 'Beschikbaar';

  @override
  String get bottomNavbarTabsReset => 'Terugzetten op automatisch';

  @override
  String get bottomNavbarTabsLimit =>
      'Je kunt maximaal 3 tabbladen vastzetten. Verwijder er één om een ander vast te zetten.';

  @override
  String get bottomNavbarTabTurnedOff => 'Uitgeschakeld onder Knoppen';

  @override
  String get bottomNavbarSplitSearchNote =>
      'In de stijl Gesplitst heeft Zoeken altijd een eigen knop.';

  @override
  String get bottomNavbarButtonsNote =>
      'Deze bepalen wat er in het menu van de onderbalk staat en welke tabbladen je aan de onderbalk kunt vastzetten. Tabbladen die al op de balk staan, worden hier niet vermeld.';

  @override
  String get navYou => 'Jij';

  @override
  String get cinemaSkipPrerolls => 'Overslaanknop voor bioscoopmodus';

  @override
  String get cinemaSkipPrerollsDescription =>
      'Toon een knop \'Overslaan\' tijdens trailers, reclames en andere voorfilmpjes in de bioscoopmodus.';

  @override
  String get detailsPage => 'Detailpagina';

  @override
  String get storageAndDownloads => 'Opslag en downloads';

  @override
  String get integrations => 'Integraties';

  @override
  String get settingsSync => 'Instellingen synchroniseren';

  @override
  String get settingsSyncSubtitle =>
      'Synchronisatie van de Moonbase-plug-in en aanpassingsprofielen';

  @override
  String get navigationBar => 'Navigatiebalk';

  @override
  String get homeRows => 'Rijen';

  @override
  String get arrangeRows => 'Rijen ordenen';

  @override
  String get arrangeRowsSubtitle =>
      'Schakel rijen in en uit en verplaats ze met Links en Rechts';

  @override
  String get homeRowsSubtitle =>
      'Schakel rijen in of uit en wijzig de volgorde';

  @override
  String get rowOptions => 'Rijopties';

  @override
  String get rowOptionsSubtitle => 'Sortering en inhoud per rij';

  @override
  String get imageTypePerRow => 'Afbeeldingstype per rij';

  @override
  String get externalSources => 'Externe bronnen';

  @override
  String get qualityAndDecoding => 'Kwaliteit & decodering';

  @override
  String get qualityAndDecodingSubtitle =>
      'Bitrate, resolutie, decodering, HDR en Dolby Vision';

  @override
  String get skippingAndAutoplay => 'Overslaan en automatisch afspelen';

  @override
  String get advancedPlayback => 'Geavanceerd afspelen';

  @override
  String get advancedPlaybackSubtitle =>
      'Spelerselectie, externe spelers en mpv';

  @override
  String get advancedPlaybackOpenInExternalPlayer => 'Openen in externe speler';

  @override
  String get advancedPlaybackTranscodeHigh =>
      'Stream transcoderen: hoge kwaliteit (1080p)';

  @override
  String get advancedPlaybackTranscodeMedium =>
      'Stream transcoderen: gemiddelde kwaliteit (720p)';

  @override
  String get advancedPlaybackTranscodeLow =>
      'Stream transcoderen: lage kwaliteit (480p)';

  @override
  String get settingsAccountSubtitle =>
      'Inloggen, PIN-code, kindermodus, ouderlijk toezicht en synchronisatie van instellingen';

  @override
  String get settingsGeneralSubtitle => 'Taal, klok, invoer en prestaties';

  @override
  String get settingsAppearanceSubtitle =>
      'Navigatie, Home-scherm, bibliotheken, detailpagina en thema\'s';

  @override
  String get settingsHomeScreenSubtitle =>
      'Rijen, mediabalk, uiterlijk en externe bronnen';

  @override
  String get settingsLibrariesEntrySubtitle =>
      'Zichtbaarheid, volgorde en bibliotheekpagina\'s';

  @override
  String get settingsDetailsPageSubtitle =>
      'Indeling, knoppen, secties, beoordelingen en themamuziek';

  @override
  String get settingsPlaybackSubtitle =>
      'Speler, kwaliteit, audio, ondertiteling, overslaan en samen kijken';

  @override
  String get settingsStorageSubtitle =>
      'Downloads, opslaglocatie en afbeeldingscache';

  @override
  String get settingsServicesSubtitle => 'Seerr en prestatiebadges';

  @override
  String get settingsSignInSection => 'Inloggen';

  @override
  String get settingsFamilySection => 'Gezin';

  @override
  String get settingsServersSection => 'Servers';

  @override
  String get settingsLanguageSection => 'Taal';

  @override
  String get settingsInputSection => 'Invoer';

  @override
  String get settingsMotionSection => 'Beweging';

  @override
  String get settingsContentsSection => 'Inhoud';

  @override
  String get settingsLooksSection => 'Uiterlijk';

  @override
  String get settingsAudioAndSubtitlesSection => 'Audio en ondertiteling';

  @override
  String get settingsSkippingAndQueueSection => 'Overslaan en wachtrij';

  @override
  String get settingsWatchTogetherSection => 'SyncPlay ingeschakeld';

  @override
  String get settingsAdvancedSection => 'Geavanceerd';

  @override
  String get settingsDecodingAndRenderingSection => 'Decodering & rendering';

  @override
  String get settingsAudioStreamSection => 'Audiostream';

  @override
  String get settingsAudioOutputSection => 'Audio-uitvoer';

  @override
  String get settingsPassthroughSettingsSection => 'Passthrough-instellingen';

  @override
  String get settingsSeerrHomePageRowsSection => 'Seerr-rijen op Home';

  @override
  String get settingsSavedCustomHomeRowsSection =>
      'Opgeslagen aangepaste Home-rijen';

  @override
  String get settingsRewatchSection => 'Opnieuw bekijken';

  @override
  String get favoritesSwitchViewSection => 'Weergave wisselen';

  @override
  String get playerSettingsSubtitle =>
      'Bediening, spoelen, spelerknoppen en trickplay';

  @override
  String get siloPasswordChangeTitle => 'Kies een nieuw wachtwoord';

  @override
  String get siloPasswordChangeMessage =>
      'Dit account heeft een tijdelijk wachtwoord. Kies een nieuw wachtwoord om het inloggen te voltooien.';

  @override
  String get siloPasswordChangeNew => 'Nieuw wachtwoord';

  @override
  String get siloPasswordChangeConfirm => 'Nieuw wachtwoord bevestigen';

  @override
  String get siloPasswordChangeSubmit => 'Wachtwoord wijzigen';

  @override
  String siloPasswordChangeTooShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Gebruik minimaal $count tekens',
      one: 'Gebruik minimaal 1 teken',
    );
    return '$_temp0';
  }

  @override
  String get siloPasswordChangeTooLong => 'Dat wachtwoord is te lang';

  @override
  String get siloPasswordChangeMismatch => 'De wachtwoorden komen niet overeen';

  @override
  String get siloPasswordChangeSameAsTemporary =>
      'Kies een ander wachtwoord dan het tijdelijke wachtwoord';

  @override
  String get siloPasswordChangeFailed =>
      'Kan het wachtwoord niet wijzigen. Probeer het opnieuw.';

  @override
  String get siloPasswordChangeUnavailable =>
      'Dit account heeft een tijdelijk wachtwoord en deze server staat niet toe dat je het hier wijzigt. Wijzig het in de webapp van Silo en log daarna opnieuw in.';

  @override
  String get siloPasswordChangedSignInAgain =>
      'Je wachtwoord is gewijzigd. Log in met je nieuwe wachtwoord.';

  @override
  String get siloServerRowSubtitle => 'Van je server';

  @override
  String get playlistSortReleaseDate => 'Releasedatum';

  @override
  String get playlistSortCriticRating => 'Beoordeling door critici';

  @override
  String get playlistSortRuntime => 'Looptijd';

  @override
  String get playlistSortLastPlayed => 'Laatst gespeeld';

  @override
  String get playlistSortPlayCount => 'Aantal keer afgespeeld';

  @override
  String get playlistSortRandom => 'Willekeurig';

  @override
  String playlistFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count actief',
      one: '1 actief',
    );
    return '$_temp0';
  }

  @override
  String get playlistNoMatchingTracks =>
      'Er komen geen nummers overeen met de actieve filters';

  @override
  String get librarySortPlaylistOrder => 'Volgorde afspeellijst';

  @override
  String get librarySortDateAdded => 'Datum toegevoegd';

  @override
  String get librarySortDateEpisodeAdded => 'Datum aflevering toegevoegd';

  @override
  String get librarySortParentalRating => 'Kijkwijzer';

  @override
  String get librarySortMyRating => 'Mijn score';

  @override
  String get librarySortAlbumArtist => 'Albumartiest';

  @override
  String get librarySortAlbum => 'Album';

  @override
  String get librarySortArtist => 'Artiest';

  @override
  String get librarySortTrackNumber => 'Tracknummer';

  @override
  String get librarySortGenre => 'Genre';

  @override
  String get librarySortFoldersFirst => 'Mappen eerst';

  @override
  String get librarySortLength => 'Duur';

  @override
  String get homeScreenBackdrop => 'Achtergrond van Home';

  @override
  String get homeScreenBackdropFullScreen => 'Volledig scherm';

  @override
  String get homeScreenBackdropCorner => 'Hoek';

  @override
  String get homeScreenBackdropTop => 'Bovenkant';

  @override
  String get detailsScreenBackdrop => 'Achtergrond van detailscherm';

  @override
  String get shuffleBackdrops => 'Achtergronden willekeurig tonen';

  @override
  String get shuffleBackdropsDescription =>
      'Toon achtergronden in servervolgorde of willekeurige volgorde';

  @override
  String get backdropDuration => 'Weergaveduur achtergrond';

  @override
  String get detailsBackdropSize => 'Grootte van achtergrond';

  @override
  String get detailsBackdropFullScreen => 'Volledig scherm';

  @override
  String get detailsBackdropFit => 'Fit';

  @override
  String get libraryBackdrops => 'Bibliotheekachtergronden';

  @override
  String get playbackInfoChannel => 'Kanaal';

  @override
  String get playbackInfoProgram => 'Programma';

  @override
  String get playbackInfoWhy => 'Reden';

  @override
  String get playbackInfoServerCompatibilityCheck =>
      'Compatibiliteitscontrole van server';

  @override
  String get playbackInfoBitrateUnavailable => 'Bitrate niet beschikbaar';

  @override
  String get playbackInfoQualityLimit => 'Kwaliteitslimiet';

  @override
  String get playbackInfoFrameRate => 'Framesnelheid';

  @override
  String get playbackInfoDelivery => 'Aanlevering';

  @override
  String get playbackInfoFile => 'Bestand';

  @override
  String get playbackInfoTechnical => 'Technisch';

  @override
  String get playbackInfoDevice => 'Apparaat';

  @override
  String get playbackInfoAudioRoute => 'Audio-uitvoer';

  @override
  String get playbackInfoSurround51 => '5.1 surround';

  @override
  String get playbackInfoSurround71 => '7.1 surround';

  @override
  String playbackInfoChannelCount(int count) {
    return '$count kanalen';
  }

  @override
  String get playbackInfoBurnedIn => 'Ingebrand door de server';

  @override
  String playbackInfoOriginal(String value, String original) {
    return '$value (oorspronkelijk $original)';
  }

  @override
  String playbackInfoConvertedFrom(String value, String source) {
    return '$value (geconverteerd van $source)';
  }

  @override
  String playbackInfoResolutionConverted(
    String name,
    String size,
    String source,
  ) {
    return '$name ($size, geconverteerd van $source)';
  }

  @override
  String get playbackInfoNoteDirectPlay =>
      'Het originele bestand wordt ongewijzigd afgespeeld.';

  @override
  String get playbackInfoNoteDirectStream =>
      'De server verpakt het bestand opnieuw zonder het te converteren.';

  @override
  String get playbackInfoNoteLiveRelay =>
      'De server geeft de zender door zonder deze te converteren.';

  @override
  String playbackInfoFrameRateFrom(String rate, String source) {
    return '$rate fps ($source)';
  }

  @override
  String get playbackInfoRateSourceHeader => 'streamheader';

  @override
  String get playbackInfoRateSourceMeasured => 'gemeten';

  @override
  String get playbackInfoRateSourceServer => 'server';

  @override
  String get playbackInfoServerFrameRate => 'Beeldsnelheid van server';

  @override
  String get playbackInfoScan => 'Scantype';

  @override
  String get playbackInfoProgressive => 'Progressief';

  @override
  String get playbackInfoInterlaced => 'Geïnterlinieerd';

  @override
  String get playbackInfoRepeatedFields => 'Telecine (herhaalde velden)';

  @override
  String get playbackInfoHdmiOutput => 'HDMI-uitvoer';

  @override
  String playbackInfoDisplayMode(String width, String height, String rate) {
    return '$width×$height @ $rate Hz';
  }

  @override
  String get playbackInfoRateCorrections => 'Snelheidscorrecties';

  @override
  String get playbackInfoAudioOutput => 'Uitvoer';

  @override
  String playbackInfoPassthroughOf(String codec) {
    return 'Passthrough ($codec)';
  }

  @override
  String playbackInfoDecodedTo(String channels) {
    return 'Gedecodeerd ($channels)';
  }

  @override
  String get playbackInfoNoteTranscodeVideo =>
      'De server converteert de video zodat dit apparaat deze kan afspelen.';

  @override
  String get playbackInfoNoteTranscodeAudio =>
      'De server converteert de audio zodat dit apparaat deze kan afspelen.';

  @override
  String get playbackInfoNoteTranscodeBoth =>
      'De server converteert de video en audio zodat dit apparaat deze kan afspelen.';

  @override
  String get playbackInfoNoteTranscodeUnknown =>
      'De server converteert dit bestand zodat dit apparaat het kan afspelen.';

  @override
  String get playbackInfoNoteTranscodeVideoBitrate =>
      'De server converteert de video om onder de streaminglimiet te blijven.';

  @override
  String get playbackInfoNoteTranscodeAudioBitrate =>
      'De server converteert de audio om onder de streaminglimiet te blijven.';

  @override
  String get playbackInfoNoteTranscodeBothBitrate =>
      'De server converteert de video en audio om onder de streaminglimiet te blijven.';

  @override
  String get playbackInfoNoteTranscodeUnknownBitrate =>
      'De server converteert dit bestand om onder de streaminglimiet te blijven.';

  @override
  String get playbackInfoNoteOffline => 'Gedownloade kopie wordt afgespeeld.';

  @override
  String get playbackInfoWhyForced =>
      'Transcodering is geforceerd in de instellingen';

  @override
  String get playbackInfoWhyBitrate =>
      'De bitrate ligt boven de streaminglimiet';

  @override
  String get playbackInfoWhyContainer =>
      'Dit apparaat kan dit bestandstype niet afspelen';

  @override
  String get playbackInfoWhyVideo =>
      'Dit apparaat kan deze video-indeling niet afspelen';

  @override
  String get playbackInfoWhyHdr =>
      'Dit apparaat kan deze HDR-indeling niet weergeven';

  @override
  String get playbackInfoWhyAudio =>
      'Dit apparaat kan deze audio-indeling niet afspelen';

  @override
  String get playbackInfoWhySubtitles =>
      'De ondertiteling wordt in de video gebrand';

  @override
  String get playbackInfoWhyOther =>
      'Het bestand kon niet direct worden afgespeeld';

  @override
  String playbackInfoWhyBitrateLimit(String bitrate, String limit) {
    return '$bitrate ligt boven de streaminglimiet van $limit';
  }

  @override
  String playbackInfoWhyContainerName(String container) {
    return 'Dit apparaat kan $container-bestanden niet openen';
  }

  @override
  String playbackInfoWhyVideoCodec(String codec) {
    return 'Dit apparaat kan geen $codec-video afspelen';
  }

  @override
  String playbackInfoWhyVideoProfileUnknown(String codec) {
    return 'De server kan het $codec-profiel van deze stream niet verifiëren.';
  }

  @override
  String playbackInfoWhyVideoProfile(String codec, String profile) {
    return 'Dit apparaat kan geen video in $codec $profile afspelen';
  }

  @override
  String playbackInfoWhyVideoLevel(String codec, String level) {
    return 'Dit apparaat kan geen $codec-video op niveau $level afspelen';
  }

  @override
  String playbackInfoWhyVideoBitDepth(int bits) {
    return 'Dit apparaat kan geen $bits-bit video afspelen';
  }

  @override
  String playbackInfoWhyVideoResolution(String resolution) {
    return 'Dit apparaat kan geen $resolution-video afspelen';
  }

  @override
  String playbackInfoWhyVideoFrameRate(String fps) {
    return 'Dit apparaat kan geen video met $fps fps afspelen';
  }

  @override
  String get playbackInfoWhyInterlaced =>
      'Dit apparaat kan geen interlaced video afspelen';

  @override
  String get playbackInfoWhyAnamorphic =>
      'Dit apparaat kan geen anamorfe video afspelen';

  @override
  String playbackInfoWhyHdrName(String range) {
    return 'Dit apparaat kan $range niet weergeven';
  }

  @override
  String playbackInfoWhyAudioCodec(String format) {
    return 'Dit apparaat kan geen audio in $format afspelen';
  }

  @override
  String playbackInfoWhyAudioProfile(String fullFormat) {
    return 'Dit apparaat kan $fullFormat niet afspelen';
  }

  @override
  String playbackInfoWhyAudioChannels(String channels) {
    return 'Dit apparaat kan geen $channels audio afspelen';
  }

  @override
  String playbackInfoWhyAudioSampleRate(String rate) {
    return 'Dit apparaat kan geen audio van $rate kHz afspelen';
  }

  @override
  String playbackInfoWhyAudioBitDepth(int bits) {
    return 'Dit apparaat kan geen $bits-bit audio afspelen';
  }

  @override
  String get playbackInfoWhyAudioExternal =>
      'Het audiospoor staat in een apart bestand';

  @override
  String get playbackInfoWhySecondaryAudio =>
      'Dit apparaat kan alleen het eerste audiospoor afspelen';

  @override
  String playbackInfoWhySubtitleFormat(String format) {
    return '$format-ondertiteling wordt in de video ingebrand';
  }

  @override
  String get playbackInfoDroppedFrames => 'Overgeslagen frames';

  @override
  String get playFromServer => 'Afspelen vanaf server';

  @override
  String get settingsApplePlayerUi => 'Videospeler';

  @override
  String get settingsApplePlayerUiStandard => 'Standaard';

  @override
  String get settingsApplePlayerUiNative => 'Systeemeigen Apple-stijl';

  @override
  String get playerTransportPosition => 'Afspeelknoppen';

  @override
  String get playerTransportPositionDescription =>
      'Toon knoppen voor afspelen, overslaan en spoelen in het midden van de video of vastgezet in de onderbalk';

  @override
  String get playerTransportOnScreen => 'Op het scherm';

  @override
  String get playerTransportDocked => 'Vastgezet';

  @override
  String get incompleteRecording => 'Onvolledig';

  @override
  String incompleteRecordingMinutes(int recorded, int expected) {
    return '$recorded van $expected min';
  }

  @override
  String completeShowingScheduled(String dateTime) {
    return 'Volledige uitzending gepland: $dateTime';
  }

  @override
  String completeCopyRecorded(String dateTime) {
    return 'Volledige kopie opgenomen: $dateTime';
  }

  @override
  String get noCompleteShowingFound => 'Geen volledige uitzending gevonden';

  @override
  String get keepAsComplete => 'Als volledig bewaren';

  @override
  String get keptAsComplete => 'Gemarkeerd als voltooid';

  @override
  String get unableToKeepAsComplete => 'Markeren als voltooid mislukt';

  @override
  String recordPromptTitle(String name) {
    return '$name opnemen';
  }

  @override
  String recordPromptStarted(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          'Deze uitzending is $minutes minuten geleden begonnen, dus de opname mist het begin.',
      one: 'Deze uitzending is 1 minuut geleden begonnen, dus de opname mist het begin.',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptAlsoRecordLater =>
      'Ook de toekomstige uitzending opnemen voor een volledige opname?';

  @override
  String get recordPromptSearchLater =>
      'Ook automatisch een toekomstige uitzending opnemen zodra er een wordt gevonden, voor een volledige opname?';

  @override
  String get recordPromptNow => 'Nu';

  @override
  String get recordPromptLater => 'Toekomstige uitzending';

  @override
  String recordPromptAired(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Al $minutes min uitgezonden',
      one: 'Al 1 min uitgezonden',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptUncertainMatch =>
      'Alleen gekoppeld op titel en beschrijving. Controleer of het hetzelfde programma is.';

  @override
  String get recordPromptDescriptionsDiffer =>
      'De beschrijvingen verschillen, dus dit is mogelijk een ander programma.';

  @override
  String recordPromptSameEpisode(int season, int episode) {
    return 'Zelfde aflevering (S$season:E$episode)';
  }

  @override
  String get recordPromptAlreadyScheduled => 'Opname al gepland';

  @override
  String get recordPromptTomorrow => 'Morgen';

  @override
  String get recordNowOnly => 'Alleen nu opnemen';

  @override
  String recordNowAnd(String when) {
    return 'Nu en $when opnemen';
  }

  @override
  String get recordNowAndLater => 'Nu en toekomstige uitzending opnemen';

  @override
  String recordOnlyLater(String when) {
    return 'Alleen $when opnemen';
  }

  @override
  String get recordLaterShowingOnly => 'Alleen toekomstige uitzending opnemen';

  @override
  String get laterShowingOnlyRequested =>
      'De latere uitzending wordt opgenomen.';

  @override
  String get unableToRequestLaterShowingOnly =>
      'Kon de toekomstige uitzending niet aanvragen, dus er wordt niets opgenomen.';

  @override
  String get laterShowingRequested =>
      'Opname gestart. Er wordt ook een toekomstige uitzending opgenomen.';

  @override
  String get unableToRequestLaterShowing =>
      'Opname gestart, maar een toekomstige uitzending kon niet worden aangevraagd.';

  @override
  String get siloCodeSignIn => 'Inloggen met een code';

  @override
  String siloCodeSignInInstruction(String address) {
    return 'Scan de QR-code met je telefoon of ga op een ingelogd apparaat naar $address en voer deze code in:';
  }

  @override
  String get siloCodeSignInInstructionNoLink =>
      'Voer deze code in Silo in op een apparaat waarop je bent ingelogd:';

  @override
  String get siloCodeSignInOpened =>
      'Code gevonden. Keur het inloggen goed op je andere apparaat.';

  @override
  String get siloCodeSignInDenied => 'Deze inlogpoging is geweigerd.';

  @override
  String get siloCodeSignInNewCode => 'Nieuwe code ophalen';

  @override
  String get siloCodeSignInOff =>
      'Inloggen met een code is uitgeschakeld op deze server.';

  @override
  String get siloCodeSignInPasswordChangeRequired =>
      'Dit account heeft een tijdelijk wachtwoord. Log eenmalig in met het wachtwoord om het te vervangen.';

  @override
  String get siloApproveSignIn => 'Inloggen goedkeuren';

  @override
  String get siloApproveSignInHint => 'Code op het andere apparaat';

  @override
  String get siloApproveSignInApprove => 'Goedkeuren';

  @override
  String get siloApproveSignInDone =>
      'Goedgekeurd. Het andere apparaat logt in.';

  @override
  String get siloApproveSignInNoRequest =>
      'Er wacht geen inlogpoging met die code. Controleer de code of vraag op het andere apparaat een nieuwe code aan.';

  @override
  String get siloNativeOfferTitle => 'Direct verbinden met Silo?';

  @override
  String siloNativeOfferMessage(String serverName, String address) {
    return 'Dit adres is de Jellyfin-compatibele service van $serverName. Moonfin kan rechtstreeks met Silo verbinden via $address, met de eigen functies van Silo.';
  }

  @override
  String get siloNativeOfferUse => 'Silo gebruiken';

  @override
  String get siloNativeOfferKeep => 'Jellyfin behouden';

  @override
  String get siloAppUpdateRequired =>
      'Deze Silo-server vereist een nieuwere versie van Moonfin. Werk Moonfin bij om deze te gebruiken.';

  @override
  String get siloServerUpdateRequired =>
      'Deze Silo-server is te oud voor deze versie van Moonfin. Werk Silo bij om deze te gebruiken.';

  @override
  String get siloTooManyAttempts =>
      'Te veel pogingen. Probeer het later opnieuw.';

  @override
  String siloTooManyAttemptsWait(String wait) {
    return 'Te veel pogingen. Probeer het over $wait opnieuw.';
  }

  @override
  String get siloServerBusy =>
      'De server is druk of wordt nog opgestart. Probeer het later opnieuw.';

  @override
  String siloServerBusyWait(String wait) {
    return 'De server is druk of wordt nog opgestart. Probeer het over $wait opnieuw.';
  }

  @override
  String siloWaitSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count seconden',
      one: '1 seconde',
    );
    return '$_temp0';
  }

  @override
  String siloWaitMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minuten',
      one: '1 minuut',
    );
    return '$_temp0';
  }

  @override
  String get siloPlaybackUnavailable =>
      'Afspelen is niet beschikbaar op deze Silo-server.';

  @override
  String get siloPlaybackUpdateRequired =>
      'Deze Silo-server vereist een nieuwere versie van Moonfin om af te spelen.';

  @override
  String get siloPlaybackEndedOnServer =>
      'Het afspelen is beëindigd op de Silo-server.';

  @override
  String get siloPlaybackStoppedOnServer =>
      'Het afspelen is gestopt op de Silo-server.';

  @override
  String siloPinTitle(String name) {
    return 'PIN voor $name';
  }

  @override
  String get siloPinHint => 'PIN';

  @override
  String get siloPinUnlock => 'Ontgrendelen';

  @override
  String get siloPinRemember => 'PIN onthouden op dit apparaat';

  @override
  String get siloPinWrong => 'Die PIN klopt niet.';

  @override
  String get siloPinLocked =>
      'Te veel onjuiste PIN\'s. Probeer het later opnieuw.';

  @override
  String siloPinLockedWait(String wait) {
    return 'Te veel onjuiste PIN\'s. Probeer het over $wait opnieuw.';
  }

  @override
  String get siloPinFailed =>
      'Kan de PIN niet controleren. Probeer het opnieuw.';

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
  String get subtitled => 'Ondertiteld';

  @override
  String get rommAccount => 'RomM-account';

  @override
  String get rommAccountIntro =>
      'Koppel je RomM-account om te spelen vanuit je eigen RomM-bibliotheek en je voortgang in RomM te bewaren.';

  @override
  String get rommLinkAccount => 'RomM-account koppelen';

  @override
  String get rommLinkInstructions =>
      'Log in bij RomM en voer deze code in om je account te koppelen.';

  @override
  String rommLinkScanOrVisit(String url) {
    return 'Scan de QR-code met je telefoon of ga naar $url';
  }

  @override
  String get rommOpen => 'RomM openen';

  @override
  String get rommWaitingForApproval =>
      'Wachten tot je de code goedkeurt in RomM...';

  @override
  String rommLinkedAs(String username) {
    return 'Gekoppeld als $username';
  }

  @override
  String get rommLinked => 'Je RomM-account is gekoppeld.';

  @override
  String get rommUnlinkNote =>
      'Als je het account ontkoppelt, gebruikt Moonfin je RomM-sleutel niet meer. De sleutel blijft in RomM staan totdat je deze daar bij je API-tokens verwijdert.';

  @override
  String get rommUnlink => 'Ontkoppelen';

  @override
  String get rommLinkExpired =>
      'De code is verlopen voordat deze werd goedgekeurd. Koppel opnieuw om een nieuwe code te krijgen.';

  @override
  String get rommLinkDenied => 'De koppeling is geweigerd in RomM.';

  @override
  String get rommUnreachable =>
      'Moonfin kan RomM niet bereiken. Probeer het zo opnieuw.';

  @override
  String get rommNotAvailable => 'Deze server heeft geen RomM-bibliotheek.';

  @override
  String get rommAccountLoadFailed => 'Kan je RomM-account niet laden.';

  @override
  String get reviews => 'Recensies';

  @override
  String get detailSectionReviews => 'Recensies';

  @override
  String spotlightReviewsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count recensies',
      one: '1 recensie',
    );
    return '$_temp0';
  }

  @override
  String get readOnTmdb => 'Lezen op TMDB';

  @override
  String get addServerButtonSubtitle =>
      'Via een adres of met een Plex- of Emby Connect-account';

  @override
  String get addServerChooseHow => 'Kies hoe je verbinding wilt maken.';

  @override
  String get addServerAddressChoice =>
      'Jellyfin, Emby of Silo op je netwerk of online';

  @override
  String get addServerPlexChoice =>
      'Gebruik je Plex-account om de servers te vinden';

  @override
  String get addServerAddressHelp =>
      'Hetzelfde adres dat je in een browser zou openen, inclusief de poort.';

  @override
  String get addServerDetectNote =>
      'Werkt met Jellyfin, Emby en Silo. Een Plex-adres opent het inlogscherm van Plex.';

  @override
  String addServerChecking(String address) {
    return '$address controleren';
  }

  @override
  String get addServerUnreachableDetail =>
      'Controleer het adres, de poort en of de server actief is.';

  @override
  String get addServerFound => 'Server gevonden';

  @override
  String get addServerFoundNote => 'Ga verder om te kiezen wie er inlogt.';

  @override
  String get addServerUseDifferentAddress => 'Ander adres gebruiken';

  @override
  String musicArtistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count artiesten',
      one: '1 artiest',
    );
    return '$_temp0';
  }

  @override
  String musicSongCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nummers',
      one: '1 nummer',
    );
    return '$_temp0';
  }

  @override
  String musicPlaylistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count afspeellijsten',
      one: '1 afspeellijst',
    );
    return '$_temp0';
  }

  @override
  String musicPlayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count keer afgespeeld',
      one: '1 keer afgespeeld',
    );
    return '$_temp0';
  }

  @override
  String get allArtists => 'Alle artiesten';

  @override
  String get libraryZToA => 'Z tot A';

  @override
  String get musicSortYear => 'Jaar';

  @override
  String get musicFilter => 'Filteren';

  @override
  String get musicGenreFilterTitle => 'Filteren op genre';

  @override
  String get openAlbum => 'Album openen';

  @override
  String get openPlaylist => 'Afspeellijst openen';

  @override
  String get allSongsAToZ => 'Alle nummers A t/m Z';

  @override
  String get musicMix => 'Mix';

  @override
  String get musicMixEverything => 'Alles';

  @override
  String get musicMixEverythingSubtitle => '300 willekeurige nummers';

  @override
  String get mostPlayed => 'Meest afgespeeld';

  @override
  String get musicMixMostPlayedSubtitle => 'Jouw top 100';

  @override
  String get musicMixFreshArrivals => 'Nieuwe aanwinsten';

  @override
  String get musicMixFreshArrivalsSubtitle => 'De 100 nieuwste nummers';

  @override
  String get musicMixRediscover => 'Herontdekken';

  @override
  String get musicMixRediscoverSubtitle =>
      'Favorieten die je al een tijd niet hebt afgespeeld';

  @override
  String get musicSortMostAlbums => 'Meeste albums';

  @override
  String bookSeriesPosition(int index, int total) {
    return 'Boek $index van $total';
  }

  @override
  String bookFavoriteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count favorieten',
      one: '1 favoriet',
    );
    return '$_temp0';
  }

  @override
  String get bookSortZToA => 'Z tot A';

  @override
  String get bookSortMostTitles => 'Meeste titels';

  @override
  String get bookSurpriseMe => 'Verras me';

  @override
  String get bookShuffleAudiobooks => 'Luisterboeken willekeurig afspelen';

  @override
  String get bookStartReading => 'Beginnen met lezen';

  @override
  String get bookOtherBooks => 'Overige boeken';

  @override
  String get bookDiscoverSearchBooks => 'Zoeken in Open Library';

  @override
  String get bookDiscoverSearchAudiobooks => 'Zoeken in LibriVox';

  @override
  String get bookDiscoverFeatured => 'Uitgelicht';

  @override
  String get bookReaderControlsAutoHide =>
      'Bediening wordt automatisch verborgen';

  @override
  String get bookReaderControlsStayVisible => 'Bediening blijft zichtbaar';

  @override
  String get settingsLivePreview => 'Livevoorbeeld';

  @override
  String get settingsHide => 'Hide settings';

  @override
  String get settingsShow => 'Show settings';

  @override
  String settingsPreviewShowsOn(String screen) {
    return 'Zichtbaar in het voorbeeld van $screen';
  }

  @override
  String get settingsPreviewNotShown => 'Niet zichtbaar in het voorbeeld';

  @override
  String settingsPreviewAudioRowsOffInHomeRows(String group, String disabled) {
    return 'Albums, Artiesten en Audioafspeellijsten staan allemaal uit. Om een rij weer te geven, ga je naar Rijen, open je $group onder $disabled en schakel je deze in.';
  }

  @override
  String settingsPreviewAudioRowsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'Om Albums, Artiesten of Audioafspeellijsten op Home te zien, schakel je eerst $setting in. Ga daarna naar Rijen, open $group onder $disabled en schakel er één in.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRows(
    String group,
    String disabled,
  ) {
    return 'De rij Collecties staat uit. Ga om deze te tonen naar Rijen, open $group onder $disabled en zet de rij aan.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'Om de rij Collecties op Home te zien, schakel je eerst $setting in. Ga daarna naar Rijen, open $group onder $disabled en schakel deze in.';
  }

  @override
  String get settingsPreviewRowsOffInKidsMode =>
      'Kindermodus verbergt deze rijen op Home, dus deze instellingen veranderen daar niets aan.';

  @override
  String settingsPreviewNeedsRowInRows(String disabled) {
    return 'Schakel een rij in bij Rijen, onder $disabled';
  }

  @override
  String settingsPreviewNeedsSwitchAndRow(String setting) {
    return 'Schakel $setting in en schakel daarna een rij in bij Rijen';
  }

  @override
  String get settingsPreviewKeptOffByKidsMode =>
      'Kindermodus verbergt dit op Home';

  @override
  String get settingsPreviewAudioRowsEmpty =>
      'Er is geen muziek om te tonen, dus laat Home deze rijen weg.';

  @override
  String get settingsPreviewRowsEmpty =>
      'Er is niets om weer te geven in deze rijen, dus Home laat ze weg.';

  @override
  String get settingsPreviewCollectionsEmpty =>
      'Er zijn geen collecties om te tonen, dus laat Home deze rij weg.';

  @override
  String get settingsPreviewShowEpisodesNote =>
      'Dit verandert alleen rijen voor één losse collectie die je hebt toegevoegd bij Rijen. De rij Collecties blijft hetzelfde.';

  @override
  String get settingsPreviewSaved => 'Opgeslagen';

  @override
  String get smartSearch => 'Slim zoeken';

  @override
  String smartSearchOnSeerr(String seerr) {
    return 'Slim zoeken op $seerr';
  }

  @override
  String get calendar => 'Agenda';

  @override
  String get showCalendarButton => 'Kalenderknop tonen';

  @override
  String get showCalendarButtonSubtitle =>
      'Toon de kalender met aankomende afleveringen en films in de navigatiebalk';

  @override
  String get calendarFullCalendar => 'Volledige kalender';

  @override
  String get calendarUpcoming => 'Binnenkort';

  @override
  String get calendarRecentlyAired => 'Onlangs uitgezonden';

  @override
  String get calendarRemindMe => 'Herinner me';

  @override
  String get calendarReminderSet => 'Herinnering ingesteld';

  @override
  String get calendarReminderFailed => 'Kan de herinnering niet opslaan';

  @override
  String get calendarReadyToWatch => 'Klaar om te kijken';

  @override
  String get calendarComingUpThisWeek => 'Deze week verwacht';

  @override
  String get calendarNothingUpcoming => 'Niets op komst';

  @override
  String get calendarNothingRecent => 'Onlangs niets uitgezonden';

  @override
  String get calendarEmptyDay => 'Niets op deze dag';

  @override
  String get calendarStartsIn => 'Begint over';

  @override
  String get calendarUnitDays => 'dagen';

  @override
  String get calendarUnitHours => 'uur';

  @override
  String get calendarUnitMinutes => 'min';

  @override
  String calendarDayAtTime(String day, String time) {
    return '$day om $time';
  }

  @override
  String get calendarAllDay => 'Hele dag';

  @override
  String get calendarBadgeSeriesPremiere => 'Seriepremière';

  @override
  String get calendarBadgeSeasonPremiere => 'Nieuw seizoen';

  @override
  String get calendarBadgeSeasonFinale => 'Finale';

  @override
  String get calendarBadgeMidseasonFinale => 'Midseasonfinale';

  @override
  String get calendarBadgeSeriesFinale => 'Seriefinale';

  @override
  String get calendarBadgeNew => 'NIEUW';

  @override
  String get calendarStatusInLibrary => 'In bibliotheek';

  @override
  String get calendarNotMonitored => 'Niet gemonitord';

  @override
  String get calendarMovieDetails => 'Filmdetails';

  @override
  String get calendarProblemAdminsOnly =>
      'De kalender is op deze server alleen toegankelijk voor beheerders.';

  @override
  String get calendarProblemNeedsSeerr =>
      'Een beheerder moet in Moonfin inloggen bij Seerr voordat de kalender kan worden geladen.';

  @override
  String get calendarProblemNotConfigured =>
      'Er is nog geen Sonarr- of Radarr-server gekoppeld.';

  @override
  String get calendarProblemFailed => 'Kon de kalender niet laden.';

  @override
  String get calendarSettingsSubtitle =>
      'Stijl, filters en acties voor de kalender';

  @override
  String get calendarSettingsView => 'Weergave';

  @override
  String get calendarSettingsStyle => 'Agendastijl';

  @override
  String get calendarSettingsStyleDescription =>
      'Wat de knop Agenda opent. De volledige maand is in beide weergaven met één knop bereikbaar.';

  @override
  String get calendarSettingsStyleAgenda => 'Agenda';

  @override
  String get calendarSettingsStyleCountdown => 'Aftellen';

  @override
  String get calendarSettingsWeekStart => 'Week begint op';

  @override
  String get calendarSettingsWhatShows => 'Wat er wordt getoond';

  @override
  String get calendarSettingsScope => 'Laat zien';

  @override
  String get calendarSettingsScopeDescription =>
      'Met Mijn series zie je alleen de series die je als favoriet hebt gemarkeerd of bent begonnen te kijken';

  @override
  String get calendarSettingsScopeEverything => 'Alles';

  @override
  String get calendarSettingsScopeMyShows => 'Mijn series';

  @override
  String get calendarSettingsUnmonitored => 'Niet-gevolgde titels meenemen';

  @override
  String get calendarSettingsUnmonitoredSubtitle =>
      'Toon ook afleveringen en films die in Sonarr en Radarr niet zijn ingesteld om te downloaden';

  @override
  String get calendarSettingsSpecials => 'Speciale aanbiedingen';

  @override
  String get calendarSettingsSpecialsSubtitle =>
      'Afleveringen van seizoen 0, zoals extra\'s en specials voor de feestdagen';

  @override
  String get calendarSettingsBadges => 'Première- en finalelabels';

  @override
  String get calendarSettingsBadgesSubtitle =>
      'Markeer premières, finales en nieuwe seizoenen';

  @override
  String get calendarSettingsColorBy => 'Kleuren op';

  @override
  String get calendarSettingsColorByDescription =>
      'Type onderscheidt afleveringen van films. Status laat zien wat er in je bibliotheek staat, wat eraan komt of wat er ontbreekt.';

  @override
  String get calendarSettingsColorByType => 'Type';

  @override
  String get calendarSettingsImageType => 'Kaartafbeelding';

  @override
  String get calendarSettingsImageTypeDescription =>
      'De afbeeldingen op de aftelrijen';

  @override
  String get calendarSettingsSpoilerSafe => 'Spoilervrij';

  @override
  String get calendarSettingsSpoilerSafeSubtitle =>
      'Verberg titels en beelden van afleveringen voor series waar je achterloopt';

  @override
  String get calendarSettingsActions => 'Acties';

  @override
  String get calendarSettingsSelectAction => 'Item selecteren';

  @override
  String get calendarSettingsSelectActionDescription =>
      'Wat OK of een tik doet bij iets dat al in je bibliotheek staat';

  @override
  String get calendarSettingsSelectDetails => 'Details openen';

  @override
  String get calendarSettingsSelectPlay => 'Afspelen indien in bibliotheek';

  @override
  String get calendarSettingsRequestButton => 'Aanvraagknop';

  @override
  String get calendarSettingsRequestButtonSubtitle =>
      'Toon de Seerr-aanvraagknop bij ontbrekende films en seizoenen';

  @override
  String get calendarSettingsReminders => 'Herinneringen';

  @override
  String get calendarSettingsRemindersSubtitle =>
      'Toon Herinner mij, waarmee je een melding krijgt zodra een titel in je bibliotheek staat';

  @override
  String get calendarRowSeeAll => 'Kaart \'Alles bekijken\'';

  @override
  String get calendarRowSeeAllSubtitle =>
      'Sluit de rijen met aankomende titels af met een kaart die de kalender opent';

  @override
  String get showNextAirDate => 'Volgende uitzenddatum aan het einde';

  @override
  String get showNextAirDateSubtitle =>
      'Als de volgende aflevering nog niet in je bibliotheek staat, zie je aan het einde van de aflevering wanneer deze wordt uitgezonden';

  @override
  String get afterHoursTitle => 'After Hours';

  @override
  String get afterHoursUnlocked => 'After Hours ontgrendeld';

  @override
  String afterHoursPressesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nog $count keer drukken',
      one: 'Nog 1 keer drukken',
    );
    return '$_temp0';
  }

  @override
  String afterHoursTapsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nog $count keer tikken',
      one: 'Nog 1 keer tikken',
    );
    return '$_temp0';
  }

  @override
  String get afterHoursPlay => 'Afspelen';

  @override
  String get afterHoursLeaderboards => 'Ranglijsten';

  @override
  String get afterHoursTop3 => 'Top 3';

  @override
  String afterHoursScoresFrom(String server) {
    return 'Scores van $server';
  }

  @override
  String get afterHoursScoresOnDevice => 'Scores op dit apparaat';

  @override
  String get afterHoursGameOver => 'Game over';

  @override
  String afterHoursNewRank(int rank) {
    return 'Nieuw: #$rank op het scorebord';
  }

  @override
  String get afterHoursPlayAgain => 'Opnieuw spelen';

  @override
  String get afterHoursBackToArcade => 'Terug naar de arcade';

  @override
  String get afterHoursArcade => 'Arcade';

  @override
  String get afterHoursLandscapeNote =>
      'Draait naar liggend tijdens het spelen';

  @override
  String get afterHoursTouch => 'Aanraken';

  @override
  String get afterHoursNewTag => 'NIEUW';

  @override
  String get afterHoursNoScores => 'Nog geen scores';

  @override
  String get afterHoursPerfect => 'PERFECT';

  @override
  String get afterHoursBoxSet => 'BOXSET';

  @override
  String get afterHoursBufferRun => 'Buffer Run';

  @override
  String get afterHoursBufferRunGenre =>
      'Endless runner met omkeerbare zwaartekracht';

  @override
  String get afterHoursBufferRunPitch =>
      'De renner uit het laadscherm kan eindelijk ergens naartoe. Met een dubbele sprong draait de zwaartekracht om en landt hij op het plafond.';

  @override
  String get afterHoursBufferRunRemote =>
      'OK springt (nog eens: andere kant). Omlaag glijdt. Op het plafond wisselen omhoog/omlaag.';

  @override
  String get afterHoursBufferRunTouch =>
      'Tik om te springen en nog eens in de lucht om te keren. Veeg naar je kant om te glijden.';

  @override
  String get afterHoursFastForward => 'Fast Forward';

  @override
  String get afterHoursFastForwardGenre => 'Runner met drie banen';

  @override
  String get afterHoursFastForwardPitch =>
      'Een sprint door drie gangpaden in de foyer. Spring over lage obstakels en vergeet niet: de popcornkarren wijken voor niemand.';

  @override
  String get afterHoursFastForwardRemote =>
      'Met omhoog en omlaag wissel je van baan. Met OK spring je.';

  @override
  String get afterHoursFastForwardTouch =>
      'Veeg omhoog of omlaag om van baan te wisselen. Tik om te springen.';

  @override
  String get afterHoursCableCrawl => 'Cable Crawl';

  @override
  String get afterHoursCableCrawlGenre => 'Rasterslang';

  @override
  String get afterHoursCableCrawlPitch =>
      'Stuur een HDMI-kabel achter het tv-meubel langs en plug hem in voor signaal. Elk streepje maakt hem langer.';

  @override
  String get afterHoursCableCrawlRemote =>
      'Met de pijltjes stuur je. De kabel stopt nooit.';

  @override
  String get afterHoursCableCrawlTouch => 'Veeg om te draaien.';

  @override
  String get afterHoursCaseStack => 'Case Stack';

  @override
  String get afterHoursCaseStackGenre => 'Stapelspel met één knop';

  @override
  String get afterHoursCaseStackPitch =>
      'Bouw een toren van Blu-ray-hoesjes zo hoog als een plank, stuk voor stuk titels uit je eigen bibliotheek. Alles wat over de rand steekt, wordt afgesneden, dus laat ze er kaarsrecht op landen.';

  @override
  String get afterHoursCaseStackRemote => 'Met OK laat je het doosje vallen.';

  @override
  String get afterHoursCaseStackTouch => 'Tik ergens om te laten vallen.';

  @override
  String get afterHoursPixelPurge => 'Pixel Purge';

  @override
  String get afterHoursPixelPurgeGenre => 'Blokkenbreker';

  @override
  String get afterHoursPixelPurgePitch =>
      'Door een slechte codering zit het beeld vol blokkerige artefacten, en elke seconde zakken ze een stukje omlaag. Kaats de afspeelknop via de zoekbalk terug om ze weg te spelen voordat ze hem bereiken.';

  @override
  String get afterHoursPixelPurgeRemote =>
      'Met links en rechts verschuif je de zoekbalk. De bal wordt vanzelf gelanceerd.';

  @override
  String get afterHoursPixelPurgeTouch =>
      'Sleep om de zoekbalk te verschuiven.';

  @override
  String get afterHoursHowToPlay => 'Speluitleg';

  @override
  String get afterHoursStart => 'Begin';

  @override
  String get afterHoursBackToGame => 'Terug naar het spel';

  @override
  String get afterHoursEnemies => 'Vijanden';

  @override
  String get afterHoursObstacles => 'Obstakels';

  @override
  String get afterHoursPowerups => 'Power-ups';

  @override
  String get afterHoursCastShieldLine => 'Een schild dat één klap opvangt.';

  @override
  String get afterHoursCastPointsLine => '25 punten per stuk.';

  @override
  String get afterHoursCastLagBat => 'Lag-vleermuis';

  @override
  String get afterHoursCastLagBatLine =>
      'Duikt op hoofdhoogte neer. Glijd eronderdoor.';

  @override
  String get afterHoursCastGremlin => 'Ruisgremlin';

  @override
  String get afterHoursCastGremlinLine =>
      'Hopt over vloer of plafond op je af. Spring eroverheen.';

  @override
  String get afterHoursCastCable => 'Kabelrol';

  @override
  String get afterHoursCastCableLine =>
      'Laag op vloer of plafond. Spring eroverheen.';

  @override
  String get afterHoursCastBanner => 'Bufferbanner';

  @override
  String get afterHoursCastBannerLine =>
      'Glijd onder het bord door. De paal blokkeert de overkant.';

  @override
  String get afterHoursCastSkipIntro => 'Intro overslaan';

  @override
  String get afterHoursCastSkipIntroLine =>
      'Drie seconden sprint die alles kapotmaakt.';

  @override
  String get afterHoursCastPopcorn => 'Popcorn';

  @override
  String get afterHoursCastRollingReel => 'Losse filmspoel';

  @override
  String get afterHoursCastRollingReelLine =>
      'Rolt sneller door je baan dan jij rent. Spring erover.';

  @override
  String get afterHoursCastUsher => 'Zaalwachter';

  @override
  String get afterHoursCastUsherLine =>
      'Loopt op je af en wisselt één keer van baan.';

  @override
  String get afterHoursCastVelvetRope => 'Fluwelen koord';

  @override
  String get afterHoursCastVelvetRopeLine =>
      'Laag. Spring eroverheen of wissel van baan.';

  @override
  String get afterHoursCastPopcornCart => 'Popcornkar';

  @override
  String get afterHoursCastPopcornCartLine =>
      'Te hoog om overheen te springen. Wissel van baan.';

  @override
  String get afterHoursCastFrontRowPass => 'Eersterangspas';

  @override
  String get afterHoursCastMagnet => 'Magneet';

  @override
  String get afterHoursCastMagnetLine =>
      'Trekt acht seconden tickets uit elke baan aan.';

  @override
  String get afterHoursCastTicket => 'Ticket';

  @override
  String get afterHoursCastBug => 'Storingsbug';

  @override
  String get afterHoursCastBugLine => 'Dwaalt willekeurig rond.';

  @override
  String get afterHoursCastTangle => 'Kabelkluwen';

  @override
  String get afterHoursCastTangleLine => 'Achtervolgt langzaam je stekker.';

  @override
  String get afterHoursCastStatic => 'Statisch';

  @override
  String get afterHoursCastStaticLine =>
      'Een dode cel. Verschijnt bij elk derde signaal.';

  @override
  String get afterHoursCastBrick => 'Voedingsblok';

  @override
  String get afterHoursCastBrickLine => 'Een 2×2-blok bij elk vijfde signaal.';

  @override
  String get afterHoursCastGhost => 'Spook';

  @override
  String get afterHoursCastGhostLine =>
      'Vijf seconden overal doorheen, behalve de rand.';

  @override
  String get afterHoursCastSnip => 'Knip';

  @override
  String get afterHoursCastSnipLine =>
      'Knipt de kabel doormidden voor bonuspunten.';

  @override
  String get afterHoursCastSignal => 'Signaal';

  @override
  String get afterHoursCastSignalLine => 'Punten en twee extra segmenten.';

  @override
  String get afterHoursCastShelfCat => 'Plankkat';

  @override
  String get afterHoursCastShelfCatLine =>
      'Geeft een doosje een tik waardoor het sneller schuift.';

  @override
  String get afterHoursCastBluCase => 'Blu-raydoosje';

  @override
  String get afterHoursCastBluCaseLine =>
      'Een titel uit je bibliotheek. Het overschot valt eraf.';

  @override
  String get afterHoursCastSteelbook => 'Steelbook';

  @override
  String get afterHoursCastSteelbookLine =>
      'Elk tiende doosje. Schuift veel sneller.';

  @override
  String get afterHoursCastPerfect => 'Perfecte landing';

  @override
  String get afterHoursCastPerfectLine =>
      'Plaats hem precies goed en de stapel wordt iets breder.';

  @override
  String get afterHoursCastBoxSet => 'Boxset';

  @override
  String get afterHoursCastBoxSetLine =>
      'Drie perfecte landingen op rij maken hem veel breder.';

  @override
  String get afterHoursCastDeadPixel => 'Dode pixel';

  @override
  String get afterHoursCastDeadPixelLine =>
      'Valt uit kapotte blokken. Vangen verkleint de tijdbalk.';

  @override
  String get afterHoursCastMacroblock => 'Macroblok';

  @override
  String get afterHoursCastMacroblockLine => 'Na één treffer verdwenen.';

  @override
  String get afterHoursCastKeyframe => 'Keyframe';

  @override
  String get afterHoursCastKeyframeLine =>
      'Kan drie treffers aan en laat een power-up vallen.';

  @override
  String get afterHoursCastHdrLine =>
      'Een twee keer zo brede tijdbalk, acht seconden lang.';

  @override
  String get afterHoursCastBufferNet => 'Buffer';

  @override
  String get afterHoursCastBufferNetLine =>
      'Een net onder de tijdbalk dat één misser opvangt.';

  @override
  String get afterHoursBufferRunCardTouch =>
      'Tik om te springen, weer in de lucht om te keren. Veeg naar je kant om te glijden.';

  @override
  String get afterHoursPixelPurgeCardRemote =>
      'Met links en rechts beweeg je de tijdbalk.';

  @override
  String get remoteMediaNotificationTitle => 'Melding voor afspelen op afstand';

  @override
  String get remoteMediaNotificationSubtitle =>
      'Toon de mediabediening van het systeem wanneer je op een ander apparaat kijkt';

  @override
  String get remoteActivityWatching => 'Kijken op Moonfin';

  @override
  String get remoteActivityListening => 'Luisteren op Moonfin';

  @override
  String get clickpadSeeking => 'Spoelen met clickpad toestaan';

  @override
  String get clickpadSeekingDescription =>
      'Bepaalt wanneer je met links, rechts en vegen over het touchpad kunt spoelen. Anders toont de eerste klik of veeg de bediening.';

  @override
  String get clickpadSeekingControlsVisible =>
      'Wanneer de bediening zichtbaar is';

  @override
  String get clickpadSeekingPausedOnly => 'Alleen wanneer gepauzeerd';

  @override
  String get topNavbarStyle => 'Stijl bovenste balk';

  @override
  String get topNavbarStyleClassic => 'Klassiek';

  @override
  String get topNavbarStyleTabline => 'Tablijn';

  @override
  String get topNavbarStyleAtlas => 'Atlas';

  @override
  String get topNavbarStyleClassicHint => 'De standaardbalk';

  @override
  String get topNavbarStyleTablineHint =>
      'Teksttabbladen met onderstreping, zonder kader';

  @override
  String get topNavbarStyleAtlasHint =>
      'Tabbladen openen een paneel met snelkoppelingen en artwork';

  @override
  String get sidebarStyle => 'Stijl zijbalk';

  @override
  String get sidebarStyleClassic => 'Klassiek';

  @override
  String get sidebarStyleReel => 'Filmrol';

  @override
  String get sidebarStyleMosaic => 'Mozaïek';

  @override
  String get sidebarStyleClassicHint => 'De standaardzijbalk';

  @override
  String get sidebarStyleReelHint => 'Een wiel dat door de onderdelen draait';

  @override
  String get sidebarStyleMosaicHint =>
      'Een paneel met tegels en artwork van bibliotheken';

  @override
  String navContinueIn(String section) {
    return 'Verder in $section';
  }

  @override
  String navFeatured(String title) {
    return 'Uitgelicht: $title';
  }

  @override
  String get navOpenMenu => 'Menu openen';

  @override
  String get navReelSwipeHint =>
      'Veeg om te draaien, tik in het midden om te kiezen';

  @override
  String siloSectionBecauseYouEnjoy(String genres) {
    return 'Omdat je houdt van $genres';
  }

  @override
  String get siloSectionBecauseYouWatched => 'Omdat je hebt gekeken';

  @override
  String siloSectionBecauseYouWatchedTitle(String title) {
    return 'Omdat je $title hebt gekeken';
  }

  @override
  String get siloSectionForYou => 'Voor jou';

  @override
  String get siloSectionHiddenGems => 'Verborgen parels';

  @override
  String get siloSectionHighlyRatedInLibrary =>
      'Hoog gewaardeerd in je bibliotheek';

  @override
  String get siloSectionNextInYourSeries => 'Volgende in je series';

  @override
  String get siloSectionPickedFromYourHistory => 'Gekozen uit je geschiedenis';

  @override
  String get siloSectionPopularOnServer => 'Populair op deze server';

  @override
  String get siloSectionProfilesLikeYouEnjoyed =>
      'Favoriet bij vergelijkbare profielen';

  @override
  String get siloSectionRandomPicks => 'Willekeurige keuzes';

  @override
  String get siloSectionRecentlyAddedAudiobooks =>
      'Onlangs toegevoegde luisterboeken';

  @override
  String get siloSectionRecentlyAddedEbooks => 'Onlangs toegevoegde e-books';

  @override
  String siloSectionRecentlyAddedIn(String library) {
    return 'Onlangs toegevoegd in $library';
  }

  @override
  String get siloSectionRecentlyAddedManga => 'Onlangs toegevoegde manga';

  @override
  String get siloSectionRecentlyAddedMovies => 'Onlangs toegevoegde films';

  @override
  String get siloSectionRecentlyAddedTv => 'Onlangs toegevoegde series';

  @override
  String get siloSectionRecentlyReleasedAudiobooks =>
      'Onlangs verschenen luisterboeken';

  @override
  String get siloSectionRecentlyReleasedEbooks => 'Onlangs verschenen e-books';

  @override
  String siloSectionRecentlyReleasedEpisodesIn(String library) {
    return 'Onlangs verschenen afleveringen in $library';
  }

  @override
  String siloSectionRecentlyReleasedIn(String library) {
    return 'Onlangs verschenen in $library';
  }

  @override
  String get siloSectionRecentlyReleasedManga => 'Onlangs verschenen manga';

  @override
  String get siloSectionRecentlyReleasedMovies => 'Onlangs verschenen films';

  @override
  String get siloSectionRecommendedForYou => 'Aanbevolen voor jou';

  @override
  String get siloSectionReturningShows => 'Terugkerende series';

  @override
  String get siloSectionSeasonalChristmasClassics => 'Kerstklassiekers';

  @override
  String get siloSectionSeasonalChristmasComedies => 'Kerstkomedies';

  @override
  String get siloSectionSeasonalChristmasFamily => 'Kerst voor het hele gezin';

  @override
  String get siloSectionSeasonalChristmasFavorites => 'Kerstfavorieten';

  @override
  String get siloSectionSeasonalChristmasHallmark => 'Hallmark-kerst';

  @override
  String get siloSectionSeasonalChristmasRomcoms => 'Romantische kerstkomedies';

  @override
  String get siloSectionSeasonalEasterFaith => 'Paasverhalen';

  @override
  String get siloSectionSeasonalEasterFamily => 'Paasfilms';

  @override
  String get siloSectionSeasonalFamilyMovieNightFavorites =>
      'Familiefavorieten';

  @override
  String get siloSectionSeasonalFamilyMovieNight => 'Filmavond met het gezin';

  @override
  String get siloSectionSeasonalHalloweenAnimated => 'Halloween-animatie';

  @override
  String get siloSectionSeasonalHalloweenFamily =>
      'Halloween voor het hele gezin';

  @override
  String get siloSectionSeasonalHalloweenFavorites => 'Halloweenfavorieten';

  @override
  String get siloSectionSeasonalHalloweenHorror => 'Halloweenhorror';

  @override
  String get siloSectionSeasonalHalloweenTv => 'Halloween-tv';

  @override
  String get siloSectionSeasonalNewYearFavorites => 'Nieuwjaarsfilms';

  @override
  String get siloSectionSeasonalSaturdayMorningCartoons =>
      'Tekenfilms op zaterdagochtend';

  @override
  String get siloSectionSeasonalSaturdayMorningModern =>
      'Favorieten op zaterdagochtend';

  @override
  String get siloSectionSeasonalSaturdayMorningNineties =>
      'Zaterdagochtenden uit de jaren 90';

  @override
  String get siloSectionSeasonalStPatricksIrishFilm => 'Ierse film';

  @override
  String get siloSectionSeasonalStPatricksIrishTv => 'Ierse tv';

  @override
  String get siloSectionSeasonalSummerBlockbusters => 'Zomerblockbusters';

  @override
  String get siloSectionSeasonalSummerClassicSummer => 'Klassieke zomerfilms';

  @override
  String get siloSectionSeasonalSummerNostalgia => 'Zomernostalgie';

  @override
  String get siloSectionSeasonalThanksgivingFavorites => 'Thanksgiving-films';

  @override
  String get siloSectionSeasonalThanksgivingFeelGood => 'Feelgoodfavorieten';

  @override
  String get siloSectionSeasonalValentinesFavorites => 'Valentijnsfavorieten';

  @override
  String get siloSectionSeasonalValentinesLoveStories =>
      'Klassieke liefdesverhalen';

  @override
  String get siloSectionSeasonalValentinesRomanticDramas =>
      'Romantische drama\'s';

  @override
  String get siloSectionSeasonalValentinesRomcoms => 'Romcoms voor Valentijn';

  @override
  String get siloSectionSeasonalPicks => 'Seizoenstips';

  @override
  String siloSectionTopGenre(String genre) {
    return 'Top $genre';
  }

  @override
  String get siloSectionTopPicksToday => 'Topkeuzes van vandaag';

  @override
  String get siloSectionTopRated => 'Best beoordeeld';

  @override
  String get siloSectionTopRatedMovies => 'Best beoordeelde films';

  @override
  String get siloSectionTopRatedTv => 'Best beoordeelde series';

  @override
  String get siloSectionTrendingOnServer => 'Trending op de server';

  @override
  String get siloSectionTrendingThisWeek => 'Trending deze week';

  @override
  String get recordingsScopeMine => 'Van mij';

  @override
  String get recordingsScopeEveryone => 'Iedereen';

  @override
  String get myRecordings => 'Mijn opnames';

  @override
  String get myRecordingsEmpty => 'Opnames die je inplant verschijnen hier.';

  @override
  String get addToMyRecordings => 'Toevoegen aan mijn opnames';

  @override
  String get addedToMyRecordings => 'Toegevoegd aan mijn opnames';

  @override
  String get addSeriesToMyRecordings => 'Serie toevoegen aan mijn opnames';

  @override
  String ownerRecordingOne(String name) {
    return '$name neemt dit op';
  }

  @override
  String ownerRecordingTwo(String first, String second) {
    return '$first en $second nemen dit op';
  }

  @override
  String ownerRecordingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count andere gebruikers nemen dit op',
    );
    return '$_temp0';
  }

  @override
  String ownerWaitingOne(String name) {
    return '$name wacht hier ook op';
  }

  @override
  String ownerWaitingTwo(String first, String second) {
    return '$first en $second wachten hier ook op';
  }

  @override
  String ownerWaitingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count andere gebruikers wachten hier ook op',
    );
    return '$_temp0';
  }

  @override
  String sharedCancelOne(String name) {
    return '$name heeft deze ook in Mijn opnames staan. Annuleren stopt de opname voor iedereen.';
  }

  @override
  String sharedCancelTwo(String first, String second) {
    return '$first en $second hebben deze ook in Mijn opnames staan. Annuleren stopt de opname voor iedereen.';
  }

  @override
  String sharedCancelMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count andere gebruikers hebben dit ook in Mijn opnames. Annuleren stopt het voor iedereen.',
    );
    return '$_temp0';
  }

  @override
  String sharedDeleteOne(String name) {
    return '$name heeft dit ook in Mijn opnames staan. Door te verwijderen verdwijnt de opname voor iedereen.';
  }

  @override
  String sharedDeleteTwo(String first, String second) {
    return '$first en $second hebben dit ook in Mijn opnames staan. Door te verwijderen verdwijnt de opname voor iedereen.';
  }

  @override
  String sharedDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count andere gebruikers hebben dit ook in Mijn opnames. Verwijderen haalt het voor iedereen weg.',
    );
    return '$_temp0';
  }

  @override
  String get sharedKeep => 'Houden';

  @override
  String get sharedCancelForEveryone => 'Voor iedereen annuleren';

  @override
  String get sharedDeleteForEveryone => 'Voor iedereen verwijderen';

  @override
  String get sharedSeriesChange =>
      'Andere gebruikers nemen deze serie ook op. Wijzigingen gelden voor iedereen.';

  @override
  String get sharedKeepAsIs => 'Ongewijzigd laten';

  @override
  String get sharedChangeForEveryone => 'Voor iedereen wijzigen';

  @override
  String get showOriginalTitle => 'Originele titel tonen';

  @override
  String get showOriginalTitleDetailsDescription =>
      'Toon de originele titel op detailpagina\'s als deze afwijkt van de vertaalde titel';

  @override
  String get showOriginalTitleLibraryDescription =>
      'Toon de originele titel bij bibliotheekitems als deze afwijkt van de vertaalde titel';

  @override
  String get originalTitleModeOff => 'Uit';

  @override
  String get originalTitleModeReplace => 'Originele titel tonen';

  @override
  String get originalTitleModeSubtitle => 'Tonen als ondertitel';

  @override
  String get originalTitleModeParentheses => 'Tonen tussen haakjes';

  @override
  String get readerLayoutSingle => 'Eén pagina';

  @override
  String get readerLayoutTwoPage => 'Twee pagina\'s';

  @override
  String get readerLayoutVertical => 'Verticaal';

  @override
  String get readerRightToLeft => 'Rechts naar links (manga)';

  @override
  String get readerLeftToRight => 'Links naar rechts';

  @override
  String get readerThumbnails => 'Miniaturen';

  @override
  String get readerHighlight => 'Markeren';

  @override
  String get readerHighlightSaved => 'Markering opgeslagen';

  @override
  String get readerTextSelected => 'Tekst geselecteerd';

  @override
  String get readerSearchInDocument => 'Zoeken in document';

  @override
  String get readerContents => 'Inhoud';

  @override
  String get readerHighlights => 'Markeringen';

  @override
  String get readerNoHighlights => 'Nog geen markeringen';

  @override
  String get readerSettings => 'Leesinstellingen';

  @override
  String get readerThemeOriginal => 'Origineel';

  @override
  String get readerThemePaper => 'Papier';

  @override
  String get readerThemeQuiet => 'Rustig';

  @override
  String get readerThemeCalm => 'Rustig';

  @override
  String get readerThemeNight => 'Nacht';

  @override
  String get readerFontSystem => 'Systeem';

  @override
  String get readerFontSerif => 'Serif';

  @override
  String get readerFontSans => 'Schreefloos';

  @override
  String get readerFontMono => 'Mono';

  @override
  String get readerJustify => 'Uitvullen';

  @override
  String get readerBold => 'Vet';

  @override
  String get readerScroll => 'Scrollen';

  @override
  String get readerInvertColors => 'Kleuren omkeren';

  @override
  String get readerMarkRead => 'Markeren als gelezen';

  @override
  String get readerReload => 'Opnieuw laden';

  @override
  String get readerFontBook => 'Boek';

  @override
  String get readerLinkFailed => 'Kan deze link niet openen';

  @override
  String get readerFitPage => 'Hele pagina';

  @override
  String get readerFitWidth => 'Paginabreedte';

  @override
  String get readerFitHeight => 'Paginahoogte';

  @override
  String get readerZoom => 'Zoom';

  @override
  String get readerReadNextIssue => 'Volgend nummer lezen';

  @override
  String get readerPdfWrongPassword =>
      'Dit wachtwoord werkt niet voor deze PDF';

  @override
  String get shufflePickBadge => 'HELP ME KIEZEN';

  @override
  String shufflePickProgress(int current, int total) {
    return 'Vraag $current van $total';
  }

  @override
  String shufflePickProgressShort(int current, int total) {
    return '$current van $total';
  }

  @override
  String get shufflePickYourAnswers => 'JOUW ANTWOORDEN';

  @override
  String get shufflePickChange => 'Wijzigen';

  @override
  String shufflePickQuestionCaption(int number) {
    return 'VRAAG $number';
  }

  @override
  String get shufflePickTypeTitle => 'Film of serie?';

  @override
  String get shufflePickTypeSub => 'Kies een optie, of laat het open.';

  @override
  String get shufflePickMovie => 'Een film';

  @override
  String get shufflePickShow => 'Een serie';

  @override
  String get shufflePickEither => 'Beide';

  @override
  String get shufflePickAnythingGoes => 'Alles mag';

  @override
  String get shufflePickMovieOrShow => 'Film of serie';

  @override
  String shufflePickMovieCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString films',
      one: '1 film',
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
      other: '$countString series',
      one: '1 serie',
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
      other: '$countString titels',
      one: '1 titel',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickLibraryTitle => 'Welke bibliotheek?';

  @override
  String get shufflePickLibrarySubMovies =>
      'Alleen bibliotheken met films worden getoond.';

  @override
  String get shufflePickLibrarySubShows =>
      'Alleen bibliotheken met series worden getoond.';

  @override
  String get shufflePickLibrarySubBoth =>
      'Alleen bibliotheken met films of series worden getoond.';

  @override
  String get shufflePickAllLibraries => 'Alle bibliotheken';

  @override
  String get shufflePickGenreTitle => 'Al een genre in gedachten?';

  @override
  String get shufflePickGenreSub => 'Kies er een, of laat het open.';

  @override
  String get shufflePickAnyGenre => 'Elk genre';

  @override
  String get shufflePickTimeTitle => 'Hoeveel tijd heb je?';

  @override
  String get shufflePickTimeSub =>
      'We kiezen alleen films die binnen die tijd passen.';

  @override
  String get shufflePickTimeShort => 'Korter dan 90 minuten';

  @override
  String get shufflePickTimeShortHint => 'Iets korts';

  @override
  String get shufflePickTimeNormal => 'Ongeveer 2 uur';

  @override
  String get shufflePickTimeNormalHint => 'Een gewone filmavond';

  @override
  String get shufflePickTimeLong => 'Een epos';

  @override
  String get shufflePickTimeLongHint => 'Lange films welkom';

  @override
  String get shufflePickDoesntMatter => 'Maakt niet uit';

  @override
  String get shufflePickAnyLength => 'Elke lengte';

  @override
  String get shufflePickSeenTitle => 'Al eerder gezien?';

  @override
  String get shufflePickSeenSub =>
      'Ga voor iets nieuws of kies een oude favoriet.';

  @override
  String get shufflePickSomethingNew => 'Iets nieuws';

  @override
  String get shufflePickSomethingNewHint => 'Nog niet bekeken';

  @override
  String get shufflePickRewatch => 'Opnieuw kijken';

  @override
  String get shufflePickRewatchHint => 'Een oude favoriet';

  @override
  String get shufflePickSeenOrNot => 'Gezien of niet';

  @override
  String get shufflePickProgressTitle => 'Iets nieuws of verder kijken?';

  @override
  String get shufflePickProgressSub => 'Start een nieuwe serie of kijk verder.';

  @override
  String get shufflePickStartNew => 'Iets nieuws starten';

  @override
  String get shufflePickStartNewHint =>
      'Series waar je nog niet aan bent begonnen';

  @override
  String get shufflePickKeepWatching => 'Verder kijken';

  @override
  String get shufflePickKeepWatchingHint => 'Verdergaan waar je gebleven was';

  @override
  String get shufflePickNewOrStarted => 'Nieuw of bezig';

  @override
  String get shufflePickSurprise => 'Verras me';

  @override
  String get shufflePickPicked => 'VOOR JOU GEKOZEN';

  @override
  String get shufflePickClosest => 'DICHTSTBIJZIJNDE MATCH';

  @override
  String shufflePickRelaxed(int count, String answers) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Niets voldeed aan alle antwoorden, dus deze keuze negeert je antwoorden voor $answers.',
      one:
          'Niets voldeed aan alle antwoorden, dus deze keuze negeert je antwoord voor $answers.',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickRelaxSeen => 'al gezien';

  @override
  String get shufflePickRelaxProgress => 'nieuw of bezig';

  @override
  String get shufflePickRelaxTime => 'tijd';

  @override
  String get shufflePickRelaxGenre => 'genre';

  @override
  String get shufflePickRelaxLibrary => 'bibliotheek';

  @override
  String shufflePickAnd(String first, String second) {
    return '$first en $second';
  }

  @override
  String get shufflePickMoreInfo => 'Meer info';

  @override
  String get shufflePickNotThisOne => 'Niet deze';

  @override
  String get shufflePickShuffleAgain => 'Opnieuw kiezen';

  @override
  String get shufflePickStartOver => 'Opnieuw beginnen';

  @override
  String shufflePickCount(int current, int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'Keuze $current van $totalString resultaten',
      one: 'Keuze $current van 1 resultaat',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickAlsoFits => 'OOK EEN MATCH';

  @override
  String get shufflePickInProgress => 'Bezig';

  @override
  String get shufflePickNothing => 'Niets om uit te kiezen';

  @override
  String get shufflePickLoadFailed => 'Laden vanaf de server mislukt.';

  @override
  String get subtitleSyncTitle => 'Synchroniseren met audio';

  @override
  String get subtitleSyncAction => 'Synchroniseren';

  @override
  String get subtitleSyncReset => 'Timing herstellen';

  @override
  String get subtitleSyncOriginalTiming => 'Oorspronkelijke timing';

  @override
  String get subtitleSyncHint =>
      'De server luistert naar de audio en past de timing van de ondertiteling aan. Bij een lange video kan dit enkele minuten duren.';

  @override
  String get subtitleSyncQueued => 'Wachten op de server';

  @override
  String get subtitleSyncAnalyzing => 'Luisteren naar audio';

  @override
  String get subtitleSyncMatching => 'Ondertiteling uitlijnen';

  @override
  String get subtitleSyncAlreadySynced =>
      'De ondertiteling loopt al gelijk met de audio.';

  @override
  String get subtitleSyncNoMatch =>
      'Deze ondertiteling past niet bij de audio. Deze hoort waarschijnlijk bij een andere versie.';

  @override
  String get subtitleSyncNoAudio =>
      'De server kan de audio van deze video niet lezen.';

  @override
  String get subtitleSyncUnavailable =>
      'De server kan de ondertiteling nu niet synchroniseren. Probeer het later opnieuw.';

  @override
  String get subtitleSyncChanged =>
      'De ondertiteling is gewijzigd tijdens het synchroniseren. Probeer het opnieuw.';

  @override
  String get subtitleSyncFailed =>
      'De ondertiteling kon niet worden gesynchroniseerd.';

  @override
  String get subtitleSyncResetDone => 'Oorspronkelijke timing hersteld.';

  @override
  String get subtitleSyncError =>
      'Kan de synchronisatie voor ondertiteling op de server niet bereiken.';

  @override
  String get subtitleSyncForbidden =>
      'Dit account kan geen ondertiteling synchroniseren.';

  @override
  String subtitleSyncSynced(String offset) {
    return 'Gesynchroniseerd ($offset)';
  }

  @override
  String get subtitleSyncStillRunning =>
      'De server is nog bezig met synchroniseren. De nieuwe timing verschijnt de volgende keer dat de ondertiteling wordt geladen.';

  @override
  String get favoriteMoviesRow => 'Favoriete films';

  @override
  String get favoriteSeriesRow => 'Favoriete series';

  @override
  String get favoriteEpisodesRow => 'Favoriete afleveringen';

  @override
  String get favoritePeopleRow => 'Favoriete personen';

  @override
  String get favoriteArtistsRow => 'Favoriete artiesten';

  @override
  String get favoriteMusicVideosRow => 'Favoriete muziekvideo\'s';

  @override
  String get favoriteAlbumsRow => 'Favoriete albums';

  @override
  String get favoriteSongsRow => 'Favoriete nummers';

  @override
  String get imdbListsTitle => 'IMDb-lijsten';

  @override
  String get imdbListsSubtitle => 'Sorteer de rijen met IMDb-toplijsten.';

  @override
  String get tmdbListsTitle => 'TMDB-lijsten';

  @override
  String get tmdbListsSubtitle => 'Sorteer de rijen met TMDB-toplijsten.';

  @override
  String get tmdbListsNeedsKey =>
      'Er moet een API-sleutel voor TMDB worden ingesteld in de Moonbase-instellingen om deze functie te gebruiken.';

  @override
  String get seerrRowsTitle => 'Seerr-rijen';

  @override
  String get seerrRowsSubtitle => 'Stel de Ontdekken-rijen van Seerr in.';

  @override
  String get customRowsTitle => 'Aangepaste rijen';

  @override
  String get customRowsSubtitle =>
      'GEAVANCEERD: Stel aangepaste Home-rijen uit verschillende bronnen in.';

  @override
  String get mediaTypeBadgesTitle => 'Badges voor mediatype';

  @override
  String get mediaTypeBadgesSubtitle =>
      'Toon de labels FILM / SERIE op kaarten in externe Home-rijen';

  @override
  String get refreshCustomRowsTitle => 'Aangepaste rijen vernieuwen';

  @override
  String get refreshCustomRowsSubtitle =>
      'Forceer een volledige update van de caches voor aangepaste rijen.';

  @override
  String get refreshCustomRowsProgressTitle => 'Aangepaste rijen vernieuwen';

  @override
  String get refreshCustomRowsProgressBody =>
      'Je aangepaste rijen worden vernieuwd en de caches worden bijgewerkt...';

  @override
  String get refreshCustomRowsDone => 'Je aangepaste rijen zijn vernieuwd.';

  @override
  String refreshCustomRowsFailed(String detail) {
    return 'Aangepaste rijen vernieuwen mislukt: $detail';
  }

  @override
  String get rewatchRowTitle => 'Opnieuw bekijken';

  @override
  String get displayRewatchRow => 'Rij Opnieuw bekijken tonen';

  @override
  String get displayRewatchRowSubtitle =>
      'Rij \'Opnieuw bekijken\' tonen in Home-secties.';

  @override
  String get rewatchSortDescription =>
      'Kies de sorteermethode voor voltooide items';

  @override
  String get rewatchSortRecentlyWatched => 'Recent bekeken';

  @override
  String get rewatchSortRandom => 'Willekeurig';

  @override
  String get rewatchIncludeMovies => 'Inclusief films';

  @override
  String get rewatchIncludeMoviesSubtitle =>
      'Bekeken films tonen in de rij \'Opnieuw bekijken\'';

  @override
  String get rewatchIncludeShows => 'Inclusief series';

  @override
  String get rewatchIncludeShowsSubtitle =>
      'Bekeken tv-series tonen in de rij \'Opnieuw bekijken\'';

  @override
  String get rewatchIncludeCollections => 'Inclusief collecties';

  @override
  String get rewatchIncludeCollectionsSubtitle =>
      'Bekeken collecties tonen in de rij \'Opnieuw bekijken\'';

  @override
  String get homeRowKindCollections => 'Collectierij';

  @override
  String homeRowKindCollectionsFrom(String server) {
    return 'Collectierij van $server';
  }

  @override
  String get homeRowKindGenres => 'Rij met genres';

  @override
  String get homeRowKindPlaylists => 'Rij met afspeellijsten';

  @override
  String get homeRowKindAudio => 'Audiorij';

  @override
  String get stillWatchingPromptDescription =>
      'Vragen om verder te kijken na X opeenvolgende afleveringen.';

  @override
  String get audioRedetectTitle =>
      'Opnieuw detecteren en aanbevolen instellingen toepassen';

  @override
  String get audioRedetectSubtitle =>
      'Voer de audiodetectie opnieuw uit en herstel de aanbevolen instellingen.';

  @override
  String get iptvSourcesTitle => 'IPTV & Live TV Sources';

  @override
  String get iptvSourcesSubtitle =>
      'Toggle server tuners and add Xtream Codes or M3U playlists';

  @override
  String get iptvServerTunersSection => 'Server Tuners & Live TV';

  @override
  String get iptvPlaylistsSection => 'IPTV Playlists';

  @override
  String get iptvNoServerTuners => 'No Live TV tuners detected on this server.';

  @override
  String get iptvNoPlaylists => 'No IPTV playlists added yet.';

  @override
  String get iptvAddXtream => 'Add Xtream Codes';

  @override
  String get iptvAddM3u => 'Add M3U Playlist';

  @override
  String get iptvEditPlaylist => 'Edit Playlist';

  @override
  String get iptvPlaylistName => 'Playlist Name';

  @override
  String get iptvServerUrl => 'Server URL';

  @override
  String get iptvUsername => 'Username';

  @override
  String get iptvPassword => 'Password';

  @override
  String get iptvM3uUrl => 'M3U Playlist URL';

  @override
  String get iptvXmltvUrlOptional => 'XMLTV Guide URL (optional)';

  @override
  String get iptvStreamFormat => 'Stream Format';

  @override
  String get iptvTestConnection => 'Test Connection';

  @override
  String get iptvTesting => 'Testing...';

  @override
  String iptvTestSuccess(int channels, int groups) {
    return 'Connected: $channels channels in $groups groups';
  }

  @override
  String get iptvTestInvalidAddress =>
      'Please enter a name and valid URL/credentials.';

  @override
  String get iptvTestAuthFailed =>
      'Authentication failed. Check username, password, and account status.';

  @override
  String iptvTestNetworkError(String detail) {
    return 'Could not reach server ($detail).';
  }

  @override
  String get iptvTestBadResponse => 'Server returned an unexpected response.';

  @override
  String get iptvTestEmpty => 'Connected, but no channels were found.';

  @override
  String get iptvRefreshPlaylist => 'Refresh';

  @override
  String get iptvDeletePlaylistTitle => 'Remove playlist?';

  @override
  String iptvDeletePlaylistBody(String name) {
    return 'Remove \"$name\" and its saved credentials from this device?';
  }

  @override
  String iptvPlaylistRefreshed(String name) {
    return 'Cache cleared for \"$name\".';
  }

  @override
  String get iptvPasswordSavedHint => 'Stored securely on this device';

  @override
  String get guideGroupsButton => 'Groups';

  @override
  String get guideSearchButton => 'Search';

  @override
  String get guideAllChannels => 'All Channels';

  @override
  String get guideAllSources => 'All Sources';

  @override
  String get guideSourcesSection => 'Sources & Tuners';

  @override
  String get guideGroupsSection => 'Channel Groups';

  @override
  String get guideManageSources => 'Manage Tuners & Playlists...';

  @override
  String get guideSearchGroupsHint => 'Search groups...';

  @override
  String get guideSearchHint => 'Search channels or shows...';

  @override
  String get guideSearchChannelsSection => 'Channels';

  @override
  String get guideSearchProgramsSection => 'Programs';

  @override
  String guideApplySearchFilter(String query) {
    return 'Filter guide by \"$query\"';
  }

  @override
  String get guideNoSearchResults => 'No matching channels or programs.';

  @override
  String get guideNoGroups => 'No channel groups available.';

  @override
  String get guideClearFilters => 'Clear filters';

  @override
  String get guideLiveBadge => 'LIVE';
}
