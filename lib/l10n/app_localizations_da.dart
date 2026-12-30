// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Danish (`da`).
class AppLocalizationsDa extends AppLocalizations {
  AppLocalizationsDa([String locale = 'da']) : super(locale);

  @override
  String get appTitle => 'Moonfin';

  @override
  String get animeMarkerFiller => 'Filler';

  @override
  String get animeMarkerMixed => 'Blandet';

  @override
  String get animeMarkerAnimeCanon => 'Anime-kanon';

  @override
  String get animeMarkerMangaCanon => 'Manga-kanon';

  @override
  String get animeMarkerSubbed => 'Tekstet';

  @override
  String get animeMarkerDubbed => 'Dubbet';

  @override
  String get animeMarkerSubbedAndDubbed => 'Tekstet/dubbet';

  @override
  String get animeMarkerSubbedShort => 'Sub';

  @override
  String get animeMarkerDubbedShort => 'Dub';

  @override
  String get animeMarkerSubbedAndDubbedShort => 'Sub/Dub';

  @override
  String get animeMarkerPending => 'Afventer';

  @override
  String get animeMarkerRecap => 'Resumé';

  @override
  String get interfaceLanguage => 'Sprog i brugerflade';

  @override
  String get systemLanguageDefault => 'Samme som system';

  @override
  String get signIn => 'Log ind';

  @override
  String get signingIn => 'Logger ind...';

  @override
  String get empty => 'Tom';

  @override
  String connectingToServer(String serverName) {
    return 'Opretter forbindelse til $serverName';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'Adgangskode';

  @override
  String get username => 'Brugernavn';

  @override
  String get email => 'E-mail';

  @override
  String get quickConnectInstruction =>
      'Indtast denne kode på din servers web-dashboard:';

  @override
  String get quickConnectScanHint =>
      'Eller scan denne med en telefon, der er logget ind på din server';

  @override
  String get quickConnectTapOrScanHint =>
      'Tryk for at godkende i din browser, eller scan den med en anden enhed';

  @override
  String get timesUpTitle => 'Tiden er gået';

  @override
  String get timesUpMessage => 'Denne konto er ikke tilgængelig lige nu.';

  @override
  String timesUpMessageNamed(String name) {
    return 'Kontoen for $name er ikke tilgængelig lige nu.';
  }

  @override
  String timesUpBackIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Tilbage om $minutes minutter',
      one: 'Tilbage om 1 minut',
    );
    return '$_temp0';
  }

  @override
  String timesUpResumesToday(String time) {
    return 'Du kan bruge den igen i dag kl. $time.';
  }

  @override
  String timesUpResumesTomorrow(String time) {
    return 'Du kan bruge den igen i morgen kl. $time.';
  }

  @override
  String timesUpResumesOn(String day, String time) {
    return 'Du kan bruge den igen $day kl. $time.';
  }

  @override
  String get waitingForAuthorization => 'Venter på godkendelse...';

  @override
  String get back => 'Tilbage';

  @override
  String get serverUnavailable => 'Serveren er ikke tilgængelig';

  @override
  String get loginFailed => 'Login mislykkedes';

  @override
  String get loginForbidden =>
      'Denne konto kan ikke logge ind lige nu. Den kan være uden for sine tilladte tidsrum, låst eller deaktiveret. Prøv igen senere, eller spørg en administrator.';

  @override
  String quickConnectUnavailable(String detail) {
    return 'QuickConnect er ikke tilgængelig: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'QuickConnect er ikke tilgængelig ($status): $detail';
  }

  @override
  String get whosWatching => 'Hvem ser med?';

  @override
  String get signedInOnThisDevice => 'Logget ind på denne enhed';

  @override
  String get pinRequired => 'PIN påkrævet';

  @override
  String get passwordRequired => 'Adgangskode påkrævet';

  @override
  String continueAsUser(String name) {
    return 'Fortsæt som $name';
  }

  @override
  String switchToUser(String name) {
    return 'Skift til $name';
  }

  @override
  String signedInAsOnServer(String user, String server) {
    return 'Logget ind som $user på $server';
  }

  @override
  String get accountActive => 'Aktiv';

  @override
  String get profilePictureChange => 'Skift billede';

  @override
  String get profilePictureRemove => 'Fjern billede';

  @override
  String get profilePictureEditHint => 'Skift profilbillede';

  @override
  String profilePictureUnsupported(String server) {
    return 'Dette billede kan ikke bruges som profilbillede på $server';
  }

  @override
  String get profilePictureFailed => 'Kunne ikke opdatere profilbilledet';

  @override
  String get avatarPickerTitle => 'Vælg en avatar';

  @override
  String get avatarPickerSubtitle =>
      'Dette bliver dit profilbillede på denne server.';

  @override
  String get avatarPickerPeople => 'Personer';

  @override
  String get avatarPickerAnimals => 'Dyr';

  @override
  String get avatarPickerUse => 'Brug denne avatar';

  @override
  String get avatarPickerUpdated => 'Profilbillede opdateret';

  @override
  String get avatarPickerUploadPhoto => 'Upload et foto';

  @override
  String get avatarPickerNow => 'Nu';

  @override
  String get avatarPickerNew => 'Ny';

  @override
  String get avatarPickerYourPicture => 'Dit nuværende billede';

  @override
  String get avatarPickerKeepCurrent => 'Behold dit nuværende billede';

  @override
  String get addUser => 'Tilføj bruger';

  @override
  String get selectServer => 'Vælg server';

  @override
  String appVersionFooter(String version) {
    return 'Moonfin version $version';
  }

  @override
  String get savedServers => 'Gemte servere';

  @override
  String get discoveredServers => 'Fundne servere';

  @override
  String get noneFound => 'Ingen fundet';

  @override
  String get unableToConnectToServer =>
      'Kan ikke oprette forbindelse til serveren';

  @override
  String get addServer => 'Tilføj server';

  @override
  String get embyConnect => 'Emby Connect';

  @override
  String get removeServer => 'Fjern server';

  @override
  String removeServerConfirmation(String serverName) {
    return 'Vil du fjerne \"$serverName\" fra dine servere?';
  }

  @override
  String get cancel => 'Annullér';

  @override
  String get remove => 'Fjern';

  @override
  String get connectToServer => 'Opret forbindelse til server';

  @override
  String get serverAddress => 'Server-adresse';

  @override
  String get serverAddressHint => 'https://din-server.eksempel.dk';

  @override
  String get connect => 'Forbind';

  @override
  String get secureStorageUnavailable =>
      'Sikker opbevaring er ikke tilgængelig';

  @override
  String get secureStorageUnavailableMessage =>
      'Moonfin kunne ikke få adgang til din systemnøglering. Login kan fortsætte, men sikker token-opbevaring er muligvis ikke tilgængelig, før nøgleringen er låst op.';

  @override
  String get ok => 'OK';

  @override
  String get settingsAppearanceTheme => 'App-tema';

  @override
  String get detailScreenStyle => 'Detaljeskærmens stil';

  @override
  String get detailScreenStyleSubtitle =>
      'Klassisk er det oprindelige centrerede Moonfin-layout. Moderne er et responsivt, filmisk layout.';

  @override
  String detailScreenStyleTreeDescription(String themeName) {
    return 'Bruges til musik, bøger og afspilningslister, mens layoutet fra $themeName er slået til';
  }

  @override
  String get detailScreenStyleMoonfin => 'Klassisk';

  @override
  String get detailScreenStyleModern => 'Moderne';

  @override
  String get detailScreenStyleSpotlight => 'Spotlight';

  @override
  String get spotlightMoreActions => 'Flere handlinger';

  @override
  String get spotlightCastCrewStudios => 'Medvirkende, filmhold og studier';

  @override
  String get spotlightChaptersExtras => 'Kapitler og ekstramateriale';

  @override
  String get spotlightFileDetails => 'Fildetaljer';

  @override
  String get spotlightSimilarRecommendations => 'Lignende og anbefalinger';

  @override
  String get spotlightSeasonsEpisodes => 'Sæsoner og afsnit';

  @override
  String get spotlightMoreEpisodes => 'Flere afsnit';

  @override
  String get spotlightFilmography => 'Filmografi';

  @override
  String get spotlightCollectionsCard => 'Kollektioner';

  @override
  String get spotlightPlaylistOrder => 'Afspilningsrækkefølge';

  @override
  String get spotlightMoviesAndShows => 'Film og serier';

  @override
  String get spotlightSimilarSeerr => 'Lignende (Seerr)';

  @override
  String get spotlightRecommendationsSeerr => 'Anbefalinger (Seerr)';

  @override
  String spotlightPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count personer',
      one: '1 person',
    );
    return '$_temp0';
  }

  @override
  String spotlightFactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fakta',
      one: '1 faktum',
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
      other: '$count studier',
      one: '1 studie',
    );
    return '$_temp0';
  }

  @override
  String spotlightChaptersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kapitler',
      one: '1 kapitel',
    );
    return '$_temp0';
  }

  @override
  String spotlightExtrasCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ekstraelementer',
      one: '1 ekstraelement',
    );
    return '$_temp0';
  }

  @override
  String spotlightSeasonsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sæsoner',
      one: '1 sæson',
    );
    return '$_temp0';
  }

  @override
  String spotlightEpisodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count afsnit',
      one: '1 afsnit',
    );
    return '$_temp0';
  }

  @override
  String spotlightMoviesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count film',
      one: '1 film',
    );
    return '$_temp0';
  }

  @override
  String spotlightShowsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count serier',
      one: '1 serie',
    );
    return '$_temp0';
  }

  @override
  String spotlightTracksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count numre',
      one: '1 nummer',
    );
    return '$_temp0';
  }

  @override
  String spotlightItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementer',
      one: '1 element',
    );
    return '$_temp0';
  }

  @override
  String spotlightAlbumsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count album',
      one: '1 album',
    );
    return '$_temp0';
  }

  @override
  String spotlightCollectionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count samlinger',
      one: '1 samling',
    );
    return '$_temp0';
  }

  @override
  String spotlightTitlesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count titler',
      one: '1 titel',
    );
    return '$_temp0';
  }

  @override
  String get detailScreenStyleNouveau => 'Nouveau';

  @override
  String get detailScreenStyleMinimalist => 'Minimalistisk';

  @override
  String get detailScreenStyleStage => 'Scene';

  @override
  String get detailScreenStylePremiere => 'Premiere';

  @override
  String get detailScreenStyleQuickLook => 'Hurtigt overblik';

  @override
  String get detailScreenStyleFrost => 'Frost';

  @override
  String get detailScreenStyleMarquee => 'Marquee';

  @override
  String get quickLookOpenFullPage => 'Åbn hele siden';

  @override
  String get quickLookBackToClose => 'Tilbage for at lukke';

  @override
  String quickLookSeasonPlayed(int played, int total) {
    return '$played af $total';
  }

  @override
  String get expandedTabs => 'Udvidede faneblade';

  @override
  String get expandedTabsSubtitle =>
      'Vis automatisk indholdet, når du bladrer gennem faneblade. Slå fra for at åbne og lukke hvert faneblad manuelt.';

  @override
  String get showTechnicalDetails => 'Vis tekniske detaljer?';

  @override
  String get showTechnicalDetailsSubtitle =>
      'Vis codec, opløsning og streamoplysninger i banneroversigten';

  @override
  String get detailShowFullDate => 'Vis fuld dato';

  @override
  String get detailShowFullDateSubtitle =>
      'Vis den fulde udgivelses- eller sendedato i stedet for kun årstallet på detaljesider';

  @override
  String get recommendationSystem => 'Anbefalingssystem';

  @override
  String get recommendationSystemSubtitle =>
      'Brug Moonfin Anbefaler-algoritmen til dit lokale bibliotek eller TMDb\'s lighedsmålinger online. Bemærk: Onlineanbefalinger kræver Seerr-integration.';

  @override
  String get recommendationSystemMoonfin => 'Moonfin Anbefaler';

  @override
  String get recommendationSystemJellyfin => 'Serveren anbefaler';

  @override
  String get recommendationSystemTmdb => 'TMDb-lighed';

  @override
  String get recommendationSystemHybrid => 'Hybrid';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'Begræns efter aldersgrænse?';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'Begræns forslag fra Moonfin Anbefaler efter målmediets aldersgrænse';

  @override
  String get interfaceStyle => 'Grænsefladestil';

  @override
  String get interfaceStyleSubtitle =>
      'Automatisk tilpasser sig din enhed. Vælg Apple eller Material for at fastlåse et udseende.';

  @override
  String get appIcon => 'App-ikon';

  @override
  String get appIconClassic => 'Klassisk';

  @override
  String get appIconDeepSea => 'Dybhav';

  @override
  String get appIconPearl => 'Perle';

  @override
  String get appIconAurora => 'Nordlys';

  @override
  String get appIconDusk => 'Skumring';

  @override
  String get appIconEmber => 'Glød';

  @override
  String get appIconLagoon => 'Lagune';

  @override
  String get appIconGilded => 'Forgyldt';

  @override
  String get appIconNeon => 'Neon';

  @override
  String get appIconGraphite => 'Grafit';

  @override
  String get appIconBlossom => 'Blomst';

  @override
  String get appIconStarlight => 'Stjernelys';

  @override
  String get appIconAndroidCloses =>
      'Moonfin lukker for at skifte ikon. Åbn appen igen fra det nye ikon.';

  @override
  String get interfaceStyleAutomatic => 'Automatisk';

  @override
  String get interfaceStyleApple => 'Apple';

  @override
  String get interfaceStyleMaterial => 'Material';

  @override
  String get interfaceLayout => 'Brugerfladelayout';

  @override
  String get interfaceLayoutSubtitle =>
      'Tilsidesæt det registrerede layout, hvis denne enhed genkendes forkert. Genstart Moonfin, for at ændringerne træder i kraft.';

  @override
  String get interfaceLayoutAutomatic => 'Automatisk';

  @override
  String get interfaceLayoutTv => 'TV';

  @override
  String get interfaceLayoutDesktop => 'Computer';

  @override
  String get interfaceLayoutPhone => 'Telefon';

  @override
  String get glassQuality => 'Glaskvalitet';

  @override
  String get oledMode => 'OLED Tilstand';

  @override
  String get oledModeSubtitle =>
      'Dybere sort og forbedre illustrationer. Virker bedst på OLED skærme.';

  @override
  String get oledModeSubtle => 'Fin';

  @override
  String get oledModeVivid => 'Levende';

  @override
  String get glassQualitySubtitle =>
      'Auto vælger den bedste glaseffekt til denne enhed. Fuld fremtvinger ægte sløring; Reduceret bruger et let glas, der sparer GPU-strøm.';

  @override
  String get glassQualityAuto => 'Auto';

  @override
  String get glassQualityFull => 'Fuld';

  @override
  String get glassQualityReduced => 'Reduceret';

  @override
  String get performanceMode => 'Ydeevne';

  @override
  String get performanceModeSubtitle =>
      'Automatisk måler denne enhed og skruer ned på enheder med begrænset hukommelse, så der gemmes færre billeder i hukommelsen, og trailere vises som stillbilleder. Træder fuldt i kraft ved næste start.';

  @override
  String get performanceModeAuto => 'Automatisk';

  @override
  String get performanceModeStandard => 'Standard';

  @override
  String get performanceModeReduced => 'Reduceret';

  @override
  String get rendererMode => 'Renderer';

  @override
  String get rendererModeSubtitle =>
      'Automatisk bruger Impeller på enheder, hvor grafikken kører Impeller flydende, og Skia alle andre steder. Vælg Skia, hvis animationer eller video ser forkert ud. Træder i kraft ved næste start.';

  @override
  String get rendererModeAuto => 'Automatisk';

  @override
  String get rendererModeSkia => 'Skia';

  @override
  String get trailerPreviewHeldBack =>
      'Slået fra, fordi Ydeevne er sat til Reduceret på denne enhed';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'Skift mellem Moonfin og Neon Pulse uden at genstarte appen';

  @override
  String get customThemeTitle => 'Brugerdefineret tema';

  @override
  String get customThemeSubtitle =>
      'Brugerdefinerede temaer ændrer visuelle elementer i hele Moonfin. Vælg en af disse muligheder, der passer til din stil.';

  @override
  String get keyboardStyle => 'Tastaturstil';

  @override
  String get keyboardStyleDescription =>
      'Indbygget bruger dit tv\'s eget tastatur. Klassisk er det oprindelige Moonfin-tastatur. Glas er et frostet panel med større taster. Fastgjort fylder bunden af skærmen og viser det, du skriver, over tasterne.';

  @override
  String get keyboardStyleNative => 'Indbygget';

  @override
  String get keyboardStyleClassic => 'Klassisk';

  @override
  String get keyboardStyleGlass => 'Glas';

  @override
  String get keyboardStyleDocked => 'Fastgjort';

  @override
  String get keyboardSpace => 'mellemrum';

  @override
  String get keyboardHoldForAccents => 'hold nede for accenttegn';

  @override
  String get keyboardClose => 'luk';

  @override
  String get controller => 'Controller';

  @override
  String get gamepadNavigation => 'Gamepad-navigation';

  @override
  String get gamepadNavigationDescription =>
      'Lad en tilsluttet spilcontroller flytte fokus og vælge elementer';

  @override
  String get themeMoonfin => 'Moonfin';

  @override
  String get themeMoonfinSubtitle =>
      'Det nuværende Moonfin-udseende, som alle vil komme til at elske';

  @override
  String get themeNeonPulse => 'Neonpuls';

  @override
  String get themeNeonPulseSubtitle =>
      'Synthwave-styling med magenta glød, cyan tekst og stærkere kromkontrast';

  @override
  String get themeGlass => 'Glas';

  @override
  String get themeGlassSubtitle =>
      'Flydende glas-design med en glidende gradientbaggrund, frostede overflader og Apple-blå accentfarve';

  @override
  String get theme8BitHero => '8-bit-helt';

  @override
  String get theme8BitHeroSubtitle =>
      'Retro pixelart-design med en fed palet, kantede rammer, hårde slagskygger og en pixelskrifttype';

  @override
  String get embyConnectSignInSubtitle => 'Log ind med din Emby Connect-konto';

  @override
  String get emailOrUsername => 'E-mail eller brugernavn';

  @override
  String get selectAServer => 'Vælg en server';

  @override
  String get tryAgain => 'Prøv igen';

  @override
  String get noLinkedServers =>
      'Ingen servere knyttet til denne Emby Connect-konto';

  @override
  String get invalidEmbyConnectCredentials =>
      'Ugyldige Emby Connect-legitimationsoplysninger';

  @override
  String get invalidEmbyConnectLogin =>
      'Ugyldigt Emby Connect brugernavn eller adgangskode';

  @override
  String get embyConnectExchangeNotSupported =>
      'Serveren understøtter ikke Emby Connect-udveksling';

  @override
  String get embyConnectNetworkError =>
      'Netværksfejl under kontakt til Emby Connect eller den valgte server';

  @override
  String get signInWithPlex => 'Log ind med Plex';

  @override
  String get plexLinkInstructions =>
      'Gå til plex.tv/link på en hvilken som helst enhed, og indtast denne kode';

  @override
  String get plexOpenLink => 'Åbn plex.tv/link';

  @override
  String get plexWaitingForApproval => 'Venter på, at du godkender koden...';

  @override
  String get plexSignInWithPassword => 'Log ind med adgangskode';

  @override
  String get plexVerificationCode => 'Bekræftelseskode';

  @override
  String get plexNoServers => 'Ingen Plex-servere fundet på denne konto';

  @override
  String get loadingLinkedServers => 'Indlæser linkede servere...';

  @override
  String get connectingToServerEllipsis => 'Opretter forbindelse til server...';

  @override
  String get noReachableAddress => 'Ingen tilgængelig adresse angivet';

  @override
  String get invalidServerExchangeResponse =>
      'Ugyldigt svar fra serverudvekslingsslutpunkt';

  @override
  String unableToConnectTo(String target) {
    return 'Kan ikke oprette forbindelse til $target';
  }

  @override
  String get exitApp => 'Afslut Moonfin?';

  @override
  String get exitAppConfirmation => 'Er du sikker på, at du vil afslutte?';

  @override
  String get exit => 'Afslut';

  @override
  String get gameMenu => 'Menu';

  @override
  String get gamePaused => 'Sat på pause';

  @override
  String get gameSaveState => 'Gem tilstand';

  @override
  String get games => 'Spil';

  @override
  String get gameLoadState => 'Indlæs tilstand';

  @override
  String get gameFastForward => 'Spol frem';

  @override
  String get gameOrientation => 'Skærmretning i spil';

  @override
  String get gameOrientationSubtitle => 'Skærmretning, mens du spiller';

  @override
  String get landscape => 'Liggende';

  @override
  String get portrait => 'Stående';

  @override
  String get gameEmulatorSettings => 'Emulatorindstillinger';

  @override
  String get gameNoCoreOptions =>
      'Denne kerne har ingen justerbare indstillinger.';

  @override
  String get gameHoldToOpenMenu => 'Hold nede for at åbne menuen';

  @override
  String get gameKeepPlaying => 'Fortsæt med at spille';

  @override
  String get gameSaveAndExit => 'Gem og afslut';

  @override
  String get gameExitGame => 'Afslut spil';

  @override
  String get gameSavingBeforeExit => 'Gemmer…';

  @override
  String get gameSaveFailedStillPlaying =>
      'Kunne ikke gemme status. Spillet fortsætter.';

  @override
  String get gamePlaybackUnsupported =>
      'Spil understøttes endnu ikke på denne enhed.';

  @override
  String get noHomeRowsLoaded => 'Ingen Hjem-rækker kunne indlæses';

  @override
  String get noHomeRowsHint =>
      'Prøv at opdatere eller reducere aktive Hjem-sektioner.';

  @override
  String get retryHomeRows => 'Genindlæs Hjem-rækkerne';

  @override
  String get guide => 'Guide';

  @override
  String get recordings => 'Optagelser';

  @override
  String get schedule => 'Planlægning';

  @override
  String get series => 'Serier';

  @override
  String get noItemsFound => 'Ingen elementer fundet';

  @override
  String get home => 'Hjem';

  @override
  String get browseAll => 'Gennemse alle';

  @override
  String get genres => 'Genrer';

  @override
  String get collectionPlaceholder => 'Samlingselementer vises her';

  @override
  String get browseByLetter => 'Gennemse efter bogstav';

  @override
  String get alphabeticalBrowsePlaceholder => 'Alfabetisk oversigt vises her';

  @override
  String get suggestions => 'Forslag';

  @override
  String get suggestionsPlaceholder => 'Foreslåede elementer vises her';

  @override
  String get failedToLoadLibraries => 'Kunne ikke indlæse biblioteker';

  @override
  String get noLibrariesFound => 'Ingen biblioteker fundet';

  @override
  String get library => 'Bibliotek';

  @override
  String get displaySettings => 'Skærmindstillinger';

  @override
  String get allGenres => 'Alle genrer';

  @override
  String get noGenresFound => 'Ingen genrer fundet';

  @override
  String failedToLoadFolderError(String error) {
    return 'Kunne ikke indlæse mappen: $error';
  }

  @override
  String get thisFolderIsEmpty => 'Denne mappe er tom';

  @override
  String itemCountLabel(int count) {
    return '$count elementer';
  }

  @override
  String get failedToLoadFavorites => 'Favoritter kunne ikke indlæses';

  @override
  String get retry => 'Prøv igen';

  @override
  String get noFavoritesYet => 'Ingen favoritter endnu';

  @override
  String get favorites => 'Favoritter';

  @override
  String totalCountItems(int count) {
    return '$count elementer';
  }

  @override
  String get continuing => 'Fortsætter';

  @override
  String get ended => 'Afsluttet';

  @override
  String get seriesStatusUnreleased => 'Ikke udgivet';

  @override
  String get sortAndFilter => 'Sortér og filtrér';

  @override
  String get type => 'Type';

  @override
  String get sortBy => 'Sorter efter';

  @override
  String get display => 'Vise';

  @override
  String get imageType => 'Billedtype';

  @override
  String get posterSize => 'Plakat størrelse';

  @override
  String get small => 'Lille';

  @override
  String get medium => 'Mellem';

  @override
  String get large => 'Stor';

  @override
  String get extraLarge => 'Ekstra stor';

  @override
  String get uiScaleGrandparents => 'Bedsteforældre';

  @override
  String get uiScaleGreatGrandparents => 'Oldeforældre';

  @override
  String get scrollDirection => 'Rulleretning';

  @override
  String get scrollDirectionVertical => 'Lodret';

  @override
  String get scrollDirectionHorizontal => 'Vandret';

  @override
  String libraryGenresTitle(String name) {
    return '$name — Genrer';
  }

  @override
  String get views => 'Visninger';

  @override
  String get albums => 'Album';

  @override
  String get albumArtists => 'Album kunstnere';

  @override
  String get artists => 'Kunstnere';

  @override
  String get bookmarks => 'Bogmærker';

  @override
  String get noSavedBookmarks => 'Ingen gemte bogmærker for denne titel endnu.';

  @override
  String get openBook => 'Åbn bog';

  @override
  String get chapter => 'Kapitel';

  @override
  String get page => 'Side';

  @override
  String get bookmark => 'Bogmærke';

  @override
  String get justNow => 'Lige nu';

  @override
  String minutesAgo(int count) {
    return '${count}m siden';
  }

  @override
  String hoursAgo(int count) {
    return '${count}h siden';
  }

  @override
  String daysAgo(int count) {
    return '${count}d siden';
  }

  @override
  String get discoverySubjects => 'Opdagelsesfag';

  @override
  String get apply => 'Anvend';

  @override
  String get openLink => 'Åbn link';

  @override
  String get scanWithYourPhone => 'Scan med din telefon';

  @override
  String get audiobookGenres => 'Lydbog genrer';

  @override
  String get scrollLeft => 'Rul til venstre';

  @override
  String get scrollRight => 'Rul til højre';

  @override
  String get scrollToTop => 'Rul til toppen';

  @override
  String get couldNotLoadGenre => 'Kunne ikke indlæse denne genre lige nu.';

  @override
  String get continueReading => 'Fortsæt med at læse';

  @override
  String get savedHighlights => 'Gemte højdepunkter';

  @override
  String get continueListening => 'Fortsæt med at lytte';

  @override
  String get listen => 'Lytte';

  @override
  String get resume => 'Genoptag';

  @override
  String get failedToLoadLibrary => 'Kunne ikke indlæse biblioteket';

  @override
  String get popularNow => 'Populær nu';

  @override
  String get savedForLater => 'Gemt til senere';

  @override
  String get topListens => 'Top lytter';

  @override
  String get unreadDiscoveries => 'Ulæste opdagelser';

  @override
  String get pickUpAgain => 'Saml op igen';

  @override
  String get bookHighlightsDescription =>
      'Dine bøger med højdepunkter, favoritter eller læsefremskridt.';

  @override
  String get handPickedFromLibrary => 'Håndplukket fra dit bibliotek.';

  @override
  String get handPickedFromListeningQueue => 'Håndplukket fra din lyttekø.';

  @override
  String get booksWithHighlights =>
      'Bøger med højdepunkter, favoritter eller læsefremskridt.';

  @override
  String get jumpBackNarration =>
      'Hop tilbage til fortælling uden at gå på jagt efter dit sted.';

  @override
  String get unreadBooksReady => 'Ulæste bøger klar til den næste stille time.';

  @override
  String get quickAccessFavorites =>
      'Hurtig adgang til de bøger, du bliver ved med at vende tilbage til.';

  @override
  String get searchAudiobooks => 'Søg lydbøger';

  @override
  String get searchYourLibrary => 'Søg i dit bibliotek';

  @override
  String get pickUpStory => 'Fortsæt historien, hvor du slap';

  @override
  String get savedPlacesChapters => 'Dine gemte steder og ufærdige kapitler';

  @override
  String authorsCount(int count) {
    return '$count forfattere';
  }

  @override
  String genresCount(int count) {
    return '$count genrer';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent% fuldført';
  }

  @override
  String get readyWhenYouAre => 'Klar, når du er';

  @override
  String get details => 'Detaljer';

  @override
  String get listeningRoom => 'Lytterum';

  @override
  String get bookmarksAndProgress => 'Bogmærker og fremskridt';

  @override
  String titlesArrangedForBrowsing(int count) {
    return '$count titler arrangeret til læsning-først browsing.';
  }

  @override
  String get titles => 'Titler';

  @override
  String get allTitles => 'Alle titler';

  @override
  String get authors => 'Forfattere';

  @override
  String get browseByAuthor => 'Gennemse efter forfatter';

  @override
  String get browseByGenre => 'Gennemse efter genre';

  @override
  String get discover => 'Opdage';

  @override
  String get noBookmarkedItems => 'Ingen bogmærkede varer endnu';

  @override
  String get nothingMatchesSection =>
      'Intet matcher dette afsnit endnu. Prøv en anden fane, eller kom tilbage, når bibliotekssynkroniseringen er afsluttet.';

  @override
  String get audiobooks => 'Lydbøger';

  @override
  String noLabelFound(String label) {
    return 'Ingen $label fundet';
  }

  @override
  String get folder => 'Mappe';

  @override
  String get filters => 'Filtre';

  @override
  String get readingStatus => 'Læsestatus';

  @override
  String get playedStatus => 'Spillet status';

  @override
  String get readStatus => 'Læse';

  @override
  String get watched => 'Set';

  @override
  String get unread => 'Ulæst';

  @override
  String get unwatched => 'Ikke set';

  @override
  String get seriesStatus => 'Seriestatus';

  @override
  String get allLibraries => 'Alle biblioteker';

  @override
  String get books => 'Bøger';

  @override
  String get latestBooks => 'Seneste bøger';

  @override
  String get latestAudiobooks => 'Seneste lydbøger';

  @override
  String get latestComics => 'Nyeste tegneserier';

  @override
  String get comics => 'Tegneserier';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bøger',
      one: '1 bog',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'Bog';

  @override
  String get bookFormatAudiobook => 'Lydbog';

  @override
  String get bookFormatComic => 'Tegneserie';

  @override
  String get noBooksFound => 'Ingen bøger fundet for denne forfatter.';

  @override
  String get noBooksFoundDescription =>
      'Dette bibliotek indeholder endnu ingen bøger, lydbøger eller tegneserier.';

  @override
  String bookPercentRead(int percent) {
    return '$percent% læst';
  }

  @override
  String bookTimeLeft(String time) {
    return '$time tilbage';
  }

  @override
  String get bookHeroRead => 'Læs';

  @override
  String get bookHeroListen => 'Lyt';

  @override
  String get author => 'Forfatter';

  @override
  String get unknownAuthor => 'Ukendt forfatter';

  @override
  String get uncategorized => 'Ikke kategoriseret';

  @override
  String get overview => 'Oversigt';

  @override
  String get noLibrivoxDescription =>
      'Ingen beskrivelse leveret af LibriVox for denne titel endnu.';

  @override
  String get readers => 'Læsere';

  @override
  String get openLinks => 'Åbn links';

  @override
  String get librivoxPage => 'LibriVox side';

  @override
  String get internetArchive => 'Internetarkiv';

  @override
  String get rssFeed => 'RSS-feed';

  @override
  String get downloadZip => 'Download zip';

  @override
  String sectionCountLabel(int count) {
    return '$count sektioner';
  }

  @override
  String firstPublished(int year) {
    return 'Først offentliggjort $year';
  }

  @override
  String get noOpenLibraryOverview =>
      'Der er endnu ingen tilgængelig oversigt fra Open Library for denne titel.';

  @override
  String get subjects => 'Emner';

  @override
  String get all => 'Alle';

  @override
  String booksCount(int count) {
    return '$count bøger';
  }

  @override
  String get couldNotLoadSubject => 'Kunne ikke indlæse dette emne lige nu.';

  @override
  String get audiobookDetails => 'Lydbog detaljer';

  @override
  String authorsCountTitle(int count) {
    return '$count Forfattere';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lydbøger',
      one: '1 lydbog',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'Sporliste';

  @override
  String get itemListPlaceholder => 'Vareliste vises her';

  @override
  String get failedToLoad => 'Kunne ikke indlæses';

  @override
  String get delete => 'Slet';

  @override
  String get save => 'Gem';

  @override
  String get moreLikeThis => 'Mere som denne';

  @override
  String get castAndCrew => 'Medvirkende & hold';

  @override
  String get collection => 'Samling';

  @override
  String get episodes => 'Episoder';

  @override
  String get nextUp => 'Næste op';

  @override
  String get seasons => 'Sæsoner';

  @override
  String get chapters => 'kapitler';

  @override
  String get features => 'Funktioner';

  @override
  String get movies => 'Film';

  @override
  String get musicVideos => 'Musikvideoer';

  @override
  String get other => 'Andre';

  @override
  String get discography => 'Diskografi';

  @override
  String get similarArtists => 'Lignende kunstnere';

  @override
  String get tableOfContents => 'Indholdsfortegnelse';

  @override
  String get tracklist => 'Trackliste';

  @override
  String discNumber(int number) {
    return 'Disk $number';
  }

  @override
  String get biography => 'Biografi';

  @override
  String get authorDetails => 'Forfatterdetaljer';

  @override
  String get noOverviewAvailable =>
      'Ingen oversigt tilgængelig for denne titel endnu.';

  @override
  String get noBiographyAvailable =>
      'Ingen biografi tilgængelig for denne forfatter.';

  @override
  String get unableToLoadAuthorDetails =>
      'Kan ikke indlæse forfatteroplysninger lige nu.';

  @override
  String published(int year) {
    return 'Udgivet $year';
  }

  @override
  String get publicationDateUnknown => 'Udgivelsesdato ukendt';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sæsoner',
      one: '1 sæson',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return 'Slutter kl. $time';
  }

  @override
  String get items => 'Elementer';

  @override
  String get extras => 'Ekstramateriale';

  @override
  String get additionalParts => 'Yderligere dele';

  @override
  String get behindTheScenes => 'Bag kulisserne';

  @override
  String get deletedScenes => 'Slettede scener';

  @override
  String get featurettes => 'Featurettes';

  @override
  String get interviews => 'Interviews';

  @override
  String get scenes => 'Scener';

  @override
  String get shorts => 'Kortfilm';

  @override
  String get trailers => 'Trailere';

  @override
  String timeRemaining(String time) {
    return '$time tilbage';
  }

  @override
  String endsIn(String time) {
    return 'Slutter om $time';
  }

  @override
  String get view => 'Udsigt';

  @override
  String get resumeReading => 'Genoptag læsning';

  @override
  String get read => 'Læse';

  @override
  String resumeFrom(String position) {
    return 'Genoptag fra $position';
  }

  @override
  String get play => 'Afspil';

  @override
  String get startOver => 'Start forfra';

  @override
  String get restart => 'Genstart';

  @override
  String get readOffline => 'Læs offline';

  @override
  String get playOffline => 'Spil offline';

  @override
  String get audio => 'Lyd';

  @override
  String get subtitles => 'Undertekster';

  @override
  String get version => 'Version';

  @override
  String get cast => 'Cast';

  @override
  String get castMembers => 'Medvirkende';

  @override
  String get trailer => 'Trailer';

  @override
  String get finished => 'Færdig';

  @override
  String get favorited => 'Foretrukken';

  @override
  String get favorite => 'Favorit';

  @override
  String get playlist => 'Afspilningsliste';

  @override
  String get downloaded => 'Downloadet';

  @override
  String get finalizingDownload => 'Færdiggør…';

  @override
  String get queuedDownload => 'I kø';

  @override
  String queuedMoreCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mere i kø',
      one: '1 mere i kø',
    );
    return '$_temp0';
  }

  @override
  String get downloadAll => 'Download alle';

  @override
  String get download => 'Download';

  @override
  String get deleteDownloaded => 'Slet downloadet';

  @override
  String get goToSeries => 'Gå til serie';

  @override
  String get goToAlbum => 'Gå til Album';

  @override
  String get goToArtist => 'Gå til kunstner';

  @override
  String get goToAlbumOrArtist => 'Gå til album eller kunstner';

  @override
  String get editMetadata => 'Rediger metadata';

  @override
  String get less => 'Mindre';

  @override
  String get more => 'Mere';

  @override
  String get deleteItem => 'Slet vare';

  @override
  String get deletePlaylist => 'Slet afspilningsliste';

  @override
  String get deletePlaylistMessage =>
      'Vil du slette denne afspilningsliste fra serveren?';

  @override
  String get deleteItemMessage => 'Vil du slette dette element fra serveren?';

  @override
  String get failedToDeletePlaylist => 'Afspilningslisten kunne ikke slettes';

  @override
  String get failedToDeleteItem => 'Elementet kunne ikke slettes';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'Sletningen mislykkedes med følgende fejl: $error';
  }

  @override
  String get renamePlaylist => 'Omdøb afspilningsliste';

  @override
  String get playlistName => 'Afspilningslistenavn';

  @override
  String get deleteDownloadedAlbum => 'Slet downloadet album';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return 'Vil du slette downloadede numre for \"$title\"?';
  }

  @override
  String get downloadedTracksDeleted => 'Downloadede numre slettet';

  @override
  String get downloadedTracksDeleteFailed =>
      'Nogle downloadede numre kunne ikke slettes';

  @override
  String get noTracksLoaded => 'Ingen spor indlæst';

  @override
  String noItemsLoaded(String itemLabel) {
    return 'Ingen $itemLabel indlæst';
  }

  @override
  String downloadingTitle(String title, int count) {
    return 'Downloader $title ($count elementer)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'Er du sikker på, at du vil slette \"$name\" fra serveren? Denne handling kan ikke fortrydes.';
  }

  @override
  String get itemDeleted => 'Varen er slettet';

  @override
  String get noPlayableTrailerFound => 'Ingen spilbar trailer fundet.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'Ikke-understøttet bogformat: .$extension';
  }

  @override
  String get audioTrack => 'Lydspor';

  @override
  String get noOtherAudioTracks => 'Ingen andre lydspor';

  @override
  String get subtitleTrack => 'Undertekstspor';

  @override
  String get none => 'Ingen';

  @override
  String get downloadSubtitlesLabel => 'Download undertekster...';

  @override
  String get searchOpenSubtitlesPlugin =>
      'Søg ved hjælp af OpenSubtitles plugin';

  @override
  String get downloadSubtitles => 'Download undertekster';

  @override
  String get searchingSubtitles => 'Søger efter undertekster…';

  @override
  String get fetchingSubtitles => 'Henter undertekster';

  @override
  String get downloadingSubtitle => 'Downloader undertekst…';

  @override
  String get selectedSubtitleInvalid => 'Den valgte undertekst er ugyldig.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'Undertekst downloadet og valgt: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'Undertekster downloadet. Det kan tage et øjeblik at dukke op, mens Jellyfin opdaterer elementet.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return 'Ingen fjernundertekster fundet for $language.';
  }

  @override
  String get selectVersion => 'Vælg Version';

  @override
  String versionNumber(int number) {
    return 'Version $number';
  }

  @override
  String get downloadAllQuality => 'Download alle — kvalitet';

  @override
  String get downloadQuality => 'Download kvalitet';

  @override
  String get downloadQualityHigh => 'Høj';

  @override
  String get downloadQualityMedium => 'Mellem';

  @override
  String get downloadQualityLow => 'Lav';

  @override
  String get downloadQualityMobile => 'Mobil';

  @override
  String get originalFileNoReencoding => 'Original fil, ingen omkodning';

  @override
  String get originalFilesNoReencoding => 'Originale filer, ingen omkodning';

  @override
  String get noEpisodesLoaded => 'Ingen episoder indlæst';

  @override
  String get downloadScopeTitle => 'Vælg indhold til download';

  @override
  String get downloadAllEpisodes => 'Alle afsnit';

  @override
  String get downloadUnwatchedEpisodes => 'Alle usete afsnit';

  @override
  String get downloadAllMovies => 'Alle film';

  @override
  String get downloadUnwatchedMovies => 'Alle usete film';

  @override
  String get downloadAllItems => 'Alle elementer';

  @override
  String get downloadUnwatchedItems => 'Alle usete elementer';

  @override
  String get downloadScopeLoading => 'Indlæser elementer...';

  @override
  String get downloadScopeLoadFailed =>
      'Kunne ikke indlæse elementer til download';

  @override
  String downloadEstimateTotal(String size) {
    return '~$size i alt';
  }

  @override
  String downloadBytesOfTotal(String received, String total) {
    return '$received af $total';
  }

  @override
  String downloadSpeed(String speed) {
    return '$speed/s';
  }

  @override
  String downloadSizeTotal(String size) {
    return '$size i alt';
  }

  @override
  String downloadEstimateUnknownCount(int count) {
    return '$count ukendte';
  }

  @override
  String downloadingItem(String name, String quality) {
    return 'Downloader $name ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'Slet downloadede filer';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return 'Vil du slette lokale filer for $typeLabel?\n\nDette vil frigøre lagerplads. Du kan downloade igen senere.';
  }

  @override
  String get downloadedFilesDeleted => 'Downloadede filer slettet';

  @override
  String get failedToDeleteFiles => 'Kunne ikke slette filer';

  @override
  String get deleteFiles => 'Slet filer';

  @override
  String get director => 'DIREKTØR';

  @override
  String get starring => 'MEDVIRKENDE';

  @override
  String get directors => 'INSTRUKTØRER';

  @override
  String get writer => 'FORFATTER';

  @override
  String get writers => 'MANUSKRIPTFORFATTERE';

  @override
  String get episodeDirector => 'Afsnitsinstruktør';

  @override
  String episodeDirectorWithRole(String role) {
    return '$role (afsnitsinstruktør)';
  }

  @override
  String get episodeWriter => 'Afsnitsforfatter';

  @override
  String episodeWriterWithRole(String role) {
    return '$role (afsnitsforfatter)';
  }

  @override
  String get guestStar => 'Gæstestjerne';

  @override
  String guestStarWithRole(String role) {
    return '$role (gæstestjerne)';
  }

  @override
  String get studio => 'STUDIE';

  @override
  String studioMoreCount(int count) {
    return '+$count mere';
  }

  @override
  String totalEpisodes(int count) {
    return '$count Afsnit';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return 'Afsnit $number';
  }

  @override
  String chapterNumber(int number) {
    return 'Kapitel $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count numre',
      one: '1 nummer',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kapitler',
      one: '1 kapitel',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'Født $date';
  }

  @override
  String died(String date) {
    return 'Død $date';
  }

  @override
  String age(int age) {
    return 'Alder $age';
  }

  @override
  String get showLess => 'Vis mindre';

  @override
  String get readMore => 'Læs mere';

  @override
  String get shuffle => 'Bland';

  @override
  String get shuffleAll => 'Bland alle';

  @override
  String get shuffleAllMusic => 'Bland al musik';

  @override
  String get carSignInPrompt => 'Log ind på Moonfin på din telefon';

  @override
  String get carServerUnreachable => 'Kan ikke få forbindelse til din server';

  @override
  String get carListenNow => 'Lyt nu';

  @override
  String get carRecentlyPlayed => 'Senest afspillet';

  @override
  String get carInstantMix => 'Øjeblikkeligt mix';

  @override
  String downloadsCount(int count) {
    return '$count downloads';
  }

  @override
  String get perfectMatch => 'Perfekt match';

  @override
  String get aiTranslated => 'AI-oversat';

  @override
  String get machineTranslated => 'Maskinoversat';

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
    return 'Fjernundertekst $action kræver Jellyfin tilladelse til administration af undertekster for denne bruger.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'Dette element kunne ikke findes på serveren til fjernundertekst $action.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'Fjernundertekst $action mislykkedes: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'Fjernundertekst $action mislykkedes (HTTP $status).';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'Mislykkedes til $action fjernundertekster.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return 'alle downloadede afsnit for \"$name\"';
  }

  @override
  String get deleteSeasonFiles => 'alle downloadede afsnit i denne sæson';

  @override
  String get stillWatching => 'Ser du stadig?';

  @override
  String get unableToLoadTrailerStream => 'Kan ikke indlæse trailer.';

  @override
  String get trailerTimedOut => 'Traileren fik timeout under indlæsning.';

  @override
  String get playbackFailedForTrailer =>
      'Afspilning mislykkedes for denne trailer.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'Casting er ikke tilgængelig under offlineafspilning.';

  @override
  String castActionFailed(String label, String error) {
    return '$label handling mislykkedes: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'Kunne ikke indstille cast-volumen: $error';
  }

  @override
  String castControlsTitle(String label) {
    return '$label Betjeningselementer';
  }

  @override
  String get deviceVolume => 'Enhedsvolumen';

  @override
  String get unavailable => 'Ikke tilgængelig';

  @override
  String get pause => 'Pause';

  @override
  String get syncPosition => 'Synkroniseringsposition';

  @override
  String stopCast(String label) {
    return 'Stop $label';
  }

  @override
  String get playerQueue => 'Afspilningskø';

  @override
  String get playerPreviousQueueItem => 'Forrige i køen';

  @override
  String get playerNextQueueItem => 'Næste i køen';

  @override
  String get queueIsEmpty => 'Køen er tom';

  @override
  String trackNumber(int number) {
    return 'Spor $number';
  }

  @override
  String get remotePlayback => 'Fjernafspilning';

  @override
  String get castingToGoogleCast => 'Caster til Google Cast';

  @override
  String get castingViaAirPlay => 'Caster via AirPlay';

  @override
  String get castingViaDlna => 'Caster via DLNA';

  @override
  String secondsCount(int seconds) {
    return '$seconds sekunder';
  }

  @override
  String get longPressToUnlock => 'Langt tryk for at låse op';

  @override
  String get off => 'Fra';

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
  String get audioDelay => 'Lydforsinkelse';

  @override
  String delayMinusMs(int value) {
    return '-${value}ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+${value}ms';
  }

  @override
  String get subtitleDelay => 'Undertekstforsinkelse';

  @override
  String get reset => 'Nulstil';

  @override
  String get unknown => 'Ukendt';

  @override
  String get unknownSize => 'Ukendt størrelse';

  @override
  String get unknownCodec => 'Ukendt codec';

  @override
  String get playbackInformation => 'Afspilningsoplysninger';

  @override
  String get showMpvStats => 'Vis mpv-statistik (Shift+I)';

  @override
  String get hideMpvStats => 'Skjul mpv-statistik (Shift+I)';

  @override
  String get showPlaybackStats => 'Vis afspilningsstatistik';

  @override
  String get hidePlaybackStats => 'Skjul afspilningsstatistik';

  @override
  String get playbackStatsNetworkActivity => 'Netværksaktivitet';

  @override
  String get playbackStatsBufferHealth => 'Bufferstatus';

  @override
  String get playbackStatsBufferMemory => 'Bufferhukommelse';

  @override
  String get playbackStatsRebuffers => 'Genbufferinger';

  @override
  String get keyboardShortcutsTitle => 'Tastaturgenveje';

  @override
  String get keyboardShortcutsSubtitle =>
      'Genvejstaster til appen, videoafspilleren og læseren';

  @override
  String get keyboardShortcutsPlayerHint =>
      'Tryk på ? eller F1, mens en video afspilles, for at se denne liste uden at forlade afspilleren.';

  @override
  String get keyboardShortcutsSectionApp => 'Overalt';

  @override
  String get keyboardShortcutsSectionAppScope => 'På alle skærme';

  @override
  String get keyboardShortcutsSectionPlayer => 'Videoafspiller';

  @override
  String get keyboardShortcutsSectionPlayerScope =>
      'Mens en video er åben, afspilles eller er sat på pause';

  @override
  String get keyboardShortcutsSectionReader => 'Bog- og tegneserielæser';

  @override
  String get keyboardShortcutsSectionReaderScope =>
      'Mens du læser en bog eller tegneserie';

  @override
  String get keyNameArrowKeys => 'Piletaster';

  @override
  String get keyNameSpace => 'Mellemrum';

  @override
  String get keyNameEnter => 'Enter';

  @override
  String get keyNameEsc => 'Esc';

  @override
  String get keyNameBackspace => 'Tilbagetast';

  @override
  String get keyNameDelete => 'Slet';

  @override
  String get keyNamePageUp => 'Page Up';

  @override
  String get keyNamePageDown => 'Page Down';

  @override
  String get keyNameHome => 'Hjem';

  @override
  String get keyNameEnd => 'Slut';

  @override
  String get keyNameShift => 'Shift';

  @override
  String get keyNameCtrl => 'Ctrl';

  @override
  String get keyNameAlt => 'Alt';

  @override
  String get keyNameScrollWheel => 'Rullehjul';

  @override
  String get shortcutMoveFocus => 'Flyt mellem elementer';

  @override
  String get shortcutActivate => 'Åbn det valgte element';

  @override
  String get shortcutGoBack => 'Gå tilbage';

  @override
  String get shortcutToggleFullscreen => 'Fuld skærm til eller fra';

  @override
  String get shortcutQuit => 'Afslut Moonfin';

  @override
  String get shortcutPlayPause => 'Afspil eller sæt på pause';

  @override
  String get shortcutShowControlsOrPlayPause =>
      'Vis betjeningsknapper, eller afspil/sæt på pause, hvis de vises';

  @override
  String get shortcutSeekBack => 'Spol tilbage (hold nede for større spring)';

  @override
  String get shortcutSeekForward => 'Spol frem (hold nede for større spring)';

  @override
  String get shortcutVolumeUp => 'Lydstyrke op';

  @override
  String get shortcutVolumeDown => 'Lydstyrke ned';

  @override
  String get shortcutMute => 'Slå lyden fra eller til';

  @override
  String get shortcutToggleSubtitles => 'Undertekster til eller fra';

  @override
  String get shortcutSlower => 'Sænk hastigheden';

  @override
  String get shortcutFaster => 'Øg hastigheden';

  @override
  String get shortcutPlaybackInfo => 'Vis afspilningsoplysninger';

  @override
  String get shortcutMpvStats => 'mpv-statistik til eller fra';

  @override
  String get shortcutRecropBlackBars => 'Beskær sorte bjælker igen';

  @override
  String get shortcutLeaveFullscreenOrStop =>
      'Afslut fuld skærm, eller stop, hvis du ikke er i fuld skærm';

  @override
  String get shortcutHideControls => 'Skjul betjeningsknapper';

  @override
  String get shortcutStopPlayback => 'Stop afspilning';

  @override
  String get shortcutNextItem => 'Næste element';

  @override
  String get shortcutPreviousItem => 'Forrige element';

  @override
  String get shortcutSkipSegment =>
      'Spring intro eller rulletekster over, når muligheden vises';

  @override
  String get shortcutShowShortcuts => 'Vis denne liste';

  @override
  String get shortcutNextPage => 'Næste side';

  @override
  String get shortcutPreviousPage => 'Forrige side';

  @override
  String get shortcutScrollPage => 'Rul på siden (e-bøger)';

  @override
  String get shortcutFirstPage => 'Første side eller starten af kapitlet';

  @override
  String get shortcutLastPage => 'Sidste side eller slutningen af kapitlet';

  @override
  String get shortcutZoom => 'Zoom ind eller ud (tegneserier)';

  @override
  String get shortcutResetZoom => 'Nulstil zoom (tegneserier)';

  @override
  String get playback => 'Afspilning';

  @override
  String get playMethod => 'Spillemetode';

  @override
  String get directPlay => 'Direkte spil';

  @override
  String get directStream => 'Direkte stream';

  @override
  String get transcoding => 'Omkodning';

  @override
  String get transcodeReasons => 'Omkodningsårsager';

  @override
  String get player => 'Afspiller';

  @override
  String get container => 'Beholder';

  @override
  String get bitrate => 'Bitrate';

  @override
  String get video => 'Video';

  @override
  String get resolution => 'Opløsning';

  @override
  String get hdr => 'HDR';

  @override
  String get videoRenderer => 'Videorenderer';

  @override
  String get videoRendererDescription =>
      'Separat vindue giver de mest flydende bevægelser og sender HDR uændret til skærmen. Prøv en anden indstilling, hvis der opstår problemer med videoen.';

  @override
  String get videoRendererNativeWindow => 'Separat vindue (anbefalet)';

  @override
  String get videoRendererNativeHdrOnly => 'Separat vindue kun til HDR';

  @override
  String get videoRendererInApp => 'I appen (ældre)';

  @override
  String get track => 'Spor';

  @override
  String get channels => 'Kanaler';

  @override
  String get format => 'Format';

  @override
  String get external => 'Ekstern';

  @override
  String get embedded => 'Indlejret';

  @override
  String castSessionError(String protocol) {
    return '$protocol sessionsfejl';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'Kunne ikke indlæse bogdetaljer: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'EPUB-gengivelse i appen er endnu ikke tilgængelig på denne platform.';

  @override
  String get bookReadingUnavailableTitle => 'Bøger kan ikke læses på Apple TV';

  @override
  String get bookReadingUnavailableMessage =>
      'Åbn den i Moonfin på en telefon, tablet eller computer for at læse den. Lydbøger kan stadig afspilles her.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'Dette format (.$extension) kan endnu ikke gengives i appen.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'Integreret dokumentgengivelse er ikke tilgængelig på denne platform.';

  @override
  String get couldNotOpenExternalViewer => 'Kunne ikke åbne ekstern fremviser.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'Kunne ikke åbne in-app-læser: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'Bogmærket er allerede gemt på $label.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'Tilføjet bogmærke: $label';
  }

  @override
  String get noBookmarksYet =>
      'Ingen bogmærker endnu.\nTryk på bogmærkeikonet, mens du læser for at gemme din position.';

  @override
  String get noTableOfContentsAvailable =>
      'Ingen indholdsfortegnelse tilgængelig';

  @override
  String pageLabel(int number) {
    return 'Side $number';
  }

  @override
  String get position => 'Position';

  @override
  String get bookReader => 'Boglæser';

  @override
  String formatExtension(String extension) {
    return 'Format: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent% læst';
  }

  @override
  String get updating => 'Opdaterer...';

  @override
  String get markUnread => 'Marker som ulæst';

  @override
  String get markAsRead => 'Markér som læst';

  @override
  String get reloadReader => 'Genindlæs Reader';

  @override
  String get noPagesFound => 'Ingen sider fundet.';

  @override
  String get failedToDecodePageImage => 'Sidebilledet kunne ikke afkodes.';

  @override
  String resetZoom(String zoom) {
    return 'Nulstil zoom (${zoom}x)';
  }

  @override
  String get singlePage => 'Enkelt side';

  @override
  String get twoPageSpread => 'Opslag på to sider';

  @override
  String get addBookmark => 'Tilføj bogmærke';

  @override
  String get bookmarksEllipsis => 'Bogmærker...';

  @override
  String get markedAsRead => 'Markeret som læst';

  @override
  String get markedAsUnread => 'Markeret som ulæst';

  @override
  String failedToUpdateReadState(String error) {
    return 'Kunne ikke opdatere læsetilstand: $error';
  }

  @override
  String get themeSystem => 'Tema: System';

  @override
  String get themeLight => 'Tema: Lys';

  @override
  String get themeDark => 'Tema: Mørk';

  @override
  String get themeSepia => 'Tema: Sepia';

  @override
  String get invertColorsFixedLayout => 'Inverter farver (fast layout)';

  @override
  String get invertColorsPdf => 'Inverter farver (PDF)';

  @override
  String get preparingInAppReader => 'Forbereder in-app-læser...';

  @override
  String get pdfDataNotAvailable => 'PDF-data er ikke tilgængelige.';

  @override
  String get readerFallbackModeActive => 'Læser fallback-tilstand aktiv';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'Denne platform kan ikke være vært for den indlejrede dokumentmotor for $extension-filer.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'Brug Reload Reader efter skift til et understøttet platformsmål (Android, iOS, macOS).';

  @override
  String get openExternally => 'Åbn eksternt';

  @override
  String get noEpubChaptersFound => 'Ingen EPUB-kapitler fundet.';

  @override
  String get readerNotReady => 'Læseren er ikke klar.';

  @override
  String get seriesRecordings => 'Serie optagelser';

  @override
  String get now => 'Nu';

  @override
  String get sports => 'Sport';

  @override
  String get news => 'Nyheder';

  @override
  String get kids => 'Børn';

  @override
  String get premiere => 'Premiere';

  @override
  String get guideRepeatBadge => 'Gentage';

  @override
  String get guideTimeline => 'Guide Tidslinje';

  @override
  String failedToLoadGuide(String error) {
    return 'Kunne ikke indlæse guiden: $error';
  }

  @override
  String get noChannelsFound => 'Ingen kanaler fundet';

  @override
  String get noProgramData => 'Ingen programdata';

  @override
  String get liveBadge => 'LEVENDE';

  @override
  String get liveTvJumpToLive => 'Spring til live';

  @override
  String guideNextProgram(String time, String title) {
    return 'Næste: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return '$minutes min tilbage';
  }

  @override
  String guideHoursLeft(int hours) {
    return '$hours t tilbage';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return '$hours t $minutes min tilbage';
  }

  @override
  String get movie => 'Film';

  @override
  String get removedFromFavoriteChannels => 'Fjernet fra yndlingskanaler';

  @override
  String get addedToFavoriteChannels => 'Tilføjet til foretrukne kanaler';

  @override
  String get failedToUpdateFavoriteChannel =>
      'Det lykkedes ikke at opdatere favoritkanalen';

  @override
  String get unfavoriteChannel => 'Uforetrukken kanal';

  @override
  String get favoriteChannel => 'Yndlingskanal';

  @override
  String get record => 'Optag';

  @override
  String nextSeriesRecording(String dateTime) {
    return 'Næste serieoptagelse: $dateTime';
  }

  @override
  String get noUpcomingSeriesRecording =>
      'Serieoptagelsen er planlagt, men tv-guiden har ingen kommende afsnit';

  @override
  String get seriesRecordingSkipsShowing =>
      'Serieoptagelsen springer denne udsendelse over';

  @override
  String get seriesRecordingEpisodesQuestion => 'Hvilke afsnit skal optages?';

  @override
  String get seriesRecordingAllEpisodes => 'Alle episoder';

  @override
  String get seriesRecordingAllEpisodesDescription =>
      'Alle udsendelser, inkl. genudsendelser';

  @override
  String get seriesRecordingNotRecordedEpisodes =>
      'Afsnit, der ikke allerede er optaget';

  @override
  String get seriesRecordingNotRecordedEpisodesDescription =>
      'Springer afsnit over, der allerede findes i dit bibliotek, og optager hvert afsnit én gang';

  @override
  String get seriesRecordingNewEpisodesOnly => 'Kun nye afsnit';

  @override
  String get seriesRecordingNewEpisodesOnlyDescription =>
      'Kun førstegangsudsendelser, ingen genudsendelser';

  @override
  String get seriesRecordingSettings => 'Serieindstillinger';

  @override
  String get seriesRecordingUpdated => 'Serieoptagelse opdateret';

  @override
  String get failedToUpdateSeriesRecording =>
      'Kunne ikke opdatere serieoptagelse';

  @override
  String get recordCurrentEpisode => 'Optag dette afsnit';

  @override
  String get recordCurrentProgram => 'Optag dette program';

  @override
  String get cancelCurrentRecording => 'Annuller denne optagelse';

  @override
  String get cancelRecordingAction => 'Annuller optagelse';

  @override
  String get programSetToRecord => 'Program indstillet til optagelse';

  @override
  String get recordingCancelled => 'Optagelse annulleret';

  @override
  String get unableToCreateRecording => 'Kan ikke oprette optagelse';

  @override
  String get recordSeries => 'Optag serie';

  @override
  String get seriesSetToRecord => 'Serie planlagt til optagelse';

  @override
  String get seriesRecordingCancelled => 'Serieoptagelse annulleret';

  @override
  String get unableToCreateSeriesRecording =>
      'Kunne ikke oprette serieoptagelse';

  @override
  String get watch => 'Se';

  @override
  String get watchChannelLive => 'Se kanalen live';

  @override
  String get liveTvWatchFromStart => 'Se fra starten';

  @override
  String get liveTvRecordingFromStartPrompt =>
      'Dette program bliver optaget, så du kan se det fra begyndelsen.';

  @override
  String get close => 'Luk';

  @override
  String failedToPlayChannel(String name) {
    return 'Kunne ikke spille $name';
  }

  @override
  String get playbackStreamLost =>
      'Afspilningen stoppede og kunne ikke genoptages.';

  @override
  String get playbackVideoUnsupported =>
      'Denne enhed kan ikke afspille videoformatet. Prøv en ekstern afspiller.';

  @override
  String liveReconnecting(int attempt, int total) {
    return 'Genopretter forbindelse… ($attempt af $total)';
  }

  @override
  String playerMatchingDisplayRate(String fps) {
    return 'Tilpasser skærmen til $fps fps…';
  }

  @override
  String get playerLoadingStream => 'Indlæser stream...';

  @override
  String get playerStoppingPrevious => 'Stopper forrige afspilning...';

  @override
  String get playerRestoringPosition => 'Gendanner position...';

  @override
  String get failedToLoadRecordings => 'Optagelserne kunne ikke indlæses';

  @override
  String get scheduledInNext24Hours => 'Planlagt i de næste 24 timer';

  @override
  String get recentRecordings => 'Seneste optagelser';

  @override
  String get tvSeries => 'TV-serie';

  @override
  String get failedToLoadSchedule => 'Kunne ikke indlæse tidsplanen';

  @override
  String get noScheduledRecordings => 'Ingen planlagte optagelser';

  @override
  String get cancelRecording => 'Vil du annullere optagelsen?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return 'Vil du annullere planlagt optagelse af \"$name\"?';
  }

  @override
  String get no => 'Nej';

  @override
  String get yesCancel => 'Ja, annuller';

  @override
  String get failedToCancelRecording => 'Optagelsen kunne ikke annulleres';

  @override
  String get failedToLoadSeriesRecordings =>
      'Serieoptagelser kunne ikke indlæses';

  @override
  String get noSeriesRecordings => 'Ingen serieoptagelser';

  @override
  String get cancelSeriesRecording => 'Annuller serieoptagelse';

  @override
  String get cancelSeriesRecordingQuestion =>
      'Vil du annullere serieoptagelse?';

  @override
  String stopRecordingName(String name) {
    return 'Vil du stoppe med at optage \"$name\"?';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'Serieoptagelsen kunne ikke annulleres';

  @override
  String get searchThisLibrary => 'Søg i dette bibliotek...';

  @override
  String get searchEllipsis => 'Søge...';

  @override
  String noResultsForQuery(String query) {
    return 'Ingen resultater for \"$query\"';
  }

  @override
  String searchFailedError(String error) {
    return 'Søgning mislykkedes: $error';
  }

  @override
  String searchStillSearching(String sources) {
    return 'Søger stadig i $sources';
  }

  @override
  String get seerr => 'Seerr';

  @override
  String get seerrAccountType => 'Seerr-kontotype';

  @override
  String get jellyfinAccount => 'Jellyfin';

  @override
  String get localAccount => 'Lokal';

  @override
  String get savedMedia => 'Gemte medier';

  @override
  String get tvShows => 'TV-shows';

  @override
  String get music => 'Musik';

  @override
  String get musicAlbums => 'Musikalbum';

  @override
  String get noMediaInFilter => 'Ingen medier i dette filter';

  @override
  String get noDownloadedMediaYet => 'Ingen downloadede medier endnu';

  @override
  String get browseLibrary => 'Gennemse biblioteket';

  @override
  String get deleteDownload => 'Slet download';

  @override
  String removeItemAndFiles(String name) {
    return 'Vil du fjerne \"$name\" og dets filer?';
  }

  @override
  String tracksCount(int count) {
    return '$count spor';
  }

  @override
  String get album => 'Album';

  @override
  String get playAlbum => 'Afspil album';

  @override
  String failedToLoadAlbum(String error) {
    return 'Kunne ikke indlæse album: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return 'Der blev ikke fundet nogen downloadede numre for $name.';
  }

  @override
  String get season => 'Sæson';

  @override
  String get errorLoadingEpisodes => 'Fejl ved indlæsning af episoder';

  @override
  String get noDownloadedEpisodes => 'Ingen downloadede afsnit';

  @override
  String get deleteEpisode => 'Slet afsnit';

  @override
  String removeName(String name) {
    return 'Vil du fjerne \"$name\"?';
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
    return 'Afsnit $number';
  }

  @override
  String episodeRangeLabel(int first, int last) {
    return 'Afsnit $first-$last';
  }

  @override
  String get seriesNotFound => 'Serie ikke fundet';

  @override
  String get errorLoadingSeries => 'Fejl ved indlæsning af serien';

  @override
  String get downloadedEpisodes => 'Downloadede episoder';

  @override
  String seasonNumber(int number) {
    return 'Sæson $number';
  }

  @override
  String seasonChip(int number) {
    return 'S$number';
  }

  @override
  String get specials => 'Tilbud';

  @override
  String get deleteSeason => 'Slet sæson';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return 'Vil du slette alle downloadede afsnit i $season?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count episoder',
      one: '1 episode',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'Lagerstyring';

  @override
  String get storageBreakdown => 'Opbevaringssammenbrud';

  @override
  String get downloadedItems => 'Downloadede varer';

  @override
  String get activeDownloads => 'Aktive downloads';

  @override
  String savedMediaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementer',
      one: '1 element',
    );
    return '$_temp0';
  }

  @override
  String savedMediaOfLimit(String used, String limit) {
    return '$used af $limit';
  }

  @override
  String get savedMediaSelectItems => 'Vælg elementer';

  @override
  String get savedMediaNoDownloads => 'Intet gemt endnu';

  @override
  String get savedMediaNoDownloadsDetail =>
      'Downloads, du starter, vises her og kan afspilles uden forbindelse.';

  @override
  String get savedMediaNoActiveDownloads => 'Ingen aktive downloads lige nu';

  @override
  String get savedMediaNoResults => 'Ingen downloads matcher søgningen';

  @override
  String get savedMediaPlayFromStart => 'Afspil fra starten';

  @override
  String get savedMediaGoToDetails => 'Gå til detaljer';

  @override
  String get savedMediaDeleteDownload => 'Slet download';

  @override
  String savedMediaDeleteSeason(String season) {
    return 'Slet $season';
  }

  @override
  String savedMediaDeleteEpisodes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Slet $count afsnit',
      one: 'Slet 1 afsnit',
    );
    return '$_temp0';
  }

  @override
  String get savedMediaOpenShow => 'Åbn serie';

  @override
  String get savedMediaPlayNextUnwatched => 'Afspil næste usete';

  @override
  String get savedMediaRead => 'Læse';

  @override
  String get savedMediaCancelDownload => 'Annuller download';

  @override
  String get sortBySize => 'Størrelse';

  @override
  String get sortByName => 'Navn';

  @override
  String get sortByDateAdded => 'Dato tilføjet';

  @override
  String get storageLimit => 'Opbevaringsgrænse';

  @override
  String get noLimit => 'Ingen grænse';

  @override
  String get deleteAllDownloads => 'Slet alle downloads';

  @override
  String get deleteAllDownloadsWarning =>
      'Dette vil fjerne alle downloadede mediefiler og kan ikke fortrydes.';

  @override
  String get deleteAll => 'Slet alle';

  @override
  String get deleteSelected => 'Slet valgte';

  @override
  String deleteSelectedCount(int count) {
    return 'Vil du slette $count downloadede elementer?';
  }

  @override
  String get musicAndAudiobooks => 'Musik og lydbøger';

  @override
  String get images => 'Billeder';

  @override
  String get database => 'Database';

  @override
  String ofStorageLimit(String limit) {
    return 'af $limit grænse';
  }

  @override
  String get settings => 'Indstillinger';

  @override
  String get settingsSearchHint => 'Søg i indstillinger';

  @override
  String get authentication => 'Autentificering';

  @override
  String get autoLoginServerManagement => 'Automatisk login, serverstyring';

  @override
  String get pinCode => 'PIN-kode';

  @override
  String get setUpPinCodeProtection => 'Konfigurer PIN-kodebeskyttelse';

  @override
  String get parentalControls => 'Forældrekontrol';

  @override
  String get contentRatingRestrictions =>
      'Indholdsklassificeringsbegrænsninger';

  @override
  String get bitRateResolutionBehavior => 'Bitrate, opløsning, adfærd';

  @override
  String get languageSizeAppearance => 'Sprog, størrelse, udseende';

  @override
  String get qualityStorage => 'Kvalitet, opbevaring';

  @override
  String get mediaRequestIntegration => 'Medieanmodningsintegration';

  @override
  String get switchServer => 'Skift server';

  @override
  String get signOut => 'Log ud';

  @override
  String get versionLicenses => 'Version, licenser';

  @override
  String get account => 'Konto';

  @override
  String get signInAndSecurity => 'Log-in og sikkerhed';

  @override
  String get administration => 'Administration';

  @override
  String get serverSettingsUsersLibraries =>
      'Serverindstillinger, brugere, biblioteker';

  @override
  String get customization => 'Tilpasning';

  @override
  String get themeAndLayout => 'Tema og layout';

  @override
  String get videoAndSubtitles => 'Video og undertekster';

  @override
  String get pluginAndRequests => 'Plugin og anmodninger';

  @override
  String get customizeAccountPlaybackInterface =>
      'Tilpas konto, afspilning og grænsefladeadfærd';

  @override
  String optionsCount(int count) {
    return '$count muligheder';
  }

  @override
  String get themeAndAppearance => 'Tema & Udseende';

  @override
  String get focusBorderColor => 'Fokus kantfarve';

  @override
  String get focusColorThemeDefault => 'Standard for tema';

  @override
  String get watchedIndicators => 'Overvågede indikatorer';

  @override
  String get showPosterLabels => 'Plakatetiketter';

  @override
  String get showPosterLabelsSubtitle =>
      'Vis mærkater på plakater, f.eks. 4K eller HDR.';

  @override
  String get always => 'Altid';

  @override
  String get mixedRowsOnly => 'Kun blandede rækker';

  @override
  String get hideUnwatched => 'Skjul uovervåget';

  @override
  String get episodesOnly => 'Kun episoder';

  @override
  String get never => 'Aldrig';

  @override
  String get focusExpansionAnimation => 'Animation for fokusudvidelse';

  @override
  String get desktopUiScale => 'Desktop UI-skala';

  @override
  String get scaleFocusedCards =>
      'Skala fokuserede eller svævende kort og fliser';

  @override
  String get seriesThumbnails => 'Serie miniaturebilleder';

  @override
  String get seriesThumbnailsDescription =>
      'Kun episoder: brug serieillustrationer, der matcher hver række billedtype';

  @override
  String get homeRowInfoOverlay => 'Hjem Række Info Overlay';

  @override
  String get showTitleMetadataOnHomeRows =>
      'Vis titel og metadata, når du gennemser hjemmerækker';

  @override
  String get clockDisplay => 'Ur Display';

  @override
  String get inMenus => 'I menuer';

  @override
  String get inVideo => 'I video';

  @override
  String get seasonalEffects => 'Sæsoneffekter';

  @override
  String get seasonalEffectsDescription =>
      'Visuelle effekter og sæsonbestemte dekorationer';

  @override
  String get loadingAnimation => 'Indlæsningsanimation';

  @override
  String get loadingAnimationDescription =>
      'Tilpas de indlæsningsanimationer, der bruges i hele Moonfin';

  @override
  String get loadingAnimationConfiguration =>
      'Konfiguration af indlæsningsanimation';

  @override
  String get loadingAnimationImage => 'Billede';

  @override
  String get loadingAnimationImageMoonfinLogo => 'Moonfin-logo';

  @override
  String get loadingAnimationImageSpinner => 'Spinner';

  @override
  String get loadingAnimationImageRunner => 'Løber';

  @override
  String get loadingAnimationImageMoonPhases => 'Månefaser';

  @override
  String get loadingAnimationImageMoonfinPhases => 'Moonfin-faser';

  @override
  String get loadingAnimationImageNeonfinPhases => 'Neonfin-faser';

  @override
  String get loadingAnimationSize => 'Animationsstørrelse';

  @override
  String get loadingAnimationSizeThumbnail => 'Miniaturebillede';

  @override
  String get loadingAnimationSizeSmall => 'Lille';

  @override
  String get loadingAnimationSizeMedium => 'Mellem';

  @override
  String get loadingAnimationSizeLarge => 'Stor';

  @override
  String get loadingAnimationPosition => 'Animationsplacering';

  @override
  String get loadingAnimationPositionTopLeft => 'Øverst til venstre';

  @override
  String get loadingAnimationPositionTopCenter => 'Øverst i midten';

  @override
  String get loadingAnimationPositionTopRight => 'Øverst til højre';

  @override
  String get loadingAnimationPositionMiddleLeft => 'Midt til venstre';

  @override
  String get loadingAnimationPositionMiddle => 'Mellem';

  @override
  String get loadingAnimationPositionMiddleRight => 'Midt til højre';

  @override
  String get loadingAnimationPositionBottomLeft => 'Nederst til venstre';

  @override
  String get loadingAnimationPositionBottomCenter => 'Nederst i midten';

  @override
  String get loadingAnimationPositionBottomRight => 'Nederst til højre';

  @override
  String get loadingAnimationPositionBouncing => 'Hoppende';

  @override
  String get loadingAnimationSpeed => 'Animationshastighed';

  @override
  String get loadingAnimationSpeedSlow => 'Langsom';

  @override
  String get loadingAnimationSpeedModerate => 'Moderat';

  @override
  String get loadingAnimationSpeedFast => 'Hurtig';

  @override
  String get loadingAnimationSpeedUltra => 'Ultra';

  @override
  String get showLoadingAnimationText => 'Vis tekst';

  @override
  String get loadingAnimationPreview => 'Forhåndsvisning';

  @override
  String get snow => 'Sne';

  @override
  String get fireworks => 'Fyrværkeri';

  @override
  String get confetti => 'Konfetti';

  @override
  String get fallingLeaves => 'Faldende Blade';

  @override
  String get seasonalChristmas => 'Jul';

  @override
  String get seasonalPetals => 'Forårsblomster';

  @override
  String get seasonalFireflies => 'Ildfluer';

  @override
  String get seasonalHalloween => 'Halloween';

  @override
  String get seasonalDensity => 'Tæthed';

  @override
  String get seasonalDensityLight => 'Lys';

  @override
  String get seasonalDensityNormal => 'Normal';

  @override
  String get seasonalDensityHeavy => 'Tung';

  @override
  String get seasonalFollower => 'Fokusfølger';

  @override
  String get seasonalFollowerDescription =>
      'En højtidsfigur, f.eks. halloweens planchette, følger det, du vælger på Hjem';

  @override
  String get seasonalFollowerPointerDescription =>
      'En højtidsfigur, som f.eks. halloweens planchette, erstatter musemarkøren på Hjem';

  @override
  String get seasonalRow => 'Sæsonrække';

  @override
  String get seasonalRowDescription =>
      'Vis en række med højtidsfilm fra dit bibliotek, med forslag fra Seerr, når de er tilgængelige.';

  @override
  String get seasonalRowSubtitle => 'Sæsonaktuelt';

  @override
  String get seasonalRowCountry => 'Land';

  @override
  String get seasonalRowCountryAuto => 'Automatisk';

  @override
  String get countryUnitedStates => 'USA';

  @override
  String get countryCanada => 'Canada';

  @override
  String get seasonalRowCountryOther => 'Andre';

  @override
  String get seasonalRowHolidays => 'Højtider';

  @override
  String get seasonalRowHolidaysHint =>
      'Fjern markeringen ved en højtid for at skjule dens række.';

  @override
  String get seasonalRowAllYear => 'Vis hele året';

  @override
  String get seasonalRowAllYearDescription =>
      'Vis også en højtidsrække uden for højtidsdatoerne, med en ny valgt højtid hver dag.';

  @override
  String get holidayNewYear => 'Nytår';

  @override
  String get holidayValentines => 'Valentinsdag';

  @override
  String get holidayEaster => 'Påske';

  @override
  String get holidayPride => 'Pride';

  @override
  String get holidayHalloween => 'Halloween';

  @override
  String get holidayThanksgiving => 'Thanksgiving';

  @override
  String get holidayChristmas => 'Julefilm';

  @override
  String get holidayLunarNewYear => 'Månenytår';

  @override
  String get holidayDiwali => 'Diwali';

  @override
  String get themeMusic => 'Tema musik';

  @override
  String get playThemeMusicOnDetailPages => 'Afspil temamusik på detaljesider';

  @override
  String get themeMusicVolume => 'Tema musikvolumen';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'Temamusik på Home Rows';

  @override
  String get playWhenBrowsingHomeScreen =>
      'Spil, når du browser på startskærmen';

  @override
  String get loopThemeMusic => 'Gentag temamusik';

  @override
  String get loopThemeMusicSubtitle =>
      'Gentag nummeret i stedet for at afspille det én gang';

  @override
  String get detailsBackgroundBlur => 'Detaljer Baggrundssløring';

  @override
  String get detailsBackgroundOpacity => 'Baggrunds-gennemsigtighed';

  @override
  String pixelValue(int value) {
    return '${value}px';
  }

  @override
  String get browsingBackgroundBlur => 'Browser baggrundssløring';

  @override
  String get maxStreamingBitrate => 'Max streaming bitrate';

  @override
  String get maxResolution => 'Max opløsning';

  @override
  String get playerZoomMode => 'Afspillerzoomtilstand';

  @override
  String get settingsScrollWheelAction => 'Scrollhjul';

  @override
  String get settingsScrollWheelActionDescription =>
      'Vælg hvad der sker når der scrolles på musens hjul.';

  @override
  String get scrollWheelActionOff => 'Fra';

  @override
  String get scrollWheelActionSeek => 'Søg (frem/tilbage)';

  @override
  String get scrollWheelActionVolume => 'Lydstyrke';

  @override
  String get playerTooltipVolume => 'Lydstyrke';

  @override
  String get fit => 'Passe';

  @override
  String get autoCrop => 'Automatisk beskæring';

  @override
  String get cropBlackBars => 'Beskær sorte bjælker';

  @override
  String get settingsCropBlackBarsDescription =>
      'Registrer indkodede letterbox-bjælker, når afspilningen starter, beskær dem, og fyld derefter skærmen. Beskær igen fra afspillerens zoomknap.';

  @override
  String get cropBlackBarsRecropInterval => 'Beskæringsinterval';

  @override
  String get cropBlackBarsOnce => 'Én gang ved start';

  @override
  String get cropBlackBarsEverySecond => 'Hvert sekund';

  @override
  String get settingsCropBlackBarsIntervalDescription =>
      'Følg ændringer i billedformatet under afspilning.';

  @override
  String get playerRecroppingBlackBars => 'Beskærer sorte bjælker igen';

  @override
  String get playerBlackBarsCropped => 'Sorte bjælker beskåret';

  @override
  String get playerNoBlackBarsFound => 'Ingen sorte bjælker fundet';

  @override
  String get playerBlackBarsNotDetected =>
      'Kunne ikke registrere sorte bjælker. Prøv igen i en lysere scene';

  @override
  String get stretch => 'Strække';

  @override
  String get refreshRateSwitching => 'Skift af opdateringshastighed';

  @override
  String get disabled => 'Deaktiveret';

  @override
  String get manual => 'Manuel';

  @override
  String get autoDetect => 'Automatisk registrering';

  @override
  String get scaleOnTv => 'Skala på TV';

  @override
  String get scaleOnDevice => 'Skala på enhed';

  @override
  String get trickPlay => 'Trickspil';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'Vis forhåndsvisningsminiaturer, når du søger';

  @override
  String get trickplayDisplayStyleSingle => 'Enkelt miniaturebillede';

  @override
  String get trickplayDisplayStyleStrip => 'Filmstrimmel';

  @override
  String get trickplayModeFull => 'Fuld skærm';

  @override
  String get trickplaySettingsPreviewHint =>
      'Træk skyderen for at forhåndsvise spoling';

  @override
  String get trickplayPreviewScale => 'Størrelse på forhåndsvisning';

  @override
  String get trickplayVerticalOffset => 'Afstand fra tidslinje';

  @override
  String get trickplayFollowScrubPosition => 'Følg spoleposition';

  @override
  String get trickplayFollowScrubPositionSubtitle =>
      'Forhåndsvisningen glider langs tidslinjen, mens du spoler, i stedet for at forblive centreret';

  @override
  String get trickplayPauseWhileScrubbing => 'Sæt på pause under spoling';

  @override
  String get trickplayPauseWhileScrubbingSubtitle =>
      'Afspilningen sættes på pause, mens du spoler, og fortsætter, når du trykker på Afspil. Slå dette fra for at fortsætte afspilningen og hoppe direkte til det nye tidspunkt';

  @override
  String get showDescriptionOnPause => 'Vis beskrivelse på pause';

  @override
  String get dimVideoShowOverview =>
      'Dæmp video, og vis oversigtstekst, mens den er sat på pause';

  @override
  String get showChapterMarkers => 'Kapitelmærker';

  @override
  String get showChapterMarkersDescription =>
      'Markér, hvor hvert kapitel starter på søgelinjen';

  @override
  String get osdLockButton => 'OSD-låseknap';

  @override
  String get osdLockButtonDescription =>
      'Vis en låseknap, der blokerer berøringsinput, indtil der trykkes længe';

  @override
  String get playerSwipeGestures => 'Stryg for lydstyrke og lysstyrke';

  @override
  String get playerSwipeGesturesDescription =>
      'Stryg op eller ned på afspilleren for at ændre lysstyrke til venstre og lydstyrke til højre';

  @override
  String get playerSwipeSeek => 'Stryg for at spole';

  @override
  String get playerSwipeSeekDescription =>
      'Stryg til venstre eller højre på afspilleren for at spole tilbage eller frem, mens betjeningsknapperne er skjult';

  @override
  String get invertGestureIndicators => 'Omvendte gestusindikatorer';

  @override
  String get invertGestureIndicatorsDescription =>
      'Vis indikatorer for lysstyrke og lydstyrke på samme eller modsatte side af skærmen i forhold til strygebevægelsen';

  @override
  String get gestureIndicatorSame => 'Samme';

  @override
  String get gestureIndicatorInverted => 'Omvendt';

  @override
  String get osdButtons => 'Afspillerknapper';

  @override
  String get osdButtonsDescription => 'Vælg, hvilke knapper afspilleren viser';

  @override
  String get osdButtonsSectionDescription =>
      'Afspilningsknapper vises altid. Alt nedenfor bestemmer du selv, og hver enhedstype har sin egen liste.';

  @override
  String get detailButtons => 'Handlingsknapper';

  @override
  String get detailButtonsDescription =>
      'Vælg, hvilke knapper detaljeskærmen viser';

  @override
  String get detailButtonsSectionDescription =>
      'Afspil er altid først, og de låste knapper vises altid. Alt andet bestemmer du selv, og hver enhedstype har sin egen liste.';

  @override
  String get actionButtonsOnScreen => 'Handlingsknapper på skærmen';

  @override
  String get actionButtonsOnScreenDescription =>
      'Tilpas, hvor mange handlingsknapper der vises, før resten samles i menuen Flere handlinger.';

  @override
  String get actionButtonsOnScreenCappedDescription =>
      'Stage viser højst 5 knapper, Quick Look 6 og Frost 5 eller 6 afhængigt af skærmen. Resten ligger under Mere.';

  @override
  String get actionButtonsOnScreenAuto => 'Automatisk (temastandard)';

  @override
  String get actionButtonsOnScreenPlayOnly => '1 (kun afspil)';

  @override
  String get actionButtonsOnScreenAll => 'Alle (vandret rulning)';

  @override
  String get detailMetadata => 'Metadatarække';

  @override
  String get detailMetadataDescription =>
      'Vælg, hvilke metadata detaljeskærmen viser, og i hvilken rækkefølge';

  @override
  String get detailMetadataSectionDescription =>
      'Slå metadataelementer til eller fra, og bestem rækkefølgen på detaljeskærmen. Hver enhedstype har sin egen liste.';

  @override
  String get detailMetadataYear => 'Udgivelsesår';

  @override
  String get detailMetadataParentalRating => 'Aldersgrænse';

  @override
  String get detailMetadataRuntimeAndSeasons => 'Spilletid og sæsoner';

  @override
  String get detailMetadataStatus => 'Seriestatus';

  @override
  String get detailMetadataStatusSubtitle =>
      'Viser, om serien fortsætter, er afsluttet eller vender tilbage';

  @override
  String get detailMetadataGenres => 'Genrer';

  @override
  String get detailMetadataSeerrAvailability => 'Seerr-tilgængelighed';

  @override
  String get detailMetadataSeerrAvailabilitySubtitle =>
      'Viser status for anmodninger og tilgængelighed fra Seerr';

  @override
  String get detailMetadataUpcomingEpisodeDate => 'Kommende afsnit';

  @override
  String get detailMetadataUpcomingEpisodeDateSubtitle =>
      'Bruger Sonarr og TMDB til at vise kommende udgivelsesdatoer';

  @override
  String get detailSections => 'Sektioner';

  @override
  String get detailSectionsDescription =>
      'Vælg, hvilke dele af detaljeskærmen der skal vises';

  @override
  String get detailSectionsScreenDescription =>
      'Kun de sektioner, som den aktuelle stil for detaljeskærmen kan vise, er med på listen. Hvis du skjuler en, skjules den i alle stile, der har den.';

  @override
  String get detailSectionGroupHeader => 'Sidehoved';

  @override
  String get detailSectionGroupSections => 'Sektioner';

  @override
  String get detailSectionGroupPerson => 'Personsider';

  @override
  String get detailSectionGroupCollection => 'Samlingssider';

  @override
  String get detailSectionGroupOther => 'Andre';

  @override
  String get detailSectionLogo => 'Logo';

  @override
  String get detailSectionLogoSubtitle =>
      'Viser titlen som tekst, når den er slået fra';

  @override
  String get detailSectionTagline => 'Tagline';

  @override
  String get detailSectionPoster => 'Plakat';

  @override
  String get detailSectionVersionBadge => 'Versionsbadge';

  @override
  String get detailSectionUpNext => 'Næste';

  @override
  String get detailSectionLyrics => 'Sangtekster';

  @override
  String get detailSectionCast => 'Medvirkende';

  @override
  String get detailSectionCastSubtitle => 'Også på samlingssider';

  @override
  String get detailSectionCrew => 'Instruktører og forfattere';

  @override
  String get detailSectionStudios => 'Studier';

  @override
  String get detailSectionChapters => 'Kapitler';

  @override
  String get detailSectionExtras => 'Ekstramateriale';

  @override
  String get detailSectionCollections => 'Kollektioner';

  @override
  String get detailSectionMoreLikeThis => 'Mere som dette';

  @override
  String get detailSectionMoreLikeThisSubtitle =>
      'Også lignende album og kunstnere';

  @override
  String get detailSectionMoreEpisodes => 'Flere afsnit';

  @override
  String get detailSectionMoreEpisodesSubtitle => 'På afsnitssider';

  @override
  String get detailSectionMediaInfo => 'Medieinfo';

  @override
  String get detailSectionMediaInfoSubtitle =>
      'Fil, streams og tjek af direkte afspilning';

  @override
  String get detailSectionSeerrGenresTags => 'Genrer og tags';

  @override
  String get detailSectionSeerrStats => 'Statistik';

  @override
  String get detailSectionSeerrStreaming => 'Streamingtjenester';

  @override
  String get seerrStreamingOn => 'Stream på';

  @override
  String get detailSectionSeerrRecommendations => 'Anbefalinger';

  @override
  String get detailSectionSeerrSimilar => 'Lignende titler';

  @override
  String get detailSectionSeerrCollection => 'Samlingsbanner';

  @override
  String get detailSectionSeerrPersonAppearances => 'Udseender';

  @override
  String get detailSectionSeerrPersonCrew => 'Opgaver på filmholdet';

  @override
  String get detailSectionPersonPagesSubtitle => 'På personsider';

  @override
  String get detailSectionBiography => 'Biografi';

  @override
  String get detailSectionBirthplace => 'Fødested';

  @override
  String get detailSectionPersonLinks => 'Links';

  @override
  String get detailSectionPersonLinksSubtitle => 'IMDb, TMDB og sociale medier';

  @override
  String get detailSectionMinimalistFallbackSubtitle =>
      'Vises på sider, som Minimalist overlader til Spotlight';

  @override
  String get detailSectionGuestAppearances => 'Gæsteoptrædener';

  @override
  String get detailSectionMusicVideos => 'Musikvideoer';

  @override
  String get detailSectionPlaylistOrder => 'Rækkefølge i afspilningsliste';

  @override
  String get detailSectionBookGenres => 'Boggenrer';

  @override
  String get detailSectionPhotoExif => 'Fotodetaljer';

  @override
  String upcomingEpisodeNext(String date, int season, int episode) {
    return 'Næste: $date (S$season:E$episode)';
  }

  @override
  String get upcomingEpisodeToday => 'I dag';

  @override
  String get upcomingEpisodeTomorrow => 'I morgen';

  @override
  String get radarrCalendarRow => 'Kommende film (Radarr)';

  @override
  String get sonarrCalendarRow => 'Kommende tv-serier (Sonarr)';

  @override
  String get mergedCalendarRow => 'Kommende udgivelser';

  @override
  String get arrCalendarsRowSubtitle => 'Radarr- og Sonarr-kalendere';

  @override
  String get radarrCalendarRowSubtitle => 'Radarr-kalender';

  @override
  String get sonarrCalendarRowSubtitle => 'Sonarr-kalender';

  @override
  String calendarReleaseIn(int days, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Om $days dage',
      one: 'I morgen',
      zero: 'I dag',
    );
    return '$_temp0 ($date)';
  }

  @override
  String get calendarReleaseCinema => 'Biograf';

  @override
  String get calendarReleaseDigital => 'Digital';

  @override
  String get calendarReleasePhysical => 'Fysisk';

  @override
  String get upcomingCalendars => 'Kommende kalendere';

  @override
  String get upcomingCalendarsDescription =>
      'Vælg, hvad Radarr- og Sonarr-rækkerne skal vise.';

  @override
  String get radarrCalendarShowCinema => 'Vis kommende biografpremierer';

  @override
  String get radarrCalendarShowDigital => 'Vis kommende digitale udgivelser';

  @override
  String get radarrCalendarShowPhysical => 'Vis kommende fysiske udgivelser';

  @override
  String get calendarShowReleaseDate => 'Vis udgivelsesdato på Hjem';

  @override
  String get radarrCalendarHideDownloaded =>
      'Skjul film, der allerede er på serveren';

  @override
  String get sonarrCalendarShowEpisodeInfo => 'Vis afsnitsoplysninger';

  @override
  String get sonarrCalendarHideDownloaded =>
      'Skjul afsnit, der allerede er på serveren';

  @override
  String get mergeRadarrSonarrCalendars =>
      'Slå Sonarr- og Radarr-kalendere sammen';

  @override
  String get moveUp => 'Flyt op';

  @override
  String get moveDown => 'Flyt ned';

  @override
  String get buttonOrderHint =>
      'Brug pilene til at ændre rækkefølgen. På en fjernbetjening flytter venstre og højre den markerede knap. Slår du én fra, flyttes den ned under resten.';

  @override
  String get buttonShownInSyncPlayGroup =>
      'Vises kun, når du er med i en gruppevisning';

  @override
  String get orientationLock => 'Retningslås';

  @override
  String get fullscreen => 'Fuld skærm';

  @override
  String get audioBehavior => 'Lydadfærd';

  @override
  String get downmixToStereo => 'Downmix til stereo';

  @override
  String get defaultAudioLanguage => 'Standard lydsprog';

  @override
  String get fallbackAudioLanguage => 'Reservesprog for lyd';

  @override
  String get preferDefaultAudioTrack => 'Foretræk standardlydspor';

  @override
  String get preferFileDefaultAudioTrackDescription =>
      'Vælg det spor, filen markerer som standard, før der matches sprog.';

  @override
  String get preferAudioDescription => 'Foretræk synstolkningsspor';

  @override
  String get preferAudioDescriptionDescription =>
      'Foretræk synstolkningsspor frem for normale spor.';

  @override
  String get autoServerDefault => 'Auto (serverstandard)';

  @override
  String get english => 'engelsk';

  @override
  String get spanish => 'spansk';

  @override
  String get french => 'fransk';

  @override
  String get german => 'tysk';

  @override
  String get italian => 'italiensk';

  @override
  String get portuguese => 'portugisisk';

  @override
  String get japanese => 'japansk';

  @override
  String get korean => 'koreansk';

  @override
  String get chinese => 'kinesisk';

  @override
  String get russian => 'russisk';

  @override
  String get arabic => 'arabisk';

  @override
  String get hindi => 'hindi';

  @override
  String get dutch => 'hollandsk';

  @override
  String get swedish => 'svensk';

  @override
  String get norwegian => 'norsk';

  @override
  String get danish => 'dansk';

  @override
  String get finnish => 'finsk';

  @override
  String get polish => 'Polere';

  @override
  String get ac3Passthrough => 'AC3-passthrough';

  @override
  String get dtsPassthrough => 'DTS-passthrough';

  @override
  String get trueHdSupport => 'TrueHD-understøttelse';

  @override
  String get enableDtsPassthrough =>
      'Bitstream DTS-lyd kun til AVR; kræver modtagerunderstøttelse og DTS-kildespor';

  @override
  String get settingsAudioFallbackCodec => 'Reservecodec for lyd';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'Vælg det format, flerkanalslyd skal transkodes til, når kildestrømmen hverken kan afspilles direkte eller sendes igennem.';

  @override
  String get transcodeAudioCodecs => 'Lydcodecs til transkodning';

  @override
  String get transcodeAudioCodecsDescription =>
      'Serveren konverterer lyd i disse formater i stedet for at sende den uændret.';

  @override
  String get settingsAudioFallbackCodecAuto =>
      'Registrér automatisk\n(anbefales)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(standard)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(kun stereo)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(effektiv)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(tabsfri)';

  @override
  String get settingsMaxAudioChannels => 'Maks. antal lydkanaler';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'Angiv det maksimale antal kanaler i dit lydanlæg. Flerkanalsstrømme, der overskrider denne grænse, bliver downmixet eller transkodet.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'Registrér automatisk\n(hardwarestandard)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 Mono';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 Stereo';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 Surround';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 Kvadrofonisk';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 Surround';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 Surround';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 Surround';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 Surround';

  @override
  String get settingsAudioPassthroughAdvanced => 'Passthrough (avanceret)';

  @override
  String get settingsAudioCodecPassthrough => 'Codec-passthrough';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'Aktiver kun formater, som din AVR eller HDMI-vask understøtter.';

  @override
  String get settingsAudioEac3Passthrough => 'EAC3-passthrough';

  @override
  String get settingsAudioDtsCorePassthrough => 'DTS Core-passthrough';

  @override
  String get settingsAudioDtsHdPassthrough => 'DTS-HD MA-passthrough';

  @override
  String get settingsAudioPassthroughMode => 'Gennemløb';

  @override
  String get settingsAudioPassthroughModeDescription =>
      'Hvordan komprimeret surroundlyd sendes til dit tv eller din receiver.';

  @override
  String get settingsAudioDelayDecoded => 'Lydforsinkelse (afkodet)';

  @override
  String get settingsAudioDelayDecodedDescription =>
      'Bruges på alle videoer, når denne enhed afkoder lyden. Negativ værdi afspiller lyden tidligere.';

  @override
  String get settingsAudioDelayPassthrough => 'Lydforsinkelse (passthrough)';

  @override
  String get settingsAudioDelayPassthroughDescription =>
      'Bruges på alle videoer, når lyden sendes som passthrough til dit tv eller din receiver. Negativ værdi afspiller lyden tidligere.';

  @override
  String get settingsAudioPassthroughModeDisabled =>
      'Deaktiveret (afkod altid på denne enhed)';

  @override
  String get settingsAudioPassthroughModeAuto =>
      'Automatisk (følg enhedens registrerede understøttelse)';

  @override
  String get settingsAudioPassthroughModeManual =>
      'Manuel (vælg formater nedenfor)';

  @override
  String get settingsAudioPassthroughSystemNote =>
      'Din Apple-enhed bestemmer selv, hvilken lyd der når uændret frem til din receiver. DTS og TrueHD afkodes altid på enheden først.';

  @override
  String get settingsAudioPassthroughOutput => 'Passthrough-output';

  @override
  String get settingsAudioPassthroughOutputDescription =>
      'Afgør, hvad der pakker bitstreams til HDMI-forbindelsen. Prøv appens pakker, hvis passthrough er uden lyd eller ustabil på denne enhed.';

  @override
  String get settingsAudioPassthroughOutputPlatform =>
      'Automatisk, systemets pakker (AudioTrack RAW)';

  @override
  String get settingsAudioPassthroughOutputIec =>
      'Appens pakker (AudioTrack IEC)';

  @override
  String get settingsAudioPassthroughOutputIecLabel => 'App (IEC)';

  @override
  String get settingsAudioPassthroughOutputIecTrueHd =>
      'Appens pakker kun til TrueHD';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdLabel => 'App (kun TrueHD)';

  @override
  String get settingsAudioPassthroughOutputPlatformHint =>
      'Virker med de fleste tv\'er og receivere. Start her.';

  @override
  String get settingsAudioPassthroughOutputIecHint =>
      'Prøv denne, hvis passthrough er uden lyd eller ustabil med Automatisk.';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdHint =>
      'Prøv denne, hvis TrueHD afspilles uden Atmos med Automatisk, men andre formater ikke vil starte med appens pakker.';

  @override
  String get settingsAudioPassthroughFallback => 'Afkod passthrough uden lyd';

  @override
  String get settingsAudioPassthroughFallbackDescription =>
      'Hvis outputtet ikke kan afspille et passthrough-spor og forbliver uden lyd, afkodes det på denne enhed i stedet.';

  @override
  String get settingsDownmixToStereoDescription =>
      'Miks al afkodet lyd ned til to kanaler.';

  @override
  String get settingsAudioEac3IncludesAtmos =>
      'Send E-AC-3 som bitstream, inklusive Dolby Atmos (JOC).';

  @override
  String get settingsAudioDtsHdIncludesDtsX =>
      'Send DTS-HD som bitstream, inklusive DTS:X.';

  @override
  String get settingsAudioTrueHdIncludesAtmos =>
      'Send TrueHD som bitstream, inklusive Dolby Atmos.';

  @override
  String get settingsAudioTrueHdPassthrough => 'TrueHD-passthrough';

  @override
  String get settingsDetectedAudioCapabilities => 'Detekteret lydkapacitet';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'Der er endnu ikke et øjebliksbillede af runtime-kapacitet tilgængelig.';

  @override
  String get settingsAudioRouteLabel => 'Rute';

  @override
  String get settingsAudioDecodeLabel => 'Afkode';

  @override
  String get settingsAudioPassthroughLabel => 'Gennemløb';

  @override
  String get settingsAudioHdRoute => 'HD audio rute';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'Højttaler';

  @override
  String get settingsAudioRouteHeadphones => 'Hovedtelefoner';

  @override
  String settingsAudioPcmChannels(int count) {
    return '$count-kanals PCM';
  }

  @override
  String get nightMode => 'Nattilstand';

  @override
  String get compressDynamicRange => 'Komprimer det dynamiske område';

  @override
  String get advancedMpv => 'Avanceret mpv';

  @override
  String get enableCustomMpvConf => 'Aktiver Custom mpv.conf';

  @override
  String get applyMpvConfBeforePlayback =>
      'Anvend en brugerspecificeret mpv.conf før afspilning starter';

  @override
  String get unsafeAdvancedMpvOptions => 'Usikre avancerede mpv-indstillinger';

  @override
  String get unsafeMpvOptionsDescription =>
      'Tillad et bredere sæt af mpv-indstillinger. Kan bryde afspilningsadfærd.';

  @override
  String get hardwareDecoding => 'Hardware afkodning';

  @override
  String get hardwareDecodingSubtitle =>
      'Kan forbedre ydeevnen, men kan forårsage afspilningsproblemer på nogle enheder.';

  @override
  String get nextUpAndQueuing => 'Næste op & i kø';

  @override
  String get nextUpDisplay => 'Visning af Næste op';

  @override
  String get extended => 'Udvidet';

  @override
  String get minimal => 'Minimal';

  @override
  String get nextUpTimeout => 'Næste op timeout';

  @override
  String secondsValue(int value) {
    return '${value}s';
  }

  @override
  String get mediaQueuing => 'Mediekø';

  @override
  String get autoQueueNextEpisodes => 'Sæt automatisk næste afsnit i kø';

  @override
  String get stillWatchingPrompt => 'Ser stadig prompt';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return 'Efter $episodes episoder / ${hours}h';
  }

  @override
  String get resumeAndSkip => 'Genoptag og spring over';

  @override
  String get resumeRewind => 'Genopspol tilbage';

  @override
  String get unpauseRewind => 'Genoptag Spol tilbage';

  @override
  String get fiveSeconds => '5 sekunder';

  @override
  String get tenSeconds => '10 sekunder';

  @override
  String get fifteenSeconds => '15 sekunder';

  @override
  String get thirtySeconds => '30 sekunder';

  @override
  String get skipBackLength => 'Spring tilbage Længde';

  @override
  String get skipForwardLength => 'Spring fremad længde';

  @override
  String get customMpvConfPath => 'Brugerdefineret mpv.conf-sti';

  @override
  String get notSetMpvConf =>
      'Ikke indstillet. Moonfin vil prøve en standard mpv.conf i app/data-mapper.';

  @override
  String get selectMpvConf => 'Vælg mpv.conf';

  @override
  String get pathToMpvConf => '/sti/til/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'Stilindstillinger (størrelse, farve, offset) gælder for tekstbaserede undertekster (SRT, VTT, TTML). ASS/SSA-undertekster bruger deres egen indlejrede stil, medmindre \"ASS/SSA Direct Play\" er slået fra. Bitmap-undertekster (PGS, DVB, VobSub) kan ikke ændres.';

  @override
  String get defaultSubtitleLanguage => 'Standardsprog for undertekster';

  @override
  String get subtitleDownloadLanguages => 'Sprog til download af undertekster';

  @override
  String get subtitleDownloadLanguagesDescription =>
      'Sprog, der søges efter ved download af undertekster, op til 5. Auto søger efter ét sprog valgt ud fra dit standardsprog for undertekster eller videoen.';

  @override
  String get preferredSecondarySubtitleLanguage =>
      'Foretrukket sekundært undertekstsprog';

  @override
  String get secondarySubtitlesEnabledSubtitle =>
      'Vis et ekstra undertekstspor samtidig. Undertekstmenuen spørger derefter først, om du vil vælge det primære eller sekundære spor';

  @override
  String get defaultToNoSubtitles => 'Standard til Ingen undertekster';

  @override
  String get turnOffSubtitlesByDefault => 'Slå undertekster fra som standard';

  @override
  String get subtitleSize => 'Undertekst størrelse';

  @override
  String get primarySubtitleSlot => 'Primært spor';

  @override
  String get secondarySubtitleSlot => 'Sekundært spor';

  @override
  String get secondarySubtitleTrack => 'Sekundære undertekster';

  @override
  String get secondaryDelayAdjustment => 'Justering af sekundær forsinkelse';

  @override
  String decreaseValue(String setting) {
    return 'Reducer $setting';
  }

  @override
  String increaseValue(String setting) {
    return 'Forøg $setting';
  }

  @override
  String get textFillColor => 'Tekstfyldfarve';

  @override
  String get backgroundColor => 'Baggrundsfarve';

  @override
  String get textStrokeColor => 'Tekst stregfarve';

  @override
  String get subtitleCustomization => 'Tilpasning af undertekster';

  @override
  String get subtitleCustomizationDescription =>
      'Tilpas undertekstens udseende';

  @override
  String get subtitleMode => 'Underteksttilstand';

  @override
  String get subtitleModeFlagged => 'Markeret';

  @override
  String get subtitleModeAlways => 'Altid';

  @override
  String get subtitleModeForeign => 'Fremmedsprog';

  @override
  String get subtitleModeForced => 'Tvungen';

  @override
  String get subtitleModeFlaggedDescription =>
      'Afspiller spor, der i mediefilens metadata er markeret som \"default\" eller \"forced\".';

  @override
  String get subtitleModeAlwaysDescription =>
      'Indlæser og viser automatisk undertekster, hver gang en video starter.';

  @override
  String get subtitleModeForeignDescription =>
      'Slår automatisk undertekster til, hvis standardlydsporet er på et fremmedsprog.';

  @override
  String get subtitleModeForcedDescription =>
      'Indlæser kun undertekster, der udtrykkeligt er mærket med det tvungne metadataflag.';

  @override
  String get subtitleModeNoneDescription =>
      'Deaktiverer automatisk indlæsning af undertekster fuldstændigt.';

  @override
  String get fallbackSubtitleLanguage => 'Reservesprog for undertekster';

  @override
  String get subtitleStream => 'Undertekststrøm';

  @override
  String get subtitlePreviewText =>
      'Den hurtige brune ræv hopper over den dovne hund';

  @override
  String get verticalOffset => 'Lodret offset';

  @override
  String get pgsDirectPlay => 'PGS direkte spil';

  @override
  String get directPlayPgsSubtitles => 'Direkte afspilning af PGS-undertekster';

  @override
  String get assSsaDirectPlay => 'ASS/SSA Direct Play';

  @override
  String get directPlayAssSsaSubtitles => 'Afspil ASS/SSA undertekster direkte';

  @override
  String get white => 'Hvid';

  @override
  String get black => 'Sort';

  @override
  String get yellow => 'Gul';

  @override
  String get green => 'Grøn';

  @override
  String get cyan => 'Cyan';

  @override
  String get red => 'Rød';

  @override
  String get transparent => 'Gennemsigtig';

  @override
  String get semiTransparentBlack => 'Semi-transparent sort';

  @override
  String get semiTransparentWhite => 'Halvgennemsigtig hvid';

  @override
  String get lightGray => 'Lysegrå';

  @override
  String get darkGray => 'Mørkegrå';

  @override
  String get blue => 'Blå';

  @override
  String get magenta => 'Magenta';

  @override
  String get global => 'Global';

  @override
  String get desktop => 'Computer';

  @override
  String get mobile => 'Mobil';

  @override
  String get tv => 'TV';

  @override
  String loadedProfileSettings(String profile) {
    return 'Indlæste $profile profilindstillinger.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return 'Kunne ikke indlæse $profile profilindstillinger.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'Synkroniserede lokale indstillinger til $profile profil.';
  }

  @override
  String get syncing => 'Synkroniserer...';

  @override
  String resetProfileTitle(String profile) {
    return 'Nulstil $profile?';
  }

  @override
  String resetProfileDescription(String profile) {
    return 'Dette sletter profilen $profile fra serveren og nulstiller alle synkroniserede indstillinger på denne enhed til standardværdierne.';
  }

  @override
  String get resetGlobalProfileDescription =>
      'Dette sletter alle gemte profiler fra serveren og nulstiller alle synkroniserede indstillinger på denne enhed til standardværdierne.';

  @override
  String profileReset(String profile) {
    return 'Profilen $profile er nulstillet til standardværdierne.';
  }

  @override
  String get resetRatingsTitle => 'Nulstil bedømmelser?';

  @override
  String get resetRatingsDescription =>
      'Dette nulstiller alle indstillinger for bedømmelser til standardværdierne, herunder hvilke kilder der vises og deres rækkefølge.';

  @override
  String get ratingsReset => 'Bedømmelser er nulstillet til standardværdierne.';

  @override
  String failedToResetProfile(String profile) {
    return 'Kunne ikke nulstille profilen $profile.';
  }

  @override
  String get profileSyncHidden => 'Profilsynkronisering skjult';

  @override
  String get enablePluginSyncDescription =>
      'Aktiver Server Plugin Sync i Plugin-indstillinger for at vise profilkontrolelementer her.';

  @override
  String get quality => 'Kvalitet';

  @override
  String get defaultDownloadQuality => 'Standard downloadkvalitet';

  @override
  String get network => 'Netværk';

  @override
  String get wifiOnlyDownloads => 'Kun WiFi-downloads';

  @override
  String get tvOfflineDownloads => 'Aktiver offlinedownloads';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Vis downloadmuligheder på detaljesider';

  @override
  String get reportDownloadsActivity => 'Vis downloads på serveren';

  @override
  String get reportDownloadsActivitySubtitle =>
      'Lad serveradministratoren se dine transkodede downloads i kontrolpanelet';

  @override
  String get onlyDownloadOnWifi => 'Download kun, når du er tilsluttet WiFi';

  @override
  String get storage => 'Opbevaring';

  @override
  String get storageUsed => 'Opbevaring brugt';

  @override
  String get manage => 'Styre';

  @override
  String get calculating => 'Beregner...';

  @override
  String get downloadLocation => 'Download placering';

  @override
  String get defaultLabel => 'Misligholdelse';

  @override
  String get sdCard => 'SD-kort';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android lader kun Moonfin skrive til sine egne mapper, og denne enhed har intet flytbart lager. Slå Gem i mappen Downloads til ovenfor for at gemme downloads et sted, som andre apps har adgang til.';

  @override
  String get saveToDownloadsFolder => 'Gem i mappen Downloads';

  @override
  String get downloadsVisibleToOtherApps =>
      'Downloads/Moonfin — synlig for andre apps';

  @override
  String get dangerZone => 'Farezone';

  @override
  String get clearAllDownloads => 'Ryd alle downloads';

  @override
  String get original => 'Original';

  @override
  String get changeDownloadLocation => 'Skift downloadplacering';

  @override
  String get changeDownloadLocationDescription =>
      'Nye downloads vil blive gemt i den valgte mappe. Eksisterende downloads forbliver på deres nuværende placering og kan administreres fra lagerindstillinger.';

  @override
  String get confirm => 'Bekræfte';

  @override
  String get cannotWriteToFolder =>
      'Kan ikke skrive til den valgte mappe. Vælg en anden placering, eller giv lagertilladelser.';

  @override
  String get saveToDownloadsFolderQuestion =>
      'Vil du gemme i mappen Downloads?';

  @override
  String get saveToDownloadsFolderDescription =>
      'Downloadede medier vil blive gemt i Downloads/Moonfin på din enhed. Disse filer vil være synlige for andre apps, såsom dit galleri eller din musikafspiller.\n\nEksisterende downloads forbliver på deres nuværende placering.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Transkodning: Resterende tid ikke tilgængelig';

  @override
  String get enable => 'Aktiver';

  @override
  String get clearAllDownloadsWarning =>
      'Dette vil slette alle downloadede medier og kan ikke fortrydes.';

  @override
  String get clearAll => 'Ryd alle';

  @override
  String get navigationStyle => 'Navigationsstil';

  @override
  String get topBar => 'Top bar';

  @override
  String get leftSidebar => 'Venstre sidebjælke';

  @override
  String get showShuffleButton => 'Vis Shuffle-knap';

  @override
  String get showGenresButton => 'Vis genrer knap';

  @override
  String get showFavoritesButton => 'Knappen Vis favoritter';

  @override
  String get showLiveTvButton => 'Vis knappen Live-tv';

  @override
  String get showDownloadsButton => 'Vis knappen Downloads';

  @override
  String get showLibrariesInButton => 'Vis biblioteker i værktøjslinjen';

  @override
  String get showLibrariesIndividually => 'Vis biblioteker separat';

  @override
  String get showLibrariesIndividuallySubtitle =>
      'Vis hvert bibliotek som sin egen knap i navigationslinjen i stedet for i menuen Biblioteker';

  @override
  String get navbarAlwaysExpanded => 'Udvid altid navigationslinjens etiketter';

  @override
  String get showSeerrButton => 'Vis Seerr-knap';

  @override
  String get navbarOpacity => 'Navbar Opacitet';

  @override
  String get navbarColor => 'Navbar farve';

  @override
  String get mediaBarOverlayColor => 'Overlay-farve';

  @override
  String get mediaBarOverlayOpacity => 'Overlay-opacitet';

  @override
  String get gray => 'Grå';

  @override
  String get darkBlue => 'Mørkeblå';

  @override
  String get purple => 'Lilla';

  @override
  String get teal => 'Blågrøn';

  @override
  String get navy => 'Flåde';

  @override
  String get charcoal => 'Trækul';

  @override
  String get brown => 'Brun';

  @override
  String get darkRed => 'Mørkerød';

  @override
  String get darkGreen => 'Mørkegrøn';

  @override
  String get slate => 'Skifer';

  @override
  String get indigo => 'Indigo';

  @override
  String get libraryDisplay => 'Biblioteksvisning';

  @override
  String get posterLabel => 'Plakat';

  @override
  String get thumbnailLabel => 'Miniaturebillede';

  @override
  String get bannerLabel => 'Banner';

  @override
  String get overridePerLibrarySettings =>
      'Tilsidesæt indstillingerne pr. bibliotek';

  @override
  String get applyImageTypeToAllLibraries =>
      'Anvend billedtype på alle biblioteker';

  @override
  String get multiServerLibraries => 'Multi-Server biblioteker';

  @override
  String get showLibrariesFromAllServers =>
      'Vis biblioteker fra alle tilsluttede servere';

  @override
  String get mergeLibrariesByType => 'Flet biblioteker for film og serier';

  @override
  String get mergeLibrariesByTypeDescription =>
      'Når biblioteker fra flere servere er slået til, vises ét bibliotek for film og ét for serier på tværs af alle servere. En titel, der findes på flere servere, vises kun én gang.';

  @override
  String mergedServerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'På $count servere',
    );
    return '$_temp0';
  }

  @override
  String mergedCopiesNotChanged(String servers) {
    return 'Ikke ændret på $servers';
  }

  @override
  String get recentlyAddedAndReleased => 'Nyligt tilføjet og udgivet';

  @override
  String get hideWatchedInRecentRows => 'Skjul sete';

  @override
  String get hideWatchedInRecentRowsDescription =>
      'Skjul set indhold fra rækkerne Senest tilføjet og Senest udgivet på Hjem.';

  @override
  String get mergeRecentRowsByType => 'Flet seneste rækker efter type';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Kombiner separate biblioteker af samme type i rækkerne „Senest tilføjet“ og „Senest udgivet“ på hjemmeskærmen.';

  @override
  String get libraryView => 'Biblioteksvisning';

  @override
  String get libraryStyle => 'Stil for videobibliotek';

  @override
  String get libraryStyleDescription =>
      'Klassisk er det oprindelige sidehoved med ikonknapper. Moderne samler søgning samt sorterings-, grupperings- og filterknapper med tekst i én bjælke. Fastgjort flytter betjeningen og bogstaverne over i et sidepanel.';

  @override
  String get libraryStyleDescriptionPhone =>
      'Klassisk er det oprindelige sidehoved med ikonknapper. Moderne tilføjer sorterings-, grupperings- og filterknapper med tekst under søgefeltet. Fastgjort samler betjeningen i en bjælke nederst på skærmen.';

  @override
  String get libraryStyleClassic => 'Klassisk';

  @override
  String get libraryStyleModern => 'Moderne';

  @override
  String get libraryStyleDocked => 'Fastgjort';

  @override
  String get bookLibraryStyle => 'Stil for bogbibliotek';

  @override
  String get bookLibraryStyleDescription =>
      'Klassisk er de oprindelige hylder under en fremhævet titel. Læsesal lægger ud med det, du læser, på store kort. Boghandel viser hele biblioteket i et gitter.';

  @override
  String get bookLibraryStyleClassic => 'Klassisk';

  @override
  String get bookLibraryStyleReadingRoom => 'Læsesal';

  @override
  String get bookLibraryStyleBookstore => 'Boghandel';

  @override
  String get musicLibraryStyle => 'Stil for musikbibliotek';

  @override
  String get musicLibraryStyleDescription =>
      'Klassisk er de oprindelige rækker under kortet „Fortsæt, hvor du slap“. Hurtig adgang starter med et gitter af dine seneste album og afspilningslister. Fordybende lægger ud med det album, du lytter til.';

  @override
  String get musicLibraryStyleClassic => 'Klassisk';

  @override
  String get musicLibraryStyleQuickAccess => 'Hurtig adgang';

  @override
  String get musicLibraryStyleImmersive => 'Fordybende';

  @override
  String get jumpBackIn => 'Lyt videre';

  @override
  String get yourPlaylists => 'Dine afspilningslister';

  @override
  String get fromThisAlbum => 'Fra dette album';

  @override
  String get searchMusic => 'Søg i musik';

  @override
  String bookSeriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count serier',
      one: '1 serie',
    );
    return '$_temp0';
  }

  @override
  String bookInProgressCount(int count) {
    return '$count i gang';
  }

  @override
  String bookBrowseAllTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Gennemse alle $count titler',
      one: 'Gennemse 1 titel',
    );
    return '$_temp0';
  }

  @override
  String get searchBooks => 'Søg i bøger';

  @override
  String get libraryShowLabel => 'Vis';

  @override
  String get libraryAToZ => 'A til Å';

  @override
  String get libraryJumpToLetter => 'Hop til bogstav';

  @override
  String get groupItemsIntoCollections => 'Gruppér elementer i samlinger';

  @override
  String get hideCollectionAssociatedItems =>
      'Skjul biblioteksemner, der hører til en samling, når du gennemser biblioteker';

  @override
  String get groupItemsIntoCollectionsDialogTitle =>
      'Bemærkning om biblioteksgruppering';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'For at bruge denne indstilling skal du sikre dig, at biblioteksindstillingerne \"Gruppér film i samlinger\" og/eller \"Gruppér serier i samlinger\" er slået til under dit biblioteks visningsindstillinger på din Jellyfin- eller Emby-server.';

  @override
  String get libraryVisibility => 'Bibliotekets synlighed';

  @override
  String get libraryVisibilityDescription =>
      'Skift startsidesynlighed pr. bibliotek. Genstart Moonfin for at ændringerne træder i kraft.';

  @override
  String get showInNavigation => 'Vis i navigation';

  @override
  String get showInLatestMedia => 'Vis i seneste medier';

  @override
  String get libraryOrder => 'Biblioteksrækkefølge';

  @override
  String get libraryOrderSubtitle => 'Vælg rækkefølgen på dine biblioteker';

  @override
  String get libraryOrderDescription =>
      'Dine biblioteker vises i denne rækkefølge under Mine medier, rækkerne med senest tilføjede og i navigationslinjen. Rækkefølgen gemmes på din serverkonto, så andre apps, du logger ind i, også bruger den.';

  @override
  String get libraryOrderTvHint =>
      'Tryk til venstre eller højre for at flytte det markerede bibliotek.';

  @override
  String get libraryOrderSaveFailed => 'Kunne ikke gemme biblioteksrækkefølgen';

  @override
  String get sourceLibraries => 'Kildebiblioteker';

  @override
  String get sourceCollections => 'Kildesamlinger';

  @override
  String get excludedGenres => 'Udelukkede genrer';

  @override
  String get selectAll => 'Vælg alle';

  @override
  String itemsSelected(int count) {
    return '$count valgt';
  }

  @override
  String get mediaBar => 'Mediebar';

  @override
  String get mediaSources => 'Mediekilder';

  @override
  String get behavior => 'Opførsel';

  @override
  String get seconds => 'sekunder';

  @override
  String get mediaBarMode => 'Mediebar stil';

  @override
  String get mediaBarModeDescription =>
      'Vælg mellem forskellige medielinjestilarter, eller slå medielinjen fra';

  @override
  String get peekHomeRows => 'Lad rækker titte frem på Hjem';

  @override
  String get peekHomeRowsDescription =>
      'Vis den øverste halvdel af første række langs bunden af mediebjælken';

  @override
  String get mediaBarModeMoonfin => 'Moonfin';

  @override
  String get mediaBarModeMakd => 'MakD';

  @override
  String get mediaBarModeOff => 'Fra';

  @override
  String get mediaBarModeBookshelf => 'Bogreol';

  @override
  String get mediaBarModeGallery => 'Galleri';

  @override
  String get mediaBarModeBanner => 'Banner';

  @override
  String get mediaBarModeAya => 'Aya';

  @override
  String get enableMediaBar => 'Aktiver Media Bar';

  @override
  String get showFeaturedContentSlideshow =>
      'Vis slideshow med fremhævet indhold hjemme';

  @override
  String get contentType => 'Indholdstype';

  @override
  String get mediaBarSourceType => 'Kilde';

  @override
  String get mediaBarSourceRandom => 'Tilfældig';

  @override
  String get mediaBarSortOrder => 'Sorteringsrækkefølge';

  @override
  String get mediaBarSortOrderDescription =>
      'Rækkefølgen, som valgte slides i mediebjælken vises i';

  @override
  String get mediaBarSortDefault => 'Kildens standard';

  @override
  String get mediaBarSortRandom => 'Tilfældig';

  @override
  String get mediaBarSortDateAddedNewest => 'Tilføjelsesdato (nyeste først)';

  @override
  String get mediaBarSortDateAddedOldest => 'Tilføjelsesdato (ældste først)';

  @override
  String get mediaBarSortReleaseDateNewest => 'Udgivelsesdato (nyeste først)';

  @override
  String get mediaBarSortReleaseDateOldest => 'Udgivelsesdato (ældste først)';

  @override
  String get mediaBarNewReleaseBanner => 'Banner for nye udgivelser';

  @override
  String get mediaBarNewReleaseDaysDescription =>
      'Hvor længe et afsnit stadig tæller som nyt, efter det er sendt.';

  @override
  String get mediaBarNewSeries => 'Ny serie';

  @override
  String get mediaBarNewSeason => 'Ny sæson';

  @override
  String get mediaBarNewEpisode => 'Nyt afsnit';

  @override
  String get mediaBarNewEpisodes => 'Nye afsnit';

  @override
  String get mediaBarNewMovie => 'Ny film';

  @override
  String get mediaBarNewReleasesSection => 'Nye udgivelser';

  @override
  String get mediaBarSourceNewReleasesAll => 'Nye udgivelser';

  @override
  String get mediaBarNewReleaseBannerAllDescription =>
      'Markér nye serier, sæsoner, afsnit og film.';

  @override
  String get mediaBarNewReleaseKinds => 'Mærkater';

  @override
  String get mediaBarNewEpisodeDays => 'Tidsrum for nye afsnit';

  @override
  String get mediaBarNewMovieDays => 'Tidsrum for nye film';

  @override
  String get mediaBarNewMovieDaysDescription =>
      'Hvor længe en film regnes som ny efter udgivelsen. Biograffilm kommer ofte på serverne et stykke tid efter premieren, så vælg et længere tidsrum end for afsnit.';

  @override
  String get mediaBarNewMovieDetail => 'Vis tagline';

  @override
  String get mediaBarNewMovieDetailDescription =>
      'Vis filmens tagline under Ny film. Hvis filmen ikke har en, vises mærkatet alene.';

  @override
  String get mediaBarFollowedFirst => 'Fulgte serier først';

  @override
  String get mediaBarFollowedFirstDescription =>
      'Serier, du er begyndt på eller har markeret som favorit, kommer først.';

  @override
  String get moviesAndTvShows => 'Film og tv-serier';

  @override
  String get moviesOnly => 'Kun film';

  @override
  String get tvShowsOnly => 'Kun tv-udsendelser';

  @override
  String get itemCount => 'Vareantal';

  @override
  String get noneSelected => 'Ingen valgt';

  @override
  String get noneExcluded => 'Ingen udelukket';

  @override
  String get autoAdvance => 'Automatisk fremrykning';

  @override
  String get autoAdvanceSlides => 'Gå automatisk videre til næste dias';

  @override
  String get autoAdvanceInterval => 'Auto fremrykningsinterval';

  @override
  String get trailerPreview => 'Forhåndsvisning af trailer';

  @override
  String get autoPlayTrailers =>
      'Afspil trailere automatisk i mediebjælken efter 3 sekunder';

  @override
  String get trailerAudio => 'Trailerlyd';

  @override
  String get enableTrailerAudio => 'Aktivér lyd for trailere i mediebaren';

  @override
  String get trailerVolume => 'Lydstyrke for trailere';

  @override
  String get trailerVolumeDescription =>
      'Hvor højt trailere afspilles i mediebjælken';

  @override
  String get trailerCaptions => 'Undertekster til trailere';

  @override
  String get trailerCaptionsDescription =>
      'Vis undertekster på YouTube-trailere';

  @override
  String get episodePreview => 'Forhåndsvisning af episode';

  @override
  String get mediaPreview => 'Medie-forhåndsvisning';

  @override
  String get episodePreviewDescription =>
      'Spil en 30-sekunders indlejret forhåndsvisning på fokuserede, svævende eller langtrykte kort';

  @override
  String get mediaPreviewDescription =>
      'Spil en 30-sekunders indlejret forhåndsvisning på fokuserede, svævende eller langtrykte kort';

  @override
  String get previewAudio => 'Forhåndsvisning af lyd';

  @override
  String get enablePreviewAudio =>
      'Aktiver lyd for forhåndsvisning af trailer og episode';

  @override
  String get previewVolume => 'Lydstyrke for forhåndsvisning';

  @override
  String get previewVolumeDescription =>
      'Lydstyrken for forhåndsvisninger på kort';

  @override
  String get latestMedia => 'Seneste medier';

  @override
  String get recentlyReleased => 'For nylig udgivet';

  @override
  String get recentlyReleasedSeriesType => 'Sortering af nyligt udgivne serier';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Sorter rækkerne for nyligt udgivne serier efter serie, seneste sæson eller sendedato for seneste afsnit';

  @override
  String get myMedia => 'Mine medier';

  @override
  String get myMediaSmall => 'Mine medier (lille)';

  @override
  String get continueWatching => 'Fortsæt med at se';

  @override
  String get resumeAudio => 'Genoptag lyd';

  @override
  String get resumeBooks => 'CV-bøger';

  @override
  String get activeRecordings => 'Aktive optagelser';

  @override
  String get playlists => 'Afspilningslister';

  @override
  String get liveTV => 'Live tv';

  @override
  String get favoriteChannels => 'Favoritkanaler';

  @override
  String get resetToDefaults => 'Nulstil til standardindstillinger';

  @override
  String get homeRowPosterSize => 'Hjemmerække plakatstørrelse';

  @override
  String get configureImageTypeForEachRow =>
      'Konfigurer billedtype for hver aktiveret startrække';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'Flet Fortsæt med at se og Næste';

  @override
  String get combineBothRows =>
      'Kombiner begge rækker til en enkelt hjemmesektion';

  @override
  String get continueWatchingDefaultAction => 'Standardhandling';

  @override
  String get continueWatchingDefaultActionDescription =>
      'Hvad der sker, når du vælger et element i Fortsæt med at se eller Næste';

  @override
  String get goToDetailsScreen => 'Gå til detaljer';

  @override
  String get playImmediately => 'Afspil med det samme';

  @override
  String get nextUpMaxDays => 'Maks. dage i Næste';

  @override
  String get nextUpMaxDaysDescription =>
      'Hvor længe en serie vises under Næste, efter du sidst har set den';

  @override
  String daysValue(int days) {
    return '$days dage';
  }

  @override
  String get fullScreenRows => 'Udvidede rækker på startskærmen';

  @override
  String get fullScreenRowsDescription =>
      'Begræns startskærmen til én række pr. skærm';

  @override
  String get homeRowsPadding => 'Rækkeafstand';

  @override
  String get homeRowsPaddingDescription =>
      'Tilpas afstanden mellem rækkerne på Hjem';

  @override
  String get homeRowsPaddingClassic => 'Afstand for klassiske rækker';

  @override
  String get homeRowsPaddingModern => 'Afstand for moderne rækker';

  @override
  String get homeRowsGenresAndStudios => 'Genrer og studier';

  @override
  String get homeRowsExternalLists => 'Eksterne lister';

  @override
  String get homeRowsStreamingServices => 'Streamingtjenester';

  @override
  String get perRowSettings => 'Indstillinger pr. række';

  @override
  String get autoLogin => 'Automatisk login';

  @override
  String get lastUser => 'Sidste bruger';

  @override
  String get currentUser => 'Nuværende bruger';

  @override
  String get alwaysAuthenticate => 'Autentificer altid';

  @override
  String get requirePasswordWithToken => 'Kræv adgangskode selv med gemt token';

  @override
  String get confirmExit => 'Bekræft Afslut';

  @override
  String get showConfirmationBeforeExiting =>
      'Vis bekræftelse, før du forlader';

  @override
  String get blockContentWithRatings =>
      'Bloker indhold med følgende klassificeringer:';

  @override
  String get noContentRatingsFound =>
      'Ingen indholdsklassificeringer blev fundet på denne server endnu.';

  @override
  String get couldNotLoadServerRatings =>
      'Kunne ikke indlæse servervurderinger. Viser kun gemte bedømmelser.';

  @override
  String get couldNotRefreshRatings =>
      'Kunne ikke opdatere vurderinger fra serveren. Viser gemte bedømmelser.';

  @override
  String get enablePinCode => 'Aktiver PIN-kode';

  @override
  String get pinSynced => 'PIN synkroniseret';

  @override
  String get pinResetFailed =>
      'PIN-koden på serveren kunne ikke nulstilles. Hvis den stadig er angivet, skal du bede en serveradministrator om at fjerne den.';

  @override
  String get requirePinToAccess =>
      'Kræv en pinkode for at få adgang til din konto';

  @override
  String get changePin => 'Skift pinkode';

  @override
  String get setNewPinCode => 'Indstil en ny PIN-kode';

  @override
  String get removePin => 'Fjern PIN-koden';

  @override
  String get removePinProtection => 'Fjern PIN-kodebeskyttelsen';

  @override
  String get screensaver => 'Pauseskærm';

  @override
  String get inAppScreensaver => 'Pauseskærm i appen';

  @override
  String get enableBuiltInScreensaver => 'Aktiver den indbyggede pauseskærm';

  @override
  String get mode => 'Tilstand';

  @override
  String get libraryArt => 'Bibliotekskunst';

  @override
  String get logo => 'Logo';

  @override
  String get clock => 'Ur';

  @override
  String get timeout => 'Tidsgrænse';

  @override
  String minutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get dimmingLevel => 'Dæmpningsniveau';

  @override
  String get screensaverDuringAudio => 'Vis under musik og lydbøger';

  @override
  String get screensaverDuringAudioDescription =>
      'Lad pauseskærmen starte, mens der afspilles lyd, så coveret ikke står på skærmen i timevis.';

  @override
  String get sleepAfterIdle => 'Lad tv\'et gå i dvale efter';

  @override
  String get sleepAfterIdleDescriptionAndroid =>
      'Luk Moonfin efter så lang tid uden knaptryk, så dit tv\'s egen pauseskærm og dvaletimer kan overtage. Alt på pause stoppes først, så du kan fortsætte, hvor du slap.';

  @override
  String get sleepAfterIdleDescriptionAppleTv =>
      'Efter denne tid uden knaptryk overlades skærmen til dit Apple TV\'s egen pauseskærm og dvaleindstilling. Moonfin forbliver åben, så du fortsætter præcis, hvor du slap.';

  @override
  String get maxAgeRating => 'Max aldersvurdering';

  @override
  String get any => 'Enhver';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'Kræv aldersvurdering';

  @override
  String get onlyShowRatedContent => 'Vis kun bedømt indhold';

  @override
  String get displayClockDuringScreensaver => 'Vis ur under pauseskærm';

  @override
  String get clockModeStatic => 'Fast';

  @override
  String get clockModeBouncing => 'Hoppende';

  @override
  String get screensaverGeneralSettings => 'Generelle indstillinger';

  @override
  String get screensaverVisualComponents => 'Visuelle komponenter';

  @override
  String get screensaverLibraryContent => 'Biblioteksindhold';

  @override
  String get screensaverBackdrop => 'Baggrund';

  @override
  String get screensaverBackdropBlack => 'Sort';

  @override
  String get screensaverBackdropMoonfin => 'Moonfin';

  @override
  String get screensaverBackdropCalm => 'Rolig';

  @override
  String get screensaverBackdropNeonPulse => 'Neonpuls';

  @override
  String get screensaverBackdropAurora => 'Nordlys';

  @override
  String get screensaverAdditionalComponent => 'Ekstra komponent';

  @override
  String get screensaverComponentMoonfinLogo => 'Moonfin-logo';

  @override
  String get screensaverComponentRunner => 'Løber';

  @override
  String get screensaverComponentMovement => 'Komponentbevægelse';

  @override
  String get screensaverComponentPosition => 'Komponentplacering';

  @override
  String get screensaverComponentSize => 'Komponentstørrelse';

  @override
  String get screensaverSourceLibrariesDefault => 'Alle (standard)';

  @override
  String get rottenTomatoesCritics => 'Rådne tomater (kritikere)';

  @override
  String get rottenTomatoesAudience => 'Rotten Tomatoes (Publikum)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'Metakritisk';

  @override
  String get metacriticUser => 'Metacritic (bruger)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'Letterboxd';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'AniList';

  @override
  String get communityRating => 'Fællesskabsvurdering';

  @override
  String get ratings => 'Bedømmelser';

  @override
  String get additionalRatings => 'Yderligere vurderinger';

  @override
  String get mdblistWatchingNow => 'Ses på MDBList';

  @override
  String watchingNowWatchersCount(int count) {
    return '$count ser med';
  }

  @override
  String watchingNowLiveSummary(String users, String movies, String shows) {
    return '$users ser med nu · $movies film · $shows serier';
  }

  @override
  String watchingNowLiveSummaryToday(
    String users,
    String movies,
    String shows,
  ) {
    return '$users så med i dag · $movies film · $shows serier';
  }

  @override
  String get showMdbListAndTmdbRatings => 'Vis MDBList og TMDB ratings';

  @override
  String get ratingLabels => 'Bedømmelsesetiketter';

  @override
  String get showLabelsNextToIcons => 'Vis etiketter ud for vurderingsikoner';

  @override
  String get ratingBadges => 'Bedømmelsesmærker';

  @override
  String get showDecorativeBadges => 'Vis dekorative badges bag vurderinger';

  @override
  String get episodeRatings => 'Afsnitsbedømmelser';

  @override
  String get showRatingsOnEpisodes => 'Vis bedømmelser på individuelle afsnit';

  @override
  String get ratingSources => 'Bedømmelseskilder';

  @override
  String get ratingSourcesDescription =>
      'Aktiver og omarranger de vurderingskilder, der vises i hele appen';

  @override
  String get pluginDetected => 'Plugin fundet';

  @override
  String get pluginNotDetected => 'Plugin ikke fundet';

  @override
  String get pluginNotDetectedDescription =>
      'Server-plugin er ikke fundet i øjeblikket. Lokale indstillinger bruger stadig deres gemte værdier eller indbyggede standarder.';

  @override
  String get moonbaseAddress => 'Moonbase-adresse';

  @override
  String get pluginConnected => 'Forbundet';

  @override
  String pluginConnectedVersion(String version) {
    return 'Forbundet, version $version';
  }

  @override
  String get pluginSyncOn => 'Synkronisering til';

  @override
  String get pluginSyncOff => 'Synkronisering fra';

  @override
  String get syncProfileDescription =>
      'Denne enhed synkroniserer med den profil, du vælger, indtil du vælger en anden.';

  @override
  String get profileAppliesEverywhere => 'Gælder overalt';

  @override
  String get profileOverridesGlobal => 'Tilsidesætter Global';

  @override
  String get profileThisDevice => 'Denne enhed';

  @override
  String get profileLoad => 'Indlæs';

  @override
  String get profileLoadSubtitle => 'Fra server til denne enhed';

  @override
  String get profileSaveSubtitle => 'Denne enhed til server';

  @override
  String resetNamedProfile(String profile) {
    return 'Nulstil profilen $profile';
  }

  @override
  String get recentRequests => 'Seneste anmodninger';

  @override
  String get recentlyAdded => 'Nyligt tilføjet';

  @override
  String get trending => 'Populært lige nu';

  @override
  String get popularMovies => 'Populære film';

  @override
  String get movieGenres => 'Film genrer';

  @override
  String get upcomingMovies => 'Kommende film';

  @override
  String get studios => 'Studier';

  @override
  String get popularSeries => 'Populær serie';

  @override
  String get seriesGenres => 'Serie genrer';

  @override
  String get upcomingSeries => 'Kommende serie';

  @override
  String get networks => 'Netværk';

  @override
  String get tags => 'Tags';

  @override
  String get genresAndTags => 'Genrer og tags';

  @override
  String get seerrDiscoveryRows => 'Seerr-opdagelsesrækker';

  @override
  String get seerrDiscoverSliders => 'Udforsk-karruseller fra Seerr';

  @override
  String get yourWatchlist => 'Din se-liste';

  @override
  String get resetRowsToDefaults => 'Nulstil rækker til standardindstillinger';

  @override
  String get enableSeerr => 'Aktiver Seerr';

  @override
  String get showSeerrInNavigation =>
      'Vis Seerr i navigation (kræver serverplugin)';

  @override
  String get seerrUnavailable =>
      'Ikke tilgængelig, fordi serverplugin Seerr-understøttelse er deaktiveret.';

  @override
  String get nsfwFilter => 'NSFW filter';

  @override
  String get hideAdultContent => 'Skjul voksenindhold i resultater';

  @override
  String get showMissingCollectionItems =>
      'Vis manglende elementer i samlinger';

  @override
  String get showMissingCollectionItemsDesc =>
      'Medtag manglende elementer på samlingssider';

  @override
  String get showSeerrAvailabilityBadges =>
      'Vis tilgængelighedsbadges fra Seerr';

  @override
  String get showSeerrAvailabilityBadgesDescription =>
      'Vis Seerr-status på plakater og sæsoner i hele appen';

  @override
  String get seerrBadgeStyle => 'Badgestil';

  @override
  String get seerrBadgeStyleDescription =>
      'Badge viser Seerrs prik i et hjørne. Banner viser statussen øverst på plakaten.';

  @override
  String get seerrBadgeStyleBadge => 'Badge';

  @override
  String get seerrNotificationsSection => 'Notifikationer';

  @override
  String get seerrNotifyNewRequestsTitle => 'Notifikationer om nye anmodninger';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'Giv mig besked, når nogen sender en anmodning';

  @override
  String get seerrNotifyLibraryAddedTitle => 'Opdateringer om anmodninger';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'Godkendt, afvist og tilføjet til dit bibliotek';

  @override
  String get seerrNotifyIssuesTitle => 'Opdateringer om problemer';

  @override
  String get seerrNotifyIssuesSubtitle => 'Nye problemer, svar og løsninger';

  @override
  String get seerrNotifyNewMediaTitle => 'Nye medier tilføjet';

  @override
  String get seerrNotifyNewMediaSubtitle =>
      'Alt nyt, der tilføjes til serverbiblioteket';

  @override
  String get seerrTestNotification => 'Send testnotifikation';

  @override
  String get seerrTestNotificationDesc =>
      'Kontroller levering af push-notifikationer i appen og i baggrunden';

  @override
  String seerrTestNotificationSentBody(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString enheder',
      one: '1 enhed',
    );
    return 'Sendt til $_temp0.';
  }

  @override
  String get seerrTestNotificationPushDisabled =>
      'Notifikation i appen er sendt. Push-notifikationer på serveren er ikke aktiveret.';

  @override
  String get seerrTestNotificationFailed => 'Kunne ikke sende testnotifikation';

  @override
  String get seerrPushServerStatus => 'Server-push';

  @override
  String get seerrPushDeviceStatus => 'Enheds-push';

  @override
  String get seerrPushDeviceRegistered => 'Registreret';

  @override
  String get seerrPushDeviceNotRegistered => 'Ikke registreret';

  @override
  String get notificationsTitle => 'Notifikationer';

  @override
  String get notificationsSettingsSubtitle =>
      'Meddelelser fra din server, stilletid og historik';

  @override
  String get notificationsSeerrLink =>
      'Vælg, hvilke notifikationer om anmodninger, problemer og biblioteket du vil modtage';

  @override
  String get notificationsLibrarySection => 'Bibliotek';

  @override
  String get notificationsNewEpisodes => 'Nye afsnit';

  @override
  String get notificationsNewEpisodesDescription =>
      'Film sender altid notifikationer. Serier, du ser, er dem, du har markeret som favorit eller er begyndt på.';

  @override
  String get notificationsNewEpisodesAll => 'Alle serier';

  @override
  String get notificationsNewEpisodesWatching => 'Kun serier, jeg ser';

  @override
  String get notificationsRecordings => 'Optagelser';

  @override
  String get notificationsRecordingsSubtitle =>
      'Når en planlagt optagelse er færdig eller mislykkes';

  @override
  String get notificationsOtherSection => 'Andre';

  @override
  String get quietHours => 'Stilletid';

  @override
  String get quietHoursSubtitle =>
      'Sæt telefonnotifikationer på pause, og send én samlet oversigt, når stilletiden slutter';

  @override
  String get quietHoursStart => 'Starter';

  @override
  String get quietHoursEnd => 'Slutter';

  @override
  String get notificationHistory => 'Notifikationshistorik';

  @override
  String notificationHistoryUnread(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ulæste',
      one: '1 ulæst',
      zero: 'Ingen ulæste',
    );
    return '$_temp0';
  }

  @override
  String get notificationHistoryEmpty => 'Ingen notifikationer endnu';

  @override
  String testNotificationSent(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString enheder',
      one: '1 enhed',
    );
    return 'Sendt til $_temp0.';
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
          '$countString enheder er ikke længere registreret og blev fjernet.',
      one: '1 enhed er ikke længere registreret og blev fjernet.',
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
      other: '$countString enheder kunne ikke nås.',
      one: '1 enhed kunne ikke nås.',
    );
    return '$_temp0';
  }

  @override
  String get testNotificationNoDevices =>
      'Notifikation i appen er sendt. Ingen enheder er registreret til push-notifikationer.';

  @override
  String get notificationChannelGeneral => 'Generelt';

  @override
  String get notificationChannelRequests => 'Nye anmodninger';

  @override
  String get notificationChannelRequestUpdates => 'Opdateringer om anmodninger';

  @override
  String get notificationChannelIssues => 'Problemer';

  @override
  String get notificationChannelNewMedia => 'Nye medier';

  @override
  String get notificationChannelReminders => 'Påmindelser';

  @override
  String get notificationChannelMessages => 'Serverbeskeder';

  @override
  String get notificationChannelWatchParty => 'Fællesvisninger';

  @override
  String get notificationChannelRecordings => 'Optagelser';

  @override
  String loggedInAs(String username) {
    return 'Logget ind som: $username';
  }

  @override
  String get discoverRows => 'Seerr-opdagelsesside';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Aktiver de rækker, du vil se på Seerr-hovedsiden. Træk for at omarrangere. Den tilpassede rækkefølge synkroniseres med Moonbase.';

  @override
  String get discoverRowsDescription =>
      'Aktiver de rækker, du vil se på Seerr-hovedsiden. Træk for at omarrangere. Den tilpassede rækkefølge synkroniseres med Moonbase.';

  @override
  String get enabled => 'Aktiveret';

  @override
  String get hidden => 'Skjult';

  @override
  String get aboutTitle => 'Om';

  @override
  String versionValue(String version) {
    return 'Version $version';
  }

  @override
  String get openSourceLicenses => 'Open Source-licenser';

  @override
  String get sourceCode => 'Kildekode';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'Søg efter opdateringer nu';

  @override
  String get checksLatestDesktopRelease =>
      'Kontrollerer seneste desktop-udgivelse for denne platform';

  @override
  String get youAreUpToDate => 'Du er opdateret.';

  @override
  String get couldNotCheckForUpdates =>
      'Kunne ikke søge efter opdateringer lige nu.';

  @override
  String get noCompatibleUpdate =>
      'Der blev ikke fundet nogen kompatibel opdateringspakke til denne platform.';

  @override
  String get updateChecksNotSupported =>
      'Opdateringstjek understøttes ikke på denne platform.';

  @override
  String get updateNotificationsDisabled =>
      'Opdateringsmeddelelser er deaktiveret.';

  @override
  String get pleaseWaitBeforeChecking => 'Vent venligst, før du tjekker igen.';

  @override
  String get latestUpdateAlreadyShown =>
      'Seneste opdatering blev allerede vist.';

  @override
  String get updateAvailable => 'Opdatering tilgængelig.';

  @override
  String updateAvailableVersion(String version) {
    return 'Opdatering tilgængelig: v$version';
  }

  @override
  String get updateNotifications => 'Opdater meddelelser';

  @override
  String get showWhenUpdatesAvailable =>
      'Vis, når opdateringer er tilgængelige';

  @override
  String updateAvailableTitle(String version) {
    return 'v$version Tilgængelig';
  }

  @override
  String get readReleaseNotes => 'Læs Release Notes';

  @override
  String get downloadingUpdate => 'Downloader opdatering...';

  @override
  String get updateDownloadFailed =>
      'Download af opdatering mislykkedes. Prøv venligst igen.';

  @override
  String get openReleasesPage => 'Åbn udgivelsessiden';

  @override
  String get navigation => 'Navigation';

  @override
  String get watchedIndicatorsBackdrops => 'Overvågede indikatorer, baggrunde';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'Fokusfarve, overvågede indikatorer, baggrunde';

  @override
  String get navbarStyleToolbarAppearance =>
      'Navbar stil, værktøjslinje knapper, udseende';

  @override
  String get featuredContentAppearance => 'Udvalgt indhold, udseende';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'Grænse for billedcache';

  @override
  String get clearImageCache => 'Ryd billedcache';

  @override
  String get imageCacheCleared => 'Billedcachen er ryddet';

  @override
  String get clear => 'Ryd';

  @override
  String get browse => 'Gennemse';

  @override
  String get noResults => 'Ingen resultater';

  @override
  String get seerrAvailableStatus => 'Tilgængelig';

  @override
  String get seerrRequestedStatus => 'Anmodet';

  @override
  String get seerrDownloading => 'Henter';

  @override
  String seerrDownloadingSize(String done, String total) {
    return 'Downloader · $done / $total';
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
    return 'Downloader · $percent%';
  }

  @override
  String get seerrImportingStatus => 'Importerer';

  @override
  String get seerrWaitingForImport => 'Downloadet, afventer import';

  @override
  String get seerrDownloadStalled => 'Gået i stå';

  @override
  String get seerrDownloadFailed => 'Download mislykkedes';

  @override
  String get seerrImportBlocked => 'Import blokeret';

  @override
  String get seerrNotFoundYet => 'Ikke fundet endnu';

  @override
  String get seerrSearchingIndexers => 'Søger i indeksere';

  @override
  String seerrNotFoundYetSearched(String when) {
    return 'Ikke fundet endnu · søgte $when';
  }

  @override
  String get seerrNotAvailableYet => 'Ikke tilgængelig endnu';

  @override
  String seerrAvailableOn(String date) {
    return 'Tilgængelig $date';
  }

  @override
  String seerrNextEpisodeOn(String date) {
    return 'Næste afsnit $date';
  }

  @override
  String get seerrGetDifferentRelease => 'Hent en anden udgivelse';

  @override
  String seerrGetDifferentReleaseConfirm(String service, String release) {
    return '$service fjerner $release fra downloadklienten, blokerer den, så den ikke hentes igen, og søger efter en anden udgivelse.';
  }

  @override
  String seerrGetDifferentReleaseDone(String service) {
    return 'Fjernet. $service søger efter en anden udgivelse.';
  }

  @override
  String get seerrGetDifferentReleaseFailed => 'Kunne ikke fjerne downloadet';

  @override
  String itemsCount(int count) {
    return '$count Elementer';
  }

  @override
  String get seerrSettings => 'Seerr Indstillinger';

  @override
  String get requestMore => 'Anmod om mere';

  @override
  String get requestMore4k => 'Anmod om flere i 4K';

  @override
  String get request => 'Anmodning';

  @override
  String get request4k => 'Anmod om 4K';

  @override
  String get requested4k => 'Anmodet i 4K';

  @override
  String get cancelRequest => 'Annuller anmodning';

  @override
  String get cancelRequest4k => 'Annuller 4K-anmodning';

  @override
  String get playInMoonfin => 'Spil i Moonfin';

  @override
  String get requestedByLabel => 'Anmodet af';

  @override
  String requestedByName(String name) {
    return 'Anmodet af $name';
  }

  @override
  String get manageRequests => 'Administrer anmodninger';

  @override
  String get watchlist => 'Se-liste';

  @override
  String get onWatchlist => 'På se-listen';

  @override
  String get approve => 'Godkende';

  @override
  String get declineAction => 'Nedgang';

  @override
  String get similar => 'Lignende';

  @override
  String get recommendations => 'Anbefalinger';

  @override
  String cancelRequestForTitle(String title) {
    return 'Annuller anmodning om \"$title\"?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return 'Vil du annullere $count anmodninger om \"$title\"?';
  }

  @override
  String get keep => 'Holde';

  @override
  String get removeRequest => 'Fjern anmodning';

  @override
  String removeFailedRequestForTitle(String title) {
    return 'Din mislykkede anmodning om „$title“ bliver slettet. Du kan anmode om den igen senere.';
  }

  @override
  String get removeFailedRequestRefused =>
      'Anmodningen blev ikke fjernet. Den blev forsøgt igen, eller en del af den er modtaget.';

  @override
  String removeOthersFailedRequestForTitle(String title, String name) {
    return 'Den mislykkede anmodning om „$title“ fra $name bliver slettet. Brugeren kan anmode om den igen senere.';
  }

  @override
  String get removeFailedRequestError =>
      'Kunne ikke fjerne anmodningen. Prøv igen.';

  @override
  String get itemNotFoundInLibrary =>
      'Element blev ikke fundet i dit Moonfin-bibliotek';

  @override
  String get errorSearchingLibrary => 'Fejl ved søgning i bibliotek';

  @override
  String budgetAmount(String amount) {
    return 'Budget: $amount \$';
  }

  @override
  String revenueAmount(String amount) {
    return 'Omsætning: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return 'Anmod om $type';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Anmod om $type i 4K';
  }

  @override
  String get submitRequest => 'Indsend anmodning';

  @override
  String get allSeasons => 'Alle årstider';

  @override
  String get seerrSeriesContinuing =>
      'Serien fortsætter · Du kan anmode om fremtidige sæsoner';

  @override
  String get seerrSeriesMatchDescription =>
      'Vi kunne ikke matche denne serie automatisk. Vælg den rigtige herunder.';

  @override
  String get seerrSeriesNoMatch =>
      'Vi kunne ikke finde et match til denne serie, så du kan ikke anmode om den.';

  @override
  String get seerrSeriesMatchFailed =>
      'Sonarr kunne ikke finde et match til denne serie, eller tjenesten kunne ikke kontaktes. Prøv igen, eller tjek serien på Seerr.';

  @override
  String get advancedOptions => 'Avancerede indstillinger';

  @override
  String get noServiceServersConfigured => 'Ingen serviceservere konfigureret';

  @override
  String get server => 'Server';

  @override
  String get qualityProfile => 'Kvalitetsprofil';

  @override
  String get rootFolder => 'Rodmappe';

  @override
  String get showMore => 'Vis mere';

  @override
  String get appearances => 'Optrædener';

  @override
  String get crewSection => 'Mandskab';

  @override
  String get noRequests => 'Ingen anmodninger';

  @override
  String get pendingStatus => 'Indtil';

  @override
  String get declinedStatus => 'Afvist';

  @override
  String get partiallyAvailable => 'Delvis tilgængelig';

  @override
  String get downloadingStatus => 'Downloader';

  @override
  String get approvedStatus => 'Godkendt';

  @override
  String get notRequestedStatus => 'Ikke anmodet';

  @override
  String get blocklistedStatus => 'Bloklistet';

  @override
  String get deletedStatus => 'Slettet';

  @override
  String get failedStatus => 'Mislykkedes';

  @override
  String get processingStatus => 'Behandles';

  @override
  String modifiedByName(String name) {
    return 'Ændret af $name';
  }

  @override
  String get completedStatus => 'Fuldført';

  @override
  String get requestErrorDuplicate => 'Der er allerede anmodet om denne titel';

  @override
  String get requestErrorQuota => 'Grænsen for anmodninger er nået';

  @override
  String get requestErrorBlocklisted => 'Denne titel er blokeret';

  @override
  String get requestErrorNoSeasons => 'Der er ikke flere sæsoner at anmode om';

  @override
  String get requestErrorPermission =>
      'Du har ikke tilladelse til at foretage denne anmodning';

  @override
  String get seerrRequestsTitle => 'Anmodninger';

  @override
  String get seerrIssuesTitle => 'Problemer';

  @override
  String get sortNewest => 'Nyeste';

  @override
  String get sortLastModified => 'Senest ændret';

  @override
  String get noIssues => 'Ingen problemer';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return '$remaining af $limit filmanmodninger tilbage';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return '$remaining af $limit sæsonanmodninger tilbage';
  }

  @override
  String partOfCollectionName(String name) {
    return 'Del af $name';
  }

  @override
  String get viewCollection => 'Vis samling';

  @override
  String get requestCollection => 'Anmod om samling';

  @override
  String requestMoviesCount(int count) {
    return 'Anmod om $count film';
  }

  @override
  String requestingProgress(int current, int total) {
    return 'Anmoder om $current af $total...';
  }

  @override
  String requestedMoviesCount(int count) {
    return 'Der er anmodet om $count film';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return 'Der er anmodet om $ok af $total film';
  }

  @override
  String get reportIssue => 'Rapportér problem';

  @override
  String get issueTypeVideo => 'Video';

  @override
  String get issueTypeAudio => 'Lyd';

  @override
  String get issueTypeMetadata => 'Detaljer eller grafik';

  @override
  String get issueTypeVersion => 'Forkert version eller udgave';

  @override
  String get issueDetailsOptional => 'Detaljer (valgfrit)';

  @override
  String get issueDetailsRequiredHint =>
      'Beskriv problemet for at rapportere det under Andet.';

  @override
  String issueDetailsTooLong(int max) {
    return 'Brug højst $max tegn.';
  }

  @override
  String get issueReportPrivate =>
      'Kun du og administratorerne kan se din rapport.';

  @override
  String get issueReportSharedWithTracker =>
      'Kun du og administratorerne kan se din rapport i Silo. Den sendes også med dit navn til det system, administratorerne bruger til at håndtere problemer.';

  @override
  String get issueReported => 'Problem rapporteret';

  @override
  String get issueStatusDismissed => 'Afvist';

  @override
  String issueReportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rapporter',
      one: '1 rapport',
    );
    return '$_temp0';
  }

  @override
  String reportedByNameAndOthers(String name, int count) {
    return 'Rapporteret af $name og $count andre';
  }

  @override
  String get issueCommentSharedWithTracker =>
      'Kommentarer sendes også til det system, din servers administratorer bruger til at håndtere problemer.';

  @override
  String get withdrawIssueAction => 'Træk problem tilbage';

  @override
  String get withdrawIssueConfirm =>
      'Vil du trække dette problem tilbage? Din rapport og dine kommentarer bliver slettet.';

  @override
  String get deleteSiloIssueConfirm =>
      'Slet dette problem? Tilhørende rapporter og tidslinje bliver slettet. En eventuel kopi i problemsporingen bevares.';

  @override
  String get issueReportDisabled =>
      'Problemrapportering er slået fra på denne server.';

  @override
  String get issueReportUnavailable =>
      'Denne titel er ikke længere tilgængelig for dig.';

  @override
  String get issueReportQuota =>
      'Du har for mange åbne problemer. Du kan rapportere flere, når nogle af dem er løst.';

  @override
  String get issueReportLater =>
      'Du kan ikke rapportere flere problemer lige nu. Prøv igen senere.';

  @override
  String get issueReportFailed =>
      'Kunne ikke rapportere dette problem. Prøv igen.';

  @override
  String get issueActionFailed =>
      'Kunne ikke opdatere dette problem. Prøv igen.';

  @override
  String get whatsWrong => 'Hvad er der galt?';

  @override
  String get allEpisodes => 'Alle episoder';

  @override
  String get episode => 'Episode';

  @override
  String get openStatus => 'Åben';

  @override
  String get resolvedStatus => 'Løst';

  @override
  String get resolveAction => 'Markér som løst';

  @override
  String get reopenAction => 'Genåbn';

  @override
  String reportedByName(String name) {
    return 'Rapporteret af $name';
  }

  @override
  String commentsCount(int count) {
    return '$count kommentarer';
  }

  @override
  String get addComment => 'Tilføj en kommentar';

  @override
  String get deleteIssueConfirm => 'Slet dette problem?';

  @override
  String get submitReport => 'Send rapport';

  @override
  String get tmdbScore => 'TMDB-score';

  @override
  String get releaseDateLabel => 'Udgivelsesdato';

  @override
  String get firstAirDateLabel => 'Første luftdato';

  @override
  String get revenueLabel => 'Indtægter';

  @override
  String get runtimeLabel => 'Spilletid';

  @override
  String get budgetLabel => 'Budget';

  @override
  String get originalLanguageLabel => 'Originalsprog';

  @override
  String get seasonsLabel => 'Sæsoner';

  @override
  String get episodesLabel => 'Episoder';

  @override
  String get access => 'Adgang';

  @override
  String get add => 'Tilføj';

  @override
  String get address => 'Adresse';

  @override
  String get analytics => 'Analyse';

  @override
  String get catalog => 'Katalog';

  @override
  String get content => 'Tilfreds';

  @override
  String get copy => 'Kopi';

  @override
  String get create => 'Skabe';

  @override
  String get disable => 'Deaktiver';

  @override
  String get done => 'Færdig';

  @override
  String get edit => 'Rediger';

  @override
  String get encoding => 'Kodning';

  @override
  String get error => 'Fejl';

  @override
  String get forward => 'Frem';

  @override
  String get general => 'Generelt';

  @override
  String get go => 'Gå';

  @override
  String get install => 'Installere';

  @override
  String get installed => 'Installeret';

  @override
  String get interval => 'Interval';

  @override
  String get name => 'Navn';

  @override
  String get networking => 'Netværk';

  @override
  String get next => 'Næste';

  @override
  String get path => 'Sti';

  @override
  String get paused => 'Pause';

  @override
  String get permissions => 'Tilladelser';

  @override
  String get processing => 'Forarbejdning';

  @override
  String get profile => 'Profil';

  @override
  String get provider => 'Udbyder';

  @override
  String get refresh => 'Opfriske';

  @override
  String get remote => 'Fjernbetjening';

  @override
  String get rename => 'Omdøb';

  @override
  String get revoke => 'Tilbagekald';

  @override
  String get role => 'Rolle';

  @override
  String get root => 'Rod';

  @override
  String get run => 'Løbe';

  @override
  String get search => 'Søg';

  @override
  String get select => 'Vælge';

  @override
  String get send => 'Sende';

  @override
  String get sessions => 'Sessioner';

  @override
  String get set => 'Sæt';

  @override
  String get status => 'Status';

  @override
  String get stop => 'Stop';

  @override
  String get streaming => 'Streaming';

  @override
  String get time => 'Tid';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'Afinstaller';

  @override
  String get up => 'Op';

  @override
  String get update => 'Opdatering';

  @override
  String get upload => 'Upload';

  @override
  String get unmute => 'Slå lyden til';

  @override
  String get mute => 'Slå lyd fra';

  @override
  String get branding => 'Branding';

  @override
  String get adminDrawerDashboard => 'Kontrolpanel';

  @override
  String get adminDrawerAnalytics => 'Analyse';

  @override
  String get adminDrawerSettings => 'Indstillinger';

  @override
  String get adminDrawerBranding => 'Branding';

  @override
  String get adminDrawerUsers => 'Brugere';

  @override
  String get adminDrawerLibraries => 'Biblioteker';

  @override
  String get adminDrawerDisplay => 'Visning';

  @override
  String get adminDrawerMetadata => 'Metadata';

  @override
  String get adminDrawerNfo => 'NFO-indstillinger';

  @override
  String get adminDrawerTranscoding => 'Omkodning';

  @override
  String get adminDrawerResume => 'Genoptag';

  @override
  String get adminDrawerStreaming => 'Streaming';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'Enheder';

  @override
  String get adminDrawerActivity => 'Aktivitet';

  @override
  String get adminDrawerNetworking => 'Netværk';

  @override
  String get adminDrawerApiKeys => 'API nøgler';

  @override
  String get adminDrawerBackups => 'Sikkerhedskopier';

  @override
  String get adminDrawerLogs => 'Logfiler';

  @override
  String get adminDrawerScheduledTasks => 'Planlagte opgaver';

  @override
  String get adminDrawerPlugins => 'Plugins';

  @override
  String get adminDrawerRepositories => 'Depoter';

  @override
  String get adminDrawerLiveTv => 'Live tv';

  @override
  String get adminExitTooltip => 'Afslut Admin';

  @override
  String get adminPremiereNoteLiveTv =>
      'Live-tv kræver Emby Premiere. Uden Emby Premiere importerer serveren hverken kanaler eller optager noget.';

  @override
  String get adminPremiereNoteBackups =>
      'Backup & Restore kræver Emby Premiere, når prøveperioden udløber.';

  @override
  String get adminGeneralRunAtStartup => 'Kør serveren ved opstart';

  @override
  String get adminGeneralLaunchWebApp =>
      'Åbn webappen i en browser, når serveren starter';

  @override
  String get adminGeneralBannerText => 'Bannertekst på startskærmen';

  @override
  String get adminGeneralBannerTextHelp =>
      'Vises for alle brugere på deres startskærm';

  @override
  String get adminGeneralSectionMaintenance => 'Vedligeholdelsestilstand';

  @override
  String get adminGeneralMaintenanceMode =>
      'Sæt serveren i vedligeholdelsestilstand';

  @override
  String get adminGeneralMaintenanceModeHelp =>
      'Brugerne ser kun vedligeholdelsesbeskeden.';

  @override
  String get adminGeneralMaintenanceMessage => 'Vedligeholdelsesbesked';

  @override
  String get adminGeneralMaintenanceMessageHelp =>
      'Lad feltet stå tomt for at vise en generel besked på hver brugers sprog.';

  @override
  String get adminGeneralSectionUpdates => 'Automatiske opdateringer';

  @override
  String get adminGeneralAutoUpdate => 'Opdater serveren automatisk';

  @override
  String get adminGeneralAutoRestart =>
      'Genstart automatisk for at installere opdateringer';

  @override
  String get adminGeneralAutoRestartHelp =>
      'Serveren genstarter kun, når ingen brugere er aktive.';

  @override
  String adminTaskTriggerSystemEvent(String event) {
    return 'Efter en systemhændelse ($event)';
  }

  @override
  String get adminPluginNeedsPremiere =>
      'Kræver Emby Premiere efter en 14 dages gratis prøveperiode';

  @override
  String get adminEmbyBackupsHelp =>
      'Emby sikkerhedskopierer via sit Backup & Restore-plugin.';

  @override
  String get adminEmbyBackupsNoPlugin =>
      'Pluginnet Backup & Restore er ikke installeret. Installer det fra pluginkataloget for at sikkerhedskopiere denne server.';

  @override
  String get adminEmbyBackupNow => 'Sikkerhedskopier nu';

  @override
  String get adminEmbyFullBackup => 'Fuld sikkerhedskopi';

  @override
  String get adminEmbyLightBackups => 'Databasesikkerhedskopier';

  @override
  String adminEmbyBackupServerVersion(String version) {
    return 'Emby $version';
  }

  @override
  String adminEmbyRestoreConfirm(String name) {
    return 'Gendan $name? Det erstatter denne servers biblioteker, indstillinger, brugere og adgangskoder, og serveren lukker ned, når den er færdig. Du skal muligvis selv starte den igen.';
  }

  @override
  String get adminEmbyRestoreServerId => 'Gendan server-id';

  @override
  String get adminEmbyRestoreServerIdHelp =>
      'Slå dette fra, når du gendanner den samme sikkerhedskopi på mere end én server.';

  @override
  String get adminEmbyRestoreShuttingDown =>
      'Gendannelsen er færdig, og serveren lukker ned. Start den igen, hvis den ikke genstarter af sig selv.';

  @override
  String get adminHiddenRemotely => 'Skjul på loginskærme ved fjernforbindelse';

  @override
  String get adminHiddenFromUnusedDevices =>
      'Skjul på loginskærme på enheder, hvor brugeren aldrig har logget ind';

  @override
  String get adminSimultaneousStreamLimitHelp =>
      'Begrænser, hvor mange videoer denne bruger kan afspille på samme tid.';

  @override
  String get adminUnlimited => 'Ubegrænset';

  @override
  String get adminAutoRemoteQuality => 'Automatisk fjernkvalitet (Mbps)';

  @override
  String get adminAutoRemoteQualityHelp =>
      'Bruges ved fjernforbindelse, når afspilleren er indstillet til automatisk kvalitet. Lad feltet stå tomt for at registrere det automatisk.';

  @override
  String get adminAllowCameraUpload => 'Tillad upload fra kamera';

  @override
  String get adminAllowSubtitleDownloading => 'Tillad download af undertekster';

  @override
  String get adminAllowMediaConversion => 'Tillad mediekonvertering';

  @override
  String get adminAllowSyncTranscoding =>
      'Tillad downloads, der kræver transkodning';

  @override
  String get adminAllowSharingPersonalItems =>
      'Tillad deling af afspilningslister med andre brugere';

  @override
  String get adminAllowPreferenceAccess =>
      'Tillad ændring af egen adgangskode og profilbillede';

  @override
  String get adminTagMode => 'Tag-tilstand';

  @override
  String get adminEmbyConnect => 'Emby Connect';

  @override
  String get adminEmbyConnectUser => 'Brugernavn eller e-mail til Emby Connect';

  @override
  String get adminEmbyConnectHelp =>
      'Gør det muligt for denne bruger at logge ind fra enhver Emby-app uden at kende serveradressen.';

  @override
  String get adminEmbyConnectLink => 'Tilknyt';

  @override
  String get adminEmbyConnectUnlink => 'Fjern tilknytning';

  @override
  String get adminEmbyConnectLinked => 'Tilknyttet Emby Connect';

  @override
  String get adminEmbyConnectPending =>
      'Invitation sendt. Tilknytningen oprettes, når den accepteres.';

  @override
  String get adminEmbyConnectUnlinked => 'Tilknytning til Emby Connect fjernet';

  @override
  String get adminEmbyConnectNotFound =>
      'Der findes ingen Emby Connect-konto med det brugernavn eller den e-mail.';

  @override
  String get adminLibImportPlaylists => 'Importer filer med afspilningslister';

  @override
  String get adminLibExcludeFromSearch => 'Udelad fra global søgning';

  @override
  String get adminLibForcedSubtitlesOnly => 'Download kun tvungne undertekster';

  @override
  String get adminLibImportCollections =>
      'Importer samlinger fra metadata-downloadere';

  @override
  String get adminLibThumbnailInterval =>
      'Interval for miniaturebilleder til forhåndsvisning';

  @override
  String adminLibThumbnailEverySeconds(int count) {
    return 'Hvert $count. sekund';
  }

  @override
  String get adminLibThumbnailAtChapters => 'Ved kapitelmarkører';

  @override
  String get adminLibSaveThumbnailsWithMedia =>
      'Gem miniaturebilleder til forhåndsvisning i mediemapper';

  @override
  String get adminLibrarySectionMarkers => 'Intromarkører';

  @override
  String get adminLibIntroDetection => 'Registrer introer';

  @override
  String get adminLibIntroDetectionDuringScan =>
      'Registrer introer under biblioteksscanningen';

  @override
  String get adminProviderEmbyGuide => 'Emby-guidedata';

  @override
  String get adminLiveTvEmbyGuideSelectLineup =>
      'Vælg en kanalliste. Hvis der ikke vises nogen, skal du tjekke postnummeret. Kanallister kræver Emby Premiere.';

  @override
  String get adminLiveTvWakeServer => 'Væk serveren til optagelser';

  @override
  String get adminDrawerLiveTvChannels => 'Live-tv-kanaler';

  @override
  String get adminPageDescLiveTvChannels =>
      'Slå kanaler til og fra, og vælg deres rækkefølge';

  @override
  String get adminLiveTvChannelsEmpty =>
      'Ingen kanaler endnu. De vises her, når en tuner er sat op, og serveren har importeret dens kanaler.';

  @override
  String get adminTranscodingHwaAdvanced => 'Fremskreden';

  @override
  String get adminTranscodingHwaHelp =>
      'Med Avanceret kan du vælge hardware-codecs og deres rækkefølge.';

  @override
  String get adminTranscodingHwDecoders => 'Foretrukne hardware-dekodere';

  @override
  String get adminTranscodingHwEncoders => 'Foretrukne hardware-encodere';

  @override
  String get adminTranscodingTempPathHelp =>
      'Her gemmer transkoderen sine arbejdsfiler. Lad feltet stå tomt for at bruge serverens datamappe.';

  @override
  String get adminTranscodingThrottleHelp =>
      'Sænker hastigheden på transkodningen, når der er bufret nok, for at mindske CPU-forbruget.';

  @override
  String get adminTranscodingDownmixHelp =>
      'Hæver lydstyrken, når lyden nedmikses. 1 bevarer den oprindelige lydstyrke.';

  @override
  String get adminTranscodingFontExtraction =>
      'Tillad løbende udtrækning af skrifttyper';

  @override
  String get adminTranscodingMaxResolution =>
      'Maks. opløsning ved transkodning';

  @override
  String get adminTranscodingMaxResolutionHelp =>
      'En grænse for al transkodning, uanset hvilken kvalitet appen beder om.';

  @override
  String get adminTranscodingToneMapSoftware =>
      'Tone mapping ved software-transkodning';

  @override
  String get adminTranscodingToneMapHardware =>
      'Tone mapping ved hardware-transkodning';

  @override
  String get adminTranscodingToneMapHelp =>
      'Forhindrer, at HDR-video ser mørk og udvasket ud, når den transkodes.';

  @override
  String get adminNetworkingLocalAddress => 'Lokal IP-adresse';

  @override
  String get adminNetworkingLocalAddressHelp =>
      'Den lokale adresse, som serveren oplyser til apps. Lad feltet stå tomt for at registrere den automatisk.';

  @override
  String get adminNetworkingBehindProxy =>
      'HTTPS håndteres af en reverse proxy';

  @override
  String get adminNetworkingExternalDomain => 'Eksternt domæne';

  @override
  String get adminNetworkingExternalDomainHelp =>
      'Et domæne eller dynamisk DNS-navn til fjernforbindelser uden protokol eller port. Et brugerdefineret certifikat kræver det.';

  @override
  String get adminNetworkingUpnp => 'Aktiver automatisk portmapping';

  @override
  String get adminNetworkingUpnpHelp =>
      'Forsøger at mappe den offentlige port til den lokale port via UPnP. Nogle routere understøtter det ikke.';

  @override
  String get adminNetworkingProxyHeaders =>
      'Læs proxy-headere for at finde klientadresser';

  @override
  String get adminNetworkingProxyHeadersHelp =>
      'Bruger headere som X-Forwarded-For til at finde hver klients adresse. Slå kun dette til bag en reverse proxy.';

  @override
  String get adminNetworkingProxyHeadersRemote =>
      'Kun når de indeholder fjernadresser';

  @override
  String get adminNetworkingIpv4Only => 'Brug IPv4 til udgående anmodninger';

  @override
  String get adminNetworkingIpv4OnlyHelp =>
      'Bruges, hvis metadataudbydere og andre tjenester ikke kan nås via IPv6.';

  @override
  String get adminOnePerLine => 'Én pr. linje';

  @override
  String get adminStreamingStreamLimit => 'Maks. samtidige videostreams';

  @override
  String get adminStreamingStreamLimitHelp =>
      'Hvor mange videoer der kan afspilles samtidig på tværs af serveren. 0 betyder ingen grænse.';

  @override
  String get adminSyncJobsConversions => 'Konverteringsjob';

  @override
  String get adminSyncJobsDownloads => 'Downloadjob';

  @override
  String get adminSyncJobsEmpty => 'Ingen job';

  @override
  String get adminSyncJobCancel => 'Annuller job';

  @override
  String adminSyncJobCancelConfirm(String name) {
    return 'Vil du annullere $name og fjerne det fra listen?';
  }

  @override
  String get adminSyncJobConverting => 'Konverterer';

  @override
  String get adminSyncJobReady => 'Klar til overførsel';

  @override
  String get adminSyncJobTransferring => 'Overfører';

  @override
  String get adminSyncJobCompletedWithError => 'Fuldført med fejl';

  @override
  String adminSyncJobItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementer',
      one: '1 element',
    );
    return '$_temp0';
  }

  @override
  String get adminDrawerDatabase => 'Database';

  @override
  String get adminPageDescDatabase => 'Cachestørrelse og vedligeholdelse';

  @override
  String get adminDatabaseWarning =>
      'Dette er avancerede indstillinger. Lad dem stå på standardværdierne, medmindre du har en grund til at ændre dem.';

  @override
  String get adminDatabaseCacheSize => 'Cachestørrelse for database (MB)';

  @override
  String get adminDatabaseCacheSizeHelp =>
      'Hvor meget af hver databasefil serveren gemmer i hukommelsen. Mere kan gøre serveren hurtigere. Træder i kraft efter genstart.';

  @override
  String get adminDatabaseOptimize =>
      'Optimer databasen, når serveren lukker ned';

  @override
  String get adminDatabaseOptimizeHelp =>
      'Som regel gør det intet, men indimellem køres en analyse, som hjælper serverens forespørgsler. Nedlukninger kan tage længere tid.';

  @override
  String get adminDatabaseAnalysisLimit => 'Rækkegrænse for analyse';

  @override
  String get adminDatabaseAnalysisLimitHelp =>
      'Cirka hvor mange rækker i hvert indeks optimeringen læser. Flere rækker fungerer bedre, men kan gøre nedlukninger langsommere.';

  @override
  String get adminDatabaseVacuum => 'Kør vacuum på databasen ved næste opstart';

  @override
  String get adminDatabaseVacuumHelp =>
      'Genopbygger databasefilen, så den fylder mindst muligt, hvilket kan forbedre ydeevnen. Serveren kan ikke bruges, mens det kører, og viser ikke noget fremskridt, så tving den ikke til at lukke. Indstillingen slår sig selv fra igen efter den opstart.';

  @override
  String get adminDrawerCinemaIntros => 'Biografintroer';

  @override
  String get adminPageDescCinemaIntros => 'Trailere og introer før afspilning';

  @override
  String get adminCinemaIntrosPlayBefore => 'Afspil introer før';

  @override
  String get adminCinemaIntrosUpcoming =>
      'Medtag trailere fra nye og kommende film';

  @override
  String get adminCinemaIntrosOlder => 'Medtag trailere fra ældre film';

  @override
  String get adminCinemaIntrosLibrary =>
      'Medtag trailere fra film i mine biblioteker';

  @override
  String get adminCinemaIntrosLibraryHelp =>
      'Kræver, at lokale trailere er sat op.';

  @override
  String get adminCinemaIntrosCount => 'Antal trailere, der skal afspilles';

  @override
  String get adminCinemaIntrosParental => 'Smart forældrekontrol';

  @override
  String get adminCinemaIntrosParentalHelp =>
      'Vælger kun trailere med samme eller lavere aldersgrænse end det, der ses.';

  @override
  String get adminCinemaIntrosUnwatchedOnly =>
      'Afspil kun introer før uset indhold';

  @override
  String get adminCinemaIntrosSimilarOnly =>
      'Afspil kun trailere, der minder om det, der ses';

  @override
  String get adminCinemaIntrosSimilarOnlyHelp =>
      'Baseret på fælles genrer, tags, studier osv.';

  @override
  String get adminCinemaIntrosCustom => 'Brugerdefinerede introer';

  @override
  String get adminCinemaIntrosCustomPath =>
      'Mappe til brugerdefinerede introer';

  @override
  String get adminCinemaIntrosCustomPathHelp =>
      'En mappe med videoer. Én vælges tilfældigt og afspilles efter trailerne.';

  @override
  String get adminCinemaIntrosCodecPath => 'Mappe til codec-introer';

  @override
  String get adminCinemaIntrosCodecPathHelp =>
      'En mappe med videoer. Én, hvis filnavn matcher video-codec, lyd-codec, lydprofil eller et tag, afspilles før hovedfilmen.';

  @override
  String get adminDrawerDlna => 'DLNA';

  @override
  String get adminPageDescDlna => 'Play To og DLNA-serveren';

  @override
  String get adminDlnaPlayTo => 'Aktiver DLNA Play To';

  @override
  String get adminDlnaPlayToHelp =>
      'Emby kan finde enheder på dit netværk og fjernstyre dem.';

  @override
  String get adminDlnaServer => 'Aktiver DLNA-serveren';

  @override
  String get adminDlnaServerHelp =>
      'Gør det muligt for serveren at streame medier til DLNA-enheder.';

  @override
  String get adminDlnaDefaultUser => 'Standardbruger';

  @override
  String get adminDlnaDefaultUserHelp =>
      'Hvilken brugers biblioteker tilsluttede enheder kan se. En enhedsprofil kan tilsidesætte dette.';

  @override
  String get adminDlnaDebugLog => 'Aktiver DLNA-debuglogning';

  @override
  String get adminDlnaDebugLogHelp =>
      'Opretter store logfiler. Slå det kun til under fejlfinding.';

  @override
  String get adminDrawerCameraUpload => 'Kameraupload';

  @override
  String get adminPageDescCameraUpload => 'Her gemmes billeder fra telefoner';

  @override
  String get adminCameraUploadPath => 'Mappe til kameraupload';

  @override
  String get adminCameraUploadPathHelp =>
      'Lad feltet stå tomt for at bruge standardmappen. En brugerdefineret mappe skal også tilføjes som et bibliotek.';

  @override
  String get adminCameraUploadSubfolders =>
      'Opret en undermappe til hver enhed';

  @override
  String get adminDrawerConversions => 'Konverteringer';

  @override
  String get adminPageDescConversions => 'Konverterede medier og downloads';

  @override
  String get adminConversionsTempPath => 'Mappe til midlertidige filer';

  @override
  String get adminConversionsTempPathHelp =>
      'Her gemmes medier, mens de konverteres.';

  @override
  String get adminConversionsFullSpeed => 'Konverter med fuld hastighed';

  @override
  String get adminConversionsFullSpeedHelp =>
      'Konverteringer kører som standard langsomt for at holde belastningen nede.';

  @override
  String get adminDrawerPremiere => 'Emby Premiere';

  @override
  String get adminPageDescPremiere => 'Licensstatus og nøgle';

  @override
  String get adminPremiereActive => 'Premiere er aktiv på denne server.';

  @override
  String get adminPremiereInactive => 'Denne server har ingen Premiere-nøgle.';

  @override
  String get adminPremiereKeyInvalid =>
      'Der er angivet en nøgle, men den er ikke aktiv. Den er muligvis tastet forkert eller udløbet.';

  @override
  String get adminPremiereCurrentKey => 'Nuværende nøgle';

  @override
  String get adminPremiereNewKey => 'Ny nøgle';

  @override
  String get adminPremiereNewKeyHint =>
      'Indsæt nøglen fra din e-mail fra Emby Premiere.';

  @override
  String get adminPremiereSaveKey => 'Gem nøgle';

  @override
  String get adminPremiereRemoveKey => 'Fjern nøgle';

  @override
  String get adminPremiereKeyRejected =>
      'Emby gemte nøglen, men accepterede den ikke.';

  @override
  String get adminPremiereLoadFailed => 'Kunne ikke indlæse Premiere-status';

  @override
  String get embyPremiereRequiredTitle => 'Emby Premiere påkrævet';

  @override
  String get embyPremiereRequiredBody =>
      'Dette kræver et aktivt Emby Premiere-abonnement på serveren.';

  @override
  String get embyPremiereRequiredSaveBody =>
      'Dette kræver et aktivt Emby Premiere-abonnement. Emby beholder indstillingen, men bruger den ikke, før Premiere er aktiv.';

  @override
  String get embyPremiereLearnMore => 'Læs mere';

  @override
  String get embyPremiereSaveAnyway => 'Gem alligevel';

  @override
  String get embyPremiereEnterKey => 'Indtast nøgle';

  @override
  String get adminPremiereNote =>
      'Kræver Emby Premiere. Serveren beholder denne indstilling, men bruger den ikke, før Premiere er aktiv.';

  @override
  String adminExternalIdLabel(String name) {
    return '$name-id';
  }

  @override
  String get adminExternalIdTypePerson => 'Person';

  @override
  String get adminExternalIdTypeArtist => 'Kunstner';

  @override
  String get adminExternalIdTypeAlbumArtist => 'Albumkunstner';

  @override
  String get adminExternalIdTypeOtherArtist => 'Anden kunstner';

  @override
  String get adminExternalIdTypeReleaseGroup => 'Udgivelsesgruppe';

  @override
  String get adminExternalIdTypeBook => 'Bog';

  @override
  String get adminPlaybackHwAccelWarning =>
      'Hardwareacceleration kan være ustabil på nogle systemer. Hold operativsystemet og videodriverne opdateret, og sæt dette tilbage til Ingen, hvis videoen holder op med at afspille.';

  @override
  String get adminLibMetadataChangeHelp =>
      'Ændringer i metadataindstillinger gælder for nyt indhold. For at opdatere eksisterende indhold skal du opdatere det fra dets detaljeside eller opdatere biblioteket.';

  @override
  String get adminLibFetcherSettings => 'Henterindstillinger';

  @override
  String adminLibImageOptionsTitle(String type) {
    return 'Billedindstillinger for $type';
  }

  @override
  String get adminLibFetchImages => 'Hent billeder';

  @override
  String get adminLibMaxBackdrops =>
      'Maksimalt antal baggrundsbilleder pr. element';

  @override
  String get adminLibMinBackdropWidth =>
      'Mindste bredde for download af baggrundsbilleder';

  @override
  String get adminImageTypeArt => 'Clearart';

  @override
  String get adminImageTypeBox => 'Boks';

  @override
  String get adminImageTypeBoxRear => 'Boks (bagside)';

  @override
  String get adminImageTypeDisc => 'Disk';

  @override
  String get adminImageTypeMenu => 'Menu';

  @override
  String get adminActivityMediaDetails => 'Mediedetaljer';

  @override
  String get adminNetworkingOtherPublishedUriHint =>
      'f.eks. 192.168.1.0/24=http://192.168.1.5:8096';

  @override
  String get adminMetadataFieldOriginalLanguage => 'Originalsprog';

  @override
  String get adminMetadataFieldDateAdded => 'Dato tilføjet';

  @override
  String get adminMetadataFieldArtists => 'Kunstnere';

  @override
  String get adminMetadataFieldAlbumArtists => 'Albumkunstnere';

  @override
  String get adminMetadataFieldAlbum => 'Album';

  @override
  String get adminMetadataFieldSeriesName => 'Serienavn';

  @override
  String get adminMetadataFieldEpisodeNumber => 'Afsnitsnummer';

  @override
  String get adminMetadataFieldSeasonNumber => 'Sæsonnummer';

  @override
  String get adminMetadataFieldTrackNumber => 'Spornummer';

  @override
  String get adminMetadataFieldDiscNumber => 'Disknummer';

  @override
  String get adminMetadataFieldAirTime => 'Sendetidspunkt';

  @override
  String get adminMetadataFieldRuntime => 'Spilletid i minutter';

  @override
  String get adminMetadataFieldPlaceOfBirth => 'Fødested';

  @override
  String get adminMetadataFieldBirthDate => 'Fødselsdato';

  @override
  String get adminMetadataFieldBirthYear => 'Fødselsår';

  @override
  String get adminMetadataFieldDeathDate => 'Dødsdato';

  @override
  String get adminMetadataFieldAspectRatio => 'Oprindeligt billedformat';

  @override
  String get adminMetadataFieldAirsBeforeSeason => 'Sendes før sæson';

  @override
  String get adminMetadataFieldAirsAfterSeason => 'Sendes efter sæson';

  @override
  String get adminMetadataFieldAirsBeforeEpisode => 'Sendes før afsnit';

  @override
  String get adminMetadataNamesHelp => 'Adskil flere navne med semikolon.';

  @override
  String get adminMetadataSectionRatings => 'Bedømmelser';

  @override
  String get adminMetadataItemLocked =>
      'Metadata for dette element er låst. Lås det op, før du identificerer det.';

  @override
  String get adminMetadataNameOrIdRequired =>
      'Indtast et navn eller et eksternt id.';

  @override
  String get adminLibMetadataReaders => 'Metadatalæsere';

  @override
  String adminLibSimilarProvidersFor(String type) {
    return 'Udbydere af lignende elementer: $type';
  }

  @override
  String get adminLibMediaSegmentProviders => 'Udbydere af mediesegmenter';

  @override
  String get adminLibEnableLibrary => 'Aktiver biblioteket';

  @override
  String get adminLibEnableLibraryHelp =>
      'Deaktivering af biblioteket skjuler det i alle brugervisninger.';

  @override
  String get adminLibSaveLyricsWithMedia => 'Gem sangtekster i mediemapper';

  @override
  String get adminLibUseCustomTagDelimiters =>
      'Brug brugerdefineret tag-afgrænser';

  @override
  String get adminLibCustomTagDelimiters => 'Brugerdefineret tag-afgrænser';

  @override
  String get adminLibCustomTagDelimitersHelp =>
      'Tegn, der skal behandles som afgrænsere til at adskille tags.';

  @override
  String get adminLibDelimiterWhitelist => 'Hvidliste for afgrænsere';

  @override
  String get adminLibDelimiterWhitelistHelp =>
      'Elementer, der skal udelades fra tag-opdeling, ét pr. linje.';

  @override
  String get adminLibDownloadLanguages => 'Sprog til download';

  @override
  String get adminLibraryFolderRequired =>
      'Tilføj mindst én mappe til dette bibliotek.';

  @override
  String get adminRenameLibraryWarning =>
      'Hvis du omdøber et bibliotek, går alle dets metadata tabt. Fortsæt med forsigtighed.';

  @override
  String adminDeleteLibraryConfirm(String name) {
    return 'Vil du fjerne biblioteket »$name«? Filer på disken slettes ikke.';
  }

  @override
  String get adminDeleteLibraryLocations =>
      'Disse medieplaceringer fjernes fra biblioteket:';

  @override
  String get adminRefreshMode => 'Opdateringstilstand';

  @override
  String get adminRefreshModeScan => 'Scan efter nye og opdaterede filer';

  @override
  String get adminRefreshModeMissing => 'Søg efter manglende metadata';

  @override
  String get adminReplaceTrickplayImages =>
      'Erstat eksisterende trickplay-billeder';

  @override
  String get adminRefreshDialogHelp =>
      'Metadata opdateres ud fra de indstillinger og internettjenester, der er aktiveret i kontrolpanelet.';

  @override
  String adminActivityCount(String shown, String total) {
    return '$shown af $total';
  }

  @override
  String get adminLiveTvTabSources => 'Tunere og tv-guide';

  @override
  String get adminLiveTvTabRecordings => 'Optagelser';

  @override
  String get adminLiveTvAddTuner => 'Tilføj tunerenhed';

  @override
  String get adminLiveTvEditTuner => 'Rediger tunerenhed';

  @override
  String get adminLiveTvTunerType => 'Tunertype';

  @override
  String get adminLiveTvDetectDevices => 'Find mine enheder';

  @override
  String get adminLiveTvNoNewDevices => 'Ingen nye enheder fundet';

  @override
  String get adminLiveTvDrmNote => 'Kanaler med DRM importeres ikke.';

  @override
  String get adminLiveTvTunerSaved => 'Tuner gemt';

  @override
  String get adminLiveTvDeleteTuner => 'Slet tunerenhed';

  @override
  String get adminLiveTvDeleteTunerConfirm =>
      'Er du sikker på, at du vil slette denne tunerenhed?';

  @override
  String get adminLiveTvDeleteProvider => 'Slet udbyder af tv-guide';

  @override
  String get adminLiveTvDeleteProviderConfirm =>
      'Er du sikker på, at du vil slette denne udbyder af tv-guide?';

  @override
  String get adminLiveTvProviderSaved => 'Udbyder af tv-guide gemt';

  @override
  String get adminLiveTvAddProvider => 'Tilføj udbyder';

  @override
  String get adminLiveTvRefreshGuide => 'Opdater tv-guidedata';

  @override
  String get adminLiveTvMapChannels => 'Tilknyt kanaler';

  @override
  String get adminLiveTvNoTunerChannels => 'Ingen tunerkanaler fundet';

  @override
  String get adminLiveTvXmltvPathHelp =>
      'En sti eller URL til en XMLTV-fil. Serveren læser den og kontrollerer den for opdateringer. Du er selv ansvarlig for at oprette og opdatere filen.';

  @override
  String adminLiveTvSdCreateAccount(String url) {
    return 'Opret en konto på $url';
  }

  @override
  String get adminLiveTvSdSignIn => 'Log ind';

  @override
  String get adminLiveTvSdLineup => 'Kanaloversigt';

  @override
  String get adminLiveTvSdSelectLineup =>
      'Vælg en kanaloversigt. Hvis der ikke vises nogen, skal du kontrollere dit brugernavn, din adgangskode og dit postnummer.';

  @override
  String get adminLiveTvGuideDays =>
      'Antal dages tv-guidedata, der skal downloades';

  @override
  String get adminLiveTvGuideDaysHelp =>
      'Flere dage gør det muligt at planlægge længere frem og se flere programoversigter, men det tager længere tid at downloade. Automatisk vælger en værdi ud fra antallet af kanaler.';

  @override
  String get adminLiveTvRecordingPath => 'Standardsti til optagelser';

  @override
  String get adminLiveTvRecordingPathHelp =>
      'Her gemmes optagelserne. Hvis feltet er tomt, bruges serverens programdatamappe.';

  @override
  String get adminLiveTvStartWhenPossible => 'Start, når det er muligt';

  @override
  String get adminLiveTvStopWhenPossible => 'Stop, når det er muligt';

  @override
  String get adminLiveTvMinutesBefore => 'minutter før';

  @override
  String get adminLiveTvMinutesAfter => 'minutter efter';

  @override
  String get adminLiveTvSectionGuide => 'Tv-guidedata';

  @override
  String get adminLiveTvSectionDefaultRecording =>
      'Standardindstillinger for optagelser';

  @override
  String get adminLiveTvSectionMetadata => 'Metadata for optagelser';

  @override
  String adminUserLastActivity(String time) {
    return 'Seneste aktivitet $time';
  }

  @override
  String get adminCurrentPassword => 'Nuværende adgangskode';

  @override
  String get adminChannelAccess => 'Kanaladgang';

  @override
  String get adminDeviceAccess => 'Enhedsadgang';

  @override
  String get adminDeleteFromAllLibraries => 'Alle biblioteker';

  @override
  String get adminUserDisabledBanner =>
      'Denne bruger er deaktiveret. Slå Deaktiveret fra under Tilladelser for at lade brugeren logge ind igen.';

  @override
  String get adminNewPasswordEmpty => 'Ny adgangskode må ikke være tom';

  @override
  String get adminScheduleStartBeforeEnd =>
      'Starttidspunktet skal være før sluttidspunktet';

  @override
  String get adminDashboardAlerts => 'Underretninger';

  @override
  String get adminSessionGoHome => 'Gå til startskærmen';

  @override
  String get adminPlayMethodRemux => 'Remuxing';

  @override
  String get adminPlayMethodDirectStream => 'Direkte streaming';

  @override
  String get adminPlayMethodDirectPlay => 'Direkte afspilning';

  @override
  String get adminLogLevelTrace => 'Sporing';

  @override
  String get adminLogLevelDebug => 'Fejlfinding';

  @override
  String get adminLogLevelInformation => 'Information';

  @override
  String get adminLogLevelWarning => 'Advarsel';

  @override
  String get adminLogLevelError => 'Fejl';

  @override
  String get adminLogLevelCritical => 'Kritisk';

  @override
  String get adminLogLevelNone => 'Ingen';

  @override
  String get adminActivityAllUsers => 'Alle brugere';

  @override
  String adminTaskLastRan(String time, String duration) {
    return 'Sidst kørt $time, med en varighed på $duration.';
  }

  @override
  String get adminTaskResultFailed => 'Mislykkedes';

  @override
  String get adminTaskResultCancelled => 'Annulleret';

  @override
  String get adminTaskResultAborted => 'Afbrudt af servernedlukning';

  @override
  String adminDurationSecondsShort(String seconds) {
    return '${seconds}s';
  }

  @override
  String get adminDeleteTaskTrigger => 'Slet opgaveudløser';

  @override
  String get adminDeleteTaskTriggerConfirm =>
      'Er du sikker på, at du vil slette denne opgaveudløser?';

  @override
  String adminTaskTriggerEveryMinutes(String minutes) {
    return 'Hvert $minutes. minut';
  }

  @override
  String adminTaskTriggerEveryHours(String hours) {
    return 'Hver $hours. time';
  }

  @override
  String adminTaskMinutesValue(String minutes) {
    return '$minutes minutter';
  }

  @override
  String adminTaskHoursValue(String hours) {
    return '$hours timer';
  }

  @override
  String get adminTimeLimitHours => 'Tidsgrænse (timer)';

  @override
  String get adminTranscodingDecodingFor => 'Aktiver hardwareafkodning for';

  @override
  String get adminTranscodingThreadCountHelp =>
      'Det maksimale antal tråde, en transkodning kan bruge. Færre tråde reducerer CPU-forbruget, men det kan være for langsomt til jævn afspilning.';

  @override
  String get adminTranscodingThreadMax => 'Max';

  @override
  String get adminTranscodingFfmpegPath => 'FFmpeg-sti';

  @override
  String get adminTranscodingFfmpegPathHelp =>
      'Den FFmpeg, som serveren kører. Den indstilles på serveren, ikke her.';

  @override
  String get adminTranscodingAudioSeek => 'Spolestrategi for lyd';

  @override
  String get adminTranscodingAudioSeekHelp =>
      'Hvordan serveren håndterer lyd, når du spoler i en HLS-stream.';

  @override
  String get adminTranscodingTrimCopiedAudio => 'Trim kopieret lyd';

  @override
  String get adminTranscodingTranscodeAudio => 'Transkod lyd';

  @override
  String get adminResumeMinAudiobookMinutes =>
      'Minimumstid for at fortsætte lydbog (minutter)';

  @override
  String get adminResumeMinAudiobookHelp =>
      'Lydbøger, der stoppes før dette tidspunkt, tæller som uafspillede.';

  @override
  String get adminResumeAudiobookRemaining =>
      'Resterende minutter for at fortsætte lydbog';

  @override
  String get adminResumeAudiobookRemainingHelp =>
      'Lydbøger, der stoppes med mindre end dette antal minutter tilbage, tæller som afspillede.';

  @override
  String get adminBrandingSplashSection => 'Opstartsskærm';

  @override
  String get adminBrandingSectionWebClient => 'Webklient';

  @override
  String get adminBrandingSplashSizeHint =>
      'Brugerdefinerede billeder bør have et billedformat på 16x9 og en minimumsstørrelse på 1920x1080.';

  @override
  String get adminNetworkingSectionServerAddress =>
      'Indstillinger for serveradresse';

  @override
  String get adminNetworkingSectionHttps => 'HTTPS-indstillinger';

  @override
  String get adminNetworkingSectionRemoteAccess =>
      'Indstillinger for fjernadgang';

  @override
  String get adminNetworkingSectionIpProtocols => 'IP-protokoller';

  @override
  String get adminNetworkingSectionDiscovery => 'Netværksregistrering';

  @override
  String get adminNetworkingSectionFirewall =>
      'Firewall- og proxyindstillinger';

  @override
  String get adminNetworkingLocalHttpPort => 'Lokalt HTTP-portnummer';

  @override
  String get adminNetworkingLocalHttpPortHelp =>
      'TCP-portnummeret til HTTP-serveren.';

  @override
  String get adminNetworkingEnableHttpsHelp =>
      'Lyt på HTTPS-porten. Der skal også være angivet et gyldigt certifikat, for at dette træder i kraft.';

  @override
  String get adminNetworkingLocalHttpsPort => 'Lokalt HTTPS-portnummer';

  @override
  String get adminNetworkingLocalHttpsPortHelp =>
      'TCP-portnummeret til HTTPS-serveren.';

  @override
  String get adminNetworkingBaseUrlHelp =>
      'Tilføjer en undermappe til serverens URL, for eksempel https://example.com/jellyfin.';

  @override
  String get adminNetworkingBindAddress => 'Bind til lokal netværksadresse';

  @override
  String get adminNetworkingBindAddressHelp =>
      'Tilsidesætter HTTP-serverens lokale IP-adresse. Lad feltet stå tomt for at binde til alle adresser. Ændringen kræver en genstart.';

  @override
  String get adminNetworkingLanNetworksHelp =>
      'IP-adresser eller IP/netmaske-angivelser for netværk, der behandles som lokale i forbindelse med båndbredde- og fjernadgangsgrænser. Lad feltet stå tomt for at behandle alle RFC1918-adresser som lokale.';

  @override
  String get adminNetworkingKnownProxiesHelp =>
      'IP-adresser eller værtsnavne på de proxyer, der står foran denne server. Nødvendigt for at læse X-Forwarded-For-headere. Ændringen kræver en genstart.';

  @override
  String get adminNetworkingCustomCertPath =>
      'Sti til brugerdefineret SSL-certifikat';

  @override
  String get adminNetworkingCertPathHelp =>
      'Sti til en PKCS #12-fil med et certifikat og en privat nøgle til TLS på et brugerdefineret domæne.';

  @override
  String get adminNetworkingCertPasswordHelp =>
      'Indtast adgangskoden, hvis dit certifikat kræver en.';

  @override
  String get adminNetworkingAllowRemote =>
      'Tillad fjernforbindelser til denne server';

  @override
  String get adminNetworkingAllowRemoteHelp =>
      'Når den er slået fra, blokeres alle fjernforbindelser.';

  @override
  String get adminNetworkingRemoteIpFilterHelp =>
      'IP-adresser eller IP/netmaske-angivelser for fjernnetværk. Lad feltet stå tomt for at tillade alle fjernadresser.';

  @override
  String get adminNetworkingRemoteIpFilterMode =>
      'Filtertilstand for eksterne IP-adresser';

  @override
  String get adminNetworkingPublicHttpPortHelp =>
      'Den offentlige port, der er knyttet til den lokale HTTP-port.';

  @override
  String get adminNetworkingPublicHttpsPortHelp =>
      'Den offentlige port, der er knyttet til den lokale HTTPS-port.';

  @override
  String get adminNetworkingAutoDiscoveryLabel =>
      'Aktiver automatisk registrering';

  @override
  String get adminNetworkingAutoDiscoveryHelp =>
      'Giver apps mulighed for at finde denne server på UDP-port 7359.';

  @override
  String get adminNetworkingSamePublishedUri =>
      'Brug den samme offentliggjorte server-URI til intern og ekstern adgang';

  @override
  String get adminNetworkingPublishedUri => 'Offentliggjort server-URI';

  @override
  String get adminNetworkingPublishedUriHelp =>
      'Tilsidesætter den URI, serveren oplyser, baseret på grænsefladen eller klientens IP-adresse.';

  @override
  String get adminNetworkingInternalUri => 'Intern URI';

  @override
  String get adminNetworkingInternalUriHelp =>
      'Offentliggjort server-URI til intern adgang.';

  @override
  String get adminNetworkingExternalUri => 'Ekstern URI';

  @override
  String get adminNetworkingExternalUriHelp =>
      'Offentliggjort server-URI til ekstern adgang.';

  @override
  String get adminNetworkingOtherPublishedUris =>
      'Andre offentliggjorte URI\'er';

  @override
  String get adminNetworkingOtherPublishedUrisHelp =>
      'URI\'er for et enkelt undernet eller en grænseflade, skrevet som subnet=URI.';

  @override
  String get adminBackupsHelp =>
      'Opret og gendan snapshots af din server. De kan omfatte databasen, metadata, undertekster og trickplay-billeder.';

  @override
  String get adminBackupDisclaimer =>
      'Afhængigt af størrelsen på dit bibliotek kan sikkerhedskopieringen tage et stykke tid.';

  @override
  String get adminBackupTasksWarningTitle => 'Planlagte opgaver kører';

  @override
  String get adminBackupTasksWarning =>
      'Stop disse opgaver, eller vent, til de er færdige, før du opretter en sikkerhedskopi.';

  @override
  String get adminBackupArchiveNotFound =>
      'Serveren kunne ikke finde denne sikkerhedskopi.';

  @override
  String get adminRestoreInProgress => 'Gendannelse i gang';

  @override
  String get adminRestoreWaitingForServer =>
      'Venter på, at serveren er klar igen.';

  @override
  String get adminRestoreSucceeded => 'Gendannelse fuldført';

  @override
  String get adminLogWatch => 'Se';

  @override
  String get adminLogStopWatching => 'Stop med at se';

  @override
  String get adminPluginInstallConfirmTitle => 'Bekræft installation af plugin';

  @override
  String get adminPluginInstallDisclaimer =>
      'Installation af et tredjepartsplugin indebærer risici. Det kan indeholde ustabil eller skadelig kode og kan ændre sig når som helst. Installer kun plugins fra udviklere, du stoler på, og vær opmærksom på, hvad de kan gøre, for eksempel sende forespørgsler til eksterne tjenester, gøre scanninger af biblioteket langsommere eller tilføje baggrundsarbejde.';

  @override
  String get adminGroupOverview => 'Oversigt';

  @override
  String get adminGroupLibrary => 'Bibliotek';

  @override
  String get adminGroupPlayback => 'Afspilning';

  @override
  String get adminGroupPeople => 'Personer';

  @override
  String get adminGroupSystem => 'System';

  @override
  String get adminAreasLabel => 'Administratorområder';

  @override
  String get adminPagesLabel => 'Sider';

  @override
  String get adminPageDescDashboard =>
      'Servertilstand, sessioner og seneste aktivitet';

  @override
  String get adminPageDescAnalytics =>
      'Biblioteksstørrelser, codecs og formater';

  @override
  String get adminPageDescActivity => 'Alt, hvad der er sket på serveren';

  @override
  String get adminPageDescTasks => 'Scanninger, oprydninger og deres udløsere';

  @override
  String get adminPageDescLibraries => 'Mapper, scannere og metadatahentere';

  @override
  String get adminPageDescDisplay => 'Hvordan biblioteker vises for brugere';

  @override
  String get adminPageDescMetadata => 'Standardsprog, land og billeder';

  @override
  String get adminPageDescNfo => 'Læsning og lagring af Kodi NFO';

  @override
  String get adminPageDescLiveTv => 'Tunere, tv-guidedata og optagelser';

  @override
  String get adminPageDescTranscoding =>
      'Hardwareacceleration, encodere, tonemapping';

  @override
  String get adminPageDescResume =>
      'Hvornår elementer tæller som påbegyndte eller afspillede';

  @override
  String get adminPageDescStreaming => 'Bitrategrænse for fjernadgang';

  @override
  String get adminPageDescTrickplay =>
      'Miniaturebilleder til forhåndsvisning ved spoling';

  @override
  String get adminPageDescUsers => 'Konti, adgang og forældrekontrol';

  @override
  String get adminPageDescDevices =>
      'Enheder, der er logget ind, og deres navne';

  @override
  String get adminPageDescApiKeys => 'Nøgler til apps og scripts';

  @override
  String get adminPageDescSettings => 'Servernavn, sprog, stier, ydeevne';

  @override
  String get adminPageDescBranding =>
      'Loginbesked, brugerdefineret CSS, opstartsskærm';

  @override
  String get adminPageDescNetworking => 'Porte, HTTPS, LAN og fjernadgang';

  @override
  String get adminPageDescPlugins => 'Installerede plugins og kataloget';

  @override
  String get adminPageDescRepositories => 'Hvor plugins kommer fra';

  @override
  String get adminPageDescBackups =>
      'Opret og gendan sikkerhedskopier af serveren';

  @override
  String get adminPageDescLogs => 'Serverens logfiler';

  @override
  String adminSearchSettingsHint(int count) {
    return 'Søg i $count indstillinger';
  }

  @override
  String get adminSearchNoResults => 'Ingen matchende indstillinger';

  @override
  String get adminSearchClear => 'Ryd søgning';

  @override
  String get adminUnsavedChanges => 'Ikke-gemte ændringer';

  @override
  String get adminDiscard => 'Kassér';

  @override
  String get adminLeaveTitle => 'Kassér ikke-gemte ændringer?';

  @override
  String get adminLeaveMessage =>
      'Ændringerne på denne side er ikke gemt endnu.';

  @override
  String get adminKeepEditing => 'Fortsæt med at redigere';

  @override
  String get adminDashboardLoadFailed =>
      'Betjeningspanelet kunne ikke indlæses';

  @override
  String get adminMediaOverview => 'Medieoversigt';

  @override
  String get adminMediaTotalsError => 'Kunne ikke indlæse servermedietotaler.';

  @override
  String get adminMediaOverviewSubtitle =>
      'En hurtig læsning om, hvor meget indhold der er på denne server.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'Plugin-opdateringer tilgængelige: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'Plugins, der kræver genstart: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'Mislykkede planlagte opgaver: $count';
  }

  @override
  String get analyticsMediaDistribution => 'Mediedistribution';

  @override
  String get analyticsVideoCodecs => 'Video codecs';

  @override
  String get analyticsAudioCodecs => 'Lyd-codecs';

  @override
  String get analyticsContainers => 'Containere';

  @override
  String get analyticsTopGenres => 'Top genrer';

  @override
  String get analyticsReleaseYears => 'Udgivelsesår';

  @override
  String get analyticsContentRatings => 'Indholdsvurderinger';

  @override
  String get analyticsRuntimeBuckets => 'Spilletidsintervaller';

  @override
  String get analyticsFileFormats => 'Filformater';

  @override
  String get analyticsNoData => 'Ingen tilgængelige data.';

  @override
  String get adminServerInfo => 'Server info';

  @override
  String get adminRestartPending => 'Genstart afventer';

  @override
  String get adminServerPaths => 'Serverstier';

  @override
  String get adminServerActions => 'Serverhandlinger';

  @override
  String get adminRestartServer => 'Genstart server';

  @override
  String get adminShutdownServer => 'Luk server';

  @override
  String get adminLibraryScanStarted => 'Biblioteksscanning startede';

  @override
  String errorGeneric(String error) {
    return 'Fejl: $error';
  }

  @override
  String get adminServerRebootInProgress => 'Servergenstart er i gang';

  @override
  String get adminServerRebootMessage =>
      'Servergenstart er i gang. Genstart venligst Moonfin';

  @override
  String get adminActiveSessions => 'Aktive sessioner';

  @override
  String get adminSessionsLoadFailed => 'Kunne ikke indlæse sessioner';

  @override
  String get adminNoActiveSessions => 'Ingen aktive sessioner';

  @override
  String get adminRecentActivity => 'Seneste aktivitet';

  @override
  String get adminNoRecentActivity => 'Ingen nylig aktivitet';

  @override
  String adminCommandFailed(String error) {
    return 'Kommando mislykkedes: $error';
  }

  @override
  String get adminSendMessage => 'Send besked';

  @override
  String get adminMessageTextHint => 'Besked tekst';

  @override
  String get adminSetVolume => 'Indstil lydstyrke';

  @override
  String get sessionPrev => 'Forrige';

  @override
  String get sessionRewind => 'Spole tilbage';

  @override
  String get sessionForward => 'Spol frem';

  @override
  String get sessionNext => 'Næste';

  @override
  String get sessionVolumeDown => 'bind –';

  @override
  String get sessionVolumeUp => 'Lyd +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'Spiller nu';

  @override
  String get volume => 'Lydstyrke';

  @override
  String get actions => 'Handlinger';

  @override
  String get videoCodec => 'Videocodec';

  @override
  String get audioCodec => 'Lydcodec';

  @override
  String get hwAccel => 'HW-accel';

  @override
  String get completion => 'Fuldførelse';

  @override
  String get adminClearDates => 'Klare datoer';

  @override
  String get adminActivitySeverityAll => 'Alle alvorsgrader';

  @override
  String get adminActivityDateRange => 'Datointerval';

  @override
  String adminActivityLoadFailed(String error) {
    return 'Kunne ikke indlæse aktivitetslog: $error';
  }

  @override
  String get adminNoActivityEntries => 'Ingen aktivitetsposter';

  @override
  String get adminEditDeviceName => 'Rediger enhedsnavn';

  @override
  String get adminCustomName => 'Brugerdefineret navn';

  @override
  String get adminDeviceNameUpdated => 'Enhedens navn er opdateret';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'Kunne ikke opdatere enhed: $error';
  }

  @override
  String get adminDeleteDevice => 'Slet enhed';

  @override
  String get adminDeviceDeleted => 'Enheden er slettet';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'Kunne ikke slette enhed: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'Fjern enheden \"$name\"? Brugeren skal logge ind igen på denne enhed.';
  }

  @override
  String get adminDeleteAllDevices => 'Slet alle enheder';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return 'Fjern $count enheder? Berørte brugere skal logge ind igen. Din nuværende enhed påvirkes ikke.';
  }

  @override
  String get adminDevicesDeletedAll => 'Enhederne er fjernet';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'Nogle enheder blev fjernet; $count kunne ikke fjernes.';
  }

  @override
  String get adminDevicesLoadFailed => 'Kunne ikke indlæse enheder';

  @override
  String get adminSearchDevices => 'Søg efter enheder';

  @override
  String get adminThisDevice => 'Denne enhed';

  @override
  String get adminEditName => 'Rediger navn';

  @override
  String get adminLibrariesLoadFailed => 'Kunne ikke indlæse biblioteker';

  @override
  String get adminNoLibraries => 'Ingen biblioteker konfigureret';

  @override
  String get adminScanAllLibraries => 'Scan alle biblioteker';

  @override
  String get adminAddLibrary => 'Tilføj bibliotek';

  @override
  String adminScanFailed(String error) {
    return 'Kunne ikke starte scanning: $error';
  }

  @override
  String get adminRenameLibrary => 'Omdøb bibliotek';

  @override
  String get adminNewName => 'Nyt navn';

  @override
  String adminLibraryRenamed(String name) {
    return 'Bibliotek omdøbt til \"$name\"';
  }

  @override
  String adminRenameFailed(String error) {
    return 'Kunne ikke omdøbe: $error';
  }

  @override
  String get adminDeleteLibrary => 'Slet bibliotek';

  @override
  String adminLibraryDeleted(String name) {
    return 'Biblioteket \"$name\" er slettet';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'Kunne ikke slette bibliotek: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'Kunne ikke tilføje stien: $error';
  }

  @override
  String get adminRemovePath => 'Fjern sti';

  @override
  String adminRemovePathConfirm(String path) {
    return 'Vil du fjerne \"$path\" fra dette bibliotek?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'Kunne ikke fjerne stien: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'Kunne ikke indlæse biblioteket';

  @override
  String get adminNoMediaPaths => 'Ingen mediestier konfigureret';

  @override
  String get adminAddPath => 'Tilføj sti';

  @override
  String get adminBrowseFilesystem => 'Gennemse serverfilsystem:';

  @override
  String get adminPreferredMetadataLanguage => 'Foretrukken metadatasprog';

  @override
  String get adminMetadataLanguageHint => 'f.eks. en, de, fr';

  @override
  String get adminMetadataCountryCode => 'Metadata landekode';

  @override
  String get adminMetadataCountryHint => 'f.eks. USA, DE, FR';

  @override
  String get adminLibraryTabPaths => 'Stier';

  @override
  String get adminLibraryTabOptions => 'Indstillinger';

  @override
  String get adminLibraryTabDownloaders => 'Downloadere';

  @override
  String get adminLibMetadataSavers => 'Metadatagemmere';

  @override
  String get adminLibSubtitleDownloaders => 'Undertekstdownloadere';

  @override
  String get adminLibLyricDownloaders => 'Sangtekstdownloadere';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'Metadatadownloadere: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'Billedhentere: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'Denne server har ingen downloadere til denne bibliotekstype.';

  @override
  String get adminLibrarySectionGeneral => 'Generelt';

  @override
  String get adminLibrarySectionMetadata => 'Metadata';

  @override
  String get adminLibrarySectionEmbedded => 'Indlejrede oplysninger';

  @override
  String get adminLibrarySectionSubtitles => 'Undertekster';

  @override
  String get adminLibrarySectionImages => 'Billeder';

  @override
  String get adminLibrarySectionSeries => 'Serier';

  @override
  String get adminLibrarySectionMusic => 'Musik';

  @override
  String get adminLibrarySectionMovies => 'Film';

  @override
  String get adminLibRealtimeMonitor => 'Aktivér overvågning i realtid';

  @override
  String get adminLibRealtimeMonitorHint =>
      'Registrér filændringer, og behandl dem automatisk.';

  @override
  String get adminLibEnablePhotos => 'Vis fotos';

  @override
  String get adminLibSaveLocalMetadata => 'Gem grafik i mediemapperne';

  @override
  String get adminLibRefreshInterval => 'Automatisk opdatering af metadata';

  @override
  String get adminLibRefreshNever => 'Aldrig';

  @override
  String get adminLibDefault => 'Standard';

  @override
  String get adminLibDisplayTitle => 'Visning';

  @override
  String get adminLibDisplaySection => 'Biblioteksvisning';

  @override
  String get adminLibFolderView =>
      'Vis en mappevisning med almindelige mediemapper';

  @override
  String get adminLibSpecialsInSeasons =>
      'Vis specialafsnit i de sæsoner, de blev sendt i';

  @override
  String get adminLibGroupMovies => 'Gruppér film i samlinger';

  @override
  String get adminLibGroupShows => 'Gruppér serier i samlinger';

  @override
  String get adminLibExternalSuggestions => 'Vis eksternt indhold i forslag';

  @override
  String get adminLibDateAddedSection => 'Adfærd for tilføjelsesdato';

  @override
  String get adminLibDateAddedLabel => 'Brug tilføjelsesdato fra';

  @override
  String get adminLibDateAddedImport => 'Datoen for scanning ind i biblioteket';

  @override
  String get adminLibDateAddedFile => 'Datoen filen blev oprettet';

  @override
  String get adminLibMetadataTitle => 'Metadata og billeder';

  @override
  String get adminLibMetadataLangSection => 'Foretrukket metadatasprog';

  @override
  String get adminLibChaptersSection => 'Kapitler';

  @override
  String get adminLibDummyChapterDuration =>
      'Varighed af dummy-kapitler (sekunder)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'Længden på kapitler, der genereres til medier uden kapitler. Sæt til 0 for at deaktivere.';

  @override
  String get adminLibChapterImageResolution => 'Opløsning for kapitelbilleder';

  @override
  String get adminLibNfoTitle => 'NFO-indstillinger';

  @override
  String get adminLibNfoHelp =>
      'NFO-metadata er kompatible med Kodi og lignende klienter. Indstillingerne gælder for alle biblioteker, der gemmer NFO-metadata.';

  @override
  String get adminLibKodiUser => 'Bruger, hvis visningsdata gemmes i NFO-filer';

  @override
  String get adminLibSaveImagePaths => 'Gem billedstier i NFO-filer';

  @override
  String get adminLibPathSubstitution =>
      'Aktivér stierstatning for billedstier i NFO-filer';

  @override
  String get adminLibExtraThumbs =>
      'Kopiér extrafanart-billeder til en extrathumbs-mappe';

  @override
  String get adminLibNone => 'Ingen';

  @override
  String adminLibRefreshDays(int days) {
    return '$days dage';
  }

  @override
  String get adminLibEmbeddedTitles => 'Brug indlejrede titler';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'Brug indlejrede titler til ekstramateriale';

  @override
  String get adminLibEmbeddedEpisodeInfos =>
      'Brug indlejrede episodeoplysninger';

  @override
  String get adminLibAllowEmbeddedSubtitles => 'Tillad indlejrede undertekster';

  @override
  String get adminLibEmbeddedAllowAll => 'Tillad alle';

  @override
  String get adminLibEmbeddedAllowText => 'Kun tekst';

  @override
  String get adminLibEmbeddedAllowImage => 'Kun billede';

  @override
  String get adminLibEmbeddedAllowNone => 'Ingen';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'Spring download over, hvis der findes indlejrede undertekster';

  @override
  String get adminLibSkipIfAudioMatches =>
      'Spring download over, hvis lydsporet matcher downloadsproget';

  @override
  String get adminLibRequirePerfectMatch => 'Kræv et perfekt undertekstmatch';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'Gem undertekster i mediemapperne';

  @override
  String get adminLibChapterImageExtraction => 'Udtræk kapitelbilleder';

  @override
  String get adminLibChapterImagesDuringScan =>
      'Udtræk kapitelbilleder under biblioteksscanningen';

  @override
  String get adminLibTrickplayExtraction =>
      'Aktivér udtrækning af trickplay-billeder';

  @override
  String get adminLibTrickplayDuringScan =>
      'Udtræk trickplay-billeder under biblioteksscanningen';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'Gem trickplay-billeder i mediemapperne';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'Flet automatisk serier, der er fordelt over flere mapper';

  @override
  String get adminLibSeasonZeroName => 'Visningsnavn for sæson nul';

  @override
  String get adminLibLufsScan => 'Aktivér LUFS-scanning til lydnormalisering';

  @override
  String get adminLibPreferNonstandardArtist =>
      'Foretræk ikke-standardiseret artists-tag';

  @override
  String get adminLibAutoAddToCollection =>
      'Tilføj automatisk film til samlinger';

  @override
  String get adminLibraryNameRequired => 'Bibliotekets navn er påkrævet';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'Kunne ikke oprette bibliotek: $error';
  }

  @override
  String get adminLibraryName => 'Bibliotekets navn';

  @override
  String get adminSelectedPaths => 'Valgte stier:';

  @override
  String get adminCreateLibrary => 'Opret bibliotek';

  @override
  String get paths => 'Stier:';

  @override
  String get adminDisableUser => 'Deaktiver bruger';

  @override
  String get adminEnableUser => 'Aktiver bruger';

  @override
  String adminDisableUserConfirm(String name) {
    return 'Deaktiver $name? De vil ikke kunne logge ind.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return 'Vil du aktivere $name? De vil være i stand til at logge ind igen.';
  }

  @override
  String adminUserDisabled(String name) {
    return 'Bruger \"$name\" deaktiveret';
  }

  @override
  String adminUserEnabled(String name) {
    return 'Bruger \"$name\" aktiveret';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'Kunne ikke opdatere brugerpolitikken: $error';
  }

  @override
  String get adminUsersLoadFailed => 'Kunne ikke indlæse brugere';

  @override
  String get adminSearchUsers => 'Søg efter brugere';

  @override
  String get adminEditUser => 'Rediger bruger';

  @override
  String get adminAddUser => 'Tilføj bruger';

  @override
  String adminUserCreateFailed(String error) {
    return 'Kunne ikke oprette bruger: $error';
  }

  @override
  String get adminCreateUser => 'Opret bruger';

  @override
  String get adminPasswordOptional => 'Adgangskode (valgfrit)';

  @override
  String get adminUsernameRequired => 'Brugernavnet må ikke være tomt';

  @override
  String adminSaveFailed(String error) {
    return 'Kunne ikke gemme: $error';
  }

  @override
  String get adminPasswordsMismatch => 'Adgangskoder stemmer ikke overens';

  @override
  String adminFailed(String error) {
    return 'Mislykkedes: $error';
  }

  @override
  String get adminUserLoadFailed => 'Brugeren kunne ikke indlæses';

  @override
  String get adminDeleteUser => 'Slet bruger';

  @override
  String get admin => 'Admin';

  @override
  String get adminFullAccessWarning =>
      'Administratorer har fuld adgang til serveren. Giv med forsigtighed.';

  @override
  String get administrator => 'Administrator';

  @override
  String get adminHiddenUser => 'Skjult bruger';

  @override
  String get adminAllowMediaPlayback => 'Tillad medieafspilning';

  @override
  String get adminAllowAudioTranscoding => 'Tillad lydomkodning';

  @override
  String get adminAllowVideoTranscoding => 'Tillad videoomkodning';

  @override
  String get adminAllowRemuxing => 'Tillad genblanding';

  @override
  String get adminForceRemoteTranscoding => 'Tving fjernkildeomkodning';

  @override
  String get adminAllowContentDownloading => 'Tillad download af indhold';

  @override
  String get adminAllowPublicSharing => 'Tillad offentlig deling';

  @override
  String get adminAllowRemoteControl =>
      'Tillad fjernbetjening af andre brugere';

  @override
  String get adminAllowSharedDeviceControl => 'Tillad delt enhedskontrol';

  @override
  String get adminAllowRemoteAccess => 'Tillad fjernadgang';

  @override
  String get adminLeaveEmptyNoLimit => 'Lad stå tomt uden grænse';

  @override
  String get adminMaxActiveSessions => 'Max aktive sessioner';

  @override
  String get adminAllowLiveTvAccess => 'Tillad direkte tv-adgang';

  @override
  String get adminAllowLiveTvManagement => 'Tillad direkte tv-styring';

  @override
  String get adminAllowCollectionManagement => 'Tillad samlingsstyring';

  @override
  String get adminAllowSubtitleManagement =>
      'Tillad administration af undertekster';

  @override
  String get adminAllowLyricManagement => 'Tillad tekststyring';

  @override
  String get adminEnableAllLibraryAccess =>
      'Aktiver adgang til alle biblioteker';

  @override
  String get adminChangePassword => 'Skift adgangskode';

  @override
  String get adminNewPassword => 'Ny adgangskode';

  @override
  String get adminConfirmPassword => 'Bekræft adgangskode';

  @override
  String get adminSetPassword => 'Indstil adgangskode';

  @override
  String get adminResetPassword => 'Nulstil adgangskode';

  @override
  String get adminPasswordReset => 'Adgangskode nulstillet';

  @override
  String get adminPasswordUpdated => 'Adgangskode opdateret';

  @override
  String get adminUserSettings => 'Brugerindstillinger';

  @override
  String get adminLibraryAccess => 'Biblioteksadgang';

  @override
  String get adminEnableAllDevices => 'Aktiver adgang til alle enheder';

  @override
  String get adminEnableAllChannels => 'Aktiver adgang til alle kanaler';

  @override
  String get adminParentalControl => 'Forældrekontrol';

  @override
  String get adminMaxParentalRating => 'Højest tilladte aldersgrænse';

  @override
  String get adminMaxParentalRatingHint =>
      'Indhold med en højere aldersgrænse skjules for denne bruger.';

  @override
  String get adminParentalRatingNone => 'Ingen';

  @override
  String get adminBlockUnratedItems =>
      'Blokér emner uden eller med ukendte aldersoplysninger';

  @override
  String get adminUnratedBook => 'Bøger';

  @override
  String get adminUnratedChannelContent => 'Kanaler';

  @override
  String get adminUnratedLiveTvChannel => 'Live TV';

  @override
  String get adminUnratedMovie => 'Film';

  @override
  String get adminUnratedMusic => 'Musik';

  @override
  String get adminUnratedTrailer => 'Trailere';

  @override
  String get adminUnratedSeries => 'Serier';

  @override
  String get adminAccessSchedules => 'Adgangsplaner';

  @override
  String get adminAccessSchedulesHint =>
      'Tillad kun adgang i de planlagte tidsrum nedenfor. Der er adgang hele døgnet, når der ikke er angivet en plan.';

  @override
  String get adminAddSchedule => 'Tilføj plan';

  @override
  String get adminScheduleDay => 'Dag';

  @override
  String get adminScheduleStart => 'Start';

  @override
  String get adminScheduleEnd => 'Slut';

  @override
  String get adminDayEveryday => 'Hver dag';

  @override
  String get adminDayWeekday => 'Hverdag';

  @override
  String get adminDayWeekend => 'Weekend';

  @override
  String get adminDaySunday => 'Søndag';

  @override
  String get adminDayMonday => 'Mandag';

  @override
  String get adminDayTuesday => 'Tirsdag';

  @override
  String get adminDayWednesday => 'Onsdag';

  @override
  String get adminDayThursday => 'Torsdag';

  @override
  String get adminDayFriday => 'Fredag';

  @override
  String get adminDaySaturday => 'Lørdag';

  @override
  String get adminAllowedTags => 'Tilladte tags';

  @override
  String get adminAllowedTagsHint =>
      'Kun indhold med disse tags vises. Lad feltet stå tomt for at tillade alt.';

  @override
  String get adminBlockedTags => 'Blokerede tags';

  @override
  String get adminBlockedTagsHint =>
      'Indhold med disse tags skjules for denne bruger.';

  @override
  String get adminAddTag => 'Tilføj tag';

  @override
  String get adminAuthProvider => 'Godkendelsesudbyder';

  @override
  String get adminPasswordResetProvider =>
      'Udbyder til nulstilling af adgangskode';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'Maksimalt antal mislykkede loginforsøg før låsning';

  @override
  String get adminLoginAttemptsHint =>
      'Sæt til 0 for standardværdien, eller -1 for at deaktivere låsning.';

  @override
  String get adminSyncPlayAccess => 'SyncPlay-adgang';

  @override
  String get adminSyncPlayCreateAndJoin =>
      'Tillad oprettelse af og deltagelse i grupper';

  @override
  String get adminSyncPlayJoin => 'Tillad deltagelse i grupper';

  @override
  String get adminSyncPlayNone => 'Ingen adgang';

  @override
  String get adminContentDeletionFolders => 'Tillad sletning af indhold fra';

  @override
  String get adminResetPasswordWarning =>
      'Dette vil fjerne adgangskoden. Brugeren vil være i stand til at logge på uden adgangskode.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'Server returnerede HTTP $status';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'Er du sikker på, at du vil slette $name?';
  }

  @override
  String adminUserDeleted(String name) {
    return 'Bruger \"$name\" slettet';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'Kunne ikke slette bruger: $error';
  }

  @override
  String get adminCreateApiKey => 'Opret API-nøgle';

  @override
  String get adminAppName => 'App navn';

  @override
  String get adminApiKeyCreated => 'API-nøgle oprettet';

  @override
  String get adminApiKeyCreatedNoToken =>
      'Nøglen er oprettet. Serveren returnerede ikke tokenet. Tjek server API-nøgler.';

  @override
  String get adminKeyCopied => 'Nøglen er kopieret til udklipsholderen';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'Kunne ikke oprette nøgle: $error';
  }

  @override
  String get adminKeyTokenMissing => 'Nøgletoken mangler fra serversvar';

  @override
  String get adminRevokeApiKey => 'Tilbagekald API-nøgle';

  @override
  String adminRevokeKeyConfirm(String name) {
    return 'Vil du tilbagekalde nøglen for $name?';
  }

  @override
  String get adminApiKeyRevoked => 'API-nøgle tilbagekaldt';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'Nøglen kunne ikke tilbagekaldes: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'Kunne ikke indlæse API-nøgler';

  @override
  String get adminApiKeysTitle => 'API nøgler';

  @override
  String get adminCreateKey => 'Opret nøgle';

  @override
  String get adminNoApiKeys => 'Ingen API-nøgler fundet';

  @override
  String get adminUnknownApp => 'Ukendt app';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'Token: $token\\nOprettet: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'Opret sikkerhedskopi';

  @override
  String get adminBackupDatabase => 'Database';

  @override
  String get adminBackupDatabaseAlways => 'Altid inkluderet';

  @override
  String get adminBackupMetadata => 'Metadata';

  @override
  String get adminBackupSubtitles => 'Undertekster';

  @override
  String get adminBackupTrickplay => 'Trickplay-billeder';

  @override
  String get adminCreatingBackup => 'Opretter backup...';

  @override
  String get adminBackupCreated => 'Sikkerhedskopien blev oprettet';

  @override
  String adminBackupCreateFailed(String error) {
    return 'Kunne ikke oprette backup: $error';
  }

  @override
  String get adminBackupPathMissing => 'Backupsti mangler i serversvar';

  @override
  String adminBackupManifest(String name) {
    return 'Manifest: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'Kunne ikke indlæse manifest: $error';
  }

  @override
  String get adminConfirmRestore => 'Bekræft gendannelse';

  @override
  String get adminRestoringBackup => 'Gendanner backup...';

  @override
  String adminRestoreFailed(String error) {
    return 'Kunne ikke gendanne backup: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'Kunne ikke indlæse sikkerhedskopier';

  @override
  String get adminCreateBackup => 'Opret sikkerhedskopi';

  @override
  String get adminNoBackups => 'Ingen sikkerhedskopier fundet';

  @override
  String get adminViewDetails => 'Se detaljer';

  @override
  String get restore => 'Gendan';

  @override
  String get adminLogsLoadFailed => 'Kunne ikke indlæse serverlogfiler';

  @override
  String get adminNoLogFiles => 'Ingen logfiler fundet';

  @override
  String get adminLogCopied => 'Log kopieret til udklipsholder';

  @override
  String get adminSaveLogFile => 'Gem logfil';

  @override
  String adminSavedTo(String path) {
    return 'Gemt til $path';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'Filen kunne ikke gemmes: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return 'Kunne ikke indlæse $fileName';
  }

  @override
  String get adminSearchInLog => 'Søg i log';

  @override
  String get adminNoMatchingLines => 'Ingen matchende linjer';

  @override
  String adminTasksLoadFailed(String error) {
    return 'Kunne ikke indlæse opgaver: $error';
  }

  @override
  String get adminNoScheduledTasks => 'Ingen planlagte opgaver fundet';

  @override
  String get adminNoTasksMatchFilter =>
      'Ingen opgaver matcher det aktuelle filter';

  @override
  String adminTaskStartFailed(String error) {
    return 'Opgaven kunne ikke startes: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'Opgaven kunne ikke stoppes: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'Opgaven kunne ikke indlæses: $error';
  }

  @override
  String get adminRunNow => 'Kør nu';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'Kunne ikke fjerne trigger: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'Kunne ikke tilføje trigger: $error';
  }

  @override
  String get adminLastExecution => 'Sidste henrettelse';

  @override
  String get adminTriggers => 'Udløsere';

  @override
  String get adminAddTrigger => 'Tilføj trigger';

  @override
  String get adminNoTriggers => 'Ingen udløsere er konfigureret';

  @override
  String get adminTriggerType => 'Trigger type';

  @override
  String get adminNoLimit => 'Ingen grænse';

  @override
  String adminHours(String hours) {
    return '$hours time(r)';
  }

  @override
  String get adminDayOfWeek => 'ugedag';

  @override
  String get adminSearchPlugins => 'Søg plugins...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'Kunne ikke skifte plugin: $error';
  }

  @override
  String get adminUninstallPlugin => 'Afinstaller plugin';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'Er du sikker på, at du vil afinstallere \"$name\"?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'Kunne ikke afinstallere plugin: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'Kunne ikke installere pakken: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'Kunne ikke installere opdatering: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'Kunne ikke indlæse plugins: $error';
  }

  @override
  String get adminNoPluginsMatchSearch => 'Ingen plugins matcher din søgning';

  @override
  String get adminNoPluginsInstalled => 'Ingen plugins installeret';

  @override
  String adminInstallUpdate(String version) {
    return 'Installer opdatering (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'Kunne ikke indlæse katalog: $error';
  }

  @override
  String get adminNoPackagesMatchSearch => 'Ingen pakker matcher din søgning';

  @override
  String get adminNoPackagesAvailable => 'Ingen tilgængelige pakker';

  @override
  String get adminExperimentalIntegration => 'Eksperimentel integration';

  @override
  String get adminExperimentalWarning =>
      'Integration af plugin-indstillinger er stadig eksperimentel. Nogle indstillingssider gengives muligvis ikke korrekt.';

  @override
  String get continueAction => 'Fortsætte';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return '\"$name\" vil blive fjernet efter genstart af serveren';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'Kunne ikke afinstallere: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return 'Opdaterer \"$name\" til v$version...';
  }

  @override
  String adminPluginLoadFailed(String error) {
    return 'Kunne ikke indlæse plugin: $error';
  }

  @override
  String get adminPluginNotFound => 'Plugin blev ikke fundet';

  @override
  String adminPluginVersion(String version) {
    return 'Version $version';
  }

  @override
  String get adminEnablePlugin => 'Aktiver plugin';

  @override
  String get adminPluginSettingsPage => 'Siden med plugin-indstillinger';

  @override
  String get adminRevisionHistory => 'Revisionshistorie';

  @override
  String get adminNoChangelog => 'Ingen ændringslog tilgængelig.';

  @override
  String get adminRemoveRepository => 'Fjern repository';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'Er du sikker på, at du vil fjerne \"$name\"?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'Kunne ikke gemme lagre: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'Kunne ikke indlæse lagre: $error';
  }

  @override
  String get adminRepositoryNameHint => 'f.eks. Jellyfin Stald';

  @override
  String get adminRepositoryUrl => 'Depot-URL';

  @override
  String get adminAddEntry => 'Tilføj post';

  @override
  String get adminInvalidUrl => 'Ugyldig URL';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'Kan ikke indlæse plugin-indstillinger: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return 'Kunne ikke åbne $uri';
  }

  @override
  String get adminOpenInBrowser => 'Åbn i browser';

  @override
  String get adminOpenExternally => 'Åbn eksternt';

  @override
  String get adminGeneralSettings => 'Generelle indstillinger';

  @override
  String get adminServerName => 'Servernavn';

  @override
  String get adminPreferredMetadataCountry => 'Foretrukket metadataland';

  @override
  String get adminCachePath => 'Cache-sti';

  @override
  String get adminMetadataPath => 'Metadatasti';

  @override
  String get adminLibraryScanConcurrency => 'Biblioteksscanning samtidighed';

  @override
  String get adminParallelImageEncodingLimit =>
      'Grænse for kodning af parallelle billeder';

  @override
  String get adminSlowResponseThreshold => 'Tærskel for langsom respons (ms)';

  @override
  String get adminBrandingLoadFailed =>
      'Brandingindstillingerne kunne ikke indlæses';

  @override
  String get adminLoginDisclaimer => 'Login ansvarsfraskrivelse';

  @override
  String get adminLoginDisclaimerHint => 'HTML vist under login-formularen';

  @override
  String get adminCustomCss => 'Brugerdefineret CSS';

  @override
  String get adminCustomCssHint =>
      'Brugerdefineret CSS anvendt på webgrænsefladen';

  @override
  String get adminEnableSplashScreen => 'Aktiver splash screen';

  @override
  String get adminStreamingLoadFailed =>
      'Kunne ikke indlæse streamingindstillinger';

  @override
  String get adminStreamingDescription =>
      'Indstil globale streamingbithastighedsgrænser for fjernforbindelser.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'Ekstern klientbithastighedsgrænse (Mbps)';

  @override
  String get adminLeaveEmptyForUnlimited =>
      'Lad være tom eller 0 for ubegrænset';

  @override
  String get adminPlaybackLoadFailed =>
      'Kunne ikke indlæse afspilningsindstillinger';

  @override
  String get adminHardwareAcceleration => 'Hardwareacceleration';

  @override
  String get adminVaapiDevice => 'VA-API enhed';

  @override
  String get adminEnableHardwareEncoding => 'Aktiver hardwarekodning';

  @override
  String get adminEnableHardwareDecoding => 'Aktiver hardwareafkodning for:';

  @override
  String get adminEncodingThreads => 'Kodning af tråde';

  @override
  String get adminAutomatic => '0 = automatisk';

  @override
  String get adminTranscodingTempPath => 'Transkodning af temp sti';

  @override
  String get adminEnableFallbackFont => 'Aktiver reserveskrifttype';

  @override
  String get adminFallbackFontPath => 'Alternativ skrifttypesti';

  @override
  String get adminAllowSegmentDeletion => 'Tillad sletning af segmenter';

  @override
  String get adminSegmentKeepSeconds => 'Segmenthold (sekunder)';

  @override
  String get adminThrottleBuffering => 'Gasspjældbuffring';

  @override
  String get adminTrickplayLoadFailed =>
      'Kunne ikke indlæse trickplay-indstillinger';

  @override
  String get adminEnableHardwareAcceleration => 'Aktiver hardwareacceleration';

  @override
  String get adminEnableKeyFrameExtraction =>
      'Aktiver kun udtræk af nøgleramme';

  @override
  String get adminKeyFrameSubtitle => 'Hurtigere men lavere nøjagtighed';

  @override
  String get adminScanBehavior => 'Scan adfærd';

  @override
  String get adminProcessPriority => 'Procesprioritet';

  @override
  String get adminImageSettings => 'Billedindstillinger';

  @override
  String get adminIntervalMs => 'Interval (ms)';

  @override
  String get adminCaptureFrameSubtitle => 'Hvor ofte skal man fange billeder';

  @override
  String get adminWidthResolutions => 'Bredde opløsninger';

  @override
  String get adminTileWidth => 'Flisebredde';

  @override
  String get adminTileHeight => 'Flisehøjde';

  @override
  String get adminQualitySubtitle =>
      'Lavere værdier = bedre kvalitet, større filer';

  @override
  String get adminProcessThreads => 'Bearbejd tråde';

  @override
  String get adminResumeLoadFailed => 'Kunne ikke indlæse CV-indstillinger';

  @override
  String get adminResumeDescription =>
      'Konfigurer, hvornår indhold skal markeres som delvist afspillet eller fuldt afspillet.';

  @override
  String get adminMinResumePercentage => 'Minimum cv-procent';

  @override
  String get adminMinResumeSubtitle =>
      'Indhold skal afspilles over denne procentdel for at gemme fremskridt';

  @override
  String get adminMaxResumePercentage => 'Maksimal genoptagelsesprocent';

  @override
  String get adminMaxResumeSubtitle =>
      'Indhold betragtes som fuldt afspillet efter denne procentdel';

  @override
  String get adminMinResumeDuration =>
      'Minimum genoptagelsesvarighed (sekunder)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'Elementer, der er kortere end dette, kan ikke genoptages';

  @override
  String get adminMinAudiobookResume =>
      'Minimumsprocent for genoptagelse af lydbog';

  @override
  String get adminMaxAudiobookResume =>
      'Maksimal procentdel for genoptagelse af lydbøger';

  @override
  String get adminNetworkingLoadFailed =>
      'Netværksindstillinger kunne ikke indlæses';

  @override
  String get adminNetworkingWarning =>
      'Ændringer af netværksindstillinger kan kræve en genstart af serveren.';

  @override
  String get adminEnableRemoteAccess => 'Aktiver fjernadgang';

  @override
  String get ports => 'Havne';

  @override
  String get adminHttpPort => 'HTTP-port';

  @override
  String get adminHttpsPort => 'HTTPS-port';

  @override
  String get adminPublicHttpsPort => 'Offentlig HTTPS-port';

  @override
  String get adminBaseUrl => 'Basis URL';

  @override
  String get adminBaseUrlHint => 'f.eks. /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'Aktiver HTTPS';

  @override
  String get adminLocalNetwork => 'Lokalt netværk';

  @override
  String get adminLocalNetworkAddresses => 'Lokale netværksadresser';

  @override
  String get adminKnownProxies => 'Kendte fuldmagter';

  @override
  String get adminRemoteIpFilter => 'Eksternt IP-filter';

  @override
  String get adminRemoteIpFilterEntries => 'Eksternt IP-filter';

  @override
  String get adminCertificatePath => 'Certifikatsti';

  @override
  String get whitelist => 'Hvidliste';

  @override
  String get blacklist => 'Sortliste';

  @override
  String get notSet => 'Ikke indstillet';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'Kunne ikke indlæse metadata: $error';
  }

  @override
  String get adminRefreshMetadata => 'Opdater metadata';

  @override
  String get recursive => 'Rekursiv';

  @override
  String get adminReplaceAllMetadata => 'Erstat alle metadata';

  @override
  String get adminMetadataRefreshRequested => 'Opdatering af metadata anmodet';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'Kunne ikke opdatere metadata: $error';
  }

  @override
  String get adminNoRemoteMatches => 'Ingen fjernmatch fundet';

  @override
  String get adminRemoteResults => 'Fjernresultater';

  @override
  String get adminRemoteMetadataApplied => 'Fjernmetadata anvendt';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'Fjernsøgning mislykkedes: $error';
  }

  @override
  String get adminUpdateContentType => 'Opdater indholdstype';

  @override
  String get adminContentType => 'Indholdstype';

  @override
  String get adminContentTypeUpdated => 'Indholdstype opdateret';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'Kunne ikke opdatere indholdstypen: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'Kunne ikke indlæse metadata-editor';

  @override
  String get adminNoPeopleEntries => 'Ingen personer indtastninger';

  @override
  String get adminNoExternalIds => 'Ingen eksterne id\'er tilgængelige';

  @override
  String adminImageUpdated(String imageType) {
    return '$imageType billede opdateret';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'Kunne ikke downloade billede: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'Ikke-understøttet billedformat';

  @override
  String get adminImageReadFailed => 'Kunne ikke læse det valgte billede';

  @override
  String adminImageUploaded(String imageType) {
    return '$imageType billede uploadet';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'Kunne ikke uploade billede: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return 'Slet $imageType billede';
  }

  @override
  String adminImageDeleted(String imageType) {
    return '$imageType billede slettet';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'Kunne ikke slette billede: $error';
  }

  @override
  String get adminAllProviders => 'Alle udbydere';

  @override
  String get adminNoRemoteImages => 'Ingen fjernbilleder fundet';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'Tunergenkendelse mislykkedes: $error';
  }

  @override
  String get adminTunerTypeM3u => 'M3U-tuner';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'Fil eller URL';

  @override
  String get adminTunerIpAddress => 'Tunerens IP-adresse';

  @override
  String get adminTunerFriendlyName => 'Visningsnavn';

  @override
  String get adminTunerUserAgent => 'User agent';

  @override
  String get adminTunerCount => 'Grænse for samtidige forbindelser';

  @override
  String get adminTunerCountHelp =>
      'Det maksimale antal streams, tuneren tillader samtidigt. Sæt til 0 for ubegrænset.';

  @override
  String get adminTunerFallbackBitrate =>
      'Maksimal streamingbitrate som reserve';

  @override
  String get adminTunerImportFavoritesOnly => 'Importér kun favoritkanaler';

  @override
  String get adminTunerAllowHwTranscoding => 'Tillad hardwaretranskodning';

  @override
  String get adminTunerAllowFmp4 => 'Tillad fMP4 som transkodningscontainer';

  @override
  String get adminTunerAllowStreamSharing => 'Tillad deling af streams';

  @override
  String get adminTunerEnableStreamLooping => 'Aktivér looping af streams';

  @override
  String get adminTunerIgnoreDts => 'Ignorér DTS';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'Læs input med den oprindelige billedhastighed';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'Fil eller URL';

  @override
  String get adminXmltvMoviePrefix => 'Filmpræfiks';

  @override
  String get adminXmltvMovieCategories => 'Filmkategorier';

  @override
  String get adminXmltvCategoriesHelp =>
      'Adskil flere kategorier med en lodret streg.';

  @override
  String get adminXmltvKidsCategories => 'Børnekategorier';

  @override
  String get adminXmltvNewsCategories => 'Nyhedskategorier';

  @override
  String get adminXmltvSportsCategories => 'Sportskategorier';

  @override
  String get adminSdUsername => 'Brugernavn';

  @override
  String get adminSdPassword => 'Adgangskode';

  @override
  String get adminSdCountry => 'Land';

  @override
  String get adminSdCountrySelect => 'Vælg et land';

  @override
  String get adminSdPostalCode => 'Postnummer';

  @override
  String get adminEnableAllTuners => 'Aktivér alle tunere';

  @override
  String adminTunerRemoveFailed(String error) {
    return 'Kunne ikke fjerne tuner: $error';
  }

  @override
  String adminProviderRemoveFailed(String error) {
    return 'Kunne ikke fjerne udbyder: $error';
  }

  @override
  String get adminSeriesRecordingPath => 'Serieoptagelsessti';

  @override
  String get adminMovieRecordingPath => 'Sti til filmoptagelser';

  @override
  String get adminGuideDaysAuto => 'Automatisk';

  @override
  String get adminRecordingPostProcessor => 'Sti til efterbehandlingsprogram';

  @override
  String get adminRecordingPostProcessorArgs =>
      'Argumenter til efterbehandling';

  @override
  String get adminSaveRecordingNfo => 'Gem NFO-metadata for optagelser';

  @override
  String get adminSaveRecordingImages => 'Gem billeder for optagelser';

  @override
  String get adminLiveTvSectionPaths => 'Stier til optagelser';

  @override
  String get adminLiveTvSectionPostProcessing => 'Efterbehandling';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'Kunne ikke gemme indstillinger: $error';
  }

  @override
  String get adminLiveTvLoadFailed =>
      'Direkte tv-administration kunne ikke indlæses';

  @override
  String get adminTunerDevices => 'Tuner enheder';

  @override
  String get adminNoTunerHosts => 'Ingen tuner-værter konfigureret';

  @override
  String get adminGuideProviders => 'Guide udbydere';

  @override
  String get adminGuideRefreshStarted => 'Opdatering af programdata er startet';

  @override
  String get adminGuideRefreshUnavailable =>
      'Opgaven til opdatering af programoversigten er ikke tilgængelig på denne server.';

  @override
  String get adminNoListingProviders => 'Ingen listeudbydere konfigureret';

  @override
  String get adminSettingsSaved => 'Indstillinger gemt';

  @override
  String get adminBackupsNotAvailable =>
      'Sikkerhedskopier er ikke tilgængelige på denne server build.';

  @override
  String get adminRestoreWarning1 =>
      'Gendannelse erstatter ALLE nuværende serverdata med backupdataene.';

  @override
  String get adminRestoreWarning2 =>
      'Aktuelle serverindstillinger, brugere og biblioteksdata vil blive overskrevet.';

  @override
  String get adminRestoreWarning3 => 'Serveren genstarter efter gendannelse.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'Gendan backup $name nu?';
  }

  @override
  String get adminBackupsTitle => 'Sikkerhedskopier';

  @override
  String get adminUnknownDate => 'Ukendt dato';

  @override
  String get adminUnnamedBackup => 'Unavngivet backup';

  @override
  String get adminApply => 'Anvend';

  @override
  String get adminLogsTitle => 'Serverlogs';

  @override
  String get adminLogsNewestFirst => 'Nyeste først';

  @override
  String get adminLogsOldestFirst => 'Ældste først';

  @override
  String get adminLogsJustNow => 'Lige nu';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return '${minutes}m siden';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return '${hours}h siden';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return '${days}d siden';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return 'Kunne ikke indlæse $fileName';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count matcher';
  }

  @override
  String get adminLogViewerNoMatches => 'Ingen matchende linjer';

  @override
  String get adminMetadataEditorTitle => 'Metadataeditor';

  @override
  String get adminMetadataIdentify => 'Identificér';

  @override
  String get adminMetadataType => 'Type';

  @override
  String get adminMetadataDetails => 'Detaljer';

  @override
  String get adminMetadataExternalIds => 'Eksterne ID\'er';

  @override
  String get adminMetadataImages => 'Billeder';

  @override
  String get adminMetadataFieldTitle => 'Titel';

  @override
  String get adminMetadataFieldSortTitle => 'Sorter titel';

  @override
  String get adminMetadataFieldOriginalTitle => 'Original titel';

  @override
  String get adminMetadataFieldPremiereDate => 'Premieredato (ÅÅÅÅ-MM-DD)';

  @override
  String get adminMetadataFieldEndDate => 'Slutdato (ÅÅÅÅ-MM-DD)';

  @override
  String get adminMetadataFieldProductionYear => 'Produktionsår';

  @override
  String get adminMetadataFieldOfficialRating => 'Officiel vurdering';

  @override
  String get adminMetadataFieldCommunityRating => 'Fællesskabets vurdering';

  @override
  String get adminMetadataFieldCriticRating => 'Kritiker vurdering';

  @override
  String get adminMetadataFieldCustomRating => 'Brugerdefineret aldersgrænse';

  @override
  String get adminMetadataFieldTagline => 'Tagline';

  @override
  String get adminMetadataFieldOverview => 'Oversigt';

  @override
  String get adminMetadataFieldDisplayOrder => 'Visningsrækkefølge';

  @override
  String get adminMetadataDisplayOrderAired => 'Sendt';

  @override
  String get adminMetadataDisplayOrderOriginalAirDate => 'Oprindelig sendedato';

  @override
  String get adminMetadataDisplayOrderAbsolute => 'Absolut';

  @override
  String get adminMetadataDisplayOrderDvd => 'DVD';

  @override
  String get adminMetadataDisplayOrderDigital => 'Digital';

  @override
  String get adminMetadataDisplayOrderStoryArc => 'Handlingsforløb';

  @override
  String get adminMetadataDisplayOrderProduction => 'Produktion';

  @override
  String get adminMetadataDisplayOrderTv => 'TV';

  @override
  String get adminMetadataDisplayOrderAlternate => 'Alternativ';

  @override
  String get adminMetadataDisplayOrderRegional => 'Regional';

  @override
  String get adminMetadataDisplayOrderAlternateDvd => 'Alternativ DVD';

  @override
  String get adminMetadataDisplayOrderDateModified => 'Ændringsdato';

  @override
  String get adminMetadataDisplayOrderSortName => 'Sorteringsnavn';

  @override
  String get adminMetadataDisplayOrderReleaseDate => 'Udgivelsesdato';

  @override
  String get adminMetadataSettings => 'Metadataindstillinger';

  @override
  String get adminMetadataDownloadLanguage => 'Foretrukket downloadsprog';

  @override
  String get adminMetadataCountryRegion => 'Land/område';

  @override
  String get adminMetadataInheritHelp =>
      'Lad denne stå på Standard for at arve indstillingen fra et overordnet element eller fra serverens standardværdi.';

  @override
  String get adminMetadataField3DFormat => '3D-format';

  @override
  String get adminMetadataPersonKindActor => 'Skuespiller';

  @override
  String get adminMetadataPersonKindDirector => 'Instruktør';

  @override
  String get adminMetadataPersonKindComposer => 'Komponist';

  @override
  String get adminMetadataPersonKindWriter => 'Manuskriptforfatter';

  @override
  String get adminMetadataPersonKindGuestStar => 'Gæstestjerne';

  @override
  String get adminMetadataPersonKindProducer => 'Producer';

  @override
  String get adminMetadataPersonKindConductor => 'Dirigent';

  @override
  String get adminMetadataPersonKindLyricist => 'Tekstforfatter';

  @override
  String get adminMetadataPersonKindArranger => 'Arrangør';

  @override
  String get adminMetadataPersonKindEngineer => 'Lydtekniker';

  @override
  String get adminMetadataPersonKindMixer => 'Mixer';

  @override
  String get adminMetadataPersonKindRemixer => 'Remixer';

  @override
  String get adminMetadataPersonKindCreator => 'Skaber';

  @override
  String get adminMetadataPersonKindArtist => 'Kunstner';

  @override
  String get adminMetadataPersonKindAlbumArtist => 'Albumkunstner';

  @override
  String get adminMetadataPersonKindAuthor => 'Forfatter';

  @override
  String get adminMetadataPersonKindIllustrator => 'Illustrator';

  @override
  String get adminMetadataPersonKindPenciller => 'Blyanttegner';

  @override
  String get adminMetadataPersonKindInker => 'Tuschtegner';

  @override
  String get adminMetadataPersonKindColorist => 'Farvelægger';

  @override
  String get adminMetadataPersonKindLetterer => 'Bogstavtegner';

  @override
  String get adminMetadataPersonKindCoverArtist => 'Omslagskunstner';

  @override
  String get adminMetadataPersonKindEditor => 'Redaktør';

  @override
  String get adminMetadataPersonKindTranslator => 'Oversætter';

  @override
  String get adminMetadataPersonKindNarrator => 'Fortæller';

  @override
  String get adminMetadataAirDays => 'Sendedage';

  @override
  String get adminMetadataLockItem =>
      'Lås dette element for at forhindre fremtidige metadataændringer';

  @override
  String get adminMetadataEnabledFields => 'Aktiverede felter';

  @override
  String get adminMetadataEnabledFieldsHelp =>
      'Fjern markeringen i et felt for at låse det og forhindre, at dets data ændres.';

  @override
  String get adminMetadataLockFieldName => 'Navn';

  @override
  String get adminMetadataLockFieldOverview => 'Oversigt';

  @override
  String get adminMetadataLockFieldGenres => 'Genrer';

  @override
  String get adminMetadataLockFieldOfficialRating => 'Aldersgrænse';

  @override
  String get adminMetadataLockFieldCast => 'Personer';

  @override
  String get adminMetadataLockFieldProductionLocations => 'Produktionssteder';

  @override
  String get adminMetadataLockFieldBirthLocation => 'Fødested';

  @override
  String get adminMetadataLockFieldRuntime => 'Spilletid';

  @override
  String get adminMetadataLockFieldStudios => 'Studier';

  @override
  String get adminMetadataLockFieldTags => 'Tags';

  @override
  String get adminMetadataGenres => 'Genrer';

  @override
  String get adminMetadataTags => 'Tags';

  @override
  String get adminMetadataStudios => 'Studier';

  @override
  String get adminMetadataPeople => 'Mennesker';

  @override
  String get adminMetadataAddGenre => 'Tilføj genre';

  @override
  String get adminMetadataAddTag => 'Tilføj tag';

  @override
  String get adminMetadataAddStudio => 'Tilføj studie';

  @override
  String get adminMetadataAddPerson => 'Tilføj person';

  @override
  String get adminMetadataEditPerson => 'Rediger person';

  @override
  String get adminMetadataRole => 'Rolle';

  @override
  String get adminMetadataImagePrimary => 'Primær';

  @override
  String get adminMetadataImageBackdrop => 'Bagtæppe';

  @override
  String get adminMetadataImageLogo => 'Logo';

  @override
  String get adminMetadataImageBanner => 'Banner';

  @override
  String get adminMetadataImageThumb => 'Tommelfinger';

  @override
  String get adminMetadataProvider => 'Udbyder';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return '$imageType billede opdateret';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return '$imageType billede uploadet';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return '$imageType billede slettet';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'Kunne ikke downloade billede: $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'Kunne ikke læse det valgte billede';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'Kunne ikke uploade billede: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return 'Slet $imageType billede';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'Dette fjerner det aktuelle billede fra elementet.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'Kunne ikke slette billede: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return 'Vælg $imageType billede';
  }

  @override
  String get adminMetadataUpload => 'Upload';

  @override
  String get adminMetadataUpdate => 'Opdatering';

  @override
  String get adminMetadataRemoteImage => 'Fjernbillede';

  @override
  String get adminPluginsInstalled => 'Installeret';

  @override
  String get adminPluginsCatalog => 'Katalog';

  @override
  String get adminPluginsActive => 'Aktiv';

  @override
  String get adminPluginsRestart => 'Genstart';

  @override
  String get adminPluginsRestartRequired => 'Genstart påkrævet';

  @override
  String get adminPluginsNoSearchResults => 'Ingen plugins matcher din søgning';

  @override
  String get adminPluginsNoneInstalled => 'Ingen plugins installeret';

  @override
  String get adminPluginsNoneActive => 'Ingen aktive plugins';

  @override
  String get adminPluginsNoneRequireRestart =>
      'Ingen plugins kræver genstart af serveren';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'Opdatering tilgængelig: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'Opdatering tilgængelig';

  @override
  String get adminPluginsPendingRemoval => 'Afventer fjernelse efter genstart';

  @override
  String get adminPluginsChangesPending => 'Ændringer afventer genstart';

  @override
  String get adminPluginsEnable => 'Aktiver';

  @override
  String get adminPluginsDisable => 'Deaktiver';

  @override
  String get adminPluginsInstallUpdate => 'Installer opdatering';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'Installer opdatering (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'Ingen pakker matcher din søgning';

  @override
  String get adminPluginsCatalogEmpty => 'Ingen tilgængelige pakker';

  @override
  String adminPluginsInstalling(String name) {
    return '\"$name\" er ved at blive installeret...';
  }

  @override
  String get adminPluginDetailExperimental => 'Eksperimentel integration';

  @override
  String get adminPluginDetailExperimentalContent =>
      'Integration af plugin-indstillinger er stadig eksperimentel. Nogle felter eller layout gengives muligvis ikke korrekt endnu.';

  @override
  String get adminPluginDetailToggle404 =>
      'Kunne ikke skifte plugin. Serveren kunne ikke finde denne plugin-version. Prøv at opdatere plugins, og prøv derefter igen.';

  @override
  String get adminPluginDetailToggleDioError =>
      'Kunne ikke skifte plugin. Tjek venligst serverlogfiler for detaljer.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return '$name Indstillinger';
  }

  @override
  String get adminPluginDetailDetails => 'Detaljer';

  @override
  String get adminPluginDetailDeveloper => 'Udvikler';

  @override
  String get adminPluginDetailRepository => 'Depot';

  @override
  String get adminPluginDetailBundled => 'Bundet';

  @override
  String get adminPluginDetailEnablePlugin => 'Aktiver plugin';

  @override
  String get adminPluginDetailRestartRequired =>
      'En servergenstart er påkrævet for at ændringer kan træde i kraft.';

  @override
  String get adminPluginDetailRemovalPending =>
      'Dette plugin vil blive fjernet efter genstart af serveren.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'Dette plugin har defekt og fungerer muligvis ikke korrekt.';

  @override
  String get adminPluginDetailNotSupported =>
      'Dette plugin understøttes ikke af den aktuelle serverversion.';

  @override
  String get adminPluginDetailSuperseded =>
      'Dette plugin er blevet afløst af en nyere version.';

  @override
  String adminReposLoadFailed(String error) {
    return 'Kunne ikke indlæse lagre: $error';
  }

  @override
  String get adminReposRemoveTitle => 'Fjern repository';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'Er du sikker på, at du vil fjerne \"$name\"?';
  }

  @override
  String get adminReposRemove => 'Fjern';

  @override
  String adminReposSaveFailed(String error) {
    return 'Kunne ikke gemme lagre: $error';
  }

  @override
  String get adminReposEmpty => 'Ingen lagre konfigureret';

  @override
  String get adminReposEmptySubtitle =>
      'Tilføj et lager for at gennemse tilgængelige plugins';

  @override
  String get adminReposUnnamed => '(unavngivet)';

  @override
  String get adminReposEditTitle => 'Rediger lager';

  @override
  String get adminReposAddTitle => 'Tilføj lager';

  @override
  String get adminReposUrl => 'Depot-URL';

  @override
  String get adminReposNameHint => 'f.eks. Jellyfin Stald';

  @override
  String get adminPluginSettingsInvalidUrl => 'Ugyldig URL';

  @override
  String get adminGeneralSettingsTitle => 'Generelle indstillinger';

  @override
  String get adminGeneralMetadataLanguage => 'Foretrukken metadatasprog';

  @override
  String get adminGeneralMetadataLanguageHint => 'f.eks. en, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'Foretrukket metadataland';

  @override
  String get adminGeneralMetadataCountryHint => 'f.eks. USA, DE, FR';

  @override
  String get adminGeneralLibraryScanConcurrency =>
      'Biblioteksscanning samtidighed';

  @override
  String get adminGeneralImageEncodingLimit =>
      'Grænse for kodning af parallelle billeder';

  @override
  String get adminUnknownError => 'Ukendt fejl';

  @override
  String get adminBrowse => 'Gennemse';

  @override
  String get adminCloseBrowser => 'Luk browseren';

  @override
  String get adminNetworkingTitle => 'Netværk';

  @override
  String get adminNetworkingRestartWarning =>
      'Ændringer af netværksindstillinger kan kræve en genstart af serveren.';

  @override
  String get adminNetworkingEnableHttps => 'Aktiver HTTPS';

  @override
  String get adminNetworkingAddressHint => 'f.eks. 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'Kendte fuldmagter';

  @override
  String get adminNetworkingProxyHint => 'f.eks. 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'Hvidliste';

  @override
  String get adminNetworkingBlacklist => 'Sortliste';

  @override
  String get adminNetworkingAddEntry => 'Tilføj post';

  @override
  String get adminBrandingTitle => 'Branding';

  @override
  String get adminBrandingLoginDisclaimer => 'Login ansvarsfraskrivelse';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'HTML vist under login-formularen';

  @override
  String get adminBrandingCustomCss => 'Brugerdefineret CSS';

  @override
  String get adminBrandingCustomCssHint =>
      'Brugerdefineret CSS anvendt på webgrænsefladen';

  @override
  String get adminBrandingEnableSplash => 'Aktiver splash screen';

  @override
  String get adminBrandingSplashUpload => 'Upload billede';

  @override
  String get adminBrandingSplashUploaded => 'Velkomstskærmen er opdateret';

  @override
  String get adminBrandingSplashUploadFailed =>
      'Velkomstskærmen kunne ikke uploades';

  @override
  String get adminBrandingSplashDeleted => 'Velkomstskærmen er fjernet';

  @override
  String get adminBrandingNoSplash => 'Ingen tilpasset velkomstskærm';

  @override
  String get adminPlaybackHwAccel => 'Hardwareacceleration';

  @override
  String get adminPlaybackHwAccelLabel => 'Hardwareacceleration';

  @override
  String get adminPlaybackEnableHwEncoding => 'Aktiver hardwarekodning';

  @override
  String get adminPlaybackQsvDevice => 'QSV-enhed';

  @override
  String get adminPlaybackEnhancedNvdec => 'Aktivér forbedret NVDEC-dekoder';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'Foretræk systemets oprindelige hardwaredekoder';

  @override
  String get adminPlaybackColorDepth10Hevc => '10-bit HEVC-dekodning';

  @override
  String get adminPlaybackColorDepth10Vp9 => '10-bit VP9-dekodning';

  @override
  String get adminPlaybackColorDepth10HevcRext =>
      'HEVC RExt 8/10-bit-dekodning';

  @override
  String get adminPlaybackColorDepth12HevcRext => 'HEVC RExt 12-bit-dekodning';

  @override
  String get adminPlaybackHwEncodingSection => 'Hardwarekodning';

  @override
  String get adminPlaybackAllowHevcEncoding => 'Tillad HEVC-kodning';

  @override
  String get adminPlaybackAllowAv1Encoding => 'Tillad AV1-kodning';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Aktivér Intels strømbesparende H.264-encoder';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Aktivér Intels strømbesparende HEVC-encoder';

  @override
  String get adminPlaybackToneMapping => 'Tone mapping';

  @override
  String get adminPlaybackEnableTonemapping => 'Aktivér tone mapping';

  @override
  String get adminPlaybackEnableVppTonemapping => 'Aktivér VPP-tone mapping';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'Aktivér VideoToolbox-tone mapping';

  @override
  String get adminPlaybackTonemappingAlgorithm => 'Algoritme til tone mapping';

  @override
  String get adminPlaybackTonemappingMode => 'Tilstand for tone mapping';

  @override
  String get adminPlaybackTonemappingRange => 'Område for tone mapping';

  @override
  String get adminPlaybackTonemappingDesat => 'Afmætning ved tone mapping';

  @override
  String get adminPlaybackTonemappingPeak => 'Spidsværdi for tone mapping';

  @override
  String get adminPlaybackTonemappingParam => 'Parameter for tone mapping';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'Lysstyrke for VPP-tone mapping';

  @override
  String get adminPlaybackVppTonemappingContrast =>
      'Kontrast for VPP-tone mapping';

  @override
  String get adminPlaybackEncoderPreset => 'Forudindstilling for encoder';

  @override
  String get adminPlaybackH264Crf => 'CRF for H.264-kodning';

  @override
  String get adminPlaybackH265Crf => 'CRF for H.265-kodning (HEVC)';

  @override
  String get adminPlaybackDeinterlaceMethod => 'Deinterlacing-metode';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'Fordobl billedhastigheden ved deinterlacing';

  @override
  String get adminPlaybackAudioSection => 'Lyd';

  @override
  String get adminPlaybackEnableAudioVbr => 'Aktivér VBR-kodning af lyd';

  @override
  String get adminPlaybackDownmixBoost => 'Forstærkning ved downmix af lyd';

  @override
  String get adminPlaybackDownmixAlgorithm => 'Algoritme til stereo-downmix';

  @override
  String get adminPlaybackMaxMuxingQueue => 'Maksimal størrelse på muxing-kø';

  @override
  String get adminPlaybackAutoOption => 'Auto';

  @override
  String get adminPlaybackEncoding => 'Kodning';

  @override
  String get adminPlaybackEncodingThreads => 'Kodning af tråde';

  @override
  String get adminPlaybackFallbackFont => 'Aktiver reserveskrifttype';

  @override
  String get adminPlaybackFallbackFontPath => 'Alternativ skrifttypesti';

  @override
  String get adminPlaybackStreaming => 'Streaming';

  @override
  String get adminResumeVideo => 'Video';

  @override
  String get adminResumeAudiobooks => 'Lydbøger';

  @override
  String get adminStreamingBitrateLimit =>
      'Ekstern klientbithastighedsgrænse (Mbps)';

  @override
  String get adminStreamingBitrateLimitHint =>
      'Lad være tom eller 0 for ubegrænset';

  @override
  String get adminTrickplayHwAccel => 'Aktiver hardwareacceleration';

  @override
  String get adminTrickplayHwEncoding => 'Aktiver hardwarekodning';

  @override
  String get adminTrickplayKeyFrameOnly => 'Aktiver kun udtræk af nøgleramme';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle =>
      'Hurtigere men lavere nøjagtighed';

  @override
  String get adminTrickplayNonBlocking => 'Ikke-blokerende';

  @override
  String get adminTrickplayBlocking => 'Blokering';

  @override
  String get adminTrickplayPriorityHigh => 'Høj';

  @override
  String get adminTrickplayPriorityAboveNormal => 'Over Normal';

  @override
  String get adminTrickplayPriorityNormal => 'Normal';

  @override
  String get adminTrickplayPriorityBelowNormal => 'Under Normal';

  @override
  String get adminTrickplayPriorityIdle => 'Ledig';

  @override
  String get adminTrickplayImageSettings => 'Billedindstillinger';

  @override
  String get adminTrickplayInterval => 'Interval (ms)';

  @override
  String get adminTrickplayIntervalSubtitle =>
      'Hvor ofte skal man fange billeder';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'Kommaseparerede pixelbredder (f.eks. 320)';

  @override
  String get adminTrickplayQuality => 'Kvalitet';

  @override
  String get adminTrickplayQScale => 'Kvalitets skala';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'Lavere værdier = bedre kvalitet, større filer';

  @override
  String get adminTrickplayJpegQuality => 'JPEG kvalitet';

  @override
  String get adminTrickplayProcessing => 'Forarbejdning';

  @override
  String get adminTasksEmpty => 'Ingen planlagte opgaver fundet';

  @override
  String get adminTasksNoFilterMatch =>
      'Ingen opgaver matcher det aktuelle filter';

  @override
  String get adminTaskCancelling => 'Annullerer...';

  @override
  String get adminTaskRunning => 'Kører...';

  @override
  String get adminTaskNeverRun => 'Løb aldrig';

  @override
  String get adminTaskStop => 'Stop';

  @override
  String get adminRunningTasks => 'Kørende opgaver';

  @override
  String get adminTaskRun => 'Løbe';

  @override
  String get adminTaskDetailLastExecution => 'Sidste henrettelse';

  @override
  String get adminTaskDetailStarted => 'Startede';

  @override
  String get adminTaskDetailEnded => 'Afsluttet';

  @override
  String get adminTaskDetailDuration => 'Varighed';

  @override
  String get adminTaskDetailErrorLabel => 'Fejl:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'Dagligt på $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'Hver $day på $time';
  }

  @override
  String get adminTaskTriggerStartup => 'Ved opstart af applikation';

  @override
  String get adminTaskTriggerTypeDaily => 'Daglig';

  @override
  String get adminTaskTriggerTypeWeekly => 'Ugentlig';

  @override
  String get adminTaskTriggerTypeInterval => 'På et interval';

  @override
  String get adminTaskTriggerIntervalLabel => 'Interval';

  @override
  String get adminTaskTriggerEveryHour => 'Hver time';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count timer',
      one: '1 time',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'Tid';

  @override
  String get adminActivityJustNow => 'Lige nu';

  @override
  String get adminActivityLastHour => 'Sidste time';

  @override
  String get adminActivityToday => 'I dag';

  @override
  String get adminActivityYesterday => 'I går';

  @override
  String get adminActivityOlder => 'Ældre';

  @override
  String adminActivityDaysAgo(int days) {
    return '${days}d siden';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return '${hours}h siden';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return '${minutes}m siden';
  }

  @override
  String get adminActivityNow => 'nu';

  @override
  String adminActivityMinutesShort(int minutes) {
    return '${minutes}m';
  }

  @override
  String adminActivityHoursShort(int hours) {
    return '${hours}t';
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
      'Konfigurer generering af trickplay-billeder til miniaturebilleder for søgeeksempler.';

  @override
  String get adminNetworkingPublicHttpsPort => 'Offentlig HTTPS-port';

  @override
  String get adminNetworkingBaseUrl => 'Basis URL';

  @override
  String get adminNetworkingBaseUrlHint => 'f.eks. /jellyfin';

  @override
  String get adminNetworkingPublicHttpPort => 'Offentlig HTTP-port';

  @override
  String get adminNetworkingRequireHttps => 'Kræv HTTPS';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'Omdiriger alle fjernforespørgsler til HTTPS. Har ingen effekt, hvis serveren ikke har et gyldigt certifikat.';

  @override
  String get adminNetworkingCertPassword => 'Adgangskode til certifikat';

  @override
  String get adminNetworkingEnableIpv4 => 'Aktivér IPv4';

  @override
  String get adminNetworkingEnableIpv6 => 'Aktivér IPv6';

  @override
  String get adminNetworkingLocalSubnets => 'LAN-netværk';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'Eksternt IP-filter';

  @override
  String get adminPlaybackVaapiDevice => 'VA-API enhed';

  @override
  String get adminPlaybackAutomatic => '0 = automatisk';

  @override
  String get adminPlaybackTranscodeTempPath => 'Transkodning af temp sti';

  @override
  String get adminPlaybackSegmentDeletion => 'Tillad sletning af segmenter';

  @override
  String get adminPlaybackSegmentKeep => 'Segmenthold (sekunder)';

  @override
  String get adminPlaybackThrottleBuffering => 'Gasspjældbuffring';

  @override
  String get adminPlaybackThrottleDelay =>
      'Forsinkelse for throttling (sekunder)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'Tillad udtrækning af undertekster undervejs';

  @override
  String get adminResumeMinPct => 'Minimum cv-procent';

  @override
  String get adminResumeMinPctSubtitle =>
      'Indhold skal afspilles over denne procentdel for at gemme fremskridt';

  @override
  String get adminResumeMaxPct => 'Maksimal genoptagelsesprocent';

  @override
  String get adminResumeMaxPctSubtitle =>
      'Indhold betragtes som fuldt afspillet efter denne procentdel';

  @override
  String get adminResumeMinDuration =>
      'Minimum genoptagelsesvarighed (sekunder)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'Elementer, der er kortere end dette, kan ikke genoptages';

  @override
  String get adminTrickplayScanBehavior => 'Scan adfærd';

  @override
  String get adminTrickplayProcessPriority => 'Procesprioritet';

  @override
  String get adminTrickplayTileWidth => 'Flisebredde';

  @override
  String get adminTrickplayTileHeight => 'Flisehøjde';

  @override
  String get adminTrickplayProcessThreads => 'Bearbejd tråde';

  @override
  String get adminTrickplayWidthResolutions => 'Bredde opløsninger';

  @override
  String get adminMetadataDefault => 'Misligholdelse';

  @override
  String get adminMetadataContentTypeUpdated => 'Indholdstype opdateret';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'Kunne ikke opdatere indholdstypen: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold =>
      'Tærskel for langsom respons (ms)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'Aktivér advarsler om langsomme svar';

  @override
  String get adminGeneralQuickConnect => 'Aktivér Quick Connect';

  @override
  String get adminGeneralSectionServer => 'Server';

  @override
  String get adminGeneralSectionMetadata => 'Metadata';

  @override
  String get adminGeneralSectionPaths => 'Stier';

  @override
  String get adminGeneralSectionPerformance => 'Ydeevne';

  @override
  String get adminGeneralCachePath => 'Cache-sti';

  @override
  String get adminGeneralMetadataPath => 'Metadatasti';

  @override
  String get adminGeneralServerName => 'Servernavn';

  @override
  String get adminGeneralDisplayLanguage => 'Foretrukket visningssprog';

  @override
  String get adminSettingsLoadFailed => 'Indstillingerne kunne ikke indlæses';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'Kunne ikke opdatere tilknytninger: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'Tidsgrænse: $duration';
  }

  @override
  String get folders => 'Mapper';

  @override
  String get libraries => 'Biblioteker';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay deaktiveret';

  @override
  String get syncPlayDisabledMessage =>
      'Aktiver SyncPlay i Indstillinger for at bruge synkroniseret afspilning.';

  @override
  String get syncPlayServerUnsupportedTitle => 'Serveren understøttes ikke';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'SyncPlay kræver en Jellyfin-server. Den aktuelle server understøtter det ikke.';

  @override
  String get syncPlayGroupFallbackName => 'SyncPlay gruppe';

  @override
  String get syncPlayGroupTooltip => 'SyncPlay gruppe';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# deltagere',
      one: '# deltager',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'Ignorer vent';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'Hold ikke gruppen oppe, mens denne enhed buffer';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'Fortsæt lokalt uden at vente på langsomme medlemmer';

  @override
  String get syncPlayRepeat => 'Gentage';

  @override
  String get syncPlayRepeatSubtitle => 'Gentag ét element eller hele køen';

  @override
  String get syncPlayRepeatOne => 'En';

  @override
  String get syncPlayShuffleSubtitle =>
      'Afspil køen i rækkefølge eller blandet';

  @override
  String get syncPlayShuffleModeShuffled => 'Blandet';

  @override
  String get syncPlayShuffleModeSorted => 'Sorteret';

  @override
  String get syncPlayParticipantYou => 'Dig';

  @override
  String syncPlayGroupSubtitle(String participants, String detail) {
    return '$participants · $detail';
  }

  @override
  String get syncPlayNothingQueued => 'intet i kø endnu';

  @override
  String get syncPlayOthersCanJoinHint =>
      'Andre kan deltage fra deres SyncPlay-skærm, så længe denne gruppe findes.';

  @override
  String get syncPlaySyncCurrentQueue =>
      'Synkroniser den aktuelle afspilningskø';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'Udskift gruppekøen med det, der spiller lokalt';

  @override
  String get syncPlayLeaveGroup => 'Forlad gruppen';

  @override
  String get syncPlayGroupQueue => 'Gruppekø';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'Vare $index';
  }

  @override
  String get syncPlayPlayNow => 'Spil nu';

  @override
  String get syncPlayCreateNewGroup => 'Opret en ny gruppe';

  @override
  String get syncPlayCreateGroupSubtitle => 'Se sammen med alle, der deltager';

  @override
  String get syncPlayGroupName => 'Gruppenavn';

  @override
  String get syncPlayDefaultGroupName => 'Min SyncPlay-gruppe';

  @override
  String get syncPlayCreateGroup => 'Opret gruppe';

  @override
  String get syncPlayAvailableGroups => 'Tilgængelige grupper';

  @override
  String syncPlayAvailableGroupsCount(int count) {
    return 'Tilgængelige grupper · $count';
  }

  @override
  String get syncPlayNoGroupsAvailable => 'Ingen tilgængelige grupper';

  @override
  String get syncPlayNoGroupsAvailableHint =>
      'Grupper, som andre opretter på denne server, vises her.';

  @override
  String get syncPlayJoinGroupQuestion => 'Vil du deltage i SyncPlay-gruppen?';

  @override
  String get syncPlayJoinGroupWarning =>
      'Tilmelding til en SyncPlay-gruppe kan erstatte din nuværende afspilningskø. Fortsætte?';

  @override
  String get syncPlayJoinReplacesQueueNote =>
      'Hvis du deltager i en gruppe, kan din nuværende afspilningskø blive erstattet.';

  @override
  String get syncPlayJoin => 'Deltag';

  @override
  String get syncPlayStateIdle => 'Ledig';

  @override
  String get syncPlayStateWaiting => 'Venter';

  @override
  String get syncPlayStatePaused => 'Pause';

  @override
  String get syncPlayStatePlaying => 'Spiller';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName sluttede sig til SyncPlay-gruppen';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName venstre SyncPlay gruppen';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'SyncPlay-adgang nægtet';

  @override
  String get syncPlayAccessDeniedMessage =>
      'Du har ikke adgang til et eller flere elementer i denne SyncPlay-gruppe. Bed gruppeejeren om at bekræfte bibliotekstilladelser eller vælge en anden kø.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'Synkroniserer afspilning til $groupName';
  }

  @override
  String get voiceSearchUnavailable => 'Stemmesøgning er ikke tilgængelig.';

  @override
  String get dolbyVisionDirectPlayFailedTitle =>
      'Dolby Vision Direct Play mislykkedes';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'Direkte afspilning kunne ikke starte for denne Dolby Vision-stream. Prøv igen at bruge servertranscode?';

  @override
  String get retryWithTranscode => 'Prøv igen med omkodning';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Vision understøttes ikke';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'Denne enhed kan ikke afkode Dolby Vision-indhold direkte. Brug HDR10 fallback eller anmod om serveromkodning.';

  @override
  String get rememberMyChoice => 'Husk mit valg';

  @override
  String get playHdr10Fallback => 'Afspil HDR10 fallback';

  @override
  String get requestTranscode => 'Anmod om omkodning';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# rækker fundet',
      one: '# række fundet',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Se alle';

  @override
  String get noItems => 'Ingen varer';

  @override
  String get switchUser => 'Skift bruger';

  @override
  String get remoteControl => 'Fjernbetjening';

  @override
  String get mediaBarLoading => 'Indlæser mediebjælke...';

  @override
  String get mediaBarError => 'Mediebjælken kunne ikke indlæses';

  @override
  String get offlineServerUnavailable =>
      'Forbundet til internettet, men den aktuelle server er ikke tilgængelig.';

  @override
  String get offlineNoInternet =>
      'Du er offline. Kun downloadet indhold er tilgængeligt.';

  @override
  String get offlineFileNotAvailable => 'Filen er ikke tilgængelig';

  @override
  String get offlineSwitchServer => 'Skift server';

  @override
  String get offlineSavedMedia => 'Gemte medier';

  @override
  String get offlineBannerTitle => 'Du er offline';

  @override
  String get offlineBannerSubtitle => 'Viser dine downloads';

  @override
  String get serverUnreachableBannerTitle =>
      'Kan ikke få forbindelse til din server';

  @override
  String get serverUnreachableBannerSubtitle =>
      'Afspiller fra downloads, indtil den er tilbage';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'Fjernafspilning';

  @override
  String castControlFailed(String error) {
    return 'Cast-kontrol mislykkedes: $error';
  }

  @override
  String castKindControls(String kind) {
    return '$kind Betjeningselementer';
  }

  @override
  String get castDeviceVolume => 'Enhedsvolumen';

  @override
  String get castVolumeUnavailable => 'Ikke tilgængelig';

  @override
  String castStopKind(String kind) {
    return 'Stop $kind';
  }

  @override
  String get audioLabel => 'Lyd';

  @override
  String get subtitlesLabel => 'Undertekster';

  @override
  String get pinConfirmTitle => 'Bekræft PIN-kode';

  @override
  String get pinSetTitle => 'Indstil pinkode';

  @override
  String get pinEnterTitle => 'Indtast PIN-kode';

  @override
  String get pinReenterToConfirm => 'Indtast din PIN-kode igen for at bekræfte';

  @override
  String pinEnterNDigit(int length) {
    return 'Indtast en $length-cifret pinkode';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'Indtast din $length-cifrede pinkode';
  }

  @override
  String get kidsMode => 'Børnetilstand';

  @override
  String get kidsModeSubtitle =>
      'Gør appen enklere og kræv PIN-kode for at forlade tilstanden';

  @override
  String get kidsModeExit => 'Forlad børnetilstand';

  @override
  String get kidsModeExitSubtitle =>
      'Indtast din PIN-kode for at gendanne hele appen';

  @override
  String get kidsModeNoPin =>
      'Der er ingen PIN-kode til Børnetilstand på denne enhed, så Børnetilstand forbliver slået til. Du kan slå den fra ved at rydde appens data.';

  @override
  String get kidsShowsTitle => 'Mine serier';

  @override
  String get kidsShowsSayIt => 'Sig det';

  @override
  String get kidsShowsSpellIt => 'Stav det';

  @override
  String get kidsShowsEmpty => 'Ingen serier her endnu';

  @override
  String get kidsSpellPickLetter => 'Vælg et bogstav';

  @override
  String kidsSpellNoMatch(String letters) {
    return 'Der er ikke noget, der hedder „$letters“';
  }

  @override
  String get kidsSpellTryAnother =>
      'Prøv et andet bogstav eller vælg en af dem her';

  @override
  String get kidsMoviesTitle => 'Mine film';

  @override
  String get kidsMoviesEmpty => 'Ingen film her endnu';

  @override
  String get kidsGamesTitle => 'Mine spil';

  @override
  String get kidsGamesEmpty => 'Ingen spil her endnu';

  @override
  String kidsHomeGreeting(String name) {
    return 'Hej $name!';
  }

  @override
  String kidsModeAsk(String names) {
    return 'Spørg $names';
  }

  @override
  String get kidsModeAskSubtitle =>
      'Sender dem en besked om at slå Børnetilstand fra';

  @override
  String kidsModeAskOr(String first, String last) {
    return '$first eller $last';
  }

  @override
  String kidsModeAskWaiting(String names) {
    return 'Venter på svar fra $names';
  }

  @override
  String kidsModeAskYes(String title) {
    return '$title sagde ja';
  }

  @override
  String kidsModeAskNo(String title) {
    return '$title sagde „ikke lige nu“';
  }

  @override
  String get kidsModeAskEnded => 'Ingen svarede. Du kan spørge igen senere.';

  @override
  String get kidsModeAskFailed => 'Beskeden nåede ikke frem. Prøv igen.';

  @override
  String kidsAskTitle(String name) {
    return '$name vil forlade børnetilstand';
  }

  @override
  String kidsAskBody(String name) {
    return 'Hvis du godkender, slås børnetilstand fra på den enhed, som $name bruger.';
  }

  @override
  String kidsAskApproved(String name) {
    return 'Børnetilstand slås fra for $name';
  }

  @override
  String kidsAskDenied(String name) {
    return 'Børnetilstand forbliver slået til for $name';
  }

  @override
  String kidsAskAlreadyAnswered(String title) {
    return '$title har allerede svaret';
  }

  @override
  String get kidsAskGone => 'Denne forespørgsel er afsluttet';

  @override
  String get kidsAskInKidsMode =>
      'Denne enhed er i børnetilstand, så en voksen skal svare på sin egen enhed.';

  @override
  String kidsModePinToSwitchUser(String name) {
    return 'Indtast PIN-koden til børnetilstand for at skifte til $name';
  }

  @override
  String get kidsPlayerWords => 'Ord på skærmen';

  @override
  String get kidsPlayerAlmostDone => 'Næsten færdig!';

  @override
  String get pinIncorrect => 'Forkert pinkode';

  @override
  String pinTryAgainIn(String wait) {
    return 'For mange forsøg. Prøv igen om $wait.';
  }

  @override
  String get pinMismatch => 'PIN-koder stemmer ikke overens';

  @override
  String get pinForgot => 'Har du glemt PIN-koden?';

  @override
  String get pinClear => 'Ryd';

  @override
  String get pinBackspace => 'Tilbagetast';

  @override
  String get quickConnectAuthorized => 'Quick Connect-anmodning godkendt.';

  @override
  String get quickConnectInvalidOrExpired =>
      'Quick Connect-koden er ugyldig eller udløbet.';

  @override
  String get quickConnectNotSupported =>
      'Quick Connect understøttes ikke på denne server.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Kunne ikke godkende Quick Connect-koden.';

  @override
  String get quickConnectDisabled =>
      'Quick Connect er deaktiveret på denne server.';

  @override
  String get quickConnectForbidden =>
      'Din konto kan ikke godkende denne Quick Connect-anmodning.';

  @override
  String get quickConnectNotFound =>
      'Quick Connect-koden blev ikke fundet. Prøv en ny kode.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Quick Connect mislykkedes: $message';
  }

  @override
  String get quickConnectEnterCode => 'Indtast kode';

  @override
  String get quickConnectAuthorize => 'Bemyndige';

  @override
  String remoteCommandFailed(String error) {
    return 'Kommando mislykkedes: $error';
  }

  @override
  String get remoteControlTitle => 'Fjernbetjening';

  @override
  String get remoteFailedToLoadSessions => 'Kunne ikke indlæse sessioner';

  @override
  String get remoteNoSessions => 'Ingen kontrollerbare sessioner';

  @override
  String get remoteStartPlayback => 'Start afspilning på en anden enhed';

  @override
  String get unknownUser => 'Ukendt';

  @override
  String get unknownItem => 'Ukendt';

  @override
  String get remoteNothingPlaying => 'Der spilles ikke noget i denne session';

  @override
  String get castingStarted => 'Casting startede på valgt enhed';

  @override
  String castingFailed(String error) {
    return 'Kunne ikke starte casting: $error';
  }

  @override
  String get noRemoteDevices => 'Ingen tilgængelige fjernafspilningsenheder.';

  @override
  String get noRemoteDevicesIos =>
      'Ingen tilgængelige fjernafspilningsenheder.\n\nPå iOS kan AirPlay-mål være utilgængelige i simulatoren.';

  @override
  String get trackActionPlayNext => 'Spil Næste';

  @override
  String get trackActionViewDetails => 'Se detaljer';

  @override
  String get trackActionAddToQueue => 'Tilføj til kø';

  @override
  String get trackActionAddToPlaylist => 'Tilføj til afspilningsliste';

  @override
  String get trackActionCancelDownload => 'Annuller download';

  @override
  String get trackActionDeleteFromPlaylist => 'Slet fra afspilningsliste';

  @override
  String get trackActionMoveUp => 'Flyt op';

  @override
  String get trackActionMoveDown => 'Flyt ned';

  @override
  String get trackActionRemoveFromFavorites => 'Fjern fra favoritter';

  @override
  String get trackActionAddToFavorites => 'Føj til favoritter';

  @override
  String get trackActionGoToAlbum => 'Gå til Album';

  @override
  String get trackActionGoToArtist => 'Gå til kunstner';

  @override
  String trackActionDownloading(String name) {
    return 'Downloader $name...';
  }

  @override
  String get trackActionDeletedFile => 'Slettet downloadet fil';

  @override
  String get trackActionDeleteFileFailed =>
      'Den downloadede fil kunne ikke slettes';

  @override
  String get shuffleBy => 'Bland ved';

  @override
  String get shuffleLibrary => 'Bibliotek';

  @override
  String get shuffleGenre => 'Genre';

  @override
  String get posterDisplayTitle => 'Vise';

  @override
  String get posterImageType => 'Billedtype';

  @override
  String get imageTypePoster => 'Plakat';

  @override
  String get imageTypeThumbnail => 'Miniaturebillede';

  @override
  String get imageTypeBanner => 'Banner';

  @override
  String get playlistAddFailed => 'Kunne ikke føje til afspilningslisten';

  @override
  String get playlistCreateFailed => 'Kunne ikke oprette afspilningsliste';

  @override
  String get playlistNew => 'Ny afspilningsliste';

  @override
  String get playlistCreate => 'Skabe';

  @override
  String get playlistCreateNew => 'Opret ny afspilningsliste';

  @override
  String get playlistNoneFound => 'Ingen afspilningslister fundet';

  @override
  String get addToPlaylist => 'Tilføj til afspilningsliste';

  @override
  String get removeFromPlaylist => 'Fjern fra afspilningsliste';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return 'Fjern $item fra $playlist?';
  }

  @override
  String get removeFromPlaylistFailed =>
      'Kunne ikke fjerne fra afspilningslisten';

  @override
  String get lyricsNotAvailable => 'Ingen tilgængelige sangtekster';

  @override
  String get upNext => 'Næste';

  @override
  String get playNext => 'Spil Næste';

  @override
  String get stillWatchingContent =>
      'Afspilningen er blevet sat på pause. Ser du stadig?';

  @override
  String get stillWatchingStop => 'Stop';

  @override
  String get stillWatchingContinue => 'Fortsætte';

  @override
  String skipSegment(String segment) {
    return 'Spring over $segment';
  }

  @override
  String get liveTv => 'Live tv';

  @override
  String get continueWatchingAndNextUp => 'Fortsæt med at se og næste gang';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'Downloader $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return 'Downloader $fileName';
  }

  @override
  String get nextEpisode => 'Næste afsnit';

  @override
  String get moreFromThisSeason => 'Mere fra denne sæson';

  @override
  String get playerTooltipPlaybackSpeed => 'Afspilningshastighed';

  @override
  String get playerTooltipCastControls => 'Cast-kontroller';

  @override
  String get playerTooltipPlaybackQuality => 'Bitrate';

  @override
  String get playerTooltipEnterFullscreen => 'Indtast fuldskærm';

  @override
  String get playerTooltipExitFullscreen => 'Afslut fuldskærm';

  @override
  String get playerTooltipFloatOnTop => 'Flyde ovenpå';

  @override
  String get playerTooltipExitFloatOnTop => 'Deaktiver flyder ovenpå';

  @override
  String get playerTooltipPictureInPicture => 'Billede-i-billede';

  @override
  String get playerTooltipExitPictureInPicture => 'Afslut billede-i-billede';

  @override
  String get playerPlayingInPictureInPicture => 'Afspiller i billede-i-billede';

  @override
  String get playerTooltipLockLandscape => 'Lås landskab';

  @override
  String get playerTooltipUnlockOrientation => 'Tillad rotation';

  @override
  String get playerTooltipPrevious => 'Forrige';

  @override
  String get playerTooltipSeekBack => 'Søg tilbage';

  @override
  String get playerTooltipSeekForward => 'Søg frem';

  @override
  String get playerTooltipMinimize => 'Minimer afspiller';

  @override
  String get miniPlayerOpenPlayer => 'Åbn afspiller';

  @override
  String get contextMenuMarkWatched => 'Marker som set';

  @override
  String get contextMenuMarkUnwatched => 'Markér som uovervåget';

  @override
  String get contextMenuAddToFavorites => 'Føj til favoritter';

  @override
  String get contextMenuRemoveFromFavorites => 'Fjern fra favoritter';

  @override
  String get contextMenuGoToSeason => 'Gå til sæson';

  @override
  String get contextMenuGoToSeries => 'Gå til serie';

  @override
  String get contextMenuHideFromContinueWatching =>
      'Skjul fra Fortsæt med at se';

  @override
  String get contextMenuHideFromNextUp => 'Skjul fra Næste op';

  @override
  String get contextMenuAddToCollection => 'Tilføj til samling';

  @override
  String get contextMenuRemoveFromCollection => 'Fjern fra samling';

  @override
  String removeFromCollectionConfirm(String item, String collection) {
    return 'Vil du fjerne $item fra $collection? Elementet forbliver i dit bibliotek.';
  }

  @override
  String get removeFromCollectionFailed => 'Kunne ikke fjerne fra samlingen';

  @override
  String get settingsAdministrationSubtitle =>
      'Få adgang til serveradministrationspanelet';

  @override
  String get settingsDynamicContent => 'Dynamisk indhold';

  @override
  String get settingsDynamicContentSubtitle =>
      'Media Bar og visuelle overlejringer';

  @override
  String get settingsAboutSubtitle =>
      'Appversion, juridiske oplysninger og kreditter';

  @override
  String get settingsSortServersBy => 'Sorter servere efter';

  @override
  String get settingsLastUsed => 'Sidst brugt';

  @override
  String get settingsAlphabetical => 'Alfabetisk';

  @override
  String get settingsAllowSelfSignedCerts =>
      'Tillad selvsignerede certifikater';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'Stol på servere, der bruger selvsignerede TLS-certifikater eller certifikater fra en privat CA. Aktivér kun for servere, du selv kontrollerer. Dette deaktiverer certifikatvalidering for alle forbindelser.';

  @override
  String get untrustedServerCertificate =>
      'Denne servers certifikat er ikke betroet. Hvis det er din egen server, og den bruger et selvsigneret eller privat certifikat, kan du tillade det her.';

  @override
  String get clientCertTitle => 'Klientcertifikat';

  @override
  String clientCertHost(String host) {
    return 'Certifikat til $host';
  }

  @override
  String get clientCertChooseFile => 'Vælg fil';

  @override
  String get clientCertPassword => 'Adgangskode til certifikat';

  @override
  String get clientCertStartUpload => 'Send fra telefon';

  @override
  String get clientCertUploadHint =>
      'Scan denne kode med din telefon, eller åbn adressen i telefonens browser, vælg derefter filen, og indtast dens adgangskode.';

  @override
  String get clientCertStopUpload => 'Stop med at vente';

  @override
  String get clientCertNoFileData => 'Filen kunne ikke læses. Prøv igen.';

  @override
  String get clientCertPickFailed => 'Filvælgeren kunne ikke åbnes.';

  @override
  String get clientCertUploadFailed =>
      'Uploadsiden kunne ikke startes. Prøv igen.';

  @override
  String get clientCertNoSecureStorage =>
      'Denne enhed har intet sikkert lager, så certifikatet kan ikke gemmes. På Linux skal du installere libsecret og prøve igen.';

  @override
  String get clientCertDecodeFailed =>
      'Filen kunne ikke læses som et certifikat. Sørg for, at det er en .p12- eller .pfx-fil.';

  @override
  String get clientCertWrongPassword =>
      'Adgangskoden låser ikke dette certifikat op.';

  @override
  String get clientCertRequired =>
      'Denne server kræver et klientcertifikat (mTLS). Tilføj et til denne vært for at fortsætte.';

  @override
  String clientCertExpired(String date) {
    return 'Certifikatet til denne server udløb den $date. Erstat det for at fortsætte.';
  }

  @override
  String get clientCertAddButton => 'Tilføj klientcertifikat';

  @override
  String get settingsClientCertificates => 'Klientcertifikater';

  @override
  String get settingsClientCertificatesSubtitle =>
      'Certifikater, som denne app præsenterer for servere, der kræver et (mTLS)';

  @override
  String get clientCertSubject => 'Emne';

  @override
  String clientCertExpires(String date) {
    return 'Udløber $date';
  }

  @override
  String get clientCertReplace => 'Erstat';

  @override
  String get clientCertAdd => 'Tilføj certifikat';

  @override
  String get clientCertAddHostPrompt =>
      'Hvilken servervært kræver et certifikat?';

  @override
  String get itemBlockedByParentalControls => 'Dette er ikke tilgængeligt';

  @override
  String get blockedRatingsCeilingHint =>
      'Når du blokerer en aldersgrænse, blokeres alt med en højere aldersgrænse også.';

  @override
  String get blockedRatingsUnrankedSection => 'Blokerer kun sig selv';

  @override
  String get settingsHomePage => 'Hjemmeside';

  @override
  String get settingsTwentyFourHourClock => '24-timers ur';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Brug 24-timers tidsformatering, uanset hvor uret vises';

  @override
  String get settingsDateFormat => 'Datoformat';

  @override
  String get settingsDateFormatDescription =>
      'Vælg mellem måned-dag, dag-måned eller lokal standard for kalender- og udgivelsesdatoer';

  @override
  String get dateFormatSystem => 'Lokal standard';

  @override
  String get dateFormatMonthDay => 'Måned / dag (nov. 10)';

  @override
  String get dateFormatDayMonth => 'Dag / måned (10. nov.)';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'Vis blandeknappen i navigationslinjen';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'Vis genreknappen i navigationslinjen';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'Vis knappen Favoritter i navigationslinjen';

  @override
  String get settingsShowLiveTvButtonInNavigation =>
      'Vis knappen Live-tv i navigationslinjen, når serveren har et live-tv-bibliotek';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'Vis biblioteksknappen i navigationslinjen';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'Vis Seerr-knappen i navigationslinjen';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'Vis altid tekstetiketter i den øverste navigationslinje';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'Skift startsidesynlighed pr. bibliotek. Genstart Moonfin for at ændringerne træder i kraft.';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'Mediebar og lokale forhåndsvisninger';

  @override
  String get settingsVisualOverlays => 'Visuelle overlejringer';

  @override
  String get settingsSeasonalSurprise => 'Sæsonbestemt overraskelse';

  @override
  String get useNativeEmulator => 'Nativ emulering';

  @override
  String get useNativeEmulatorSubtitle =>
      'Kør spil med native kerner i stedet for EmulatorJS-webafspilleren';

  @override
  String get emulatorCores => 'Emulatorkerner';

  @override
  String get emulatorCoresSubtitle =>
      'Download systemer for at køre spil nativt';

  @override
  String get emulatorCoresDescription =>
      'Vælg, hvilke systemer der skal installeres. Kernerne leveres af libretro-projektet og lader spillene køre nativt i stedet for i en browservisning.';

  @override
  String get emulatorCoreDownloading => 'Henter';

  @override
  String get emulatorCoreUnavailable => 'Ikke tilgængelig til denne enhed';

  @override
  String get emulatorCoreDownloadFailed =>
      'Kernen kunne ikke downloades. Tjek din forbindelse, og prøv igen.';

  @override
  String emulatorCoreResetSettings(String system) {
    return 'Nulstil indstillinger for $system til standard';
  }

  @override
  String get emulatorCoreSettingsReset =>
      'Indstillingerne er nulstillet til standard.';

  @override
  String get emulatorCoreResetSettingsFailed =>
      'Indstillingerne kunne ikke nulstilles. Tjek din forbindelse, og prøv igen.';

  @override
  String get downloadedGames => 'Downloadede spil';

  @override
  String get downloadedGamesSubtitle => 'Frigør plads, der bruges af spilfiler';

  @override
  String get downloadedGamesDescription =>
      'Spil kopieres til denne enhed, før de spilles. Fjern dem, du er færdig med, for at frigøre plads. Gemmedata beholdes på serveren og slettes ikke.';

  @override
  String get downloadedGamesEmpty =>
      'Der er ikke downloadet nogen spil til denne enhed endnu.';

  @override
  String downloadedGamesTotal(int count, String size) {
    return '$count spil, $size';
  }

  @override
  String get removeAllDownloadedGames => 'Fjern alle';

  @override
  String removeDownloadedGameConfirm(String title) {
    return 'Fjern $title fra denne enhed? Det downloades igen næste gang, du spiller det.';
  }

  @override
  String get removeAllDownloadedGamesConfirm =>
      'Fjern alle downloadede spil fra denne enhed? De downloades igen næste gang, du spiller dem.';

  @override
  String get settingsHigh => 'Høj';

  @override
  String get settingsLow => 'Lav';

  @override
  String get settingsCustomPath => 'Brugerdefineret sti';

  @override
  String get settingsEnterDownloadFolderPath => 'Indtast download-mappestien';

  @override
  String get settingsConcurrentDownloads => 'Samtidige downloads';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'Maksimalt antal elementer at downloade på én gang.';

  @override
  String get settingsAppInfo => 'APPOPLYSNINGER';

  @override
  String get settingsReportAnIssue => 'Rapporter et problem';

  @override
  String get settingsReportAnIssueSubtitle => 'Åbn problemsporingen på GitHub';

  @override
  String get settingsJoinDiscord => 'Tilmeld dig Discord';

  @override
  String get settingsJoinDiscordSubtitle => 'Chat med fællesskabet';

  @override
  String get settingsJoinTheDiscord => 'Deltag i Discord';

  @override
  String get settingsSupportMoonfin => 'Støt Moonfin';

  @override
  String get settingsSupportMoonfinSubtitle =>
      'Doner en kop kaffe til udvikleren';

  @override
  String get settingsLegal => 'JURIDISK';

  @override
  String get settingsLicenses => 'Licenser';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'Open source-licensmeddelelser';

  @override
  String get settingsPrivacyPolicy => 'Privatlivspolitik';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Hvordan Moonfin håndterer dine data';

  @override
  String get settingsCheckForUpdates => 'Se efter opdateringer';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'Se efter den seneste Moonfin-udgivelse';

  @override
  String get settingsBoth => 'Begge';

  @override
  String get settingsShuffleContentTypeFilter => 'Bland indholdstypefilter';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'Muligheder for lydspor, behandling og passthrough';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'Automatisk afspilning og sekventering';

  @override
  String get settingsSyncplaySubtitle =>
      'Synkroniseringslogik til gruppesessioner';

  @override
  String get settingsSkipIntrosAndOutros => 'Springe introer og outros over?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return '$segment-segmenter';
  }

  @override
  String get settingsMediaSegmentCountdown => 'Nedtælling for mediesegment';

  @override
  String get settingsProgressBar => 'Statuslinje';

  @override
  String get settingsTimer => 'Timer';

  @override
  String get settingsNone => 'Ingen';

  @override
  String get settingsSkipButtonAutoHide =>
      'Skjul knappen „Spring over“ automatisk';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Skjul automatisk knappen til at springe intro og outro over efter et par sekunder.';

  @override
  String get settingsPromptUser => 'Spørg bruger';

  @override
  String get settingsSkip => 'Springe';

  @override
  String get settingsDoNothing => 'Gør ingenting';

  @override
  String get settingsMaxBitrateDescription =>
      'Begræns streaming-bithastigheden. Indhold over denne tærskel vil blive omkodet, så det passer.';

  @override
  String get settingsMaxResolutionDescription =>
      'Begræns den maksimale opløsning, som spilleren vil anmode om. Indhold i højere opløsning vil blive omkodet ned.';

  @override
  String get settingsPlayerZoomDescription =>
      'Hvordan video skal skaleres, så den passer til skærmen.';

  @override
  String get settingsPlaybackEngineAndroidTv => 'Afspilningsmotor (Android TV)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Vælg standardafspilningsmotoren på Android TV-enheder. Ændringer gælder for den næste afspilningssession.';

  @override
  String get settingsPlaybackEngineMedia3Recommended => 'Media3 (anbefales)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (forældet)';

  @override
  String get settingsRedetectDisplay => 'Registrer skærm igen';

  @override
  String get settingsRedetectDisplayDescription =>
      'Spørg tv\'et igen, hvilke HDR-formater det understøtter. Brug dette, hvis titler i Dolby Vision eller HDR10 bliver transkodet, efter at tv\'et eller receiveren blev tændt sent.';

  @override
  String get settingsDisplayIsSdr => 'Mit tv understøtter ikke HDR';

  @override
  String get settingsDisplayIsSdrDescription =>
      'Stop med at rapportere HDR-understøttelse for denne skærm. Brug kun dette, hvis registreringen bliver ved med at rapportere HDR, som dit tv faktisk ikke kan vise.';

  @override
  String settingsDisplayRedetected(String formats) {
    return 'Skærm registreret igen: $formats';
  }

  @override
  String get settingsDisplayNoHdrDetected => 'Ingen HDR-formater registreret';

  @override
  String get settingsDisplayMarkedSdr => 'Skærm gemt som SDR';

  @override
  String get settingsDolbyVisionFallback => 'Dolby Vision-reserve';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Adfærd for Dolby Vision-titler på enheder uden Dolby Vision-afkodning.';

  @override
  String get settingsAskEachTime => 'Spørg hver gang';

  @override
  String get settingsPreferHdr10Fallback => 'Foretrækker HDR10 fallback';

  @override
  String get settingsPreferServerTranscode => 'Foretrækker servertranskodning';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision Profile 7 Direkte afspilning';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Styrer, om Dolby Vision-profil 7-streams med forbedringslag skal dirigere afspilning.';

  @override
  String get settingsAutoAftkrtEnabled => 'Automatisk';

  @override
  String get settingsEnabledOnThisDevice => 'Aktiveret';

  @override
  String get settingsDisabledPreferTranscode => 'Fra';

  @override
  String get settingsResumeRewindDescription =>
      'Når du genoptager afspilningen (fra Fortsæt med at se eller en side med medieelementer), hvor mange sekunder skal der spoles tilbage?';

  @override
  String get settingsUnpauseRewindDescription =>
      'Når du genoptager afspilningen efter at have trykket på pauseknappen, hvor mange sekunder skal der så spoles tilbage?';

  @override
  String get settingsSkipBackLengthDescription =>
      'Hvor mange sekunder der skal springes tilbage efter at have trykket på tilbagespolingsknappen.';

  @override
  String get settingsOneSecond => '1 sekund';

  @override
  String get settingsThreeSeconds => '3 sekunder';

  @override
  String get settingsFortyFiveSeconds => '45 sekunder';

  @override
  String get settingsSixtySeconds => '60 sekunder';

  @override
  String get settingsSkipForwardLengthDescription =>
      'Hvor mange sekunder der skal springes frem efter at have trykket på hurtig frem-knappen.';

  @override
  String get settingsHideControlsAfter => 'Skjul kontrolelementer efter';

  @override
  String get settingsHideControlsAfterDescription =>
      'Hvor længe afspillerens betjeningselementer bliver på skærmen efter sidste knaptryk, berøring eller musebevægelse.';

  @override
  String get settingsHdrControlsDimming => 'Dæmp kontrolelementer i HDR';

  @override
  String get settingsHdrControlsDimmingDescription =>
      'Hvidt ser langt lysere ud ved siden af HDR-video, så afspillerens kontrolelementer dæmpes med dette niveau under afspilning.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'Bitstream AC3 til ekstern dekoder';

  @override
  String get settingsCinemaMode => 'Biograftilstand';

  @override
  String get settingsCinemaModeSubtitle => 'Spil trailere før en hovedfunktion';

  @override
  String get settingsCinemaModeEpisodes => 'Biograftilstand for afsnit';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Afspil også forfilm før tv-afsnit';

  @override
  String get settingsNextUpDisplayDescription =>
      'Udvidet viser et fuldt kort med episodeillustrationer og beskrivelse. Minimal viser en kompakt nedtællingsoverlejring. Deaktiveret skjuler prompten helt.';

  @override
  String get settingsShort => 'Kort';

  @override
  String get settingsLong => 'Lang';

  @override
  String get settingsVeryLong => 'Meget lang';

  @override
  String get settingsVideoStartDelay => 'Forsinket videostart';

  @override
  String settingsMillisecondsValue(int value) {
    return '$value ms';
  }

  @override
  String get settingsLiveTvDirect => 'Direkte direkte tv';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'Aktiver direkte afspilning til live-tv';

  @override
  String get settingsOpenGroups => 'Åbne grupper';

  @override
  String get settingsOpenGroupsSubtitle =>
      'Opret, deltag eller administrer SyncPlay-grupper';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay aktiveret';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'Aktiver gruppevisningsfunktioner';

  @override
  String get settingsSyncplayButton => 'SyncPlay-knap';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'Vis knappen SyncPlay på navigationslinjen';

  @override
  String get settingsSyncplayAdvancedCorrection => 'Avanceret korrektion';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'Aktiver finkornet synkroniseringslogik';

  @override
  String get settingsSyncplaySyncCorrection => 'Synkroniseringskorrektion';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'Juster automatisk afspilning for at forblive synkroniseret';

  @override
  String get settingsSyncplaySpeedToSync => 'Hastighed til synkronisering';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'Brug justering af afspilningshastighed til at synkronisere';

  @override
  String get settingsSyncplaySkipToSync => 'Spring til synkronisering';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'Brug søge til at synkronisere';

  @override
  String get settingsSyncplayMinimumSpeedDelay =>
      'Minimum hastighedsforsinkelse';

  @override
  String get settingsSyncplayMaximumSpeedDelay =>
      'Maksimal hastighedsforsinkelse';

  @override
  String get settingsSyncplaySpeedDuration => 'Hastighed Varighed';

  @override
  String get settingsSyncplayMinimumSkipDelay => 'Minimum Spring Delay';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay Ekstra Offset';

  @override
  String get onNow => 'På nu';

  @override
  String get collections => 'Samlinger';

  @override
  String get lastPlayed => 'Sidst spillet';

  @override
  String libraryNameWithServer(String libraryName, String serverName) {
    return '$libraryName ($serverName)';
  }

  @override
  String latestLibraryName(String libraryName) {
    return 'Seneste $libraryName';
  }

  @override
  String recentlyReleasedLibraryName(String libraryName) {
    return 'Nyligt udgivet i $libraryName';
  }

  @override
  String get autoplayNextEpisode => 'Autoplay næste afsnit';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'Afspil automatisk næste afsnit, når det er tilgængeligt.';

  @override
  String get skipSilenceTitle => 'Spring stilheden over';

  @override
  String get skipSilenceSubtitle =>
      'Spring automatisk tavse lydsegmenter over, når det understøttes af streamen.';

  @override
  String get allowExternalAudioEffectsTitle => 'Tillad eksterne lydeffekter';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'Tillad equalizer- og effektapps (f.eks. Wavelet) at knytte til Media3 afspilningssessioner.';

  @override
  String get disableTunnelingTitle => 'Deaktiver tunneling';

  @override
  String get disableTunnelingSubtitle =>
      'Tving ikke-tunneleret afspilning. Nyttig på enheder med tunnellyd/video-afbrydelser.';

  @override
  String get enableTunnelingTitle => 'Aktivér tunneling';

  @override
  String get enableTunnelingSubtitle =>
      'Avanceret. Sender lyd og video gennem en koblet hardwaresti. Slået fra som standard, fordi det giver udfald i lyd og video på nogle enheder.';

  @override
  String get mapDolbyVisionP7Title => 'Kort Dolby Vision profil 7 til HEVC';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'Afspil Dolby Vision profil 7-streams som HDR10-kompatibel HEVC på ikke-DV-enheder.';

  @override
  String get stripDolbyVisionHdr10PlusTitle =>
      'Afspil Dolby Vision med HDR10+ som HDR10+';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'Fjern Dolby Vision-laget fra videoer, der også har HDR10+. Slå dette til, hvis sådanne videoer afspilles med lyd, men sort skærm.';

  @override
  String get subtitlesUseEmbeddedStyles => 'Brug indlejrede undertekststile';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'Anvend farver, skrifttyper og positionering indlejret i undertekstsporet. Deaktiver for at bruge dine præferencer for billedtekststil i stedet.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'Brug indlejrede undertekstskriftstørrelser';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'Anvend tip til skriftstørrelse, der er indlejret i undertekstsporet. Deaktiver for at bruge undertekststørrelsen fra dine stilpræferencer.';

  @override
  String get showMediaDetailsOnLibraryPage => 'Vis mediedetaljer';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'Vis detaljer om det valgte emne øverst på bibliotekssider.';

  @override
  String get libraryCardTitles => 'Titler under plakater';

  @override
  String get libraryCardTitlesDescription =>
      'Vis hvert elements titel og detaljer under billedet i biblioteksgitteret.';

  @override
  String get useDetailedSubHeadings => 'Brug detaljerede underoverskrifter';

  @override
  String get useDetailedSubHeadingsDescription =>
      'Vis detaljeret eller minimal underrække på bibliotekssider.';

  @override
  String get savedThemesDeleteDialogTitle => 'Vil du slette gemt tema?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'Vil du fjerne \"$themeName\" fra denne enheds cache?';
  }

  @override
  String get themeStore => 'Temabutik';

  @override
  String get themeStoreSubtitle => 'Gennemse og gem temaer fra fællesskabet';

  @override
  String get themeStoreDescription =>
      'Gem et tema for at bruge det ligesom dine andre gemte temaer.';

  @override
  String get themeStoreEmpty => 'Der er ingen temaer tilgængelige lige nu.';

  @override
  String get themeStoreLoadFailed =>
      'Temabutikken kunne ikke indlæses. Tjek din forbindelse, og prøv igen.';

  @override
  String get themeStoreSave => 'Gem';

  @override
  String get themeStoreSaveAndApply => 'Gem og anvend';

  @override
  String get themeStoreSaved => 'Gemt';

  @override
  String get themeStoreInvalidMessage => 'Dette tema kunne ikke indlæses.';

  @override
  String get themeStoreNetworkErrorMessage =>
      'Kunne ikke downloade dette tema. Tjek din forbindelse, og prøv igen.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return '\"$themeName\" er gemt.';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return 'Slettet \"$themeName\" fra denne enhed.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return 'Kunne ikke slette \"$themeName\".';
  }

  @override
  String get savedThemesTitle => 'Gemte temaer';

  @override
  String get savedThemesEmpty =>
      'Der blev ikke fundet nogen gemte temaer for denne server.';

  @override
  String get savedThemesListDescription =>
      'Temaer fra din server og dem, du har gemt fra temabutikken. Kun temaer fra temabutikken kan slettes her.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • Aktiv i øjeblikket';
  }

  @override
  String get savedThemesDeleteTooltip => 'Slet gemt tema';

  @override
  String get savedThemesManageSubtitle =>
      'Administrer downloadede plugin-temaer på denne enhed';

  @override
  String get themePreview => 'Forhåndsvisning';

  @override
  String get themePreviewKeep => 'Holde';

  @override
  String get themePreviewRevert => 'Fortryd';

  @override
  String themeLayoutPromptTitle(String themeName) {
    return '$themeName har sit eget layout';
  }

  @override
  String themeLayoutPromptMessage(String settings) {
    return 'Vil du også bruge dets layout på denne enhed? Det ændrer: $settings.';
  }

  @override
  String get themeLayoutUse => 'Brug dets layout';

  @override
  String get themeLayoutKeepMine => 'Behold mine';

  @override
  String get themeLayoutRestore => 'Gendan mit tidligere layout';

  @override
  String get themeLayoutScreens => 'Layout til detaljeside';

  @override
  String get themeLayoutMediaBar => 'Layout til mediebjælke';

  @override
  String get themeScreenLayouts => 'Brug temaets layout';

  @override
  String themeMediaBarLayoutSubtitle(String themeName) {
    return '$themeName sætter medielinjen op på sin egen måde i stedet for tilstanden ovenfor';
  }

  @override
  String themeScreenLayoutsSubtitle(String themeName) {
    return '$themeName sætter denne side op på sin egen måde i stedet for stilen ovenfor';
  }

  @override
  String get themeEditor => 'Tema redaktør';

  @override
  String get themeEditorSubtitle => 'Åbn Moonfin Theme Editor i din browser';

  @override
  String get homeScreen => 'Startskærm';

  @override
  String get bottomBar => 'Nederste bjælke';

  @override
  String get homeRowsStyleClassic => 'Klassisk';

  @override
  String get homeRowsStyleModern => 'Moderne';

  @override
  String get homeRowsStyleCarousel => 'Karrusel';

  @override
  String get homeRowsSection => 'Hjemmerækker';

  @override
  String get rowsType => 'Rækketype';

  @override
  String get rowsTypeDescription =>
      'Classic beholder billedtype og infooverlejring pr. række. Moderne bruger portræt-til-bagtæppe rækker.';

  @override
  String get modernCardsOnMyMediaRow => 'Moderne kort i rækken Mine medier';

  @override
  String get modernCardsOnMyMediaRowDescription =>
      'Vis tilpasselige plakater, der udvider sig ved fokus. Deaktiver for altid at vise et liggende miniaturebillede.';

  @override
  String get homeRowsAllRows => 'Alle rækker';

  @override
  String get homeRowsAllRowsTypeDescription =>
      'Rækker, der er indstillet til „Følg alle rækker“, bruger dette';

  @override
  String get homeRowsAllRowsImageTypeDescription =>
      'Kortbillede for rækker, der er indstillet til „Følg alle rækker“';

  @override
  String get homeRowTypeCarouselDescription => 'Detaljepanel under rækken';

  @override
  String get homeRowTypeModernDescription => 'Kort infolinje under kortet';

  @override
  String get homeRowTypeClassicDescription =>
      'Vælg en billedtype, detaljer øverst på Hjem';

  @override
  String get homeRowTypeClassicPlainDescription =>
      'Kortene beholder deres form, ingen detaljer';

  @override
  String get homeRowFollowAllRows => 'Følg Alle rækker';

  @override
  String homeRowFollowAllRowsNow(String type) {
    return '$type lige nu';
  }

  @override
  String homeRowFollowAllRowsLine(String type) {
    return 'Følg Alle rækker ($type)';
  }

  @override
  String get homeRowDetailsOn => 'Detaljer til';

  @override
  String get homeRowDetailsOff => 'Detaljer fra';

  @override
  String get homeRowDetailsCarouselDescription =>
      'Vis detaljer for det markerede element i panelet under rækken';

  @override
  String get homeRowDetailsModernDescription =>
      'Vis bedømmelser og beskrivelse for det markerede element under kortet';

  @override
  String get homeRowDetailsClassicDescription =>
      'Vis detaljer for det markerede element øverst på Hjem';

  @override
  String get homeRowImageTypeDescription => 'Kortbillede til denne række';

  @override
  String get homeRowOptions => 'Indstillinger';

  @override
  String get homeRowShowOnHome => 'Vis på Hjem';

  @override
  String get homeRowMusicNote =>
      'Musikrækker beholder kvadratiske covers og viser aldrig detaljer, så Karrusel, Billedtype og Detaljer tilbydes ikke her.';

  @override
  String get homeRowMyMediaNote =>
      'Mine medier beholder sine biblioteksfelter og viser aldrig detaljer, så Karrusel, Billedtype og Detaljer tilbydes ikke her.';

  @override
  String get homeRowMergedNextUpNote =>
      'Slået sammen med Fortsæt med at se, som bestemmer denne rækkes udseende.';

  @override
  String get sortOrder => 'Sorteringsrækkefølge';

  @override
  String get ascending => 'Stigende';

  @override
  String get descending => 'Faldende';

  @override
  String get displayFavoritesRows => 'Vis favoritrækker';

  @override
  String get displayFavoritesRowsSubtitle =>
      'Vis favoritfilm, -serier og andre favoritrækker i hjemmesektioner.';

  @override
  String get favoritesRowSorting => 'Sortering af favoritrækker';

  @override
  String get favoritesRowSortingDescription =>
      'Sorter favoritrækker efter tilføjet dato, udgivelsesdato, alfabetisk og mere.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Sorter favoritrækker i stigende eller faldende rækkefølge.';

  @override
  String get displayCollectionsRows => 'Vis samlingsrækker';

  @override
  String get displayCollectionsRowsSubtitle =>
      'Vis samlingsrækker i startsektioner.';

  @override
  String get collectionsRowSorting => 'Sortering af samlinger';

  @override
  String get collectionsRowSortingDescription =>
      'Sorter samlingsrækker efter tilføjet dato, udgivelsesdato, alfabetisk og mere.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Sorter samlingsrækker i stigende eller faldende rækkefølge.';

  @override
  String get collectionsRowShowEpisodes => 'Vis enkelte afsnit';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Udvid tv-serier for at vise hvert afsnit separat.';

  @override
  String get displayGenresRows => 'Vis genrerrækker';

  @override
  String get displayGenresRowsSubtitle => 'Vis genrerrækker i startsektioner.';

  @override
  String get genresRowSorting => 'Genrer Rækkesortering';

  @override
  String get genresRowSortingDescription =>
      'Sorter genrerrækker efter tilføjet dato, udgivelsesdato, alfabetisk og mere.';

  @override
  String get genresRowSortOrderDescription =>
      'Sorter genrerækker i stigende eller faldende rækkefølge.';

  @override
  String get genresRowItems => 'Genrer Rækkeelementer';

  @override
  String get genresRowItemsDescription =>
      'Vis film, serier eller begge i genrerækker.';

  @override
  String get displayStudiosRows => 'Vis studierække';

  @override
  String get displayStudiosRowsSubtitle => 'Vis studierækken i Hjem-sektioner.';

  @override
  String get sinceYouWatched => 'Fordi du så';

  @override
  String get sinceYouWatchedRowTitle => 'Fordi du så';

  @override
  String sinceYouWatchedItemRowTitle(String title) {
    return 'Fordi du så »$title«';
  }

  @override
  String sinceYouWatchedRowNumber(int number) {
    return '»Fordi du så«-række $number';
  }

  @override
  String get displaySinceYouWatchedRows => 'Vis »Fordi du så«-rækker';

  @override
  String get displaySinceYouWatchedRowsSubtitle =>
      'Vis og tilpas »Fordi du så«-rækker i Hjem-sektioner.';

  @override
  String get sinceYouWatchedSource => 'Anbefalingskilde';

  @override
  String get sinceYouWatchedSourceDescription =>
      'Vælg anbefalingskilde (den lokale algoritme i Moonfin anbefaler, Server anbefaler fra din medieserver eller TMDb\'s lighedsmålinger. Bemærk: Onlineanbefalinger kræver Seerr-integration).';

  @override
  String get sinceYouWatchedSourceLocal => 'Moonfin Anbefaler';

  @override
  String get sinceYouWatchedSourceServer => 'Serveren anbefaler';

  @override
  String get sinceYouWatchedSourceOnline => 'TMDb-lighed';

  @override
  String get sinceYouWatchedSourceType => 'Kildetype';

  @override
  String get sinceYouWatchedSourceTypeDescription =>
      'Vælg, hvilken type elementer der skal anbefales';

  @override
  String get sinceYouWatchedSourceItem => 'Kildeelement';

  @override
  String get sinceYouWatchedSourceItemDescription =>
      'Vælg, hvilket kildeelement anbefalingerne skal baseres på';

  @override
  String get sinceYouWatchedRecentlyWatched => 'Senest set';

  @override
  String get sinceYouWatchedNumRows => 'Antal rækker, der skal tilføjes';

  @override
  String get sinceYouWatchedNumRowsDescription =>
      'Vælg, hvor mange »Fordi du så«-rækker der skal vises (1-5)';

  @override
  String get sinceYouWatchedIncludeWatched => 'Medtag tidligere sete';

  @override
  String get sinceYouWatchedIncludeWatchedSubtitle =>
      'Medtag sete elementer i anbefalinger';

  @override
  String get studiosRowSorting => 'Sortering af studierække';

  @override
  String get studiosRowSortingDescription =>
      'Studierække efter navn, senest tilføjet m.m.';

  @override
  String get studiosRowSortOrderDescription =>
      'Vælg stigende eller faldende sorteringsrækkefølge.';

  @override
  String get selectStudiosToInclude => 'Vælg studier, der skal inkluderes';

  @override
  String get selectStudiosToIncludeDescription =>
      'Vælg, hvilke studier der skal inkluderes i rækken på Hjem.';

  @override
  String get selectAllStudios => 'Vælg alle';

  @override
  String get deselectAllStudios => 'Fravælg alle';

  @override
  String get tvStudiosFilter => 'Tv-studier';

  @override
  String get movieStudiosFilter => 'Filmstudier';

  @override
  String get selectedStudiosFilter => 'Valgte studier';

  @override
  String get unselectedStudiosFilter => 'Ikke-valgte studier';

  @override
  String get filtersHeader => 'Filtre';

  @override
  String get showHeader => 'Vis';

  @override
  String get displayPlaylistsRows => 'Vis afspilningslisterækker';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'Vis afspilningslisterækker i startskærmens sektioner.';

  @override
  String get playlistsRowSorting => 'Sortering af afspilningslisterækker';

  @override
  String get playlistsRowSortingDescription =>
      'Sortér afspilningslisterækker efter tilføjelsesdato, udgivelsesdato, alfabetisk og mere.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Sorter rækker med afspilningslister i stigende eller faldende rækkefølge.';

  @override
  String get playlistsRowShowEpisodes => 'Vis enkelte afsnit';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Udvid tv-serier for at vise hvert afsnit separat.';

  @override
  String get displayAudioRows => 'Vis lydrækker';

  @override
  String get displayAudioRowsSubtitle =>
      'Vis lydrækker i startskærmens sektioner.';

  @override
  String get audioRowsSorting => 'Sortering af lydrækker';

  @override
  String get audioRowsSortingDescription =>
      'Sortér lydrækker efter tilføjelsesdato, udgivelsesdato, alfabetisk og mere.';

  @override
  String get audioRowsSortOrderDescription =>
      'Sorter lydrækker i stigende eller faldende rækkefølge.';

  @override
  String get sorting => 'Sortering';

  @override
  String get imdbRowsSorting => 'Sortering af IMDb-rækker';

  @override
  String get imdbRowsSortingDescription =>
      'Sorter IMDb-rækker efter navn, udgivelsesdato, bedømmelse m.m.';

  @override
  String get imdbRowsSortOrderDescription =>
      'Sorter IMDb-rækker i stigende eller faldende rækkefølge.';

  @override
  String get tmdbRowsSorting => 'Sortering af TMDB-rækker';

  @override
  String get tmdbRowsSortingDescription =>
      'Sorter TMDB-rækker efter navn, udgivelsesdato, bedømmelse m.m.';

  @override
  String get tmdbRowsSortOrderDescription =>
      'Sorter TMDB-rækker i stigende eller faldende rækkefølge.';

  @override
  String get seerrRowsSorting => 'Sortering af Seerr-rækker';

  @override
  String get seerrRowsSortingDescription =>
      'Sorter Seerr-rækker efter navn, udgivelsesdato, bedømmelse m.m.';

  @override
  String get seerrRowsSortOrderDescription =>
      'Sorter Seerr-rækker i stigende eller faldende rækkefølge.';

  @override
  String get externalRowSortDefault => 'Standard (listerækkefølge)';

  @override
  String get externalRowSortName => 'Navn';

  @override
  String get externalRowSortReleaseDate => 'Udgivelsesdato';

  @override
  String get externalRowSortRating => 'Bedømmelse';

  @override
  String get externalRowSortPopularity => 'Popularitet';

  @override
  String get externalRowSortShuffle => 'Bland';

  @override
  String get audioPlaylists => 'Lydafspilningslister';

  @override
  String get appearance => 'Udseende';

  @override
  String get layout => 'Layout';

  @override
  String get theme => 'Tema';

  @override
  String get keyboard => 'Tastatur';

  @override
  String get navButtons => 'Knapper';

  @override
  String get rendering => 'Gengivelse';

  @override
  String get mpvConfiguration => 'MPV-konfiguration';

  @override
  String get cardSize => 'Kortstørrelse';

  @override
  String get externalPlayerApp => 'Ekstern afspiller app';

  @override
  String get externalPlayerAppDescription =>
      'Vælg en ekstern afspiller for at aktivere afspilning ved langt tryk';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'Vis appvælgeren, når afspilningen starter.';

  @override
  String get loadingInstalledPlayers => 'Indlæser installerede afspillere...';

  @override
  String get connection => 'Forbindelse';

  @override
  String get locallyDecodedCodecs => 'Lokalt afkodede codecs';

  @override
  String get transcodeTargetCodecs => 'Målcodecs til transkodning';

  @override
  String get passthrough => 'Gennemløb';

  @override
  String get supportedOnThisDevice => 'Understøttet på denne enhed';

  @override
  String get notSupportedOnThisDevice => 'Ikke understøttet på denne enhed';

  @override
  String get mediaPlayerBehavior => 'Medieafspillerens opførsel';

  @override
  String get playbackEnhancements => 'Afspilningsforbedringer';

  @override
  String get alwaysOn => 'Altid tændt.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'Erstat Skip Outro med Next Up Display';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'Vis Next Up-overlejringen i stedet for knappen Spring Outro over.';

  @override
  String get playerRouting => 'Spillerruting';

  @override
  String get preferSoftwareDecoders => 'Foretrækker softwaredekodere';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'Brug FFmpeg (lyd) og libgav1 (AV1) før hardwaredekodere. Deaktiver, hvis HDMI-lydgennemstrømningen bryder.';

  @override
  String get hevcSoftwareDirectPlay =>
      'Direkte afspilning af HEVC (softwareafkodning)';

  @override
  String get hevcSoftwareDirectPlaySubtitle =>
      'Afspil HEVC op til 1080p fra originalfilen i stedet for at bede serveren om at transkode den. Dette Apple TV afkoder HEVC i software, så tunge 10-bit-filer eller filer med høj bitrate kan hakke.';

  @override
  String get av1SoftwareUhdDirectPlay =>
      'Direkte afspilning af 4K AV1 (softwareafkodning)';

  @override
  String get av1SoftwareUhdDirectPlaySubtitle =>
      'Afspil AV1 over 1080p, inklusive HDR10, fra originalfilen i stedet for at bede serveren om at transkode den. Denne enhed afkoder AV1 i software, så tunge 4K-filer eller filer med høj bitrate kan hakke.';

  @override
  String get cadenceSlowdown => 'Jævn 24 fps-afspilning på et 60 Hz-tv';

  @override
  String get cadenceSlowdownSubtitle =>
      'Når Tilpas billedfrekvens er slået fra, afspilles 24 fps-video 0,1 % langsommere, så den passer til tv\'et uden tabte billeder. Bruges ikke, når lyden sendes via passthrough til en receiver.';

  @override
  String get upscaleLowResolutionVideo => 'Opskaler video under 1080p';

  @override
  String get upscaleLowResolutionVideoSubtitle =>
      'Gør SD- og 720p-video skarpere, så den passer til din skærm. Kræver iOS, tvOS eller macOS 26 og bruger mere strøm. HDR og Dolby Vision afspilles som normalt.';

  @override
  String get upscaleFullHdVideo => 'Opskaler 1080p-video';

  @override
  String get upscaleFullHdVideoSubtitle =>
      'Gør 1080p-video skarpere på skærme over 1080p, f.eks. et 4K-tv. Kræver iOS, tvOS eller macOS 26 og bruger mere strøm. På Apple TV afspilles Dolby Atmos i Dolby Digital Plus som almindelig surroundlyd.';

  @override
  String get upscaleAnimationLineArt => 'Opskaler anime (stregtegning)';

  @override
  String get upscaleAnimationLineArtSubtitle =>
      'Bruger en opskalering tilpasset tegnet animation til animerede serier og alt i genren Anime op til 1080p. Kræver iOS, tvOS eller macOS 26 og bruger mere strøm.';

  @override
  String get hdrToneMapping => 'HDR-tonemapping';

  @override
  String get hdrToneMappingDescription =>
      'Indstil den til din skærms maksimale lysstyrke, så HDR10-titler, der er masteret lysere, bliver tonemappet til den i Moonfin i stedet for af skærmen. Kræver tvOS eller macOS 26. Dolby Vision og HDR10+ afspilles som normalt. På Apple TV afspilles Dolby Atmos i Dolby Digital Plus som almindelig surroundlyd.';

  @override
  String get binauralHeadphones => 'Binaural lyd til hovedtelefoner';

  @override
  String get binauralHeadphonesSubtitle =>
      'Afspiller 5.1- og 7.1-lyd som 3D-stereo, så surroundlyden opleves hele vejen rundt om dig. Bruges kun, når der er tilsluttet hovedtelefoner.';

  @override
  String get atmosSpeakerLayout => 'Atmos-højttaleropsætning';

  @override
  String get atmosSpeakerLayoutDescription =>
      'Bevarer Dolby Atmos på videoer, som Apple TV selv afkoder, f.eks. AV1. Vælg højttaleropsætningen for din receiver eller soundbar, eller lad den være slået fra, hvis den ikke understøtter Atmos.';

  @override
  String get loudnessTarget => 'Lydniveaumål';

  @override
  String get loudnessTargetDescription =>
      'Hæver svagt miksede film og serier til et jævnt lydniveau. Der skrues aldrig ned for noget. Når det er slået til, afspilles Atmos som almindelig surroundlyd, og passthrough er slået fra.';

  @override
  String get loudnessTargetStandard => 'Standard (-24 LUFS)';

  @override
  String get loudnessTargetLoud => 'Højt (-16 LUFS)';

  @override
  String get bufferAhead => 'Buffer fremad';

  @override
  String get bufferAheadDescription =>
      'Hvor langt frem en video indlæses, mens den afspilles. Mere hjælper på en svag forbindelse, men bruger mere lagerplads. Live-tv og transkodede videoer påvirkes ikke.';

  @override
  String get bufferAheadWholeVideo => 'Hele videoen';

  @override
  String get cadenceTipTitle => 'Slå Tilpas billedfrekvens til';

  @override
  String get cadenceTipMessage =>
      'Denne video kan ikke afspilles jævnt med dit tv\'s nuværende opdateringshastighed. Åbn Indstillinger > Video og lyd > Tilpas til indhold på dit Apple TV, og slå Tilpas billedfrekvens til.';

  @override
  String get cadenceTipSlowdownHint =>
      'Eller slå Jævn 24 fps-afspilning på et 60 Hz-tv til i Moonfin under Afspilning > Kvalitet og afkodning.';

  @override
  String get useExternalPlayer => 'Brug ekstern afspiller';

  @override
  String get useExternalPlayerSubtitle =>
      'Åbn videoafspilning i din valgte eksterne app på Android TV.';

  @override
  String get externalPlayerLiveTvOnly => 'Kun live-tv';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'Brug den eksterne afspiller til live-tv, og behold alt andet i den indbyggede afspiller.';

  @override
  String get automaticQueuing => 'Automatisk kø';

  @override
  String get preferSdhSubtitles => 'Foretrækker SDH undertekster';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Prioriter SDH/CC-undertekstspor ved automatisk valg.';

  @override
  String get preferTextSubtitles => 'Foretræk tekstundertekster';

  @override
  String get preferTextSubtitlesSubtitle =>
      'Prioriter tekstbaserede undertekster (SRT, VTT) frem for billedbaserede formater (PGS, VobSub).';

  @override
  String get preferExternalSubtitles => 'Foretræk eksterne undertekster';

  @override
  String get preferExternalSubtitlesSubtitle =>
      'Prioriter eksterne undertekstfiler frem for indlejrede spor.';

  @override
  String get rewindSubtitles => 'Undertekster ved kort tilbagespoling';

  @override
  String get rewindSubtitlesDescription =>
      'Når undertekster er slået fra, vises de, hvis du spoler op til 30 sekunder tilbage, indtil afspilningen når frem igen.';

  @override
  String get quickSubtitleToggle => 'Hurtigt skift af undertekster';

  @override
  String get quickSubtitleToggleDescriptionTv =>
      'Tryk op, mens betjeningen er skjult, eller tryk kort på CC-knappen på fjernbetjeningen for at slå undertekster til og fra. Hold CC inde for at vælge et spor.';

  @override
  String get quickSubtitleToggleDescriptionMobile =>
      'Tryk på undertekstknappen for at slå undertekster til og fra. Hold den inde for at vælge et spor.';

  @override
  String get quickSubtitleToggleDescriptionDesktop =>
      'Tryk på C, eller klik på undertekstknappen for at slå undertekster til og fra. Hold knappen inde for at vælge et spor.';

  @override
  String get quickSubtitleToggleToast =>
      'Notifikation ved skift af undertekster';

  @override
  String get quickSubtitleToggleToastDescription =>
      'Vis en kort notifikation ved hurtigt skift af undertekster.';

  @override
  String get playerSubtitlesOff => 'Undertekster: Fra';

  @override
  String playerSubtitlesOn(String track) {
    return 'Undertekster: $track';
  }

  @override
  String get playerNoSubtitlesAvailable => 'Ingen undertekster tilgængelige';

  @override
  String get webDiagnostics => 'Webdiagnostik';

  @override
  String get webDiagnosticsTitle => 'Moonfin Webdiagnostik';

  @override
  String get webDiagnosticsIntro =>
      'Brug denne side til at diagnosticere problemer med browserforbindelse (CORS, blandet indhold og indstillinger for opdagelse).';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'Detekteret blandet indholdsfejl';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'Detekteret CORS/Preflight-fejl';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Moonfin registrerede en HTTPS-side, der forsøgte at kalde en HTTP-server-URL. Browsere blokerer denne anmodning, før den når din server.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Moonfin har registreret en anmodningsfejl på browserniveau, der almindeligvis er forårsaget af manglende CORS eller preflight-headers på medieserveren.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'Mål-URL: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'Detaljer: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext => 'Aktuel Runtime-kontekst';

  @override
  String get webDiagnosticsOrigin => 'Oprindelse';

  @override
  String get webDiagnosticsScheme => 'Ordning';

  @override
  String get webDiagnosticsPluginMode => 'Plugin-tilstand';

  @override
  String get webDiagnosticsWebRtcScan => 'WebRTC-scanning';

  @override
  String get webDiagnosticsForcedServerUrl => 'Tvunget server-URL';

  @override
  String get webDiagnosticsDefaultServerUrl => 'Standard server-URL';

  @override
  String get webDiagnosticsDiscoveryProxyUrl => 'URL til discovery-proxy';

  @override
  String get notConfigured => 'ikke konfigureret';

  @override
  String get webDiagnosticsMixedContent => 'Blandet indhold';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'Denne side indlæses via HTTPS, men en eller flere konfigurerede URL\'er er HTTP. Browsere blokerer HTTPS-sider fra at kalde HTTP API\'er.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'Fix: server din medieserver eller proxy-slutpunkt via HTTPS, eller indlæs kun Moonfin over HTTP på betroede lokale netværk.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'Ingen åbenlys konfiguration af blandet indhold fundet fra aktuelle runtime-indstillinger.';

  @override
  String get webDiagnosticsCorsChecklist => 'CORS tjekliste';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Tillad browserens oprindelse i Access-Control-Allow-Origin.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Inkluder autorisation, X-Emby-Authorization og X-Emby-Token i Access-Control-Allow-Headers.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• Eksponer Content-Range og Accept-Ranges for streaming og søgeadfærd.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• Returner 204 til OPTIONS preflight-anmodninger.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'Eksempel på overskriftsstykke (nginx-stil)';

  @override
  String get note => 'Bemærk';

  @override
  String get webDiagnosticsNonWebNote =>
      'Denne diagnosticeringsrute er beregnet til webbuilds. Hvis du ser dette på en anden platform, gælder disse kontroller muligvis ikke.';

  @override
  String get backToServerSelect => 'Tilbage til server Vælg';

  @override
  String get signOutAllUsers => 'Log ud af alle brugere';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'Mikrofontilladelse afvises permanent. Aktiver det i systemindstillinger.';

  @override
  String get voiceSearchPermissionRequired =>
      'Mikrofontilladelse er påkrævet for stemmesøgning.';

  @override
  String get voiceSearchNoMatch => 'Fangede det ikke. Prøv igen.';

  @override
  String get voiceSearchNoSpeechDetected => 'Ingen tale registreret.';

  @override
  String get voiceSearchMicrophoneError => 'Mikrofon fejl.';

  @override
  String get voiceSearchNeedsInternet => 'Stemmesøgning kræver internet.';

  @override
  String get voiceSearchServiceBusy => 'Taletjenesten er optaget. Prøv igen.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'Mikrofontilladelse afvises permanent.';

  @override
  String get microphonePermissionDenied => 'Mikrofontilladelse er nægtet.';

  @override
  String get speechRecognitionUnavailable =>
      'Talegenkendelse er ikke tilgængelig på denne enhed.';

  @override
  String get openIosRoutePicker => 'Åbn iOS-rutevælgeren';

  @override
  String get airPlayRoutePickerUnavailable =>
      'AirPlay rutevælger er ikke tilgængelig på denne enhed.';

  @override
  String get videos => 'Videoer';

  @override
  String get programs => 'Programmer';

  @override
  String get songs => 'Sange';

  @override
  String get photoAlbums => 'Fotoalbum';

  @override
  String get photos => 'Fotos';

  @override
  String get people => 'Mennesker';

  @override
  String get recentlyReleasedEpisodes => 'Nyligt udgivne afsnit';

  @override
  String get watchAgain => 'Se igen';

  @override
  String get guestAppearances => 'Gæsteoptræden';

  @override
  String get appearancesSeerr => 'Optrædener (Seerr)';

  @override
  String get crewContributionsSeerr => 'Crewets bidrag (Seerr)';

  @override
  String get personWebsite => 'Officiel hjemmeside';

  @override
  String get watchWithGroup => 'Se med gruppen';

  @override
  String get watchPartyGroupSubtitles => 'Undertekster til alle';

  @override
  String get watchPartyOwnSubtitles => 'Hver enkelts valg';

  @override
  String get watchPartyLobby => 'I lobbyen';

  @override
  String get watchPartyUpNextLabel => 'Næste';

  @override
  String get watchPartyRoomSettings => 'Rumindstillinger';

  @override
  String get watchPartyCodeOrLink => 'Rumkode eller invitationslink';

  @override
  String get watchPartyCopyInvite => 'Kopier invitationslink';

  @override
  String get watchPartyInviteCopied => 'Invitationslink kopieret';

  @override
  String get watchPartyLetEveryoneVote => 'Lad alle stemme om film';

  @override
  String get watchPartyVoteHelp =>
      'Tilføj film, som alle kan stemme om, og afspil den, du vil se. Tv-afsnit vælger du stadig selv.';

  @override
  String get watchPartyGuestVoteHelp =>
      'Stem på det, du vil se. Værten afspiller én.';

  @override
  String get watchPartySearchMovies => 'Søg efter film';

  @override
  String get watchPartyNoSuggestions => 'Ingen film at stemme om endnu.';

  @override
  String get watchPartySuggested => 'Tilføjet til Watch Party-afstemningen';

  @override
  String watchPartyVoteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stemmer',
      one: '$count stemme',
    );
    return '$_temp0';
  }

  @override
  String get watchParty => 'Watch Party';

  @override
  String get watchPartyUnavailable => 'Denne server tilbyder ikke Watch Party.';

  @override
  String get watchPartyRoomCode => 'Rumkode';

  @override
  String get watchPartyStart => 'Start en fællesvisning';

  @override
  String get watchPartyPickTitle =>
      'Åbn en titel, og vælg Se med gruppen for at bestemme, hvad alle skal se.';

  @override
  String get watchPartyWaitingForHost => 'Venter på, at værten vælger noget.';

  @override
  String get watchPartyShareCode =>
      'Andre deltager med denne kode fra deres Watch Party-skærm.';

  @override
  String get watchPartyReconnecting => 'Genopretter forbindelse...';

  @override
  String get watchPartyOffline => 'offline';

  @override
  String get watchPartyStartForEveryone => 'Start for alle';

  @override
  String watchPartyResumeAt(String time) {
    return 'Fortsæt fra $time';
  }

  @override
  String get watchPartyStartFromBeginning => 'Start fra begyndelsen';

  @override
  String watchPartyResumeWhere(String name) {
    return 'Hvor $name slap, det tidligste tidspunkt, nogen her er nået til.';
  }

  @override
  String get watchPartyResumeEarliest =>
      'Det tidligste tidspunkt, nogen her er nået til.';

  @override
  String get watchPartyResumeYours => 'Hvor du slap. Alle starter derfra.';

  @override
  String watchPartyResumeNotStarted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count personer har ikke startet afspilningen endnu.',
      one: '1 person har ikke startet afspilningen endnu.',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyBackToLobby => 'Tilbage til lobbyen';

  @override
  String get watchPartyGuestsCanPause =>
      'Gæster kan afspille og sætte på pause';

  @override
  String get watchPartyEnd => 'Afslut for alle';

  @override
  String get watchPartyEnded => 'Watch Party er afsluttet.';

  @override
  String get watchPartyStaged => 'Valgt til Watch Party';

  @override
  String watchPartyUpNext(String title) {
    return 'Næste: $title';
  }

  @override
  String get watchParties => 'SyncPlay aktiveret';

  @override
  String get watchPartyStartWith => 'Start fællesvisninger med';

  @override
  String get watchPartyServiceMoonbaseHint =>
      'Chat, reaktioner og afstemning. Kører på Moonbase.';

  @override
  String get watchPartyServiceSyncPlayHint =>
      'Jellyfins egen løsning. Venner i andre Jellyfin-apps kan deltage.';

  @override
  String get watchPartyServiceNote =>
      'Du kan deltage i begge typer rum. Dette vælger kun, hvad du selv starter.';

  @override
  String get watchPartyDuringParty => 'Under en fællesvisning';

  @override
  String get watchPartyChatOverlay => 'Vis chat over videoen';

  @override
  String get watchPartyChatOverlaySubtitle =>
      'Nye beskeder vises i et par sekunder';

  @override
  String get watchPartyAlerts => 'Notifikationer om fællesvisning';

  @override
  String get watchPartyAlertsSubtitle =>
      'Giv mig besked, når nogen på denne server starter en';

  @override
  String get watchPartyJoinWithCode => 'Deltag med en kode';

  @override
  String get watchPartyOnThisServer => 'På denne server';

  @override
  String watchPartyCountOnServer(int count) {
    return '$count på denne server';
  }

  @override
  String get watchPartyRoomsHint =>
      'Du skal have adgang til elementet for at deltage. Et rum lukker, når den sidste person forlader det.';

  @override
  String get watchPartyRoomsEmpty =>
      'Fællesvisninger, du kan se med i, vises her. Har du fået en kode fra nogen? Vælg Deltag med en kode.';

  @override
  String get watchPartyPasteHint =>
      'Du kan også indsætte et invitationslink her. På en telefon åbner linket Moonfin direkte i fællesvisningen.';

  @override
  String watchPartyWatchingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ser med',
      one: '$count ser med',
    );
    return '$_temp0';
  }

  @override
  String watchPartyHostsParty(String name) {
    return 'Fællesvisning hos $name';
  }

  @override
  String get watchPartyEveryoneControlsShort => 'Alle styrer';

  @override
  String get watchPartyVotingNow => 'Afstemning om, hvad der skal ses';

  @override
  String get watchPartyNeedsMoonbase =>
      'Fællesvisninger kræver Moonbase på denne server';

  @override
  String get watchPartyNeedsMoonbaseHint =>
      'Bed den, der administrerer serveren, om at installere Moonbase-pluginnet. På Jellyfin fungerer SyncPlay stadig uden det.';

  @override
  String get watchPartyWrongPin => 'PIN-koden virkede ikke. Prøv igen.';

  @override
  String get watchPartyTooManyTries => 'For mange forsøg. Vent et minut.';

  @override
  String get watchPartyFull => 'Denne fællesvisning er fuld.';

  @override
  String get watchPartyNoSuchCode => 'Der er intet rum med den kode.';

  @override
  String get watchPartyNoAccess => 'Du har ikke adgang til det, de ser.';

  @override
  String get watchPartyRemoved => 'Værten fjernede dig fra fællesvisningen.';

  @override
  String get watchPartyYours => 'Din fællesvisning';

  @override
  String get watchPartyInviteHint =>
      'Indsæt det i en hvilken som helst chat. Det åbner en side på denne server med knappen »Åbn i Moonfin«.';

  @override
  String get watchPartySendInvite => 'Send invitationen';

  @override
  String get watchPartyScanInvite =>
      'Scan med telefonen for at få invitationslinket og send det derfra. Eller del bare koden.';

  @override
  String get watchPartyStartsTogether =>
      'Afspilning venter på alles afspiller, højst 10 sekunder, og tæller derefter ned 3, 2, 1.';

  @override
  String get watchPartyStatusInSync => 'Synkroniseret';

  @override
  String get watchPartyStatusCatchingUp => 'Indhenter';

  @override
  String get watchPartyStatusBuffering => 'Indlæser';

  @override
  String get watchPartyStatusNotWatching => 'Ser ikke med';

  @override
  String get watchPartyStatusReady => 'Klar';

  @override
  String get watchPartyStatusJoining => 'Tilslutter';

  @override
  String get watchPartyHost => 'Vært';

  @override
  String watchPartyWaitingFor(String name) {
    return 'Venter på ${name}s afspiller';
  }

  @override
  String watchPartyWaitingForCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Venter på $count afspillere',
      one: 'Venter på $count afspiller',
    );
    return '$_temp0';
  }

  @override
  String watchPartyStartingAnyway(int seconds) {
    return 'Starter alligevel om $seconds s';
  }

  @override
  String get watchPartyStartingTogether => 'Starter sammen';

  @override
  String watchPartyToastPaused(String name) {
    return '$name satte på pause';
  }

  @override
  String watchPartyToastResumed(String name) {
    return '$name fortsatte';
  }

  @override
  String watchPartyToastSkipped(String name, String time) {
    return '$name sprang til $time';
  }

  @override
  String watchPartyToastJoined(String name) {
    return '$name sluttede sig til';
  }

  @override
  String watchPartyToastLeft(String name) {
    return '$name forlod fællesvisningen';
  }

  @override
  String watchPartyToastSwitched(String name, String title) {
    return '$name skiftede til $title';
  }

  @override
  String get watchPartyToastYouAreHost => 'Du er vært nu';

  @override
  String watchPartyToastNewHost(String name) {
    return '$name er vært nu';
  }

  @override
  String get watchPartyToastEveryoneControls =>
      'Alle kan styre afspilningen nu';

  @override
  String get watchPartyToastHostControls => 'Kun værten styrer afspilningen nu';

  @override
  String get watchPartyOnlyHostControls => 'Kun værten kan styre afspilningen.';

  @override
  String get watchPartyToastReconnecting =>
      'Genopretter forbindelse til fællesvisningen...';

  @override
  String get watchPartyToastReconnected => 'Tilbage i rummet';

  @override
  String watchPartyToastEnded(String name) {
    return '$name afsluttede fællesvisningen';
  }

  @override
  String get watchPartyChat => 'Chat';

  @override
  String get watchPartySendToParty => 'Send til gruppen';

  @override
  String get watchPartyBackToClose => 'Tilbage for at lukke';

  @override
  String get watchPartyType => 'Type';

  @override
  String get watchPartyReplyHaha => 'Haha';

  @override
  String get watchPartyReplyNoWay => 'Det kan ikke passe';

  @override
  String get watchPartyReplyPausePlease => 'Pause, tak';

  @override
  String get watchPartyReplyBrb => 'Straks tilbage';

  @override
  String get watchPartyReplyAgain => 'Igen!';

  @override
  String get watchPartyReactionLove => 'Elsker';

  @override
  String get watchPartyReactionHaha => 'Haha';

  @override
  String get watchPartyReactionWow => 'Wow';

  @override
  String get watchPartyReactionSad => 'Trist';

  @override
  String get watchPartyReactionFire => 'Ild';

  @override
  String get watchPartyReactionPopcorn => 'Popcorn';

  @override
  String get watchPartyMakeHost => 'Gør til vært';

  @override
  String get watchPartyEveryoneControls => 'Alle kan styre afspilningen';

  @override
  String get watchPartyEveryoneControlsHint =>
      'Alle kan afspille, sætte på pause og springe over';

  @override
  String get watchPartyRoomPin => 'Rum-PIN';

  @override
  String get watchPartyRoomPinHint => 'Bed om en PIN-kode, før nogen deltager';

  @override
  String get watchPartyPinDigits => '4 til 8 cifre';

  @override
  String get watchPartyLeave => 'Forlad';

  @override
  String watchPartyLeaveHandsOver(String name) {
    return 'Forlad · $name er vært';
  }

  @override
  String watchPartyStartedBy(String name) {
    return '$name startede en fællesvisning';
  }

  @override
  String watchPartyInLobbyCount(String title, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$title · $count i lobbyen',
      one: '$title · $count i lobbyen',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyFirstOnHome =>
      'Den ligger først i Fællesvisninger på Hjem';

  @override
  String watchPartyAddServerQuestion(String address) {
    return 'Denne invitation gælder en server, du endnu ikke har tilføjet, $address. Tilføj den, og log ind for at deltage.';
  }

  @override
  String get disk => 'Disk';

  @override
  String get openInBrowser => 'Åbn i browser';

  @override
  String get achievementBadges => 'Præstationsbadges';

  @override
  String get achievementBadgesSubtitle =>
      'Badges, ranger og missioner optjent ud fra det, du ser';

  @override
  String get achievementsBadges => 'Badges';

  @override
  String achievementsBadgeCount(int unlocked, int total) {
    return '$unlocked af $total badges';
  }

  @override
  String get achievementsUnlockToasts => 'Notifikationer ved oplåsning';

  @override
  String get achievementsUnlockToastsSubtitle =>
      'Vis en notifikation, når du låser et badge op';

  @override
  String get achievementsUnlockedNotification => 'Præstation låst op';

  @override
  String achievementsUnlockedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count præstationer låst op',
      one: '$count præstation låst op',
    );
    return '$_temp0';
  }

  @override
  String achievementsUnlockedMore(int count) {
    return '+$count mere';
  }

  @override
  String get achievementsQuests => 'Missioner';

  @override
  String achievementsQuestCount(int count) {
    return '$count fuldført';
  }

  @override
  String get achievementsLeaderboard => 'Rangliste';

  @override
  String get achievementsLeaderboardSubtitle =>
      'Sådan klarer du dig i forhold til andre brugere på denne server';

  @override
  String get achievementsRecap => 'Resumé';

  @override
  String get achievementsRecapSubtitle => 'Hvad du har set for nylig';

  @override
  String get achievementsLibraryCompletion => 'Fuldførelse af bibliotek';

  @override
  String achievementsLibraryCount(int count) {
    return '$count biblioteker';
  }

  @override
  String achievementsScore(int score) {
    return '$score point';
  }

  @override
  String get achievementsScoreLabel => 'Point';

  @override
  String get achievementsTopRank => 'Højeste rang nået';

  @override
  String achievementsPointsToNextRank(int points, String tier) {
    return '$points point til $tier';
  }

  @override
  String achievementsCurrentStreak(int days) {
    return '$days dages streak';
  }

  @override
  String achievementsBestStreak(int days) {
    return 'Bedst: $days dage';
  }

  @override
  String get achievementsShowcase => 'Fremhævede';

  @override
  String get achievementsUnlocked => 'Låst op';

  @override
  String get achievementsLocked => 'Låst';

  @override
  String get achievementsNothingHere => 'Intet her endnu.';

  @override
  String get achievementsHiddenBadge => 'Skjult bedrift';

  @override
  String achievementsUnlockedOn(String date) {
    return 'Låst op $date';
  }

  @override
  String achievementsPoints(int points) {
    return '$points point';
  }

  @override
  String get achievementsDailyQuests => 'Daglig';

  @override
  String get achievementsWeeklyQuests => 'Ugentlig';

  @override
  String achievementsQuestReward(int points) {
    return '+$points';
  }

  @override
  String get achievementsRerollDaily => 'Udskift daglige missioner';

  @override
  String get achievementsRerollWeekly => 'Udskift ugentlige missioner';

  @override
  String get achievementsRerollOffer => 'Byt dette sæt ud med et andet';

  @override
  String get achievementsRerollSpentDaily =>
      'Brugt i dag, klar igen ved midnat UTC';

  @override
  String get achievementsRerollSpentWeekly =>
      'Brugt i denne uge, klar igen mandag UTC';

  @override
  String get achievementsRerollConfirm => 'Vil du udskifte disse missioner?';

  @override
  String get achievementsRerollConfirmBody =>
      'Du får én daglig og én ugentlig udskiftning, og det bruger den.';

  @override
  String get achievementsRerollFailed => 'Kunne ikke udskifte de missioner.';

  @override
  String get achievementsSuggested => 'Foreslåede titler at se';

  @override
  String get achievementsNoSuggestions => 'Intet at foreslå til dette badge.';

  @override
  String get achievementsProgressLabel => 'Fremskridt';

  @override
  String get achievementsLoadout => 'Udrustning';

  @override
  String get achievementsLoadoutSubtitle =>
      'Point, du kan bruge, og dine boosts';

  @override
  String get achievementsAppearance => 'Udseende';

  @override
  String get achievementsAppearanceSubtitle =>
      'Avataren og titlen på din profil';

  @override
  String get achievementsAvatars => 'Avatarer';

  @override
  String get achievementsTitles => 'Titler';

  @override
  String get achievementsEquipped => 'I brug';

  @override
  String get achievementsOwned => 'Ejet';

  @override
  String achievementsEarnedAt(int score) {
    return 'Optjenes ved $score i samlet score';
  }

  @override
  String get achievementsAppearanceEmpty =>
      'Denne server har ingen avatarer eller titler at bruge.';

  @override
  String get achievementsAppearanceFailed =>
      'Kunne ikke ændre profilens udseende.';

  @override
  String get achievementsPowerUps => 'Power-ups';

  @override
  String get achievementsStats => 'Statistik';

  @override
  String get achievementsStatsSubtitle =>
      'Dine rekorder, og hvordan serveren klarer sig';

  @override
  String get achievementsStatsWatched => 'Set';

  @override
  String get achievementsStatsBests => 'Rekorder';

  @override
  String get achievementsStatsHabits => 'Vaner';

  @override
  String get achievementsStatsVariety => 'Variation';

  @override
  String get achievementsStatsServer => 'Denne server';

  @override
  String get achievementsStatsClock => 'Hvornår du ser';

  @override
  String get achievementsStatItems => 'Sete elementer';

  @override
  String get achievementsStatMovies => 'Sete film';

  @override
  String get achievementsStatSeries => 'Færdigsete serier';

  @override
  String get achievementsStatHours => 'Timer set';

  @override
  String get achievementsStatDays => 'Dage med visning';

  @override
  String get achievementsStatRewatches => 'Gensyn';

  @override
  String get achievementsStatBestWatchStreak => 'Bedste se-streak';

  @override
  String get achievementsStatBestLoginStreak => 'Bedste login-streak';

  @override
  String get achievementsStatMostEpisodes => 'Flest afsnit på én dag';

  @override
  String get achievementsStatMostMovies => 'Flest film på én dag';

  @override
  String get achievementsStatLongestItem => 'Længste enkelte element';

  @override
  String get achievementsStatBestCombo => 'Bedste kombo';

  @override
  String get achievementsStatLateNight => 'Sene nattesessioner';

  @override
  String get achievementsStatEarlyMorning => 'Tidlige morgensessioner';

  @override
  String get achievementsStatWeekend => 'Weekendsessioner';

  @override
  String get achievementsStatDaysSignedIn => 'Dage logget ind';

  @override
  String get achievementsStatLibraries => 'Besøgte biblioteker';

  @override
  String get achievementsStatGenres => 'Sete genrer';

  @override
  String get achievementsStatDecades => 'Årtier set';

  @override
  String get achievementsStatCountries => 'Lande set';

  @override
  String get achievementsStatLanguages => 'Sprog i set indhold';

  @override
  String get achievementsStatUsers => 'Brugere';

  @override
  String get achievementsStatBadgesUnlocked => 'Oplåste badges';

  @override
  String get achievementsStatScoreEarned => 'Optjente point';

  @override
  String get achievementsStatCommonBadge => 'Mest almindelige badge';

  @override
  String get achievementsActivity => 'Aktivitet';

  @override
  String get achievementsActivitySubtitle =>
      'Hvad serveren senest har låst op for';

  @override
  String achievementsActivityUnlocked(String user, String badge) {
    return '$user låste $badge op';
  }

  @override
  String get achievementsShop => 'Butik';

  @override
  String get achievementsShopSubtitle => 'Brug point på flere boosts';

  @override
  String achievementsShopPack(String name, int count) {
    return '$name ×$count';
  }

  @override
  String get achievementsShopEmpty => 'Intet til salg lige nu.';

  @override
  String get achievementsBuyConfirm => 'Køb dette?';

  @override
  String get achievementsBuyConfirmBody =>
      'Det trækkes direkte fra din pointsaldo.';

  @override
  String get achievementsBuyFailed => 'Kunne ikke gennemføre købet.';

  @override
  String get achievementsScoreBank => 'Pointsaldo';

  @override
  String get achievementsBoost => 'XP-boost';

  @override
  String get achievementsBoostBody =>
      'Fordobler point i en time. Bruger du den igen, starter timen forfra.';

  @override
  String get achievementsDoubleCredit => 'Dobbelt optjening';

  @override
  String get achievementsDoubleCreditBody =>
      'Det næste, du færdiggør, tæller dobbelt til badges.';

  @override
  String get achievementsStreakFreeze => 'Streak-frys';

  @override
  String get achievementsStreakFreezeBody =>
      'Dækker én misset dag. Kun én kan gemmes.';

  @override
  String achievementsPowerUpHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Du har $count',
      one: 'Du har 1',
      zero: 'Du har ingen',
    );
    return '$_temp0';
  }

  @override
  String get achievementsPowerUpActive => 'Aktiv nu';

  @override
  String get achievementsUsePowerUp => 'Brug denne power-up?';

  @override
  String get achievementsUsePowerUpBody => 'Den bruges, så snart du bekræfter.';

  @override
  String get achievementsPowerUpFailed => 'Kunne ikke bruge den power-up.';

  @override
  String get achievementsHours => 'Timer';

  @override
  String get achievementsStreak => 'Streak';

  @override
  String get achievementsPeriodWeek => 'Uge';

  @override
  String get achievementsPeriodMonth => 'Måned';

  @override
  String get achievementsPeriodYear => 'År';

  @override
  String achievementsDaysWatched(int count) {
    return '$count dage med visning';
  }

  @override
  String achievementsBadgesEarned(int count) {
    return '$count badges optjent';
  }

  @override
  String get achievementsTopDirectors => 'Mest sete instruktører';

  @override
  String get achievementsTopActors => 'Mest sete skuespillere';

  @override
  String get achievementsLoadFailed => 'Kunne ikke indlæse dine præstationer.';

  @override
  String get friends => 'Venner';

  @override
  String get friendsSubtitle =>
      'Se, hvem der er online, og chat med folk på denne server';

  @override
  String get friendsShowButton => 'Vis venneknap';

  @override
  String get friendsShowButtonSubtitle =>
      'Venner og chat fra Achievement Badges-pluginnet';

  @override
  String get friendsMessages => 'Beskeder';

  @override
  String friendsUnreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ulæste beskeder',
      one: '1 ulæst besked',
      zero: 'Ingen ulæste beskeder',
    );
    return '$_temp0';
  }

  @override
  String get friendsRequests => 'Venneanmodninger';

  @override
  String friendsRequestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count venter på dig',
      one: '1 venter på dig',
      zero: 'Ingen venter',
    );
    return '$_temp0';
  }

  @override
  String get friendsAdd => 'Tilføj venner';

  @override
  String get friendsAddSubtitle => 'Find personer på denne server';

  @override
  String get friendsPrivacy => 'Privatliv';

  @override
  String get friendsPrivacySubtitle => 'Hvad dine venner kan se';

  @override
  String get friendsOnline => 'Online';

  @override
  String get friendsOffline => 'Offline';

  @override
  String get friendsNone =>
      'Ingen venner endnu. Tilføj personer fra denne server for at se dem her.';

  @override
  String friendsWatching(String title) {
    return 'Ser $title';
  }

  @override
  String friendsLastWatched(String title) {
    return 'Så sidst $title';
  }

  @override
  String friendsLastSeen(String time) {
    return 'Sidst set $time';
  }

  @override
  String get friendsLoadFailed =>
      'Kunne ikke indlæse dette. Tjek din forbindelse, og prøv igen.';

  @override
  String get friendsActionFailed => 'Det virkede ikke. Prøv igen om lidt.';

  @override
  String get friendsIncoming => 'Venter på dig';

  @override
  String get friendsOutgoing => 'Sendt af dig';

  @override
  String get friendsNoRequests => 'Ingen venneanmodninger.';

  @override
  String get friendsAccept => 'Accepter';

  @override
  String get friendsDecline => 'Nedgang';

  @override
  String get friendsCancelRequest => 'Annuller anmodning';

  @override
  String friendsRequestFrom(String name) {
    return '$name vil gerne være venner';
  }

  @override
  String friendsCancelRequestBody(String name) {
    return 'Træk anmodningen til $name tilbage?';
  }

  @override
  String get friendsSearchHint => 'Søg efter personer';

  @override
  String get friendsNoMatches => 'Ingen matcher det navn.';

  @override
  String friendsRequestSent(String name) {
    return 'Anmodning sendt til $name';
  }

  @override
  String get friendsSendRequest => 'Tilføj som ven';

  @override
  String get friendsSendMessage => 'Send besked';

  @override
  String friendsOpenItem(String title) {
    return 'Åbn $title';
  }

  @override
  String get friendsRemove => 'Fjern ven';

  @override
  String friendsRemoveBody(String name) {
    return 'Vil du fjerne $name fra dine venner? Du kan tilføje vedkommende igen senere.';
  }

  @override
  String get friendsBlock => 'Bloker';

  @override
  String get friendsUnblock => 'Fjern blokering';

  @override
  String friendsBlockBody(String name) {
    return 'Bloker $name? Ingen af jer vil kunne sende direkte beskeder til hinanden. Fælles gruppechats forbliver åbne.';
  }

  @override
  String friendsUnblockBody(String name) {
    return 'Vil du fjerne blokeringen af $name?';
  }

  @override
  String get friendsBlocked => 'Blokerede brugere';

  @override
  String friendsProfileHidden(String name) {
    return '$name holder sin profil privat.';
  }

  @override
  String get friendsAppearOffline => 'Vis som offline';

  @override
  String get friendsAppearOfflineSubtitle => 'Venner ser dig altid som offline';

  @override
  String get friendsHideNowPlaying => 'Skjul, hvad jeg ser';

  @override
  String get friendsHideNowPlayingSubtitle =>
      'Venner ser dig stadig som online, men ikke, hvad der afspilles';

  @override
  String get friendsHideLastWatched => 'Skjul sidst sete';

  @override
  String get friendsHideLastWatchedSubtitle =>
      'Venner kan ikke se, hvad du sidst har set, mens du er offline';

  @override
  String get friendsMessageNotifications => 'Beskednotifikationer';

  @override
  String get friendsMessageNotificationsSubtitle =>
      'Vis et banner, når en ven sender dig en besked';

  @override
  String get friendsMuteDuringPlayback => 'Skjul under afspilning';

  @override
  String get friendsMuteDuringPlaybackSubtitle =>
      'Ingen beskedbannere, mens en video eller et spil kører';

  @override
  String get friendsSaveFailed => 'Kunne ikke gemme dine indstillinger.';

  @override
  String get chatNew => 'Ny besked';

  @override
  String get chatNewSubtitle => 'Start en chat med en ven';

  @override
  String get chatNewGroup => 'Ny gruppe';

  @override
  String get chatNewGroupSubtitle => 'Chat med flere venner på én gang';

  @override
  String get chatNone => 'Ingen beskeder endnu.';

  @override
  String get chatYou => 'Dig';

  @override
  String chatYouSaid(String text) {
    return 'Dig: $text';
  }

  @override
  String get chatPhoto => 'Billede';

  @override
  String get chatEmoji => 'Emoji';

  @override
  String get chatEmojiSearch => 'Søg efter emojis';

  @override
  String get chatNoRecentEmoji => 'Ingen seneste emojis';

  @override
  String get chatViewPhoto => 'Vis foto';

  @override
  String get chatHint => 'Skriv en besked';

  @override
  String get chatAttach => 'Send et foto';

  @override
  String get chatEdited => 'redigeret';

  @override
  String get chatSeen => 'Set';

  @override
  String get chatSent => 'Sendt';

  @override
  String get chatEditing => 'Redigerer besked';

  @override
  String get chatMessageOptions => 'Beskedmuligheder';

  @override
  String get chatDeleteBody => 'Slet denne besked for alle?';

  @override
  String get chatClear => 'Ryd samtale';

  @override
  String get chatClearBody =>
      'Slet alle beskeder i denne chat for alle deltagere?';

  @override
  String get chatGroupInfo => 'Gruppeinfo';

  @override
  String get chatGroupName => 'Gruppenavn';

  @override
  String chatMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count medlemmer',
      one: '1 medlem',
    );
    return '$_temp0';
  }

  @override
  String get chatOwner => 'Ejer';

  @override
  String get chatAdmin => 'Admin';

  @override
  String get chatMakeAdmin => 'Gør til administrator';

  @override
  String get chatRemoveAdmin => 'Fjern administrator';

  @override
  String get chatRemoveMember => 'Fjern fra gruppe';

  @override
  String get chatAddMember => 'Tilføj personer';

  @override
  String get chatNobodyToAdd => 'Ingen flere at tilføje.';

  @override
  String get chatLeave => 'Forlad gruppen';

  @override
  String get chatLeaveBody =>
      'Forlad denne gruppe? Nogen skal tilføje dig igen, før du kan komme tilbage.';

  @override
  String get chatCreate => 'Opret gruppe';

  @override
  String get chatPickMembers => 'Vælg mindst to venner';

  @override
  String chatNewMessageFrom(String name) {
    return 'Ny besked fra $name';
  }

  @override
  String get chatImageTooLarge => 'Det billede fylder over 8 MB.';

  @override
  String get chatImageUnsupported =>
      'Kun PNG-, JPEG-, GIF- og WebP-billeder kan sendes.';

  @override
  String get embeddedBrowserNotAvailable =>
      'Integreret browser er ikke tilgængelig på denne platform.';

  @override
  String get adminRestartServerConfirmation =>
      'Er du sikker på, at du vil genstarte serveren?';

  @override
  String get adminShutdownServerConfirmation =>
      'Er du sikker på, at du vil lukke serveren ned? Du skal genstarte den manuelt.';

  @override
  String get internal => 'Indre';

  @override
  String get idle => 'Ledig';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'Ingen brugere fundet';

  @override
  String get adminNoUsersMatchSearch => 'Ingen brugere matcher din søgning';

  @override
  String get adminNoDevicesFound => 'Ingen enheder fundet';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'Ingen enheder matcher de aktuelle filtre';

  @override
  String get remoteAccess => 'Fjernadgang';

  @override
  String get localOnly => 'Kun lokalt';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'Medieanalyse kunne ikke indlæses';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'Kombineret analyse på tværs af alle mediebiblioteker.';

  @override
  String get analyticsTopArtists => 'Top kunstnere';

  @override
  String get analyticsTopAuthors => 'Topforfattere';

  @override
  String get analyticsTopContributors => 'Topbidragydere';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count biblioteker',
      one: '1 bibliotek',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'Ingen indekserede medietotaler er tilgængelige for dette valg endnu.';

  @override
  String get analyticsLibraryDetails => 'Bibliotek detaljer';

  @override
  String get analyticsLibraryBreakdown => 'Bibliotekets opdeling';

  @override
  String get analyticsNoLibrariesAvailable =>
      'Ingen biblioteker er tilgængelige.';

  @override
  String get analyticsLibraryShare => 'Andel af elementer pr. bibliotek';

  @override
  String get analyticsTopRating => 'Mest almindelige aldersgrænse';

  @override
  String get analyticsTypicalRuntime => 'Typisk spilletid';

  @override
  String analyticsShareOfItems(String percent) {
    return '$percent% af elementerne';
  }

  @override
  String get adminServerAdministrationTitle => 'Server administration';

  @override
  String get adminServerPathData => 'Data';

  @override
  String get adminServerPathImageCache => 'Billedcache';

  @override
  String get adminServerPathCache => 'Cache';

  @override
  String get adminServerPathLogs => 'Logfiler';

  @override
  String get adminServerPathMetadata => 'Metadata';

  @override
  String get adminServerPathTranscode => 'Omkode';

  @override
  String get adminServerPathWeb => 'Web';

  @override
  String get adminNoServerPathsReturned =>
      'Ingen serverstier returneret af denne server.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% brugt';
  }

  @override
  String get userActivity => 'Brugeraktivitet';

  @override
  String get systemEvents => 'Systemhændelser';

  @override
  String get needsAttention => 'Har brug for opmærksomhed';

  @override
  String get homeVideos => 'Hjemmevideoer';

  @override
  String get mixedContent => 'Blandet indhold';

  @override
  String get homeVideosAndPhotos => 'Hjemmevideoer og billeder';

  @override
  String get mixedMoviesAndShows => 'Blandede film og serier';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'Ingen optagelser fundet';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return 'Ingen billedsider fundet i .$extension-arkivet.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'Integreret renderer mislykkedes ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'EPUB-gengivelse mislykkedes ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'Manglende lokal fil til læser: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return 'HTTP $status mens du åbner bogdata fra $uri';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'Intet læsbart bogslutpunkt tilgængeligt';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'Ikke-understøttet tegneseriearkivformat: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'CBR-ekstraktionsplugin er ikke tilgængeligt på denne platform.';

  @override
  String get failedToExtractCbrArchive => 'Kunne ikke udtrække .cbr-arkivet.';

  @override
  String get cb7ExtractionUnavailable =>
      'CB7-ekstraktion er ikke tilgængelig på denne platform.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'CB7 ekstraktionsplugin er ikke tilgængelig på denne platform.';

  @override
  String get autoHdrSwitching => 'Automatisk HDR-skift';

  @override
  String get autoHdrSwitchingDescription =>
      'Aktiver automatisk HDR for HDR-videoafspilning og gendan visningstilstand ved afslutning.';

  @override
  String get whenFullscreen => 'Når fuldskærm';

  @override
  String get changeArtwork => 'Skift grafik';

  @override
  String get missing => 'Mangler';

  @override
  String get clearAllArtworkButton => 'Ryd al grafik?';

  @override
  String get clearAllArtworkWarning =>
      'Er du sikker på, at du vil rydde al downloadet grafik?';

  @override
  String get confirmClear => 'Bekræft rydning';

  @override
  String confirmClearMessage(String itemType) {
    return 'Er du sikker på, at du vil rydde dette billede ($itemType)?';
  }

  @override
  String get uploadButton => 'Upload?';

  @override
  String get resolutionLabel => 'Opløsning: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'Vis kun grafik på grænsefladens sprog';

  @override
  String get confirmClearAll => 'Bekræft rydning af alt';

  @override
  String get imageUploadSuccess => 'Billedet blev uploadet!';

  @override
  String imageUploadFailed(String error) {
    return 'Billedet kunne ikke uploades: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'Billedet kunne ikke anvendes: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'Billedet kunne ikke slettes: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'Al grafik kunne ikke ryddes: $error';
  }

  @override
  String get yes => 'Ja';

  @override
  String get posterCategory => 'Plakat';

  @override
  String get backdropsCategory => 'Baggrundsbilleder';

  @override
  String get bannerCategory => 'Banner';

  @override
  String get logoCategory => 'Logo';

  @override
  String get thumbnailCategory => 'Miniature';

  @override
  String get artCategory => 'Grafik';

  @override
  String get discArtCategory => 'Diskgrafik';

  @override
  String get screenshotCategory => 'Skærmbillede';

  @override
  String get boxCoverCategory => 'Coverforside';

  @override
  String get boxRearCoverCategory => 'Coverbagside';

  @override
  String get menuArtCategory => 'Menugrafik';

  @override
  String get confirmItemPoster => 'plakat';

  @override
  String get confirmItemBackdrop => 'baggrundsbillede';

  @override
  String get confirmItemBanner => 'banner';

  @override
  String get confirmItemLogo => 'logo';

  @override
  String get confirmItemThumbnail => 'miniature';

  @override
  String get confirmItemArt => 'grafik';

  @override
  String get confirmItemDiscArt => 'diskgrafik';

  @override
  String get confirmItemScreenshot => 'skærmbillede';

  @override
  String get confirmItemBoxCover => 'coverforside';

  @override
  String get confirmItemBoxRearCover => 'coverbagside';

  @override
  String get confirmItemMenuArt => 'menugrafik';

  @override
  String get resolutionAll => 'Alle';

  @override
  String get resolutionHigh => 'Høj (1080p+)';

  @override
  String get resolutionMedium => 'Mellem (720p)';

  @override
  String get resolutionLow => 'Lav (<720p)';

  @override
  String get sources => 'Kilder';

  @override
  String get audiobookChapters => 'Kapitler';

  @override
  String get audiobookBookmarks => 'Bogmærker';

  @override
  String get audiobookNotes => 'Noter';

  @override
  String get audiobookQueue => 'Kø';

  @override
  String get audiobookTimeline => 'Tidslinje';

  @override
  String get audiobookTimelineEmpty => 'Tidslinjen er tom';

  @override
  String get audiobookFocusedTimeline => 'Fokuseret tidslinje';

  @override
  String get audiobookFullTimeline => 'Fuld tidslinje';

  @override
  String get audiobookExportBookmarks => 'Eksportér bogmærker';

  @override
  String get audiobookExportNotes => 'Eksportér noter';

  @override
  String get audiobookExportAll => 'Eksportér alt';

  @override
  String audiobookExportSuccess(String path) {
    return 'Eksporteret til $path';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'Eksport mislykkedes: $error';
  }

  @override
  String get audiobookLyrics => 'Sangtekster';

  @override
  String get audiobookAddBookmark => 'Tilføj bogmærke';

  @override
  String get audiobookAddNote => 'Tilføj note';

  @override
  String get audiobookEditNote => 'Redigér note';

  @override
  String get audiobookNoteHint => 'Skriv en note til dette tidspunkt';

  @override
  String get audiobookSleepTimer => 'Sleep-timer';

  @override
  String get audiobookSleepOff => 'Fra';

  @override
  String get audiobookSleepEndOfChapter => 'Slut på kapitlet';

  @override
  String get audiobookSleepCustom => 'Tilpasset';

  @override
  String audiobookSleepRemaining(String remaining) {
    return '$remaining tilbage';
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
  String get audiobookPlaybackSpeed => 'Afspilningshastighed';

  @override
  String get audiobookRemainingTime => 'Tilbage';

  @override
  String get audiobookElapsedTime => 'Forløbet';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return 'Tilbage ${seconds}s';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return 'Frem ${seconds}s';
  }

  @override
  String get audiobookPreviousChapter => 'Forrige kapitel';

  @override
  String get audiobookNextChapter => 'Næste kapitel';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'Kapitel $current af $total';
  }

  @override
  String get audiobookNoChapters => 'Ingen kapitler';

  @override
  String get audiobookNoBookmarks => 'Ingen bogmærker endnu';

  @override
  String get audiobookNoNotes => 'Ingen noter endnu';

  @override
  String audiobookBookmarkAdded(String position) {
    return 'Bogmærke tilføjet ved $position';
  }

  @override
  String get audiobookSpeedReset => 'Nulstil til 1,0x';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'Gem';

  @override
  String get audiobookCancel => 'Annullér';

  @override
  String get audiobookDelete => 'Slet';

  @override
  String get subtitlePreferencesDescription =>
      'Skift underteksttilstande, standardsprog, udseende og gengivelsesindstillinger.';

  @override
  String get subtitleRendering => 'Gengivelse af undertekster';

  @override
  String get displayOptions => 'Visningsindstillinger';

  @override
  String get releaseDateAscending => 'Udgivelsesdato (stigende)';

  @override
  String get releaseDateDescending => 'Udgivelsesdato (faldende)';

  @override
  String get groupContributions => 'Gruppér bidrag';

  @override
  String get groupMultipleRoles => 'Gruppér flere roller';

  @override
  String get libraryWriteAccessWarningTitle =>
      'Advarsel om skriveadgang til bibliotek';

  @override
  String get libraryWriteAccessHowToFix => 'Sådan løser du det:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. Giv Jellyfin-tjenestens bruger (f.eks. jellyfin eller Docker PUID/PGID) skriverettigheder til dine mediebiblioteksmapper på serveren.\n\n2. Eller gå til dit Jellyfin-kontrolpanel -> Biblioteker, redigér dette bibliotek, og slå \'Gem grafik i mediemapperne\' fra for at gemme grafikken i Jellyfins interne database.';

  @override
  String get dismiss => 'Afvis';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'Dit bibliotek \"$libraryName\" er indstillet til at gemme grafik direkte i mediemapperne (\'Gem grafik i mediemapperne\' er slået til). Jellyfin har dog testet skriveadgangen og har ikke tilladelse til at skrive filer til denne mappe:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Det ser ud til, at Jellyfin ikke kunne opdatere grafikken. Dit bibliotek er indstillet til at gemme grafik direkte i mediemapperne (\'Gem grafik i mediemapperne\' er slået til). Denne fejl opstår typisk, når Jellyfin-serverprocessen ikke har tilladelse til at skrive filer til dine mediemapper.';

  @override
  String get replay => 'Afspil igen';

  @override
  String get fileInformation => 'Filoplysninger';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'Størrelse: $size  •  Format: $format';
  }

  @override
  String dateCreatedFormat(Object date) {
    return 'Tilføjelsesdato: $date';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'Vis alle ($count) lydspor';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'Vis alle ($count) undertekstspor';
  }

  @override
  String get checkingDirectPlay => 'Kontrollerer Direct Play-understøttelse...';

  @override
  String get directPlayCapabilityLabel => 'Direct Play-understøttelse: ';

  @override
  String get forced => 'Tvungen';

  @override
  String get transcodeContainerNotSupported =>
      'Containerformatet understøttes ikke af afspilleren.';

  @override
  String get transcodeVideoCodecNotSupported => 'Videocodec understøttes ikke.';

  @override
  String get transcodeAudioCodecNotSupported => 'Lydcodec understøttes ikke.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'Undertekstformatet understøttes ikke (kræver indbrænding).';

  @override
  String get transcodeAudioProfileNotSupported =>
      'Lydprofilen understøttes ikke.';

  @override
  String get transcodeVideoProfileNotSupported =>
      'Videoprofilen understøttes ikke.';

  @override
  String get transcodeVideoLevelNotSupported =>
      'Videoniveauet understøttes ikke.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'Videoopløsningen understøttes ikke af denne enhed.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'Videoens bitdybde understøttes ikke.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'Videoens billedhastighed understøttes ikke.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'Filens bitrate overskrider afspillerens streaminggrænse.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'Videoens bitrate overskrider streaminggrænsen.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'Lydens bitrate overskrider streaminggrænsen.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'Antallet af lydkanaler understøttes ikke.';

  @override
  String transcodeAudioCodecWithCodec(String codec) {
    return 'Lydcodec ($codec) understøttes ikke direkte.';
  }

  @override
  String transcodeAudioCodecHintPassthrough(String codec) {
    return 'Tip: Hvis din receiver eller soundbar understøtter $codec, skal du aktivere Lyd-passthrough i Lydindstillinger.';
  }

  @override
  String transcodeAudioChannelsExceeded(int channels) {
    return 'Antal lydkanaler ($channels) overstiger afspillerens grænse.';
  }

  @override
  String get transcodeAudioChannelsHint =>
      'Tip: Juster »Maks. antal lydkanaler« eller nedmiksning af flerkanalslyd i Lydindstillinger.';

  @override
  String get transcodeSubtitleBurnInAssDisabled =>
      'ASS/SSA-undertekster kræver transkodning, fordi direkte afspilning er slået fra.';

  @override
  String get transcodeSubtitleBurnInAssHint =>
      'Tip: Aktiver »Direkte afspilning af ASS/SSA« i Afspilningsindstillinger for at afspille direkte uden transkodning.';

  @override
  String get transcodeSubtitleBurnInPgsDisabled =>
      'PGS-undertekster kræver transkodning, fordi direkte afspilning er slået fra.';

  @override
  String get transcodeSubtitleBurnInPgsHint =>
      'Tip: Aktiver »Direkte afspilning af PGS« i Afspilningsindstillinger for at afspille direkte uden transkodning.';

  @override
  String transcodeSubtitleNotSupportedWithCodec(String codec) {
    return 'Undertekstformatet ($codec) understøttes ikke direkte og skal brændes ind.';
  }

  @override
  String transcodeBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'Filens bitrate ($fileBitrate) overstiger den indstillede streaminggrænse ($maxBitrate).';
  }

  @override
  String transcodeServerBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'Filens bitrate ($fileBitrate) overstiger den streaminggrænse, der er angivet på serveren ($maxBitrate).';
  }

  @override
  String get transcodeBitrateHint =>
      'Tip: Forøg »Maks. streamingbitrate« i Afspilningsindstillinger for at tillade direkte streaming.';

  @override
  String get transcodeResolutionHint =>
      'Tip: Forøg »Maksimal opløsning« i Afspilningsindstillinger for at tillade direkte streaming.';

  @override
  String get transcodeVideoRangeNotSupported =>
      'Videoens dynamiske område (f.eks. Dolby Vision / HDR) understøttes ikke af denne skærm.';

  @override
  String get transcodeDolbyVisionProfile7ElDisabled =>
      'Direkte afspilning af forbedringslaget i Dolby Vision Profile 7 er deaktiveret.';

  @override
  String get transcodeDolbyVisionProfile7ElHint =>
      'Tip: Aktiver »Direkte afspilning af Dolby Vision Profile 7« i Afspilningsindstillinger, hvis din skærm understøtter det.';

  @override
  String get transcodeDolbyVisionFallbackPreferenceTranscode =>
      'Transkodning foretrækkes til Dolby Vision-fallback ifølge brugerindstillingerne.';

  @override
  String get transcodeDolbyVisionFallbackHint =>
      'Tip: Indstil »Dolby Vision-fallback« til »Afspil som HDR10« i Afspilningsindstillinger for at undgå transkodning.';

  @override
  String get transcodeDisplayReportsNoHdr =>
      'Den tilsluttede skærm rapporterer ikke understøttelse af HDR eller Dolby Vision.';

  @override
  String get transcodeDisplayLacksHdr10ForFallback =>
      'Den tilsluttede skærm mangler den HDR10-understøttelse, der kræves til Dolby Vision-fallback.';

  @override
  String get transcodeAudioSampleRateNotSupported =>
      'Lydens samplingsfrekvens understøttes ikke.';

  @override
  String get transcodeAudioBitDepthNotSupported =>
      'Lydens bitdybde understøttes ikke.';

  @override
  String get transcodeRefFramesNotSupported =>
      'Videoens referencebilleder overskrider afspillerens grænser.';

  @override
  String get transcodeAnamorphicVideoNotSupported =>
      'Anamorfisk video understøttes ikke.';

  @override
  String get transcodeInterlacedVideoNotSupported =>
      'Interlaced video understøttes ikke.';

  @override
  String get transcodeSecondaryAudioNotSupported =>
      'Det sekundære lydspor kræver transkodning.';

  @override
  String get transcodeDirectPlayError =>
      'Direkte afspilning understøttes ikke for dette medieformat.';

  @override
  String get sortServerOrder => 'Serverrækkefølge';

  @override
  String get sortAlphabetical => 'Alfabetisk';

  @override
  String get sortReleaseAscending => 'Udgivelsesrækkefølge (stigende)';

  @override
  String get sortReleaseDescending => 'Udgivelsesrækkefølge (faldende)';

  @override
  String get sortCustomDragDrop => 'Tilpasset (træk og slip)';

  @override
  String sortCurrent(String option) {
    return 'Sortering: $option';
  }

  @override
  String get playlistSortOptions =>
      'Sorteringsindstillinger for afspilningsliste';

  @override
  String playlistSortPill(String sort) {
    return 'Sortering: $sort';
  }

  @override
  String playlistFilterPill(String filter) {
    return 'Filter: $filter';
  }

  @override
  String get resetSort => 'Nulstil sortering';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'Se S$season:E$episode igen';
  }

  @override
  String get rewatchPlaylist => 'Se afspilningslisten igen';

  @override
  String get noSubtitlesFound => 'Der blev ikke fundet nogen undertekster.';

  @override
  String get adminControls => 'Administratorkontroller';

  @override
  String get impellerRendering => 'Gengivelsesmotor (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller er Flutters moderne GPU-renderer, der giver jævnere animationer og mindre hakken. På nogle TV-bokse og ældre GPU\'er kan den give grafikfejl eller sort video; slå den fra, hvis du oplever det. Automatisk vælger den bedste standardindstilling til din enhed. Genstart Moonfin for at anvende ændringen.';

  @override
  String get impellerAuto => 'Automatisk';

  @override
  String get impellerOn => 'Til';

  @override
  String get impellerOff => 'Fra';

  @override
  String get impellerRestartTitle => 'Genstart påkrævet';

  @override
  String get impellerRestartMessage =>
      'Moonfin skal genstartes for at skifte gengivelsesmotor. Luk appen nu, og åbn den igen for at anvende ændringen.';

  @override
  String get impellerCloseNow => 'Luk appen nu';

  @override
  String get adminRefreshLibrary => 'Opdatér bibliotek';

  @override
  String get adminRefreshAllLibraries => 'Opdatér alle biblioteker';

  @override
  String get adminRepoSortDateOldest => 'Tilføjelsesdato (ældste først)';

  @override
  String get adminRepoSortDateNewest => 'Tilføjelsesdato (nyeste først)';

  @override
  String get adminRepoSortNameAsc => 'Alfabetisk (A til Å)';

  @override
  String get adminRepoSortNameDesc => 'Alfabetisk (Å til A)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'Indlæser serveranalyse... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'Match kilden';

  @override
  String get imdbTop250Movies => 'IMDb Top 250-film';

  @override
  String get imdbTop250TvShows => 'IMDb Top 250-serier';

  @override
  String get imdbMostPopularMovies => 'Mest populære film på IMDb';

  @override
  String get imdbMostPopularTvShows => 'Mest populære serier på IMDb';

  @override
  String get imdbLowestRatedMovies => 'Lavest bedømte film på IMDb';

  @override
  String get imdbTopEnglishMovies =>
      'Bedst bedømte engelsksprogede film på IMDb';

  @override
  String get addToWatchlist => 'Tilføj til se-liste';

  @override
  String get removeFromWatchlist => 'Fjern fra se-liste';

  @override
  String get watchlistUpdateFailed => 'Kunne ikke opdatere se-listen';

  @override
  String get adminSearchParameters => 'Søgeparametre';

  @override
  String get adminCurrentMetadata => 'Aktuelle metadata';

  @override
  String get adminLabelYear => 'År';

  @override
  String get adminReplaceImages => 'Erstat eksisterende billeder';

  @override
  String get adminBackToSearch => 'Tilbage til søgekriterier';

  @override
  String get grouping => 'Gruppering';

  @override
  String get groupByType => 'Grupper efter type';

  @override
  String get playlistTypes => 'Typer af afspilningslister';

  @override
  String get playlistTypeVideo => 'Video';

  @override
  String get playlistTypeMusicVideo => 'Musikvideo';

  @override
  String get playlistTypeAudio => 'Lyd (musik)';

  @override
  String get playlistTypeAudiobook => 'Lydbog';

  @override
  String get playlistTypeBook => 'Bog';

  @override
  String get playlistTypePhoto => 'Billede';

  @override
  String get playlistTypeMixed => 'Blandet';

  @override
  String get videoPlaylistsSection => 'Videoafspilningslister';

  @override
  String get musicVideoPlaylistsSection => 'Afspilningslister med musikvideoer';

  @override
  String get audioPlaylistsSection => 'Lydafspilningslister';

  @override
  String get audiobookPlaylistsSection => 'Afspilningslister til lydbøger';

  @override
  String get bookPlaylistsSection => 'Afspilningslister til bøger';

  @override
  String get photoPlaylistsSection => 'Afspilningslister med fotos';

  @override
  String get mixedPlaylistsSection => 'Blandede afspilningslister';

  @override
  String get currentTime => 'Aktuelt tidspunkt';

  @override
  String get playbackTimeDisplay => 'Tid ved afspilningslinje';

  @override
  String get settingsPlaybackTimeDisplayDescription =>
      'Vælg, hvilke tidsangivelser der vises ved fremskridtslinjen for afspilning.';

  @override
  String get playbackTimeTotal => 'Samlet varighed';

  @override
  String get playbackTimeRemaining => 'Resterende tid';

  @override
  String get playbackTimeEndsAt => 'Slutter';

  @override
  String get playbackTimeElapsed => 'Forløbet tid';

  @override
  String get playbackTimeVideoSection => 'Videoafspiller';

  @override
  String get playbackTimeMusicSection => 'Musikafspiller';

  @override
  String get playbackTimeSlotDescription =>
      'Vælg, hvad der vises her, eller skjul det.';

  @override
  String get playbackTimeAboveBarLeft => 'Over bjælken, venstre';

  @override
  String get playbackTimeAboveBarCenter => 'Over bjælken, midten';

  @override
  String get playbackTimeAboveBarRight => 'Over bjælken, højre';

  @override
  String get playbackTimeBelowBarLeft => 'Under bjælken, venstre';

  @override
  String get playbackTimeBelowBarCenter => 'Under bjælken, midten';

  @override
  String get playbackTimeBelowBarRight => 'Under bjælken, højre';

  @override
  String get settingsMusicPlaybackTimeDescription =>
      'Vælg, hvad der vises på højre side af fremskridtslinjen for musik.';

  @override
  String get groupByTitle => 'Grupper efter';

  @override
  String get groupByDecade => 'Årti (år)';

  @override
  String get groupByParentalRating => 'Aldersgrænse';

  @override
  String get groupByStudio => 'Studie';

  @override
  String get showAlphabeticalFilters => 'Vis alfabet';

  @override
  String get libraryFolderView => 'Mappevisning';

  @override
  String get personalRatingStyle => 'Stil for personlig bedømmelse';

  @override
  String get personalRatingThumbs => 'Synes godt om / synes ikke om';

  @override
  String get personalRatingStars => '5 stjerner';

  @override
  String get personalRatingNumeric => 'Numerisk score ud af 10';

  @override
  String get personalRatingIntervals => 'Bedømmelsesintervaller';

  @override
  String get personalRatingIntervalWhole => 'Hele (1)';

  @override
  String get personalRatingIntervalHalf => 'Halve (0,5)';

  @override
  String get personalRatingIntervalQuarter => 'Kvarte (0,25)';

  @override
  String get rate => 'Bedøm';

  @override
  String get like => 'Synes godt om';

  @override
  String get dislike => 'Kan ikke lide';

  @override
  String get personalRatingClear => 'Fjern bedømmelse';

  @override
  String get personalRatingRated => 'Bedømt';

  @override
  String get personalRatingMine => 'Min bedømmelse';

  @override
  String get personalRatingSaveFailed => 'Kunne ikke gemme bedømmelsen';

  @override
  String get increase => 'Forøg';

  @override
  String get decrease => 'Mindsk';

  @override
  String personalRatingOutOfTen(String rating) {
    return '$rating / 10';
  }

  @override
  String personalRatingOutOfFive(String rating) {
    return '$rating / 5';
  }

  @override
  String get filterInProgress => 'I gang';

  @override
  String get filterUnreleased => 'Ikke udgivet';

  @override
  String get filterTrailers => 'Trailere';

  @override
  String get filterExtras => 'Ekstramateriale';

  @override
  String get filterThemeSongs => 'Temasange';

  @override
  String get filterThemeVideos => 'Temavideoer';

  @override
  String get source => 'Kilde';

  @override
  String get years => 'Årstal';

  @override
  String get audioLanguage => 'Lydsprog';

  @override
  String get subtitleLanguage => 'Undertekstsprog';

  @override
  String get clearFilters => 'Ryd filtre';

  @override
  String get seerrShortcutsRow => 'Gennemse Seerr';

  @override
  String get seerrReleased => 'Udgivet';

  @override
  String get seerrMinRating => 'Minimumsbedømmelse';

  @override
  String get seerrMinVotes => 'Minimum antal stemmer';

  @override
  String get seerrOriginalLanguage => 'Originalsprog';

  @override
  String get seerrRuntime => 'Spilletid';

  @override
  String get seerrStatusReturning => 'Vender tilbage';

  @override
  String get seerrStatusPlanned => 'Planlagt';

  @override
  String get seerrStatusInProduction => 'I produktion';

  @override
  String get seerrStatusCanceled => 'Annulleret';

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
  String get subtitleHdrSeparate => 'Separat HDR-stil';

  @override
  String get subtitleHdrSeparateSubtitle =>
      'Hvid er meget lysere i HDR end i SDR, så en mere dæmpet stil her mindsker blænding';

  @override
  String get subtitleBold => 'Fed tekst';

  @override
  String get subtitleStrokeWidth => 'Tekstkonturens bredde';

  @override
  String get subtitleFont => 'Skrifttype';

  @override
  String get subtitleFontDescription =>
      'Skrifttyper downloades fra Google Fonts, første gang du vælger dem';

  @override
  String subtitleFontDownloadFailed(String font) {
    return 'Kunne ikke downloade $font';
  }

  @override
  String get subtitleShadow => 'Tekstskygge';

  @override
  String get subtitleShadowIntensity => 'Skyggeintensitet';

  @override
  String get subtitleShadowOffset => 'Skyggeforskydning';

  @override
  String get subtitleShadowBlur => 'Skyggesløring';

  @override
  String get scrollSensitivity => 'Rullefølsomhed';

  @override
  String get scrollSensitivitySubtitle =>
      'Hvor langt ét hak på musehjulet ruller';

  @override
  String get mediaDetailsAndSpoilers => 'Mediedetaljer og spoilere';

  @override
  String get openTrailersExternally => 'Åbn trailere i ekstern app';

  @override
  String get openTrailersExternallySubtitle =>
      'Trailere åbnes i YouTube-appen eller browseren i stedet for i den indbyggede afspiller';

  @override
  String get hideDetailsMediaDescription => 'Skjul mediebeskrivelse';

  @override
  String get hideDetailsMediaDescriptionSubtitle =>
      'Skjul beskrivelsen for filmen eller afsnittet.';

  @override
  String get toggleMediaDescriptionVisibility =>
      'Skift synlighed for mediebeskrivelser';

  @override
  String get toggleMediaDescriptionVisibilityDescription =>
      'Skjul mediebeskrivelser på forskellige detaljesider.';

  @override
  String get mediaDescriptionVisibilityTitle =>
      'Synlighed for mediebeskrivelser';

  @override
  String get hideMediaDescriptionMovie => 'Filmsider';

  @override
  String get hideMediaDescriptionMovieSubtitle =>
      'Skjul beskrivelser på detaljesider for film';

  @override
  String get hideMediaDescriptionShow => 'Seriesider';

  @override
  String get hideMediaDescriptionShowSubtitle =>
      'Skjul beskrivelser på detaljesider for tv-serier';

  @override
  String get hideMediaDescriptionSeason => 'Sæsonsider';

  @override
  String get hideMediaDescriptionSeasonSubtitle =>
      'Skjul beskrivelser på detaljesider for sæsoner';

  @override
  String get hideMediaDescriptionEpisode => 'Afsnitssider';

  @override
  String get hideMediaDescriptionEpisodeSubtitle =>
      'Skjul beskrivelser på detaljesider for afsnit, afsnitslister for sæsoner og afspillerpanelet';

  @override
  String get hideMediaDescriptionBoxSet => 'Samlingssider';

  @override
  String get hideMediaDescriptionBoxSetSubtitle =>
      'Skjul beskrivelser på sider for samlinger og bokssæt';

  @override
  String get detailUseSeriesThumbnails => 'Brug seriens miniaturebilleder';

  @override
  String get detailUseSeriesThumbnailsSubtitle =>
      'Erstat alle miniaturebilleder på den klassiske detaljeside med seriens miniaturebillede';

  @override
  String get minimalistEpisodeDetails => 'Afsnitsdetaljer i Minimalistisk';

  @override
  String get minimalistEpisodeDetailsSubtitle =>
      'Vis hvert afsnits beskrivelse, spilletid og fremskridt på afsnitskortene i Minimalistisk.';

  @override
  String get hideHomeMediaDescription => 'Skjul mediebeskrivelse';

  @override
  String get hideHomeMediaDescriptionSubtitle =>
      'Skjul beskrivelsen for filmen eller afsnittet.';

  @override
  String get hideHomeWatchProgress => 'Skjul afspilningsfremskridt';

  @override
  String get hideHomeWatchProgressSubtitle =>
      'Skjul fremskridtsbjælken på plakater, du er begyndt at se.';

  @override
  String get hideHomeUnwatchedCount => 'Skjul antal af usete elementer';

  @override
  String get hideHomeUnwatchedCountSubtitle =>
      'Skjul det badge, der viser, hvor mange afsnit du mangler at se.';

  @override
  String get continueWatchingAndNextUpHeader => 'Fortsæt med at se og Næste';

  @override
  String get setupSkip => 'Spring opsætning over';

  @override
  String get setupNavbarQuestion => 'Hvor skal navigationen placeres?';

  @override
  String get setupMediaBarQuestion => 'Hvordan skal toppen af Hjem se ud?';

  @override
  String get setupHomeRowsQuestion => 'Hvordan skal dine rækker se ud?';

  @override
  String get setupDetailQuestion =>
      'Hvordan skal en film eller serie se ud, når du åbner den?';

  @override
  String get setupTourQuestion =>
      'Du er klar. Her er, hvad der ellers findes her.';

  @override
  String get setupPlaybackLanguages => 'Afspilningssprog';

  @override
  String get setupOptional => 'Valgfri';

  @override
  String get setupStyleClassic => 'Klassisk';

  @override
  String get setupStyleModern => 'Moderne';

  @override
  String get setupRowsClassicHint =>
      'Kompakt. Flere rækker på skærmen ad gangen.';

  @override
  String get setupRowsModernHint => 'Større kort med titler nedenunder.';

  @override
  String get setupRowsCarouselHint =>
      'Plakater med et stort detaljepanel nedenunder.';

  @override
  String get setupDetailClassicHint => 'Alt centreret i én kolonne.';

  @override
  String get setupDetailModernHint =>
      'Filmisk med faner til medvirkende og ekstramateriale.';

  @override
  String get setupStyleSpotlight => 'Spotlight';

  @override
  String get setupDetailSpotlightHint =>
      'Stort topbillede med popup-kort til medvirkende og ekstramateriale.';

  @override
  String get setupStyleNouveau => 'Nouveau';

  @override
  String get setupDetailNouveauHint =>
      'Fuldskærm med sektionerne stablet i stedet for faner.';

  @override
  String get setupStyleMinimalist => 'Minimalistisk';

  @override
  String get setupDetailMinimalistHint =>
      'Grafik, én afspilningsknap og afsnittene.';

  @override
  String get setupStyleStage => 'Scene';

  @override
  String get setupDetailStageHint =>
      'Plakaten forrest med Afspil nedenunder og detaljerne ved siden af.';

  @override
  String get setupStylePremiere => 'Premiere';

  @override
  String get setupDetailPremiereHint =>
      'Titlen centreret over et baggrundsbillede i fuld skærm med alt andet længere nede på siden.';

  @override
  String get setupStyleQuickLook => 'Hurtigt overblik';

  @override
  String get setupDetailQuickLookHint =>
      'Et panel over den skærm, du var på, med afspilning og det vigtigste – og hele siden kun et tryk væk.';

  @override
  String get setupStyleFrost => 'Frost';

  @override
  String get setupDetailFrostHint =>
      'Titlen i et glasvindue over sløret grafik med faner under knapperne.';

  @override
  String get setupStyleMarquee => 'Marquee';

  @override
  String get setupDetailMarqueeHint =>
      'Oplyste faner over titlen, en billet til afspilning og hver del af siden under sin egen fane.';

  @override
  String get marqueeNowShowing => 'Vises nu';

  @override
  String get marqueeDirectorsWriters => 'Instruktører og manuskriptforfattere';

  @override
  String get marqueePartOf => 'En del af';

  @override
  String marqueeEpisodeNumber(int episode) {
    return 'E$episode';
  }

  @override
  String marqueeEpisodeRange(int first, int last) {
    return 'E$first-$last';
  }

  @override
  String get marqueeDirectPlayYes => 'Direkte afspilning på denne enhed';

  @override
  String get marqueeEpisodeDetails => 'Afsnitsdetaljer';

  @override
  String get marqueeOpenSeason => 'Åbn sæson';

  @override
  String get marqueeNowReading => 'Læses nu';

  @override
  String marqueeSeriesBook(String series, int number) {
    return '$series, bog $number';
  }

  @override
  String marqueeChapterOf(int number, int count) {
    return 'Kapitel $number af $count';
  }

  @override
  String get marqueePerson => 'Person';

  @override
  String marqueeInTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'I $count titler',
      one: 'I 1 titel',
    );
    return '$_temp0';
  }

  @override
  String get marqueeComingSoon => 'Kommer snart';

  @override
  String get marqueeNotInLibrary => 'Ikke i dit bibliotek';

  @override
  String marqueeRequestedOn(String date) {
    return 'Anmodet $date';
  }

  @override
  String get marqueeArtist => 'Kunstner';

  @override
  String marqueeItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementer',
      one: '1 element',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count film',
      one: '1 film',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmOf(int position, int count) {
    return '$position af $count';
  }

  @override
  String marqueeInLibrary(int count) {
    return '$count i dit bibliotek';
  }

  @override
  String get marqueeDirectPlayNo => 'Transkodes på denne enhed';

  @override
  String get setupNavbarStyleQuestion => 'Hvordan skal bundbjælken se ud?';

  @override
  String get setupTopNavbarStyleQuestion => 'Hvordan skal topbjælken se ud?';

  @override
  String get setupSidebarStyleQuestion => 'Hvordan skal sidebjælken se ud?';

  @override
  String get setupNavbarStyleDockHint =>
      'En svævende pille med tekst under hver fane.';

  @override
  String get setupNavbarStyleSplitHint =>
      'Søg får sin egen knap, og bjælken trækker sig sammen, mens du ruller.';

  @override
  String get setupNavbarStyleStripHint =>
      'En bjælke i fuld bredde langs underkanten.';

  @override
  String get setupPickALook => 'Vælg et udseende';

  @override
  String get setupTourMoreHeader => 'Der venter mere i Indstillinger';

  @override
  String get setupTourBulletRequests => 'Seerr-anmodninger';

  @override
  String get setupTourBulletThemes => 'Brugerdefinerede temaer';

  @override
  String get setupTourBulletDownloads => 'Offline-downloads';

  @override
  String get setupTourBulletMore => 'Og meget mere';

  @override
  String setupStepOf(int current, int total) {
    return 'Trin $current af $total';
  }

  @override
  String get setupCurrent => 'Nuværende';

  @override
  String get setupMoonbaseTitle => 'Tilføj Moonbase til din server';

  @override
  String get setupMoonbaseHint =>
      'Et gratis serverplugin, der låser op for mere i Moonfin';

  @override
  String get setupMoonbaseIntro =>
      'Moonbase er gratis og kører på din server. Med den får Moonfin:';

  @override
  String get setupMoonbaseAskAdmin =>
      'Kun en serveradministrator kan installere det. Send vedkommende dette link.';

  @override
  String get setupMoonbaseManualSteps =>
      'Det kræver et par trin på din server at installere den. Du finder dem alle via dette link.';

  @override
  String get setupMoonbaseInstalling => 'Installerer Moonbase...';

  @override
  String get setupMoonbaseInstalled =>
      'Moonbase er installeret. Den aktiveres, når serveren genstarter, hvilket stopper alt, der afspilles lige nu.';

  @override
  String get setupMoonbaseRestarting =>
      'Serveren genstarter. Moonbase slås til, så snart den er tilbage.';

  @override
  String get moonbaseFeatureSync =>
      'Indstillinger synkroniseret på tværs af dine enheder';

  @override
  String get moonbaseFeatureRatings => 'Ekstra bedømmelser og TMDB-anmeldelser';

  @override
  String get moonbaseFeatureRows => 'Tilpassede rækker fra dine favoritlister';

  @override
  String get moonbaseFeatureGames => 'Retrospil med synkroniserede gemmefiler';

  @override
  String get moonbaseFeatureCalendar => 'En kalender over, hvad der er på vej';

  @override
  String get moonbaseFeatureCollections =>
      'Din egen rækkefølge for hver samling';

  @override
  String get moonbaseFeatureMessages => 'Beskeder fra din serveradministrator';

  @override
  String setupMoonbaseInstallFailed(String error) {
    return 'Moonbase kunne ikke installeres. $error';
  }

  @override
  String get setupTvHint =>
      'Op og ned for at forhåndsvise · OK for at vælge · Tilbage to gange for at springe over';

  @override
  String get setupNavbarTopHint => 'Faner øverst på skærmen.';

  @override
  String get setupNavbarLeftHint => 'En smal ikonbjælke langs venstre side.';

  @override
  String get setupNavbarBottomHint =>
      'Faner langs underkanten, nemme at nå med tommelfingeren.';

  @override
  String get setupMediaBarMoonfinHint =>
      'Stort baggrundsbillede med titel, detaljer og oversigt lagt hen over.';

  @override
  String get setupMediaBarMakdHint =>
      'Stort baggrundsbillede med et stort titellogo i fokus.';

  @override
  String get setupMediaBarBookshelfHint =>
      'Titler stillet på hylde som bogrygge, hvor den fremhævede vender forsiden ud.';

  @override
  String get setupMediaBarGalleryHint =>
      'Den fremhævede titel vist stort med de næste på række ved siden af.';

  @override
  String get setupMediaBarBannerHint =>
      'Et kortere banner over dine rækker, så der er plads til flere på skærmen.';

  @override
  String get setupMediaBarAyaHint =>
      'Grafik først i et indrammet panel med dine rækker lige nedenunder.';

  @override
  String get setupMediaBarOffHint =>
      'Intet fremhævet område. Hjem åbner direkte på dine rækker.';

  @override
  String get runSetupAgain => 'Kør opsætning igen';

  @override
  String get serverMessages => 'Beskeder';

  @override
  String get serverMessagesEmpty => 'Ingen beskeder fra din server endnu';

  @override
  String get serverMessagesMarkAllRead => 'Markér alle som læst';

  @override
  String get serverMessagesShowButton => 'Vis beskedknap';

  @override
  String get serverMessagesShowButtonSubtitle =>
      'Tilføjer en knap i menuen til beskeder fra din serveradministrator';

  @override
  String get showBookDiscoverTab => 'Vis Udforsk i bogbiblioteket';

  @override
  String get showBookDiscoverTabDescription =>
      'Gennemse titler fra Open Library og LibriVox i dine bog- og lydbogsbiblioteker';

  @override
  String get bookFoldersAsSeries => 'Behandl bogmapper som serier';

  @override
  String get bookFoldersAsSeriesDescription =>
      'Behandl mapper med bøger som serier i stedet for at bruge de enkelte bøgers metadata';

  @override
  String get autoDownloadNewEpisodes => 'Download nye afsnit automatisk';

  @override
  String get autoDownloadStop => 'Stop automatisk download';

  @override
  String autoDownloadKeepUnwatchedSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Downloader nye afsnit, op til $count usete ad gangen',
      one: 'Downloader nye afsnit, op til 1 uset ad gangen',
      zero: 'Downloader alle nye afsnit',
    );
    return '$_temp0';
  }

  @override
  String autoDownloadStopSubtitle(String quality) {
    return 'Til • $quality';
  }

  @override
  String get autoDownloadTranscodedForegroundNote =>
      'Transkodede kvaliteter downloades kun, mens Moonfin er åben. Originalkvalitet downloades også i baggrunden.';

  @override
  String get autoDownloadTranscodedRunningNote =>
      'Transkodede downloads kan ikke fortsætte efter en afbrydelse og starter forfra. Originalkvalitet kan fortsætte.';

  @override
  String get autoDownloadForegroundOnly =>
      'Downloades kun, mens Moonfin er åben';

  @override
  String get autoDownloadQualityTitle => 'Kvalitet til automatisk download';

  @override
  String autoDownloadEnabledFor(String title) {
    return 'Automatisk download aktiveret for $title';
  }

  @override
  String autoDownloadStoppedFor(String title) {
    return 'Automatisk download stoppet for $title';
  }

  @override
  String get smartDownloadsSection => 'Smarte downloads';

  @override
  String get smartDownloadsEnable => 'Download næste afsnit';

  @override
  String get smartDownloadsEnableDescription =>
      'Når du er færdig med et afsnit på en hvilken som helst enhed, downloader Moonfin de næste. Afsnit, som Moonfin downloader, slettes, når de er set.';

  @override
  String get smartDownloadsKeepReady => 'Afsnit, der beholdes downloadet';

  @override
  String smartDownloadsKeepReadySubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Holder de næste $count afsnit downloadet',
      one: 'Holder det næste afsnit downloadet',
    );
    return '$_temp0';
  }

  @override
  String get smartDownloadsKeepReadyLowered =>
      'Allerede downloadede afsnit bliver på din enhed. Det nye antal gælder for fremtidige downloads.';

  @override
  String get autoDownloadSection => 'Automatiske downloads';

  @override
  String get autoDownloadEnable => 'Aktiver automatiske downloads';

  @override
  String get autoDownloadEnableSubtitle =>
      'Downloader nye afsnit af de serier, du følger. Eksisterende afsnit kan stadig downloades manuelt.';

  @override
  String get autoDownloadKeepUnwatched => 'Behold usete afsnit';

  @override
  String get autoDownloadKeepAll => 'Alle';

  @override
  String get autoDownloadDelete => 'Slet downloadede afsnit';

  @override
  String get autoDownloadDeleteFollowedSubtitle =>
      'Hvornår downloadede afsnit fra serier, du følger, fjernes, når du har set dem';

  @override
  String get removeWatchedDownloads => 'Fjern sete downloads';

  @override
  String get removeWatchedDownloadsSubtitle =>
      'Hvornår afsnit og film, du selv har downloadet, fjernes. Kun dem, du ser efter at have slået dette til, fjernes';

  @override
  String get removeWatchedAsk => 'Spørg mig';

  @override
  String get deleteFinishedDownloadTitle => 'Slet dette download?';

  @override
  String deleteFinishedDownloadMessage(String title) {
    return 'Du er færdig med $title. Slet downloadet for at frigøre plads, eller behold det, så du ikke bliver spurgt igen.';
  }

  @override
  String get notNow => 'Ikke nu';

  @override
  String get keepDownloaded => 'Behold downloadet';

  @override
  String get keepDownloadedSubtitle =>
      'Fjern aldrig dette automatisk, når det er set';

  @override
  String get autoDownloadDeleteNever => 'Aldrig';

  @override
  String get autoDownloadDeleteImmediately => 'Lige efter at have set det';

  @override
  String get autoDownloadDeleteAfterDay => '1 dag efter at have set det';

  @override
  String get autoDownloadDeleteAfterWeek => '1 uge efter at have set det';

  @override
  String get autoDownloadBackgroundRefresh => 'Tjek i baggrunden';

  @override
  String get autoDownloadBackgroundRefreshSubtitle =>
      'Tillad systemet at tjekke for nye afsnit jævnligt, mens Moonfin er lukket';

  @override
  String get autoDownloadBackgroundRefreshDenied =>
      'Opdatering i baggrunden er slået fra for Moonfin. Slå det til i iOS-indstillinger.';

  @override
  String get autoDownloadBackgroundRestrictedAndroid =>
      'Baggrundsforbrug er begrænset for Moonfin i Android-indstillinger.';

  @override
  String get autoDownloadCheckNow => 'Tjek nu';

  @override
  String get autoDownloadChecking => 'Tjekker...';

  @override
  String get autoDownloadNeverChecked => 'Ikke tjekket endnu';

  @override
  String autoDownloadLastCheck(String when, int queued) {
    String _temp0 = intl.Intl.pluralLogic(
      queued,
      locale: localeName,
      other: '$queued afsnit sat i kø',
      one: '1 afsnit sat i kø',
      zero: 'intet nyt',
    );
    return 'Seneste tjek $when: $_temp0';
  }

  @override
  String autoDownloadLastCheckFailed(String when, String error) {
    return 'Seneste tjek $when mislykkedes: $error';
  }

  @override
  String get autoDownloadFollowedSeries => 'Fulgte serier';

  @override
  String get autoDownloadNoSubscriptions =>
      'Åbn en serie, og vælg „Download nye afsnit automatisk“ i dens downloadmenu';

  @override
  String get autoDownloadRemove => 'Stop med at følge';

  @override
  String get autoDownloadStorageFull => 'Ikke nok lagerplads';

  @override
  String get autoDownloadWaitingForWifi => 'Venter på Wi-Fi';

  @override
  String get downloadNotificationRunning => 'Henter';

  @override
  String downloadNotificationRunningBatch(int done, int total) {
    return 'Downloader ($done/$total)';
  }

  @override
  String downloadNotificationProgress(String name, int percent) {
    return '$name — $percent %';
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
      other: 'Downloads fuldført',
      one: 'Download fuldført',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSaved(String name) {
    return '$name gemt til offlinebrug';
  }

  @override
  String downloadNotificationSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementer gemt til offlinebrug',
      one: '1 element gemt til offlinebrug',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSeriesEpisodes(String series, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count afsnit',
      one: '1 afsnit',
    );
    return '$series: $_temp0';
  }

  @override
  String get downloadNotificationFailedTitle => 'Download mislykkedes';

  @override
  String downloadNotificationFailedBody(String name, String error) {
    return '$name: $error';
  }

  @override
  String get serverMessagesNotificationTitle => 'Fjernbesked';

  @override
  String get serverMessagesNotificationReceived => 'Besked modtaget';

  @override
  String get downloadStorageLimitReached =>
      'Lagergrænsen er nået. Frigør plads, eller øg grænsen.';

  @override
  String downloadNotEnoughStorage(String needed, String free) {
    return 'Ikke nok lagerplads: $needed påkrævet, $free ledig';
  }

  @override
  String get autoDownloadStorageFullTitle =>
      'Ikke nok lagerplads til nye afsnit';

  @override
  String autoDownloadStorageFullBody(int count, String name, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count afsnit venter på plads.',
      one: '$name kræver $size.',
    );
    return '$_temp0 Frigør plads eller hæv downloadgrænsen.';
  }

  @override
  String get pageTransitions => 'Sideovergange';

  @override
  String get pageTransitionsSubtitle =>
      'Justerer udtoningstiden ved skift mellem sider';

  @override
  String get navigationSpeed => 'Navigationshastighed';

  @override
  String get navigationSpeedSubtitle =>
      'Justerer, hvor hurtigt fokusmarkeringen flytter sig mellem elementer og rækker';

  @override
  String get modernCardsTransitionSpeed =>
      'Overgangshastighed for moderne kort';

  @override
  String get modernCardsTransitionSpeedSubtitle =>
      'Justerer animationshastigheden, når fokuserede moderne kort udvides';

  @override
  String get animationSpeedExtraSlow => 'Ekstra langsom';

  @override
  String get animationSpeedSlow => 'Langsom';

  @override
  String get animationSpeedMedium => 'Mellem';

  @override
  String get animationSpeedFast => 'Hurtig';

  @override
  String get animationSpeedOff => 'Fra';

  @override
  String get pageTransitionFadeNone => 'Ingen udtoning';

  @override
  String get pageTransitionFadeShort => 'Kort udtoning';

  @override
  String get pageTransitionFadeMedium => 'Mellemlang udtoning';

  @override
  String get pageTransitionFadeLong => 'Lang udtoning';

  @override
  String get siriRemoteSwipeSensitivity => 'Følsomhed for swipe på pegefelt';

  @override
  String get siriRemoteSwipeSensitivityDescription =>
      'Hvor langt fokus flytter sig for hvert swipe på Siri Remote-pegefeltet';

  @override
  String get appleTvHomeScreen => 'Apple TV-hjemmeskærm';

  @override
  String get topShelf => 'Top Shelf';

  @override
  String get topShelfDescription =>
      'Hvad Apple TV-hjemmeskærmen viser over Moonfin-ikonet, når det er valgt. Denne indstilling forbliver på denne enhed.';

  @override
  String get topShelfLatestMedia => 'Seneste medier';

  @override
  String get topShelfAppBanner => 'Moonfin-banner';

  @override
  String get keepVideoClearOfDynamicIsland =>
      'Hold video fri af Dynamic Island';

  @override
  String get keepVideoClearOfDynamicIslandDescription =>
      'I liggende retning dækker kamerahuset den ene kant af skærmen. Dette holder billedet væk fra det, hvilket kun gør en forskel for videoer, der er brede nok til at nå så langt ud.';

  @override
  String get bottomNavbarStyle => 'Stil for bundlinje';

  @override
  String get bottomNavbarStyleDock => 'Dock';

  @override
  String get bottomNavbarStyleSplit => 'Opdelt';

  @override
  String get bottomNavbarStyleStrip => 'Bjælke';

  @override
  String get bottomNavbarTabs => 'Faner i bundlinjen';

  @override
  String get bottomNavbarTabsDescription =>
      'Fastgør op til 3 faner mellem Hjem og Dig. Alt andet findes i bundlinjens hub.';

  @override
  String get bottomNavbarTabsAutomatic => 'Automatisk';

  @override
  String get bottomNavbarTabsPinned => 'Fastgjorte';

  @override
  String get bottomNavbarTabsAvailable => 'Tilgængelig';

  @override
  String get bottomNavbarTabsReset => 'Nulstil til automatisk';

  @override
  String get bottomNavbarTabsLimit =>
      'Du kan fastgøre op til 3 faner. Fjern en for at fastgøre en anden.';

  @override
  String get bottomNavbarTabTurnedOff => 'Slået fra under Knapper';

  @override
  String get bottomNavbarSplitSearchNote =>
      'Med stilen „Opdelt“ har Søg altid sin egen knap.';

  @override
  String get bottomNavbarButtonsNote =>
      'Disse afgør, hvad der vises i bundlinjens hub, og hvilke faner du kan fastgøre på bundlinjen. Faner, der allerede er på bundlinjen, vises ikke her.';

  @override
  String get navYou => 'Dig';

  @override
  String get cinemaSkipPrerolls => 'Spring over-knap i biograftilstand';

  @override
  String get cinemaSkipPrerollsDescription =>
      'Vis knappen »Spring over« under trailere, reklamer og andre klip før filmen i biograftilstand.';

  @override
  String get detailsPage => 'Detaljeside';

  @override
  String get storageAndDownloads => 'Lagerplads og downloads';

  @override
  String get integrations => 'Integrationer';

  @override
  String get settingsSync => 'Synkronisering af indstillinger';

  @override
  String get settingsSyncSubtitle =>
      'Synkronisering af Moonbase-plugin og tilpasningsprofiler';

  @override
  String get navigationBar => 'Navigationslinje';

  @override
  String get homeRows => 'Rækker';

  @override
  String get arrangeRows => 'Arranger rækker';

  @override
  String get arrangeRowsSubtitle =>
      'Slå rækker til og fra, og flyt dem med Venstre og Højre';

  @override
  String get homeRowsSubtitle =>
      'Slå rækker til eller fra, og skift deres rækkefølge';

  @override
  String get rowOptions => 'Rækkeindstillinger';

  @override
  String get rowOptionsSubtitle => 'Sortering og indhold for hver række';

  @override
  String get imageTypePerRow => 'Billedtype pr. række';

  @override
  String get externalSources => 'Eksterne kilder';

  @override
  String get qualityAndDecoding => 'Kvalitet og afkodning';

  @override
  String get qualityAndDecodingSubtitle =>
      'Bitrate, opløsning, afkodning, HDR og Dolby Vision';

  @override
  String get skippingAndAutoplay => 'Spring over og automatisk afspilning';

  @override
  String get advancedPlayback => 'Avanceret afspilning';

  @override
  String get advancedPlaybackSubtitle =>
      'Afspillerrouting, eksterne afspillere og mpv';

  @override
  String get advancedPlaybackOpenInExternalPlayer => 'Åbn i ekstern afspiller';

  @override
  String get advancedPlaybackTranscodeHigh =>
      'Transkod stream: Høj kvalitet (1080p)';

  @override
  String get advancedPlaybackTranscodeMedium =>
      'Transkod stream: Mellemkvalitet (720p)';

  @override
  String get advancedPlaybackTranscodeLow =>
      'Transkod stream: Lav kvalitet (480p)';

  @override
  String get settingsAccountSubtitle =>
      'Login, PIN-kode, børnetilstand, forældrekontrol og synkronisering af indstillinger';

  @override
  String get settingsGeneralSubtitle => 'Sprog, ur, input og ydeevne';

  @override
  String get settingsAppearanceSubtitle =>
      'Navigation, startskærm, biblioteker, detaljeside og temaer';

  @override
  String get settingsHomeScreenSubtitle =>
      'Rækker, mediebjælke, udseende og eksterne kilder';

  @override
  String get settingsLibrariesEntrySubtitle =>
      'Synlighed, rækkefølge og sider for biblioteker';

  @override
  String get settingsDetailsPageSubtitle =>
      'Layout, knapper, sektioner, bedømmelser og temasang';

  @override
  String get settingsPlaybackSubtitle =>
      'Afspiller, kvalitet, lyd, undertekster, overspringning og fællesvisninger';

  @override
  String get settingsStorageSubtitle =>
      'Downloads, lagerplacering og billedcache';

  @override
  String get settingsServicesSubtitle => 'Seerr og præstationsbadges';

  @override
  String get settingsSignInSection => 'Login';

  @override
  String get settingsFamilySection => 'Familie';

  @override
  String get settingsServersSection => 'Servere';

  @override
  String get settingsLanguageSection => 'Sprog';

  @override
  String get settingsInputSection => 'Input';

  @override
  String get settingsMotionSection => 'Bevægelse';

  @override
  String get settingsContentsSection => 'Indhold';

  @override
  String get settingsLooksSection => 'Udseende';

  @override
  String get settingsAudioAndSubtitlesSection => 'Lyd og undertekster';

  @override
  String get settingsSkippingAndQueueSection => 'Spring over og kø';

  @override
  String get settingsWatchTogetherSection => 'SyncPlay aktiveret';

  @override
  String get settingsAdvancedSection => 'Fremskreden';

  @override
  String get settingsDecodingAndRenderingSection => 'Afkodning og gengivelse';

  @override
  String get settingsAudioStreamSection => 'Lydspor';

  @override
  String get settingsAudioOutputSection => 'Lydudgang';

  @override
  String get settingsPassthroughSettingsSection => 'Passthrough-indstillinger';

  @override
  String get settingsSeerrHomePageRowsSection => 'Seerr-rækker på Hjem';

  @override
  String get settingsSavedCustomHomeRowsSection =>
      'Gemte brugerdefinerede rækker på Hjem';

  @override
  String get settingsRewatchSection => 'Se igen';

  @override
  String get favoritesSwitchViewSection => 'Skift visning';

  @override
  String get playerSettingsSubtitle =>
      'Betjening, spoling, afspillerknapper og forhåndsvisning';

  @override
  String get siloPasswordChangeTitle => 'Vælg en ny adgangskode';

  @override
  String get siloPasswordChangeMessage =>
      'Denne konto har en midlertidig adgangskode. Vælg en ny for at afslutte login.';

  @override
  String get siloPasswordChangeNew => 'Ny adgangskode';

  @override
  String get siloPasswordChangeConfirm => 'Bekræft ny adgangskode';

  @override
  String get siloPasswordChangeSubmit => 'Skift adgangskode';

  @override
  String siloPasswordChangeTooShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Brug mindst $count tegn',
      one: 'Brug mindst 1 tegn',
    );
    return '$_temp0';
  }

  @override
  String get siloPasswordChangeTooLong => 'Adgangskoden er for lang';

  @override
  String get siloPasswordChangeMismatch =>
      'Adgangskoderne stemmer ikke overens';

  @override
  String get siloPasswordChangeSameAsTemporary =>
      'Vælg en anden adgangskode end den midlertidige';

  @override
  String get siloPasswordChangeFailed =>
      'Kunne ikke ændre adgangskoden. Prøv igen.';

  @override
  String get siloPasswordChangeUnavailable =>
      'Denne konto har en midlertidig adgangskode, og denne server tillader ikke, at den ændres her. Skift den i Silos webapp, og log ind igen.';

  @override
  String get siloPasswordChangedSignInAgain =>
      'Din adgangskode er blevet ændret. Log ind med den nye adgangskode.';

  @override
  String get siloServerRowSubtitle => 'Fra din server';

  @override
  String get playlistSortReleaseDate => 'Udgivelsesdato';

  @override
  String get playlistSortCriticRating => 'Anmelderbedømmelse';

  @override
  String get playlistSortRuntime => 'Spilletid';

  @override
  String get playlistSortLastPlayed => 'Sidst spillet';

  @override
  String get playlistSortPlayCount => 'Antal afspilninger';

  @override
  String get playlistSortRandom => 'Tilfældig';

  @override
  String playlistFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aktive',
      one: '1 aktivt',
    );
    return '$_temp0';
  }

  @override
  String get playlistNoMatchingTracks => 'Ingen spor matcher de aktive filtre';

  @override
  String get librarySortPlaylistOrder => 'Afspilningsrækkefølge';

  @override
  String get librarySortDateAdded => 'Tilføjelsesdato';

  @override
  String get librarySortDateEpisodeAdded => 'Seneste afsnit tilføjet';

  @override
  String get librarySortParentalRating => 'Aldersgrænse';

  @override
  String get librarySortMyRating => 'Min bedømmelse';

  @override
  String get librarySortAlbumArtist => 'Albumkunstner';

  @override
  String get librarySortAlbum => 'Album';

  @override
  String get librarySortArtist => 'Kunstner';

  @override
  String get librarySortTrackNumber => 'Spornummer';

  @override
  String get librarySortGenre => 'Genre';

  @override
  String get librarySortFoldersFirst => 'Mapper først';

  @override
  String get librarySortLength => 'Længde';

  @override
  String get homeScreenBackdrop => 'Baggrundsbillede på Hjem';

  @override
  String get homeScreenBackdropFullScreen => 'Fuld skærm';

  @override
  String get homeScreenBackdropCorner => 'Hjørne';

  @override
  String get homeScreenBackdropTop => 'Top';

  @override
  String get detailsScreenBackdrop => 'Baggrundsbillede på detaljeskærm';

  @override
  String get shuffleBackdrops => 'Bland baggrundsbilleder';

  @override
  String get shuffleBackdropsDescription =>
      'Vis baggrundsbilleder i serverens eller tilfældig rækkefølge';

  @override
  String get backdropDuration => 'Varighed for baggrundsbillede';

  @override
  String get detailsBackdropSize => 'Størrelse på baggrundsbillede';

  @override
  String get detailsBackdropFullScreen => 'Fuld skærm';

  @override
  String get detailsBackdropFit => 'Passe';

  @override
  String get libraryBackdrops => 'Baggrundsbilleder i bibliotek';

  @override
  String get playbackInfoChannel => 'Kanal';

  @override
  String get playbackInfoProgram => 'Program';

  @override
  String get playbackInfoWhy => 'Årsag';

  @override
  String get playbackInfoServerCompatibilityCheck =>
      'Kompatibilitetstjek af server';

  @override
  String get playbackInfoBitrateUnavailable => 'Bitrate ikke tilgængelig';

  @override
  String get playbackInfoQualityLimit => 'Kvalitetsgrænse';

  @override
  String get playbackInfoFrameRate => 'Billedhastighed';

  @override
  String get playbackInfoDelivery => 'Levering';

  @override
  String get playbackInfoFile => 'Fil';

  @override
  String get playbackInfoTechnical => 'Teknisk';

  @override
  String get playbackInfoDevice => 'Enhed';

  @override
  String get playbackInfoAudioRoute => 'Lydudgang';

  @override
  String get playbackInfoSurround51 => '5.1 surround';

  @override
  String get playbackInfoSurround71 => '7.1 surround';

  @override
  String playbackInfoChannelCount(int count) {
    return '$count kanaler';
  }

  @override
  String get playbackInfoBurnedIn => 'Indbrændt af serveren';

  @override
  String playbackInfoOriginal(String value, String original) {
    return '$value (oprindeligt $original)';
  }

  @override
  String playbackInfoConvertedFrom(String value, String source) {
    return '$value (konverteret fra $source)';
  }

  @override
  String playbackInfoResolutionConverted(
    String name,
    String size,
    String source,
  ) {
    return '$name ($size, konverteret fra $source)';
  }

  @override
  String get playbackInfoNoteDirectPlay =>
      'Afspiller den oprindelige fil, som den er.';

  @override
  String get playbackInfoNoteDirectStream =>
      'Serveren ompakker filen uden at konvertere den.';

  @override
  String get playbackInfoNoteLiveRelay =>
      'Serveren videresender kanalen uden at konvertere den.';

  @override
  String playbackInfoFrameRateFrom(String rate, String source) {
    return '$rate fps ($source)';
  }

  @override
  String get playbackInfoRateSourceHeader => 'streamheader';

  @override
  String get playbackInfoRateSourceMeasured => 'målt';

  @override
  String get playbackInfoRateSourceServer => 'server';

  @override
  String get playbackInfoServerFrameRate => 'Serverens billedhastighed';

  @override
  String get playbackInfoScan => 'Scanning';

  @override
  String get playbackInfoProgressive => 'Progressiv';

  @override
  String get playbackInfoInterlaced => 'Interlaced';

  @override
  String get playbackInfoRepeatedFields => 'Telecine (gentagne felter)';

  @override
  String get playbackInfoHdmiOutput => 'HDMI-output';

  @override
  String playbackInfoDisplayMode(String width, String height, String rate) {
    return '$width×$height @ $rate Hz';
  }

  @override
  String get playbackInfoRateCorrections => 'Frekvenskorrektioner';

  @override
  String get playbackInfoAudioOutput => 'Output';

  @override
  String playbackInfoPassthroughOf(String codec) {
    return 'Passthrough ($codec)';
  }

  @override
  String playbackInfoDecodedTo(String channels) {
    return 'Afkodet ($channels)';
  }

  @override
  String get playbackInfoNoteTranscodeVideo =>
      'Serveren konverterer videoen, så denne enhed kan afspille den.';

  @override
  String get playbackInfoNoteTranscodeAudio =>
      'Serveren konverterer lyden, så denne enhed kan afspille den.';

  @override
  String get playbackInfoNoteTranscodeBoth =>
      'Serveren konverterer video og lyd, så denne enhed kan afspille det.';

  @override
  String get playbackInfoNoteTranscodeUnknown =>
      'Serveren konverterer filen, så denne enhed kan afspille den.';

  @override
  String get playbackInfoNoteTranscodeVideoBitrate =>
      'Serveren konverterer videoen for at holde sig under streaminggrænsen.';

  @override
  String get playbackInfoNoteTranscodeAudioBitrate =>
      'Serveren konverterer lyden for at holde sig under streaminggrænsen.';

  @override
  String get playbackInfoNoteTranscodeBothBitrate =>
      'Serveren konverterer videoen og lyden for at holde sig under streaminggrænsen.';

  @override
  String get playbackInfoNoteTranscodeUnknownBitrate =>
      'Serveren konverterer denne fil for at holde sig under streaminggrænsen.';

  @override
  String get playbackInfoNoteOffline => 'Afspiller en downloadet kopi.';

  @override
  String get playbackInfoWhyForced =>
      'Transkodning er tvunget i indstillingerne';

  @override
  String get playbackInfoWhyBitrate => 'Bitraten overstiger streaminggrænsen';

  @override
  String get playbackInfoWhyContainer =>
      'Denne enhed kan ikke afspille denne filtype';

  @override
  String get playbackInfoWhyVideo =>
      'Denne enhed kan ikke afspille dette videoformat';

  @override
  String get playbackInfoWhyHdr => 'Denne enhed kan ikke vise dette HDR-format';

  @override
  String get playbackInfoWhyAudio =>
      'Denne enhed kan ikke afspille dette lydformat';

  @override
  String get playbackInfoWhySubtitles => 'Underteksterne brændes ind i videoen';

  @override
  String get playbackInfoWhyOther => 'Filen kunne ikke afspilles direkte';

  @override
  String playbackInfoWhyBitrateLimit(String bitrate, String limit) {
    return '$bitrate overstiger streaminggrænsen på $limit';
  }

  @override
  String playbackInfoWhyContainerName(String container) {
    return 'Denne enhed kan ikke åbne $container-filer';
  }

  @override
  String playbackInfoWhyVideoCodec(String codec) {
    return 'Denne enhed kan ikke afspille $codec-video';
  }

  @override
  String playbackInfoWhyVideoProfileUnknown(String codec) {
    return 'Serveren kunne ikke bekræfte denne streams $codec-profil.';
  }

  @override
  String playbackInfoWhyVideoProfile(String codec, String profile) {
    return 'Denne enhed kan ikke afspille video i $codec $profile';
  }

  @override
  String playbackInfoWhyVideoLevel(String codec, String level) {
    return 'Denne enhed kan ikke afspille $codec-video på niveau $level';
  }

  @override
  String playbackInfoWhyVideoBitDepth(int bits) {
    return 'Denne enhed kan ikke afspille $bits-bit video';
  }

  @override
  String playbackInfoWhyVideoResolution(String resolution) {
    return 'Denne enhed kan ikke afspille $resolution-video';
  }

  @override
  String playbackInfoWhyVideoFrameRate(String fps) {
    return 'Denne enhed kan ikke afspille video med $fps fps';
  }

  @override
  String get playbackInfoWhyInterlaced =>
      'Denne enhed kan ikke afspille interlaced video';

  @override
  String get playbackInfoWhyAnamorphic =>
      'Denne enhed kan ikke afspille anamorfisk video';

  @override
  String playbackInfoWhyHdrName(String range) {
    return 'Denne enhed kan ikke vise $range';
  }

  @override
  String playbackInfoWhyAudioCodec(String format) {
    return 'Denne enhed kan ikke afspille $format-lyd';
  }

  @override
  String playbackInfoWhyAudioProfile(String fullFormat) {
    return 'Denne enhed kan ikke afspille $fullFormat';
  }

  @override
  String playbackInfoWhyAudioChannels(String channels) {
    return 'Denne enhed kan ikke afspille $channels-lyd';
  }

  @override
  String playbackInfoWhyAudioSampleRate(String rate) {
    return 'Denne enhed kan ikke afspille lyd på $rate kHz';
  }

  @override
  String playbackInfoWhyAudioBitDepth(int bits) {
    return 'Denne enhed kan ikke afspille $bits-bit lyd';
  }

  @override
  String get playbackInfoWhyAudioExternal =>
      'Lydsporet ligger i en separat fil';

  @override
  String get playbackInfoWhySecondaryAudio =>
      'Denne enhed kan kun afspille det første lydspor';

  @override
  String playbackInfoWhySubtitleFormat(String format) {
    return '$format-undertekster brændes ind i videoen';
  }

  @override
  String get playbackInfoDroppedFrames => 'Tabte billeder';

  @override
  String get playFromServer => 'Afspil fra server';

  @override
  String get settingsApplePlayerUi => 'Videoafspiller';

  @override
  String get settingsApplePlayerUiStandard => 'Standard';

  @override
  String get settingsApplePlayerUiNative => 'Indbygget Apple-stil';

  @override
  String get playerTransportPosition => 'Afspilningsknapper';

  @override
  String get playerTransportPositionDescription =>
      'Vis afspil, spring over og spol midt i videoen eller fastgjort i bundlinjen';

  @override
  String get playerTransportOnScreen => 'På skærmen';

  @override
  String get playerTransportDocked => 'Fastgjort';

  @override
  String get incompleteRecording => 'Ufuldstændig';

  @override
  String incompleteRecordingMinutes(int recorded, int expected) {
    return '$recorded af $expected min';
  }

  @override
  String completeShowingScheduled(String dateTime) {
    return 'Komplet udsendelse planlagt $dateTime';
  }

  @override
  String completeCopyRecorded(String dateTime) {
    return 'Komplet kopi optaget $dateTime';
  }

  @override
  String get noCompleteShowingFound => 'Ingen komplet visning fundet';

  @override
  String get keepAsComplete => 'Behold som komplet';

  @override
  String get keptAsComplete => 'Markeret som fuldført';

  @override
  String get unableToKeepAsComplete => 'Kunne ikke markere som fuldført';

  @override
  String recordPromptTitle(String name) {
    return 'Optag $name';
  }

  @override
  String recordPromptStarted(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          'Denne udsendelse startede for $minutes minutter siden, så optagelsen kommer til at mangle starten.',
      one: 'Denne udsendelse startede for 1 minut siden, så optagelsen kommer til at mangle starten.',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptAlsoRecordLater =>
      'Vil du også optage den kommende visning for at få en komplet optagelse?';

  @override
  String get recordPromptSearchLater =>
      'Vil du også automatisk optage en kommende visning, så snart der bliver fundet en, for at få en komplet optagelse?';

  @override
  String get recordPromptNow => 'Nu';

  @override
  String get recordPromptLater => 'Kommende visning';

  @override
  String recordPromptAired(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min allerede sendt',
      one: '1 min allerede sendt',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptUncertainMatch =>
      'Kun matchet på titel og beskrivelse. Tjek, om det er det samme program.';

  @override
  String get recordPromptDescriptionsDiffer =>
      'Beskrivelserne er forskellige, så dette kan være et andet program.';

  @override
  String recordPromptSameEpisode(int season, int episode) {
    return 'Samme afsnit (S$season:E$episode)';
  }

  @override
  String get recordPromptAlreadyScheduled => 'Allerede sat til optagelse';

  @override
  String get recordPromptTomorrow => 'I morgen';

  @override
  String get recordNowOnly => 'Optag kun nu';

  @override
  String recordNowAnd(String when) {
    return 'Optag nu og $when';
  }

  @override
  String get recordNowAndLater => 'Optag nu og fremtidig visning';

  @override
  String recordOnlyLater(String when) {
    return 'Optag kun $when';
  }

  @override
  String get recordLaterShowingOnly => 'Optag kun fremtidig visning';

  @override
  String get laterShowingOnlyRequested =>
      'Den kommende visning bliver optaget.';

  @override
  String get unableToRequestLaterShowingOnly =>
      'Kunne ikke anmode om den kommende visning, så intet bliver optaget.';

  @override
  String get laterShowingRequested =>
      'Optagelsen er startet. En fremtidig visning bliver også optaget.';

  @override
  String get unableToRequestLaterShowing =>
      'Optagelsen er startet, men det lykkedes ikke at anmode om en fremtidig visning.';

  @override
  String get siloCodeSignIn => 'Log ind med en kode';

  @override
  String siloCodeSignInInstruction(String address) {
    return 'Scan QR-koden med din telefon, eller gå til $address på en enhed, hvor du er logget ind, og indtast denne kode:';
  }

  @override
  String get siloCodeSignInInstructionNoLink =>
      'Indtast denne kode i Silo på en enhed, hvor du er logget ind:';

  @override
  String get siloCodeSignInOpened =>
      'Kode fundet. Godkend loginnet på din anden enhed.';

  @override
  String get siloCodeSignInDenied => 'Dette login blev afvist.';

  @override
  String get siloCodeSignInNewCode => 'Få en ny kode';

  @override
  String get siloCodeSignInOff =>
      'Login med en kode er slået fra på denne server.';

  @override
  String get siloCodeSignInPasswordChangeRequired =>
      'Denne konto har en midlertidig adgangskode. Log ind med adgangskoden én gang for at erstatte den.';

  @override
  String get siloApproveSignIn => 'Godkend et login';

  @override
  String get siloApproveSignInHint => 'Kode vist på den anden enhed';

  @override
  String get siloApproveSignInApprove => 'Godkende';

  @override
  String get siloApproveSignInDone => 'Godkendt. Den anden enhed logger ind.';

  @override
  String get siloApproveSignInNoRequest =>
      'Der afventer intet login med den kode. Tjek den, eller få en ny kode på den anden enhed.';

  @override
  String get siloNativeOfferTitle => 'Forbind direkte til Silo?';

  @override
  String siloNativeOfferMessage(String serverName, String address) {
    return 'Denne adresse er den Jellyfin-kompatible tjeneste for $serverName. Moonfin kan oprette forbindelse direkte til Silo på $address med Silos egne funktioner.';
  }

  @override
  String get siloNativeOfferUse => 'Brug Silo';

  @override
  String get siloNativeOfferKeep => 'Behold Jellyfin';

  @override
  String get siloAppUpdateRequired =>
      'Denne Silo-server kræver en nyere version af Moonfin. Opdater Moonfin for at bruge den.';

  @override
  String get siloServerUpdateRequired =>
      'Denne Silo-server er for gammel til denne version af Moonfin. Opdater Silo for at bruge den.';

  @override
  String get siloTooManyAttempts => 'For mange forsøg. Prøv igen senere.';

  @override
  String siloTooManyAttemptsWait(String wait) {
    return 'For mange forsøg. Prøv igen om $wait.';
  }

  @override
  String get siloServerBusy =>
      'Serveren er optaget eller stadig ved at starte. Prøv igen senere.';

  @override
  String siloServerBusyWait(String wait) {
    return 'Serveren er optaget eller stadig ved at starte. Prøv igen om $wait.';
  }

  @override
  String siloWaitSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sekunder',
      one: '1 sekund',
    );
    return '$_temp0';
  }

  @override
  String siloWaitMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutter',
      one: '1 minut',
    );
    return '$_temp0';
  }

  @override
  String get siloPlaybackUnavailable =>
      'Afspilning er ikke tilgængelig på denne Silo-server.';

  @override
  String get siloPlaybackUpdateRequired =>
      'Denne Silo-server kræver en nyere version af Moonfin for at afspille.';

  @override
  String get siloPlaybackEndedOnServer =>
      'Afspilningen blev afsluttet på Silo-serveren.';

  @override
  String get siloPlaybackStoppedOnServer =>
      'Afspilningen blev stoppet på Silo-serveren.';

  @override
  String siloPinTitle(String name) {
    return 'PIN-kode til $name';
  }

  @override
  String get siloPinHint => 'PIN';

  @override
  String get siloPinUnlock => 'Lås op';

  @override
  String get siloPinRemember => 'Husk PIN på denne enhed';

  @override
  String get siloPinWrong => 'Den PIN-kode er forkert.';

  @override
  String get siloPinLocked => 'For mange forkerte PIN-koder. Prøv igen senere.';

  @override
  String siloPinLockedWait(String wait) {
    return 'For mange forkerte PIN-koder. Prøv igen om $wait.';
  }

  @override
  String get siloPinFailed => 'PIN-koden kunne ikke kontrolleres. Prøv igen.';

  @override
  String trailerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trailere',
      one: '1 trailer',
    );
    return '$_temp0';
  }

  @override
  String trailerNumber(int number) {
    return 'Trailer $number';
  }

  @override
  String get subtitled => 'Med undertekster';

  @override
  String get rommAccount => 'RomM-konto';

  @override
  String get rommAccountIntro =>
      'Tilknyt din RomM-konto for at spille fra dit eget RomM-bibliotek og bevare dine gemte spil i RomM.';

  @override
  String get rommLinkAccount => 'Tilknyt RomM-konto';

  @override
  String get rommLinkInstructions =>
      'Log ind på RomM, og indtast denne kode for at tilknytte din konto.';

  @override
  String rommLinkScanOrVisit(String url) {
    return 'Scan QR-koden med din telefon, eller gå til $url';
  }

  @override
  String get rommOpen => 'Åbn RomM';

  @override
  String get rommWaitingForApproval =>
      'Venter på, at du godkender koden i RomM...';

  @override
  String rommLinkedAs(String username) {
    return 'Tilknyttet som $username';
  }

  @override
  String get rommLinked => 'Din RomM-konto er tilknyttet.';

  @override
  String get rommUnlinkNote =>
      'Hvis du fjerner tilknytningen, stopper Moonfin med at bruge din RomM-nøgle. Nøglen forbliver i RomM, indtil du fjerner den fra dine API-tokens der.';

  @override
  String get rommUnlink => 'Fjern tilknytning';

  @override
  String get rommLinkExpired =>
      'Koden udløb, før den blev godkendt. Tilknyt igen for at få en ny.';

  @override
  String get rommLinkDenied => 'Tilknytningen blev afvist i RomM.';

  @override
  String get rommUnreachable =>
      'Moonfin kunne ikke oprette forbindelse til RomM. Prøv igen om et øjeblik.';

  @override
  String get rommNotAvailable => 'Denne server har intet RomM-bibliotek.';

  @override
  String get rommAccountLoadFailed => 'Kunne ikke indlæse din RomM-konto.';

  @override
  String get reviews => 'Anmeldelser';

  @override
  String get detailSectionReviews => 'Anmeldelser';

  @override
  String spotlightReviewsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count anmeldelser',
      one: '1 anmeldelse',
    );
    return '$_temp0';
  }

  @override
  String get readOnTmdb => 'Læs på TMDB';

  @override
  String get addServerButtonSubtitle =>
      'Via adresse eller med en Plex- eller Emby Connect-konto';

  @override
  String get addServerChooseHow => 'Vælg, hvordan du vil oprette forbindelse.';

  @override
  String get addServerAddressChoice =>
      'Jellyfin, Emby eller Silo på dit netværk eller online';

  @override
  String get addServerPlexChoice =>
      'Brug din Plex-konto til at finde dine servere';

  @override
  String get addServerAddressHelp =>
      'Samme adresse, som du ville åbne i en browser, inklusive porten.';

  @override
  String get addServerDetectNote =>
      'Virker med Jellyfin, Emby og Silo. En Plex-adresse åbner login til Plex.';

  @override
  String addServerChecking(String address) {
    return 'Tjekker $address';
  }

  @override
  String get addServerUnreachableDetail =>
      'Tjek adressen og porten, og at serveren kører.';

  @override
  String get addServerFound => 'Server fundet';

  @override
  String get addServerFoundNote => 'Fortsæt for at vælge, hvem der logger ind.';

  @override
  String get addServerUseDifferentAddress => 'Brug en anden adresse';

  @override
  String musicArtistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kunstnere',
      one: '1 kunstner',
    );
    return '$_temp0';
  }

  @override
  String musicSongCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sange',
      one: '1 sang',
    );
    return '$_temp0';
  }

  @override
  String musicPlaylistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count afspilningslister',
      one: '1 afspilningsliste',
    );
    return '$_temp0';
  }

  @override
  String musicPlayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count afspilninger',
      one: '1 afspilning',
    );
    return '$_temp0';
  }

  @override
  String get allArtists => 'Alle kunstnere';

  @override
  String get libraryZToA => 'Å til A';

  @override
  String get musicSortYear => 'År';

  @override
  String get musicFilter => 'Filter';

  @override
  String get musicGenreFilterTitle => 'Filtrer efter genre';

  @override
  String get openAlbum => 'Åbn album';

  @override
  String get openPlaylist => 'Åbn afspilningsliste';

  @override
  String get allSongsAToZ => 'Alle sange A til Å';

  @override
  String get musicMix => 'Mix';

  @override
  String get musicMixEverything => 'Alt';

  @override
  String get musicMixEverythingSubtitle => '300 tilfældige sange';

  @override
  String get mostPlayed => 'Mest afspillede';

  @override
  String get musicMixMostPlayedSubtitle => 'Din top 100';

  @override
  String get musicMixFreshArrivals => 'Nye tilføjelser';

  @override
  String get musicMixFreshArrivalsSubtitle => 'De 100 nyeste sange';

  @override
  String get musicMixRediscover => 'Genopdag';

  @override
  String get musicMixRediscoverSubtitle =>
      'Favoritter, du ikke har afspillet for nylig';

  @override
  String get musicSortMostAlbums => 'Flest album';

  @override
  String bookSeriesPosition(int index, int total) {
    return 'Bog $index af $total';
  }

  @override
  String bookFavoriteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count favoritter',
      one: '1 favorit',
    );
    return '$_temp0';
  }

  @override
  String get bookSortZToA => 'Å til A';

  @override
  String get bookSortMostTitles => 'Flest titler';

  @override
  String get bookSurpriseMe => 'Overrask mig';

  @override
  String get bookShuffleAudiobooks => 'Bland lydbøger';

  @override
  String get bookStartReading => 'Begynd at læse';

  @override
  String get bookOtherBooks => 'Andre bøger';

  @override
  String get bookDiscoverSearchBooks => 'Søg i Open Library';

  @override
  String get bookDiscoverSearchAudiobooks => 'Søg i LibriVox';

  @override
  String get bookDiscoverFeatured => 'Udvalgt';

  @override
  String get bookReaderControlsAutoHide => 'Betjening skjules automatisk';

  @override
  String get bookReaderControlsStayVisible => 'Betjening forbliver synlig';

  @override
  String get settingsLivePreview => 'Forhåndsvisning i realtid';

  @override
  String get settingsHide => 'Hide settings';

  @override
  String get settingsShow => 'Show settings';

  @override
  String settingsPreviewShowsOn(String screen) {
    return 'Vises på forhåndsvisningen af $screen';
  }

  @override
  String get settingsPreviewNotShown => 'Vises ikke i forhåndsvisningen';

  @override
  String settingsPreviewAudioRowsOffInHomeRows(String group, String disabled) {
    return 'Album, Kunstnere og Lydafspilningslister er alle slået fra. For at vise en af dem skal du gå til Rækker, åbne $group under $disabled og slå den til.';
  }

  @override
  String settingsPreviewAudioRowsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'For at se Album, Kunstnere eller Lydafspilningslister på Hjem skal du først slå $setting til. Gå derefter til Rækker, åbn $group under $disabled og slå en af dem til.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRows(
    String group,
    String disabled,
  ) {
    return 'Rækken Samlinger er slået fra. For at vise den skal du gå til Rækker, åbne $group under $disabled og slå den til.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'For at se rækken Samlinger på Hjem skal du først slå $setting til. Gå derefter til Rækker, åbn $group under $disabled og slå den til.';
  }

  @override
  String get settingsPreviewRowsOffInKidsMode =>
      'Børnetilstand skjuler disse rækker på Hjem, så disse indstillinger ændrer ikke på det.';

  @override
  String settingsPreviewNeedsRowInRows(String disabled) {
    return 'Slå en række til i Rækker under $disabled';
  }

  @override
  String settingsPreviewNeedsSwitchAndRow(String setting) {
    return 'Slå $setting til, og slå derefter en række til under Rækker';
  }

  @override
  String get settingsPreviewKeptOffByKidsMode =>
      'Børnetilstand skjuler dette på Hjem';

  @override
  String get settingsPreviewAudioRowsEmpty =>
      'Der er ingen musik at vise, så Hjem udelader disse rækker.';

  @override
  String get settingsPreviewRowsEmpty =>
      'Der er intet at vise i disse rækker, så Hjem udelader dem.';

  @override
  String get settingsPreviewCollectionsEmpty =>
      'Der er ingen samlinger at vise, så Hjem udelader denne række.';

  @override
  String get settingsPreviewShowEpisodesNote =>
      'Dette ændrer kun rækker for en enkelt samling, der er tilføjet under Rækker. Rækken Samlinger forbliver uændret.';

  @override
  String get settingsPreviewSaved => 'Gemt';

  @override
  String get smartSearch => 'Smart søgning';

  @override
  String smartSearchOnSeerr(String seerr) {
    return 'Smart søgning på $seerr';
  }

  @override
  String get calendar => 'Kalender';

  @override
  String get showCalendarButton => 'Vis kalenderknap';

  @override
  String get showCalendarButtonSubtitle =>
      'Vis kalenderen med kommende afsnit og film i navigationslinjen';

  @override
  String get calendarFullCalendar => 'Fuld kalender';

  @override
  String get calendarUpcoming => 'Kommende';

  @override
  String get calendarRecentlyAired => 'Senest sendt';

  @override
  String get calendarRemindMe => 'Påmind mig';

  @override
  String get calendarReminderSet => 'Påmindelse oprettet';

  @override
  String get calendarReminderFailed => 'Kunne ikke gemme påmindelsen';

  @override
  String get calendarReadyToWatch => 'Klar til at se';

  @override
  String get calendarComingUpThisWeek => 'Kommer i denne uge';

  @override
  String get calendarNothingUpcoming => 'Intet på vej';

  @override
  String get calendarNothingRecent => 'Intet sendt for nylig';

  @override
  String get calendarEmptyDay => 'Intet denne dag';

  @override
  String get calendarStartsIn => 'Starter om';

  @override
  String get calendarUnitDays => 'dage';

  @override
  String get calendarUnitHours => 't';

  @override
  String get calendarUnitMinutes => 'min';

  @override
  String calendarDayAtTime(String day, String time) {
    return '$day kl. $time';
  }

  @override
  String get calendarAllDay => 'Hele dagen';

  @override
  String get calendarBadgeSeriesPremiere => 'Seriepremiere';

  @override
  String get calendarBadgeSeasonPremiere => 'Ny sæson';

  @override
  String get calendarBadgeSeasonFinale => 'Finale';

  @override
  String get calendarBadgeMidseasonFinale => 'Midtsæsonfinale';

  @override
  String get calendarBadgeSeriesFinale => 'Seriefinale';

  @override
  String get calendarBadgeNew => 'NY';

  @override
  String get calendarStatusInLibrary => 'I biblioteket';

  @override
  String get calendarNotMonitored => 'Ikke overvåget';

  @override
  String get calendarMovieDetails => 'Filmdetaljer';

  @override
  String get calendarProblemAdminsOnly =>
      'Kalenderen er begrænset til administratorer på denne server.';

  @override
  String get calendarProblemNeedsSeerr =>
      'En administrator skal logge ind på Seerr i Moonfin, før kalenderen kan indlæses.';

  @override
  String get calendarProblemNotConfigured =>
      'Der er endnu ikke tilknyttet nogen Sonarr- eller Radarr-server.';

  @override
  String get calendarProblemFailed => 'Kunne ikke indlæse kalenderen.';

  @override
  String get calendarSettingsSubtitle =>
      'Stil, filtre og handlinger til kalenderen';

  @override
  String get calendarSettingsView => 'Udsigt';

  @override
  String get calendarSettingsStyle => 'Kalenderstil';

  @override
  String get calendarSettingsStyleDescription =>
      'Hvad knappen Kalender åbner. Hele måneden er kun ét tryk væk i begge visninger.';

  @override
  String get calendarSettingsStyleAgenda => 'Agenda';

  @override
  String get calendarSettingsStyleCountdown => 'Nedtælling';

  @override
  String get calendarSettingsWeekStart => 'Ugen starter på';

  @override
  String get calendarSettingsWhatShows => 'Hvad der vises';

  @override
  String get calendarSettingsScope => 'Vis';

  @override
  String get calendarSettingsScopeDescription =>
      'Mine serier beholder de serier, du har markeret som favorit eller er begyndt at se';

  @override
  String get calendarSettingsScopeEverything => 'Alt';

  @override
  String get calendarSettingsScopeMyShows => 'Mine serier';

  @override
  String get calendarSettingsUnmonitored => 'Medtag ikke-overvågede';

  @override
  String get calendarSettingsUnmonitoredSubtitle =>
      'Vis også afsnit og film, som Sonarr og Radarr ikke er sat til at downloade';

  @override
  String get calendarSettingsSpecials => 'Tilbud';

  @override
  String get calendarSettingsSpecialsSubtitle =>
      'Afsnit i sæson 0, f.eks. ekstramateriale og højtidsafsnit';

  @override
  String get calendarSettingsBadges => 'Premiere- og finalemærker';

  @override
  String get calendarSettingsBadgesSubtitle =>
      'Markér premierer, finaler og nye sæsoner';

  @override
  String get calendarSettingsColorBy => 'Farvekod efter';

  @override
  String get calendarSettingsColorByDescription =>
      'Type skelner afsnit fra film. Status viser, hvad der er i dit bibliotek, kommer snart eller mangler.';

  @override
  String get calendarSettingsColorByType => 'Type';

  @override
  String get calendarSettingsImageType => 'Kortbillede';

  @override
  String get calendarSettingsImageTypeDescription =>
      'Billedmaterialet på Nedtælling-rækkerne';

  @override
  String get calendarSettingsSpoilerSafe => 'Spoilerfri';

  @override
  String get calendarSettingsSpoilerSafeSubtitle =>
      'Skjul afsnitstitler og stillbilleder for serier, du er bagud med';

  @override
  String get calendarSettingsActions => 'Handlinger';

  @override
  String get calendarSettingsSelectAction => 'Valg af element';

  @override
  String get calendarSettingsSelectActionDescription =>
      'Hvad OK eller et tryk gør ved noget, der allerede er i dit bibliotek';

  @override
  String get calendarSettingsSelectDetails => 'Åbn detaljer';

  @override
  String get calendarSettingsSelectPlay =>
      'Afspil, når titlen er i biblioteket';

  @override
  String get calendarSettingsRequestButton => 'Anmodningsknap';

  @override
  String get calendarSettingsRequestButtonSubtitle =>
      'Vis knappen til Seerr-anmodning på manglende film og sæsoner';

  @override
  String get calendarSettingsReminders => 'Påmindelser';

  @override
  String get calendarSettingsRemindersSubtitle =>
      'Vis Påmind mig, som sender en notifikation, når en titel tilføjes til dit bibliotek';

  @override
  String get calendarRowSeeAll => '»Se alle«-kort';

  @override
  String get calendarRowSeeAllSubtitle =>
      'Afslut rækkerne for kommende titler med et kort, der åbner kalenderen';

  @override
  String get showNextAirDate => 'Næste sendedato til sidst';

  @override
  String get showNextAirDateSubtitle =>
      'Når det næste afsnit endnu ikke er i dit bibliotek, viser kortet efter afsnittet, hvornår det sendes';

  @override
  String get afterHoursTitle => 'After Hours';

  @override
  String get afterHoursUnlocked => 'After Hours låst op';

  @override
  String afterHoursPressesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tryk tilbage',
      one: '1 tryk tilbage',
    );
    return '$_temp0';
  }

  @override
  String afterHoursTapsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tryk tilbage',
      one: '1 tryk tilbage',
    );
    return '$_temp0';
  }

  @override
  String get afterHoursPlay => 'Afspil';

  @override
  String get afterHoursLeaderboards => 'Ranglister';

  @override
  String get afterHoursTop3 => 'Top 3';

  @override
  String afterHoursScoresFrom(String server) {
    return 'Scorer fra $server';
  }

  @override
  String get afterHoursScoresOnDevice => 'Scorer på denne enhed';

  @override
  String get afterHoursGameOver => 'Game over';

  @override
  String afterHoursNewRank(int rank) {
    return 'Ny nr. $rank på ranglisten';
  }

  @override
  String get afterHoursPlayAgain => 'Spil igen';

  @override
  String get afterHoursBackToArcade => 'Tilbage til arkaden';

  @override
  String get afterHoursArcade => 'Arkade';

  @override
  String get afterHoursLandscapeNote =>
      'Drejer til liggende format, mens du spiller';

  @override
  String get afterHoursTouch => 'Touch';

  @override
  String get afterHoursNewTag => 'NY';

  @override
  String get afterHoursNoScores => 'Ingen scorer endnu';

  @override
  String get afterHoursPerfect => 'PERFEKT';

  @override
  String get afterHoursBoxSet => 'BOKSSÆT';

  @override
  String get afterHoursBufferRun => 'Buffer Run';

  @override
  String get afterHoursBufferRunGenre => 'Endeløs runner med tyngdekraftsskift';

  @override
  String get afterHoursBufferRunPitch =>
      'Løberen fra indlæsningsskærmen får endelig et sted at løbe hen. Dobbelthop, og tyngdekraften vender den op i loftet.';

  @override
  String get afterHoursBufferRunRemote =>
      'OK hopper, og igen i luften skifter du side. Ned glider. På loftet bytter op og ned.';

  @override
  String get afterHoursBufferRunTouch =>
      'Tryk for at hoppe, og igen i luften for at vende. Stryg mod din side for at glide.';

  @override
  String get afterHoursFastForward => 'Fast Forward';

  @override
  String get afterHoursFastForwardGenre => 'Runner med tre baner';

  @override
  String get afterHoursFastForwardPitch =>
      'En spurt ned ad tre gange i biograffoyeren. Hop over de lave ting, og husk, at popcornvognene ikke flytter sig for nogen.';

  @override
  String get afterHoursFastForwardRemote =>
      'Op og ned skifter bane. OK hopper.';

  @override
  String get afterHoursFastForwardTouch =>
      'Stryg op eller ned for at skifte bane. Tryk for at hoppe.';

  @override
  String get afterHoursCableCrawl => 'Cable Crawl';

  @override
  String get afterHoursCableCrawlGenre => 'Gitterkravler';

  @override
  String get afterHoursCableCrawlPitch =>
      'Styr et HDMI-kabel bag om tv-møblet og slut det til signalet. Hver streg gør det længere.';

  @override
  String get afterHoursCableCrawlRemote =>
      'Pilene drejer. Kablet stopper aldrig.';

  @override
  String get afterHoursCableCrawlTouch => 'Stryg for at dreje.';

  @override
  String get afterHoursCaseStack => 'Case Stack';

  @override
  String get afterHoursCaseStackGenre => 'Stablespil med én knap';

  @override
  String get afterHoursCaseStackPitch =>
      'Byg et reolhøjt tårn af Blu-ray-covers med titler fra dit eget bibliotek. Alt, der stikker ud over kanten, bliver skåret af, så land dem helt præcist.';

  @override
  String get afterHoursCaseStackRemote => 'OK slipper coveret.';

  @override
  String get afterHoursCaseStackTouch => 'Tryk hvor som helst for at slippe.';

  @override
  String get afterHoursPixelPurge => 'Pixel Purge';

  @override
  String get afterHoursPixelPurgeGenre => 'Klodsknuser med bat';

  @override
  String get afterHoursPixelPurgePitch =>
      'En dårlig kodning har efterladt billedet fuldt af blokfejl, og de kryber lidt længere ned hvert sekund. Send afspilningsknappen op med søgelinjen for at fjerne dem, før de når den.';

  @override
  String get afterHoursPixelPurgeRemote =>
      'Venstre og højre flytter søgelinjen. Bolden skydes af sted automatisk.';

  @override
  String get afterHoursPixelPurgeTouch => 'Træk for at flytte søgelinjen.';

  @override
  String get afterHoursHowToPlay => 'Sådan spiller du';

  @override
  String get afterHoursStart => 'Start';

  @override
  String get afterHoursBackToGame => 'Tilbage til spillet';

  @override
  String get afterHoursEnemies => 'Fjender';

  @override
  String get afterHoursObstacles => 'Forhindringer';

  @override
  String get afterHoursPowerups => 'Powerups';

  @override
  String get afterHoursCastShieldLine => 'Et skjold, der tager ét slag.';

  @override
  String get afterHoursCastPointsLine => '25 point stykket.';

  @override
  String get afterHoursCastLagBat => 'Lag-flagermus';

  @override
  String get afterHoursCastLagBatLine =>
      'Dykker ned i hovedhøjde. Glid under den.';

  @override
  String get afterHoursCastGremlin => 'Støjgremlin';

  @override
  String get afterHoursCastGremlinLine =>
      'Hopper langs gulv eller loft mod dig. Hop over den.';

  @override
  String get afterHoursCastCable => 'Kabelrulle';

  @override
  String get afterHoursCastCableLine =>
      'Ligger lavt på gulv eller loft. Hop over den.';

  @override
  String get afterHoursCastBanner => 'Bufferbanner';

  @override
  String get afterHoursCastBannerLine =>
      'Glid under skiltet. Stangen er en væg på modsatte side.';

  @override
  String get afterHoursCastSkipIntro => 'Spring intro over';

  @override
  String get afterHoursCastSkipIntroLine =>
      'Tre sekunders spurt, der smadrer alt.';

  @override
  String get afterHoursCastPopcorn => 'Popcorn';

  @override
  String get afterHoursCastRollingReel => 'Løs filmrulle';

  @override
  String get afterHoursCastRollingReelLine =>
      'Ruller hurtigere end dig i din bane. Hop over den.';

  @override
  String get afterHoursCastUsher => 'Pladsanviser';

  @override
  String get afterHoursCastUsherLine => 'Går mod dig og skifter bane én gang.';

  @override
  String get afterHoursCastVelvetRope => 'Fløjlssnor';

  @override
  String get afterHoursCastVelvetRopeLine =>
      'Lav. Hop over den, eller skift bane.';

  @override
  String get afterHoursCastPopcornCart => 'Popcornvogn';

  @override
  String get afterHoursCastPopcornCartLine =>
      'For høj til at hoppe over. Skift bane.';

  @override
  String get afterHoursCastFrontRowPass => 'Første række-pas';

  @override
  String get afterHoursCastMagnet => 'Magnet';

  @override
  String get afterHoursCastMagnetLine =>
      'Tiltrækker billetter fra alle baner i otte sekunder.';

  @override
  String get afterHoursCastTicket => 'Billet';

  @override
  String get afterHoursCastBug => 'Støjbille';

  @override
  String get afterHoursCastBugLine => 'Vandrer tilfældigt rundt.';

  @override
  String get afterHoursCastTangle => 'Kabelkludder';

  @override
  String get afterHoursCastTangleLine => 'Jagter langsomt dit stik.';

  @override
  String get afterHoursCastStatic => 'Fast';

  @override
  String get afterHoursCastStaticLine =>
      'Et dødt felt. Der kommer ét hvert tredje signal.';

  @override
  String get afterHoursCastBrick => 'Strømforsyning';

  @override
  String get afterHoursCastBrickLine => 'En 2×2-blok for hvert femte signal.';

  @override
  String get afterHoursCastGhost => 'Spøgelse';

  @override
  String get afterHoursCastGhostLine =>
      'Glid gennem alt undtagen kanten i fem sekunder.';

  @override
  String get afterHoursCastSnip => 'Klip';

  @override
  String get afterHoursCastSnipLine =>
      'Klipper kablet halvt over og giver bonuspoint.';

  @override
  String get afterHoursCastSignal => 'Signal';

  @override
  String get afterHoursCastSignalLine => 'Point og to ekstra led.';

  @override
  String get afterHoursCastShelfCat => 'Hyldekat';

  @override
  String get afterHoursCastShelfCatLine =>
      'Slår til et cover på vej ind, så det glider hurtigere.';

  @override
  String get afterHoursCastBluCase => 'Blu-ray-cover';

  @override
  String get afterHoursCastBluCaseLine =>
      'En titel fra dit bibliotek. Det overskydende skæres af.';

  @override
  String get afterHoursCastSteelbook => 'Steelbook';

  @override
  String get afterHoursCastSteelbookLine =>
      'Hvert tiende cover. Glider meget hurtigere.';

  @override
  String get afterHoursCastPerfect => 'Perfekt landing';

  @override
  String get afterHoursCastPerfectLine =>
      'Ram præcist, så bliver stakken lidt bredere.';

  @override
  String get afterHoursCastBoxSet => 'Bokssæt';

  @override
  String get afterHoursCastBoxSetLine =>
      'Tre perfekte landinger i træk gør stakken meget bredere.';

  @override
  String get afterHoursCastDeadPixel => 'Død pixel';

  @override
  String get afterHoursCastDeadPixelLine =>
      'Fra ryddede blokke. Fanger du den, krymper tidslinjen.';

  @override
  String get afterHoursCastMacroblock => 'Makroblok';

  @override
  String get afterHoursCastMacroblockLine => 'Ét træf fjerner den.';

  @override
  String get afterHoursCastKeyframe => 'Keyframe';

  @override
  String get afterHoursCastKeyframeLine =>
      'Tåler tre træf og smider en powerup.';

  @override
  String get afterHoursCastHdrLine =>
      'Dobbelt så bred tidslinje i otte sekunder.';

  @override
  String get afterHoursCastBufferNet => 'Buffer';

  @override
  String get afterHoursCastBufferNetLine =>
      'Et net under tidslinjen, der fanger én forbier.';

  @override
  String get afterHoursBufferRunCardTouch =>
      'Tryk for at hoppe, igen i luften for at skifte side. Stryg mod din side for at glide.';

  @override
  String get afterHoursPixelPurgeCardRemote =>
      'Venstre og højre flytter tidslinjen.';

  @override
  String get remoteMediaNotificationTitle => 'Notifikation for fjernafspilning';

  @override
  String get remoteMediaNotificationSubtitle =>
      'Vis systemets mediekontrol, når du ser indhold på en anden enhed';

  @override
  String get remoteActivityWatching => 'Ser på Moonfin';

  @override
  String get remoteActivityListening => 'Lytter på Moonfin';

  @override
  String get clickpadSeeking => 'Tillad søgning med clickpad';

  @override
  String get clickpadSeekingDescription =>
      'Hvornår venstre, højre og stryg på pegefeltet kan spole. Ellers viser det første kun betjeningen.';

  @override
  String get clickpadSeekingControlsVisible => 'Når betjeningen vises';

  @override
  String get clickpadSeekingPausedOnly => 'Kun på pause';

  @override
  String get topNavbarStyle => 'Stil for topbjælke';

  @override
  String get topNavbarStyleClassic => 'Klassisk';

  @override
  String get topNavbarStyleTabline => 'Fanelinje';

  @override
  String get topNavbarStyleAtlas => 'Atlas';

  @override
  String get topNavbarStyleClassicHint => 'Standardbjælken';

  @override
  String get topNavbarStyleTablineHint =>
      'Tekstfaner med understregning, uden baggrund';

  @override
  String get topNavbarStyleAtlasHint =>
      'Faner åbner et panel med genveje og billeder';

  @override
  String get sidebarStyle => 'Stil for sidebjælke';

  @override
  String get sidebarStyleClassic => 'Klassisk';

  @override
  String get sidebarStyleReel => 'Hjul';

  @override
  String get sidebarStyleMosaic => 'Mosaik';

  @override
  String get sidebarStyleClassicHint => 'Standardsidebjælken';

  @override
  String get sidebarStyleReelHint => 'Et hjul, der drejer gennem menupunkterne';

  @override
  String get sidebarStyleMosaicHint =>
      'Et panel af felter med biblioteksbilleder';

  @override
  String navContinueIn(String section) {
    return 'Fortsæt i $section';
  }

  @override
  String navFeatured(String title) {
    return 'Fremhævet: $title';
  }

  @override
  String get navOpenMenu => 'Åbn menu';

  @override
  String get navReelSwipeHint =>
      'Stryg for at dreje den, tryk i midten for at vælge';

  @override
  String siloSectionBecauseYouEnjoy(String genres) {
    return 'Fordi du kan lide $genres';
  }

  @override
  String get siloSectionBecauseYouWatched => 'Fordi du så';

  @override
  String siloSectionBecauseYouWatchedTitle(String title) {
    return 'Fordi du så $title';
  }

  @override
  String get siloSectionForYou => 'Til dig';

  @override
  String get siloSectionHiddenGems => 'Skjulte perler';

  @override
  String get siloSectionHighlyRatedInLibrary => 'Højt bedømt i dit bibliotek';

  @override
  String get siloSectionNextInYourSeries => 'Næste i dine serier';

  @override
  String get siloSectionPickedFromYourHistory => 'Udvalgt fra din historik';

  @override
  String get siloSectionPopularOnServer => 'Populært på denne server';

  @override
  String get siloSectionProfilesLikeYouEnjoyed => 'Profiler som din kunne lide';

  @override
  String get siloSectionRandomPicks => 'Tilfældige valg';

  @override
  String get siloSectionRecentlyAddedAudiobooks => 'Senest tilføjede lydbøger';

  @override
  String get siloSectionRecentlyAddedEbooks => 'Senest tilføjede e-bøger';

  @override
  String siloSectionRecentlyAddedIn(String library) {
    return 'Senest tilføjet i $library';
  }

  @override
  String get siloSectionRecentlyAddedManga => 'Senest tilføjet manga';

  @override
  String get siloSectionRecentlyAddedMovies => 'Senest tilføjede film';

  @override
  String get siloSectionRecentlyAddedTv => 'Senest tilføjet tv';

  @override
  String get siloSectionRecentlyReleasedAudiobooks => 'Senest udgivne lydbøger';

  @override
  String get siloSectionRecentlyReleasedEbooks => 'Senest udgivne e-bøger';

  @override
  String siloSectionRecentlyReleasedEpisodesIn(String library) {
    return 'Senest udgivne afsnit i $library';
  }

  @override
  String siloSectionRecentlyReleasedIn(String library) {
    return 'Senest udgivet i $library';
  }

  @override
  String get siloSectionRecentlyReleasedManga => 'Senest udgivet manga';

  @override
  String get siloSectionRecentlyReleasedMovies => 'Senest udgivne film';

  @override
  String get siloSectionRecommendedForYou => 'Anbefalet til dig';

  @override
  String get siloSectionReturningShows => 'Tilbagevendende serier';

  @override
  String get siloSectionSeasonalChristmasClassics => 'Juleklassikere';

  @override
  String get siloSectionSeasonalChristmasComedies => 'Julekomedier';

  @override
  String get siloSectionSeasonalChristmasFamily => 'Familiejul';

  @override
  String get siloSectionSeasonalChristmasFavorites => 'Julefavoritter';

  @override
  String get siloSectionSeasonalChristmasHallmark => 'Hallmark-jul';

  @override
  String get siloSectionSeasonalChristmasRomcoms => 'Romantiske julekomedier';

  @override
  String get siloSectionSeasonalEasterFaith => 'Påskehistorier';

  @override
  String get siloSectionSeasonalEasterFamily => 'Påskefilm';

  @override
  String get siloSectionSeasonalFamilyMovieNightFavorites =>
      'Familiefavoritter';

  @override
  String get siloSectionSeasonalFamilyMovieNight => 'Familiefilmaften';

  @override
  String get siloSectionSeasonalHalloweenAnimated => 'Animeret halloween';

  @override
  String get siloSectionSeasonalHalloweenFamily => 'Familiehalloween';

  @override
  String get siloSectionSeasonalHalloweenFavorites => 'Halloween-favoritter';

  @override
  String get siloSectionSeasonalHalloweenHorror => 'Halloween-gys';

  @override
  String get siloSectionSeasonalHalloweenTv => 'Halloween-tv';

  @override
  String get siloSectionSeasonalNewYearFavorites => 'Nytårsfilm';

  @override
  String get siloSectionSeasonalSaturdayMorningCartoons =>
      'Tegnefilm til lørdag morgen';

  @override
  String get siloSectionSeasonalSaturdayMorningModern =>
      'Favoritter til lørdag morgen';

  @override
  String get siloSectionSeasonalSaturdayMorningNineties =>
      '90\'ernes lørdagsmorgener';

  @override
  String get siloSectionSeasonalStPatricksIrishFilm => 'Irske film';

  @override
  String get siloSectionSeasonalStPatricksIrishTv => 'Irsk tv';

  @override
  String get siloSectionSeasonalSummerBlockbusters => 'Sommerens blockbustere';

  @override
  String get siloSectionSeasonalSummerClassicSummer => 'Klassiske sommerfilm';

  @override
  String get siloSectionSeasonalSummerNostalgia => 'Sommernostalgi';

  @override
  String get siloSectionSeasonalThanksgivingFavorites => 'Thanksgiving-film';

  @override
  String get siloSectionSeasonalThanksgivingFeelGood => 'Feelgood-favoritter';

  @override
  String get siloSectionSeasonalValentinesFavorites => 'Valentinsfavoritter';

  @override
  String get siloSectionSeasonalValentinesLoveStories =>
      'Klassiske kærlighedshistorier';

  @override
  String get siloSectionSeasonalValentinesRomanticDramas =>
      'Romantiske dramaer';

  @override
  String get siloSectionSeasonalValentinesRomcoms =>
      'Romantiske valentinskomedier';

  @override
  String get siloSectionSeasonalPicks => 'Sæsonens udvalgte';

  @override
  String siloSectionTopGenre(String genre) {
    return 'Bedste $genre';
  }

  @override
  String get siloSectionTopPicksToday => 'Dagens udvalgte';

  @override
  String get siloSectionTopRated => 'Bedst bedømte';

  @override
  String get siloSectionTopRatedMovies => 'Højest bedømte film';

  @override
  String get siloSectionTopRatedTv => 'Højest bedømte serier';

  @override
  String get siloSectionTrendingOnServer => 'Populært på serveren';

  @override
  String get siloSectionTrendingThisWeek => 'Populært i denne uge';

  @override
  String get recordingsScopeMine => 'Mine';

  @override
  String get recordingsScopeEveryone => 'Alle';

  @override
  String get myRecordings => 'Mine optagelser';

  @override
  String get myRecordingsEmpty => 'Optagelser, du planlægger, vises her.';

  @override
  String get addToMyRecordings => 'Tilføj til Mine optagelser';

  @override
  String get addedToMyRecordings => 'Tilføjet til Mine optagelser';

  @override
  String get addSeriesToMyRecordings => 'Tilføj serie til mine optagelser';

  @override
  String ownerRecordingOne(String name) {
    return '$name optager dette';
  }

  @override
  String ownerRecordingTwo(String first, String second) {
    return '$first og $second optager dette';
  }

  @override
  String ownerRecordingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count andre brugere optager dette',
    );
    return '$_temp0';
  }

  @override
  String ownerWaitingOne(String name) {
    return '$name venter også på dette';
  }

  @override
  String ownerWaitingTwo(String first, String second) {
    return '$first og $second venter også på dette';
  }

  @override
  String ownerWaitingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count andre brugere venter også på dette',
    );
    return '$_temp0';
  }

  @override
  String sharedCancelOne(String name) {
    return '$name har også dette i Mine optagelser. Hvis du annullerer, stoppes det for alle.';
  }

  @override
  String sharedCancelTwo(String first, String second) {
    return '$first og $second har også dette i Mine optagelser. Hvis du annullerer, stoppes det for alle.';
  }

  @override
  String sharedCancelMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count andre brugere har også dette i Mine optagelser. Annullering stopper optagelsen for alle.',
    );
    return '$_temp0';
  }

  @override
  String sharedDeleteOne(String name) {
    return '$name har også dette i Mine optagelser. Hvis du sletter det, fjernes det for alle.';
  }

  @override
  String sharedDeleteTwo(String first, String second) {
    return '$first og $second har også dette i Mine optagelser. Hvis du sletter det, fjernes det for alle.';
  }

  @override
  String sharedDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count andre brugere har også dette i Mine optagelser. Sletning fjerner optagelsen for alle.',
    );
    return '$_temp0';
  }

  @override
  String get sharedKeep => 'Holde';

  @override
  String get sharedCancelForEveryone => 'Annuller for alle';

  @override
  String get sharedDeleteForEveryone => 'Slet for alle';

  @override
  String get sharedSeriesChange =>
      'Andre brugere optager også denne serie. Ændringer gælder for alle.';

  @override
  String get sharedKeepAsIs => 'Behold som den er';

  @override
  String get sharedChangeForEveryone => 'Ændr for alle';

  @override
  String get showOriginalTitle => 'Vis originaltitel';

  @override
  String get showOriginalTitleDetailsDescription =>
      'Vis originaltitlen på detaljesider, når den adskiller sig fra den oversatte titel';

  @override
  String get showOriginalTitleLibraryDescription =>
      'Vis originaltitlen på elementer i biblioteket, når den adskiller sig fra den oversatte titel';

  @override
  String get originalTitleModeOff => 'Fra';

  @override
  String get originalTitleModeReplace => 'Vis originaltitel';

  @override
  String get originalTitleModeSubtitle => 'Vis som undertitel';

  @override
  String get originalTitleModeParentheses => 'Vis i parentes';

  @override
  String get readerLayoutSingle => 'Enkeltside';

  @override
  String get readerLayoutTwoPage => 'Dobbeltside';

  @override
  String get readerLayoutVertical => 'Lodret';

  @override
  String get readerRightToLeft => 'Højre mod venstre (manga)';

  @override
  String get readerLeftToRight => 'Venstre mod højre';

  @override
  String get readerThumbnails => 'Miniaturebilleder';

  @override
  String get readerHighlight => 'Fremhæv';

  @override
  String get readerHighlightSaved => 'Fremhævning gemt';

  @override
  String get readerTextSelected => 'Tekst markeret';

  @override
  String get readerSearchInDocument => 'Søg i dokument';

  @override
  String get readerContents => 'Indhold';

  @override
  String get readerHighlights => 'Fremhævninger';

  @override
  String get readerNoHighlights => 'Ingen fremhævninger endnu';

  @override
  String get readerSettings => 'Læseindstillinger';

  @override
  String get readerThemeOriginal => 'Original';

  @override
  String get readerThemePaper => 'Papir';

  @override
  String get readerThemeQuiet => 'Dæmpet';

  @override
  String get readerThemeCalm => 'Rolig';

  @override
  String get readerThemeNight => 'Nat';

  @override
  String get readerFontSystem => 'System';

  @override
  String get readerFontSerif => 'Serif';

  @override
  String get readerFontSans => 'Sans';

  @override
  String get readerFontMono => 'Mono';

  @override
  String get readerJustify => 'Lige margener';

  @override
  String get readerBold => 'Fed';

  @override
  String get readerScroll => 'Rul';

  @override
  String get readerInvertColors => 'Invertér farver';

  @override
  String get readerMarkRead => 'Markér som læst';

  @override
  String get readerReload => 'Genindlæs';

  @override
  String get readerFontBook => 'Bog';

  @override
  String get readerLinkFailed => 'Kunne ikke åbne dette link';

  @override
  String get readerFitPage => 'Tilpas til side';

  @override
  String get readerFitWidth => 'Tilpas til bredde';

  @override
  String get readerFitHeight => 'Tilpas til højde';

  @override
  String get readerZoom => 'Zoom';

  @override
  String get readerReadNextIssue => 'Læs næste nummer';

  @override
  String get readerPdfWrongPassword => 'Den adgangskode åbner ikke denne PDF';

  @override
  String get shufflePickBadge => 'HJÆLP MIG MED AT VÆLGE';

  @override
  String shufflePickProgress(int current, int total) {
    return 'Spørgsmål $current af $total';
  }

  @override
  String shufflePickProgressShort(int current, int total) {
    return '$current af $total';
  }

  @override
  String get shufflePickYourAnswers => 'DINE SVAR';

  @override
  String get shufflePickChange => 'Skift';

  @override
  String shufflePickQuestionCaption(int number) {
    return 'SPØRGSMÅL $number';
  }

  @override
  String get shufflePickTypeTitle => 'Film eller serie?';

  @override
  String get shufflePickTypeSub => 'Vælg én, eller tag begge dele med.';

  @override
  String get shufflePickMovie => 'En film';

  @override
  String get shufflePickShow => 'En serie';

  @override
  String get shufflePickEither => 'Begge dele';

  @override
  String get shufflePickAnythingGoes => 'Alt går an';

  @override
  String get shufflePickMovieOrShow => 'Film eller serie';

  @override
  String shufflePickMovieCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString film',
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
      other: '$countString serier',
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
      other: '$countString titler',
      one: '1 titel',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickLibraryTitle => 'Hvilket bibliotek?';

  @override
  String get shufflePickLibrarySubMovies => 'Kun biblioteker med film vises.';

  @override
  String get shufflePickLibrarySubShows => 'Kun biblioteker med serier vises.';

  @override
  String get shufflePickLibrarySubBoth =>
      'Kun biblioteker med film eller serier vises.';

  @override
  String get shufflePickAllLibraries => 'Alle biblioteker';

  @override
  String get shufflePickGenreTitle => 'Har du en genre i tankerne?';

  @override
  String get shufflePickGenreSub => 'Vælg én, eller lad det være åbent.';

  @override
  String get shufflePickAnyGenre => 'Alle genrer';

  @override
  String get shufflePickTimeTitle => 'Hvor meget tid har du?';

  @override
  String get shufflePickTimeSub => 'Vi vælger kun film, der passer.';

  @override
  String get shufflePickTimeShort => 'Under 90 minutter';

  @override
  String get shufflePickTimeShortHint => 'Noget hurtigt';

  @override
  String get shufflePickTimeNormal => 'Omkring 2 timer';

  @override
  String get shufflePickTimeNormalHint => 'En almindelig filmaften';

  @override
  String get shufflePickTimeLong => 'En helaftensfilm';

  @override
  String get shufflePickTimeLongHint => 'Lange film er velkomne';

  @override
  String get shufflePickDoesntMatter => 'Ligegyldigt';

  @override
  String get shufflePickAnyLength => 'Uanset længde';

  @override
  String get shufflePickSeenTitle => 'Har du set den før?';

  @override
  String get shufflePickSeenSub =>
      'Hold dig til noget nyt, eller gense en gammel favorit.';

  @override
  String get shufflePickSomethingNew => 'Noget nyt';

  @override
  String get shufflePickSomethingNewHint => 'Ikke set endnu';

  @override
  String get shufflePickRewatch => 'Et gensyn';

  @override
  String get shufflePickRewatchHint => 'En gammel favorit';

  @override
  String get shufflePickSeenOrNot => 'Set eller uset';

  @override
  String get shufflePickProgressTitle => 'Noget nyt eller se videre?';

  @override
  String get shufflePickProgressSub =>
      'Start en ny serie, eller fortsæt med en, du er i gang med.';

  @override
  String get shufflePickStartNew => 'Start noget nyt';

  @override
  String get shufflePickStartNewHint => 'Serier, du ikke har startet';

  @override
  String get shufflePickKeepWatching => 'Se videre';

  @override
  String get shufflePickKeepWatchingHint => 'Fortsæt, hvor du slap';

  @override
  String get shufflePickNewOrStarted => 'Ny eller startet';

  @override
  String get shufflePickSurprise => 'Overrask mig';

  @override
  String get shufflePickPicked => 'UDVALGT TIL DIG';

  @override
  String get shufflePickClosest => 'NÆRMESTE MATCH';

  @override
  String shufflePickRelaxed(int count, String answers) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Intet matchede alle svar, så dette forslag ignorerer dine svar på $answers.',
      one:
          'Intet matchede alle svar, så dette forslag ignorerer dit svar på $answers.',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickRelaxSeen => 'set før';

  @override
  String get shufflePickRelaxProgress => 'ny eller startet';

  @override
  String get shufflePickRelaxTime => 'tid';

  @override
  String get shufflePickRelaxGenre => 'genre';

  @override
  String get shufflePickRelaxLibrary => 'bibliotek';

  @override
  String shufflePickAnd(String first, String second) {
    return '$first og $second';
  }

  @override
  String get shufflePickMoreInfo => 'Mere info';

  @override
  String get shufflePickNotThisOne => 'Ikke denne';

  @override
  String get shufflePickShuffleAgain => 'Bland igen';

  @override
  String get shufflePickStartOver => 'Start forfra';

  @override
  String shufflePickCount(int current, int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'Forslag $current af $totalString match',
      one: 'Forslag $current af 1 match',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickAlsoFits => 'PASSER OGSÅ';

  @override
  String get shufflePickInProgress => 'I gang';

  @override
  String get shufflePickNothing => 'Intet at vælge imellem';

  @override
  String get shufflePickLoadFailed => 'Kunne ikke indlæse fra serveren.';

  @override
  String get subtitleSyncTitle => 'Synkroniser med lyd';

  @override
  String get subtitleSyncAction => 'Synkroniser';

  @override
  String get subtitleSyncReset => 'Nulstil timing';

  @override
  String get subtitleSyncOriginalTiming => 'Oprindelig timing';

  @override
  String get subtitleSyncHint =>
      'Serveren lytter til lyden og flytter underteksterne, så de passer. På en lang video kan dette tage et par minutter.';

  @override
  String get subtitleSyncQueued => 'Venter på serveren';

  @override
  String get subtitleSyncAnalyzing => 'Lytter til lyden';

  @override
  String get subtitleSyncMatching => 'Matcher underteksterne';

  @override
  String get subtitleSyncAlreadySynced =>
      'Underteksterne passer allerede til lyden.';

  @override
  String get subtitleSyncNoMatch =>
      'Disse undertekster passer ikke til lyden. De er sandsynligvis til en anden udgivelse.';

  @override
  String get subtitleSyncNoAudio =>
      'Serveren kan ikke læse lyden i denne video.';

  @override
  String get subtitleSyncUnavailable =>
      'Serveren kan ikke synkronisere undertekster lige nu. Prøv igen senere.';

  @override
  String get subtitleSyncChanged =>
      'Underteksterne blev ændret, mens de blev synkroniseret. Prøv igen.';

  @override
  String get subtitleSyncFailed => 'Underteksterne kunne ikke synkroniseres.';

  @override
  String get subtitleSyncResetDone => 'Oprindelig timing gendannet.';

  @override
  String get subtitleSyncError =>
      'Kunne ikke få forbindelse til serverens synkronisering af undertekster.';

  @override
  String get subtitleSyncForbidden =>
      'Denne konto kan ikke synkronisere undertekster.';

  @override
  String subtitleSyncSynced(String offset) {
    return 'Synkroniseret ($offset)';
  }

  @override
  String get subtitleSyncStillRunning =>
      'Serveren synkroniserer stadig. Den nye timing vises, næste gang underteksterne indlæses.';

  @override
  String get favoriteMoviesRow => 'Favoritfilm';

  @override
  String get favoriteSeriesRow => 'Favoritserier';

  @override
  String get favoriteEpisodesRow => 'Favoritafsnit';

  @override
  String get favoritePeopleRow => 'Favoritpersoner';

  @override
  String get favoriteArtistsRow => 'Favoritkunstnere';

  @override
  String get favoriteMusicVideosRow => 'Favoritmusikvideoer';

  @override
  String get favoriteAlbumsRow => 'Favoritalbum';

  @override
  String get favoriteSongsRow => 'Favoritsange';

  @override
  String get imdbListsTitle => 'IMDb-lister';

  @override
  String get imdbListsSubtitle => 'Sorter rækkerne med IMDb-toplister.';

  @override
  String get tmdbListsTitle => 'TMDB-lister';

  @override
  String get tmdbListsSubtitle => 'Sorter rækkerne med TMDB-toplister.';

  @override
  String get tmdbListsNeedsKey =>
      'En TMDB API-nøgle skal konfigureres i Moonbase-indstillingerne for at bruge denne funktion.';

  @override
  String get seerrRowsTitle => 'Seerr-rækker';

  @override
  String get seerrRowsSubtitle => 'Konfigurer Udforsk-rækker fra Seerr.';

  @override
  String get customRowsTitle => 'Tilpassede rækker';

  @override
  String get customRowsSubtitle =>
      'AVANCERET: Konfigurer tilpassede rækker på hjemmeskærmen fra forskellige kilder.';

  @override
  String get mediaTypeBadgesTitle => 'Medietype-badges';

  @override
  String get mediaTypeBadgesSubtitle =>
      'Vis FILM / SERIE-mærker på eksterne kort i startskærmens rækker';

  @override
  String get refreshCustomRowsTitle => 'Opdater tilpassede rækker';

  @override
  String get refreshCustomRowsSubtitle =>
      'Gennemtving en fuld opdatering af cacherne til de tilpassede rækker.';

  @override
  String get refreshCustomRowsProgressTitle => 'Opdaterer tilpassede rækker';

  @override
  String get refreshCustomRowsProgressBody =>
      'Opdaterer dine tilpassede rækker og deres cacher...';

  @override
  String get refreshCustomRowsDone => 'Dine tilpassede rækker er opdateret.';

  @override
  String refreshCustomRowsFailed(String detail) {
    return 'Kunne ikke opdatere tilpassede rækker: $detail';
  }

  @override
  String get rewatchRowTitle => 'Se igen';

  @override
  String get displayRewatchRow => 'Vis rækken »Se igen«';

  @override
  String get displayRewatchRowSubtitle =>
      'Vis rækken Se igen i Hjem-sektioner.';

  @override
  String get rewatchSortDescription =>
      'Vælg sorteringsmetode for færdigsete elementer';

  @override
  String get rewatchSortRecentlyWatched => 'Senest set';

  @override
  String get rewatchSortRandom => 'Tilfældig';

  @override
  String get rewatchIncludeMovies => 'Medtag film';

  @override
  String get rewatchIncludeMoviesSubtitle => 'Vis sete film i rækken Se igen';

  @override
  String get rewatchIncludeShows => 'Medtag serier';

  @override
  String get rewatchIncludeShowsSubtitle =>
      'Vis sete tv-serier i rækken Se igen';

  @override
  String get rewatchIncludeCollections => 'Medtag samlinger';

  @override
  String get rewatchIncludeCollectionsSubtitle =>
      'Vis sete samlinger i rækken Se igen';

  @override
  String get homeRowKindCollections => 'Samlingsrække';

  @override
  String homeRowKindCollectionsFrom(String server) {
    return 'Samlingsrække fra $server';
  }

  @override
  String get homeRowKindGenres => 'Genrerække';

  @override
  String get homeRowKindPlaylists => 'Række med afspilningslister';

  @override
  String get homeRowKindAudio => 'Lydrække';

  @override
  String get stillWatchingPromptDescription =>
      'Spørg, om du vil fortsætte med at se, efter X afsnit i træk.';

  @override
  String get audioRedetectTitle => 'Registrer igen & brug anbefalede';

  @override
  String get audioRedetectSubtitle =>
      'Kør lydregistrering igen, og nulstil til de anbefalede indstillinger.';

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
