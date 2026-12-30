// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Estonian (`et`).
class AppLocalizationsEt extends AppLocalizations {
  AppLocalizationsEt([String locale = 'et']) : super(locale);

  @override
  String get appTitle => 'Moonfin';

  @override
  String get animeMarkerFiller => 'Täidedstext';

  @override
  String get animeMarkerMixed => 'Segamini';

  @override
  String get animeMarkerAnimeCanon => 'Anime kaanon';

  @override
  String get animeMarkerMangaCanon => 'Manga Canon';

  @override
  String get animeMarkerSubbed => 'Tellinud';

  @override
  String get animeMarkerDubbed => 'Dubleeritud';

  @override
  String get animeMarkerSubbedAndDubbed => 'Subtiitrid / Dubleeritud';

  @override
  String get animeMarkerSubbedShort => 'Sub';

  @override
  String get animeMarkerDubbedShort => 'Dub';

  @override
  String get animeMarkerSubbedAndDubbedShort => 'Sub/Dub';

  @override
  String get animeMarkerPending => 'Ootel';

  @override
  String get animeMarkerRecap => 'Kokkuvõte';

  @override
  String get interfaceLanguage => 'Liidese keel';

  @override
  String get systemLanguageDefault => 'Süsteemi vaikimisi';

  @override
  String get signIn => 'Logi sisse';

  @override
  String get signingIn => 'Sisselogimine...';

  @override
  String get empty => 'Tühi';

  @override
  String connectingToServer(String serverName) {
    return 'Ühenduse loomine aadressiga $serverName';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'Parool';

  @override
  String get username => 'Kasutajanimi';

  @override
  String get email => 'Meil';

  @override
  String get quickConnectInstruction =>
      'Sisestage see kood oma serveri veebi juhtpaneelile:';

  @override
  String get quickConnectScanHint =>
      'Või skannige see telefoniga, mis on teie serverisse sisse logitud';

  @override
  String get quickConnectTapOrScanHint =>
      'Kinnita brauseris või skanni see teise seadmega';

  @override
  String get timesUpTitle => 'Aeg on läbi';

  @override
  String get timesUpMessage => 'See konto pole praegu saadaval.';

  @override
  String timesUpMessageNamed(String name) {
    return 'Kasutaja $name konto pole praegu saadaval.';
  }

  @override
  String timesUpBackIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Tagasi $minutes minuti pärast',
      one: 'Tagasi 1 minuti pärast',
    );
    return '$_temp0';
  }

  @override
  String timesUpResumesToday(String time) {
    return 'Saad seda uuesti kasutada täna kell $time.';
  }

  @override
  String timesUpResumesTomorrow(String time) {
    return 'Saad seda uuesti kasutada homme kell $time.';
  }

  @override
  String timesUpResumesOn(String day, String time) {
    return 'Saad seda uuesti kasutada: $day kell $time.';
  }

  @override
  String get waitingForAuthorization => 'Autoriseerimise ootel...';

  @override
  String get back => 'Tagasi';

  @override
  String get serverUnavailable => 'Server pole saadaval';

  @override
  String get loginFailed => 'Sisselogimine ebaõnnestus';

  @override
  String get loginForbidden =>
      'Selle kontoga ei saa praegu sisse logida. Konto võib olla väljaspool lubatud kasutusaega, lukustatud või keelatud. Proovi hiljem uuesti või pöördu administraatori poole.';

  @override
  String quickConnectUnavailable(String detail) {
    return 'QuickConnect pole saadaval: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'QuickConnect pole saadaval ($status): $detail';
  }

  @override
  String get whosWatching => 'Kes vaatab?';

  @override
  String get signedInOnThisDevice => 'Selles seadmes sisse logitud';

  @override
  String get pinRequired => 'Nõuab PIN-koodi';

  @override
  String get passwordRequired => 'Nõuab parooli';

  @override
  String continueAsUser(String name) {
    return 'Jätka kasutajana $name';
  }

  @override
  String switchToUser(String name) {
    return 'Lülitu kasutajale $name';
  }

  @override
  String signedInAsOnServer(String user, String server) {
    return 'Sisse logitud kui $user serveris $server';
  }

  @override
  String get accountActive => 'Aktiivne';

  @override
  String get profilePictureChange => 'Muuda pilti';

  @override
  String get profilePictureRemove => 'Eemalda pilt';

  @override
  String get profilePictureEditHint => 'Muuda profiilipilti';

  @override
  String profilePictureUnsupported(String server) {
    return 'Seda pilti ei saa serveris $server profiilipildina kasutada';
  }

  @override
  String get profilePictureFailed => 'Profiilipildi uuendamine ebaõnnestus';

  @override
  String get avatarPickerTitle => 'Vali avatar';

  @override
  String get avatarPickerSubtitle =>
      'Sellest saab sinu profiilipilt selles serveris.';

  @override
  String get avatarPickerPeople => 'Inimesed';

  @override
  String get avatarPickerAnimals => 'Loomad';

  @override
  String get avatarPickerUse => 'Kasuta seda avatari';

  @override
  String get avatarPickerUpdated => 'Profiilipilt on uuendatud';

  @override
  String get avatarPickerUploadPhoto => 'Laadi foto üles';

  @override
  String get avatarPickerNow => 'Nüüd';

  @override
  String get avatarPickerNew => 'Uus';

  @override
  String get avatarPickerYourPicture => 'Sinu praegune pilt';

  @override
  String get avatarPickerKeepCurrent => 'Jäta praegune pilt';

  @override
  String get addUser => 'Lisa kasutaja';

  @override
  String get selectServer => 'Valige Server';

  @override
  String appVersionFooter(String version) {
    return 'Moonfin versioon $version';
  }

  @override
  String get savedServers => 'Salvestatud serverid';

  @override
  String get discoveredServers => 'Avastatud serverid';

  @override
  String get noneFound => 'Ühtegi ei leitud';

  @override
  String get unableToConnectToServer => 'Serveriga ei saa ühendust luua';

  @override
  String get addServer => 'Lisa server';

  @override
  String get embyConnect => 'Emby Ühendage';

  @override
  String get removeServer => 'Eemalda server';

  @override
  String removeServerConfirmation(String serverName) {
    return 'Kas eemaldada \"$serverName\" oma serveritest?';
  }

  @override
  String get cancel => 'Tühista';

  @override
  String get remove => 'Eemalda';

  @override
  String get connectToServer => 'Ühendage serveriga';

  @override
  String get serverAddress => 'Serveri aadress';

  @override
  String get serverAddressHint => 'https://your-server.example.com';

  @override
  String get connect => 'Ühendage';

  @override
  String get secureStorageUnavailable =>
      'Turvaline salvestusruum pole saadaval';

  @override
  String get secureStorageUnavailableMessage =>
      'Moonfin ei pääsenud teie süsteemi võtmehoidjale juurde. Sisselogimine võib jätkuda, kuid žetoonide turvaline salvestus ei pruugi olla saadaval enne, kui võtmehoidja on lukust avatud.';

  @override
  String get ok => 'OK';

  @override
  String get settingsAppearanceTheme => 'Rakenduse teema';

  @override
  String get detailScreenStyle => 'Detailivaate stiil';

  @override
  String get detailScreenStyleSubtitle =>
      'Klassikaline on algne keskjoondatud Moonfini paigutus. Moodne on kohanduv kinolik paigutus.';

  @override
  String detailScreenStyleTreeDescription(String themeName) {
    return 'Kasutatakse muusika, raamatute ja esitusloendite jaoks, kui teema $themeName paigutus on sisse lülitatud';
  }

  @override
  String get detailScreenStyleMoonfin => 'Klassikaline';

  @override
  String get detailScreenStyleModern => 'Moodne';

  @override
  String get detailScreenStyleSpotlight => 'Fookus';

  @override
  String get spotlightMoreActions => 'Rohkem toiminguid';

  @override
  String get spotlightCastCrewStudios =>
      'Osatäitjad, võttemeeskond ja stuudiod';

  @override
  String get spotlightChaptersExtras => 'Peatükid ja lisamaterjalid';

  @override
  String get spotlightFileDetails => 'Faili üksikasjad';

  @override
  String get spotlightSimilarRecommendations => 'Sarnased ja soovitused';

  @override
  String get spotlightSeasonsEpisodes => 'Hooajad ja episoodid';

  @override
  String get spotlightMoreEpisodes => 'Rohkem episoode';

  @override
  String get spotlightFilmography => 'Filmograafia';

  @override
  String get spotlightCollectionsCard => 'Kollektsioonid';

  @override
  String get spotlightPlaylistOrder => 'Esitusloendi järjekord';

  @override
  String get spotlightMoviesAndShows => 'Filmid ja sarjad';

  @override
  String get spotlightSimilarSeerr => 'Sarnased (Seerr)';

  @override
  String get spotlightRecommendationsSeerr => 'Soovitused (Seerr)';

  @override
  String spotlightPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count inimest',
      one: '1 inimene',
    );
    return '$_temp0';
  }

  @override
  String spotlightFactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fakti',
      one: '1 fakt',
    );
    return '$_temp0';
  }

  @override
  String spotlightTagsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count silti',
      one: '1 silt',
    );
    return '$_temp0';
  }

  @override
  String spotlightStudiosCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stuudiot',
      one: '1 stuudio',
    );
    return '$_temp0';
  }

  @override
  String spotlightChaptersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count peatükki',
      one: '1 peatükk',
    );
    return '$_temp0';
  }

  @override
  String spotlightExtrasCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lisamaterjali',
      one: '1 lisamaterjal',
    );
    return '$_temp0';
  }

  @override
  String spotlightSeasonsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hooaega',
      one: '1 hooaeg',
    );
    return '$_temp0';
  }

  @override
  String spotlightEpisodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count episoodi',
      one: '1 episood',
    );
    return '$_temp0';
  }

  @override
  String spotlightMoviesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filmi',
      one: '1 film',
    );
    return '$_temp0';
  }

  @override
  String spotlightShowsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sarja',
      one: '1 sari',
    );
    return '$_temp0';
  }

  @override
  String spotlightTracksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count helirada',
      one: '1 helirada',
    );
    return '$_temp0';
  }

  @override
  String spotlightItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count üksust',
      one: '1 üksus',
    );
    return '$_temp0';
  }

  @override
  String spotlightAlbumsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count albumit',
      one: '1 album',
    );
    return '$_temp0';
  }

  @override
  String spotlightCollectionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kogu',
      one: '1 kogu',
    );
    return '$_temp0';
  }

  @override
  String spotlightTitlesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count teost',
      one: '1 teos',
    );
    return '$_temp0';
  }

  @override
  String get detailScreenStyleNouveau => 'Nouveau';

  @override
  String get detailScreenStyleMinimalist => 'Minimalistlik';

  @override
  String get detailScreenStyleStage => 'Lava';

  @override
  String get detailScreenStylePremiere => 'Esietendus';

  @override
  String get detailScreenStyleQuickLook => 'Kiirvaade';

  @override
  String get detailScreenStyleFrost => 'Härmatis';

  @override
  String get detailScreenStyleMarquee => 'Marquee';

  @override
  String get quickLookOpenFullPage => 'Ava kogu leht';

  @override
  String get quickLookBackToClose => 'Sulgemiseks vajuta Tagasi';

  @override
  String quickLookSeasonPlayed(int played, int total) {
    return '$played / $total';
  }

  @override
  String get expandedTabs => 'Laiendatud vahekaardid';

  @override
  String get expandedTabsSubtitle =>
      'Näita vahekaardi sisu automaatselt vahekaartide sirvimisel. Lülita välja, et avada ja sulgeda iga vahekaart käsitsi.';

  @override
  String get showTechnicalDetails => 'Kas näidata tehnilisi andmeid?';

  @override
  String get showTechnicalDetailsSubtitle =>
      'Näita bänneri kokkuvõttes koodeki, eraldusvõime ja voo teavet';

  @override
  String get detailShowFullDate => 'Kuva täpne kuupäev';

  @override
  String get detailShowFullDateSubtitle =>
      'Kuva üksikasjade lehtedel ainult aasta asemel täpne ilmumis- või eetrikuupäev';

  @override
  String get recommendationSystem => 'Soovitussüsteem';

  @override
  String get recommendationSystemSubtitle =>
      'Kasuta kohalikul meediakogul põhinevat algoritmi „Moonfin soovitab“ või TMDb võrgupõhiseid sarnasusmõõdikuid. Märkus: võrgusoovitused vajavad Seerri integratsiooni.';

  @override
  String get recommendationSystemMoonfin => 'Moonfin soovitab';

  @override
  String get recommendationSystemJellyfin => 'Serveri soovitused';

  @override
  String get recommendationSystemTmdb => 'TMDb sarnasus';

  @override
  String get recommendationSystemHybrid => 'Hübriid';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'Kas piirata vanusepiiranguga?';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'Piira „Moonfin soovitab“ ettepanekuid sihtmeedia vanusepiirangu järgi';

  @override
  String get interfaceStyle => 'Liidese stiil';

  @override
  String get interfaceStyleSubtitle =>
      'Automaatne kohandub sinu seadmega. Vali Apple või Material, et sundida kindlat välimust.';

  @override
  String get appIcon => 'Rakenduse ikoon';

  @override
  String get appIconClassic => 'Klassikaline';

  @override
  String get appIconDeepSea => 'Süvameri';

  @override
  String get appIconPearl => 'Pärl';

  @override
  String get appIconAurora => 'Virmalised';

  @override
  String get appIconDusk => 'Videvik';

  @override
  String get appIconEmber => 'Hõõg';

  @override
  String get appIconLagoon => 'Laguun';

  @override
  String get appIconGilded => 'Kullatud';

  @override
  String get appIconNeon => 'Neoon';

  @override
  String get appIconGraphite => 'Grafiit';

  @override
  String get appIconBlossom => 'Õis';

  @override
  String get appIconStarlight => 'Tähevalgus';

  @override
  String get appIconAndroidCloses =>
      'Moonfin sulgub, et ikooni vahetada. Ava see uuesti uue ikooni kaudu.';

  @override
  String get interfaceStyleAutomatic => 'Automaatne';

  @override
  String get interfaceStyleApple => 'Apple';

  @override
  String get interfaceStyleMaterial => 'Material';

  @override
  String get interfaceLayout => 'Kasutajaliidese Paigutus';

  @override
  String get interfaceLayoutSubtitle =>
      'Asenda tuvastatud paigutus, kui seade tuntakse valesti ära. Muudatuste rakendamiseks taaskäivita Moonfin.';

  @override
  String get interfaceLayoutAutomatic => 'Automaatne';

  @override
  String get interfaceLayoutTv => 'TV';

  @override
  String get interfaceLayoutDesktop => 'Töölaud';

  @override
  String get interfaceLayoutPhone => 'Telefon';

  @override
  String get glassQuality => 'Klaasi kvaliteet';

  @override
  String get oledMode => 'OLED režiim';

  @override
  String get oledModeSubtitle =>
      'Teeb mustad toonid sügavamaks ja rikastab värve. Parim OLED ekraanidel.';

  @override
  String get oledModeSubtle => 'Tagasihoidlik';

  @override
  String get oledModeVivid => 'Ergas';

  @override
  String get glassQualitySubtitle =>
      'Automaatne valib selle seadme jaoks parima klaasiefekti. Täielik sunnib päris hägustuse, Vähendatud kasutab kerget klaasi, mis säästab GPU jõudlust.';

  @override
  String get glassQualityAuto => 'Automaatne';

  @override
  String get glassQualityFull => 'Täielik';

  @override
  String get glassQualityReduced => 'Vähendatud';

  @override
  String get performanceMode => 'Jõudlus';

  @override
  String get performanceModeSubtitle =>
      'Automaatrežiim hindab seda seadet ja hoiab vähese mäluga seadmetes ressursse kokku: mälus hoitakse vähem pilte ja treilerid jäävad staatilisteks piltideks. Rakendub täielikult järgmisel käivitamisel.';

  @override
  String get performanceModeAuto => 'Auto';

  @override
  String get performanceModeStandard => 'Tavaline';

  @override
  String get performanceModeReduced => 'Vähendatud';

  @override
  String get rendererMode => 'Renderdaja';

  @override
  String get rendererModeSubtitle =>
      'Automaatrežiim kasutab Impellerit seadmetes, mille graafika saab sellega sujuvalt hakkama, ja mujal Skiat. Vali Skia, kui animatsioonid või video kuvatakse valesti. Rakendub järgmisel käivitamisel.';

  @override
  String get rendererModeAuto => 'Automaatne';

  @override
  String get rendererModeSkia => 'Skia';

  @override
  String get trailerPreviewHeldBack =>
      'Välja lülitatud kuna Jõudlus on sellel seadmel seadistatud Vähendatuks';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'Lülitage Moonfini ja Neon Pulse vahel ilma rakendust taaskäivitamata';

  @override
  String get customThemeTitle => 'Kohandatud teema';

  @override
  String get customThemeSubtitle =>
      'Kohandatud teemad muudavad Moonfini visuaalseid elemente kõikjal. Vali oma stiiliga sobiv variant.';

  @override
  String get keyboardStyle => 'Klaviatuuri stiil';

  @override
  String get keyboardStyleDescription =>
      'Süsteemi oma kasutab sinu teleri enda klaviatuuri. Klassikaline on algne Moonfini klaviatuur. Klaas on suuremate klahvidega matt paneel. Dokitud täidab ekraani alaosa ja näitab sisestatavat teksti klahvide kohal.';

  @override
  String get keyboardStyleNative => 'Süsteemi oma';

  @override
  String get keyboardStyleClassic => 'Klassikaline';

  @override
  String get keyboardStyleGlass => 'Klaas';

  @override
  String get keyboardStyleDocked => 'Dokitud';

  @override
  String get keyboardSpace => 'tühik';

  @override
  String get keyboardHoldForAccents => 'hoia lisatähtede jaoks';

  @override
  String get keyboardClose => 'sulge';

  @override
  String get controller => 'Mängupult';

  @override
  String get gamepadNavigation => 'Mängupuldiga navigeerimine';

  @override
  String get gamepadNavigationDescription =>
      'Luba ühendatud mängupuldil liigutada fookust ning valida asju';

  @override
  String get themeMoonfin => 'Moonfin';

  @override
  String get themeMoonfinSubtitle =>
      'Praegune Moonfin välimus, mida olete kõik armastama hakanud';

  @override
  String get themeNeonPulse => 'Neoonpulss';

  @override
  String get themeNeonPulseSubtitle =>
      'Synthwave stiil magenta sära, tsüaani teksti ja tugevama kroomitud kontrastiga';

  @override
  String get themeGlass => 'Klaas';

  @override
  String get themeGlassSubtitle =>
      'Vedela klaasi stiil hõljuva üleminekuga taustal, härmatanud pinnad ja Apple’i sinine rõhuvärv';

  @override
  String get theme8BitHero => '8-bitine kangelane';

  @override
  String get theme8BitHeroSubtitle =>
      'Retro pikslikunsti stiil jämeda paleti, kandiliste äärte, teravate varjude ja pikslifondiga';

  @override
  String get embyConnectSignInSubtitle =>
      'Logige sisse oma Emby Connecti kontoga';

  @override
  String get emailOrUsername => 'E-post või kasutajanimi';

  @override
  String get selectAServer => 'Valige server';

  @override
  String get tryAgain => 'Proovige uuesti';

  @override
  String get noLinkedServers =>
      'Selle Emby Connecti kontoga pole lingitud ühtegi serverit';

  @override
  String get invalidEmbyConnectCredentials =>
      'Kehtetud Emby Connecti mandaadid';

  @override
  String get invalidEmbyConnectLogin =>
      'Kehtetu Emby Connecti kasutajanimi või parool';

  @override
  String get embyConnectExchangeNotSupported =>
      'Server ei toeta Emby Connecti vahetust';

  @override
  String get embyConnectNetworkError =>
      'Võrgutõrge Emby Connecti või valitud serveriga ühenduse võtmisel';

  @override
  String get signInWithPlex => 'Logi sisse teenusega Plex';

  @override
  String get plexLinkInstructions =>
      'Ava mis tahes seadmes aadress plex.tv/link ja sisesta see kood';

  @override
  String get plexOpenLink => 'Ava plex.tv/link';

  @override
  String get plexWaitingForApproval => 'Ootame, kuni koodi kinnitad...';

  @override
  String get plexSignInWithPassword => 'Logi sisse parooliga';

  @override
  String get plexVerificationCode => 'Kinnituskood';

  @override
  String get plexNoServers => 'Sellelt kontolt ei leitud ühtegi Plexi serverit';

  @override
  String get loadingLinkedServers => 'Lingitud serverite laadimine...';

  @override
  String get connectingToServerEllipsis => 'Ühenduse loomine serveriga...';

  @override
  String get noReachableAddress => 'Kättesaadav aadress puudub';

  @override
  String get invalidServerExchangeResponse =>
      'Vale vastus serverivahetuse lõpp-punktist';

  @override
  String unableToConnectTo(String target) {
    return 'Ühendust ei saa luua $target';
  }

  @override
  String get exitApp => 'Kas lahkuda Moonfinist?';

  @override
  String get exitAppConfirmation => 'Kas soovite kindlasti väljuda?';

  @override
  String get exit => 'Välju';

  @override
  String get gameMenu => 'Menüü';

  @override
  String get gamePaused => 'Pausil';

  @override
  String get gameSaveState => 'Salvesta olek';

  @override
  String get games => 'Mängud';

  @override
  String get gameLoadState => 'Laadi olek';

  @override
  String get gameFastForward => 'Kiirkerimine';

  @override
  String get gameOrientation => 'Mängu ekraanisuund';

  @override
  String get gameOrientationSubtitle => 'Ekraani suund mängimise ajal';

  @override
  String get landscape => 'Horisontaalne';

  @override
  String get portrait => 'Vertikaalne';

  @override
  String get gameEmulatorSettings => 'Emulaatori seaded';

  @override
  String get gameNoCoreOptions =>
      'Sellel tuumal pole reguleeritavaid valikuid.';

  @override
  String get gameHoldToOpenMenu => 'Hoia all, et avada menüü';

  @override
  String get gameKeepPlaying => 'Jätka mängimist';

  @override
  String get gameSaveAndExit => 'Salvesta ja välju';

  @override
  String get gameExitGame => 'Välju mängust';

  @override
  String get gameSavingBeforeExit => 'Salvestamine…';

  @override
  String get gameSaveFailedStillPlaying =>
      'Olekut ei õnnestunud salvestada. Mäng jätkub.';

  @override
  String get gamePlaybackUnsupported =>
      'See seade ei toeta veel mängude mängimist.';

  @override
  String get noHomeRowsLoaded => 'Ühtegi kodurida ei saanud laadida';

  @override
  String get noHomeRowsHint =>
      'Proovige aktiivseid koduosasid värskendada või vähendada.';

  @override
  String get retryHomeRows => 'Proovige koduridu uuesti';

  @override
  String get guide => 'Juhend';

  @override
  String get recordings => 'Salvestised';

  @override
  String get schedule => 'Ajakava';

  @override
  String get series => 'Sarjad';

  @override
  String get noItemsFound => 'Üksusi ei leitud';

  @override
  String get home => 'Avaleht';

  @override
  String get browseAll => 'Sirvi kõiki';

  @override
  String get genres => 'Žanrid';

  @override
  String get collectionPlaceholder => 'Siin kuvatakse kollektsiooni üksused';

  @override
  String get browseByLetter => 'Sirvige kirjade kaupa';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'Siin kuvatakse tähestikuline sirvimine';

  @override
  String get suggestions => 'Ettepanekud';

  @override
  String get suggestionsPlaceholder => 'Soovitatud üksused kuvatakse siin';

  @override
  String get failedToLoadLibraries => 'Teekide laadimine ebaõnnestus';

  @override
  String get noLibrariesFound => 'Ühtegi raamatukogu ei leitud';

  @override
  String get library => 'Meediakogu';

  @override
  String get displaySettings => 'Kuva seaded';

  @override
  String get allGenres => 'Kõik žanrid';

  @override
  String get noGenresFound => 'Žanreid ei leitud';

  @override
  String failedToLoadFolderError(String error) {
    return 'Kausta laadimine ebaõnnestus: $error';
  }

  @override
  String get thisFolderIsEmpty => 'See kaust on tühi';

  @override
  String itemCountLabel(int count) {
    return '$count üksused';
  }

  @override
  String get failedToLoadFavorites => 'Lemmikute laadimine ebaõnnestus';

  @override
  String get retry => 'Proovi uuesti';

  @override
  String get noFavoritesYet => 'Lemmikuid veel pole';

  @override
  String get favorites => 'Lemmikud';

  @override
  String totalCountItems(int count) {
    return '$count Üksused';
  }

  @override
  String get continuing => 'Jätkub';

  @override
  String get ended => 'Lõppenud';

  @override
  String get seriesStatusUnreleased => 'Ilmumata';

  @override
  String get sortAndFilter => 'Sorteeri ja filtreeri';

  @override
  String get type => 'Tüüp';

  @override
  String get sortBy => 'Sorteeri';

  @override
  String get display => 'Ekraan';

  @override
  String get imageType => 'Pildi tüüp';

  @override
  String get posterSize => 'Plakati suurus';

  @override
  String get small => 'Väike';

  @override
  String get medium => 'Keskmine';

  @override
  String get large => 'Suur';

  @override
  String get extraLarge => 'Eriti suur';

  @override
  String get uiScaleGrandparents => 'Vanavanemad';

  @override
  String get uiScaleGreatGrandparents => 'Vanavanavanemad';

  @override
  String get scrollDirection => 'Kerimise Suund';

  @override
  String get scrollDirectionVertical => 'Vertikaalne';

  @override
  String get scrollDirectionHorizontal => 'Horisontaalne';

  @override
  String libraryGenresTitle(String name) {
    return '$name — Žanrid';
  }

  @override
  String get views => 'Vaated';

  @override
  String get albums => 'Albumid';

  @override
  String get albumArtists => 'Albumi kunstnikud';

  @override
  String get artists => 'Esitajad';

  @override
  String get bookmarks => 'Järjehoidjad';

  @override
  String get noSavedBookmarks =>
      'Selle pealkirja jaoks pole veel salvestatud järjehoidjaid.';

  @override
  String get openBook => 'Ava raamat';

  @override
  String get chapter => 'Peatükk';

  @override
  String get page => 'Lehekülg';

  @override
  String get bookmark => 'Järjehoidja';

  @override
  String get justNow => 'Just praegu';

  @override
  String minutesAgo(int count) {
    return '${count}m tagasi';
  }

  @override
  String hoursAgo(int count) {
    return '${count}h tagasi';
  }

  @override
  String daysAgo(int count) {
    return '${count}d tagasi';
  }

  @override
  String get discoverySubjects => 'Avastusobjektid';

  @override
  String get apply => 'Rakenda';

  @override
  String get openLink => 'Ava link';

  @override
  String get scanWithYourPhone => 'Skannige oma telefoniga';

  @override
  String get audiobookGenres => 'Audioraamatu žanrid';

  @override
  String get scrollLeft => 'Kerige vasakule';

  @override
  String get scrollRight => 'Kerige paremale';

  @override
  String get scrollToTop => 'Keri tippu';

  @override
  String get couldNotLoadGenre => 'Seda žanrit ei saanud praegu laadida.';

  @override
  String get continueReading => 'Jätka lugemist';

  @override
  String get savedHighlights => 'Salvestatud esiletõstmised';

  @override
  String get continueListening => 'Jätka kuulamist';

  @override
  String get listen => 'Kuulake';

  @override
  String get resume => 'Jätka';

  @override
  String get failedToLoadLibrary => 'Teegi laadimine ebaõnnestus';

  @override
  String get popularNow => 'Praegu populaarne';

  @override
  String get savedForLater => 'Salvestatud hilisemaks';

  @override
  String get topListens => 'Parimad kuulamised';

  @override
  String get unreadDiscoveries => 'Lugemata avastused';

  @override
  String get pickUpAgain => 'Võtke uuesti üles';

  @override
  String get bookHighlightsDescription =>
      'Teie raamatud tipphetkede, lemmikute või lugemise edenemisega.';

  @override
  String get handPickedFromLibrary => 'Teie raamatukogust käsitsi valitud.';

  @override
  String get handPickedFromListeningQueue =>
      'Teie kuulamisjärjekorrast käsitsi valitud.';

  @override
  String get booksWithHighlights =>
      'Raamatud tipphetkede, lemmikute või lugemise edenemisega.';

  @override
  String get jumpBackNarration =>
      'Hüppa tagasi jutustamisse ilma oma kohta jahtimata.';

  @override
  String get unreadBooksReady =>
      'Lugemata raamatud on järgmiseks vaikseks tunniks valmis.';

  @override
  String get quickAccessFavorites =>
      'Kiire juurdepääs raamatutele, mille juurde naased.';

  @override
  String get searchAudiobooks => 'Otsige audioraamatuid';

  @override
  String get searchYourLibrary => 'Otsige oma raamatukogust';

  @override
  String get pickUpStory => 'Jätkake lugu sealt, kus pooleli jäite';

  @override
  String get savedPlacesChapters =>
      'Teie salvestatud kohad ja lõpetamata peatükid';

  @override
  String authorsCount(int count) {
    return '$count autorid';
  }

  @override
  String genresCount(int count) {
    return '$count žanrid';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent% valmis';
  }

  @override
  String get readyWhenYouAre => 'Valmis, kui oled';

  @override
  String get details => 'Üksikasjad';

  @override
  String get listeningRoom => 'Kuulamistuba';

  @override
  String get bookmarksAndProgress => 'Järjehoidjad ja edenemine';

  @override
  String titlesArrangedForBrowsing(int count) {
    return '$count pealkirjad, mis on seatud esmaseks lugemiseks sirvimiseks.';
  }

  @override
  String get titles => 'Pealkirjad';

  @override
  String get allTitles => 'Kõik pealkirjad';

  @override
  String get authors => 'Autorid';

  @override
  String get browseByAuthor => 'Sirvi autori järgi';

  @override
  String get browseByGenre => 'Sirvi žanri järgi';

  @override
  String get discover => 'Avastage';

  @override
  String get noBookmarkedItems => 'Järjehoidjatesse lisatud üksusi pole veel';

  @override
  String get nothingMatchesSection =>
      'Sellele jaotisele ei vasta veel midagi. Proovige teist vahekaarti või tulge pärast teegi sünkroonimise lõppemist tagasi.';

  @override
  String get audiobooks => 'Audioraamatud';

  @override
  String noLabelFound(String label) {
    return '$label ei leitud';
  }

  @override
  String get folder => 'Kaust';

  @override
  String get filters => 'Filtrid';

  @override
  String get readingStatus => 'Lugemise olek';

  @override
  String get playedStatus => 'Mänginud olek';

  @override
  String get readStatus => 'Lugege';

  @override
  String get watched => 'Vaadatud';

  @override
  String get unread => 'Lugemata';

  @override
  String get unwatched => 'Vaatamata';

  @override
  String get seriesStatus => 'Sarja olek';

  @override
  String get allLibraries => 'Kõik raamatukogud';

  @override
  String get books => 'Raamatud';

  @override
  String get latestBooks => 'Uusimad raamatud';

  @override
  String get latestAudiobooks => 'Uusimad audioraamatud';

  @override
  String get latestComics => 'Uusimad koomiksid';

  @override
  String get comics => 'Koomiksid';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count raamatut',
      one: '1 raamat',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'Raamat';

  @override
  String get bookFormatAudiobook => 'Audioraamat';

  @override
  String get bookFormatComic => 'Koomiks';

  @override
  String get noBooksFound => 'Selle autori jaoks ei leitud ühtegi raamatut.';

  @override
  String get noBooksFoundDescription =>
      'Selles teegis pole veel ühtegi raamatut, audioraamatut ega koomiksit.';

  @override
  String bookPercentRead(int percent) {
    return '$percent% loetud';
  }

  @override
  String bookTimeLeft(String time) {
    return '$time jäänud';
  }

  @override
  String get bookHeroRead => 'Loe';

  @override
  String get bookHeroListen => 'Kuula';

  @override
  String get author => 'Autor';

  @override
  String get unknownAuthor => 'Tundmatu autor';

  @override
  String get uncategorized => 'Kategooriata';

  @override
  String get overview => 'Ülevaade';

  @override
  String get noLibrivoxDescription =>
      'LibriVox pole selle pealkirja kohta veel kirjeldust esitanud.';

  @override
  String get readers => 'Lugejad';

  @override
  String get openLinks => 'Avage lingid';

  @override
  String get librivoxPage => 'LibriVoxi leht';

  @override
  String get internetArchive => 'Interneti-arhiiv';

  @override
  String get rssFeed => 'RSS-voog';

  @override
  String get downloadZip => 'Laadige alla Zip';

  @override
  String sectionCountLabel(int count) {
    return '$count jaotised';
  }

  @override
  String firstPublished(int year) {
    return 'Esmakordselt avaldatud $year';
  }

  @override
  String get noOpenLibraryOverview =>
      'Selle pealkirja kohta pole Open Library ülevaadet veel saadaval.';

  @override
  String get subjects => 'Õppeained';

  @override
  String get all => 'Kõik';

  @override
  String booksCount(int count) {
    return '$count raamatud';
  }

  @override
  String get couldNotLoadSubject => 'Seda teemat ei saanud praegu laadida.';

  @override
  String get audiobookDetails => 'Audioraamatu üksikasjad';

  @override
  String authorsCountTitle(int count) {
    return '$count Autorid';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count audioraamatut',
      one: '1 audioraamat',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'Lugude loend';

  @override
  String get itemListPlaceholder => 'Siin kuvatakse üksuste loend';

  @override
  String get failedToLoad => 'Laadimine ebaõnnestus';

  @override
  String get delete => 'Kustuta';

  @override
  String get save => 'Salvesta';

  @override
  String get moreLikeThis => 'Rohkem sellist';

  @override
  String get castAndCrew => 'Näitlejad ja meeskond';

  @override
  String get collection => 'Kollektsioon';

  @override
  String get episodes => 'Episoodid';

  @override
  String get nextUp => 'Järgmine Üles';

  @override
  String get seasons => 'Hooajad';

  @override
  String get chapters => 'Peatükid';

  @override
  String get features => 'Omadused';

  @override
  String get movies => 'Filmid';

  @override
  String get musicVideos => 'Muusikavideod';

  @override
  String get other => 'muud';

  @override
  String get discography => 'Diskograafia';

  @override
  String get similarArtists => 'Sarnased kunstnikud';

  @override
  String get tableOfContents => 'Sisukord';

  @override
  String get tracklist => 'Lugude nimekiri';

  @override
  String discNumber(int number) {
    return 'Plaat $number';
  }

  @override
  String get biography => 'Biograafia';

  @override
  String get authorDetails => 'Autori üksikasjad';

  @override
  String get noOverviewAvailable =>
      'Selle pealkirja kohta pole veel ülevaadet saadaval.';

  @override
  String get noBiographyAvailable => 'Selle autori elulugu pole saadaval.';

  @override
  String get unableToLoadAuthorDetails =>
      'Autori üksikasju ei saa praegu laadida.';

  @override
  String published(int year) {
    return 'Avaldatud $year';
  }

  @override
  String get publicationDateUnknown => 'Avaldamise kuupäev teadmata';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hooaega',
      one: '1 hooaeg',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return 'Lõpeb $time';
  }

  @override
  String get items => 'Üksused';

  @override
  String get extras => 'Lisamaterjalid';

  @override
  String get additionalParts => 'Täiendavad osad';

  @override
  String get behindTheScenes => 'Kaadri taga';

  @override
  String get deletedScenes => 'Väljajäetud stseenid';

  @override
  String get featurettes => 'Lühidokumentaalid';

  @override
  String get interviews => 'Intervjuud';

  @override
  String get scenes => 'Stseenid';

  @override
  String get shorts => 'Lühifilmid';

  @override
  String get trailers => 'Treilerid';

  @override
  String timeRemaining(String time) {
    return '$time jäänud';
  }

  @override
  String endsIn(String time) {
    return 'Lõpeb $time pärast';
  }

  @override
  String get view => 'Vaade';

  @override
  String get resumeReading => 'Jätka lugemist';

  @override
  String get read => 'Lugege';

  @override
  String resumeFrom(String position) {
    return 'Jätka $position';
  }

  @override
  String get play => 'Esita';

  @override
  String get startOver => 'Alusta otsast';

  @override
  String get restart => 'Taaskäivitage';

  @override
  String get readOffline => 'Lugege võrguühenduseta';

  @override
  String get playOffline => 'Mängige võrguühenduseta';

  @override
  String get audio => 'Heli';

  @override
  String get subtitles => 'Subtiitrid';

  @override
  String get version => 'Versioon';

  @override
  String get cast => 'Cast';

  @override
  String get castMembers => 'Osatäitjad';

  @override
  String get trailer => 'Treiler';

  @override
  String get finished => 'Valmis';

  @override
  String get favorited => 'Lemmikus';

  @override
  String get favorite => 'Lemmik';

  @override
  String get playlist => 'Esitusloend';

  @override
  String get downloaded => 'Alla laaditud';

  @override
  String get finalizingDownload => 'Lõpetan…';

  @override
  String get queuedDownload => 'Järjekorras';

  @override
  String queuedMoreCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count veel järjekorras',
      one: '1 veel järjekorras',
    );
    return '$_temp0';
  }

  @override
  String get downloadAll => 'Laadige kõik alla';

  @override
  String get download => 'Laadi alla';

  @override
  String get deleteDownloaded => 'Kustuta allalaaditud';

  @override
  String get goToSeries => 'Minge seeriasse';

  @override
  String get goToAlbum => 'Minge albumisse';

  @override
  String get goToArtist => 'Mine Artist';

  @override
  String get goToAlbumOrArtist => 'Mine albumi või esitaja juurde';

  @override
  String get editMetadata => 'Redigeeri metaandmeid';

  @override
  String get less => 'Vähem';

  @override
  String get more => 'Rohkem';

  @override
  String get deleteItem => 'Kustuta üksus';

  @override
  String get deletePlaylist => 'Kustuta esitusloend';

  @override
  String get deletePlaylistMessage =>
      'Kas kustutada see esitusloend serverist?';

  @override
  String get deleteItemMessage => 'Kas kustutada see üksus serverist?';

  @override
  String get failedToDeletePlaylist => 'Esitusloendi kustutamine ebaõnnestus';

  @override
  String get failedToDeleteItem => 'Üksuse kustutamine ebaõnnestus';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'Kustutamine ebaõnnestus järgmise veateatega: $error';
  }

  @override
  String get renamePlaylist => 'Esitusloendi ümbernimetamine';

  @override
  String get playlistName => 'Esitusloendi nimi';

  @override
  String get deleteDownloadedAlbum => 'Allalaaditud albumi kustutamine';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return 'Kas kustutada „$title” allalaaditud lood?';
  }

  @override
  String get downloadedTracksDeleted => 'Allalaaditud lood on kustutatud';

  @override
  String get downloadedTracksDeleteFailed =>
      'Mõnda allalaaditud lugu ei saanud kustutada';

  @override
  String get noTracksLoaded => 'Lugusid pole laaditud';

  @override
  String noItemsLoaded(String itemLabel) {
    return '$itemLabel pole laaditud';
  }

  @override
  String downloadingTitle(String title, int count) {
    return '$title ($count üksuste) allalaadimine...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'Kas olete kindel, et soovite \"$name\" serverist kustutada? Seda toimingut ei saa tagasi võtta.';
  }

  @override
  String get itemDeleted => 'Üksus kustutatud';

  @override
  String get noPlayableTrailerFound => 'Esitatavat treilerit ei leitud.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'Toetamata raamatuvorming: .$extension';
  }

  @override
  String get audioTrack => 'Helirada';

  @override
  String get noOtherAudioTracks => 'Muid heliradasid pole';

  @override
  String get subtitleTrack => 'Subtiitrirada';

  @override
  String get none => 'Puudub';

  @override
  String get downloadSubtitlesLabel => 'Laadi alla subtiitrid...';

  @override
  String get searchOpenSubtitlesPlugin =>
      'Otsige OpenSubtitlesi pistikprogrammi abil';

  @override
  String get downloadSubtitles => 'Laadige alla subtiitrid';

  @override
  String get searchingSubtitles => 'Otsin subtiitreid…';

  @override
  String get fetchingSubtitles => 'Subtiitrite laadimine';

  @override
  String get downloadingSubtitle => 'Laen subtiitreid…';

  @override
  String get selectedSubtitleInvalid => 'Valitud alapealkiri on kehtetu.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'Subtiitrid alla laaditud ja valitud: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'Subtiitrid alla laaditud. Jellyfini üksust värskendades võib kuvamiseks kuluda veidi aega.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return 'Subtiitreid $language ei leitud.';
  }

  @override
  String get selectVersion => 'Valige Versioon';

  @override
  String versionNumber(int number) {
    return 'Versioon $number';
  }

  @override
  String get downloadAllQuality => 'Laadige kõik alla – kvaliteet';

  @override
  String get downloadQuality => 'Allalaadimise kvaliteet';

  @override
  String get downloadQualityHigh => 'Kõrge';

  @override
  String get downloadQualityMedium => 'Keskmine';

  @override
  String get downloadQualityLow => 'Madal';

  @override
  String get downloadQualityMobile => 'Mobiilne';

  @override
  String get originalFileNoReencoding =>
      'Originaalfail, uuesti kodeerimist pole';

  @override
  String get originalFilesNoReencoding =>
      'Originaalfailid, uuesti kodeerimist pole';

  @override
  String get noEpisodesLoaded => 'Ühtegi episoodi pole laaditud';

  @override
  String get downloadScopeTitle => 'Mida alla laadida';

  @override
  String get downloadAllEpisodes => 'Kõik episoodid';

  @override
  String get downloadUnwatchedEpisodes => 'Kõik vaatamata episoodid';

  @override
  String get downloadAllMovies => 'Kõik filmid';

  @override
  String get downloadUnwatchedMovies => 'Kõik vaatamata filmid';

  @override
  String get downloadAllItems => 'Kõik üksused';

  @override
  String get downloadUnwatchedItems => 'Kõik vaatamata üksused';

  @override
  String get downloadScopeLoading => 'Laen sisu...';

  @override
  String get downloadScopeLoadFailed =>
      'Allalaaditavaid üksusi ei õnnestunud laadida';

  @override
  String downloadEstimateTotal(String size) {
    return 'kokku ~$size';
  }

  @override
  String downloadBytesOfTotal(String received, String total) {
    return '$received $total-st';
  }

  @override
  String downloadSpeed(String speed) {
    return '$speed/s';
  }

  @override
  String downloadSizeTotal(String size) {
    return 'kokku $size';
  }

  @override
  String downloadEstimateUnknownCount(int count) {
    return '$count tundmatut';
  }

  @override
  String downloadingItem(String name, String quality) {
    return '$name ($quality) allalaadimine...';
  }

  @override
  String get deleteDownloadedFiles => 'Kustutage allalaaditud failid';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return 'Kas kustutada $typeLabel kohalikud failid?\n\nSee vabastab salvestusruumi. Saate hiljem uuesti alla laadida.';
  }

  @override
  String get downloadedFilesDeleted => 'Allalaaditud failid on kustutatud';

  @override
  String get failedToDeleteFiles => 'Failide kustutamine ebaõnnestus';

  @override
  String get deleteFiles => 'Kustuta failid';

  @override
  String get director => 'DIREKTOR';

  @override
  String get starring => 'PEAOSADES';

  @override
  String get directors => 'REŽISSÖÖRID';

  @override
  String get writer => 'STSENARIST';

  @override
  String get writers => 'STSENARISTID';

  @override
  String get episodeDirector => 'Episoodi režissöör';

  @override
  String episodeDirectorWithRole(String role) {
    return '$role (episoodi režissöör)';
  }

  @override
  String get episodeWriter => 'Episoodi stsenarist';

  @override
  String episodeWriterWithRole(String role) {
    return '$role (episoodi stsenarist)';
  }

  @override
  String get guestStar => 'Külalisnäitleja';

  @override
  String guestStarWithRole(String role) {
    return '$role (külalisnäitleja)';
  }

  @override
  String get studio => 'STUUDIO';

  @override
  String studioMoreCount(int count) {
    return '+$count rohkem';
  }

  @override
  String totalEpisodes(int count) {
    return '$count Episoodid';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return 'Jagu $number';
  }

  @override
  String chapterNumber(int number) {
    return 'Peatükk $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lugu',
      one: '1 lugu',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count peatükki',
      one: '1 peatükk',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'Sündis $date';
  }

  @override
  String died(String date) {
    return 'Suri $date';
  }

  @override
  String age(int age) {
    return 'Vanus $age';
  }

  @override
  String get showLess => 'Näita vähem';

  @override
  String get readMore => 'Loe edasi';

  @override
  String get shuffle => 'Juhuesitus';

  @override
  String get shuffleAll => 'Esita kõik juhuslikult';

  @override
  String get shuffleAllMusic => 'Esita kogu muusika juhuslikus järjekorras';

  @override
  String get carSignInPrompt => 'Logi telefonis Moonfini sisse';

  @override
  String get carServerUnreachable => 'Serveriga ei saa ühendust';

  @override
  String get carListenNow => 'Kuula kohe';

  @override
  String get carRecentlyPlayed => 'Hiljuti kuulatud';

  @override
  String get carInstantMix => 'Kiirmiks';

  @override
  String downloadsCount(int count) {
    return '$count allalaadimised';
  }

  @override
  String get perfectMatch => 'Ideaalne sobivus';

  @override
  String get aiTranslated => 'Tehisaru tõlgitud';

  @override
  String get machineTranslated => 'Masintõlgitud';

  @override
  String get hearingImpaired => 'Kuulmisvaeguste jaoks';

  @override
  String framerateFps(String rate) {
    return '$rate kaadrit/sek';
  }

  @override
  String get mono => 'Mono';

  @override
  String get stereo => 'Stereo';

  @override
  String remoteSubtitlePermissionError(String action) {
    return 'Kaug-alapealkiri $action nõuab selle kasutaja jaoks Jellyfin subtiitrite haldusõigust.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'Seda üksust ei leitud serverist kaugalapealkirja $action jaoks.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'Kaug-alapealkiri $action ebaõnnestus: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'Kaug-alapealkiri $action ebaõnnestus (HTTP $status).';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return '$action kaugsubtiitrite loomine ebaõnnestus.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return 'kõik allalaaditud jaod \"$name\"';
  }

  @override
  String get deleteSeasonFiles => 'kõik selle hooaja allalaaditud episoodid';

  @override
  String get stillWatching => 'Vaatad ikka veel?';

  @override
  String get unableToLoadTrailerStream => 'Treilerite voogu ei saa laadida.';

  @override
  String get trailerTimedOut => 'Haagis aegus laadimise ajal.';

  @override
  String get playbackFailedForTrailer =>
      'Selle treileri taasesitus ebaõnnestus.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'Ülekandmine pole võrguühenduseta taasesituse ajal saadaval.';

  @override
  String castActionFailed(String label, String error) {
    return '$label toiming ebaõnnestus: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'Ülekande helitugevuse määramine ebaõnnestus: $error';
  }

  @override
  String castControlsTitle(String label) {
    return '$label Juhtelemendid';
  }

  @override
  String get deviceVolume => 'Seadme helitugevus';

  @override
  String get unavailable => 'Pole saadaval';

  @override
  String get pause => 'Paus';

  @override
  String get syncPosition => 'Sünkroonimispositsioon';

  @override
  String stopCast(String label) {
    return 'Peata $label';
  }

  @override
  String get playerQueue => 'Esitusjärjekord';

  @override
  String get playerPreviousQueueItem => 'Eelmine üksus järjekorras';

  @override
  String get playerNextQueueItem => 'Järgmine üksus järjekorras';

  @override
  String get queueIsEmpty => 'Järjekord on tühi';

  @override
  String trackNumber(int number) {
    return 'Jälgi $number';
  }

  @override
  String get remotePlayback => 'Kaugesitus';

  @override
  String get castingToGoogleCast => 'Ülekandmine Google Casti';

  @override
  String get castingViaAirPlay => 'Ülekandmine AirPlay kaudu';

  @override
  String get castingViaDlna => 'Ülekandmine DLNA kaudu';

  @override
  String secondsCount(int seconds) {
    return '$seconds sekundit';
  }

  @override
  String get longPressToUnlock => 'Avamiseks vajutage pikalt';

  @override
  String get off => 'Väljas';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'Automaatne';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps Mbps';
  }

  @override
  String bitrateValueKbps(int kbps) {
    return '$kbps kbit/s';
  }

  @override
  String get audioDelay => 'Heli viivitus';

  @override
  String delayMinusMs(int value) {
    return '-$value ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+$value ms';
  }

  @override
  String get subtitleDelay => 'Subtiitrite viivitus';

  @override
  String get reset => 'Lähtesta';

  @override
  String get unknown => 'Tundmatu';

  @override
  String get unknownSize => 'Tundmatu suurus';

  @override
  String get unknownCodec => 'Tundmatu koodek';

  @override
  String get playbackInformation => 'Taasesituse teave';

  @override
  String get showMpvStats => 'Näita mpv Statistikat (Shift+I)';

  @override
  String get hideMpvStats => 'Peida mpv Statistika (Shift+I)';

  @override
  String get showPlaybackStats => 'Kuva taasesituse statistika';

  @override
  String get hidePlaybackStats => 'Peida taasesituse statistika';

  @override
  String get playbackStatsNetworkActivity => 'Võrguliiklus';

  @override
  String get playbackStatsBufferHealth => 'Puhvri seis';

  @override
  String get playbackStatsBufferMemory => 'Puhvermälu';

  @override
  String get playbackStatsRebuffers => 'Taaspuhverdamised';

  @override
  String get keyboardShortcutsTitle => 'Kiirklahvid';

  @override
  String get keyboardShortcutsSubtitle =>
      'Rakenduse, videopleieri ja lugeja klahvid';

  @override
  String get keyboardShortcutsPlayerHint =>
      'Vajuta video esitamise ajal klahvi ? või F1, et näha seda loendit pleierist lahkumata.';

  @override
  String get keyboardShortcutsSectionApp => 'Kõikjal';

  @override
  String get keyboardShortcutsSectionAppScope => 'Igal ekraanil';

  @override
  String get keyboardShortcutsSectionPlayer => 'Videopleier';

  @override
  String get keyboardShortcutsSectionPlayerScope =>
      'Kui video on avatud, esitamisel või peatatud';

  @override
  String get keyboardShortcutsSectionReader => 'Raamatu- ja koomiksilugeja';

  @override
  String get keyboardShortcutsSectionReaderScope =>
      'Raamatu või koomiksi lugemise ajal';

  @override
  String get keyNameArrowKeys => 'Nooleklahvid';

  @override
  String get keyNameSpace => 'Tühik';

  @override
  String get keyNameEnter => 'Enter';

  @override
  String get keyNameEsc => 'Esc';

  @override
  String get keyNameBackspace => 'Tagasilükkeklahv';

  @override
  String get keyNameDelete => 'Kustuta';

  @override
  String get keyNamePageUp => 'Page Up';

  @override
  String get keyNamePageDown => 'Page Down';

  @override
  String get keyNameHome => 'Avaleht';

  @override
  String get keyNameEnd => 'Lõpp';

  @override
  String get keyNameShift => 'Shift';

  @override
  String get keyNameCtrl => 'Ctrl';

  @override
  String get keyNameAlt => 'Alt';

  @override
  String get keyNameScrollWheel => 'Kerimisratas';

  @override
  String get shortcutMoveFocus => 'Liigu üksuste vahel';

  @override
  String get shortcutActivate => 'Ava valitud üksus';

  @override
  String get shortcutGoBack => 'Mine tagasi';

  @override
  String get shortcutToggleFullscreen => 'Täisekraan sisse või välja';

  @override
  String get shortcutQuit => 'Sulge Moonfin';

  @override
  String get shortcutPlayPause => 'Esita või peata';

  @override
  String get shortcutShowControlsOrPlayPause =>
      'Kuva juhtnupud või esita/peata, kui need on nähtaval';

  @override
  String get shortcutSeekBack =>
      'Keri tagasi (suuremate hüpete jaoks hoia all)';

  @override
  String get shortcutSeekForward =>
      'Keri edasi (suuremate hüpete jaoks hoia all)';

  @override
  String get shortcutVolumeUp => 'Heli valjemaks';

  @override
  String get shortcutVolumeDown => 'Heli vaiksemaks';

  @override
  String get shortcutMute => 'Vaigista või lülita heli sisse';

  @override
  String get shortcutToggleSubtitles => 'Subtiitrid sisse või välja';

  @override
  String get shortcutSlower => 'Aeglusta';

  @override
  String get shortcutFaster => 'Kiirenda';

  @override
  String get shortcutPlaybackInfo => 'Kuva taasesituse teave';

  @override
  String get shortcutMpvStats => 'mpv statistika sisse või välja';

  @override
  String get shortcutRecropBlackBars => 'Kärbi mustad ääred uuesti';

  @override
  String get shortcutLeaveFullscreenOrStop =>
      'Välju täisekraanist või lõpeta esitus, kui pole täisekraanil';

  @override
  String get shortcutHideControls => 'Peida juhtnupud';

  @override
  String get shortcutStopPlayback => 'Lõpeta taasesitus';

  @override
  String get shortcutNextItem => 'Järgmine üksus';

  @override
  String get shortcutPreviousItem => 'Eelmine üksus';

  @override
  String get shortcutSkipSegment =>
      'Jäta sissejuhatus või lõputiitrid vahele, kui valikut pakutakse';

  @override
  String get shortcutShowShortcuts => 'Kuva see loend';

  @override
  String get shortcutNextPage => 'Järgmine lehekülg';

  @override
  String get shortcutPreviousPage => 'Eelmine lehekülg';

  @override
  String get shortcutScrollPage => 'Keri lehekülge (e-raamatud)';

  @override
  String get shortcutFirstPage => 'Esimene lehekülg või peatüki algus';

  @override
  String get shortcutLastPage => 'Viimane lehekülg või peatüki lõpp';

  @override
  String get shortcutZoom => 'Suumi sisse või välja (koomiksid)';

  @override
  String get shortcutResetZoom => 'Lähtesta suum (koomiksid)';

  @override
  String get playback => 'Taasesitus';

  @override
  String get playMethod => 'Mängumeetod';

  @override
  String get directPlay => 'Otsene mängimine';

  @override
  String get directStream => 'Otsene voog';

  @override
  String get transcoding => 'Ümberkodeerimine';

  @override
  String get transcodeReasons => 'Transkodeerimise põhjused';

  @override
  String get player => 'Pleier';

  @override
  String get container => 'Konteiner';

  @override
  String get bitrate => 'Bitikiirus';

  @override
  String get video => 'Video';

  @override
  String get resolution => 'Resolutsioon';

  @override
  String get hdr => 'HDR';

  @override
  String get videoRenderer => 'Videorenderdaja';

  @override
  String get videoRendererDescription =>
      'Eraldi aken tagab kõige sujuvama liikumise ja saadab HDR-i ekraanile muutmata kujul. Proovi teist valikut, kui video ei tööta korralikult.';

  @override
  String get videoRendererNativeWindow => 'Eraldi aken (soovitatav)';

  @override
  String get videoRendererNativeHdrOnly => 'Eraldi aken ainult HDR-i jaoks';

  @override
  String get videoRendererInApp => 'Rakendusesisene (vana)';

  @override
  String get track => 'Rada';

  @override
  String get channels => 'Kanalid';

  @override
  String get format => 'Vorming';

  @override
  String get external => 'Väline';

  @override
  String get embedded => 'Manustatud';

  @override
  String castSessionError(String protocol) {
    return '$protocol seansi viga';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'Raamatu üksikasjade laadimine ebaõnnestus: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'Rakendusesisene EPUB-i renderdamine pole sellel platvormil veel saadaval.';

  @override
  String get bookReadingUnavailableTitle =>
      'Raamatuid ei saa Apple TV-s lugeda';

  @override
  String get bookReadingUnavailableMessage =>
      'Lugemiseks ava see telefonis, tahvelarvutis või arvutis rakenduses Moonfin. Audioraamatuid saab siin endiselt kuulata.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'Seda vormingut (.$extension) ei saa veel rakendusesiseselt renderdada.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'Manustatud dokumendi renderdamine pole sellel platvormil saadaval.';

  @override
  String get couldNotOpenExternalViewer => 'Välist vaatajat ei saanud avada.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'Rakendusesisese lugeja avamine nurjus: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'Järjehoidja on juba salvestatud aadressil $label.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'Järjehoidja lisatud: $label';
  }

  @override
  String get noBookmarksYet =>
      'Järjehoidjaid pole veel.\nOma asukoha salvestamiseks puudutage lugemise ajal järjehoidja ikooni.';

  @override
  String get noTableOfContentsAvailable => 'Sisukorda pole saadaval';

  @override
  String pageLabel(int number) {
    return 'Leht $number';
  }

  @override
  String get position => 'positsioon';

  @override
  String get bookReader => 'Raamatulugeja';

  @override
  String formatExtension(String extension) {
    return 'Vorming: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent% loetud';
  }

  @override
  String get updating => 'Värskendamine...';

  @override
  String get markUnread => 'Märgi mitteloetuks';

  @override
  String get markAsRead => 'Märgi loetuks';

  @override
  String get reloadReader => 'Laadige lugeja uuesti';

  @override
  String get noPagesFound => 'Ühtegi lehte ei leitud.';

  @override
  String get failedToDecodePageImage => 'Lehepildi dekodeerimine ebaõnnestus.';

  @override
  String resetZoom(String zoom) {
    return 'Lähtesta suum (${zoom}x)';
  }

  @override
  String get singlePage => 'Üks leht';

  @override
  String get twoPageSpread => 'Kaheleheküljeline levi';

  @override
  String get addBookmark => 'Lisa järjehoidja';

  @override
  String get bookmarksEllipsis => 'Järjehoidjad...';

  @override
  String get markedAsRead => 'Märgitud loetuks';

  @override
  String get markedAsUnread => 'Märgitud lugemata';

  @override
  String failedToUpdateReadState(String error) {
    return 'Lugemisoleku värskendamine ebaõnnestus: $error';
  }

  @override
  String get themeSystem => 'Teema: Süsteem';

  @override
  String get themeLight => 'Teema: Valgus';

  @override
  String get themeDark => 'Teema: tume';

  @override
  String get themeSepia => 'Teema: Seepia';

  @override
  String get invertColorsFixedLayout =>
      'Inverteeri värvid (fikseeritud paigutus)';

  @override
  String get invertColorsPdf => 'Inverteeri värvid (PDF)';

  @override
  String get preparingInAppReader =>
      'Rakendusesisese lugeja ettevalmistamine...';

  @override
  String get pdfDataNotAvailable => 'PDF-andmed pole saadaval.';

  @override
  String get readerFallbackModeActive => 'Lugeja varurežiim aktiivne';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'See platvorm ei saa majutada $extension failide manustatud dokumendimootorit.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'Kasutage Reload Readerit pärast toetatud platvormi sihtmärgile (Android, iOS, macOS) lülitumist.';

  @override
  String get openExternally => 'Avage väliselt';

  @override
  String get noEpubChaptersFound => 'EPUB-i peatükke ei leitud.';

  @override
  String get readerNotReady => 'Lugeja pole valmis.';

  @override
  String get seriesRecordings => 'Sarja salvestused';

  @override
  String get now => 'Nüüd';

  @override
  String get sports => 'Sport';

  @override
  String get news => 'Uudised';

  @override
  String get kids => 'Lapsed';

  @override
  String get premiere => 'Esietendus';

  @override
  String get guideRepeatBadge => 'Korda';

  @override
  String get guideTimeline => 'Juhend ajaskaala';

  @override
  String failedToLoadGuide(String error) {
    return 'Juhendi laadimine ebaõnnestus: $error';
  }

  @override
  String get noChannelsFound => 'Ühtegi kanalit ei leitud';

  @override
  String get noProgramData => 'Saateinfo puudub';

  @override
  String get liveBadge => 'OTSE';

  @override
  String get liveTvJumpToLive => 'Mine otseülekandele';

  @override
  String guideNextProgram(String time, String title) {
    return 'Järgmisena: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return '$minutes min jäänud';
  }

  @override
  String guideHoursLeft(int hours) {
    return '$hours t jäänud';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return '$hours t $minutes min jäänud';
  }

  @override
  String get movie => 'Film';

  @override
  String get removedFromFavoriteChannels => 'Lemmikkanalitest eemaldatud';

  @override
  String get addedToFavoriteChannels => 'Lisatud lemmikkanalitesse';

  @override
  String get failedToUpdateFavoriteChannel =>
      'Lemmikkanali värskendamine ebaõnnestus';

  @override
  String get unfavoriteChannel => 'Lemmik kanal';

  @override
  String get favoriteChannel => 'Lemmikkanal';

  @override
  String get record => 'Salvesta';

  @override
  String nextSeriesRecording(String dateTime) {
    return 'Järgmine sarja salvestamine: $dateTime';
  }

  @override
  String get noUpcomingSeriesRecording =>
      'Sarja salvestamine on ajastatud, kuid telekavas pole tulevasi episoode';

  @override
  String get seriesRecordingSkipsShowing =>
      'Sarja salvestamine jätab selle näitamise vahele';

  @override
  String get seriesRecordingEpisodesQuestion =>
      'Millised episoodid salvestada?';

  @override
  String get seriesRecordingAllEpisodes => 'Kõik episoodid';

  @override
  String get seriesRecordingAllEpisodesDescription =>
      'Kõik näitamised, sh kordused';

  @override
  String get seriesRecordingNotRecordedEpisodes =>
      'Veel salvestamata episoodid';

  @override
  String get seriesRecordingNotRecordedEpisodesDescription =>
      'Jätab teegis juba olemasolevad episoodid vahele ja salvestab iga episoodi ühe korra';

  @override
  String get seriesRecordingNewEpisodesOnly => 'Ainult uued episoodid';

  @override
  String get seriesRecordingNewEpisodesOnlyDescription =>
      'Ainult esmaesitused, ilma kordusteta';

  @override
  String get seriesRecordingSettings => 'Sarja seaded';

  @override
  String get seriesRecordingUpdated => 'Sarja salvestamine uuendatud';

  @override
  String get failedToUpdateSeriesRecording =>
      'Sarja salvestamist ei õnnestunud uuendada';

  @override
  String get recordCurrentEpisode => 'Salvesta see episood';

  @override
  String get recordCurrentProgram => 'Salvesta see saade';

  @override
  String get cancelCurrentRecording => 'Tühista see salvestamine';

  @override
  String get cancelRecordingAction => 'Tühista salvestamine';

  @override
  String get programSetToRecord => 'Programm on seadistatud salvestama';

  @override
  String get recordingCancelled => 'Salvestamine tühistati';

  @override
  String get unableToCreateRecording => 'Salvestist ei saa luua';

  @override
  String get recordSeries => 'Salvesta sari';

  @override
  String get seriesSetToRecord => 'Sarja salvestamine ajastatud';

  @override
  String get seriesRecordingCancelled => 'Sarja salvestamine tühistatud';

  @override
  String get unableToCreateSeriesRecording =>
      'Sarja salvestamist ei õnnestunud luua';

  @override
  String get watch => 'Vaata';

  @override
  String get watchChannelLive => 'Vaata kanalit otse';

  @override
  String get liveTvWatchFromStart => 'Vaata algusest';

  @override
  String get liveTvRecordingFromStartPrompt =>
      'Seda saadet salvestatakse, nii et saad seda algusest peale vaadata.';

  @override
  String get close => 'Sule';

  @override
  String failedToPlayChannel(String name) {
    return '$name esitamine nurjus';
  }

  @override
  String get playbackStreamLost =>
      'Taasesitus peatus ja seda ei õnnestunud taastada.';

  @override
  String get playbackVideoUnsupported =>
      'See seade ei suuda selle video vormingut esitada. Proovi välist pleierit.';

  @override
  String liveReconnecting(int attempt, int total) {
    return 'Taasühendumine… ($attempt/$total)';
  }

  @override
  String playerMatchingDisplayRate(String fps) {
    return 'Ekraani sobitamine kiirusele $fps fps…';
  }

  @override
  String get playerLoadingStream => 'Voo laadimine...';

  @override
  String get playerStoppingPrevious => 'Eelmise taasesituse lõpetamine...';

  @override
  String get playerRestoringPosition => 'Esituskoha taastamine...';

  @override
  String get failedToLoadRecordings => 'Salvestiste laadimine ebaõnnestus';

  @override
  String get scheduledInNext24Hours => 'Plaanitud järgmise 24 tunni jooksul';

  @override
  String get recentRecordings => 'Viimased salvestused';

  @override
  String get tvSeries => 'Telesari';

  @override
  String get failedToLoadSchedule => 'Ajakava laadimine ebaõnnestus';

  @override
  String get noScheduledRecordings => 'Ajastatud salvestusi pole';

  @override
  String get cancelRecording => 'Kas katkestada salvestamine?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return 'Kas tühistada \"$name\" ajastatud salvestamine?';
  }

  @override
  String get no => 'Ei';

  @override
  String get yesCancel => 'Jah, tühista';

  @override
  String get failedToCancelRecording => 'Salvestamise tühistamine ebaõnnestus';

  @override
  String get failedToLoadSeriesRecordings =>
      'Sarja salvestiste laadimine ebaõnnestus';

  @override
  String get noSeriesRecordings => 'Sarja salvestusi pole';

  @override
  String get cancelSeriesRecording => 'Tühista seeria salvestamine';

  @override
  String get cancelSeriesRecordingQuestion =>
      'Kas katkestada seeria salvestamine?';

  @override
  String stopRecordingName(String name) {
    return 'Kas peatada \"$name\" salvestamine?';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'Sarja salvestamise tühistamine ebaõnnestus';

  @override
  String get searchThisLibrary => 'Otsi sellest raamatukogust...';

  @override
  String get searchEllipsis => 'Otsi...';

  @override
  String noResultsForQuery(String query) {
    return 'Päringule \"$query\" ei leitud tulemusi';
  }

  @override
  String searchFailedError(String error) {
    return 'Otsing ebaõnnestus: $error';
  }

  @override
  String searchStillSearching(String sources) {
    return 'Otsimine jätkub: $sources';
  }

  @override
  String get seerr => 'Seerr';

  @override
  String get seerrAccountType => 'Seerri konto tüüp';

  @override
  String get jellyfinAccount => 'Jellyfin';

  @override
  String get localAccount => 'Kohalik';

  @override
  String get savedMedia => 'Salvestatud meedia';

  @override
  String get tvShows => 'Telesaated';

  @override
  String get music => 'Muusika';

  @override
  String get musicAlbums => 'Muusikaalbumid';

  @override
  String get noMediaInFilter => 'Selles filtris pole meediat';

  @override
  String get noDownloadedMediaYet => 'Allalaaditud meediat pole veel';

  @override
  String get browseLibrary => 'Sirvige raamatukogu';

  @override
  String get deleteDownload => 'Kustuta allalaadimine';

  @override
  String removeItemAndFiles(String name) {
    return 'Kas eemaldada \"$name\" ja selle failid?';
  }

  @override
  String tracksCount(int count) {
    return '$count lugusid';
  }

  @override
  String get album => 'Album';

  @override
  String get playAlbum => 'Esita albumit';

  @override
  String failedToLoadAlbum(String error) {
    return 'Albumi laadimine ebaõnnestus: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return '$name allalaaditud lugusid ei leitud.';
  }

  @override
  String get season => 'Hooaeg';

  @override
  String get errorLoadingEpisodes => 'Viga episoodide laadimisel';

  @override
  String get noDownloadedEpisodes => 'Allalaaditud episoode pole';

  @override
  String get deleteEpisode => 'Kustuta episood';

  @override
  String removeName(String name) {
    return 'Kas eemaldada \"$name\"?';
  }

  @override
  String durationMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String seasonEpisodeLabel(int season, int episode) {
    return 'H$season E$episode';
  }

  @override
  String seasonEpisodeRangeLabel(int season, int first, int last) {
    return 'H$season:E$first-$last';
  }

  @override
  String episodeNumber(int number) {
    return 'Jagu $number';
  }

  @override
  String episodeRangeLabel(int first, int last) {
    return 'Episood $first-$last';
  }

  @override
  String get seriesNotFound => 'Sarja ei leitud';

  @override
  String get errorLoadingSeries => 'Seeria laadimisel tekkis viga';

  @override
  String get downloadedEpisodes => 'Allalaaditud episoodid';

  @override
  String seasonNumber(int number) {
    return 'Hooaeg $number';
  }

  @override
  String seasonChip(int number) {
    return 'H$number';
  }

  @override
  String get specials => 'Eripakkumised';

  @override
  String get deleteSeason => 'Kustuta hooaeg';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return 'Kas kustutada kõik allalaaditud jaod kaustas $season?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count episoodi',
      one: '1 episood',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'Salvestusruumi haldamine';

  @override
  String get storageBreakdown => 'Salvestusala jaotus';

  @override
  String get downloadedItems => 'Allalaaditud üksused';

  @override
  String get activeDownloads => 'Aktiivsed allalaadimised';

  @override
  String savedMediaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count üksust',
      one: '1 üksus',
    );
    return '$_temp0';
  }

  @override
  String savedMediaOfLimit(String used, String limit) {
    return '$used / $limit';
  }

  @override
  String get savedMediaSelectItems => 'Vali üksused';

  @override
  String get savedMediaNoDownloads => 'Midagi pole veel salvestatud';

  @override
  String get savedMediaNoDownloadsDetail =>
      'Alustatud allalaadimised ilmuvad siia ja neid saab esitada ilma ühenduseta.';

  @override
  String get savedMediaNoActiveDownloads => 'Praegu ei laadita midagi alla';

  @override
  String get savedMediaNoResults => 'Ükski allalaadimine ei vasta otsingule';

  @override
  String get savedMediaPlayFromStart => 'Esita algusest';

  @override
  String get savedMediaGoToDetails => 'Ava üksikasjad';

  @override
  String get savedMediaDeleteDownload => 'Kustuta allalaadimine';

  @override
  String savedMediaDeleteSeason(String season) {
    return 'Kustuta $season';
  }

  @override
  String savedMediaDeleteEpisodes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kustuta $count episoodi',
      one: 'Kustuta 1 episood',
    );
    return '$_temp0';
  }

  @override
  String get savedMediaOpenShow => 'Ava sari';

  @override
  String get savedMediaPlayNextUnwatched => 'Esita järgmine vaatamata episood';

  @override
  String get savedMediaRead => 'Lugege';

  @override
  String get savedMediaCancelDownload => 'Tühista allalaadimine';

  @override
  String get sortBySize => 'Suurus';

  @override
  String get sortByName => 'Nimi';

  @override
  String get sortByDateAdded => 'Lisamiskuupäev';

  @override
  String get storageLimit => 'Salvestuspiirang';

  @override
  String get noLimit => 'Piiramata';

  @override
  String get deleteAllDownloads => 'Kustuta kõik allalaadimised';

  @override
  String get deleteAllDownloadsWarning =>
      'See eemaldab kõik allalaaditud meediumifailid ja seda ei saa tagasi võtta.';

  @override
  String get deleteAll => 'Kustuta kõik';

  @override
  String get deleteSelected => 'Kustuta valitud';

  @override
  String deleteSelectedCount(int count) {
    return 'Kas kustutada $count allalaaditud üksused?';
  }

  @override
  String get musicAndAudiobooks => 'Muusika ja heliraamatud';

  @override
  String get images => 'Pildid';

  @override
  String get database => 'Andmebaas';

  @override
  String ofStorageLimit(String limit) {
    return '$limit piirangust';
  }

  @override
  String get settings => 'Seaded';

  @override
  String get settingsSearchHint => 'Otsi seadeid';

  @override
  String get authentication => 'Autentimine';

  @override
  String get autoLoginServerManagement =>
      'Automaatne sisselogimine, serverihaldus';

  @override
  String get pinCode => 'PIN-kood';

  @override
  String get setUpPinCodeProtection => 'Seadistage PIN-koodi kaitse';

  @override
  String get parentalControls => 'Vanemlik kontroll';

  @override
  String get contentRatingRestrictions => 'Sisu reitingupiirangud';

  @override
  String get bitRateResolutionBehavior => 'Bitikiirus, eraldusvõime, käitumine';

  @override
  String get languageSizeAppearance => 'Keel, suurus, välimus';

  @override
  String get qualityStorage => 'Kvaliteet, ladustamine';

  @override
  String get mediaRequestIntegration => 'Meediumitaotluste integreerimine';

  @override
  String get switchServer => 'Vaheta serverit';

  @override
  String get signOut => 'Logi välja';

  @override
  String get versionLicenses => 'Versioon, litsentsid';

  @override
  String get account => 'konto';

  @override
  String get signInAndSecurity => 'Sisselogimine ja turvalisus';

  @override
  String get administration => 'Administreerimine';

  @override
  String get serverSettingsUsersLibraries =>
      'Serveri seaded, kasutajad, teegid';

  @override
  String get customization => 'Kohandamine';

  @override
  String get themeAndLayout => 'Teema ja paigutus';

  @override
  String get videoAndSubtitles => 'Video ja subtiitrid';

  @override
  String get pluginAndRequests => 'Plugin ja taotlused';

  @override
  String get customizeAccountPlaybackInterface =>
      'Kohandage konto, taasesituse ja liidese käitumist';

  @override
  String optionsCount(int count) {
    return '$count valikut';
  }

  @override
  String get themeAndAppearance => 'Teema ja välimus';

  @override
  String get focusBorderColor => 'Fookuse äärise värv';

  @override
  String get focusColorThemeDefault => 'Teema vaikeväärtus';

  @override
  String get watchedIndicators => 'Vaadatud indikaatorid';

  @override
  String get showPosterLabels => 'Plakatisildid';

  @override
  String get showPosterLabelsSubtitle =>
      'Kuva plakatitel silte, näiteks 4K või HDR.';

  @override
  String get always => 'Alati';

  @override
  String get mixedRowsOnly => 'Ainult segaridades';

  @override
  String get hideUnwatched => 'Peida jälgimata';

  @override
  String get episodesOnly => 'Ainult episoodid';

  @override
  String get never => 'Mitte kunagi';

  @override
  String get focusExpansionAnimation => 'Fookuse laiendamise animatsioon';

  @override
  String get desktopUiScale => 'Töölaua kasutajaliidese skaala';

  @override
  String get scaleFocusedCards =>
      'Skaalake fokuseeritud või hõljutatud kaarte ja paanid';

  @override
  String get seriesThumbnails => 'Sarja pisipildid';

  @override
  String get seriesThumbnailsDescription =>
      'Ainult jaod: kasutage seeriakujundust, mis sobib iga rea ​​kujutise tüübiga';

  @override
  String get homeRowInfoOverlay => 'Avalehe rea teabe ülekate';

  @override
  String get showTitleMetadataOnHomeRows =>
      'Kuva koduridade sirvimisel pealkiri ja metaandmed';

  @override
  String get clockDisplay => 'Kella ekraan';

  @override
  String get inMenus => 'Menüüdes';

  @override
  String get inVideo => 'Videos';

  @override
  String get seasonalEffects => 'Hooajalised efektid';

  @override
  String get seasonalEffectsDescription =>
      'Visuaalsed efektid ja hooajalised kaunistused';

  @override
  String get loadingAnimation => 'Laadimisanimatsioon';

  @override
  String get loadingAnimationDescription =>
      'Kohanda kogu Moonfinis kasutatavaid laadimisanimatsioone';

  @override
  String get loadingAnimationConfiguration => 'Laadimisanimatsiooni seadistus';

  @override
  String get loadingAnimationImage => 'Pilt';

  @override
  String get loadingAnimationImageMoonfinLogo => 'Moonfini logo';

  @override
  String get loadingAnimationImageSpinner => 'Laadimisratas';

  @override
  String get loadingAnimationImageRunner => 'Jooksja';

  @override
  String get loadingAnimationImageMoonPhases => 'Kuu faasid';

  @override
  String get loadingAnimationImageMoonfinPhases => 'Moonfini faasid';

  @override
  String get loadingAnimationImageNeonfinPhases => 'Neonfini faasid';

  @override
  String get loadingAnimationSize => 'Animatsiooni suurus';

  @override
  String get loadingAnimationSizeThumbnail => 'Pisipilt';

  @override
  String get loadingAnimationSizeSmall => 'Väike';

  @override
  String get loadingAnimationSizeMedium => 'Keskmine';

  @override
  String get loadingAnimationSizeLarge => 'Suur';

  @override
  String get loadingAnimationPosition => 'Animatsiooni asukoht';

  @override
  String get loadingAnimationPositionTopLeft => 'Üleval vasakul';

  @override
  String get loadingAnimationPositionTopCenter => 'Üleval keskel';

  @override
  String get loadingAnimationPositionTopRight => 'Üleval paremal';

  @override
  String get loadingAnimationPositionMiddleLeft => 'Keskel vasakul';

  @override
  String get loadingAnimationPositionMiddle => 'Keskel';

  @override
  String get loadingAnimationPositionMiddleRight => 'Keskel paremal';

  @override
  String get loadingAnimationPositionBottomLeft => 'All vasakul';

  @override
  String get loadingAnimationPositionBottomCenter => 'All keskel';

  @override
  String get loadingAnimationPositionBottomRight => 'All paremal';

  @override
  String get loadingAnimationPositionBouncing => 'Põrkuv';

  @override
  String get loadingAnimationSpeed => 'Animatsiooni kiirus';

  @override
  String get loadingAnimationSpeedSlow => 'Aeglane';

  @override
  String get loadingAnimationSpeedModerate => 'Mõõdukas';

  @override
  String get loadingAnimationSpeedFast => 'Kiire';

  @override
  String get loadingAnimationSpeedUltra => 'Ülikiire';

  @override
  String get showLoadingAnimationText => 'Näita teksti';

  @override
  String get loadingAnimationPreview => 'Eelvaade';

  @override
  String get snow => 'Lumi';

  @override
  String get fireworks => 'Ilutulestik';

  @override
  String get confetti => 'Konfettid';

  @override
  String get fallingLeaves => 'Langevad lehed';

  @override
  String get seasonalChristmas => 'Jõulud';

  @override
  String get seasonalPetals => 'Kevadised õielehed';

  @override
  String get seasonalFireflies => 'Jaanimardikad';

  @override
  String get seasonalHalloween => 'Halloween';

  @override
  String get seasonalDensity => 'Tihedus';

  @override
  String get seasonalDensityLight => 'Hõre';

  @override
  String get seasonalDensityNormal => 'Tavaline';

  @override
  String get seasonalDensityHeavy => 'Tihe';

  @override
  String get seasonalFollower => 'Fookuse järgija';

  @override
  String get seasonalFollowerDescription =>
      'Pühadekaunistus, näiteks Halloweeni planšett, järgib avalehel sinu valikut';

  @override
  String get seasonalFollowerPointerDescription =>
      'Pühadeelement, näiteks halloweeni planšett, asendab avalehel hiirekursorit';

  @override
  String get seasonalRow => 'Hooajaline rida';

  @override
  String get seasonalRowDescription =>
      'Kuva rida sinu teegi pühadefilmidest koos Seerri soovitustega, kui need on saadaval.';

  @override
  String get seasonalRowSubtitle => 'Hooajaline';

  @override
  String get seasonalRowCountry => 'Riik';

  @override
  String get seasonalRowCountryAuto => 'Automaatne';

  @override
  String get countryUnitedStates => 'Ameerika Ühendriigid';

  @override
  String get countryCanada => 'Kanada';

  @override
  String get seasonalRowCountryOther => 'muud';

  @override
  String get seasonalRowHolidays => 'Pühad';

  @override
  String get seasonalRowHolidaysHint =>
      'Rea peitmiseks eemalda püha eest linnuke.';

  @override
  String get seasonalRowAllYear => 'Kuva aasta ringi';

  @override
  String get seasonalRowAllYearDescription =>
      'Kuva pühade rida ka väljaspool pühadeaega – iga päev mõni teine märgitud püha.';

  @override
  String get holidayNewYear => 'Uusaasta';

  @override
  String get holidayValentines => 'Valentinipäev';

  @override
  String get holidayEaster => 'Lihavõtted';

  @override
  String get holidayPride => 'Pride';

  @override
  String get holidayHalloween => 'Halloween';

  @override
  String get holidayThanksgiving => 'Tänupüha';

  @override
  String get holidayChristmas => 'Jõulufilmid';

  @override
  String get holidayLunarNewYear => 'Kuu-uusaasta';

  @override
  String get holidayDiwali => 'Diwali';

  @override
  String get themeMusic => 'Teema Muusika';

  @override
  String get playThemeMusicOnDetailPages =>
      'Esitage teemamuusikat üksikasjade lehtedel';

  @override
  String get themeMusicVolume => 'Teema muusika helitugevus';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'Teemamuusika koduridadel';

  @override
  String get playWhenBrowsingHomeScreen => 'Esita avakuva sirvimisel';

  @override
  String get loopThemeMusic => 'Korda tunnusmuusikat';

  @override
  String get loopThemeMusicSubtitle => 'Korda lugu ühekordse esitamise asemel';

  @override
  String get detailsBackgroundBlur => 'Üksikasjad Tausta hägu';

  @override
  String get detailsBackgroundOpacity => 'Tausta läbipaistmatus';

  @override
  String pixelValue(int value) {
    return '$value px';
  }

  @override
  String get browsingBackgroundBlur => 'Sirvimise taustahägu';

  @override
  String get maxStreamingBitrate => 'Maksimaalne voogesituse bitikiirus';

  @override
  String get maxResolution => 'Maksimaalne eraldusvõime';

  @override
  String get playerZoomMode => 'Mängija suumirežiim';

  @override
  String get settingsScrollWheelAction => 'Hiire kerimisratas';

  @override
  String get settingsScrollWheelActionDescription =>
      'Vali, mida hiireratta kerimine video kohal esituse ajal teeb.';

  @override
  String get scrollWheelActionOff => 'Väljas';

  @override
  String get scrollWheelActionSeek => 'Kerimine (edasi / tagasi)';

  @override
  String get scrollWheelActionVolume => 'Helitugevus';

  @override
  String get playerTooltipVolume => 'Helitugevus';

  @override
  String get fit => 'Sobivad';

  @override
  String get autoCrop => 'Automaatne kärpimine';

  @override
  String get cropBlackBars => 'Kärbi musti ääri';

  @override
  String get settingsCropBlackBarsDescription =>
      'Tuvasta pärast taasesituse algust videosse kodeeritud mustad ääred, kärbi need ja täida ekraan. Uuesti kärpimiseks kasuta mängija suuminuppu.';

  @override
  String get cropBlackBarsRecropInterval => 'Uuesti kärpimise intervall';

  @override
  String get cropBlackBarsOnce => 'Üks kord alguses';

  @override
  String get cropBlackBarsEverySecond => 'Iga sekund';

  @override
  String get settingsCropBlackBarsIntervalDescription =>
      'Järgi kuvasuhte muutusi taasesituse ajal.';

  @override
  String get playerRecroppingBlackBars => 'Musti ääri kärbitakse uuesti';

  @override
  String get playerBlackBarsCropped => 'Mustad ääred kärbitud';

  @override
  String get playerNoBlackBarsFound => 'Musti ääri ei leitud';

  @override
  String get playerBlackBarsNotDetected =>
      'Musti ääri ei õnnestunud tuvastada. Proovi uuesti heledamas stseenis';

  @override
  String get stretch => 'Venitada';

  @override
  String get refreshRateSwitching => 'Värskendussageduse vahetamine';

  @override
  String get disabled => 'Keelatud';

  @override
  String get manual => 'Käsitsi';

  @override
  String get autoDetect => 'Automaattuvastus';

  @override
  String get scaleOnTv => 'Skaala teleris';

  @override
  String get scaleOnDevice => 'Skaala seadmel';

  @override
  String get trickPlay => 'Trikimäng';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'Kuva otsimisel eelvaate pisipildid';

  @override
  String get trickplayDisplayStyleSingle => 'Üksik pisipilt';

  @override
  String get trickplayDisplayStyleStrip => 'Filmiriba';

  @override
  String get trickplayModeFull => 'Täisekraan';

  @override
  String get trickplaySettingsPreviewHint =>
      'Eelvaate nägemiseks lohista liugurit';

  @override
  String get trickplayPreviewScale => 'Eelvaate suurus';

  @override
  String get trickplayVerticalOffset => 'Kaugus edenemisribast';

  @override
  String get trickplayFollowScrubPosition => 'Järgi kerimiskohta';

  @override
  String get trickplayFollowScrubPositionSubtitle =>
      'Eelvaade liigub kerimisel mööda edenemisriba, mitte ei püsi keskel';

  @override
  String get trickplayPauseWhileScrubbing => 'Peata kerimise ajal';

  @override
  String get trickplayPauseWhileScrubbingSubtitle =>
      'Taasesitus peatub kerimise ajaks ja jätkub esitusnupu vajutamisel. Lülita see välja, et jätkata esitamist ja hüpata otse uude kohta';

  @override
  String get showDescriptionOnPause => 'Kuva kirjeldus pausil';

  @override
  String get dimVideoShowOverview =>
      'Hämardage video ja kuvage ülevaateteksti peatamise ajal';

  @override
  String get showChapterMarkers => 'Peatükimärgid';

  @override
  String get showChapterMarkersDescription =>
      'Tähista kerimisribal iga peatüki algus';

  @override
  String get osdLockButton => 'OSD lukustusnupp';

  @override
  String get osdLockButtonDescription =>
      'Kuva lukustusnupp, mis blokeerib puutesisendi, kuni seda pikalt vajutatakse';

  @override
  String get playerSwipeGestures => 'Helitugevuse ja heleduse viiped';

  @override
  String get playerSwipeGesturesDescription =>
      'Heleduse muutmiseks libista mängijal vasakul ja helitugevuse muutmiseks paremal üles või alla';

  @override
  String get playerSwipeSeek => 'Viibates kerimine';

  @override
  String get playerSwipeSeekDescription =>
      'Kui juhtnupud on peidetud, libista tagasi- või edasiliikumiseks mängijal vasakule või paremale';

  @override
  String get invertGestureIndicators => 'Pööra žestinäidikud ümber';

  @override
  String get invertGestureIndicatorsDescription =>
      'Kuva heleduse ja helitugevuse näidikud viipega samal või vastasküljel';

  @override
  String get gestureIndicatorSame => 'Samal küljel';

  @override
  String get gestureIndicatorInverted => 'Vastasküljel';

  @override
  String get osdButtons => 'Mängija nupud';

  @override
  String get osdButtonsDescription =>
      'Vali, milliseid nuppe mängijas kuvatakse';

  @override
  String get osdButtonsSectionDescription =>
      'Taasesituse juhtnupud on alati nähtavad. Kõik allolev on sinu valida ja igal seadmetüübil on oma loend.';

  @override
  String get detailButtons => 'Toimingunupud';

  @override
  String get detailButtonsDescription =>
      'Vali, milliseid nuppe detailivaates kuvatakse';

  @override
  String get detailButtonsSectionDescription =>
      '„Esita” on alati esimene ja lukustatud nupud on alati nähtavad. Kõik muu on sinu valida ja igal seadmetüübil on oma loend.';

  @override
  String get actionButtonsOnScreen => 'Toimingunuppe ekraanil';

  @override
  String get actionButtonsOnScreenDescription =>
      'Määra, mitu toimingunuppu kuvatakse enne menüüsse „Rohkem toiminguid” koondamist.';

  @override
  String get actionButtonsOnScreenCappedDescription =>
      'Stiil Stage näitab kuni 5 nuppu, Quick Look 6 ja Frost olenevalt ekraanist 5 või 6. Ülejäänud asuvad jaotises „Rohkem”.';

  @override
  String get actionButtonsOnScreenAuto => 'Automaatne (teema vaikeväärtus)';

  @override
  String get actionButtonsOnScreenPlayOnly => '1 (ainult „Esita”)';

  @override
  String get actionButtonsOnScreenAll => 'Kõik (horisontaalne kerimine)';

  @override
  String get detailMetadata => 'Metaandmete rida';

  @override
  String get detailMetadataDescription =>
      'Vali ja järjesta, milliseid metaandmeid detailivaates kuvatakse';

  @override
  String get detailMetadataSectionDescription =>
      'Lülita metaandmete väljad sisse või välja ja määra nende järjekord üksikasjade ekraanil. Igal seadmetüübil on oma loend.';

  @override
  String get detailMetadataYear => 'Ilmumisaasta';

  @override
  String get detailMetadataParentalRating => 'Vanusepiirang';

  @override
  String get detailMetadataRuntimeAndSeasons => 'Kestus ja hooajad';

  @override
  String get detailMetadataStatus => 'Sarja olek';

  @override
  String get detailMetadataStatusSubtitle =>
      'Näitab, kas sari on jätkuv, lõppenud või naasev';

  @override
  String get detailMetadataGenres => 'Žanrid';

  @override
  String get detailMetadataSeerrAvailability => 'Saadavus (Seerr)';

  @override
  String get detailMetadataSeerrAvailabilitySubtitle =>
      'Näitab teenuse Seerr taotluste ja meedia saadavuse olekut';

  @override
  String get detailMetadataUpcomingEpisodeDate => 'Saabuvad episoodid';

  @override
  String get detailMetadataUpcomingEpisodeDateSubtitle =>
      'Kasutab tulevaste ilmumiskuupäevade kuvamiseks teenuseid Sonarr ja TMDB';

  @override
  String get detailSections => 'Jaotised';

  @override
  String get detailSectionsDescription =>
      'Vali, milliseid detailivaate osi kuvada';

  @override
  String get detailSectionsScreenDescription =>
      'Loetletud on ainult jaotised, mida praegune üksikasjade lehe stiil saab näidata. Jaotise peitmine peidab selle igas stiilis, kus see olemas on.';

  @override
  String get detailSectionGroupHeader => 'Päis';

  @override
  String get detailSectionGroupSections => 'Jaotised';

  @override
  String get detailSectionGroupPerson => 'Isikulehed';

  @override
  String get detailSectionGroupCollection => 'Kogu lehed';

  @override
  String get detailSectionGroupOther => 'muud';

  @override
  String get detailSectionLogo => 'Logo';

  @override
  String get detailSectionLogoSubtitle =>
      'Väljalülitatuna näitab pealkirja tekstina';

  @override
  String get detailSectionTagline => 'Tunnuslause';

  @override
  String get detailSectionPoster => 'Plakat';

  @override
  String get detailSectionVersionBadge => 'Versioonimärk';

  @override
  String get detailSectionUpNext => 'Järgmine Üles';

  @override
  String get detailSectionLyrics => 'Laulusõnad';

  @override
  String get detailSectionCast => 'Cast';

  @override
  String get detailSectionCastSubtitle => 'Ka kogude lehtedel';

  @override
  String get detailSectionCrew => 'Režissöörid ja stsenaristid';

  @override
  String get detailSectionStudios => 'Stuudiokorterid';

  @override
  String get detailSectionChapters => 'Peatükid';

  @override
  String get detailSectionExtras => 'Lisamaterjalid';

  @override
  String get detailSectionCollections => 'Kollektsioonid';

  @override
  String get detailSectionMoreLikeThis => 'Rohkem sellist';

  @override
  String get detailSectionMoreLikeThisSubtitle =>
      'Ka sarnased albumid ja esitajad';

  @override
  String get detailSectionMoreEpisodes => 'Rohkem episoode';

  @override
  String get detailSectionMoreEpisodesSubtitle => 'Episoodi lehtedel';

  @override
  String get detailSectionMediaInfo => 'Meediateave';

  @override
  String get detailSectionMediaInfoSubtitle =>
      'Fail, vood ja otseesituse kontroll';

  @override
  String get detailSectionSeerrGenresTags => 'Žanrid ja sildid';

  @override
  String get detailSectionSeerrStats => 'Statistika';

  @override
  String get detailSectionSeerrStreaming => 'Voogedastusteenused';

  @override
  String get seerrStreamingOn => 'Vaadatav platvormidel';

  @override
  String get detailSectionSeerrRecommendations => 'Soovitused';

  @override
  String get detailSectionSeerrSimilar => 'Sarnased teosed';

  @override
  String get detailSectionSeerrCollection => 'Kogu bänner';

  @override
  String get detailSectionSeerrPersonAppearances => 'Esinemised';

  @override
  String get detailSectionSeerrPersonCrew => 'Võttemeeskonna rollid';

  @override
  String get detailSectionPersonPagesSubtitle => 'Isikulehtedel';

  @override
  String get detailSectionBiography => 'Biograafia';

  @override
  String get detailSectionBirthplace => 'Sünnikoht';

  @override
  String get detailSectionPersonLinks => 'Lingid';

  @override
  String get detailSectionPersonLinksSubtitle => 'IMDb, TMDB ja sotsiaalmeedia';

  @override
  String get detailSectionMinimalistFallbackSubtitle =>
      'Kuvatakse lehtedel, mille Minimalist jätab stiilile Spotlight';

  @override
  String get detailSectionGuestAppearances => 'Külalisesinemised';

  @override
  String get detailSectionMusicVideos => 'Muusikavideod';

  @override
  String get detailSectionPlaylistOrder => 'Esitusloendi järjekord';

  @override
  String get detailSectionBookGenres => 'Raamatužanrid';

  @override
  String get detailSectionPhotoExif => 'Foto üksikasjad';

  @override
  String upcomingEpisodeNext(String date, int season, int episode) {
    return 'Järgmine: $date (S$season:E$episode)';
  }

  @override
  String get upcomingEpisodeToday => 'Täna';

  @override
  String get upcomingEpisodeTomorrow => 'Homme';

  @override
  String get radarrCalendarRow => 'Tulevased filmid (Radarr)';

  @override
  String get sonarrCalendarRow => 'Tulevased sarjad (Sonarr)';

  @override
  String get mergedCalendarRow => 'Saabuvad väljaanded';

  @override
  String get arrCalendarsRowSubtitle => 'Radarri ja Sonarri kalendrid';

  @override
  String get radarrCalendarRowSubtitle => 'Radarri kalender';

  @override
  String get sonarrCalendarRowSubtitle => 'Sonarr: kalender';

  @override
  String calendarReleaseIn(int days, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days päeva pärast',
      one: 'Homme',
      zero: 'Täna',
    );
    return '$_temp0 ($date)';
  }

  @override
  String get calendarReleaseCinema => 'Kino';

  @override
  String get calendarReleaseDigital => 'Digitaalne';

  @override
  String get calendarReleasePhysical => 'Füüsiline';

  @override
  String get upcomingCalendars => 'Tulevaste ilmumiste kalendrid';

  @override
  String get upcomingCalendarsDescription =>
      'Vali, mida Radarr- ja Sonarr-read kuvavad.';

  @override
  String get radarrCalendarShowCinema => 'Näita tulevasi kinoesilinastusi';

  @override
  String get radarrCalendarShowDigital => 'Näita tulevasi digiväljalaskeid';

  @override
  String get radarrCalendarShowPhysical =>
      'Näita tulevasi füüsilisi väljalaskeid';

  @override
  String get calendarShowReleaseDate => 'Kuva avalehel ilmumiskuupäeva';

  @override
  String get radarrCalendarHideDownloaded =>
      'Peida juba serveris olevad filmid';

  @override
  String get sonarrCalendarShowEpisodeInfo => 'Kuva episoodi teavet';

  @override
  String get sonarrCalendarHideDownloaded =>
      'Peida juba serveris olevad episoodid';

  @override
  String get mergeRadarrSonarrCalendars =>
      'Ühenda teenuste Sonarr ja Radarr kalendrid';

  @override
  String get moveUp => 'Liigu üles';

  @override
  String get moveDown => 'Liigu alla';

  @override
  String get buttonOrderHint =>
      'Järjekorra muutmiseks kasuta nooli. Puldiga liigutad esiletõstetud nuppu vasaku ja parema noolega. Väljalülitamisel liigub nupp teiste alla.';

  @override
  String get buttonShownInSyncPlayGroup =>
      'Kuvatakse ainult ühisvaatamise ajal';

  @override
  String get orientationLock => 'Ekraanisuuna lukustus';

  @override
  String get fullscreen => 'Täisekraan';

  @override
  String get audioBehavior => 'Heli käitumine';

  @override
  String get downmixToStereo => 'Mikserda alla stereoks';

  @override
  String get defaultAudioLanguage => 'Heli vaikekeel';

  @override
  String get fallbackAudioLanguage => 'Varuheli keel';

  @override
  String get preferDefaultAudioTrack => 'Eelista vaikimisi helirada';

  @override
  String get preferFileDefaultAudioTrackDescription =>
      'Enne keelte sobitamist vali helirada, mis on failis vaikerajaks märgitud.';

  @override
  String get preferAudioDescription => 'Eelista kirjeldustõlke radu';

  @override
  String get preferAudioDescriptionDescription =>
      'Eelista kirjeldustõlke radu tavaliste radade asemel.';

  @override
  String get autoServerDefault => 'Automaatne (serveri vaikeseade)';

  @override
  String get english => 'inglise keel';

  @override
  String get spanish => 'hispaania keel';

  @override
  String get french => 'prantsuse keel';

  @override
  String get german => 'saksa keel';

  @override
  String get italian => 'itaalia keel';

  @override
  String get portuguese => 'portugali keel';

  @override
  String get japanese => 'Jaapani';

  @override
  String get korean => 'korea keel';

  @override
  String get chinese => 'hiina keel';

  @override
  String get russian => 'vene keel';

  @override
  String get arabic => 'araabia keel';

  @override
  String get hindi => 'hindi';

  @override
  String get dutch => 'hollandi keel';

  @override
  String get swedish => 'rootsi keel';

  @override
  String get norwegian => 'norra keel';

  @override
  String get danish => 'taani keel';

  @override
  String get finnish => 'soome keel';

  @override
  String get polish => 'poola keel';

  @override
  String get ac3Passthrough => 'AC3 läbilaskevõime';

  @override
  String get dtsPassthrough => 'DTS läbipääs';

  @override
  String get trueHdSupport => 'TrueHD tugi';

  @override
  String get enableDtsPassthrough =>
      'Bitivoo DTS-heli ainult AVR-ile; nõuab vastuvõtja tuge ja DTS-i allika rada';

  @override
  String get settingsAudioFallbackCodec => 'Heli varukoodek';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'Vali sihtvorming, millesse mitmekanaliline heli transkodeeritakse, kui lähtevoogu ei saa otse esitada ega läbi lasta.';

  @override
  String get transcodeAudioCodecs => 'Ümberkodeeritavad helikoodekid';

  @override
  String get transcodeAudioCodecsDescription =>
      'Server teisendab nendes vormingutes heli, mitte ei saada seda muutmata kujul.';

  @override
  String get settingsAudioFallbackCodecAuto =>
      'Automaatne tuvastus\n(soovitatav)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(vaikimisi)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(ainult stereo)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(tõhus)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(kadudeta)';

  @override
  String get settingsMaxAudioChannels => 'Helikanalite maksimum';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'Määra oma helisüsteemi kanalite maksimum. Seda piiri ületavad mitmekanalilised vood miksitakse alla või transkodeeritakse.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'Automaatne tuvastus\n(riistvara vaikeväärtus)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 Mono';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 Stereo';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 ruumiline heli';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 kvadrofooniline';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 ruumiline heli';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 ruumiline heli';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 ruumiline heli';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 ruumiline heli';

  @override
  String get settingsAudioPassthroughAdvanced => 'Läbimine (täpsem)';

  @override
  String get settingsAudioCodecPassthrough => 'Koodeki läbilase';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'Lubage ainult vormingud, mida teie AVR- või HDMI-pistikupesa toetab.';

  @override
  String get settingsAudioEac3Passthrough => 'EAC3 läbipääs';

  @override
  String get settingsAudioDtsCorePassthrough => 'DTS Core läbilase';

  @override
  String get settingsAudioDtsHdPassthrough => 'DTS-HD MA läbilaskevõime';

  @override
  String get settingsAudioPassthroughMode => 'Läbipääs';

  @override
  String get settingsAudioPassthroughModeDescription =>
      'Kuidas tihendatud ruumiheli sinu telerisse või ressiiverisse jõuab.';

  @override
  String get settingsAudioDelayDecoded => 'Heliviivitus (dekodeeritud)';

  @override
  String get settingsAudioDelayDecodedDescription =>
      'Rakendatakse igale videole, kui heli dekodeerib see seade. Negatiivne väärtus esitab heli varem.';

  @override
  String get settingsAudioDelayPassthrough => 'Heliviivitus (otseedastus)';

  @override
  String get settingsAudioDelayPassthroughDescription =>
      'Rakendatakse igale videole, kui heli saadetakse otseedastusega telerisse või ressiiverisse. Negatiivne väärtus esitab heli varem.';

  @override
  String get settingsAudioPassthroughModeDisabled =>
      'Keelatud (dekodeeri alati selles seadmes)';

  @override
  String get settingsAudioPassthroughModeAuto =>
      'Automaatne (seadme tuvastatud toe järgi)';

  @override
  String get settingsAudioPassthroughModeManual =>
      'Käsitsi (vali vormingud allpool)';

  @override
  String get settingsAudioPassthroughSystemNote =>
      'Sinu Apple\'i seade otsustab ise, milline heli jõuab ressiiverisse muutmata kujul. DTS ja TrueHD dekodeeritakse alati esmalt seadmes.';

  @override
  String get settingsAudioPassthroughOutput => 'Otseedastuse väljund';

  @override
  String get settingsAudioPassthroughOutputDescription =>
      'Määrab, mis pakib bitivood HDMI-ühenduse jaoks. Kui otseedastus on selles seadmes vaikne või hakib, proovi rakenduse pakkijat.';

  @override
  String get settingsAudioPassthroughOutputPlatform =>
      'Automaatne, süsteemi pakkija (AudioTrack RAW)';

  @override
  String get settingsAudioPassthroughOutputIec =>
      'Rakenduse pakkija (AudioTrack IEC)';

  @override
  String get settingsAudioPassthroughOutputIecLabel => 'Rakendus (IEC)';

  @override
  String get settingsAudioPassthroughOutputIecTrueHd =>
      'Rakenduse pakkija ainult TrueHD jaoks';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdLabel =>
      'Rakendus (ainult TrueHD)';

  @override
  String get settingsAudioPassthroughOutputPlatformHint =>
      'Töötab enamiku telerite ja ressiiveritega. Alusta siit.';

  @override
  String get settingsAudioPassthroughOutputIecHint =>
      'Proovi seda, kui otseedastus on automaatse valikuga vaikne või hakib.';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdHint =>
      'Proovi seda, kui TrueHD esitatakse automaatse valikuga ilma Atmos-helita, kuid teised vormingud ei käivitu rakenduse pakkijaga.';

  @override
  String get settingsAudioPassthroughFallback => 'Dekodeeri vaikne otseedastus';

  @override
  String get settingsAudioPassthroughFallbackDescription =>
      'Kui väljund ei suuda otseedastuse helirada esitada ja jääb vaikseks, dekodeeri see hoopis selles seadmes.';

  @override
  String get settingsDownmixToStereoDescription =>
      'Miksi kogu dekodeeritud heli kaheks kanaliks.';

  @override
  String get settingsAudioEac3IncludesAtmos =>
      'Edasta E-AC-3 bitivoona, sh Dolby Atmos (JOC).';

  @override
  String get settingsAudioDtsHdIncludesDtsX =>
      'Edasta DTS-HD bitivoona, sh DTS:X.';

  @override
  String get settingsAudioTrueHdIncludesAtmos =>
      'Edasta TrueHD bitivoona, sh Dolby Atmos.';

  @override
  String get settingsAudioTrueHdPassthrough => 'TrueHD läbilase';

  @override
  String get settingsDetectedAudioCapabilities => 'Tuvastatud helivõimalused';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'Käitusaja võimekuse hetktõmmis pole veel saadaval.';

  @override
  String get settingsAudioRouteLabel => 'Marsruut';

  @override
  String get settingsAudioDecodeLabel => 'Dekodeerida';

  @override
  String get settingsAudioPassthroughLabel => 'Läbipääs';

  @override
  String get settingsAudioHdRoute => 'HD heli marsruut';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'Kõlar';

  @override
  String get settingsAudioRouteHeadphones => 'Kõrvaklapid';

  @override
  String settingsAudioPcmChannels(int count) {
    return '$count kan. PCM';
  }

  @override
  String get nightMode => 'Öörežiim';

  @override
  String get compressDynamicRange => 'Dünaamilise ulatuse tihendamine';

  @override
  String get advancedMpv => 'Täiustatud mpv';

  @override
  String get enableCustomMpvConf => 'Luba kohandatud mpv.conf';

  @override
  String get applyMpvConfBeforePlayback =>
      'Enne taasesituse alustamist rakendage kasutaja määratud mpv.conf';

  @override
  String get unsafeAdvancedMpvOptions => 'Ebaturvalised mpv täpsemad valikud';

  @override
  String get unsafeMpvOptionsDescription =>
      'Lubage laiem mpv-valikute komplekt. Võib rikkuda taasesituskäitumist.';

  @override
  String get hardwareDecoding => 'Riistvara dekodeerimine';

  @override
  String get hardwareDecodingSubtitle =>
      'Võib parandada jõudlust, kuid võib mõnes seadmes põhjustada taasesitusprobleeme.';

  @override
  String get nextUpAndQueuing => 'Järgmine üles ja järjekord';

  @override
  String get nextUpDisplay => 'Järgmine ekraan';

  @override
  String get extended => 'Laiendatud';

  @override
  String get minimal => 'Minimaalne';

  @override
  String get nextUpTimeout => '„Järgmisena“ ooteaeg';

  @override
  String secondsValue(int value) {
    return '$value s';
  }

  @override
  String get mediaQueuing => 'Meedia järjekord';

  @override
  String get autoQueueNextEpisodes =>
      'Pange järgmised osad automaatselt järjekorda';

  @override
  String get stillWatchingPrompt => 'Vaatan endiselt viipa';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return 'Pärast $episodes episoode / ${hours}h';
  }

  @override
  String get resumeAndSkip => 'Jätka ja jäta vahele';

  @override
  String get resumeRewind => 'Jätka tagasikerimist';

  @override
  String get unpauseRewind => 'Tühista tagasikerimise paus';

  @override
  String get fiveSeconds => '5 sekundit';

  @override
  String get tenSeconds => '10 sekundit';

  @override
  String get fifteenSeconds => '15 sekundit';

  @override
  String get thirtySeconds => '30 sekundit';

  @override
  String get skipBackLength => 'Jäta vahele pikkus';

  @override
  String get skipForwardLength => 'Jätke pikkus edasi';

  @override
  String get customMpvConfPath => 'Kohandatud mpv.conf tee';

  @override
  String get notSetMpvConf =>
      'Pole määratud. Moonfin proovib rakenduste/andmete kaustades vaikefaili mpv.conf.';

  @override
  String get selectMpvConf => 'Valige mpv.conf';

  @override
  String get pathToMpvConf => '/path/to/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'Stiiliseaded (suurus, värv, nihe) kehtivad tekstipõhistele subtiitritele (SRT, VTT, TTML). ASS/SSA subtiitrid kasutavad oma manustatud stiili, välja arvatud juhul, kui \"ASS/SSA Direct Play\" on välja lülitatud. Bitmap-subtiitreid (PGS, DVB, VobSub) ei saa ümber kujundada.';

  @override
  String get defaultSubtitleLanguage => 'Subtiitrite vaikekeel';

  @override
  String get subtitleDownloadLanguages => 'Subtiitrite allalaadimiskeeled';

  @override
  String get subtitleDownloadLanguagesDescription =>
      'Subtiitrite allalaadimisel otsitavad keeled (kuni 5). Automaatne valik otsib üht keelt sinu subtiitrite vaikekeele või video põhjal.';

  @override
  String get preferredSecondarySubtitleLanguage =>
      'Eelistatud teisene subtiitrite keel';

  @override
  String get secondarySubtitlesEnabledSubtitle =>
      'Kuva korraga ka teine subtiitrirada. Subtiitrimenüü küsib seejärel esmalt, kas valida esmane või teisene rada';

  @override
  String get defaultToNoSubtitles => 'Vaikimisi Subtiitreid pole';

  @override
  String get turnOffSubtitlesByDefault => 'Lülitage subtiitrid vaikimisi välja';

  @override
  String get subtitleSize => 'Subtiitrite suurus';

  @override
  String get primarySubtitleSlot => 'Esmane rada';

  @override
  String get secondarySubtitleSlot => 'Teisene rada';

  @override
  String get secondarySubtitleTrack => 'Teisesed subtiitrid';

  @override
  String get secondaryDelayAdjustment => 'Teisese raja viivituse reguleerimine';

  @override
  String decreaseValue(String setting) {
    return 'Vähenda: $setting';
  }

  @override
  String increaseValue(String setting) {
    return 'Suurenda: $setting';
  }

  @override
  String get textFillColor => 'Teksti täitevärv';

  @override
  String get backgroundColor => 'Taustavärv';

  @override
  String get textStrokeColor => 'Teksti joone värv';

  @override
  String get subtitleCustomization => 'Subtiitrite kohandamine';

  @override
  String get subtitleCustomizationDescription =>
      'Kohandage subtiitrite välimust';

  @override
  String get subtitleMode => 'Subtiitrite režiim';

  @override
  String get subtitleModeFlagged => 'Märgistatud';

  @override
  String get subtitleModeAlways => 'Alati';

  @override
  String get subtitleModeForeign => 'Võõrkeelsed';

  @override
  String get subtitleModeForced => 'Sunnitud';

  @override
  String get subtitleModeFlaggedDescription =>
      'Esitab rajad, mis on meediafaili metaandmetes märgitud „vaikimisi“ või „sunnitud“ radadeks.';

  @override
  String get subtitleModeAlwaysDescription =>
      'Laadib ja kuvab subtiitrid automaatselt iga kord, kui video algab.';

  @override
  String get subtitleModeForeignDescription =>
      'Lülitab subtiitrid automaatselt sisse, kui vaikimisi helirada on võõrkeelne.';

  @override
  String get subtitleModeForcedDescription =>
      'Laadib ainult need subtiitrid, mis on selgesõnaliselt märgitud sunnitud lipuga.';

  @override
  String get subtitleModeNoneDescription =>
      'Keelab subtiitrite automaatse laadimise täielikult.';

  @override
  String get fallbackSubtitleLanguage => 'Varusubtiitrite keel';

  @override
  String get subtitleStream => 'Subtiitrivoog';

  @override
  String get subtitlePreviewText => 'Kiire pruunrebane hüppab üle laisa koera';

  @override
  String get verticalOffset => 'Vertikaalne nihe';

  @override
  String get pgsDirectPlay => 'PGS otsemäng';

  @override
  String get directPlayPgsSubtitles => 'Otsesesitus PGS-i subtiitritega';

  @override
  String get assSsaDirectPlay => 'ASS/SSA otsemäng';

  @override
  String get directPlayAssSsaSubtitles => 'Otsesesitus ASS/SSA subtiitritega';

  @override
  String get white => 'Valge';

  @override
  String get black => 'Must';

  @override
  String get yellow => 'Kollane';

  @override
  String get green => 'Roheline';

  @override
  String get cyan => 'Tsüaan';

  @override
  String get red => 'Punane';

  @override
  String get transparent => 'Läbipaistev';

  @override
  String get semiTransparentBlack => 'Poolläbipaistev must';

  @override
  String get semiTransparentWhite => 'Poolläbipaistev valge';

  @override
  String get lightGray => 'Helehall';

  @override
  String get darkGray => 'Tumehall';

  @override
  String get blue => 'Sinine';

  @override
  String get magenta => 'Magenta';

  @override
  String get global => 'Globaalne';

  @override
  String get desktop => 'Töölaud';

  @override
  String get mobile => 'Mobiilne';

  @override
  String get tv => 'TV';

  @override
  String loadedProfileSettings(String profile) {
    return 'Laaditi $profile profiili seaded.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return '$profile profiili seadete laadimine ebaõnnestus.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'Kohalikud seaded sünkrooniti $profile profiiliga.';
  }

  @override
  String get syncing => 'Sünkroonimine...';

  @override
  String resetProfileTitle(String profile) {
    return 'Kas lähtestada profiil $profile?';
  }

  @override
  String resetProfileDescription(String profile) {
    return 'See kustutab serverist profiili $profile ja taastab selles seadmes kõigi sünkroonitud seadete vaikeväärtused.';
  }

  @override
  String get resetGlobalProfileDescription =>
      'See kustutab serverist kõik salvestatud profiilid ja taastab selles seadmes kõigi sünkroonitud seadete vaikeväärtused.';

  @override
  String profileReset(String profile) {
    return 'Profiili $profile vaikeväärtused taastati.';
  }

  @override
  String get resetRatingsTitle => 'Kas lähtestada hinnangud?';

  @override
  String get resetRatingsDescription =>
      'See taastab kõigi hinnangute seadete vaikeväärtused, sealhulgas kuvatavad allikad ja nende järjekorra.';

  @override
  String get ratingsReset => 'Hinnangute vaikeväärtused taastati.';

  @override
  String failedToResetProfile(String profile) {
    return 'Profiili $profile lähtestamine ebaõnnestus.';
  }

  @override
  String get profileSyncHidden => 'Profiili sünkroonimine on peidetud';

  @override
  String get enablePluginSyncDescription =>
      'Profiili juhtelementide kuvamiseks lubage pistikprogrammi seadetes serveri pistikprogrammi sünkroonimine.';

  @override
  String get quality => 'Kvaliteet';

  @override
  String get defaultDownloadQuality => 'Allalaadimise vaikekvaliteet';

  @override
  String get network => 'Võrk';

  @override
  String get wifiOnlyDownloads => 'Allalaadimised ainult WiFi kaudu';

  @override
  String get tvOfflineDownloads => 'Luba võrguühenduseta allalaadimised';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Kuva üksuste lehtedel allalaadimisvalikuid';

  @override
  String get reportDownloadsActivity => 'Näita allalaadimisi serveris';

  @override
  String get reportDownloadsActivitySubtitle =>
      'Luba serveri administraatoril näha juhtpaneelil sinu transkodeeritud allalaadimisi';

  @override
  String get onlyDownloadOnWifi =>
      'Laadige alla ainult siis, kui see on ühendatud WiFi-ga';

  @override
  String get storage => 'Säilitamine';

  @override
  String get storageUsed => 'Ladustamine Kasutatud';

  @override
  String get manage => 'Halda';

  @override
  String get calculating => 'Arvutamine...';

  @override
  String get downloadLocation => 'Laadi alla asukoht';

  @override
  String get defaultLabel => 'Vaikimisi';

  @override
  String get sdCard => 'SD-kaart';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android lubab rakendusel Moonfin kirjutada ainult enda kaustadesse ja sellel seadmel puudub eemaldatav salvestusruum. Lülita ülal sisse „Salvesta kausta Allalaadimised”, et hoida allalaadimisi kohas, kuhu pääsevad ligi ka teised rakendused.';

  @override
  String get saveToDownloadsFolder => 'Salvestage kausta Allalaadimised';

  @override
  String get downloadsVisibleToOtherApps =>
      'Allalaadimised/Moonfin – nähtav teistele rakendustele';

  @override
  String get dangerZone => 'Ohutu tsoon';

  @override
  String get clearAllDownloads => 'Kustuta kõik allalaadimised';

  @override
  String get original => 'Originaal';

  @override
  String get changeDownloadLocation => 'Muutke allalaadimise asukohta';

  @override
  String get changeDownloadLocationDescription =>
      'Uued allalaadimised salvestatakse valitud kausta. Olemasolevad allalaadimised jäävad oma praegusesse asukohta ja neid saab hallata Salvestusruumi seadetes.';

  @override
  String get confirm => 'Kinnita';

  @override
  String get cannotWriteToFolder =>
      'Valitud kausta ei saa kirjutada. Valige mõni muu asukoht või andke talletusload.';

  @override
  String get saveToDownloadsFolderQuestion =>
      'Kas salvestada allalaadimiste kausta?';

  @override
  String get saveToDownloadsFolderDescription =>
      'Allalaaditud meedium salvestatakse teie seadme kausta Allalaadimised/Moonfin. Need failid on nähtavad teistele rakendustele, nagu teie galerii või muusikapleier.\n\nOlemasolevad allalaadimised jäävad oma praegusesse asukohta.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Ümberkodeerimine: jäänud aeg pole saadaval';

  @override
  String get enable => 'Luba';

  @override
  String get clearAllDownloadsWarning =>
      'See kustutab kõik allalaaditud meediumid ja seda ei saa tagasi võtta.';

  @override
  String get clearAll => 'Kustuta kõik';

  @override
  String get navigationStyle => 'Navigeerimisstiil';

  @override
  String get topBar => 'Ülemine riba';

  @override
  String get leftSidebar => 'Vasak külgriba';

  @override
  String get showShuffleButton => 'Näita juhujuhtimisnuppu';

  @override
  String get showGenresButton => 'Žanrite kuvamise nupp';

  @override
  String get showFavoritesButton => 'Kuva lemmikute nupp';

  @override
  String get showLiveTvButton => 'Kuva Otse-TV nupp';

  @override
  String get showDownloadsButton => 'Kuva allalaadimiste nupp';

  @override
  String get showLibrariesInButton => 'Näita teeke tööriistaribal';

  @override
  String get showLibrariesIndividually => 'Kuva teegid eraldi';

  @override
  String get showLibrariesIndividuallySubtitle =>
      'Kuva iga teek navigeerimisribal eraldi nupuna menüü „Teegid” asemel';

  @override
  String get navbarAlwaysExpanded => 'Näita navigeerimisriba silte alati';

  @override
  String get showSeerrButton => 'Näita Seerri nuppu';

  @override
  String get navbarOpacity => 'Navbari läbipaistmatus';

  @override
  String get navbarColor => 'Navbari värv';

  @override
  String get mediaBarOverlayColor => 'Ülekatte värv';

  @override
  String get mediaBarOverlayOpacity => 'Ülekatte läbipaistmatus';

  @override
  String get gray => 'Hall';

  @override
  String get darkBlue => 'Tumesinine';

  @override
  String get purple => 'Lilla';

  @override
  String get teal => 'Sinine';

  @override
  String get navy => 'Merevägi';

  @override
  String get charcoal => 'Süsi';

  @override
  String get brown => 'Pruun';

  @override
  String get darkRed => 'Tumepunane';

  @override
  String get darkGreen => 'Tumeroheline';

  @override
  String get slate => 'Kiltkivi';

  @override
  String get indigo => 'Indigo';

  @override
  String get libraryDisplay => 'Raamatukogu väljapanek';

  @override
  String get posterLabel => 'Plakat';

  @override
  String get thumbnailLabel => 'Pisipilt';

  @override
  String get bannerLabel => 'Bänner';

  @override
  String get overridePerLibrarySettings => 'Alista raamatukogupõhised sätted';

  @override
  String get applyImageTypeToAllLibraries =>
      'Rakenda pilditüüp kõikidele teekidele';

  @override
  String get multiServerLibraries => 'Mitme serveriga raamatukogud';

  @override
  String get showLibrariesFromAllServers =>
      'Kuva kõigi ühendatud serverite teegid';

  @override
  String get mergeLibrariesByType => 'Ühenda filmi- ja sarjateegid';

  @override
  String get mergeLibrariesByTypeDescription =>
      'Kui mitme serveri teegid on sisse lülitatud, kuvatakse kõigi serverite kohta üks teek „Filmid” ja üks teek „Sarjad”. Mitmes serveris olevat teost kuvatakse ainult üks kord.';

  @override
  String mergedServerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count serveris',
    );
    return '$_temp0';
  }

  @override
  String mergedCopiesNotChanged(String servers) {
    return 'Muudatus jäi tegemata: $servers';
  }

  @override
  String get recentlyAddedAndReleased => 'Hiljuti lisatud ja ilmunud';

  @override
  String get hideWatchedInRecentRows => 'Peida vaadatud';

  @override
  String get hideWatchedInRecentRowsDescription =>
      'Peida vaadatud sisu avalehe ridadelt „Hiljuti lisatud” ja „Hiljuti avaldatud”.';

  @override
  String get mergeRecentRowsByType => 'Ühenda hiljutised read tüübi järgi';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Ühenda sama tüüpi eraldi teegid avalehe ridades „Hiljuti lisatud” ja „Hiljuti ilmunud”.';

  @override
  String get libraryView => 'Teegi vaade';

  @override
  String get libraryStyle => 'Videoteegi stiil';

  @override
  String get libraryStyleDescription =>
      'Klassikaline on algne ikooninuppudega päis. Moodne koondab otsingu ning siltidega sortimis-, rühmitamis- ja filtrinupud ühele ribale. Dokitud viib juhtnupud ja tähed külgpaneelile.';

  @override
  String get libraryStyleDescriptionPhone =>
      'Klassikaline on algne ikooninuppudega päis. Moodne lisab otsingu alla siltidega sortimis-, rühmitamis- ja filtrivalikud. Dokitud hoiab juhtnupud ekraani allservas ribal.';

  @override
  String get libraryStyleClassic => 'Klassikaline';

  @override
  String get libraryStyleModern => 'Moodne';

  @override
  String get libraryStyleDocked => 'Dokitud';

  @override
  String get bookLibraryStyle => 'Raamatuteegi stiil';

  @override
  String get bookLibraryStyleDescription =>
      'Klassikaline kuvab algsed riiulid esiletõstetud teose all. Lugemissaal tõstab suurtel kaartidel esile selle, mida parajasti loed. Raamatupood võimaldab kogu teeki ruudustikus sirvida.';

  @override
  String get bookLibraryStyleClassic => 'Klassikaline';

  @override
  String get bookLibraryStyleReadingRoom => 'Lugemissaal';

  @override
  String get bookLibraryStyleBookstore => 'Raamatupood';

  @override
  String get musicLibraryStyle => 'Muusikateegi stiil';

  @override
  String get musicLibraryStyleDescription =>
      'Klassikaline kuvab algsed read kaardi „Jätka kuulamist” all. Kiirjuurdepääs algab sinu hiljutiste albumite ja esitusloendite ruudustikuga. Kaasahaarav algab albumiga, mida parajasti kuulad.';

  @override
  String get musicLibraryStyleClassic => 'Klassikaline';

  @override
  String get musicLibraryStyleQuickAccess => 'Kiirjuurdepääs';

  @override
  String get musicLibraryStyleImmersive => 'Kaasahaarav';

  @override
  String get jumpBackIn => 'Jätka kuulamist';

  @override
  String get yourPlaylists => 'Sinu esitusloendid';

  @override
  String get fromThisAlbum => 'Sellelt albumilt';

  @override
  String get searchMusic => 'Otsi muusikat';

  @override
  String bookSeriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sarja',
      one: '1 sari',
    );
    return '$_temp0';
  }

  @override
  String bookInProgressCount(int count) {
    return '$count pooleli';
  }

  @override
  String bookBrowseAllTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sirvi kõiki $count teost',
      one: 'Sirvi 1 teost',
    );
    return '$_temp0';
  }

  @override
  String get searchBooks => 'Otsi raamatuid';

  @override
  String get libraryShowLabel => 'Kuva';

  @override
  String get libraryAToZ => 'A–Z';

  @override
  String get libraryJumpToLetter => 'Hüppa tähe juurde';

  @override
  String get groupItemsIntoCollections => 'Rühmita üksused kollektsioonidesse';

  @override
  String get hideCollectionAssociatedItems =>
      'Peida kollektsiooniga seotud üksused kogude sirvimisel';

  @override
  String get groupItemsIntoCollectionsDialogTitle => 'Kogu rühmitamise teade';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'Selle seade kasutamiseks veendu, et Jellyfini või Emby serveris on sinu kogu kuvamisseadetes lubatud „Rühmita filmid kollektsioonidesse“ ja/või „Rühmita saated kollektsioonidesse“.';

  @override
  String get libraryVisibility => 'Raamatukogu nähtavus';

  @override
  String get libraryVisibilityDescription =>
      'Avalehe nähtavuse sisse- ja väljalülitamine teegi kaupa. Muudatuste jõustumiseks taaskäivitage Moonfin.';

  @override
  String get showInNavigation => 'Kuva navigeerimisel';

  @override
  String get showInLatestMedia => 'Näita uusimas meedias';

  @override
  String get libraryOrder => 'Teekide järjekord';

  @override
  String get libraryOrderSubtitle => 'Vali teekide järjekord';

  @override
  String get libraryOrderDescription =>
      'Sinu teegid kuvatakse selles järjekorras jaotises „Minu meedia”, ridades „Hiljuti lisatud” ja navigeerimisribal. Järjekord salvestatakse sinu serverikontole, nii et seda kasutavad ka teised rakendused, kuhu sisse logid.';

  @override
  String get libraryOrderTvHint =>
      'Esiletõstetud teegi liigutamiseks vajuta vasakule või paremale.';

  @override
  String get libraryOrderSaveFailed =>
      'Teekide järjekorda ei õnnestunud salvestada';

  @override
  String get sourceLibraries => 'Allikate raamatukogud';

  @override
  String get sourceCollections => 'Allikakogud';

  @override
  String get excludedGenres => 'Välistatud žanrid';

  @override
  String get selectAll => 'Valige Kõik';

  @override
  String itemsSelected(int count) {
    return '$count valitud';
  }

  @override
  String get mediaBar => 'Meediumiriba';

  @override
  String get mediaSources => 'Meedia allikad';

  @override
  String get behavior => 'Käitumine';

  @override
  String get seconds => 'sekundit';

  @override
  String get mediaBarMode => 'Meediumiriba stiil';

  @override
  String get mediaBarModeDescription =>
      'Valige erinevate meediariba stiilide vahel või lülitage meediariba välja';

  @override
  String get peekHomeRows => 'Avalehe read allservas';

  @override
  String get peekHomeRowsDescription =>
      'Näita meediariba allosas esimese rea ülemist poolt';

  @override
  String get mediaBarModeMoonfin => 'Moonfin';

  @override
  String get mediaBarModeMakd => 'MakD';

  @override
  String get mediaBarModeOff => 'Väljas';

  @override
  String get mediaBarModeBookshelf => 'Raamaturiiul';

  @override
  String get mediaBarModeGallery => 'Galerii';

  @override
  String get mediaBarModeBanner => 'Bänner';

  @override
  String get mediaBarModeAya => 'Aya';

  @override
  String get enableMediaBar => 'Luba meediariba';

  @override
  String get showFeaturedContentSlideshow =>
      'Kuva esiletõstetud sisu slaidiseanss kodus';

  @override
  String get contentType => 'Sisu tüüp';

  @override
  String get mediaBarSourceType => 'Allikas';

  @override
  String get mediaBarSourceRandom => 'Juhuslik';

  @override
  String get mediaBarSortOrder => 'Sortimisjärjekord';

  @override
  String get mediaBarSortOrderDescription =>
      'Valitud meediariba slaidide kuvamise järjekord';

  @override
  String get mediaBarSortDefault => 'Allika vaikeväärtus';

  @override
  String get mediaBarSortRandom => 'Juhuslik';

  @override
  String get mediaBarSortDateAddedNewest => 'Lisamiskuupäev (uusimad enne)';

  @override
  String get mediaBarSortDateAddedOldest => 'Lisamiskuupäev (vanimad enne)';

  @override
  String get mediaBarSortReleaseDateNewest => 'Ilmumiskuupäev (uuemad ees)';

  @override
  String get mediaBarSortReleaseDateOldest => 'Ilmumiskuupäev (vanemad ees)';

  @override
  String get mediaBarNewReleaseBanner => 'Uue väljalaske bänner';

  @override
  String get mediaBarNewReleaseDaysDescription =>
      'Kui kaua pärast episoodi eetrisse jõudmist loetakse seda veel uueks.';

  @override
  String get mediaBarNewSeries => 'Uus sari';

  @override
  String get mediaBarNewSeason => 'Uus hooaeg';

  @override
  String get mediaBarNewEpisode => 'Uus episood';

  @override
  String get mediaBarNewEpisodes => 'Uued episoodid';

  @override
  String get mediaBarNewMovie => 'Uus film';

  @override
  String get mediaBarNewReleasesSection => 'Uued väljalasked';

  @override
  String get mediaBarSourceNewReleasesAll => 'Uued väljalasked';

  @override
  String get mediaBarNewReleaseBannerAllDescription =>
      'Tähista uued sarjad, hooajad, episoodid ja filmid.';

  @override
  String get mediaBarNewReleaseKinds => 'Sildid';

  @override
  String get mediaBarNewEpisodeDays => 'Uue episoodi ajavahemik';

  @override
  String get mediaBarNewMovieDays => 'Uue filmi ajavahemik';

  @override
  String get mediaBarNewMovieDaysDescription =>
      'Kui kaua püsib film pärast ilmumist uuena. Kinofilmid jõuavad serveritesse sageli mõni aeg pärast esilinastust, seega vali neile pikem ajavahemik kui episoodidele.';

  @override
  String get mediaBarNewMovieDetail => 'Kuva tunnuslauset';

  @override
  String get mediaBarNewMovieDetailDescription =>
      'Kuva sildi „Uus film” all filmi tunnuslauset. Kui seda pole, jääb silt üksi.';

  @override
  String get mediaBarFollowedFirst => 'Jälgitavad sarjad eespool';

  @override
  String get mediaBarFollowedFirstDescription =>
      'Alustatud või lemmikuks märgitud sarjad kuvatakse esimesena.';

  @override
  String get moviesAndTvShows => 'Filmid ja telesaated';

  @override
  String get moviesOnly => 'Ainult filmid';

  @override
  String get tvShowsOnly => 'Ainult telesaated';

  @override
  String get itemCount => 'Artiklite arv';

  @override
  String get noneSelected => 'Ühtegi pole valitud';

  @override
  String get noneExcluded => 'Pole välistatud';

  @override
  String get autoAdvance => 'Automaatne edasiliikumine';

  @override
  String get autoAdvanceSlides => 'Liikub automaatselt järgmisele slaidile';

  @override
  String get autoAdvanceInterval => 'Automaatse edasiliikumise intervall';

  @override
  String get trailerPreview => 'Treileri eelvaade';

  @override
  String get autoPlayTrailers =>
      'Esitage treilereid automaatselt meediaribal 3 sekundi pärast';

  @override
  String get trailerAudio => 'Treileri heli';

  @override
  String get enableTrailerAudio => 'Luba treilerite heli meediaribal';

  @override
  String get trailerVolume => 'Treileri helitugevus';

  @override
  String get trailerVolumeDescription =>
      'Kui valjult esitatakse meediariba treilereid';

  @override
  String get trailerCaptions => 'Treileri subtiitrid';

  @override
  String get trailerCaptionsDescription =>
      'Kuva YouTube’i treileritel subtiitrid';

  @override
  String get episodePreview => 'Episoodi eelvaade';

  @override
  String get mediaPreview => 'Meedia eelvaade';

  @override
  String get episodePreviewDescription =>
      'Esitage teravustatud, hõljutatud või pikalt vajutatud kaartidel 30-sekundiline rea eelvaade';

  @override
  String get mediaPreviewDescription =>
      'Esitage teravustatud, hõljutatud või pikalt vajutatud kaartidel 30-sekundiline rea eelvaade';

  @override
  String get previewAudio => 'Heli eelvaade';

  @override
  String get enablePreviewAudio => 'Lubage treileri ja jao eelvaate jaoks heli';

  @override
  String get previewVolume => 'Eelvaate helitugevus';

  @override
  String get previewVolumeDescription =>
      'Kui valjult esitatakse kaartidel meedia eelvaateid';

  @override
  String get latestMedia => 'Uusim meedia';

  @override
  String get recentlyReleased => 'Hiljuti välja antud';

  @override
  String get recentlyReleasedSeriesType => 'Hiljuti ilmunud sarjade sortimine';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Sordi avalehe ridu „Hiljuti ilmunud sarjad” sarja, uusima hooaja või uusima episoodi eetrikuupäeva järgi';

  @override
  String get myMedia => 'Minu meedia';

  @override
  String get myMediaSmall => 'Minu meedia (väike)';

  @override
  String get continueWatching => 'Jätkake vaatamist';

  @override
  String get resumeAudio => 'Jätka heli';

  @override
  String get resumeBooks => 'Jätka raamatuid';

  @override
  String get activeRecordings => 'Aktiivsed salvestused';

  @override
  String get playlists => 'Esitusloendid';

  @override
  String get liveTV => 'Otse-TV';

  @override
  String get favoriteChannels => 'Lemmikkanalid';

  @override
  String get resetToDefaults => 'Lähtestage vaikeseadetele';

  @override
  String get homeRowPosterSize => 'Kodurea plakati suurus';

  @override
  String get configureImageTypeForEachRow =>
      'Konfigureerige iga lubatud kodurea pilditüüp';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'Ühendage Jätka vaatamist ja Edasi';

  @override
  String get combineBothRows => 'Ühendage mõlemad read üheks koduosaks';

  @override
  String get continueWatchingDefaultAction => 'Vaiketoiming';

  @override
  String get continueWatchingDefaultActionDescription =>
      'Mida teeb jaotise „Jätka vaatamist” või „Järgmisena” üksuse valimine';

  @override
  String get goToDetailsScreen => 'Ava üksikasjad';

  @override
  String get playImmediately => 'Esita kohe';

  @override
  String get nextUpMaxDays => 'Maksimaalne päevade arv reas „Järgmisena”';

  @override
  String get nextUpMaxDaysDescription =>
      'Kui kaua püsib sari jaotises Järgmisena pärast viimast vaatamist';

  @override
  String daysValue(int days) {
    return '$days päeva';
  }

  @override
  String get fullScreenRows => 'Laiendatud avaekraani read';

  @override
  String get fullScreenRowsDescription =>
      'Näita korraga ainult üht avaekraani rida';

  @override
  String get homeRowsPadding => 'Ridade vahe';

  @override
  String get homeRowsPaddingDescription => 'Kohanda avalehe ridade vahet';

  @override
  String get homeRowsPaddingClassic => 'Klassikaliste ridade vahe';

  @override
  String get homeRowsPaddingModern => 'Moodsate ridade vahe';

  @override
  String get homeRowsGenresAndStudios => 'Žanrid ja stuudiod';

  @override
  String get homeRowsExternalLists => 'Välised loendid';

  @override
  String get homeRowsStreamingServices => 'Voogedastusteenused';

  @override
  String get perRowSettings => 'Reapõhised sätted';

  @override
  String get autoLogin => 'Automaatne sisselogimine';

  @override
  String get lastUser => 'Viimane kasutaja';

  @override
  String get currentUser => 'Praegune kasutaja';

  @override
  String get alwaysAuthenticate => 'Autentige alati';

  @override
  String get requirePasswordWithToken =>
      'Nõua parooli isegi salvestatud märgiga';

  @override
  String get confirmExit => 'Kinnitage väljumine';

  @override
  String get showConfirmationBeforeExiting => 'Enne väljumist näita kinnitust';

  @override
  String get blockContentWithRatings => 'Blokeeri sisu järgmiste hinnangutega:';

  @override
  String get noContentRatingsFound =>
      'Sellest serverist ei leitud veel ühtegi sisu reitingut.';

  @override
  String get couldNotLoadServerRatings =>
      'Serveri hinnanguid ei saanud laadida. Kuvatakse ainult salvestatud hinnangud.';

  @override
  String get couldNotRefreshRatings =>
      'Hinnanguid serverist ei saanud värskendada. Kuvatakse salvestatud hinnangud.';

  @override
  String get enablePinCode => 'PIN-koodi lubamine';

  @override
  String get pinSynced => 'PIN sünkroonitud';

  @override
  String get pinResetFailed =>
      'Serveri PIN-koodi ei õnnestunud kustutada. Kui see on endiselt määratud, palu serveri administraatoril see eemaldada.';

  @override
  String get requirePinToAccess => 'Nõua oma kontole juurdepääsuks PIN-koodi';

  @override
  String get changePin => 'Muuda PIN-koodi';

  @override
  String get setNewPinCode => 'Määra uus PIN-kood';

  @override
  String get removePin => 'Eemaldage PIN-kood';

  @override
  String get removePinProtection => 'Eemaldage PIN-koodi kaitse';

  @override
  String get screensaver => 'Ekraanisäästja';

  @override
  String get inAppScreensaver => 'Rakendusesisene ekraanisäästja';

  @override
  String get enableBuiltInScreensaver => 'Lubage sisseehitatud ekraanisäästja';

  @override
  String get mode => 'Režiim';

  @override
  String get libraryArt => 'Raamatukogu Art';

  @override
  String get logo => 'Logo';

  @override
  String get clock => 'Kell';

  @override
  String get timeout => 'Aegumine';

  @override
  String minutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get dimmingLevel => 'Hämardamise tase';

  @override
  String get screensaverDuringAudio => 'Kuva muusika ja audioraamatute ajal';

  @override
  String get screensaverDuringAudioDescription =>
      'Lase ekraanisäästjal heli esitamise ajal käivituda, et kaanepilt ei püsiks tundide kaupa ekraanil.';

  @override
  String get sleepAfterIdle => 'Lase teleril uinuda pärast';

  @override
  String get sleepAfterIdleDescriptionAndroid =>
      'Sulge Moonfin, kui selle aja jooksul ühtegi nuppu ei vajutata, et teleri enda ekraanisäästja ja unetaimer saaksid aktiveeruda. Kõik pausile pandud esitused lõpetatakse esmalt, et jätkamiskoht säiliks.';

  @override
  String get sleepAfterIdleDescriptionAppleTv =>
      'Kui selle aja jooksul ühtegi nuppu ei vajutata, antakse ekraan tagasi sinu Apple TV enda ekraanisäästjale ja unerežiimile. Moonfin jääb avatuks, et saaksid jätkata täpselt sealt, kus pooleli jäid.';

  @override
  String get maxAgeRating => 'Maksimaalne vanusepiirang';

  @override
  String get any => 'Ükskõik milline';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'Nõua vanusepiirangut';

  @override
  String get onlyShowRatedContent => 'Kuva ainult hinnatud sisu';

  @override
  String get displayClockDuringScreensaver => 'Kuva kella ekraanisäästja ajal';

  @override
  String get clockModeStatic => 'Paigal';

  @override
  String get clockModeBouncing => 'Põrkuv';

  @override
  String get screensaverGeneralSettings => 'Üldsätted';

  @override
  String get screensaverVisualComponents => 'Visuaalsed elemendid';

  @override
  String get screensaverLibraryContent => 'Teegi sisu';

  @override
  String get screensaverBackdrop => 'Taust';

  @override
  String get screensaverBackdropBlack => 'Must';

  @override
  String get screensaverBackdropMoonfin => 'Moonfin';

  @override
  String get screensaverBackdropCalm => 'Rahulik';

  @override
  String get screensaverBackdropNeonPulse => 'Neoonpulss';

  @override
  String get screensaverBackdropAurora => 'Virmalised';

  @override
  String get screensaverAdditionalComponent => 'Lisakomponent';

  @override
  String get screensaverComponentMoonfinLogo => 'Moonfini logo';

  @override
  String get screensaverComponentRunner => 'Jooksja';

  @override
  String get screensaverComponentMovement => 'Elemendi liikumine';

  @override
  String get screensaverComponentPosition => 'Elemendi asukoht';

  @override
  String get screensaverComponentSize => 'Elemendi suurus';

  @override
  String get screensaverSourceLibrariesDefault => 'Kõik (vaikeväärtus)';

  @override
  String get rottenTomatoesCritics => 'Rotten Tomatoes (kriitikud)';

  @override
  String get rottenTomatoesAudience => 'Rotten Tomatoes (vaatajaskond)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'Metakriitiline';

  @override
  String get metacriticUser => 'Metacritic (kasutaja)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'Postkastd';

  @override
  String get myAnimeList => 'MinuAnimeList';

  @override
  String get aniList => 'AniList';

  @override
  String get communityRating => 'Kogukonna hinnang';

  @override
  String get ratings => 'Hinnangud';

  @override
  String get additionalRatings => 'Täiendavad hinnangud';

  @override
  String get mdblistWatchingNow => 'Vaadatakse teenuses MDBList';

  @override
  String watchingNowWatchersCount(int count) {
    return 'Vaatajaid: $count';
  }

  @override
  String watchingNowLiveSummary(String users, String movies, String shows) {
    return 'Praegu vaatajaid: $users · filme: $movies · sarju: $shows';
  }

  @override
  String watchingNowLiveSummaryToday(
    String users,
    String movies,
    String shows,
  ) {
    return 'Täna vaatajaid: $users · filme: $movies · sarju: $shows';
  }

  @override
  String get showMdbListAndTmdbRatings => 'Kuva MDBList ja TMDB reitingud';

  @override
  String get ratingLabels => 'Reitingusildid';

  @override
  String get showLabelsNextToIcons => 'Kuva sildid hinnanguikoonide kõrval';

  @override
  String get ratingBadges => 'Reitingumärgid';

  @override
  String get showDecorativeBadges =>
      'Kuvage hinnangute taga dekoratiivsed märgid';

  @override
  String get episodeRatings => 'Episoodide hinnangud';

  @override
  String get showRatingsOnEpisodes => 'Kuva üksikute osade hinnangud';

  @override
  String get ratingSources => 'Hinnanguallikad';

  @override
  String get ratingSourcesDescription =>
      'Lubage ja korraldage ümber kogu rakenduses kuvatavad reitinguallikad';

  @override
  String get pluginDetected => 'Tuvastati plugin';

  @override
  String get pluginNotDetected => 'Pluginat ei tuvastatud';

  @override
  String get pluginNotDetectedDescription =>
      'Serveri pistikprogrammi ei tuvastata praegu. Kohalikud seaded kasutavad endiselt oma salvestatud väärtusi või sisseehitatud vaikeseadeid.';

  @override
  String get moonbaseAddress => 'Moonbase\'i aadress';

  @override
  String get pluginConnected => 'Ühendatud';

  @override
  String pluginConnectedVersion(String version) {
    return 'Ühendatud, versioon $version';
  }

  @override
  String get pluginSyncOn => 'Sünkroonimine sees';

  @override
  String get pluginSyncOff => 'Sünkroonimine väljas';

  @override
  String get syncProfileDescription =>
      'See seade sünkroonitakse valitud profiiliga, kuni valid teise.';

  @override
  String get profileAppliesEverywhere => 'Kehtib kõikjal';

  @override
  String get profileOverridesGlobal => 'Asendab üldseaded';

  @override
  String get profileThisDevice => 'See seade';

  @override
  String get profileLoad => 'Laadi';

  @override
  String get profileLoadSubtitle => 'Serverist sellesse seadmesse';

  @override
  String get profileSaveSubtitle => 'Sellest seadmest serverisse';

  @override
  String resetNamedProfile(String profile) {
    return 'Lähtesta profiil: $profile';
  }

  @override
  String get recentRequests => 'Viimased taotlused';

  @override
  String get recentlyAdded => 'Hiljuti lisatud';

  @override
  String get trending => 'Trendikas';

  @override
  String get popularMovies => 'Populaarsed filmid';

  @override
  String get movieGenres => 'Filmižanrid';

  @override
  String get upcomingMovies => 'Tulevased filmid';

  @override
  String get studios => 'Stuudiod';

  @override
  String get popularSeries => 'Populaarne sari';

  @override
  String get seriesGenres => 'Sarja žanrid';

  @override
  String get upcomingSeries => 'Tulevane seeria';

  @override
  String get networks => 'Võrgud';

  @override
  String get tags => 'Sildid';

  @override
  String get genresAndTags => 'Žanrid ja Sildid';

  @override
  String get seerrDiscoveryRows => 'Seerri avastamisread';

  @override
  String get seerrDiscoverSliders => 'Seerr: Avasta-lehe read';

  @override
  String get yourWatchlist => 'Sinu vaatamisnimekiri';

  @override
  String get resetRowsToDefaults => 'Lähtestage read vaikeseadetele';

  @override
  String get enableSeerr => 'Luba Seerr';

  @override
  String get showSeerrInNavigation =>
      'Kuva Seerr navigeerimisribal (nõuab serveri pluginat)';

  @override
  String get seerrUnavailable =>
      'Pole saadaval, kuna serveri pistikprogrammi Seerr tugi on keelatud.';

  @override
  String get nsfwFilter => 'NSFW filter';

  @override
  String get hideAdultContent =>
      'Peida tulemustes täiskasvanutele mõeldud sisu';

  @override
  String get showMissingCollectionItems => 'Kuva kogust puuduvad üksused';

  @override
  String get showMissingCollectionItemsDesc =>
      'Kaasa puuduvad üksused kogude lehtedel';

  @override
  String get showSeerrAvailabilityBadges => 'Kuva teenuse Seerr saadavusmärgid';

  @override
  String get showSeerrAvailabilityBadgesDescription =>
      'Kuva teenuse Seerr olekut plakatitel ja hooaegadel kogu rakenduses';

  @override
  String get seerrBadgeStyle => 'Märgi stiil';

  @override
  String get seerrBadgeStyleDescription =>
      'Märk asetab Seerri täpi nurka. Bänner näitab olekut plakati ülaservas.';

  @override
  String get seerrBadgeStyleBadge => 'Märk';

  @override
  String get seerrNotificationsSection => 'Teavitused';

  @override
  String get seerrNotifyNewRequestsTitle => 'Uute taotluste teavitused';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'Teavita mind, kui keegi esitab taotluse';

  @override
  String get seerrNotifyLibraryAddedTitle => 'Taotluste uuendused';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'Heaks kiidetud, tagasi lükatud ja kogusse lisatud';

  @override
  String get seerrNotifyIssuesTitle => 'Probleemide uuendused';

  @override
  String get seerrNotifyIssuesSubtitle =>
      'Uued probleemid, vastused ja lahendused';

  @override
  String get seerrNotifyNewMediaTitle => 'Uue meedia lisamine';

  @override
  String get seerrNotifyNewMediaSubtitle =>
      'Kõik uus, mis serveri teeki lisatakse';

  @override
  String get seerrTestNotification => 'Saada testteavitus';

  @override
  String get seerrTestNotificationDesc =>
      'Kontrolli tõuketeatiste kohaletoimetamist rakenduses ja taustal';

  @override
  String seerrTestNotificationSentBody(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString seadmesse',
      one: '1 seadmesse',
    );
    return 'Edastatud $_temp0.';
  }

  @override
  String get seerrTestNotificationPushDisabled =>
      'Rakendusesisene teavitus saadeti. Serveri tõuketeavitused pole lubatud.';

  @override
  String get seerrTestNotificationFailed =>
      'Testteavituse saatmine ebaõnnestus';

  @override
  String get seerrPushServerStatus => 'Serveri tõuketeatised';

  @override
  String get seerrPushDeviceStatus => 'Seadme tõuketeatised';

  @override
  String get seerrPushDeviceRegistered => 'Registreeritud';

  @override
  String get seerrPushDeviceNotRegistered => 'Pole registreeritud';

  @override
  String get notificationsTitle => 'Teavitused';

  @override
  String get notificationsSettingsSubtitle =>
      'Serveri teated, vaikne aeg ja ajalugu';

  @override
  String get notificationsSeerrLink =>
      'Vali, milliseid teateid taotluste, probleemide ja teegi kohta saad';

  @override
  String get notificationsLibrarySection => 'Meediakogu';

  @override
  String get notificationsNewEpisodes => 'Uued episoodid';

  @override
  String get notificationsNewEpisodesDescription =>
      'Filmide kohta saadetakse teavitus alati. Sarjad, mida vaatad, on need, mille oled lemmikutesse lisanud või mille vaatamist oled alustanud.';

  @override
  String get notificationsNewEpisodesAll => 'Kõik sarjad';

  @override
  String get notificationsNewEpisodesWatching => 'Ainult sarjad, mida vaatan';

  @override
  String get notificationsRecordings => 'Salvestised';

  @override
  String get notificationsRecordingsSubtitle =>
      'Kui ajastatud salvestamine lõpeb või ebaõnnestub';

  @override
  String get notificationsOtherSection => 'muud';

  @override
  String get quietHours => 'Vaikne aeg';

  @override
  String get quietHoursSubtitle =>
      'Hoia telefoniteated ootel ja saada vaikse aja lõppedes üks kokkuvõte';

  @override
  String get quietHoursStart => 'Algab';

  @override
  String get quietHoursEnd => 'Lõpeb';

  @override
  String get notificationHistory => 'Teavituste ajalugu';

  @override
  String notificationHistoryUnread(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString lugemata',
      one: '1 lugemata',
      zero: 'Lugemata teateid pole',
    );
    return '$_temp0';
  }

  @override
  String get notificationHistoryEmpty => 'Teavitusi veel pole';

  @override
  String testNotificationSent(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString seadmesse',
      one: '1 seadmesse',
    );
    return 'Saadetud $_temp0.';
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
      other: '$countString seadet pole enam registreeritud ja need eemaldati.',
      one: '1 seade pole enam registreeritud ja see eemaldati.',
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
      other: '$countString seadmega ei saadud ühendust.',
      one: '1 seadmega ei saadud ühendust.',
    );
    return '$_temp0';
  }

  @override
  String get testNotificationNoDevices =>
      'Rakendusesisene teavitus saadeti. Ühtegi seadet pole tõuketeavituste jaoks registreeritud.';

  @override
  String get notificationChannelGeneral => 'Üldine';

  @override
  String get notificationChannelRequests => 'Uued taotlused';

  @override
  String get notificationChannelRequestUpdates => 'Taotluste uuendused';

  @override
  String get notificationChannelIssues => 'Probleemid';

  @override
  String get notificationChannelNewMedia => 'Uus meedia';

  @override
  String get notificationChannelReminders => 'Meeldetuletused';

  @override
  String get notificationChannelMessages => 'Serveri sõnumid';

  @override
  String get notificationChannelWatchParty => 'Ühisvaatamised';

  @override
  String get notificationChannelRecordings => 'Salvestised';

  @override
  String loggedInAs(String username) {
    return 'Sisse logitud kui: $username';
  }

  @override
  String get discoverRows => 'Seerri avastamisleht';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Lubage read, mida soovite Seerri avalehel näha. Lohistage ümberjärjestamiseks. Kohandatud järjestus sünkroonitakse Moonbase\'iga.';

  @override
  String get discoverRowsDescription =>
      'Lubage read, mida soovite Seerri avalehel näha. Lohistage ümberjärjestamiseks. Kohandatud järjestus sünkroonitakse Moonbase\'iga.';

  @override
  String get enabled => 'Lubatud';

  @override
  String get hidden => 'Peidetud';

  @override
  String get aboutTitle => 'Umbes';

  @override
  String versionValue(String version) {
    return 'Versioon $version';
  }

  @override
  String get openSourceLicenses => 'Avatud lähtekoodiga litsentsid';

  @override
  String get sourceCode => 'Lähtekood';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'Otsige värskendusi kohe';

  @override
  String get checksLatestDesktopRelease =>
      'Kontrollib selle platvormi uusimat töölauaversiooni';

  @override
  String get youAreUpToDate => 'Olete kursis.';

  @override
  String get couldNotCheckForUpdates =>
      'Värskendusi ei saanud praegu kontrollida.';

  @override
  String get noCompatibleUpdate =>
      'Selle platvormi jaoks ei leitud ühilduvat värskenduspaketti.';

  @override
  String get updateChecksNotSupported =>
      'Sellel platvormil värskenduste kontrollimist ei toetata.';

  @override
  String get updateNotificationsDisabled =>
      'Värskenduste märguanded on keelatud.';

  @override
  String get pleaseWaitBeforeChecking =>
      'Palun oodake enne uuesti kontrollimist.';

  @override
  String get latestUpdateAlreadyShown => 'Viimane värskendus on juba näidatud.';

  @override
  String get updateAvailable => 'Värskendus saadaval.';

  @override
  String updateAvailableVersion(String version) {
    return 'Värskendus on saadaval: v$version';
  }

  @override
  String get updateNotifications => 'Teavituste värskendamine';

  @override
  String get showWhenUpdatesAvailable => 'Näita, kui värskendused on saadaval';

  @override
  String updateAvailableTitle(String version) {
    return 'v$version Saadaval';
  }

  @override
  String get readReleaseNotes => 'Lugege väljalaskemärkmeid';

  @override
  String get downloadingUpdate => 'Värskenduse allalaadimine...';

  @override
  String get updateDownloadFailed =>
      'Värskenduse allalaadimine ebaõnnestus. Palun proovi uuesti.';

  @override
  String get openReleasesPage => 'Avage väljaannete leht';

  @override
  String get navigation => 'Navigeerimine';

  @override
  String get watchedIndicatorsBackdrops => 'Vaadatud indikaatorid, taustad';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'Fookuse värv, vaadatud indikaatorid, taustad';

  @override
  String get navbarStyleToolbarAppearance =>
      'Navibari stiil, tööriistariba nupud, välimus';

  @override
  String get featuredContentAppearance => 'Esiletõstetud sisu, välimus';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'Pildipuhvri piirang';

  @override
  String get clearImageCache => 'Tühjenda pildipuhver';

  @override
  String get imageCacheCleared => 'Pildipuhver tühjendatud';

  @override
  String get clear => 'Tühjenda';

  @override
  String get browse => 'Sirvige';

  @override
  String get noResults => 'Tulemusi pole';

  @override
  String get seerrAvailableStatus => 'Saadaval';

  @override
  String get seerrRequestedStatus => 'Soovitud';

  @override
  String get seerrDownloading => 'Allalaadimine';

  @override
  String seerrDownloadingSize(String done, String total) {
    return 'Allalaadimine · $done / $total';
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
    return 'Allalaadimine · $percent%';
  }

  @override
  String get seerrImportingStatus => 'Importimine';

  @override
  String get seerrWaitingForImport => 'Alla laaditud, ootab importimist';

  @override
  String get seerrDownloadStalled => 'Seiskunud';

  @override
  String get seerrDownloadFailed => 'Allalaadimine nurjus';

  @override
  String get seerrImportBlocked => 'Import blokeeritud';

  @override
  String get seerrNotFoundYet => 'Pole veel leitud';

  @override
  String get seerrSearchingIndexers => 'Otsitakse indekseerijatest';

  @override
  String seerrNotFoundYetSearched(String when) {
    return 'Pole veel leitud · otsitud $when';
  }

  @override
  String get seerrNotAvailableYet => 'Pole veel saadaval';

  @override
  String seerrAvailableOn(String date) {
    return 'Saadaval: $date';
  }

  @override
  String seerrNextEpisodeOn(String date) {
    return 'Järgmine episood: $date';
  }

  @override
  String get seerrGetDifferentRelease => 'Hangi teine väljalase';

  @override
  String seerrGetDifferentReleaseConfirm(String service, String release) {
    return '$service eemaldab väljalaske $release allalaadimiskliendist, blokeerib selle, et seda uuesti alla ei laaditaks, ning otsib teist väljalaset.';
  }

  @override
  String seerrGetDifferentReleaseDone(String service) {
    return 'Eemaldatud. $service otsib teist väljalaset.';
  }

  @override
  String get seerrGetDifferentReleaseFailed =>
      'Allalaadimist ei õnnestunud eemaldada';

  @override
  String itemsCount(int count) {
    return '$count Üksused';
  }

  @override
  String get seerrSettings => 'Seerri seaded';

  @override
  String get requestMore => 'Küsi lisa';

  @override
  String get requestMore4k => 'Taotle veel (4K)';

  @override
  String get request => 'Taotlus';

  @override
  String get request4k => 'Taotle (4K)';

  @override
  String get requested4k => '4K taotletud';

  @override
  String get cancelRequest => 'Tühista taotlus';

  @override
  String get cancelRequest4k => 'Tühista 4K-taotlus';

  @override
  String get playInMoonfin => 'Mängi Moonfinis';

  @override
  String get requestedByLabel => 'Taotleja';

  @override
  String requestedByName(String name) {
    return 'Taotleja $name';
  }

  @override
  String get manageRequests => 'Halda taotlusi';

  @override
  String get watchlist => 'Vaatamisnimekiri';

  @override
  String get onWatchlist => 'Vaatamisnimekirjas';

  @override
  String get approve => 'Kinnita';

  @override
  String get declineAction => 'Keeldumine';

  @override
  String get similar => 'Sarnased';

  @override
  String get recommendations => 'Soovitused';

  @override
  String cancelRequestForTitle(String title) {
    return 'Kas tühistada \"$title\" taotlus?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return 'Kas tühistada $count päringud \"$title\"?';
  }

  @override
  String get keep => 'Hoidke';

  @override
  String get removeRequest => 'Eemalda taotlus';

  @override
  String removeFailedRequestForTitle(String title) {
    return 'Sinu ebaõnnestunud taotlus („$title”) kustutatakse. Saad seda hiljem uuesti taotleda.';
  }

  @override
  String get removeFailedRequestRefused =>
      'Taotlust ei eemaldatud. Seda prooviti uuesti või osa sellest jõudis juba kohale.';

  @override
  String removeOthersFailedRequestForTitle(String title, String name) {
    return 'Kasutaja $name ebaõnnestunud taotlus („$title”) kustutatakse. Ta saab seda hiljem uuesti taotleda.';
  }

  @override
  String get removeFailedRequestError =>
      'Taotlust ei õnnestunud eemaldada. Proovi uuesti.';

  @override
  String get itemNotFoundInLibrary => 'Üksust ei leitud teie Moonfini teegist';

  @override
  String get errorSearchingLibrary => 'Viga raamatukogu otsimisel';

  @override
  String budgetAmount(String amount) {
    return 'Eelarve: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'Tulu: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return 'Taotlus $type';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Taotle 4K-s: $type';
  }

  @override
  String get submitRequest => 'Esitage taotlus';

  @override
  String get allSeasons => 'Kõik aastaajad';

  @override
  String get seerrSeriesContinuing =>
      'Sari jätkub · Tulevasi hooaegu saab taotleda';

  @override
  String get seerrSeriesMatchDescription =>
      'Me ei suutnud seda sarja automaatselt sobitada. Vali altpoolt õige.';

  @override
  String get seerrSeriesNoMatch =>
      'Me ei leidnud sellele sarjale vastet, seega ei saa seda taotleda.';

  @override
  String get seerrSeriesMatchFailed =>
      'Sonarr ei leidnud sellele sarjale vastet või polnud kättesaadav. Proovi uuesti või kontrolli sarja teenuses Seerr.';

  @override
  String get advancedOptions => 'Täpsemad suvandid';

  @override
  String get noServiceServersConfigured =>
      'Ühtegi teenindusserverit pole konfigureeritud';

  @override
  String get server => 'Server';

  @override
  String get qualityProfile => 'Kvaliteediprofiil';

  @override
  String get rootFolder => 'Juurkaust';

  @override
  String get showMore => 'Näita rohkem';

  @override
  String get appearances => 'Esinemised';

  @override
  String get crewSection => 'Meeskond';

  @override
  String get noRequests => 'Taotlusi pole';

  @override
  String get pendingStatus => 'Ootel';

  @override
  String get declinedStatus => 'Keeldutud';

  @override
  String get partiallyAvailable => 'Osaliselt saadaval';

  @override
  String get downloadingStatus => 'Allalaadimine';

  @override
  String get approvedStatus => 'Kinnitatud';

  @override
  String get notRequestedStatus => 'Pole nõutud';

  @override
  String get blocklistedStatus => 'Blokeeritud nimekirjas';

  @override
  String get deletedStatus => 'Kustutatud';

  @override
  String get failedStatus => 'Ebaõnnestus';

  @override
  String get processingStatus => 'Töötlemisel';

  @override
  String modifiedByName(String name) {
    return 'Muutja: $name';
  }

  @override
  String get completedStatus => 'Lõpetatud';

  @override
  String get requestErrorDuplicate => 'Seda pealkirja on juba taotletud';

  @override
  String get requestErrorQuota => 'Taotluste limiit on täis';

  @override
  String get requestErrorBlocklisted => 'See pealkiri on blokeerimisnimekirjas';

  @override
  String get requestErrorNoSeasons => 'Rohkem taotletavaid hooaegu pole';

  @override
  String get requestErrorPermission => 'Sul pole õigust seda taotlust esitada';

  @override
  String get seerrRequestsTitle => 'Taotlused';

  @override
  String get seerrIssuesTitle => 'Probleemid';

  @override
  String get sortNewest => 'Uusimad';

  @override
  String get sortLastModified => 'Viimati muudetud';

  @override
  String get noIssues => 'Probleeme pole';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return 'Jäänud $remaining/$limit filmitaotlust';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return 'Jäänud $remaining/$limit hooajataotlust';
  }

  @override
  String partOfCollectionName(String name) {
    return 'Kuulub kollektsiooni: $name';
  }

  @override
  String get viewCollection => 'Vaata kollektsiooni';

  @override
  String get requestCollection => 'Taotle kollektsiooni';

  @override
  String requestMoviesCount(int count) {
    return 'Taotle $count filmi';
  }

  @override
  String requestingProgress(int current, int total) {
    return 'Taotlemine $current/$total...';
  }

  @override
  String requestedMoviesCount(int count) {
    return 'Taotletud $count filmi';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return 'Taotletud $ok/$total filmi';
  }

  @override
  String get reportIssue => 'Teata probleemist';

  @override
  String get issueTypeVideo => 'Video';

  @override
  String get issueTypeAudio => 'Heli';

  @override
  String get issueTypeMetadata => 'Andmed või kujundus';

  @override
  String get issueTypeVersion => 'Vale versioon või väljaanne';

  @override
  String get issueDetailsOptional => 'Üksikasjad (valikuline)';

  @override
  String get issueDetailsRequiredHint =>
      'Kirjelda probleemi, et sellest kategoorias „Muu” teatada.';

  @override
  String issueDetailsTooLong(int max) {
    return 'Kasuta kuni $max tähemärki.';
  }

  @override
  String get issueReportPrivate =>
      'Sinu teadet näevad ainult sina ja administraatorid.';

  @override
  String get issueReportSharedWithTracker =>
      'Sinu teadet näevad Silos ainult sina ja administraatorid. See saadetakse koos sinu nimega ka administraatorite kasutatavasse probleemihaldurisse.';

  @override
  String get issueReported => 'Probleemist teatatud';

  @override
  String get issueStatusDismissed => 'Tagasi lükatud';

  @override
  String issueReportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count teadet',
      one: '1 teade',
    );
    return '$_temp0';
  }

  @override
  String reportedByNameAndOthers(String name, int count) {
    return 'Teatajad: $name ja veel $count';
  }

  @override
  String get issueCommentSharedWithTracker =>
      'Kommentaarid saadetakse ka sinu serveri administraatorite kasutatavasse probleemihaldurisse.';

  @override
  String get withdrawIssueAction => 'Võta probleemiteade tagasi';

  @override
  String get withdrawIssueConfirm =>
      'Kas võtta see probleemiteade tagasi? Sinu raport ja kommentaarid kustutatakse.';

  @override
  String get deleteSiloIssueConfirm =>
      'Kas kustutada see probleemiteade? Selle raportid ja ajajoon kustutatakse. Koopia probleemijälgijas jääb alles.';

  @override
  String get issueReportDisabled =>
      'Probleemidest teatamine on selles serveris välja lülitatud.';

  @override
  String get issueReportUnavailable => 'See teos pole sulle enam saadaval.';

  @override
  String get issueReportQuota =>
      'Sul on liiga palju lahendamata probleeme. Saad uutest teatada, kui mõned neist on lahendatud.';

  @override
  String get issueReportLater =>
      'Praegu ei saa rohkem probleemidest teatada. Proovi hiljem uuesti.';

  @override
  String get issueReportFailed =>
      'Sellest probleemist ei õnnestunud teatada. Proovi uuesti.';

  @override
  String get issueActionFailed =>
      'Seda teadet ei õnnestunud uuendada. Proovi uuesti.';

  @override
  String get whatsWrong => 'Mis on valesti?';

  @override
  String get allEpisodes => 'Kõik episoodid';

  @override
  String get episode => 'Episood';

  @override
  String get openStatus => 'Avatud';

  @override
  String get resolvedStatus => 'Lahendatud';

  @override
  String get resolveAction => 'Märgi lahendatuks';

  @override
  String get reopenAction => 'Ava uuesti';

  @override
  String reportedByName(String name) {
    return 'Teataja: $name';
  }

  @override
  String commentsCount(int count) {
    return '$count kommentaari';
  }

  @override
  String get addComment => 'Lisa kommentaar';

  @override
  String get deleteIssueConfirm => 'Kas kustutada see probleem?';

  @override
  String get submitReport => 'Esita teade';

  @override
  String get tmdbScore => 'TMDB skoor';

  @override
  String get releaseDateLabel => 'Väljalaske kuupäev';

  @override
  String get firstAirDateLabel => 'Esimene eetri kuupäev';

  @override
  String get revenueLabel => 'Tulu';

  @override
  String get runtimeLabel => 'Kestus';

  @override
  String get budgetLabel => 'Eelarve';

  @override
  String get originalLanguageLabel => 'Algkeel';

  @override
  String get seasonsLabel => 'Hooajad';

  @override
  String get episodesLabel => 'Episoodid';

  @override
  String get access => 'Juurdepääs';

  @override
  String get add => 'Lisa';

  @override
  String get address => 'Aadress';

  @override
  String get analytics => 'Analüütika';

  @override
  String get catalog => 'Kataloog';

  @override
  String get content => 'Sisu';

  @override
  String get copy => 'Kopeeri';

  @override
  String get create => 'Loo';

  @override
  String get disable => 'Keela';

  @override
  String get done => 'Valmis';

  @override
  String get edit => 'Muuda';

  @override
  String get encoding => 'Kodeerimine';

  @override
  String get error => 'Viga';

  @override
  String get forward => 'Edasi';

  @override
  String get general => 'Üldine';

  @override
  String get go => 'Mine';

  @override
  String get install => 'Installige';

  @override
  String get installed => 'Paigaldatud';

  @override
  String get interval => 'Intervall';

  @override
  String get name => 'Nimi';

  @override
  String get networking => 'Võrgustiku loomine';

  @override
  String get next => 'Järgmine';

  @override
  String get path => 'Tee';

  @override
  String get paused => 'Peatatud';

  @override
  String get permissions => 'load';

  @override
  String get processing => 'Töötlemine';

  @override
  String get profile => 'Profiil';

  @override
  String get provider => 'Pakkuja';

  @override
  String get refresh => 'Värskenda';

  @override
  String get remote => 'Kaugjuhtimispult';

  @override
  String get rename => 'Nimeta ümber';

  @override
  String get revoke => 'Tühista';

  @override
  String get role => 'Roll';

  @override
  String get root => 'Juur';

  @override
  String get run => 'Jookse';

  @override
  String get search => 'Otsi';

  @override
  String get select => 'Valige';

  @override
  String get send => 'Saada';

  @override
  String get sessions => 'Seansid';

  @override
  String get set => 'Määra';

  @override
  String get status => 'Olek';

  @override
  String get stop => 'Peata';

  @override
  String get streaming => 'Voogesitus';

  @override
  String get time => 'Aeg';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'Desinstalli';

  @override
  String get up => 'Üles';

  @override
  String get update => 'Värskenda';

  @override
  String get upload => 'Laadi üles';

  @override
  String get unmute => 'Tühista vaigistus';

  @override
  String get mute => 'Vaigista';

  @override
  String get branding => 'Bränding';

  @override
  String get adminDrawerDashboard => 'Armatuurlaud';

  @override
  String get adminDrawerAnalytics => 'Analüütika';

  @override
  String get adminDrawerSettings => 'Seaded';

  @override
  String get adminDrawerBranding => 'Bränding';

  @override
  String get adminDrawerUsers => 'Kasutajad';

  @override
  String get adminDrawerLibraries => 'Meediakogud';

  @override
  String get adminDrawerDisplay => 'Kuva';

  @override
  String get adminDrawerMetadata => 'Metaandmed';

  @override
  String get adminDrawerNfo => 'NFO seaded';

  @override
  String get adminDrawerTranscoding => 'Ümberkodeerimine';

  @override
  String get adminDrawerResume => 'Jätka';

  @override
  String get adminDrawerStreaming => 'Voogesitus';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'Seadmed';

  @override
  String get adminDrawerActivity => 'Tegevus';

  @override
  String get adminDrawerNetworking => 'Võrgustiku loomine';

  @override
  String get adminDrawerApiKeys => 'API võtmed';

  @override
  String get adminDrawerBackups => 'Varukoopiad';

  @override
  String get adminDrawerLogs => 'Palgid';

  @override
  String get adminDrawerScheduledTasks => 'Plaanitud ülesanded';

  @override
  String get adminDrawerPlugins => 'Pluginad';

  @override
  String get adminDrawerRepositories => 'Hoidlad';

  @override
  String get adminDrawerLiveTv => 'Otse-TV';

  @override
  String get adminExitTooltip => 'Välju administraatorist';

  @override
  String get adminPremiereNoteLiveTv =>
      'Otse-TV vajab Emby Premiere\'i. Ilma selleta ei impordi server kanaleid ega salvesta midagi.';

  @override
  String get adminPremiereNoteBackups =>
      'Backup & Restore vajab pärast prooviperioodi lõppu Emby Premiere\'i.';

  @override
  String get adminGeneralRunAtStartup => 'Käivita server süsteemi käivitamisel';

  @override
  String get adminGeneralLaunchWebApp =>
      'Ava veebirakendus brauseris, kui server käivitub';

  @override
  String get adminGeneralBannerText => 'Avalehe bänneri tekst';

  @override
  String get adminGeneralBannerTextHelp =>
      'Kuvatakse kõigile kasutajatele nende avalehel';

  @override
  String get adminGeneralSectionMaintenance => 'Hooldusrežiim';

  @override
  String get adminGeneralMaintenanceMode => 'Lülita server hooldusrežiimi';

  @override
  String get adminGeneralMaintenanceModeHelp =>
      'Kasutajad näevad ainult hooldusteadet.';

  @override
  String get adminGeneralMaintenanceMessage => 'Hooldusteade';

  @override
  String get adminGeneralMaintenanceMessageHelp =>
      'Jäta tühjaks, et kuvada üldine teade iga kasutaja keeles.';

  @override
  String get adminGeneralSectionUpdates => 'Automaatsed uuendused';

  @override
  String get adminGeneralAutoUpdate => 'Uuenda serverit automaatselt';

  @override
  String get adminGeneralAutoRestart =>
      'Taaskäivita uuenduste rakendamiseks automaatselt';

  @override
  String get adminGeneralAutoRestartHelp =>
      'Server taaskäivitub ainult siis, kui ükski kasutaja pole aktiivne.';

  @override
  String adminTaskTriggerSystemEvent(String event) {
    return 'Pärast süsteemisündmust ($event)';
  }

  @override
  String get adminPluginNeedsPremiere =>
      'Vajab pärast 14-päevast tasuta prooviperioodi Emby Premiere\'i';

  @override
  String get adminEmbyBackupsHelp =>
      'Emby teeb varukoopiaid pistikprogrammi Backup & Restore kaudu.';

  @override
  String get adminEmbyBackupsNoPlugin =>
      'Pistikprogramm Backup & Restore pole paigaldatud. Serveri varundamiseks paigalda see pistikprogrammide kataloogist.';

  @override
  String get adminEmbyBackupNow => 'Varunda kohe';

  @override
  String get adminEmbyFullBackup => 'Täisvarukoopia';

  @override
  String get adminEmbyLightBackups => 'Andmebaasi varukoopiad';

  @override
  String adminEmbyBackupServerVersion(String version) {
    return 'Emby $version';
  }

  @override
  String adminEmbyRestoreConfirm(String name) {
    return 'Kas taastada varukoopia $name? See asendab selle serveri teegid, seaded, kasutajad ja paroolid ning töö lõppedes lülitub server välja. Võib juhtuda, et pead selle ise uuesti käivitama.';
  }

  @override
  String get adminEmbyRestoreServerId => 'Taasta serveri ID';

  @override
  String get adminEmbyRestoreServerIdHelp =>
      'Lülita see välja, kui taastad sama varukoopia rohkem kui ühele serverile.';

  @override
  String get adminEmbyRestoreShuttingDown =>
      'Taastamine on lõppenud ja server lülitub välja. Kui see ise ei taaskäivitu, käivita see uuesti.';

  @override
  String get adminHiddenRemotely =>
      'Peida kaugühenduse korral sisselogimisekraanidelt';

  @override
  String get adminHiddenFromUnusedDevices =>
      'Peida sisselogimisekraanidelt seadmetes, kuhu kasutaja pole varem sisse loginud';

  @override
  String get adminSimultaneousStreamLimitHelp =>
      'Piirab, mitut videot see kasutaja korraga esitada saab.';

  @override
  String get adminUnlimited => 'Piiramatu';

  @override
  String get adminAutoRemoteQuality =>
      'Automaatne kaugühenduse kvaliteet (Mbps)';

  @override
  String get adminAutoRemoteQualityHelp =>
      'Kasutatakse kaugühendusel, kui mängija on määratud automaatsele kvaliteedile. Automaatseks tuvastamiseks jäta tühjaks.';

  @override
  String get adminAllowCameraUpload => 'Luba kaamera üleslaadimine';

  @override
  String get adminAllowSubtitleDownloading => 'Luba subtiitrite allalaadimine';

  @override
  String get adminAllowMediaConversion => 'Luba meedia teisendamine';

  @override
  String get adminAllowSyncTranscoding =>
      'Luba allalaadimised, mis vajavad ümberkodeerimist';

  @override
  String get adminAllowSharingPersonalItems =>
      'Luba esitusloendite jagamine teiste kasutajatega';

  @override
  String get adminAllowPreferenceAccess =>
      'Luba oma parooli ja profiilipildi muutmine';

  @override
  String get adminTagMode => 'Sildirežiim';

  @override
  String get adminEmbyConnect => 'Emby Ühendage';

  @override
  String get adminEmbyConnectUser =>
      'Emby Connecti kasutajanimi või e-posti aadress';

  @override
  String get adminEmbyConnectHelp =>
      'Võimaldab sellel kasutajal mis tahes Emby rakendusest sisse logida ilma serveri aadressi teadmata.';

  @override
  String get adminEmbyConnectLink => 'Seo';

  @override
  String get adminEmbyConnectUnlink => 'Eemalda seos';

  @override
  String get adminEmbyConnectLinked => 'Seotud teenusega Emby Connect';

  @override
  String get adminEmbyConnectPending =>
      'Kutse saadetud. Konto seotakse, kui kasutaja selle vastu võtab.';

  @override
  String get adminEmbyConnectUnlinked => 'Emby Connecti seos eemaldati';

  @override
  String get adminEmbyConnectNotFound =>
      'Selle kasutajanime või e-posti aadressiga Emby Connecti kontot ei leitud.';

  @override
  String get adminLibImportPlaylists => 'Impordi esitusloendifailid';

  @override
  String get adminLibExcludeFromSearch => 'Jäta üldotsingust välja';

  @override
  String get adminLibForcedSubtitlesOnly => 'Laadi alla ainult sundsubtiitrid';

  @override
  String get adminLibImportCollections =>
      'Impordi kogud metaandmete allalaadijatest';

  @override
  String get adminLibThumbnailInterval => 'Eelvaate pisipiltide intervall';

  @override
  String adminLibThumbnailEverySeconds(int count) {
    return 'Iga $count sekundi järel';
  }

  @override
  String get adminLibThumbnailAtChapters => 'Peatükitähiste juures';

  @override
  String get adminLibSaveThumbnailsWithMedia =>
      'Salvesta eelvaate pisipildid meediakaustadesse';

  @override
  String get adminLibrarySectionMarkers => 'Sissejuhatuse tähised';

  @override
  String get adminLibIntroDetection => 'Tuvasta sissejuhatused';

  @override
  String get adminLibIntroDetectionDuringScan =>
      'Tuvasta sissejuhatused teegi skannimise ajal';

  @override
  String get adminProviderEmbyGuide => 'Emby telekava andmed';

  @override
  String get adminLiveTvEmbyGuideSelectLineup =>
      'Vali kanalipakett. Kui ühtegi pole loendis, kontrolli postiindeksit. Kanalipaketid vajavad Emby Premiere\'i.';

  @override
  String get adminLiveTvWakeServer => 'Ärata server salvestamiseks';

  @override
  String get adminDrawerLiveTvChannels => 'Otse-TV kanalid';

  @override
  String get adminPageDescLiveTvChannels =>
      'Lülita kanaleid sisse ja välja ning määra nende järjekord';

  @override
  String get adminLiveTvChannelsEmpty =>
      'Kanaleid pole veel. Need ilmuvad siia, kui tuuner on seadistatud ja server on selle kanalid importinud.';

  @override
  String get adminTranscodingHwaAdvanced => 'Täiustatud';

  @override
  String get adminTranscodingHwaHelp =>
      'Täpsemates seadetes saad riistvarakoodekeid valida ja järjestada.';

  @override
  String get adminTranscodingHwDecoders => 'Eelistatud riistvaradekooderid';

  @override
  String get adminTranscodingHwEncoders => 'Eelistatud riistvarakooderid';

  @override
  String get adminTranscodingTempPathHelp =>
      'Koht, kus ümberkodeerija hoiab oma tööfaile. Serveri andmekausta kasutamiseks jäta tühjaks.';

  @override
  String get adminTranscodingThrottleHelp =>
      'Aeglustab ümberkodeerimist, kui piisavalt andmeid on puhverdatud, et vähendada CPU kasutust.';

  @override
  String get adminTranscodingDownmixHelp =>
      'Suurendab helitugevust heli allamiksimisel. Väärtus 1 säilitab algse helitugevuse.';

  @override
  String get adminTranscodingFontExtraction =>
      'Luba fontide reaalajas ekstraktimine';

  @override
  String get adminTranscodingMaxResolution =>
      'Ümberkodeerimise maksimaalne eraldusvõime';

  @override
  String get adminTranscodingMaxResolutionHelp =>
      'Piirang igale ümberkodeerimisele, olenemata rakenduse küsitud kvaliteedist.';

  @override
  String get adminTranscodingToneMapSoftware =>
      'Toonikaardistus tarkvaralisel ümberkodeerimisel';

  @override
  String get adminTranscodingToneMapHardware =>
      'Toonikaardistus riistvaralisel ümberkodeerimisel';

  @override
  String get adminTranscodingToneMapHelp =>
      'Tagab, et HDR-video ei jääks ümberkodeerimisel tuhmiks ja luitunuks.';

  @override
  String get adminNetworkingLocalAddress => 'Kohalik IP-aadress';

  @override
  String get adminNetworkingLocalAddressHelp =>
      'Kohalik aadress, mille server rakendustele annab. Automaatseks tuvastamiseks jäta tühjaks.';

  @override
  String get adminNetworkingBehindProxy => 'HTTPS-ühendust haldab pöördproksi';

  @override
  String get adminNetworkingExternalDomain => 'Väline domeen';

  @override
  String get adminNetworkingExternalDomainHelp =>
      'Domeen või dünaamiline DNS-nimi kaugühenduste jaoks ilma protokolli ja pordita. Kohandatud sertifikaat vajab seda.';

  @override
  String get adminNetworkingUpnp => 'Luba automaatne pordisuunamine';

  @override
  String get adminNetworkingUpnpHelp =>
      'Üritab UPnP abil avaliku pordi kohalikule pordile suunata. Mõned ruuterid ei toeta seda.';

  @override
  String get adminNetworkingProxyHeaders =>
      'Loe kliendiaadressid puhverserveri päistest';

  @override
  String get adminNetworkingProxyHeadersHelp =>
      'Kasutab iga kliendi aadressi tuvastamiseks päiseid, nagu X-Forwarded-For. Lülita see sisse ainult pöördpuhverserveri taga.';

  @override
  String get adminNetworkingProxyHeadersRemote =>
      'Ainult siis, kui need sisaldavad kaugaadresse';

  @override
  String get adminNetworkingIpv4Only =>
      'Kasuta väljuvate päringute jaoks IPv4-protokolli';

  @override
  String get adminNetworkingIpv4OnlyHelp =>
      'Kui metaandmete pakkujad ja muud teenused pole IPv6 kaudu kättesaadavad.';

  @override
  String get adminOnePerLine => 'Üks rea kohta';

  @override
  String get adminStreamingStreamLimit => 'Samaaegsete videovoogude ülempiir';

  @override
  String get adminStreamingStreamLimitHelp =>
      'Mitu videot saab serveris korraga esitada. 0 tähendab, et piirangut pole.';

  @override
  String get adminSyncJobsConversions => 'Teisendustööd';

  @override
  String get adminSyncJobsDownloads => 'Allalaadimistööd';

  @override
  String get adminSyncJobsEmpty => 'Töid pole';

  @override
  String get adminSyncJobCancel => 'Tühista töö';

  @override
  String adminSyncJobCancelConfirm(String name) {
    return 'Kas tühistada töö $name ja eemaldada see loendist?';
  }

  @override
  String get adminSyncJobConverting => 'Teisendamine';

  @override
  String get adminSyncJobReady => 'Edastamiseks valmis';

  @override
  String get adminSyncJobTransferring => 'Edastamine';

  @override
  String get adminSyncJobCompletedWithError => 'Lõpetatud vigadega';

  @override
  String adminSyncJobItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count üksust',
      one: '1 üksus',
    );
    return '$_temp0';
  }

  @override
  String get adminDrawerDatabase => 'Andmebaas';

  @override
  String get adminPageDescDatabase => 'Vahemälu suurus ja hooldus';

  @override
  String get adminDatabaseWarning =>
      'Need on täpsemad valikud. Jäta need vaikeväärtustele, kui sul pole põhjust neid muuta.';

  @override
  String get adminDatabaseCacheSize => 'Andmebaasi vahemälu suurus (MB)';

  @override
  String get adminDatabaseCacheSizeHelp =>
      'Kui suure osa igast andmebaasifailist server mälus hoiab. Suurem väärtus võib serverit kiirendada. Rakendub pärast taaskäivitamist.';

  @override
  String get adminDatabaseOptimize => 'Optimeeri andmebaasi serveri sulgemisel';

  @override
  String get adminDatabaseOptimizeHelp =>
      'Tavaliselt ei tee see midagi, kuid aeg-ajalt käivitab analüüsi, mis muudab serveri päringud tõhusamaks. Sulgemine võib võtta kauem aega.';

  @override
  String get adminDatabaseAnalysisLimit => 'Analüüsi ridade piirang';

  @override
  String get adminDatabaseAnalysisLimitHelp =>
      'Ligikaudu mitu rida igast indeksist optimeerimisetapp loeb. Rohkem ridu annab parema tulemuse, kuid võib sulgemist aeglustada.';

  @override
  String get adminDatabaseVacuum => 'Tihenda andmebaas järgmisel käivitamisel';

  @override
  String get adminDatabaseVacuumHelp =>
      'Loob andmebaasifaili uuesti, et see võtaks võimalikult vähe ruumi, mis võib jõudlust parandada. Toimingu ajal ei saa serverit kasutada ja edenemist ei kuvata, seega ära sulge seda sunniviisiliselt. Pärast seda käivitust lülitub valik ise välja.';

  @override
  String get adminDrawerCinemaIntros => 'Kinosissejuhatused';

  @override
  String get adminPageDescCinemaIntros =>
      'Treilerid ja sissejuhatused enne taasesitust';

  @override
  String get adminCinemaIntrosPlayBefore => 'Esita sissejuhatusi enne';

  @override
  String get adminCinemaIntrosUpcoming =>
      'Kaasa uute ja tulevaste filmide treilerid';

  @override
  String get adminCinemaIntrosOlder => 'Kaasa vanemate filmide treilerid';

  @override
  String get adminCinemaIntrosLibrary =>
      'Kaasa minu teekides olevate filmide treilerid';

  @override
  String get adminCinemaIntrosLibraryHelp =>
      'Vajab kohalike treilerite seadistamist.';

  @override
  String get adminCinemaIntrosCount => 'Esitatavate treilerite arv';

  @override
  String get adminCinemaIntrosParental => 'Nutikas vanemlik järelevalve';

  @override
  String get adminCinemaIntrosParentalHelp =>
      'Valib ainult selliseid treilereid, mille vanusepiirang on vaadatava sisuga sama või madalam.';

  @override
  String get adminCinemaIntrosUnwatchedOnly =>
      'Esita sissejuhatusi ainult enne vaatamata sisu';

  @override
  String get adminCinemaIntrosSimilarOnly =>
      'Esita ainult vaadatava sisuga sarnaseid treilereid';

  @override
  String get adminCinemaIntrosSimilarOnlyHelp =>
      'Põhineb ühistel žanritel, siltidel, stuudiotel jms.';

  @override
  String get adminCinemaIntrosCustom => 'Kohandatud sissejuhatused';

  @override
  String get adminCinemaIntrosCustomPath => 'Kohandatud sissejuhatuste kaust';

  @override
  String get adminCinemaIntrosCustomPathHelp =>
      'Videote kaust. Üks video valitakse juhuslikult ja esitatakse pärast treilereid.';

  @override
  String get adminCinemaIntrosCodecPath => 'Koodeki sissejuhatuste kaust';

  @override
  String get adminCinemaIntrosCodecPathHelp =>
      'Videote kaust. Enne põhifilmi esitatakse video, mille failinimi vastab videokoodekile, helikoodekile, heliprofiilile või sildile.';

  @override
  String get adminDrawerDlna => 'DLNA';

  @override
  String get adminPageDescDlna => '„Esita seadmes” ja DLNA-server';

  @override
  String get adminDlnaPlayTo => 'Luba DLNA „Esita seadmes”';

  @override
  String get adminDlnaPlayToHelp =>
      'Emby leiab sinu võrgust seadmeid ja saab neid kaugjuhtida.';

  @override
  String get adminDlnaServer => 'Luba DLNA-server';

  @override
  String get adminDlnaServerHelp =>
      'Võimaldab serveril meediat DLNA-seadmetesse voogedastada.';

  @override
  String get adminDlnaDefaultUser => 'Vaikekasutaja';

  @override
  String get adminDlnaDefaultUserHelp =>
      'Kelle teeke ühendatud seadmed näevad. Seadmeprofiil saab selle alistada.';

  @override
  String get adminDlnaDebugLog => 'Luba DLNA-silumislogimine';

  @override
  String get adminDlnaDebugLogHelp =>
      'Loob suuri logifaile. Lülita see sisse ainult tõrkeotsingu ajal.';

  @override
  String get adminDrawerCameraUpload => 'Kaamera üleslaadimine';

  @override
  String get adminPageDescCameraUpload => 'Kuhu telefonide fotod salvestatakse';

  @override
  String get adminCameraUploadPath => 'Kaamera üleslaadimise kaust';

  @override
  String get adminCameraUploadPathHelp =>
      'Vaikekausta kasutamiseks jäta väli tühjaks. Kohandatud kaust tuleb lisada ka teegina.';

  @override
  String get adminCameraUploadSubfolders => 'Loo iga seadme jaoks alamkaust';

  @override
  String get adminDrawerConversions => 'Teisendused';

  @override
  String get adminPageDescConversions => 'Teisendatud meedia ja allalaadimised';

  @override
  String get adminConversionsTempPath => 'Ajutiste failide kaust';

  @override
  String get adminConversionsTempPathHelp =>
      'Kus meediat teisendamise ajal hoitakse.';

  @override
  String get adminConversionsFullSpeed => 'Teisenda täiskiirusel';

  @override
  String get adminConversionsFullSpeedHelp =>
      'Koormuse madalana hoidmiseks toimuvad teisendused vaikimisi aeglaselt.';

  @override
  String get adminDrawerPremiere => 'Emby Premiere';

  @override
  String get adminPageDescPremiere => 'Litsentsi olek ja võti';

  @override
  String get adminPremiereActive => 'Premiere on selles serveris aktiivne.';

  @override
  String get adminPremiereInactive => 'Sellel serveril pole Premiere\'i võtit.';

  @override
  String get adminPremiereKeyInvalid =>
      'Võti on määratud, kuid pole aktiivne. See võib olla valesti sisestatud või aegunud.';

  @override
  String get adminPremiereCurrentKey => 'Praegune võti';

  @override
  String get adminPremiereNewKey => 'Uus võti';

  @override
  String get adminPremiereNewKeyHint =>
      'Kleebi võti oma Emby Premiere\'i e-kirjast.';

  @override
  String get adminPremiereSaveKey => 'Salvesta võti';

  @override
  String get adminPremiereRemoveKey => 'Eemalda võti';

  @override
  String get adminPremiereKeyRejected =>
      'Emby salvestas võtme, kuid ei võtnud seda vastu.';

  @override
  String get adminPremiereLoadFailed =>
      'Premiere\'i olekut ei õnnestunud laadida';

  @override
  String get embyPremiereRequiredTitle => 'Vajalik on Emby Premiere';

  @override
  String get embyPremiereRequiredBody =>
      'See vajab serveris aktiivset Emby Premiere\'i tellimust.';

  @override
  String get embyPremiereRequiredSaveBody =>
      'See vajab aktiivset Emby Premiere\'i tellimust. Emby jätab seade alles, kuid ei kasuta seda enne, kui Premiere on aktiivne.';

  @override
  String get embyPremiereLearnMore => 'Lisateave';

  @override
  String get embyPremiereSaveAnyway => 'Salvesta ikkagi';

  @override
  String get embyPremiereEnterKey => 'Sisesta võti';

  @override
  String get adminPremiereNote =>
      'Vajab Emby Premiere\'i. Server jätab selle seade alles, kuid ei kasuta seda enne, kui Premiere on aktiivne.';

  @override
  String adminExternalIdLabel(String name) {
    return '$name ID';
  }

  @override
  String get adminExternalIdTypePerson => 'Isik';

  @override
  String get adminExternalIdTypeArtist => 'Esitaja';

  @override
  String get adminExternalIdTypeAlbumArtist => 'Albumi esitaja';

  @override
  String get adminExternalIdTypeOtherArtist => 'Muu esitaja';

  @override
  String get adminExternalIdTypeReleaseGroup => 'Väljalaskegrupp';

  @override
  String get adminExternalIdTypeBook => 'Raamat';

  @override
  String get adminPlaybackHwAccelWarning =>
      'Riistvaraline kiirendus võib mõnes süsteemis olla ebastabiilne. Hoia operatsioonisüsteem ja videodraiverid ajakohased ning määra valikuks tagasi „Puudub”, kui video esitamine peatub.';

  @override
  String get adminLibMetadataChangeHelp =>
      'Metaandmete seadete muudatused kehtivad uuele sisule. Olemasoleva sisu uuendamiseks värskenda seda üksikasjade lehel või tervet teeki.';

  @override
  String get adminLibFetcherSettings => 'Hankija seaded';

  @override
  String adminLibImageOptionsTitle(String type) {
    return 'Pildivalikud: $type';
  }

  @override
  String get adminLibFetchImages => 'Hangi pildid';

  @override
  String get adminLibMaxBackdrops => 'Taustapiltide maksimumarv üksuse kohta';

  @override
  String get adminLibMinBackdropWidth =>
      'Allalaaditava taustapildi miinimumlaius';

  @override
  String get adminImageTypeArt => 'Clearart';

  @override
  String get adminImageTypeBox => 'Karp';

  @override
  String get adminImageTypeBoxRear => 'Karp (tagakülg)';

  @override
  String get adminImageTypeDisc => 'Plaat';

  @override
  String get adminImageTypeMenu => 'Menüü';

  @override
  String get adminActivityMediaDetails => 'Meedia üksikasjad';

  @override
  String get adminNetworkingOtherPublishedUriHint =>
      'nt 192.168.1.0/24=http://192.168.1.5:8096';

  @override
  String get adminMetadataFieldOriginalLanguage => 'Algkeel';

  @override
  String get adminMetadataFieldDateAdded => 'Lisamiskuupäev';

  @override
  String get adminMetadataFieldArtists => 'Esitajad';

  @override
  String get adminMetadataFieldAlbumArtists => 'Albumi esitajad';

  @override
  String get adminMetadataFieldAlbum => 'Album';

  @override
  String get adminMetadataFieldSeriesName => 'Sarja nimi';

  @override
  String get adminMetadataFieldEpisodeNumber => 'Episoodi number';

  @override
  String get adminMetadataFieldSeasonNumber => 'Hooaja number';

  @override
  String get adminMetadataFieldTrackNumber => 'Loo number';

  @override
  String get adminMetadataFieldDiscNumber => 'Plaadi number';

  @override
  String get adminMetadataFieldAirTime => 'Eetriaeg';

  @override
  String get adminMetadataFieldRuntime => 'Kestus minutites';

  @override
  String get adminMetadataFieldPlaceOfBirth => 'Sünnikoht';

  @override
  String get adminMetadataFieldBirthDate => 'Sünnikuupäev';

  @override
  String get adminMetadataFieldBirthYear => 'Sünniaasta';

  @override
  String get adminMetadataFieldDeathDate => 'Surmakuupäev';

  @override
  String get adminMetadataFieldAspectRatio => 'Algne kuvasuhe';

  @override
  String get adminMetadataFieldAirsBeforeSeason => 'Eetris enne hooaega';

  @override
  String get adminMetadataFieldAirsAfterSeason => 'Eetris pärast hooaega';

  @override
  String get adminMetadataFieldAirsBeforeEpisode => 'Eetris enne episoodi';

  @override
  String get adminMetadataNamesHelp => 'Eralda mitu nime semikooloniga.';

  @override
  String get adminMetadataSectionRatings => 'Hinnangud';

  @override
  String get adminMetadataItemLocked =>
      'Selle üksuse metaandmed on lukustatud. Enne tuvastamist ava need lukust.';

  @override
  String get adminMetadataNameOrIdRequired => 'Sisesta nimi või väline ID.';

  @override
  String get adminLibMetadataReaders => 'Metaandmete lugejad';

  @override
  String adminLibSimilarProvidersFor(String type) {
    return 'Sarnaste üksuste pakkujad: $type';
  }

  @override
  String get adminLibMediaSegmentProviders => 'Meediasegmentide pakkujad';

  @override
  String get adminLibEnableLibrary => 'Luba teek';

  @override
  String get adminLibEnableLibraryHelp =>
      'Teegi keelamine peidab selle kõigi kasutajate vaadetest.';

  @override
  String get adminLibSaveLyricsWithMedia =>
      'Salvesta laulusõnad meediakaustadesse';

  @override
  String get adminLibUseCustomTagDelimiters =>
      'Kasuta kohandatud siltide eraldajat';

  @override
  String get adminLibCustomTagDelimiters => 'Kohandatud siltide eraldaja';

  @override
  String get adminLibCustomTagDelimitersHelp =>
      'Märgid, mida kasutatakse siltide eraldamiseks.';

  @override
  String get adminLibDelimiterWhitelist => 'Eraldajate lubamisloend';

  @override
  String get adminLibDelimiterWhitelistHelp =>
      'Üksused, mis jäetakse siltide eraldamisest välja, üks rea kohta.';

  @override
  String get adminLibDownloadLanguages => 'Allalaaditavad keeled';

  @override
  String get adminLibraryFolderRequired =>
      'Lisa sellesse teeki vähemalt üks kaust.';

  @override
  String get adminRenameLibraryWarning =>
      'Teegi ümbernimetamisel kaovad kõik selle metaandmed. Jätka ettevaatlikult.';

  @override
  String adminDeleteLibraryConfirm(String name) {
    return 'Kas eemaldada teek „$name”? Kettal olevaid faile ei kustutata.';
  }

  @override
  String get adminDeleteLibraryLocations =>
      'Teegist eemaldatakse järgmised meediaasukohad:';

  @override
  String get adminRefreshMode => 'Värskendusrežiim';

  @override
  String get adminRefreshModeScan => 'Skanni uusi ja uuendatud faile';

  @override
  String get adminRefreshModeMissing => 'Otsi puuduvaid metaandmeid';

  @override
  String get adminReplaceTrickplayImages =>
      'Asenda olemasolevad trickplay-pildid';

  @override
  String get adminRefreshDialogHelp =>
      'Metaandmeid värskendatakse juhtpaneelil lubatud seadete ja internetiteenuste alusel.';

  @override
  String adminActivityCount(String shown, String total) {
    return '$shown / $total';
  }

  @override
  String get adminLiveTvTabSources => 'Tuunerid ja telekava';

  @override
  String get adminLiveTvTabRecordings => 'Salvestised';

  @override
  String get adminLiveTvAddTuner => 'Lisa tuuneriseade';

  @override
  String get adminLiveTvEditTuner => 'Muuda tuuneriseadet';

  @override
  String get adminLiveTvTunerType => 'Tuuneri tüüp';

  @override
  String get adminLiveTvDetectDevices => 'Tuvasta minu seadmed';

  @override
  String get adminLiveTvNoNewDevices => 'Uusi seadmeid ei leitud';

  @override
  String get adminLiveTvDrmNote => 'DRM-kaitsega kanaleid ei impordita.';

  @override
  String get adminLiveTvTunerSaved => 'Tuuner salvestatud';

  @override
  String get adminLiveTvDeleteTuner => 'Kustuta tuuneriseade';

  @override
  String get adminLiveTvDeleteTunerConfirm =>
      'Kas soovid selle tuuneriseadme kindlasti kustutada?';

  @override
  String get adminLiveTvDeleteProvider => 'Kustuta telekava pakkuja';

  @override
  String get adminLiveTvDeleteProviderConfirm =>
      'Kas soovid selle telekava pakkuja kindlasti kustutada?';

  @override
  String get adminLiveTvProviderSaved => 'Telekava pakkuja salvestatud';

  @override
  String get adminLiveTvAddProvider => 'Lisa pakkuja';

  @override
  String get adminLiveTvRefreshGuide => 'Värskenda telekava andmeid';

  @override
  String get adminLiveTvMapChannels => 'Vastenda kanalid';

  @override
  String get adminLiveTvNoTunerChannels => 'Tuuneri kanaleid ei leitud';

  @override
  String get adminLiveTvXmltvPathHelp =>
      'XMLTV-faili tee või URL. Server loeb seda ja kontrollib uuendusi. Faili loomise ja uuendamise eest vastutad ise.';

  @override
  String adminLiveTvSdCreateAccount(String url) {
    return 'Loo konto aadressil $url';
  }

  @override
  String get adminLiveTvSdSignIn => 'Logi sisse';

  @override
  String get adminLiveTvSdLineup => 'Kanalivalik';

  @override
  String get adminLiveTvSdSelectLineup =>
      'Vali kanalivalik. Kui ühtegi pole loetletud, kontrolli kasutajanime, parooli ja postiindeksit.';

  @override
  String get adminLiveTvGuideDays => 'Allalaaditava telekava pikkus (päevades)';

  @override
  String get adminLiveTvGuideDaysHelp =>
      'Rohkem päevi võimaldab pikemalt ette ajastada ja rohkem saateid näha, kuid allalaadimine kestab kauem. Automaatne valik määrab väärtuse kanalite arvu põhjal.';

  @override
  String get adminLiveTvRecordingPath => 'Salvestiste vaiketee';

  @override
  String get adminLiveTvRecordingPathHelp =>
      'Koht, kuhu salvestised salvestatakse. Kui see on tühi, kasutatakse serveri programmiandmete kausta.';

  @override
  String get adminLiveTvStartWhenPossible => 'Alusta võimalusel';

  @override
  String get adminLiveTvStopWhenPossible => 'Lõpeta võimalusel';

  @override
  String get adminLiveTvMinutesBefore => 'minutit varem';

  @override
  String get adminLiveTvMinutesAfter => 'minutit hiljem';

  @override
  String get adminLiveTvSectionGuide => 'Telekava andmed';

  @override
  String get adminLiveTvSectionDefaultRecording => 'Salvestamise vaikeseaded';

  @override
  String get adminLiveTvSectionMetadata => 'Salvestiste metaandmed';

  @override
  String adminUserLastActivity(String time) {
    return 'Viimane tegevus: $time';
  }

  @override
  String get adminCurrentPassword => 'Praegune parool';

  @override
  String get adminChannelAccess => 'Juurdepääs kanalitele';

  @override
  String get adminDeviceAccess => 'Juurdepääs seadmetele';

  @override
  String get adminDeleteFromAllLibraries => 'Kõik teegid';

  @override
  String get adminUserDisabledBanner =>
      'See kasutaja on keelatud. Et ta saaks uuesti sisse logida, lülita jaotises „Õigused” välja valik „Keelatud”.';

  @override
  String get adminNewPasswordEmpty => 'Uus parool ei tohi olla tühi';

  @override
  String get adminScheduleStartBeforeEnd => 'Algusaeg peab olema enne lõpuaega';

  @override
  String get adminDashboardAlerts => 'Hoiatused';

  @override
  String get adminSessionGoHome => 'Mine avalehele';

  @override
  String get adminPlayMethodRemux => 'Ümberpakendamine';

  @override
  String get adminPlayMethodDirectStream => 'Otsevoogesitus';

  @override
  String get adminPlayMethodDirectPlay => 'Otseesitus';

  @override
  String get adminLogLevelTrace => 'Jälgimine';

  @override
  String get adminLogLevelDebug => 'Silumine';

  @override
  String get adminLogLevelInformation => 'Teave';

  @override
  String get adminLogLevelWarning => 'Hoiatus';

  @override
  String get adminLogLevelError => 'Viga';

  @override
  String get adminLogLevelCritical => 'Kriitiline';

  @override
  String get adminLogLevelNone => 'Puudub';

  @override
  String get adminActivityAllUsers => 'Kõik kasutajad';

  @override
  String adminTaskLastRan(String time, String duration) {
    return 'Viimati käivitatud: $time, kestis $duration.';
  }

  @override
  String get adminTaskResultFailed => 'Ebaõnnestus';

  @override
  String get adminTaskResultCancelled => 'Tühistatud';

  @override
  String get adminTaskResultAborted => 'Katkestatud serveri sulgemise tõttu';

  @override
  String adminDurationSecondsShort(String seconds) {
    return '$seconds s';
  }

  @override
  String get adminDeleteTaskTrigger => 'Kustuta ülesande käivitaja';

  @override
  String get adminDeleteTaskTriggerConfirm =>
      'Kas soovid selle ülesande käivitaja kindlasti kustutada?';

  @override
  String adminTaskTriggerEveryMinutes(String minutes) {
    return 'Iga $minutes minuti järel';
  }

  @override
  String adminTaskTriggerEveryHours(String hours) {
    return 'Iga $hours tunni järel';
  }

  @override
  String adminTaskMinutesValue(String minutes) {
    return '$minutes minutit';
  }

  @override
  String adminTaskHoursValue(String hours) {
    return '$hours tundi';
  }

  @override
  String get adminTimeLimitHours => 'Ajapiirang (tundides)';

  @override
  String get adminTranscodingDecodingFor =>
      'Luba riistvaraline dekodeerimine vormingutele';

  @override
  String get adminTranscodingThreadCountHelp =>
      'Maksimaalne lõimede arv, mida ümberkodeerimine tohib kasutada. Väiksem arv vähendab protsessori kasutust, kuid võib olla sujuva taasesituse jaoks liiga aeglane.';

  @override
  String get adminTranscodingThreadMax => 'Maksimum';

  @override
  String get adminTranscodingFfmpegPath => 'FFmpeg-i tee';

  @override
  String get adminTranscodingFfmpegPathHelp =>
      'FFmpeg, mida server kasutab. See määratakse serveris, mitte siin.';

  @override
  String get adminTranscodingAudioSeek => 'Heli kerimisstrateegia';

  @override
  String get adminTranscodingAudioSeekHelp =>
      'Kuidas server käsitleb heli HLS-voos kerimisel.';

  @override
  String get adminTranscodingTrimCopiedAudio => 'Kärbi kopeeritud heli';

  @override
  String get adminTranscodingTranscodeAudio => 'Kodeeri heli ümber';

  @override
  String get adminResumeMinAudiobookMinutes =>
      'Audioraamatu jätkamise alampiir (minutites)';

  @override
  String get adminResumeMinAudiobookHelp =>
      'Enne seda aega peatatud audioraamatud loetakse kuulamata olevaks.';

  @override
  String get adminResumeAudiobookRemaining =>
      'Järelejäänud minutid audioraamatu jätkamiseks';

  @override
  String get adminResumeAudiobookRemainingHelp =>
      'Kui peatamisel on jäänud vähem minuteid, loetakse audioraamat kuulatuks.';

  @override
  String get adminBrandingSplashSection => 'Käivituskuva';

  @override
  String get adminBrandingSectionWebClient => 'Veebiklient';

  @override
  String get adminBrandingSplashSizeHint =>
      'Kohandatud pildid peaksid olema kuvasuhtega 16x9 ja vähemalt suurusega 1920x1080.';

  @override
  String get adminNetworkingSectionServerAddress => 'Serveri aadressi seaded';

  @override
  String get adminNetworkingSectionHttps => 'HTTPS-seaded';

  @override
  String get adminNetworkingSectionRemoteAccess => 'Kaugjuurdepääsu seaded';

  @override
  String get adminNetworkingSectionIpProtocols => 'IP-protokollid';

  @override
  String get adminNetworkingSectionDiscovery => 'Võrgu avastamine';

  @override
  String get adminNetworkingSectionFirewall =>
      'Tulemüüri ja puhverserveri seaded';

  @override
  String get adminNetworkingLocalHttpPort => 'Kohalik HTTP-pordi number';

  @override
  String get adminNetworkingLocalHttpPortHelp =>
      'HTTP-serveri TCP-pordi number.';

  @override
  String get adminNetworkingEnableHttpsHelp =>
      'Kuula HTTPS-porti. Selle jõustumiseks peab olema määratud ka kehtiv sertifikaat.';

  @override
  String get adminNetworkingLocalHttpsPort => 'Kohalik HTTPS-pordi number';

  @override
  String get adminNetworkingLocalHttpsPortHelp =>
      'HTTPS-serveri TCP-pordi number.';

  @override
  String get adminNetworkingBaseUrlHelp =>
      'Lisab serveri URL-ile alamkataloogi, näiteks https://example.com/jellyfin.';

  @override
  String get adminNetworkingBindAddress => 'Seo kohaliku võrguaadressiga';

  @override
  String get adminNetworkingBindAddressHelp =>
      'Asendab HTTP-serveri kohaliku IP-aadressi. Kõigi aadressidega sidumiseks jäta väli tühjaks. Muudatus vajab taaskäivitamist.';

  @override
  String get adminNetworkingLanNetworksHelp =>
      'Võrkude IP-aadressid või IP/võrgumaski kirjed, mida käsitletakse ribalaiuse ja kaugjuurdepääsu piirangute puhul kohalikena. Kõigi RFC1918-aadresside kohalikuks lugemiseks jäta väli tühjaks.';

  @override
  String get adminNetworkingKnownProxiesHelp =>
      'Selle serveri ees olevate puhverserverite IP-aadressid või hostinimed. Vajalik päiste X-Forwarded-For lugemiseks. Muudatus vajab taaskäivitamist.';

  @override
  String get adminNetworkingCustomCertPath => 'Kohandatud SSL-sertifikaadi tee';

  @override
  String get adminNetworkingCertPathHelp =>
      'Sertifikaati ja privaatvõtit sisaldava PKCS #12 faili tee TLS-i jaoks kohandatud domeenil.';

  @override
  String get adminNetworkingCertPasswordHelp =>
      'Sisesta parool, kui sinu sertifikaat seda nõuab.';

  @override
  String get adminNetworkingAllowRemote => 'Luba kaugühendused selle serveriga';

  @override
  String get adminNetworkingAllowRemoteHelp =>
      'Kui see on välja lülitatud, blokeeritakse kõik kaugühendused.';

  @override
  String get adminNetworkingRemoteIpFilterHelp =>
      'Kaugvõrkude IP-aadressid või IP/võrgumaski kirjed. Jäta tühjaks, et lubada kõik kaugaadressid.';

  @override
  String get adminNetworkingRemoteIpFilterMode =>
      'Kaug-IP-aadresside filtrirežiim';

  @override
  String get adminNetworkingPublicHttpPortHelp =>
      'Avalik port, mis on vastendatud kohalikule HTTP-pordile.';

  @override
  String get adminNetworkingPublicHttpsPortHelp =>
      'Avalik port, mis on vastendatud kohalikule HTTPS-pordile.';

  @override
  String get adminNetworkingAutoDiscoveryLabel => 'Luba automaatne tuvastamine';

  @override
  String get adminNetworkingAutoDiscoveryHelp =>
      'Võimaldab rakendustel selle serveri UDP-pordil 7359 üles leida.';

  @override
  String get adminNetworkingSamePublishedUri =>
      'Kasuta sise- ja välisjuurdepääsuks sama avaldatud serveri URI-d';

  @override
  String get adminNetworkingPublishedUri => 'Avaldatud serveri URI';

  @override
  String get adminNetworkingPublishedUriHelp =>
      'Asendab serveri edastatava URI vastavalt võrguliidesele või kliendi IP-aadressile.';

  @override
  String get adminNetworkingInternalUri => 'Sisemine URI';

  @override
  String get adminNetworkingInternalUriHelp =>
      'Avaldatud serveri URI sisejuurdepääsuks.';

  @override
  String get adminNetworkingExternalUri => 'Väline URI';

  @override
  String get adminNetworkingExternalUriHelp =>
      'Avaldatud serveri URI välisjuurdepääsuks.';

  @override
  String get adminNetworkingOtherPublishedUris => 'Muud avaldatud URI-d';

  @override
  String get adminNetworkingOtherPublishedUrisHelp =>
      'Ühe alamvõrgu või võrguliidese URI-d kujul alamvõrk=URI.';

  @override
  String get adminBackupsHelp =>
      'Loo ja taasta serverist hetktõmmiseid. Need võivad sisaldada andmebaasi, metaandmeid, subtiitreid ja trickplay-pilte.';

  @override
  String get adminBackupDisclaimer =>
      'Olenevalt teegi suurusest võib varundamine veidi aega võtta.';

  @override
  String get adminBackupTasksWarningTitle => 'Ajastatud ülesanded on käimas';

  @override
  String get adminBackupTasksWarning =>
      'Enne varukoopia loomist peata need ülesanded või oota, kuni need lõpevad.';

  @override
  String get adminBackupArchiveNotFound =>
      'Server ei leidnud seda varukoopiaarhiivi.';

  @override
  String get adminRestoreInProgress => 'Taastamine on pooleli';

  @override
  String get adminRestoreWaitingForServer =>
      'Oodatakse, kuni server on taas saadaval.';

  @override
  String get adminRestoreSucceeded => 'Taastamine lõpetatud';

  @override
  String get adminLogWatch => 'Vaata';

  @override
  String get adminLogStopWatching => 'Lõpeta vaatamine';

  @override
  String get adminPluginInstallConfirmTitle =>
      'Kinnita pistikprogrammi paigaldamine';

  @override
  String get adminPluginInstallDisclaimer =>
      'Kolmanda osapoole pistikprogrammi paigaldamine on riskantne. See võib sisaldada ebastabiilset või pahatahtlikku koodi ning võib igal ajal muutuda. Paigalda ainult usaldusväärsete autorite pistikprogramme ja ole teadlik, mida need teha võivad – näiteks pärida väliseid teenuseid, aeglustada teegi skannimist või lisada taustatöid.';

  @override
  String get adminGroupOverview => 'Ülevaade';

  @override
  String get adminGroupLibrary => 'Meediakogu';

  @override
  String get adminGroupPlayback => 'Taasesitus';

  @override
  String get adminGroupPeople => 'Inimesed';

  @override
  String get adminGroupSystem => 'Süsteem';

  @override
  String get adminAreasLabel => 'Haldusalad';

  @override
  String get adminPagesLabel => 'Lehed';

  @override
  String get adminPageDescDashboard =>
      'Serveri seisund, seansid ja hiljutine tegevus';

  @override
  String get adminPageDescAnalytics => 'Teekide mahud, koodekid ja vormingud';

  @override
  String get adminPageDescActivity => 'Kõik serveris toimunu';

  @override
  String get adminPageDescTasks =>
      'Skannimised, puhastused ja nende käivitajad';

  @override
  String get adminPageDescLibraries =>
      'Kaustad, skannerid ja metaandmete hankijad';

  @override
  String get adminPageDescDisplay => 'Kuidas teegid kasutajatele kuvatakse';

  @override
  String get adminPageDescMetadata => 'Vaikekeel, riik ja pildid';

  @override
  String get adminPageDescNfo => 'Kodi NFO-failide lugemine ja salvestamine';

  @override
  String get adminPageDescLiveTv => 'Tuunerid, telekavaandmed ja salvestised';

  @override
  String get adminPageDescTranscoding =>
      'Riistvaraline kiirendus, kodeerijad, toonikaardistus';

  @override
  String get adminPageDescResume =>
      'Millal üksused loetakse alustatuks või esitatuks';

  @override
  String get adminPageDescStreaming => 'Kaugühenduse bitikiiruse piirang';

  @override
  String get adminPageDescTrickplay => 'Kerimise eelvaatepisipildid';

  @override
  String get adminPageDescUsers => 'Kontod, juurdepääs ja vanemlik järelevalve';

  @override
  String get adminPageDescDevices => 'Sisse logitud seadmed ja nende nimed';

  @override
  String get adminPageDescApiKeys => 'Võtmed rakendustele ja skriptidele';

  @override
  String get adminPageDescSettings => 'Serveri nimi, keel, teed, jõudlus';

  @override
  String get adminPageDescBranding =>
      'Sisselogimissõnum, kohandatud CSS, käivituskuva';

  @override
  String get adminPageDescNetworking =>
      'Pordid, HTTPS, kohtvõrk ja kaugjuurdepääs';

  @override
  String get adminPageDescPlugins => 'Paigaldatud pistikprogrammid ja kataloog';

  @override
  String get adminPageDescRepositories => 'Kust pistikprogrammid pärinevad';

  @override
  String get adminPageDescBackups =>
      'Serveri varukoopiate loomine ja taastamine';

  @override
  String get adminPageDescLogs => 'Serveri logifailid';

  @override
  String adminSearchSettingsHint(int count) {
    return 'Otsi $count seadme seast';
  }

  @override
  String get adminSearchNoResults => 'Ükski seade ei vasta otsingule';

  @override
  String get adminSearchClear => 'Tühjenda otsing';

  @override
  String get adminUnsavedChanges => 'Salvestamata muudatused';

  @override
  String get adminDiscard => 'Hülga';

  @override
  String get adminLeaveTitle => 'Kas hüljata salvestamata muudatused?';

  @override
  String get adminLeaveMessage =>
      'Sellel lehel tehtud muudatusi pole veel salvestatud.';

  @override
  String get adminKeepEditing => 'Jätka muutmist';

  @override
  String get adminDashboardLoadFailed => 'Armatuurlaua laadimine ebaõnnestus';

  @override
  String get adminMediaOverview => 'Meedia ülevaade';

  @override
  String get adminMediaTotalsError =>
      'Serveri meediumikogumeid ei saanud laadida.';

  @override
  String get adminMediaOverviewSubtitle =>
      'Kiire lugemine selle kohta, kui palju sisu selles serveris on.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'Saadaval on pistikprogrammi värskendused: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'Taaskäivitamist vajavad pistikprogrammid: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'Ajastatud ülesanded ebaõnnestusid: $count';
  }

  @override
  String get analyticsMediaDistribution => 'Meedia levitamine';

  @override
  String get analyticsVideoCodecs => 'Videokodekid';

  @override
  String get analyticsAudioCodecs => 'Heli kodekid';

  @override
  String get analyticsContainers => 'Konteinerid';

  @override
  String get analyticsTopGenres => 'Parimad žanrid';

  @override
  String get analyticsReleaseYears => 'Väljalaskeaastad';

  @override
  String get analyticsContentRatings => 'Sisu reitingud';

  @override
  String get analyticsRuntimeBuckets => 'Tööaja ämbrid';

  @override
  String get analyticsFileFormats => 'Failivormingud';

  @override
  String get analyticsNoData => 'Andmed pole saadaval.';

  @override
  String get adminServerInfo => 'Serveriteave';

  @override
  String get adminRestartPending => 'Taaskäivitamine Ootel';

  @override
  String get adminServerPaths => 'Serveriteed';

  @override
  String get adminServerActions => 'Serveri toimingud';

  @override
  String get adminRestartServer => 'Taaskäivitage server';

  @override
  String get adminShutdownServer => 'Serveri väljalülitamine';

  @override
  String get adminLibraryScanStarted => 'Teegi skannimine algas';

  @override
  String errorGeneric(String error) {
    return 'Viga: $error';
  }

  @override
  String get adminServerRebootInProgress =>
      'Serveri taaskäivitamine on pooleli';

  @override
  String get adminServerRebootMessage =>
      'Serveri taaskäivitamine on pooleli, taaskäivitage Moonfin';

  @override
  String get adminActiveSessions => 'Aktiivsed seansid';

  @override
  String get adminSessionsLoadFailed => 'Seansside laadimine ebaõnnestus';

  @override
  String get adminNoActiveSessions => 'Aktiivseid seansse pole';

  @override
  String get adminRecentActivity => 'Hiljutine tegevus';

  @override
  String get adminNoRecentActivity => 'Hiljutine tegevus puudub';

  @override
  String adminCommandFailed(String error) {
    return 'Käsk ebaõnnestus: $error';
  }

  @override
  String get adminSendMessage => 'Saada sõnum';

  @override
  String get adminMessageTextHint => 'Sõnumi tekst';

  @override
  String get adminSetVolume => 'Helitugevuse määramine';

  @override
  String get sessionPrev => 'Eelmine';

  @override
  String get sessionRewind => 'Keri tagasi';

  @override
  String get sessionForward => 'Edasi';

  @override
  String get sessionNext => 'Järgmine';

  @override
  String get sessionVolumeDown => 'Heli –';

  @override
  String get sessionVolumeUp => 'Heli +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'Mängib';

  @override
  String get volume => 'Helitugevus';

  @override
  String get actions => 'Tegevused';

  @override
  String get videoCodec => 'Videokodek';

  @override
  String get audioCodec => 'Heli koodek';

  @override
  String get hwAccel => 'Riistvarakiirendus';

  @override
  String get completion => 'Lõpetamine';

  @override
  String get adminClearDates => 'Selged kuupäevad';

  @override
  String get adminActivitySeverityAll => 'Kõik raskusastmed';

  @override
  String get adminActivityDateRange => 'Ajavahemik';

  @override
  String adminActivityLoadFailed(String error) {
    return 'Tegevuste logi laadimine ebaõnnestus: $error';
  }

  @override
  String get adminNoActivityEntries => 'Tegevuskirjeid pole';

  @override
  String get adminEditDeviceName => 'Redigeeri seadme nime';

  @override
  String get adminCustomName => 'Kohandatud nimi';

  @override
  String get adminDeviceNameUpdated => 'Seadme nime värskendati';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'Seadme värskendamine ebaõnnestus: $error';
  }

  @override
  String get adminDeleteDevice => 'Kustuta seade';

  @override
  String get adminDeviceDeleted => 'Seade kustutatud';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'Seadme kustutamine ebaõnnestus: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'Kas eemaldada seade \"$name\"? Kasutaja peab selles seadmes uuesti sisse logima.';
  }

  @override
  String get adminDeleteAllDevices => 'Kustuta kõik seadmed';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return 'Kas eemaldada $count seadet? Mõjutatud kasutajad peavad uuesti sisse logima. Sinu praegust seadet see ei puuduta.';
  }

  @override
  String get adminDevicesDeletedAll => 'Seadmed eemaldatud';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'Osa seadmeid eemaldati, $count seadet ei õnnestunud eemaldada.';
  }

  @override
  String get adminDevicesLoadFailed => 'Seadmete laadimine ebaõnnestus';

  @override
  String get adminSearchDevices => 'Otsige seadmeid';

  @override
  String get adminThisDevice => 'See seade';

  @override
  String get adminEditName => 'Redigeeri nime';

  @override
  String get adminLibrariesLoadFailed => 'Teekide laadimine ebaõnnestus';

  @override
  String get adminNoLibraries => 'Ühtegi teeki pole konfigureeritud';

  @override
  String get adminScanAllLibraries => 'Kontrollige kõiki teeke';

  @override
  String get adminAddLibrary => 'Lisa raamatukogu';

  @override
  String adminScanFailed(String error) {
    return 'Skannimise käivitamine ebaõnnestus: $error';
  }

  @override
  String get adminRenameLibrary => 'Nimeta raamatukogu ümber';

  @override
  String get adminNewName => 'Uus nimi';

  @override
  String adminLibraryRenamed(String name) {
    return 'Teek nimetati ümber \"$name\"';
  }

  @override
  String adminRenameFailed(String error) {
    return 'Ümbernimetamine ebaõnnestus: $error';
  }

  @override
  String get adminDeleteLibrary => 'Kustuta raamatukogu';

  @override
  String adminLibraryDeleted(String name) {
    return 'Teek \"$name\" on kustutatud';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'Teegi kustutamine ebaõnnestus: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'Tee lisamine nurjus: $error';
  }

  @override
  String get adminRemovePath => 'Eemalda tee';

  @override
  String adminRemovePathConfirm(String path) {
    return 'Kas eemaldada \"$path\" sellest teegist?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'Tee eemaldamine ebaõnnestus: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'Teegi laadimine ebaõnnestus';

  @override
  String get adminNoMediaPaths => 'Meediumiteid pole konfigureeritud';

  @override
  String get adminAddPath => 'Lisa tee';

  @override
  String get adminBrowseFilesystem => 'Sirvige serveri failisüsteemi:';

  @override
  String get adminPreferredMetadataLanguage => 'Eelistatud metaandmete keel';

  @override
  String get adminMetadataLanguageHint => 'nt. et, de, fr';

  @override
  String get adminMetadataCountryCode => 'Metaandmete riigikood';

  @override
  String get adminMetadataCountryHint => 'nt. USA, DE, FR';

  @override
  String get adminLibraryTabPaths => 'Teed';

  @override
  String get adminLibraryTabOptions => 'Valikud';

  @override
  String get adminLibraryTabDownloaders => 'Allalaadijad';

  @override
  String get adminLibMetadataSavers => 'Metaandmete salvestajad';

  @override
  String get adminLibSubtitleDownloaders => 'Subtiitrite allalaadijad';

  @override
  String get adminLibLyricDownloaders => 'Laulusõnade allalaadijad';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'Metaandmete allalaadijad: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'Piltide hankijad: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'See server ei paku selle kogutüübi jaoks allalaadijaid.';

  @override
  String get adminLibrarySectionGeneral => 'Üldine';

  @override
  String get adminLibrarySectionMetadata => 'Metaandmed';

  @override
  String get adminLibrarySectionEmbedded => 'Manustatud teave';

  @override
  String get adminLibrarySectionSubtitles => 'Subtiitrid';

  @override
  String get adminLibrarySectionImages => 'Pildid';

  @override
  String get adminLibrarySectionSeries => 'Sarjad';

  @override
  String get adminLibrarySectionMusic => 'Muusika';

  @override
  String get adminLibrarySectionMovies => 'Filmid';

  @override
  String get adminLibRealtimeMonitor => 'Luba reaalajas jälgimine';

  @override
  String get adminLibRealtimeMonitorHint =>
      'Tuvasta failimuudatused ja töötle need automaatselt.';

  @override
  String get adminLibEnablePhotos => 'Näita fotosid';

  @override
  String get adminLibSaveLocalMetadata =>
      'Salvesta kujunduspildid meediakaustadesse';

  @override
  String get adminLibRefreshInterval => 'Metaandmete automaatne värskendamine';

  @override
  String get adminLibRefreshNever => 'Mitte kunagi';

  @override
  String get adminLibDefault => 'Vaikimisi';

  @override
  String get adminLibDisplayTitle => 'Kuva';

  @override
  String get adminLibDisplaySection => 'Kogu kuvamine';

  @override
  String get adminLibFolderView =>
      'Näita kaustavaadet tavaliste meediakaustade jaoks';

  @override
  String get adminLibSpecialsInSeasons =>
      'Näita eriosi nende hooaegade sees, kus need eetris olid';

  @override
  String get adminLibGroupMovies => 'Rühmita filmid kollektsioonidesse';

  @override
  String get adminLibGroupShows => 'Rühmita saated kollektsioonidesse';

  @override
  String get adminLibExternalSuggestions => 'Näita soovitustes välist sisu';

  @override
  String get adminLibDateAddedSection => 'Lisamiskuupäeva käitumine';

  @override
  String get adminLibDateAddedLabel => 'Kasuta lisamiskuupäevana';

  @override
  String get adminLibDateAddedImport => 'Kogusse skannimise kuupäev';

  @override
  String get adminLibDateAddedFile => 'Faili loomise kuupäev';

  @override
  String get adminLibMetadataTitle => 'Metaandmed ja pildid';

  @override
  String get adminLibMetadataLangSection => 'Eelistatud metaandmete keel';

  @override
  String get adminLibChaptersSection => 'Peatükid';

  @override
  String get adminLibDummyChapterDuration =>
      'Asenduspeatükkide kestus (sekundites)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'Peatükkide pikkus meedia jaoks, millel neid pole. Keelamiseks määra 0.';

  @override
  String get adminLibChapterImageResolution => 'Peatükipiltide eraldusvõime';

  @override
  String get adminLibNfoTitle => 'NFO seaded';

  @override
  String get adminLibNfoHelp =>
      'NFO metaandmed ühilduvad Kodi ja sarnaste klientidega. Seaded kehtivad kõigile kogudele, mis salvestavad NFO metaandmeid.';

  @override
  String get adminLibKodiUser =>
      'Kasutaja, kelle vaatamisandmed NFO failidesse salvestatakse';

  @override
  String get adminLibSaveImagePaths => 'Salvesta pilditeed NFO failidesse';

  @override
  String get adminLibPathSubstitution =>
      'Luba teede asendamine NFO pilditeede jaoks';

  @override
  String get adminLibExtraThumbs =>
      'Kopeeri extrafanart-pildid kausta extrathumbs';

  @override
  String get adminLibNone => 'Puudub';

  @override
  String adminLibRefreshDays(int days) {
    return '$days päeva';
  }

  @override
  String get adminLibEmbeddedTitles => 'Kasuta manustatud pealkirju';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'Kasuta manustatud pealkirju lisamaterjalide jaoks';

  @override
  String get adminLibEmbeddedEpisodeInfos => 'Kasuta manustatud episooditeavet';

  @override
  String get adminLibAllowEmbeddedSubtitles => 'Luba manustatud subtiitrid';

  @override
  String get adminLibEmbeddedAllowAll => 'Luba kõik';

  @override
  String get adminLibEmbeddedAllowText => 'Ainult tekst';

  @override
  String get adminLibEmbeddedAllowImage => 'Ainult pilt';

  @override
  String get adminLibEmbeddedAllowNone => 'Puudub';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'Jäta allalaadimine vahele, kui manustatud subtiitrid on olemas';

  @override
  String get adminLibSkipIfAudioMatches =>
      'Jäta allalaadimine vahele, kui helirada vastab allalaadimise keelele';

  @override
  String get adminLibRequirePerfectMatch => 'Nõua täpset subtiitrite vastet';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'Salvesta subtiitrid meediakaustadesse';

  @override
  String get adminLibChapterImageExtraction => 'Eralda peatükipildid';

  @override
  String get adminLibChapterImagesDuringScan =>
      'Eralda peatükipildid kogu skannimise ajal';

  @override
  String get adminLibTrickplayExtraction => 'Luba Trickplay piltide eraldamine';

  @override
  String get adminLibTrickplayDuringScan =>
      'Eralda Trickplay pildid kogu skannimise ajal';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'Salvesta Trickplay pildid meediakaustadesse';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'Ühenda automaatselt sarjad, mis on jaotatud mitme kausta vahel';

  @override
  String get adminLibSeasonZeroName => 'Nullhooaja kuvatav nimi';

  @override
  String get adminLibLufsScan => 'Luba LUFS-skannimine heli normaliseerimiseks';

  @override
  String get adminLibPreferNonstandardArtist =>
      'Eelista mittestandardset esitajasilti';

  @override
  String get adminLibAutoAddToCollection =>
      'Lisa filmid automaatselt kollektsioonidesse';

  @override
  String get adminLibraryNameRequired => 'Teegi nimi on kohustuslik';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'Teegi loomine ebaõnnestus: $error';
  }

  @override
  String get adminLibraryName => 'Raamatukogu nimi';

  @override
  String get adminSelectedPaths => 'Valitud teed:';

  @override
  String get adminCreateLibrary => 'Loo raamatukogu';

  @override
  String get paths => 'Teed:';

  @override
  String get adminDisableUser => 'Kasutaja keelamine';

  @override
  String get adminEnableUser => 'Luba kasutaja';

  @override
  String adminDisableUserConfirm(String name) {
    return 'Kas keelata $name? Nad ei saa sisse logida.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return 'Kas lubada $name? Nad saavad uuesti sisse logida.';
  }

  @override
  String adminUserDisabled(String name) {
    return 'Kasutaja \"$name\" on keelatud';
  }

  @override
  String adminUserEnabled(String name) {
    return 'Kasutaja \"$name\" on lubatud';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'Kasutajapoliitika värskendamine ebaõnnestus: $error';
  }

  @override
  String get adminUsersLoadFailed => 'Kasutajate laadimine ebaõnnestus';

  @override
  String get adminSearchUsers => 'Otsige kasutajaid';

  @override
  String get adminEditUser => 'Redigeeri kasutajat';

  @override
  String get adminAddUser => 'Lisa kasutaja';

  @override
  String adminUserCreateFailed(String error) {
    return 'Kasutaja loomine ebaõnnestus: $error';
  }

  @override
  String get adminCreateUser => 'Loo kasutaja';

  @override
  String get adminPasswordOptional => 'Parool (valikuline)';

  @override
  String get adminUsernameRequired => 'Kasutajanimi ei tohi olla tühi';

  @override
  String adminSaveFailed(String error) {
    return 'Salvestamine ebaõnnestus: $error';
  }

  @override
  String get adminPasswordsMismatch => 'Paroolid ei ühti';

  @override
  String adminFailed(String error) {
    return 'Ebaõnnestunud: $error';
  }

  @override
  String get adminUserLoadFailed => 'Kasutaja laadimine ebaõnnestus';

  @override
  String get adminDeleteUser => 'Kustuta kasutaja';

  @override
  String get admin => 'Logo';

  @override
  String get adminFullAccessWarning =>
      'Administraatoritel on täielik juurdepääs serverile. Andke ettevaatusega.';

  @override
  String get administrator => 'Administraator';

  @override
  String get adminHiddenUser => 'Varjatud kasutaja';

  @override
  String get adminAllowMediaPlayback => 'Luba meedia taasesitus';

  @override
  String get adminAllowAudioTranscoding => 'Luba heli ümberkodeerimine';

  @override
  String get adminAllowVideoTranscoding => 'Luba video ümberkodeerimine';

  @override
  String get adminAllowRemuxing => 'Luba uuesti segada';

  @override
  String get adminForceRemoteTranscoding =>
      'Kaugallika ümberkodeerimise sundimine';

  @override
  String get adminAllowContentDownloading => 'Luba sisu allalaadimine';

  @override
  String get adminAllowPublicSharing => 'Luba avalik jagamine';

  @override
  String get adminAllowRemoteControl =>
      'Lubage teiste kasutajate kaugjuhtimine';

  @override
  String get adminAllowSharedDeviceControl => 'Luba jagatud seadme juhtimine';

  @override
  String get adminAllowRemoteAccess => 'Luba kaugjuurdepääs';

  @override
  String get adminLeaveEmptyNoLimit => 'Jätke piiranguteta tühjaks';

  @override
  String get adminMaxActiveSessions => 'Aktiivsete seansside maksimaalne arv';

  @override
  String get adminAllowLiveTvAccess => 'Luba otsetelevisiooni juurdepääs';

  @override
  String get adminAllowLiveTvManagement => 'Luba otse-TV haldamine';

  @override
  String get adminAllowCollectionManagement => 'Luba kogude haldamine';

  @override
  String get adminAllowSubtitleManagement => 'Luba subtiitrite haldamine';

  @override
  String get adminAllowLyricManagement => 'Luba laulusõnade haldamine';

  @override
  String get adminEnableAllLibraryAccess =>
      'Luba juurdepääs kõikidele raamatukogudele';

  @override
  String get adminChangePassword => 'Muuda parooli';

  @override
  String get adminNewPassword => 'Uus parool';

  @override
  String get adminConfirmPassword => 'Kinnitage parool';

  @override
  String get adminSetPassword => 'Määra parool';

  @override
  String get adminResetPassword => 'Lähtestage parool';

  @override
  String get adminPasswordReset => 'Parooli lähtestamine';

  @override
  String get adminPasswordUpdated => 'Parool uuendatud';

  @override
  String get adminUserSettings => 'Kasutaja seaded';

  @override
  String get adminLibraryAccess => 'Juurdepääs raamatukogule';

  @override
  String get adminEnableAllDevices => 'Luba juurdepääs kõikidele seadmetele';

  @override
  String get adminEnableAllChannels => 'Luba juurdepääs kõikidele kanalitele';

  @override
  String get adminParentalControl => 'Vanemlik järelevalve';

  @override
  String get adminMaxParentalRating => 'Suurim lubatud vanusepiirang';

  @override
  String get adminMaxParentalRatingHint =>
      'Sellest kõrgema piiranguga sisu peidetakse selle kasutaja eest.';

  @override
  String get adminParentalRatingNone => 'Puudub';

  @override
  String get adminBlockUnratedItems =>
      'Blokeeri üksused, mille vanusepiirangu teave puudub või on tundmatu';

  @override
  String get adminUnratedBook => 'Raamatud';

  @override
  String get adminUnratedChannelContent => 'Kanalid';

  @override
  String get adminUnratedLiveTvChannel => 'Otse-TV';

  @override
  String get adminUnratedMovie => 'Filmid';

  @override
  String get adminUnratedMusic => 'Muusika';

  @override
  String get adminUnratedTrailer => 'Treilerid';

  @override
  String get adminUnratedSeries => 'Sarjad';

  @override
  String get adminAccessSchedules => 'Juurdepääsu ajakavad';

  @override
  String get adminAccessSchedulesHint =>
      'Luba juurdepääs ainult allpool määratud aegadel. Kui ajakava pole määratud, on juurdepääs lubatud kogu päeva.';

  @override
  String get adminAddSchedule => 'Lisa ajakava';

  @override
  String get adminScheduleDay => 'Päev';

  @override
  String get adminScheduleStart => 'Algus';

  @override
  String get adminScheduleEnd => 'Lõpp';

  @override
  String get adminDayEveryday => 'Iga päev';

  @override
  String get adminDayWeekday => 'Argipäev';

  @override
  String get adminDayWeekend => 'Nädalavahetus';

  @override
  String get adminDaySunday => 'Pühapäev';

  @override
  String get adminDayMonday => 'Esmaspäev';

  @override
  String get adminDayTuesday => 'Teisipäev';

  @override
  String get adminDayWednesday => 'Kolmapäev';

  @override
  String get adminDayThursday => 'Neljapäev';

  @override
  String get adminDayFriday => 'Reede';

  @override
  String get adminDaySaturday => 'Laupäev';

  @override
  String get adminAllowedTags => 'Lubatud sildid';

  @override
  String get adminAllowedTagsHint =>
      'Näidatakse ainult nende siltidega sisu. Kõige lubamiseks jäta tühjaks.';

  @override
  String get adminBlockedTags => 'Blokeeritud sildid';

  @override
  String get adminBlockedTagsHint =>
      'Nende siltidega sisu peidetakse selle kasutaja eest.';

  @override
  String get adminAddTag => 'Lisa silt';

  @override
  String get adminAuthProvider => 'Autentimisteenuse pakkuja';

  @override
  String get adminPasswordResetProvider => 'Parooli lähtestamise pakkuja';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'Ebaõnnestunud sisselogimiskatsete maksimum enne lukustamist';

  @override
  String get adminLoginAttemptsHint =>
      'Vaikeväärtuse jaoks määra 0 või lukustamise keelamiseks -1.';

  @override
  String get adminSyncPlayAccess => 'SyncPlay juurdepääs';

  @override
  String get adminSyncPlayCreateAndJoin =>
      'Luba rühmade loomine ja nendega liitumine';

  @override
  String get adminSyncPlayJoin => 'Luba rühmadega liitumine';

  @override
  String get adminSyncPlayNone => 'Juurdepääs puudub';

  @override
  String get adminContentDeletionFolders => 'Luba sisu kustutamine kaustadest';

  @override
  String get adminResetPasswordWarning =>
      'See eemaldab parooli. Kasutaja saab sisse logida ilma paroolita.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'Server tagastas HTTP $status';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'Kas olete kindel, et soovite kustutada $name?';
  }

  @override
  String adminUserDeleted(String name) {
    return 'Kasutaja \"$name\" on kustutatud';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'Kasutaja kustutamine ebaõnnestus: $error';
  }

  @override
  String get adminCreateApiKey => 'Looge API võti';

  @override
  String get adminAppName => 'Rakenduse nimi';

  @override
  String get adminApiKeyCreated => 'API võti loodud';

  @override
  String get adminApiKeyCreatedNoToken =>
      'Võtme loomine õnnestus. Server ei tagastanud luba. Kontrollige serveri API võtmeid.';

  @override
  String get adminKeyCopied => 'Võti kopeeriti lõikelauale';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'Võtme loomine ebaõnnestus: $error';
  }

  @override
  String get adminKeyTokenMissing => 'Serveri vastusest puudub võtmemärk';

  @override
  String get adminRevokeApiKey => 'Tühista API võti';

  @override
  String adminRevokeKeyConfirm(String name) {
    return 'Kas tühistada $name võti?';
  }

  @override
  String get adminApiKeyRevoked => 'API võti tühistati';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'Võtme tühistamine ebaõnnestus: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'API võtmete laadimine ebaõnnestus';

  @override
  String get adminApiKeysTitle => 'API võtmed';

  @override
  String get adminCreateKey => 'Loo võti';

  @override
  String get adminNoApiKeys => 'API võtmeid ei leitud';

  @override
  String get adminUnknownApp => 'Tundmatu rakendus';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'Token: $token\\nLoodud: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'Loo varukoopia';

  @override
  String get adminBackupDatabase => 'Andmebaas';

  @override
  String get adminBackupDatabaseAlways => 'Alati kaasatud';

  @override
  String get adminBackupMetadata => 'Metaandmed';

  @override
  String get adminBackupSubtitles => 'Subtiitrid';

  @override
  String get adminBackupTrickplay => 'Trickplay pildid';

  @override
  String get adminCreatingBackup => 'Varukoopia loomine...';

  @override
  String get adminBackupCreated => 'Varundamine õnnestus';

  @override
  String adminBackupCreateFailed(String error) {
    return 'Varukoopia loomine ebaõnnestus: $error';
  }

  @override
  String get adminBackupPathMissing => 'Serveri vastuses puudub varutee';

  @override
  String adminBackupManifest(String name) {
    return 'Manifest: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'Manifesti laadimine ebaõnnestus: $error';
  }

  @override
  String get adminConfirmRestore => 'Kinnitage taastamine';

  @override
  String get adminRestoringBackup => 'Varukoopia taastamine...';

  @override
  String adminRestoreFailed(String error) {
    return 'Varukoopia taastamine ebaõnnestus: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'Varukoopiate laadimine ebaõnnestus';

  @override
  String get adminCreateBackup => 'Loo varukoopia';

  @override
  String get adminNoBackups => 'Varukoopiaid ei leitud';

  @override
  String get adminViewDetails => 'Kuva üksikasjad';

  @override
  String get restore => 'Taasta';

  @override
  String get adminLogsLoadFailed => 'Serveri logide laadimine ebaõnnestus';

  @override
  String get adminNoLogFiles => 'Logifaile ei leitud';

  @override
  String get adminLogCopied => 'Logi kopeeriti lõikelauale';

  @override
  String get adminSaveLogFile => 'Salvesta logifail';

  @override
  String adminSavedTo(String path) {
    return 'Salvestatud aadressile $path';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'Faili salvestamine nurjus: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return '$fileName laadimine nurjus';
  }

  @override
  String get adminSearchInLog => 'Otsi logist';

  @override
  String get adminNoMatchingLines => 'Ühtegi sobivat rida pole';

  @override
  String adminTasksLoadFailed(String error) {
    return 'Ülesannete laadimine ebaõnnestus: $error';
  }

  @override
  String get adminNoScheduledTasks => 'Ajastatud ülesandeid ei leitud';

  @override
  String get adminNoTasksMatchFilter =>
      'Praegusele filtrile ei vasta ükski ülesanne';

  @override
  String adminTaskStartFailed(String error) {
    return 'Ülesande käivitamine ebaõnnestus: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'Ülesande peatamine ebaõnnestus: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'Ülesande laadimine ebaõnnestus: $error';
  }

  @override
  String get adminRunNow => 'Jookse kohe';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'Päästiku eemaldamine ebaõnnestus: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'Päästiku lisamine nurjus: $error';
  }

  @override
  String get adminLastExecution => 'Viimane hukkamine';

  @override
  String get adminTriggers => 'Päästikud';

  @override
  String get adminAddTrigger => 'Lisa päästik';

  @override
  String get adminNoTriggers => 'Päästikuid pole konfigureeritud';

  @override
  String get adminTriggerType => 'Päästiku tüüp';

  @override
  String get adminNoLimit => 'Piiramata';

  @override
  String adminHours(String hours) {
    return '$hours tund(a)';
  }

  @override
  String get adminDayOfWeek => 'Nädalapäev';

  @override
  String get adminSearchPlugins => 'Otsi pluginaid...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'Plugina ümberlülitamine nurjus: $error';
  }

  @override
  String get adminUninstallPlugin => 'Desinstallige pistikprogramm';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'Kas olete kindel, et soovite desinstallida \"$name\"?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'Plugina desinstallimine ebaõnnestus: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'Paketi installimine nurjus: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'Värskenduse installimine ebaõnnestus: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'Pluginate laadimine ebaõnnestus: $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'Ükski pistikprogramm ei vasta teie otsingule';

  @override
  String get adminNoPluginsInstalled => 'Pluginaid pole installitud';

  @override
  String adminInstallUpdate(String version) {
    return 'Installige värskendus (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'Kataloogi laadimine ebaõnnestus: $error';
  }

  @override
  String get adminNoPackagesMatchSearch =>
      'Ükski pakend ei vasta teie otsingule';

  @override
  String get adminNoPackagesAvailable => 'Paketid pole saadaval';

  @override
  String get adminExperimentalIntegration => 'Eksperimentaalne integratsioon';

  @override
  String get adminExperimentalWarning =>
      'Pistikprogrammide seadete integreerimine on veel eksperimentaalne. Mõnda seadete lehte ei pruugita õigesti renderdada.';

  @override
  String get continueAction => 'Jätka';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return '\"$name\" eemaldatakse pärast serveri taaskäivitamist';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'Desinstallimine ebaõnnestus: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return '\"$name\" värskendamine v$version...';
  }

  @override
  String adminPluginLoadFailed(String error) {
    return 'Plugina laadimine nurjus: $error';
  }

  @override
  String get adminPluginNotFound => 'Pluginat ei leitud';

  @override
  String adminPluginVersion(String version) {
    return 'Versioon $version';
  }

  @override
  String get adminEnablePlugin => 'Luba pistikprogramm';

  @override
  String get adminPluginSettingsPage => 'Pistikprogrammi seadete leht';

  @override
  String get adminRevisionHistory => 'Läbivaatamise ajalugu';

  @override
  String get adminNoChangelog => 'Muudatuste logi pole saadaval.';

  @override
  String get adminRemoveRepository => 'Eemalda hoidla';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'Kas olete kindel, et soovite \"$name\" eemaldada?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'Hoidlate salvestamine ebaõnnestus: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'Hoidlate laadimine ebaõnnestus: $error';
  }

  @override
  String get adminRepositoryNameHint => 'nt. Jellyfin stabiilne';

  @override
  String get adminRepositoryUrl => 'Hoidla URL';

  @override
  String get adminAddEntry => 'Lisa kirje';

  @override
  String get adminInvalidUrl => 'Vigane URL';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'Plugina seadeid ei saa laadida: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return '$uri ei saanud avada';
  }

  @override
  String get adminOpenInBrowser => 'Avage brauseris';

  @override
  String get adminOpenExternally => 'Avage väliselt';

  @override
  String get adminGeneralSettings => 'Üldsätted';

  @override
  String get adminServerName => 'Serveri nimi';

  @override
  String get adminPreferredMetadataCountry => 'Eelistatud metaandmete riik';

  @override
  String get adminCachePath => 'Vahemälu tee';

  @override
  String get adminMetadataPath => 'Metaandmete tee';

  @override
  String get adminLibraryScanConcurrency => 'Raamatukogu skannimise samaaegsus';

  @override
  String get adminParallelImageEncodingLimit =>
      'Kujutise paralleelse kodeerimise piirang';

  @override
  String get adminSlowResponseThreshold => 'Aeglase reageerimise lävi (ms)';

  @override
  String get adminBrandingLoadFailed => 'Brändiseadete laadimine ebaõnnestus';

  @override
  String get adminLoginDisclaimer => 'Sisselogimisest loobumine';

  @override
  String get adminLoginDisclaimerHint => 'HTML kuvatakse sisselogimisvormi all';

  @override
  String get adminCustomCss => 'Kohandatud CSS';

  @override
  String get adminCustomCssHint => 'Veebiliidesele rakendatud kohandatud CSS';

  @override
  String get adminEnableSplashScreen => 'Luba pritskuva';

  @override
  String get adminStreamingLoadFailed =>
      'Voogesituse seadete laadimine ebaõnnestus';

  @override
  String get adminStreamingDescription =>
      'Määrake kaugühenduste jaoks globaalsed voogesituse bitikiiruse piirangud.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'Kaugkliendi bitikiiruse limiit (Mbps)';

  @override
  String get adminLeaveEmptyForUnlimited => 'Jätke tühjaks või 0 piiramatuks';

  @override
  String get adminPlaybackLoadFailed =>
      'Taasesituse seadete laadimine ebaõnnestus';

  @override
  String get adminHardwareAcceleration => 'Riistvaraline kiirendus';

  @override
  String get adminVaapiDevice => 'VA-API seade';

  @override
  String get adminEnableHardwareEncoding => 'Luba riistvaraline kodeering';

  @override
  String get adminEnableHardwareDecoding => 'Riistvara dekodeerimise lubamine:';

  @override
  String get adminEncodingThreads => 'Kodeerimislõngad';

  @override
  String get adminAutomatic => '0 = automaatne';

  @override
  String get adminTranscodingTempPath => 'Transkodeerimise temp tee';

  @override
  String get adminEnableFallbackFont => 'Luba varufont';

  @override
  String get adminFallbackFontPath => 'Varufondi tee';

  @override
  String get adminAllowSegmentDeletion => 'Luba segmendi kustutamine';

  @override
  String get adminSegmentKeepSeconds => 'Segmendi säilitamine (sekundites)';

  @override
  String get adminThrottleBuffering => 'Drosselklapi puhverdus';

  @override
  String get adminTrickplayLoadFailed =>
      'Trickplay seadete laadimine ebaõnnestus';

  @override
  String get adminEnableHardwareAcceleration => 'Luba riistvaraline kiirendus';

  @override
  String get adminEnableKeyFrameExtraction =>
      'Luba ainult võtmeraami ekstraheerimine';

  @override
  String get adminKeyFrameSubtitle => 'Kiirem, kuid väiksem täpsus';

  @override
  String get adminScanBehavior => 'Skaneerimise käitumine';

  @override
  String get adminProcessPriority => 'Protsessi prioriteet';

  @override
  String get adminImageSettings => 'Pildi seaded';

  @override
  String get adminIntervalMs => 'Intervall (ms)';

  @override
  String get adminCaptureFrameSubtitle => 'Kui sageli kaadreid jäädvustada';

  @override
  String get adminWidthResolutions => 'Laiuse eraldusvõimed';

  @override
  String get adminTileWidth => 'Plaatide laius';

  @override
  String get adminTileHeight => 'Plaatide kõrgus';

  @override
  String get adminQualitySubtitle =>
      'Madalamad väärtused = parem kvaliteet, suuremad failid';

  @override
  String get adminProcessThreads => 'Töötle niidid';

  @override
  String get adminResumeLoadFailed => 'Jätkamisseadete laadimine ebaõnnestus';

  @override
  String get adminResumeDescription =>
      'Seadistage, millal tuleks sisu märkida osaliselt või täielikult esitatuks.';

  @override
  String get adminMinResumePercentage => 'Minimaalne jätkamise protsent';

  @override
  String get adminMinResumeSubtitle =>
      'Edenemise salvestamiseks tuleb sisu esitada sellest protsendist üle';

  @override
  String get adminMaxResumePercentage => 'Maksimaalne jätkamise protsent';

  @override
  String get adminMaxResumeSubtitle =>
      'Pärast seda protsenti loetakse sisu täielikult esitatuks';

  @override
  String get adminMinResumeDuration =>
      'Jätkamise minimaalne kestus (sekundites)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'Sellest lühemaid esemeid ei saa jätkata';

  @override
  String get adminMinAudiobookResume =>
      'Audioraamatute jätkamise minimaalne protsent';

  @override
  String get adminMaxAudiobookResume =>
      'Maksimaalne audioraamatu jätkamise protsent';

  @override
  String get adminNetworkingLoadFailed => 'Võrguseadete laadimine ebaõnnestus';

  @override
  String get adminNetworkingWarning =>
      'Võrguseadete muutmine võib nõuda serveri taaskäivitamist.';

  @override
  String get adminEnableRemoteAccess => 'Luba kaugjuurdepääs';

  @override
  String get ports => 'Sadamad';

  @override
  String get adminHttpPort => 'HTTP port';

  @override
  String get adminHttpsPort => 'HTTPS-port';

  @override
  String get adminPublicHttpsPort => 'Avalik HTTPS-port';

  @override
  String get adminBaseUrl => 'Baas-URL';

  @override
  String get adminBaseUrlHint => 'nt /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'Luba HTTPS';

  @override
  String get adminLocalNetwork => 'Kohalik võrk';

  @override
  String get adminLocalNetworkAddresses => 'Kohaliku võrgu aadressid';

  @override
  String get adminKnownProxies => 'Tuntud puhverserverid';

  @override
  String get adminRemoteIpFilter => 'Kaug-IP-filter';

  @override
  String get adminRemoteIpFilterEntries => 'Kaug-IP-filter';

  @override
  String get adminCertificatePath => 'Sertifikaadi tee';

  @override
  String get whitelist => 'Valge nimekiri';

  @override
  String get blacklist => 'Must nimekiri';

  @override
  String get notSet => 'Pole määratud';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'Metaandmete laadimine ebaõnnestus: $error';
  }

  @override
  String get adminRefreshMetadata => 'Värskenda metaandmeid';

  @override
  String get recursive => 'Rekursiivne';

  @override
  String get adminReplaceAllMetadata => 'Asendage kõik metaandmed';

  @override
  String get adminMetadataRefreshRequested =>
      'Taotleti metaandmete värskendamist';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'Metaandmete värskendamine ebaõnnestus: $error';
  }

  @override
  String get adminNoRemoteMatches => 'Kaugvasteid ei leitud';

  @override
  String get adminRemoteResults => 'Kaugtulemused';

  @override
  String get adminRemoteMetadataApplied => 'Kaugmetaandmed on rakendatud';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'Kaugotsing ebaõnnestus: $error';
  }

  @override
  String get adminUpdateContentType => 'Värskenda sisutüüpi';

  @override
  String get adminContentType => 'Sisu tüüp';

  @override
  String get adminContentTypeUpdated => 'Sisutüüp on värskendatud';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'Sisutüübi värskendamine ebaõnnestus: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'Metaandmete redaktori laadimine ebaõnnestus';

  @override
  String get adminNoPeopleEntries => 'Inimesi sissekandeid pole';

  @override
  String get adminNoExternalIds => 'Väliseid ID-sid pole saadaval';

  @override
  String adminImageUpdated(String imageType) {
    return '$imageType pilti värskendati';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'Pildi allalaadimine ebaõnnestus: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'Toetamata pildivorming';

  @override
  String get adminImageReadFailed => 'Valitud pildi lugemine ebaõnnestus';

  @override
  String adminImageUploaded(String imageType) {
    return '$imageType pilt on üles laaditud';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'Pildi üleslaadimine ebaõnnestus: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return 'Kustuta $imageType pilt';
  }

  @override
  String adminImageDeleted(String imageType) {
    return '$imageType pilt kustutatud';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'Pildi kustutamine ebaõnnestus: $error';
  }

  @override
  String get adminAllProviders => 'Kõik pakkujad';

  @override
  String get adminNoRemoteImages => 'Kaugpilte ei leitud';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'Tuneri leidmine ebaõnnestus: $error';
  }

  @override
  String get adminTunerTypeM3u => 'M3U tuuner';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'Fail või URL';

  @override
  String get adminTunerIpAddress => 'Tuuneri IP-aadress';

  @override
  String get adminTunerFriendlyName => 'Kuvatav nimi';

  @override
  String get adminTunerUserAgent => 'User agent';

  @override
  String get adminTunerCount => 'Samaaegsete ühenduste piirang';

  @override
  String get adminTunerCountHelp =>
      'Voogude maksimaalne arv, mida tuuner korraga lubab. Piiramatu jaoks määra 0.';

  @override
  String get adminTunerFallbackBitrate =>
      'Voogedastuse varubitikiiruse ülempiir';

  @override
  String get adminTunerImportFavoritesOnly => 'Impordi ainult lemmikkanalid';

  @override
  String get adminTunerAllowHwTranscoding =>
      'Luba riistvaraline transkodeerimine';

  @override
  String get adminTunerAllowFmp4 => 'Luba fMP4 transkodeerimiskonteiner';

  @override
  String get adminTunerAllowStreamSharing => 'Luba voo jagamine';

  @override
  String get adminTunerEnableStreamLooping => 'Luba voo kordamine';

  @override
  String get adminTunerIgnoreDts => 'Eira DTS-i';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'Loe sisendit algsel kaadrisagedusel';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'Fail või URL';

  @override
  String get adminXmltvMoviePrefix => 'Filmide eesliide';

  @override
  String get adminXmltvMovieCategories => 'Filmikategooriad';

  @override
  String get adminXmltvCategoriesHelp =>
      'Eralda mitu kategooriat püstkriipsuga.';

  @override
  String get adminXmltvKidsCategories => 'Lastesaadete kategooriad';

  @override
  String get adminXmltvNewsCategories => 'Uudistekategooriad';

  @override
  String get adminXmltvSportsCategories => 'Spordikategooriad';

  @override
  String get adminSdUsername => 'Kasutajanimi';

  @override
  String get adminSdPassword => 'Parool';

  @override
  String get adminSdCountry => 'Riik';

  @override
  String get adminSdCountrySelect => 'Vali riik';

  @override
  String get adminSdPostalCode => 'Postiindeks';

  @override
  String get adminEnableAllTuners => 'Luba kõik tuunerid';

  @override
  String adminTunerRemoveFailed(String error) {
    return 'Tuneri eemaldamine ebaõnnestus: $error';
  }

  @override
  String adminProviderRemoveFailed(String error) {
    return 'Teenusepakkuja eemaldamine ebaõnnestus: $error';
  }

  @override
  String get adminSeriesRecordingPath => 'Sarja salvestustee';

  @override
  String get adminMovieRecordingPath => 'Filmisalvestiste tee';

  @override
  String get adminGuideDaysAuto => 'Automaatne';

  @override
  String get adminRecordingPostProcessor => 'Järeltöötlusrakenduse tee';

  @override
  String get adminRecordingPostProcessorArgs => 'Järeltöötleja argumendid';

  @override
  String get adminSaveRecordingNfo => 'Salvesta salvestise NFO metaandmed';

  @override
  String get adminSaveRecordingImages => 'Salvesta salvestise pildid';

  @override
  String get adminLiveTvSectionPaths => 'Salvestamise teed';

  @override
  String get adminLiveTvSectionPostProcessing => 'Järeltöötlus';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'Seadete salvestamine ebaõnnestus: $error';
  }

  @override
  String get adminLiveTvLoadFailed =>
      'Otseülekande halduse laadimine ebaõnnestus';

  @override
  String get adminTunerDevices => 'Tuneri seadmed';

  @override
  String get adminNoTunerHosts => 'Ühtegi tuuneri hosti pole konfigureeritud';

  @override
  String get adminGuideProviders => 'Juhendi pakkujad';

  @override
  String get adminGuideRefreshStarted => 'Kavaandmete värskendamine alustatud';

  @override
  String get adminGuideRefreshUnavailable =>
      'Kava värskendamise ülesanne pole selles serveris saadaval.';

  @override
  String get adminNoListingProviders =>
      'Ühtegi loendi pakkujat pole konfigureeritud';

  @override
  String get adminSettingsSaved => 'Seaded salvestatud';

  @override
  String get adminBackupsNotAvailable =>
      'Varukoopiad pole selles serverijärgus saadaval.';

  @override
  String get adminRestoreWarning1 =>
      'Taastamine asendab KÕIK praegused serveri andmed varuandmetega.';

  @override
  String get adminRestoreWarning2 =>
      'Praegused serveri seaded, kasutajad ja teegi andmed kirjutatakse üle.';

  @override
  String get adminRestoreWarning3 => 'Server taaskäivitub pärast taastamist.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'Kas taastada varukoopia $name kohe?';
  }

  @override
  String get adminBackupsTitle => 'Varukoopiad';

  @override
  String get adminUnknownDate => 'Tundmatu kuupäev';

  @override
  String get adminUnnamedBackup => 'Nimetu varukoopia';

  @override
  String get adminApply => 'Rakenda';

  @override
  String get adminLogsTitle => 'Serveri logid';

  @override
  String get adminLogsNewestFirst => 'Kõige uuemad enne';

  @override
  String get adminLogsOldestFirst => 'Vanim esimene';

  @override
  String get adminLogsJustNow => 'Just praegu';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return '${minutes}m tagasi';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return '${hours}h tagasi';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return '${days}d tagasi';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return '$fileName laadimine nurjus';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count vasted';
  }

  @override
  String get adminLogViewerNoMatches => 'Ühtegi sobivat rida pole';

  @override
  String get adminMetadataEditorTitle => 'Metaandmete redaktor';

  @override
  String get adminMetadataIdentify => 'Tuvasta';

  @override
  String get adminMetadataType => 'Tüüp';

  @override
  String get adminMetadataDetails => 'Üksikasjad';

  @override
  String get adminMetadataExternalIds => 'Välised ID-d';

  @override
  String get adminMetadataImages => 'Pildid';

  @override
  String get adminMetadataFieldTitle => 'Pealkiri';

  @override
  String get adminMetadataFieldSortTitle => 'Sorteeri pealkiri';

  @override
  String get adminMetadataFieldOriginalTitle => 'Algne pealkiri';

  @override
  String get adminMetadataFieldPremiereDate =>
      'Esilinastuse kuupäev (AAAA-KK-PP)';

  @override
  String get adminMetadataFieldEndDate => 'Lõppkuupäev (AAAA-KK-PP)';

  @override
  String get adminMetadataFieldProductionYear => 'Tootmisaasta';

  @override
  String get adminMetadataFieldOfficialRating => 'Ametlik reiting';

  @override
  String get adminMetadataFieldCommunityRating => 'kogukonna reiting';

  @override
  String get adminMetadataFieldCriticRating => 'Kriitika hinnang';

  @override
  String get adminMetadataFieldCustomRating => 'Kohandatud vanusepiirang';

  @override
  String get adminMetadataFieldTagline => 'Tunnuslause';

  @override
  String get adminMetadataFieldOverview => 'Ülevaade';

  @override
  String get adminMetadataFieldDisplayOrder => 'Kuvamisjärjekord';

  @override
  String get adminMetadataDisplayOrderAired => 'Eetrijärjekord';

  @override
  String get adminMetadataDisplayOrderOriginalAirDate => 'Esmaeetri kuupäev';

  @override
  String get adminMetadataDisplayOrderAbsolute => 'Absoluutne';

  @override
  String get adminMetadataDisplayOrderDvd => 'DVD';

  @override
  String get adminMetadataDisplayOrderDigital => 'Digitaalne';

  @override
  String get adminMetadataDisplayOrderStoryArc => 'Süžeeliin';

  @override
  String get adminMetadataDisplayOrderProduction => 'Tootmisjärjekord';

  @override
  String get adminMetadataDisplayOrderTv => 'TV';

  @override
  String get adminMetadataDisplayOrderAlternate => 'Alternatiivne';

  @override
  String get adminMetadataDisplayOrderRegional => 'Piirkondlik';

  @override
  String get adminMetadataDisplayOrderAlternateDvd => 'Alternatiivne DVD';

  @override
  String get adminMetadataDisplayOrderDateModified => 'Muutmiskuupäev';

  @override
  String get adminMetadataDisplayOrderSortName => 'Sortimisnimi';

  @override
  String get adminMetadataDisplayOrderReleaseDate => 'Väljalaskekuupäev';

  @override
  String get adminMetadataSettings => 'Metaandmete seaded';

  @override
  String get adminMetadataDownloadLanguage => 'Eelistatud allalaadimiskeel';

  @override
  String get adminMetadataCountryRegion => 'Riik/piirkond';

  @override
  String get adminMetadataInheritHelp =>
      'Jäta see valikule „Vaikeväärtus”, et pärida seade ülemüksuselt või serveri vaikeväärtusest.';

  @override
  String get adminMetadataField3DFormat => '3D-vorming';

  @override
  String get adminMetadataPersonKindActor => 'Näitleja';

  @override
  String get adminMetadataPersonKindDirector => 'Režissöör';

  @override
  String get adminMetadataPersonKindComposer => 'Helilooja';

  @override
  String get adminMetadataPersonKindWriter => 'Stsenarist';

  @override
  String get adminMetadataPersonKindGuestStar => 'Külalistäht';

  @override
  String get adminMetadataPersonKindProducer => 'Produtsent';

  @override
  String get adminMetadataPersonKindConductor => 'Dirigent';

  @override
  String get adminMetadataPersonKindLyricist => 'Sõnade autor';

  @override
  String get adminMetadataPersonKindArranger => 'Arranžeerija';

  @override
  String get adminMetadataPersonKindEngineer => 'Heliinsener';

  @override
  String get adminMetadataPersonKindMixer => 'Miksija';

  @override
  String get adminMetadataPersonKindRemixer => 'Remiksija';

  @override
  String get adminMetadataPersonKindCreator => 'Looja';

  @override
  String get adminMetadataPersonKindArtist => 'Esitaja';

  @override
  String get adminMetadataPersonKindAlbumArtist => 'Albumi esitaja';

  @override
  String get adminMetadataPersonKindAuthor => 'Autor';

  @override
  String get adminMetadataPersonKindIllustrator => 'Illustraator';

  @override
  String get adminMetadataPersonKindPenciller => 'Pliiatsijoonistaja';

  @override
  String get adminMetadataPersonKindInker => 'Tušijoonistaja';

  @override
  String get adminMetadataPersonKindColorist => 'Kolorist';

  @override
  String get adminMetadataPersonKindLetterer => 'Kirjakujundaja';

  @override
  String get adminMetadataPersonKindCoverArtist => 'Kaanekunstnik';

  @override
  String get adminMetadataPersonKindEditor => 'Toimetaja';

  @override
  String get adminMetadataPersonKindTranslator => 'Tõlkija';

  @override
  String get adminMetadataPersonKindNarrator => 'Jutustaja';

  @override
  String get adminMetadataAirDays => 'Eetripäevad';

  @override
  String get adminMetadataLockItem =>
      'Lukusta see üksus, et vältida metaandmete edasisi muudatusi';

  @override
  String get adminMetadataEnabledFields => 'Lubatud väljad';

  @override
  String get adminMetadataEnabledFieldsHelp =>
      'Välja lukustamiseks ja selle andmete muutmise takistamiseks eemalda märge.';

  @override
  String get adminMetadataLockFieldName => 'Nimi';

  @override
  String get adminMetadataLockFieldOverview => 'Ülevaade';

  @override
  String get adminMetadataLockFieldGenres => 'Žanrid';

  @override
  String get adminMetadataLockFieldOfficialRating => 'Vanusepiirang';

  @override
  String get adminMetadataLockFieldCast => 'Inimesed';

  @override
  String get adminMetadataLockFieldProductionLocations => 'Tootmiskohad';

  @override
  String get adminMetadataLockFieldBirthLocation => 'Sünnikoht';

  @override
  String get adminMetadataLockFieldRuntime => 'Kestus';

  @override
  String get adminMetadataLockFieldStudios => 'Stuudiokorterid';

  @override
  String get adminMetadataLockFieldTags => 'Sildid';

  @override
  String get adminMetadataGenres => 'Žanrid';

  @override
  String get adminMetadataTags => 'Sildid';

  @override
  String get adminMetadataStudios => 'Stuudiokorterid';

  @override
  String get adminMetadataPeople => 'Inimesed';

  @override
  String get adminMetadataAddGenre => 'Lisa žanr';

  @override
  String get adminMetadataAddTag => 'Lisa silt';

  @override
  String get adminMetadataAddStudio => 'Lisa stuudio';

  @override
  String get adminMetadataAddPerson => 'Lisa inimene';

  @override
  String get adminMetadataEditPerson => 'Muuda isikut';

  @override
  String get adminMetadataRole => 'Roll';

  @override
  String get adminMetadataImagePrimary => 'Esmane';

  @override
  String get adminMetadataImageBackdrop => 'Taust';

  @override
  String get adminMetadataImageLogo => 'Logo';

  @override
  String get adminMetadataImageBanner => 'Bänner';

  @override
  String get adminMetadataImageThumb => 'Pöial';

  @override
  String get adminMetadataProvider => 'Pakkuja';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return '$imageType pilti värskendati';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return '$imageType pilt on üles laaditud';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return '$imageType pilt kustutatud';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'Pildi allalaadimine ebaõnnestus: $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'Valitud pildi lugemine ebaõnnestus';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'Pildi üleslaadimine ebaõnnestus: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return 'Kustuta $imageType pilt';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'See eemaldab elemendist praeguse pildi.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'Pildi kustutamine ebaõnnestus: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return 'Valige $imageType pilt';
  }

  @override
  String get adminMetadataUpload => 'Laadi üles';

  @override
  String get adminMetadataUpdate => 'Värskenda';

  @override
  String get adminMetadataRemoteImage => 'Kaugpilt';

  @override
  String get adminPluginsInstalled => 'Paigaldatud';

  @override
  String get adminPluginsCatalog => 'Kataloog';

  @override
  String get adminPluginsActive => 'Aktiivne';

  @override
  String get adminPluginsRestart => 'Taaskäivitage';

  @override
  String get adminPluginsRestartRequired => 'Vajalik on taaskäivitus';

  @override
  String get adminPluginsNoSearchResults =>
      'Ükski pistikprogramm ei vasta teie otsingule';

  @override
  String get adminPluginsNoneInstalled => 'Pluginaid pole installitud';

  @override
  String get adminPluginsNoneActive => 'Aktiivseid pistikprogramme pole';

  @override
  String get adminPluginsNoneRequireRestart =>
      'Ükski pistikprogramm ei vaja serveri taaskäivitamist';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'Värskendus on saadaval: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'Värskendus saadaval';

  @override
  String get adminPluginsPendingRemoval =>
      'Pärast taaskäivitamist ootel eemaldamine';

  @override
  String get adminPluginsChangesPending => 'Muudatused ootavad taaskäivitamist';

  @override
  String get adminPluginsEnable => 'Luba';

  @override
  String get adminPluginsDisable => 'Keela';

  @override
  String get adminPluginsInstallUpdate => 'Installige värskendus';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'Installige värskendus (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'Ükski pakend ei vasta teie otsingule';

  @override
  String get adminPluginsCatalogEmpty => 'Paketid pole saadaval';

  @override
  String adminPluginsInstalling(String name) {
    return '\"$name\" installitakse...';
  }

  @override
  String get adminPluginDetailExperimental => 'Eksperimentaalne integratsioon';

  @override
  String get adminPluginDetailExperimentalContent =>
      'Pistikprogrammide seadete integreerimine on veel eksperimentaalne. Mõnda välja või paigutust ei pruugita veel õigesti renderdada.';

  @override
  String get adminPluginDetailToggle404 =>
      'Plugina sisse- ja väljalülitamine ebaõnnestus. Server ei leidnud seda pistikprogrammi versiooni. Proovige pistikprogramme värskendada ja seejärel uuesti.';

  @override
  String get adminPluginDetailToggleDioError =>
      'Plugina sisse- ja väljalülitamine ebaõnnestus. Vaadake üksikasju serveri logidest.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return '$name Seaded';
  }

  @override
  String get adminPluginDetailDetails => 'Üksikasjad';

  @override
  String get adminPluginDetailDeveloper => 'Arendaja';

  @override
  String get adminPluginDetailRepository => 'Hoidla';

  @override
  String get adminPluginDetailBundled => 'Komplektis';

  @override
  String get adminPluginDetailEnablePlugin => 'Luba pistikprogramm';

  @override
  String get adminPluginDetailRestartRequired =>
      'Muudatuste jõustumiseks on vaja serveri taaskäivitamist.';

  @override
  String get adminPluginDetailRemovalPending =>
      'See pistikprogramm eemaldatakse pärast serveri taaskäivitamist.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'Sellel pistikprogrammil on tõrge ja see ei pruugi korralikult töötada.';

  @override
  String get adminPluginDetailNotSupported =>
      'Seda pistikprogrammi praegune serveriversioon ei toeta.';

  @override
  String get adminPluginDetailSuperseded =>
      'See pistikprogramm on asendatud uuema versiooniga.';

  @override
  String adminReposLoadFailed(String error) {
    return 'Hoidlate laadimine ebaõnnestus: $error';
  }

  @override
  String get adminReposRemoveTitle => 'Eemalda hoidla';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'Kas olete kindel, et soovite \"$name\" eemaldada?';
  }

  @override
  String get adminReposRemove => 'Eemalda';

  @override
  String adminReposSaveFailed(String error) {
    return 'Hoidlate salvestamine ebaõnnestus: $error';
  }

  @override
  String get adminReposEmpty => 'Hoidlaid pole konfigureeritud';

  @override
  String get adminReposEmptySubtitle =>
      'Saadaolevate pistikprogrammide sirvimiseks lisage hoidla';

  @override
  String get adminReposUnnamed => '(nimetu)';

  @override
  String get adminReposEditTitle => 'Redigeeri hoidlat';

  @override
  String get adminReposAddTitle => 'Lisa hoidla';

  @override
  String get adminReposUrl => 'Hoidla URL';

  @override
  String get adminReposNameHint => 'nt. Jellyfin stabiilne';

  @override
  String get adminPluginSettingsInvalidUrl => 'Vigane URL';

  @override
  String get adminGeneralSettingsTitle => 'Üldsätted';

  @override
  String get adminGeneralMetadataLanguage => 'Eelistatud metaandmete keel';

  @override
  String get adminGeneralMetadataLanguageHint => 'nt. et, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'Eelistatud metaandmete riik';

  @override
  String get adminGeneralMetadataCountryHint => 'nt. USA, DE, FR';

  @override
  String get adminGeneralLibraryScanConcurrency =>
      'Raamatukogu skannimise samaaegsus';

  @override
  String get adminGeneralImageEncodingLimit =>
      'Kujutise paralleelse kodeerimise piirang';

  @override
  String get adminUnknownError => 'Tundmatu viga';

  @override
  String get adminBrowse => 'Sirvige';

  @override
  String get adminCloseBrowser => 'Sulgege brauser';

  @override
  String get adminNetworkingTitle => 'Võrgustiku loomine';

  @override
  String get adminNetworkingRestartWarning =>
      'Võrguseadete muutmine võib nõuda serveri taaskäivitamist.';

  @override
  String get adminNetworkingEnableHttps => 'Luba HTTPS';

  @override
  String get adminNetworkingAddressHint => 'nt. 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'Tuntud puhverserverid';

  @override
  String get adminNetworkingProxyHint => 'nt. 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'Valge nimekiri';

  @override
  String get adminNetworkingBlacklist => 'Must nimekiri';

  @override
  String get adminNetworkingAddEntry => 'Lisa kirje';

  @override
  String get adminBrandingTitle => 'Bränding';

  @override
  String get adminBrandingLoginDisclaimer => 'Sisselogimisest loobumine';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'HTML kuvatakse sisselogimisvormi all';

  @override
  String get adminBrandingCustomCss => 'Kohandatud CSS';

  @override
  String get adminBrandingCustomCssHint =>
      'Veebiliidesele rakendatud kohandatud CSS';

  @override
  String get adminBrandingEnableSplash => 'Luba pritskuva';

  @override
  String get adminBrandingSplashUpload => 'Laadi pilt üles';

  @override
  String get adminBrandingSplashUploaded => 'Avakuva uuendatud';

  @override
  String get adminBrandingSplashUploadFailed =>
      'Avakuva üleslaadimine ebaõnnestus';

  @override
  String get adminBrandingSplashDeleted => 'Avakuva eemaldatud';

  @override
  String get adminBrandingNoSplash => 'Kohandatud avakuva puudub';

  @override
  String get adminPlaybackHwAccel => 'Riistvaraline kiirendus';

  @override
  String get adminPlaybackHwAccelLabel => 'Riistvaraline kiirendus';

  @override
  String get adminPlaybackEnableHwEncoding => 'Luba riistvaraline kodeering';

  @override
  String get adminPlaybackQsvDevice => 'QSV seade';

  @override
  String get adminPlaybackEnhancedNvdec => 'Luba täiustatud NVDEC dekooder';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'Eelista süsteemi algset riistvaralist dekooderit';

  @override
  String get adminPlaybackColorDepth10Hevc => '10-bitine HEVC dekodeerimine';

  @override
  String get adminPlaybackColorDepth10Vp9 => '10-bitine VP9 dekodeerimine';

  @override
  String get adminPlaybackColorDepth10HevcRext =>
      'HEVC RExt 8/10-bitine dekodeerimine';

  @override
  String get adminPlaybackColorDepth12HevcRext =>
      'HEVC RExt 12-bitine dekodeerimine';

  @override
  String get adminPlaybackHwEncodingSection => 'Riistvaraline kodeerimine';

  @override
  String get adminPlaybackAllowHevcEncoding => 'Luba HEVC kodeerimine';

  @override
  String get adminPlaybackAllowAv1Encoding => 'Luba AV1 kodeerimine';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Luba Inteli väikese energiatarbega H.264 kooder';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Luba Inteli väikese energiatarbega HEVC kooder';

  @override
  String get adminPlaybackToneMapping => 'Toonivastendus';

  @override
  String get adminPlaybackEnableTonemapping => 'Luba toonivastendus';

  @override
  String get adminPlaybackEnableVppTonemapping => 'Luba VPP toonivastendus';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'Luba VideoToolboxi toonivastendus';

  @override
  String get adminPlaybackTonemappingAlgorithm => 'Toonivastenduse algoritm';

  @override
  String get adminPlaybackTonemappingMode => 'Toonivastenduse režiim';

  @override
  String get adminPlaybackTonemappingRange => 'Toonivastenduse vahemik';

  @override
  String get adminPlaybackTonemappingDesat =>
      'Toonivastenduse küllastuse vähendamine';

  @override
  String get adminPlaybackTonemappingPeak => 'Toonivastenduse tipptase';

  @override
  String get adminPlaybackTonemappingParam => 'Toonivastenduse parameeter';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'VPP toonivastenduse heledus';

  @override
  String get adminPlaybackVppTonemappingContrast =>
      'VPP toonivastenduse kontrastsus';

  @override
  String get adminPlaybackEncoderPreset => 'Koodri eelseadistus';

  @override
  String get adminPlaybackH264Crf => 'H.264 kodeerimise CRF';

  @override
  String get adminPlaybackH265Crf => 'H.265 (HEVC) kodeerimise CRF';

  @override
  String get adminPlaybackDeinterlaceMethod =>
      'Ülerealaotuse eemaldamise meetod';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'Kahekordista kaadrisagedus ülerealaotuse eemaldamisel';

  @override
  String get adminPlaybackAudioSection => 'Heli';

  @override
  String get adminPlaybackEnableAudioVbr => 'Luba heli VBR-kodeerimine';

  @override
  String get adminPlaybackDownmixBoost => 'Heli allamiksimise võimendus';

  @override
  String get adminPlaybackDownmixAlgorithm => 'Stereo allamiksimise algoritm';

  @override
  String get adminPlaybackMaxMuxingQueue =>
      'Multipleksimisjärjekorra maksimaalne suurus';

  @override
  String get adminPlaybackAutoOption => 'Automaatne';

  @override
  String get adminPlaybackEncoding => 'Kodeerimine';

  @override
  String get adminPlaybackEncodingThreads => 'Kodeerimislõngad';

  @override
  String get adminPlaybackFallbackFont => 'Luba varufont';

  @override
  String get adminPlaybackFallbackFontPath => 'Varufondi tee';

  @override
  String get adminPlaybackStreaming => 'Voogesitus';

  @override
  String get adminResumeVideo => 'Video';

  @override
  String get adminResumeAudiobooks => 'Audioraamatud';

  @override
  String get adminStreamingBitrateLimit =>
      'Kaugkliendi bitikiiruse limiit (Mbps)';

  @override
  String get adminStreamingBitrateLimitHint =>
      'Jätke tühjaks või 0 piiramatuks';

  @override
  String get adminTrickplayHwAccel => 'Luba riistvaraline kiirendus';

  @override
  String get adminTrickplayHwEncoding => 'Luba riistvaraline kodeering';

  @override
  String get adminTrickplayKeyFrameOnly =>
      'Luba ainult võtmeraami ekstraheerimine';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle =>
      'Kiirem, kuid väiksem täpsus';

  @override
  String get adminTrickplayNonBlocking => 'Mitteblokeeriv';

  @override
  String get adminTrickplayBlocking => 'Blokeerimine';

  @override
  String get adminTrickplayPriorityHigh => 'Kõrge';

  @override
  String get adminTrickplayPriorityAboveNormal => 'Üle normaalse';

  @override
  String get adminTrickplayPriorityNormal => 'Tavaline';

  @override
  String get adminTrickplayPriorityBelowNormal => 'Alla normaalse';

  @override
  String get adminTrickplayPriorityIdle => 'Tühikäik';

  @override
  String get adminTrickplayImageSettings => 'Pildi seaded';

  @override
  String get adminTrickplayInterval => 'Intervall (ms)';

  @override
  String get adminTrickplayIntervalSubtitle =>
      'Kui sageli kaadreid jäädvustada';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'Komaga eraldatud pikslilaiused (nt 320)';

  @override
  String get adminTrickplayQuality => 'Kvaliteet';

  @override
  String get adminTrickplayQScale => 'Kvaliteedi skaala';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'Madalamad väärtused = parem kvaliteet, suuremad failid';

  @override
  String get adminTrickplayJpegQuality => 'JPEG kvaliteet';

  @override
  String get adminTrickplayProcessing => 'Töötlemine';

  @override
  String get adminTasksEmpty => 'Ajastatud ülesandeid ei leitud';

  @override
  String get adminTasksNoFilterMatch =>
      'Praegusele filtrile ei vasta ükski ülesanne';

  @override
  String get adminTaskCancelling => 'Tühistamine...';

  @override
  String get adminTaskRunning => 'Jooksmine...';

  @override
  String get adminTaskNeverRun => 'Ärge kunagi jookske';

  @override
  String get adminTaskStop => 'Peata';

  @override
  String get adminRunningTasks => 'Töötavad ülesanded';

  @override
  String get adminTaskRun => 'Jookse';

  @override
  String get adminTaskDetailLastExecution => 'Viimane hukkamine';

  @override
  String get adminTaskDetailStarted => 'Alustatud';

  @override
  String get adminTaskDetailEnded => 'Lõppenud';

  @override
  String get adminTaskDetailDuration => 'Kestus';

  @override
  String get adminTaskDetailErrorLabel => 'Viga:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'Iga päev aadressil $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'Iga $day kell $time';
  }

  @override
  String get adminTaskTriggerStartup => 'Rakenduse käivitamisel';

  @override
  String get adminTaskTriggerTypeDaily => 'Igapäevane';

  @override
  String get adminTaskTriggerTypeWeekly => 'Iganädalane';

  @override
  String get adminTaskTriggerTypeInterval => 'Vahepeal';

  @override
  String get adminTaskTriggerIntervalLabel => 'Intervall';

  @override
  String get adminTaskTriggerEveryHour => 'Iga tund';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tundi',
      one: '1 tund',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'Aeg';

  @override
  String get adminActivityJustNow => 'Just praegu';

  @override
  String get adminActivityLastHour => 'Viimane tund';

  @override
  String get adminActivityToday => 'Täna';

  @override
  String get adminActivityYesterday => 'eile';

  @override
  String get adminActivityOlder => 'Vanemad';

  @override
  String adminActivityDaysAgo(int days) {
    return '${days}d tagasi';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return '${hours}h tagasi';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return '${minutes}m tagasi';
  }

  @override
  String get adminActivityNow => 'nüüd';

  @override
  String adminActivityMinutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String adminActivityHoursShort(int hours) {
    return '$hours t';
  }

  @override
  String adminActivityDaysShort(int days) {
    return '$days p';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$day.$month.';
  }

  @override
  String get adminTrickplayDescription =>
      'Konfigureerige eelvaate pisipiltide jaoks trickplay-piltide genereerimine.';

  @override
  String get adminNetworkingPublicHttpsPort => 'Avalik HTTPS-port';

  @override
  String get adminNetworkingBaseUrl => 'Baas-URL';

  @override
  String get adminNetworkingBaseUrlHint => 'nt /jellyfin';

  @override
  String get adminNetworkingPublicHttpPort => 'Avalik HTTP port';

  @override
  String get adminNetworkingRequireHttps => 'Nõua HTTPS-i';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'Suuna kõik kaugpäringud HTTPS-ile. Ei avalda mõju, kui serveril pole kehtivat sertifikaati.';

  @override
  String get adminNetworkingCertPassword => 'Sertifikaadi parool';

  @override
  String get adminNetworkingEnableIpv4 => 'Luba IPv4';

  @override
  String get adminNetworkingEnableIpv6 => 'Luba IPv6';

  @override
  String get adminNetworkingLocalSubnets => 'Kohtvõrgud';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'Kaug-IP-filter';

  @override
  String get adminPlaybackVaapiDevice => 'VA-API seade';

  @override
  String get adminPlaybackAutomatic => '0 = automaatne';

  @override
  String get adminPlaybackTranscodeTempPath => 'Transkodeerimise temp tee';

  @override
  String get adminPlaybackSegmentDeletion => 'Luba segmendi kustutamine';

  @override
  String get adminPlaybackSegmentKeep => 'Segmendi säilitamine (sekundites)';

  @override
  String get adminPlaybackThrottleBuffering => 'Drosselklapi puhverdus';

  @override
  String get adminPlaybackThrottleDelay => 'Piiramise viivitus (sekundites)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'Luba subtiitrite eraldamine lennult';

  @override
  String get adminResumeMinPct => 'Minimaalne jätkamise protsent';

  @override
  String get adminResumeMinPctSubtitle =>
      'Edenemise salvestamiseks tuleb sisu esitada sellest protsendist üle';

  @override
  String get adminResumeMaxPct => 'Maksimaalne jätkamise protsent';

  @override
  String get adminResumeMaxPctSubtitle =>
      'Pärast seda protsenti loetakse sisu täielikult esitatuks';

  @override
  String get adminResumeMinDuration =>
      'Jätkamise minimaalne kestus (sekundites)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'Sellest lühemaid esemeid ei saa jätkata';

  @override
  String get adminTrickplayScanBehavior => 'Skaneerimise käitumine';

  @override
  String get adminTrickplayProcessPriority => 'Protsessi prioriteet';

  @override
  String get adminTrickplayTileWidth => 'Plaatide laius';

  @override
  String get adminTrickplayTileHeight => 'Plaatide kõrgus';

  @override
  String get adminTrickplayProcessThreads => 'Töötle niidid';

  @override
  String get adminTrickplayWidthResolutions => 'Laiuse eraldusvõimed';

  @override
  String get adminMetadataDefault => 'Vaikimisi';

  @override
  String get adminMetadataContentTypeUpdated => 'Sisutüüp on värskendatud';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'Sisutüübi värskendamine ebaõnnestus: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold =>
      'Aeglase reageerimise lävi (ms)';

  @override
  String get adminGeneralEnableSlowResponse => 'Luba aeglase vastuse hoiatused';

  @override
  String get adminGeneralQuickConnect => 'Luba Quick Connect';

  @override
  String get adminGeneralSectionServer => 'Server';

  @override
  String get adminGeneralSectionMetadata => 'Metaandmed';

  @override
  String get adminGeneralSectionPaths => 'Teed';

  @override
  String get adminGeneralSectionPerformance => 'Jõudlus';

  @override
  String get adminGeneralCachePath => 'Vahemälu tee';

  @override
  String get adminGeneralMetadataPath => 'Metaandmete tee';

  @override
  String get adminGeneralServerName => 'Serveri nimi';

  @override
  String get adminGeneralDisplayLanguage => 'Eelistatud kuvakeel';

  @override
  String get adminSettingsLoadFailed => 'Seadete laadimine ebaõnnestus';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'Vastendite värskendamine ebaõnnestus: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'Ajapiirang: $duration';
  }

  @override
  String get folders => 'Kaustad';

  @override
  String get libraries => 'Meediakogud';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay on keelatud';

  @override
  String get syncPlayDisabledMessage =>
      'Sünkroonitud taasesituse kasutamiseks lubage seadetes SyncPlay.';

  @override
  String get syncPlayServerUnsupportedTitle => 'Serverit ei toetata';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'SyncPlay nõuab Jellyfini serverit. Praegune server seda ei toeta.';

  @override
  String get syncPlayGroupFallbackName => 'SyncPlay grupp';

  @override
  String get syncPlayGroupTooltip => 'SyncPlay grupp';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# osalejat',
      one: '# osaleja',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'Ignoreeri ootamist';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'Ärge hoidke rühma üleval, kui seade puhverdab';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'Jätkake kohapeal, ootamata aeglaseid liikmeid';

  @override
  String get syncPlayRepeat => 'Korda';

  @override
  String get syncPlayRepeatSubtitle => 'Korda ühte üksust või kogu järjekorda';

  @override
  String get syncPlayRepeatOne => 'Üks';

  @override
  String get syncPlayShuffleSubtitle =>
      'Esita järjekorda järjest või juhuslikult';

  @override
  String get syncPlayShuffleModeShuffled => 'Segatud';

  @override
  String get syncPlayShuffleModeSorted => 'Sorteeritud';

  @override
  String get syncPlayParticipantYou => 'Sina';

  @override
  String syncPlayGroupSubtitle(String participants, String detail) {
    return '$participants · $detail';
  }

  @override
  String get syncPlayNothingQueued => 'järjekorras pole veel midagi';

  @override
  String get syncPlayOthersCanJoinHint =>
      'Teised saavad liituda oma SyncPlay ekraanilt seni, kuni see rühm on olemas.';

  @override
  String get syncPlaySyncCurrentQueue =>
      'Sünkrooni praegune taasesitusjärjekord';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'Asendage rühmajärjekord kohapeal esitatavaga';

  @override
  String get syncPlayLeaveGroup => 'Lahku rühmast';

  @override
  String get syncPlayGroupQueue => 'Grupi järjekord';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'Üksus $index';
  }

  @override
  String get syncPlayPlayNow => 'Mängi nüüd';

  @override
  String get syncPlayCreateNewGroup => 'Looge uus grupp';

  @override
  String get syncPlayCreateGroupSubtitle => 'Vaata koos kõigiga, kes liituvad';

  @override
  String get syncPlayGroupName => 'Grupi nimi';

  @override
  String get syncPlayDefaultGroupName => 'Minu SyncPlay grupp';

  @override
  String get syncPlayCreateGroup => 'Loo grupp';

  @override
  String get syncPlayAvailableGroups => 'Saadaolevad rühmad';

  @override
  String syncPlayAvailableGroupsCount(int count) {
    return 'Saadaolevad grupid · $count';
  }

  @override
  String get syncPlayNoGroupsAvailable => 'Ühtegi rühma pole saadaval';

  @override
  String get syncPlayNoGroupsAvailableHint =>
      'Siin kuvatakse grupid, mille teised selles serveris loovad.';

  @override
  String get syncPlayJoinGroupQuestion => 'Kas liituda SyncPlay grupiga?';

  @override
  String get syncPlayJoinGroupWarning =>
      'SyncPlay grupiga liitumine võib teie praeguse taasesitusjärjekorra asendada. Kas jätkata?';

  @override
  String get syncPlayJoinReplacesQueueNote =>
      'Grupiga liitumine võib sinu praeguse taasesitusjärjekorra asendada.';

  @override
  String get syncPlayJoin => 'Liitu';

  @override
  String get syncPlayStateIdle => 'Tühikäik';

  @override
  String get syncPlayStateWaiting => 'Ootan';

  @override
  String get syncPlayStatePaused => 'Peatatud';

  @override
  String get syncPlayStatePlaying => 'Mängib';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName liitus SyncPlay grupiga';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName lahkus SyncPlay grupist';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'SyncPlay juurdepääs keelatud';

  @override
  String get syncPlayAccessDeniedMessage =>
      'Teil pole juurdepääsu ühele või mitmele selle SyncPlay grupi üksusele. Paluge rühma omanikul kinnitada teegi õigused või valida mõni muu järjekord.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'Taasesituse sünkroonimine $groupName';
  }

  @override
  String get voiceSearchUnavailable => 'Häälotsing pole saadaval.';

  @override
  String get dolbyVisionDirectPlayFailedTitle =>
      'Dolby Vision Direct Play ebaõnnestus';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'Selle Dolby Visioni voo otseesituse käivitamine ebaõnnestus. Kas proovida serveri ümberkodeerimist uuesti kasutada?';

  @override
  String get retryWithTranscode => 'Proovige uuesti ümberkodeerimisega';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Visioni ei toetata';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'See seade ei saa Dolby Visioni sisu otse dekodeerida. Kasutage HDR10 varuvarianti või taotlege serveri ümberkodeerimist.';

  @override
  String get rememberMyChoice => 'Pidage meeles minu valikut';

  @override
  String get playHdr10Fallback => 'Esitage HDR10 varuvarianti';

  @override
  String get requestTranscode => 'Küsi transkodeerimist';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'leitud # rida',
      one: 'leitud # rida',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Vaata kõiki';

  @override
  String get noItems => 'Üksusi pole';

  @override
  String get switchUser => 'Vaheta kasutajat';

  @override
  String get remoteControl => 'Kaugjuhtimispult';

  @override
  String get mediaBarLoading => 'Meediumiriba laadimine...';

  @override
  String get mediaBarError => 'Meediumiriba laadimine ebaõnnestus';

  @override
  String get offlineServerUnavailable =>
      'Internetiga ühendatud, kuid praegune server pole saadaval.';

  @override
  String get offlineNoInternet =>
      'Olete võrguühenduseta. Saadaval on ainult allalaaditud sisu.';

  @override
  String get offlineFileNotAvailable => 'Fail pole saadaval';

  @override
  String get offlineSwitchServer => 'Vaheta serverit';

  @override
  String get offlineSavedMedia => 'Salvestatud meedia';

  @override
  String get offlineBannerTitle => 'Oled võrguühenduseta';

  @override
  String get offlineBannerSubtitle => 'Näitame sinu allalaadimisi';

  @override
  String get serverUnreachableBannerTitle => 'Serveriga ei saa ühendust';

  @override
  String get serverUnreachableBannerSubtitle =>
      'Esitame allalaadimistest, kuni ühendus taastub';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'Kaugesitus';

  @override
  String castControlFailed(String error) {
    return 'Ülekande juhtimine ebaõnnestus: $error';
  }

  @override
  String castKindControls(String kind) {
    return '$kind Juhtelemendid';
  }

  @override
  String get castDeviceVolume => 'Seadme helitugevus';

  @override
  String get castVolumeUnavailable => 'Pole saadaval';

  @override
  String castStopKind(String kind) {
    return 'Peata $kind';
  }

  @override
  String get audioLabel => 'Heli';

  @override
  String get subtitlesLabel => 'Subtiitrid';

  @override
  String get pinConfirmTitle => 'Kinnitage PIN-kood';

  @override
  String get pinSetTitle => 'Määra PIN';

  @override
  String get pinEnterTitle => 'Sisestage PIN-kood';

  @override
  String get pinReenterToConfirm => 'Kinnitamiseks sisestage PIN-kood uuesti';

  @override
  String pinEnterNDigit(int length) {
    return 'Sisestage $length-kohaline PIN-kood';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'Sisestage oma $length-kohaline PIN-kood';
  }

  @override
  String get kidsMode => 'Lasterežiim';

  @override
  String get kidsModeSubtitle =>
      'Lihtsusta rakendust ja lukusta väljumine PIN-koodiga';

  @override
  String get kidsModeExit => 'Välju lasterežiimist';

  @override
  String get kidsModeExitSubtitle =>
      'Sisesta täisrakenduse taastamiseks oma PIN-kood';

  @override
  String get kidsModeNoPin =>
      'Selles seadmes pole lasterežiimi PIN-koodi määratud, seega jääb lasterežiim sisse. Rakenduse andmete kustutamine lülitab selle välja.';

  @override
  String get kidsShowsTitle => 'Minu sarjad';

  @override
  String get kidsShowsSayIt => 'Ütle see';

  @override
  String get kidsShowsSpellIt => 'Vali tähed';

  @override
  String get kidsShowsEmpty => 'Siin pole veel ühtegi sarja';

  @override
  String get kidsSpellPickLetter => 'Vali täht';

  @override
  String kidsSpellNoMatch(String letters) {
    return 'Nimega „$letters” pole midagi';
  }

  @override
  String get kidsSpellTryAnother => 'Proovi teist tähte või vali üks neist';

  @override
  String get kidsMoviesTitle => 'Minu filmid';

  @override
  String get kidsMoviesEmpty => 'Siin pole veel ühtegi filmi';

  @override
  String get kidsGamesTitle => 'Minu mängud';

  @override
  String get kidsGamesEmpty => 'Siin pole veel ühtegi mängu';

  @override
  String kidsHomeGreeting(String name) {
    return 'Hei, $name!';
  }

  @override
  String kidsModeAsk(String names) {
    return 'Küsi luba: $names';
  }

  @override
  String get kidsModeAskSubtitle =>
      'Saadab neile sõnumi lasterežiimi väljalülitamiseks';

  @override
  String kidsModeAskOr(String first, String last) {
    return '$first või $last';
  }

  @override
  String kidsModeAskWaiting(String names) {
    return 'Ootame vastust: $names';
  }

  @override
  String kidsModeAskYes(String title) {
    return '$title ütles jah';
  }

  @override
  String kidsModeAskNo(String title) {
    return '$title ütles, et mitte praegu';
  }

  @override
  String get kidsModeAskEnded =>
      'Keegi ei vastanud. Saad hiljem uuesti küsida.';

  @override
  String get kidsModeAskFailed => 'Sõnum ei läinud kohale. Proovi uuesti.';

  @override
  String kidsAskTitle(String name) {
    return '$name soovib lasterežiimist väljuda';
  }

  @override
  String kidsAskBody(String name) {
    return 'Kinnitamine lülitab lasterežiimi välja seadmes, mida $name kasutab.';
  }

  @override
  String kidsAskApproved(String name) {
    return 'Lasterežiim lülitatakse kasutajal $name välja';
  }

  @override
  String kidsAskDenied(String name) {
    return 'Lasterežiim jääb kasutajal $name sisse';
  }

  @override
  String kidsAskAlreadyAnswered(String title) {
    return '$title on juba vastanud';
  }

  @override
  String get kidsAskGone => 'See palve on lõppenud';

  @override
  String get kidsAskInKidsMode =>
      'See seade on lasterežiimis, seega peab täiskasvanu vastama oma seadmes.';

  @override
  String kidsModePinToSwitchUser(String name) {
    return 'Sisesta lasterežiimi PIN-kood, et lülituda kasutajale $name';
  }

  @override
  String get kidsPlayerWords => 'Sõnad ekraanil';

  @override
  String get kidsPlayerAlmostDone => 'Peaaegu läbi!';

  @override
  String get pinIncorrect => 'Vale PIN-kood';

  @override
  String pinTryAgainIn(String wait) {
    return 'Liiga palju katseid. Ooteaeg enne uut katset: $wait.';
  }

  @override
  String get pinMismatch => 'PIN-koodid ei ühti';

  @override
  String get pinForgot => 'Unustasite PIN-koodi?';

  @override
  String get pinClear => 'Tühjenda';

  @override
  String get pinBackspace => 'Tagasilükkeklahv';

  @override
  String get quickConnectAuthorized => 'Quick Connecti taotlus on lubatud.';

  @override
  String get quickConnectInvalidOrExpired =>
      'Quick Connecti kood on kehtetu või aegunud.';

  @override
  String get quickConnectNotSupported =>
      'Quick Connecti ei toetata selles serveris.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Quick Connecti koodi autoriseerimine ebaõnnestus.';

  @override
  String get quickConnectDisabled =>
      'Quick Connect on selles serveris keelatud.';

  @override
  String get quickConnectForbidden =>
      'Teie konto ei saa seda Quick Connecti taotlust autoriseerida.';

  @override
  String get quickConnectNotFound =>
      'Quick Connecti koodi ei leitud. Proovige uut koodi.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Quick Connect ebaõnnestus: $message';
  }

  @override
  String get quickConnectEnterCode => 'Sisestage kood';

  @override
  String get quickConnectAuthorize => 'Volita';

  @override
  String remoteCommandFailed(String error) {
    return 'Käsk ebaõnnestus: $error';
  }

  @override
  String get remoteControlTitle => 'Kaugjuhtimispult';

  @override
  String get remoteFailedToLoadSessions => 'Seansside laadimine ebaõnnestus';

  @override
  String get remoteNoSessions => 'Kontrollitavaid seansse pole';

  @override
  String get remoteStartPlayback => 'Alustage taasesitust teises seadmes';

  @override
  String get unknownUser => 'Tundmatu';

  @override
  String get unknownItem => 'Tundmatu';

  @override
  String get remoteNothingPlaying => 'Sellel seansil ei mängita midagi';

  @override
  String get castingStarted => 'Ülekandmine algas valitud seadmes';

  @override
  String castingFailed(String error) {
    return 'Ülekandmise alustamine ebaõnnestus: $error';
  }

  @override
  String get noRemoteDevices => 'Kaugesituse seadmeid pole saadaval.';

  @override
  String get noRemoteDevicesIos =>
      'Kaugesituse seadmeid pole saadaval.\n\niOS-is ei pruugi AirPlay sihtmärgid simulaatoris saadaval olla.';

  @override
  String get trackActionPlayNext => 'Mängi edasi';

  @override
  String get trackActionViewDetails => 'Kuva üksikasjad';

  @override
  String get trackActionAddToQueue => 'Lisa järjekorda';

  @override
  String get trackActionAddToPlaylist => 'Lisa esitusloendisse';

  @override
  String get trackActionCancelDownload => 'Tühista allalaadimine';

  @override
  String get trackActionDeleteFromPlaylist => 'Kustuta esitusloendist';

  @override
  String get trackActionMoveUp => 'Liigu üles';

  @override
  String get trackActionMoveDown => 'Liigu alla';

  @override
  String get trackActionRemoveFromFavorites => 'Eemalda lemmikutest';

  @override
  String get trackActionAddToFavorites => 'Lisa lemmikute hulka';

  @override
  String get trackActionGoToAlbum => 'Minge albumisse';

  @override
  String get trackActionGoToArtist => 'Mine Artist';

  @override
  String trackActionDownloading(String name) {
    return '$name allalaadimine...';
  }

  @override
  String get trackActionDeletedFile => 'Allalaaditud fail on kustutatud';

  @override
  String get trackActionDeleteFileFailed =>
      'Allalaaditud faili ei saanud kustutada';

  @override
  String get shuffleBy => 'Juhuslikult';

  @override
  String get shuffleLibrary => 'Meediakogu';

  @override
  String get shuffleGenre => 'Žanr';

  @override
  String get posterDisplayTitle => 'Ekraan';

  @override
  String get posterImageType => 'Pildi tüüp';

  @override
  String get imageTypePoster => 'Plakat';

  @override
  String get imageTypeThumbnail => 'Pisipilt';

  @override
  String get imageTypeBanner => 'Bänner';

  @override
  String get playlistAddFailed => 'Esitusloendisse lisamine ebaõnnestus';

  @override
  String get playlistCreateFailed => 'Esitusloendi loomine ebaõnnestus';

  @override
  String get playlistNew => 'Uus esitusloend';

  @override
  String get playlistCreate => 'Loo';

  @override
  String get playlistCreateNew => 'Loo uus esitusloend';

  @override
  String get playlistNoneFound => 'Esitusloendeid ei leitud';

  @override
  String get addToPlaylist => 'Lisa esitusloendisse';

  @override
  String get removeFromPlaylist => 'Eemalda esitusloendist';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return 'Kas eemaldada $item esitusloendist $playlist?';
  }

  @override
  String get removeFromPlaylistFailed =>
      'Esitusloendist eemaldamine ebaõnnestus';

  @override
  String get lyricsNotAvailable => 'Laulusõnu pole saadaval';

  @override
  String get upNext => 'Üles Järgmine';

  @override
  String get playNext => 'Mängi edasi';

  @override
  String get stillWatchingContent =>
      'Taasesitus on peatatud. Kas sa ikka vaatad?';

  @override
  String get stillWatchingStop => 'Peata';

  @override
  String get stillWatchingContinue => 'Jätka';

  @override
  String skipSegment(String segment) {
    return 'Jäta vahele $segment';
  }

  @override
  String get liveTv => 'Otse-TV';

  @override
  String get continueWatchingAndNextUp => 'Jätkake vaatamist ja järgmist';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'Allalaadimine $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return 'Allalaadimine $fileName';
  }

  @override
  String get nextEpisode => 'Järgmine episood';

  @override
  String get moreFromThisSeason => 'Veel sellest hooajast';

  @override
  String get playerTooltipPlaybackSpeed => 'Taasesituse kiirus';

  @override
  String get playerTooltipCastControls => 'Cast juhtnupud';

  @override
  String get playerTooltipPlaybackQuality => 'Bitikiirus';

  @override
  String get playerTooltipEnterFullscreen => 'Sisenege täisekraanil';

  @override
  String get playerTooltipExitFullscreen => 'Välju täisekraanilt';

  @override
  String get playerTooltipFloatOnTop => 'Hõljuge peal';

  @override
  String get playerTooltipExitFloatOnTop => 'Keela ujuk peal';

  @override
  String get playerTooltipPictureInPicture => 'Pilt pildis';

  @override
  String get playerTooltipExitPictureInPicture => 'Välju pilt-pildis-režiimist';

  @override
  String get playerPlayingInPictureInPicture =>
      'Esitatakse pilt-pildis-režiimis';

  @override
  String get playerTooltipLockLandscape => 'Lukusta maastik';

  @override
  String get playerTooltipUnlockOrientation => 'Luba pöörlemine';

  @override
  String get playerTooltipPrevious => 'Eelmine';

  @override
  String get playerTooltipSeekBack => 'Otsige tagasi';

  @override
  String get playerTooltipSeekForward => 'Otsige edasi';

  @override
  String get playerTooltipMinimize => 'Minimeeri pleier';

  @override
  String get miniPlayerOpenPlayer => 'Ava pleier';

  @override
  String get contextMenuMarkWatched => 'Märgi vaadatuks';

  @override
  String get contextMenuMarkUnwatched => 'Märgi jälgimata';

  @override
  String get contextMenuAddToFavorites => 'Lisa lemmikute hulka';

  @override
  String get contextMenuRemoveFromFavorites => 'Eemalda lemmikutest';

  @override
  String get contextMenuGoToSeason => 'Ava hooaeg';

  @override
  String get contextMenuGoToSeries => 'Minge seeriasse';

  @override
  String get contextMenuHideFromContinueWatching =>
      'Peida jaotisest „Jätka vaatamist“';

  @override
  String get contextMenuHideFromNextUp => 'Peida jaotisest „Järgmisena“';

  @override
  String get contextMenuAddToCollection => 'Lisa kollektsiooni';

  @override
  String get contextMenuRemoveFromCollection => 'Eemalda kogust';

  @override
  String removeFromCollectionConfirm(String item, String collection) {
    return 'Kas eemaldada $item kogust $collection? See jääb sinu teeki.';
  }

  @override
  String get removeFromCollectionFailed => 'Kogust eemaldamine ebaõnnestus';

  @override
  String get settingsAdministrationSubtitle =>
      'Juurdepääs serveri halduspaneelile';

  @override
  String get settingsDynamicContent => 'Dünaamiline sisu';

  @override
  String get settingsDynamicContentSubtitle =>
      'Meediumiriba ja visuaalsed ülekatted';

  @override
  String get settingsAboutSubtitle =>
      'Rakenduse versioon, juriidiline teave ja krediidid';

  @override
  String get settingsSortServersBy => 'Sorteeri serverid';

  @override
  String get settingsLastUsed => 'Viimati kasutatud';

  @override
  String get settingsAlphabetical => 'Tähestikuline';

  @override
  String get settingsAllowSelfSignedCerts =>
      'Luba ise allkirjastatud sertifikaadid';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'Usalda servereid, mis kasutavad ise allkirjastatud või privaatse CA TLS-sertifikaate. Luba ainult enda hallatavate serverite puhul. See keelab sertifikaatide kontrolli kõigil ühendustel.';

  @override
  String get untrustedServerCertificate =>
      'Selle serveri sertifikaat pole usaldusväärne. Kui see on sinu enda server ja kasutab iseallkirjastatud või privaatset sertifikaati, saad selle siin lubada.';

  @override
  String get clientCertTitle => 'Kliendisertifikaat';

  @override
  String clientCertHost(String host) {
    return 'Sertifikaat hosti $host jaoks';
  }

  @override
  String get clientCertChooseFile => 'Vali fail';

  @override
  String get clientCertPassword => 'Sertifikaadi parool';

  @override
  String get clientCertStartUpload => 'Saada telefonist';

  @override
  String get clientCertUploadHint =>
      'Skanni see kood telefoniga või ava aadress telefoni brauseris, seejärel vali fail ja sisesta selle parool.';

  @override
  String get clientCertStopUpload => 'Lõpeta ootamine';

  @override
  String get clientCertNoFileData =>
      'Faili ei õnnestunud lugeda. Proovi uuesti.';

  @override
  String get clientCertPickFailed => 'Failivalijat ei õnnestunud avada.';

  @override
  String get clientCertUploadFailed =>
      'Üleslaadimislehte ei õnnestunud käivitada. Proovi uuesti.';

  @override
  String get clientCertNoSecureStorage =>
      'Sellel seadmel pole turvalist salvestusruumi, mistõttu ei saa sertifikaati salvestada. Linuxis installi libsecret ja proovi uuesti.';

  @override
  String get clientCertDecodeFailed =>
      'Seda faili ei õnnestunud sertifikaadina lugeda. Veendu, et faili vorming on .p12 või .pfx.';

  @override
  String get clientCertWrongPassword => 'See parool ei ava seda sertifikaati.';

  @override
  String get clientCertRequired =>
      'See server vajab kliendisertifikaati (mTLS). Jätkamiseks lisa selle hosti sertifikaat.';

  @override
  String clientCertExpired(String date) {
    return 'Selle serveri sertifikaat aegus kuupäeval $date. Jätkamiseks asenda see.';
  }

  @override
  String get clientCertAddButton => 'Lisa kliendisertifikaat';

  @override
  String get settingsClientCertificates => 'Kliendisertifikaadid';

  @override
  String get settingsClientCertificatesSubtitle =>
      'Sertifikaadid, mida rakendus esitab neid nõudvatele serveritele (mTLS)';

  @override
  String get clientCertSubject => 'Subjekt';

  @override
  String clientCertExpires(String date) {
    return 'Aegub $date';
  }

  @override
  String get clientCertReplace => 'Asenda';

  @override
  String get clientCertAdd => 'Lisa sertifikaat';

  @override
  String get clientCertAddHostPrompt =>
      'Milline serveri host vajab sertifikaati?';

  @override
  String get itemBlockedByParentalControls => 'See pole saadaval';

  @override
  String get blockedRatingsCeilingHint =>
      'Vanusepiirangu blokeerimine blokeerib ka kõik sellest rangemad piirangud.';

  @override
  String get blockedRatingsUnrankedSection => 'Blokeerib ainult iseennast';

  @override
  String get settingsHomePage => 'Avaleht';

  @override
  String get settingsTwentyFourHourClock => '24-tunnine kell';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Kasutage 24-tunnise kellaaja vormindamist kõikjal, kus kella kuvatakse';

  @override
  String get settingsDateFormat => 'Kuupäevavorming';

  @override
  String get settingsDateFormatDescription =>
      'Vali kalendri- ja ilmumiskuupäevade jaoks kuu-päev, päev-kuu või piirkonna vaikeväärtus';

  @override
  String get dateFormatSystem => 'Piirkonna vaikeväärtus';

  @override
  String get dateFormatMonthDay => 'Kuu / päev (nov 10)';

  @override
  String get dateFormatDayMonth => 'Päev / kuu (10 nov)';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'Kuvage navigeerimisribal juhuesitusnupp';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'Kuvage navigeerimisribal žanrite nupp';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'Kuvage navigeerimisribal lemmikute nupp';

  @override
  String get settingsShowLiveTvButtonInNavigation =>
      'Kuva navigeerimisribal Otse-TV nupp, kui serveris on Otse-TV teek';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'Kuvage navigeerimisribal teekide nupp';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'Näita Seerri nuppu navigeerimisribal';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'Näita ülemisel navigeerimisribal alati tekstisilte';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'Avalehe nähtavuse sisse- ja väljalülitamine teegi kaupa. Muudatuste jõustumiseks taaskäivitage Moonfin.';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'Meediumiriba ja kohalikud eelvaated';

  @override
  String get settingsVisualOverlays => 'Visuaalsed ülekatted';

  @override
  String get settingsSeasonalSurprise => 'Hooajaline üllatus';

  @override
  String get useNativeEmulator => 'Natiivne emuleerimine';

  @override
  String get useNativeEmulatorSubtitle =>
      'Mängi mänge veebipleieri EmulatorJS asemel natiivsete tuumadega';

  @override
  String get emulatorCores => 'Emulaatorituumad';

  @override
  String get emulatorCoresSubtitle =>
      'Laadi süsteemid alla, et mängida mänge natiivselt';

  @override
  String get emulatorCoresDescription =>
      'Vali, millised süsteemid installida. Tuumad pärinevad libretro projektist ja võimaldavad mängudel töötada brauserivaate asemel natiivselt.';

  @override
  String get emulatorCoreDownloading => 'Allalaadimine';

  @override
  String get emulatorCoreUnavailable => 'Pole sellel seadmel saadaval';

  @override
  String get emulatorCoreDownloadFailed =>
      'Tuuma ei õnnestunud alla laadida. Kontrolli ühendust ja proovi uuesti.';

  @override
  String emulatorCoreResetSettings(String system) {
    return 'Lähtesta süsteemi $system seaded vaikeväärtustele';
  }

  @override
  String get emulatorCoreSettingsReset => 'Seaded lähtestati vaikeväärtustele.';

  @override
  String get emulatorCoreResetSettingsFailed =>
      'Seadeid ei õnnestunud lähtestada. Kontrolli ühendust ja proovi uuesti.';

  @override
  String get downloadedGames => 'Allalaaditud mängud';

  @override
  String get downloadedGamesSubtitle => 'Vabasta mängufailide kasutatav ruum';

  @override
  String get downloadedGamesDescription =>
      'Mängud kopeeritakse enne mängimist sellesse seadmesse. Ruumi vabastamiseks eemalda need, mis on läbi mängitud. Salvestused jäävad serverisse ja neid ei kustutata.';

  @override
  String get downloadedGamesEmpty =>
      'Sellesse seadmesse pole veel ühtegi mängu alla laaditud.';

  @override
  String downloadedGamesTotal(int count, String size) {
    return '$count mängu, $size';
  }

  @override
  String get removeAllDownloadedGames => 'Eemalda kõik';

  @override
  String removeDownloadedGameConfirm(String title) {
    return 'Kas eemaldada $title sellest seadmest? Järgmisel mängimisel laaditakse see uuesti alla.';
  }

  @override
  String get removeAllDownloadedGamesConfirm =>
      'Kas eemaldada kõik allalaaditud mängud sellest seadmest? Järgmisel mängimisel laaditakse need uuesti alla.';

  @override
  String get settingsHigh => 'Kõrge';

  @override
  String get settingsLow => 'Madal';

  @override
  String get settingsCustomPath => 'Kohandatud tee';

  @override
  String get settingsEnterDownloadFolderPath =>
      'Sisestage allalaaditava kausta tee';

  @override
  String get settingsConcurrentDownloads => 'Samaaegsed allalaadimised';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'Maksimaalne korraga allalaaditavate üksuste arv.';

  @override
  String get settingsAppInfo => 'RAKENDUSE INFO';

  @override
  String get settingsReportAnIssue => 'Probleemist teavitamine';

  @override
  String get settingsReportAnIssueSubtitle =>
      'Avage GitHubis probleemide jälgija';

  @override
  String get settingsJoinDiscord => 'Liituge Discordiga';

  @override
  String get settingsJoinDiscordSubtitle => 'Vestelge kogukonnaga';

  @override
  String get settingsJoinTheDiscord => 'Liituge Discordiga';

  @override
  String get settingsSupportMoonfin => 'Toetage Moonfinit';

  @override
  String get settingsSupportMoonfinSubtitle => 'Annetage arendajale kohv';

  @override
  String get settingsLegal => 'ÕIGUSLIK';

  @override
  String get settingsLicenses => 'Litsentsid';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'Avatud lähtekoodiga litsentsi teatised';

  @override
  String get settingsPrivacyPolicy => 'Privaatsuspoliitika';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Kuidas Moonfin teie andmeid käsitleb';

  @override
  String get settingsCheckForUpdates => 'Kontrollige värskendusi';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'Kontrollige uusimat Moonfini väljaannet';

  @override
  String get settingsBoth => 'Mõlemad';

  @override
  String get settingsShuffleContentTypeFilter => 'Juhusliku sisutüübi filter';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'Helirajad, töötlemine ja läbipääsuvalikud';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'Automaatne taasesitus ja järjestus';

  @override
  String get settingsSyncplaySubtitle => 'Grupiseansside sünkroonimisloogika';

  @override
  String get settingsSkipIntrosAndOutros =>
      'Kas jätta sissejuhatused ja välised vahele?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return 'Segmendid: $segment';
  }

  @override
  String get settingsMediaSegmentCountdown => 'Meediasegmendi loendur';

  @override
  String get settingsProgressBar => 'Edenemisriba';

  @override
  String get settingsTimer => 'Taimer';

  @override
  String get settingsNone => 'Puudub';

  @override
  String get settingsSkipButtonAutoHide =>
      'Peida vahelejätmise nupp automaatselt';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Peida sissejuhatuse ja lõputiitrite vahelejätmise nupp mõne sekundi pärast automaatselt.';

  @override
  String get settingsPromptUser => 'Küsi kasutajat';

  @override
  String get settingsSkip => 'Jäta vahele';

  @override
  String get settingsDoNothing => 'Ära tee midagi';

  @override
  String get settingsMaxBitrateDescription =>
      'Piirake voogesituse bitikiirust. Sellest lävest ületav sisu ümberkodeeritakse, et see sobiks.';

  @override
  String get settingsMaxResolutionDescription =>
      'Piirake maksimaalset eraldusvõimet, mida mängija taotleb. Kõrgema eraldusvõimega sisu transkodeeritakse allapoole.';

  @override
  String get settingsPlayerZoomDescription =>
      'Kuidas tuleks videot ekraanile sobitamiseks skaleerida.';

  @override
  String get settingsPlaybackEngineAndroidTv => 'Taasesitusmootor (Android TV)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Valige Android TV seadmete vaike taasesitusmootor. Muudatused rakenduvad järgmisele taasesitusseansile.';

  @override
  String get settingsPlaybackEngineMedia3Recommended => 'Media3 (soovitatav)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (pärand)';

  @override
  String get settingsRedetectDisplay => 'Tuvasta ekraan uuesti';

  @override
  String get settingsRedetectDisplayDescription =>
      'Küsi telerilt uuesti, milliseid HDR-vorminguid see toetab. Kasuta seda, kui Dolby Vision või HDR10 vormingus sisu kodeeritakse ümber, sest teler või ressiiver lülitati sisse hiljem.';

  @override
  String get settingsDisplayIsSdr => 'Minu teler ei toeta HDR-i';

  @override
  String get settingsDisplayIsSdrDescription =>
      'Lõpeta selle ekraani HDR-toe edastamine. Kasuta seda ainult siis, kui tuvastamine teatab pidevalt HDR-toest, mida sinu teler tegelikult ei kuva.';

  @override
  String settingsDisplayRedetected(String formats) {
    return 'Ekraan tuvastati uuesti: $formats';
  }

  @override
  String get settingsDisplayNoHdrDetected => 'HDR-vorminguid ei tuvastatud';

  @override
  String get settingsDisplayMarkedSdr => 'Ekraan salvestati SDR-ina';

  @override
  String get settingsDolbyVisionFallback => 'Dolby Visioni tagavara';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Dolby Visioni pealkirjade käitumine seadmetes, kus puudub Dolby Vision dekodeerimine.';

  @override
  String get settingsAskEachTime => 'Küsi iga kord';

  @override
  String get settingsPreferHdr10Fallback => 'Eelista HDR10 varu';

  @override
  String get settingsPreferServerTranscode =>
      'Eelista serveri ümberkodeerimist';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision Profiil 7 Otsesesitus';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Määrab, kas Dolby Vision 7. profiili täiustuskihi vood peaksid esitust suunama.';

  @override
  String get settingsAutoAftkrtEnabled => 'Automaatne';

  @override
  String get settingsEnabledOnThisDevice => 'Lubatud';

  @override
  String get settingsDisabledPreferTranscode => 'Väljas';

  @override
  String get settingsResumeRewindDescription =>
      'Mitu sekundit tuleks taasesituse jätkamisel (Jätka vaatamist või meediumiüksuse lehelt) tagasi kerida?';

  @override
  String get settingsUnpauseRewindDescription =>
      'Mitu sekundit tuleks tagasi kerida, kui jätkate taasesitust pärast pausinupu vajutamist?';

  @override
  String get settingsSkipBackLengthDescription =>
      'Mitu sekundit pärast tagasikerimise nupu vajutamist tagasi hüpata.';

  @override
  String get settingsOneSecond => '1 sekund';

  @override
  String get settingsThreeSeconds => '3 sekundit';

  @override
  String get settingsFortyFiveSeconds => '45 sekundit';

  @override
  String get settingsSixtySeconds => '60 sekundit';

  @override
  String get settingsSkipForwardLengthDescription =>
      'Mitu sekundit pärast edasikerimise nupu vajutamist edasi hüpata.';

  @override
  String get settingsHideControlsAfter => 'Peida juhtnupud pärast';

  @override
  String get settingsHideControlsAfterDescription =>
      'Kui kaua püsivad pleieri juhtnupud ekraanil pärast viimast nupuvajutust, puudutust või hiire liigutamist.';

  @override
  String get settingsHdrControlsDimming => 'Hämarda juhtnuppe HDR-režiimis';

  @override
  String get settingsHdrControlsDimmingDescription =>
      'Valge tundub HDR-video kõrval palju heledam, seega hämardatakse mängija juhtnuppe esitamise ajal selle võrra.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'Bitivoog AC3 välisele dekoodrile';

  @override
  String get settingsCinemaMode => 'Kinorežiim';

  @override
  String get settingsCinemaModeSubtitle =>
      'Enne põhifunktsiooni esitage treilereid/eelreklaame';

  @override
  String get settingsCinemaModeEpisodes => 'Kinorežiim episoodidele';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Esita eelklippe ka sarjaepisoodide ees';

  @override
  String get settingsNextUpDisplayDescription =>
      'Laiendatud kuvab täieliku kaardi koos jaokujunduse ja kirjeldusega. Minimaalne näitab kompaktset loenduri ülekatet. Keelatud peidab viipa täielikult.';

  @override
  String get settingsShort => 'Lühike';

  @override
  String get settingsLong => 'Pikk';

  @override
  String get settingsVeryLong => 'Väga pikk';

  @override
  String get settingsVideoStartDelay => 'Video käivitamise viivitus';

  @override
  String settingsMillisecondsValue(int value) {
    return '$value ms';
  }

  @override
  String get settingsLiveTvDirect => 'Otse-TV';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'Luba otseesitus otsesaadete jaoks';

  @override
  String get settingsOpenGroups => 'Avage rühmad';

  @override
  String get settingsOpenGroupsSubtitle =>
      'Looge, liituge või hallake SyncPlay gruppe';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay lubatud';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'Lubage rühmavaatamise funktsioonid';

  @override
  String get settingsSyncplayButton => 'SyncPlay nupp';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'Kuvage navigeerimisribal nuppu SyncPlay';

  @override
  String get settingsSyncplayAdvancedCorrection => 'Täiustatud parandus';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'Luba peeneteraline sünkroonimisloogika';

  @override
  String get settingsSyncplaySyncCorrection => 'Sünkroonimisparandus';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'Reguleerige esitust automaatselt, et sünkroonis püsida';

  @override
  String get settingsSyncplaySpeedToSync => 'Sünkroonimise kiirus';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'Kasutage sünkroonimiseks taasesituskiiruse reguleerimist';

  @override
  String get settingsSyncplaySkipToSync => 'Jätke sünkroonimise juurde';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'Kasutage sünkroonimiseks otsimist';

  @override
  String get settingsSyncplayMinimumSpeedDelay => 'Minimaalne kiiruse viivitus';

  @override
  String get settingsSyncplayMaximumSpeedDelay =>
      'Maksimaalse kiiruse viivitus';

  @override
  String get settingsSyncplaySpeedDuration => 'Kiiruse kestus';

  @override
  String get settingsSyncplayMinimumSkipDelay =>
      'Minimaalne vahelejätmise viivitus';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay Lisanihe';

  @override
  String get onNow => 'Sisse kohe';

  @override
  String get collections => 'Kollektsioonid';

  @override
  String get lastPlayed => 'Viimati mängitud';

  @override
  String libraryNameWithServer(String libraryName, String serverName) {
    return '$libraryName ($serverName)';
  }

  @override
  String latestLibraryName(String libraryName) {
    return 'Viimased $libraryName';
  }

  @override
  String recentlyReleasedLibraryName(String libraryName) {
    return 'Hiljuti ilmunud: $libraryName';
  }

  @override
  String get autoplayNextEpisode => 'Järgmise jao automaatne esitamine';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'Esitage järgmine jagu automaatselt, kui see on saadaval.';

  @override
  String get skipSilenceTitle => 'Jäta vaikus vahele';

  @override
  String get skipSilenceSubtitle =>
      'Kui voog toetab, jätke vaiksed helisegmendid automaatselt vahele.';

  @override
  String get allowExternalAudioEffectsTitle => 'Luba välised heliefektid';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'Lubage ekvalaiseri ja efektide rakendustel (nt Wavelet) lisada Media3 taasesitusseanssidele.';

  @override
  String get disableTunnelingTitle => 'Keela tunneldamine';

  @override
  String get disableTunnelingSubtitle =>
      'Sunnita tunneleerimata taasesitus. Kasulik heli/video katkestustega seadmetes.';

  @override
  String get enableTunnelingTitle => 'Luba tunneldamine';

  @override
  String get enableTunnelingSubtitle =>
      'Täpsem seade. Suunab heli ja video seotud riistvaratee kaudu. Vaikimisi väljas, kuna see põhjustab mõnes seadmes heli- ja pildikatkestusi.';

  @override
  String get mapDolbyVisionP7Title =>
      'Kaardistada Dolby Vision profiil 7 HEVC-ga';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'Esitage Dolby Vision profiili 7 voogusid HDR10-ühilduva HEVC-na mitte-DV-seadmetes.';

  @override
  String get stripDolbyVisionHdr10PlusTitle =>
      'Esita Dolby Vision ja HDR10+ sisu HDR10+ vormingus';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'Eemalda Dolby Vision kiht videotest, millel on ka HDR10+. Lülita see sisse, kui sellised videod esitatakse heliga, kuid pilt jääb mustaks.';

  @override
  String get subtitlesUseEmbeddedStyles =>
      'Kasutage manustatud subtiitrite stiile';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'Kasutage subtiitrirajale manustatud värve, fonte ja paigutust. Keelake selle asemel oma subtiitrite stiili eelistuste kasutamine.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'Kasutage manustatud subtiitrite fondi suurust';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'Rakendage subtiitrite rajale manustatud fondisuuruse vihjeid. Keelake oma stiilieelistuste alusel subtiitrite suuruse kasutamine.';

  @override
  String get showMediaDetailsOnLibraryPage => 'Näita meedia üksikasju';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'Näita valitud üksuse üksikasju kogulehtede ülaosas.';

  @override
  String get libraryCardTitles => 'Pealkirjad plakatite all';

  @override
  String get libraryCardTitlesDescription =>
      'Kuva teegiruudustikes iga üksuse pealkiri ja üksikasjad selle pildi all.';

  @override
  String get useDetailedSubHeadings => 'Kasutage üksikasjalikke alapealkirju';

  @override
  String get useDetailedSubHeadingsDescription =>
      'Kuva üksikasjalikud või minimaalsed alamread raamatukogu lehtedel.';

  @override
  String get savedThemesDeleteDialogTitle => 'Kas kustutada salvestatud teema?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'Kas eemaldada \"$themeName\" sellest seadme vahemälust?';
  }

  @override
  String get themeStore => 'Teemapood';

  @override
  String get themeStoreSubtitle => 'Sirvi ja salvesta kogukonna teemasid';

  @override
  String get themeStoreDescription =>
      'Salvesta teema, et kasutada seda nagu teisi salvestatud teemasid.';

  @override
  String get themeStoreEmpty => 'Praegu pole ühtegi teemat saadaval.';

  @override
  String get themeStoreLoadFailed =>
      'Teemapoodi ei õnnestunud laadida. Kontrolli ühendust ja proovi uuesti.';

  @override
  String get themeStoreSave => 'Salvesta';

  @override
  String get themeStoreSaveAndApply => 'Salvesta ja rakenda';

  @override
  String get themeStoreSaved => 'Salvestatud';

  @override
  String get themeStoreInvalidMessage => 'Seda teemat ei õnnestunud laadida.';

  @override
  String get themeStoreNetworkErrorMessage =>
      'Seda teemat ei õnnestunud alla laadida. Kontrolli ühendust ja proovi uuesti.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return 'Teema „$themeName“ salvestatud.';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return '\"$themeName\" on sellest seadmest kustutatud.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return '\"$themeName\" ei saanud kustutada.';
  }

  @override
  String get savedThemesTitle => 'Salvestatud teemad';

  @override
  String get savedThemesEmpty =>
      'Selle serveri jaoks ei leitud ühtegi salvestatud teemat.';

  @override
  String get savedThemesListDescription =>
      'Sinu serveri teemad ja teemapoest salvestatud teemad. Siin saab kustutada ainult teemapoe teemasid.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • Hetkel aktiivne';
  }

  @override
  String get savedThemesDeleteTooltip => 'Kustutage salvestatud teema';

  @override
  String get savedThemesManageSubtitle =>
      'Hallake selles seadmes allalaaditud pistikprogrammide teemasid';

  @override
  String get themePreview => 'Eelvaade';

  @override
  String get themePreviewKeep => 'Hoidke';

  @override
  String get themePreviewRevert => 'Ennista';

  @override
  String themeLayoutPromptTitle(String themeName) {
    return 'Teemal $themeName on oma paigutus';
  }

  @override
  String themeLayoutPromptMessage(String settings) {
    return 'Kas kasutada selle paigutust ka selles seadmes? See muudab: $settings.';
  }

  @override
  String get themeLayoutUse => 'Kasuta selle paigutust';

  @override
  String get themeLayoutKeepMine => 'Jäta minu omad';

  @override
  String get themeLayoutRestore => 'Taasta eelmine paigutus';

  @override
  String get themeLayoutScreens => 'Üksikasjade lehe paigutus';

  @override
  String get themeLayoutMediaBar => 'Meediariba paigutus';

  @override
  String get themeScreenLayouts => 'Kasuta teema paigutust';

  @override
  String themeMediaBarLayoutSubtitle(String themeName) {
    return 'Teema $themeName paigutab meediariba omal moel ülaltoodud režiimi asemel';
  }

  @override
  String themeScreenLayoutsSubtitle(String themeName) {
    return 'Teema $themeName paigutab selle lehe omal moel ülaltoodud stiili asemel';
  }

  @override
  String get themeEditor => 'Teemaredaktor';

  @override
  String get themeEditorSubtitle => 'Avage brauseris Moonfin teemaredaktor';

  @override
  String get homeScreen => 'Avakuva';

  @override
  String get bottomBar => 'Alumine riba';

  @override
  String get homeRowsStyleClassic => 'Klassikaline';

  @override
  String get homeRowsStyleModern => 'Kaasaegne';

  @override
  String get homeRowsStyleCarousel => 'Karussell';

  @override
  String get homeRowsSection => 'Kodu read';

  @override
  String get rowsType => 'Ridade tüüp';

  @override
  String get rowsTypeDescription =>
      'Classic säilitab reapõhise pilditüübi ja teabe ülekatte. Modern kasutab portree-taustadekoratsiooni ridu.';

  @override
  String get modernCardsOnMyMediaRow => 'Moodsad kaardid real „Minu meedia”';

  @override
  String get modernCardsOnMyMediaRowDescription =>
      'Kuva kohandatavaid plakateid, mis fookuses suurenevad. Lülita välja, et näidata alati horisontaalset pisipilti.';

  @override
  String get homeRowsAllRows => 'Kõik read';

  @override
  String get homeRowsAllRowsTypeDescription =>
      'Seda kasutavad read, mille valik on „Järgi kõiki ridu”';

  @override
  String get homeRowsAllRowsImageTypeDescription =>
      'Kaardipilt ridadele, mille valik on „Järgi kõiki ridu”';

  @override
  String get homeRowTypeCarouselDescription => 'Üksikasjade paneel rea all';

  @override
  String get homeRowTypeModernDescription => 'Lühike teaberida kaardi all';

  @override
  String get homeRowTypeClassicDescription =>
      'Vali pilditüüp, üksikasjad avalehe ülaosas';

  @override
  String get homeRowTypeClassicPlainDescription =>
      'Kaardid säilitavad oma kuju, ilma üksikasjadeta';

  @override
  String get homeRowFollowAllRows => 'Sama mis „Kõik read”';

  @override
  String homeRowFollowAllRowsNow(String type) {
    return 'Praegu: $type';
  }

  @override
  String homeRowFollowAllRowsLine(String type) {
    return 'Sama mis „Kõik read” ($type)';
  }

  @override
  String get homeRowDetailsOn => 'Üksikasjad sees';

  @override
  String get homeRowDetailsOff => 'Üksikasjad väljas';

  @override
  String get homeRowDetailsCarouselDescription =>
      'Kuva valitud üksuse üksikasjad rea all oleval paneelil';

  @override
  String get homeRowDetailsModernDescription =>
      'Kuva valitud üksuse hinnangud ja ülevaade kaardi all';

  @override
  String get homeRowDetailsClassicDescription =>
      'Kuva valitud üksuse üksikasjad avalehe ülaosas';

  @override
  String get homeRowImageTypeDescription => 'Selle rea kaardipilt';

  @override
  String get homeRowOptions => 'Valikud';

  @override
  String get homeRowShowOnHome => 'Kuva avalehel';

  @override
  String get homeRowMusicNote =>
      'Muusikaread kasutavad alati ruudukujulisi kaanepilte ega kuva kunagi üksikasju, seega pole siin valikuid „Karussell”, „Pilditüüp” ega „Üksikasjad”.';

  @override
  String get homeRowMyMediaNote =>
      '„Minu meedia” kasutab alati oma teegipaane ega kuva kunagi üksikasju, seega pole siin valikuid „Karussell”, „Pilditüüp” ega „Üksikasjad”.';

  @override
  String get homeRowMergedNextUpNote =>
      'Ühendatud reaga „Jätka vaatamist”, mis määrab selle rea välimuse.';

  @override
  String get sortOrder => 'Sortimisjärjekord';

  @override
  String get ascending => 'Kasvav';

  @override
  String get descending => 'Kahanev';

  @override
  String get displayFavoritesRows => 'Kuva lemmikute read';

  @override
  String get displayFavoritesRowsSubtitle =>
      'Kuva lemmikfilmid, -sarjad ja muud lemmikridad avalehe jaotistes.';

  @override
  String get favoritesRowSorting => 'Lemmikute ridade sortimine';

  @override
  String get favoritesRowSortingDescription =>
      'Sorteerige lemmikute ridu lisamiskuupäeva, väljalaskekuupäeva, tähestiku ja muu järgi.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Sordi lemmikute ridu kasvavas või kahanevas järjekorras.';

  @override
  String get displayCollectionsRows => 'Kuva kogude read';

  @override
  String get displayCollectionsRowsSubtitle =>
      'Kuva kogude read avalehe jaotistes.';

  @override
  String get collectionsRowSorting => 'Kogude ridade sortimine';

  @override
  String get collectionsRowSortingDescription =>
      'Sorteerige kogude ridu lisamiskuupäeva, väljalaskekuupäeva, tähestiku ja muu järgi.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Sordi kogude ridu kasvavas või kahanevas järjekorras.';

  @override
  String get collectionsRowShowEpisodes => 'Kuva üksikud episoodid';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Laienda sarju, et kuvada iga episood eraldi.';

  @override
  String get displayGenresRows => 'Kuva Žanrid read';

  @override
  String get displayGenresRowsSubtitle =>
      'Kuva žanrite read avalehe jaotistes.';

  @override
  String get genresRowSorting => 'Žanrid ridade sorteerimine';

  @override
  String get genresRowSortingDescription =>
      'Sorteerige Žanrite ridu lisamiskuupäeva, väljalaskekuupäeva, tähestiku ja muu järgi.';

  @override
  String get genresRowSortOrderDescription =>
      'Sordi žanrite ridu kasvavas või kahanevas järjekorras.';

  @override
  String get genresRowItems => 'Žanrid rea elemendid';

  @override
  String get genresRowItemsDescription =>
      'Kuva filmid, seriaalid või mõlemad žanrite ridadel.';

  @override
  String get displayStudiosRows => 'Kuva stuudiote rida';

  @override
  String get displayStudiosRowsSubtitle =>
      'Kuva avalehe jaotistes stuudiote rida.';

  @override
  String get sinceYouWatched => 'Kuna vaatasid';

  @override
  String get sinceYouWatchedRowTitle => 'Kuna vaatasid';

  @override
  String sinceYouWatchedItemRowTitle(String title) {
    return 'Kuna vaatasid „$title”';
  }

  @override
  String sinceYouWatchedRowNumber(int number) {
    return 'Rida „Kuna vaatasid” $number';
  }

  @override
  String get displaySinceYouWatchedRows => 'Kuva read „Kuna vaatasid”';

  @override
  String get displaySinceYouWatchedRowsSubtitle =>
      'Kuva ja kohanda ridu „Kuna vaatasid” avalehe jaotistes.';

  @override
  String get sinceYouWatchedSource => 'Soovituste allikas';

  @override
  String get sinceYouWatchedSourceDescription =>
      'Vali soovituste allikas („Moonfin soovitab” kohandatud kohalik algoritm, „Server soovitab” sinu meediaserverist või TMDb sarnasusmõõdikud. Märkus: veebipõhised soovitused vajavad Seerr-integratsiooni).';

  @override
  String get sinceYouWatchedSourceLocal => 'Moonfin soovitab';

  @override
  String get sinceYouWatchedSourceServer => 'Serveri soovitused';

  @override
  String get sinceYouWatchedSourceOnline => 'TMDb sarnasus';

  @override
  String get sinceYouWatchedSourceType => 'Allika tüüp';

  @override
  String get sinceYouWatchedSourceTypeDescription =>
      'Vali soovitatavate üksuste tüüp';

  @override
  String get sinceYouWatchedSourceItem => 'Allika üksus';

  @override
  String get sinceYouWatchedSourceItemDescription =>
      'Vali, millisel lähteüksusel soovitused põhinevad';

  @override
  String get sinceYouWatchedRecentlyWatched => 'Hiljuti vaadatud';

  @override
  String get sinceYouWatchedNumRows => 'Lisatavate ridade arv';

  @override
  String get sinceYouWatchedNumRowsDescription =>
      'Vali, mitu rida „Kuna vaatasid” kuvada (1–5)';

  @override
  String get sinceYouWatchedIncludeWatched => 'Kaasa varem vaadatud';

  @override
  String get sinceYouWatchedIncludeWatchedSubtitle =>
      'Kaasa soovitustes vaadatud üksused';

  @override
  String get studiosRowSorting => 'Stuudiote rea sortimine';

  @override
  String get studiosRowSortingDescription =>
      'Stuudiorida nime, hiljuti lisatud sisu ja muu põhjal.';

  @override
  String get studiosRowSortOrderDescription =>
      'Vali kasvav või kahanev sortimisjärjestus.';

  @override
  String get selectStudiosToInclude => 'Vali kaasatavad stuudiod';

  @override
  String get selectStudiosToIncludeDescription =>
      'Vali, millised stuudiod avalehe real kuvatakse.';

  @override
  String get selectAllStudios => 'Valige Kõik';

  @override
  String get deselectAllStudios => 'Tühista kogu valik';

  @override
  String get tvStudiosFilter => 'Telestuudiod';

  @override
  String get movieStudiosFilter => 'Filmistuudiod';

  @override
  String get selectedStudiosFilter => 'Valitud stuudiod';

  @override
  String get unselectedStudiosFilter => 'Valimata stuudiod';

  @override
  String get filtersHeader => 'Filtrid';

  @override
  String get showHeader => 'Kuva';

  @override
  String get displayPlaylistsRows => 'Näita esitusloendite ridu';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'Näita esitusloendite ridu avaekraani jaotistes.';

  @override
  String get playlistsRowSorting => 'Esitusloendite ridade sortimine';

  @override
  String get playlistsRowSortingDescription =>
      'Sordi esitusloendite ridu lisamiskuupäeva, ilmumiskuupäeva, tähestiku ja muu järgi.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Sordi esitusloendite ridu kasvavas või kahanevas järjekorras.';

  @override
  String get playlistsRowShowEpisodes => 'Kuva üksikud episoodid';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Laienda sarju, et kuvada iga episood eraldi.';

  @override
  String get displayAudioRows => 'Näita heliridu';

  @override
  String get displayAudioRowsSubtitle => 'Näita heliridu avaekraani jaotistes.';

  @override
  String get audioRowsSorting => 'Heliridade sortimine';

  @override
  String get audioRowsSortingDescription =>
      'Sordi heliridu lisamiskuupäeva, ilmumiskuupäeva, tähestiku ja muu järgi.';

  @override
  String get audioRowsSortOrderDescription =>
      'Sordi jaotise „Heli” ridu kasvavas või kahanevas järjekorras.';

  @override
  String get sorting => 'Sortimine';

  @override
  String get imdbRowsSorting => 'IMDb ridade sortimine';

  @override
  String get imdbRowsSortingDescription =>
      'Sordi IMDb ridu nime, ilmumiskuupäeva, hinnangu ja muu järgi.';

  @override
  String get imdbRowsSortOrderDescription =>
      'Sordi IMDb ridu kasvavas või kahanevas järjekorras.';

  @override
  String get tmdbRowsSorting => 'TMDB ridade sortimine';

  @override
  String get tmdbRowsSortingDescription =>
      'Sordi TMDB ridu nime, ilmumiskuupäeva, hinnangu ja muu järgi.';

  @override
  String get tmdbRowsSortOrderDescription =>
      'Sordi TMDB ridu kasvavas või kahanevas järjekorras.';

  @override
  String get seerrRowsSorting => 'Seerri ridade sortimine';

  @override
  String get seerrRowsSortingDescription =>
      'Sordi Seerri ridu nime, ilmumiskuupäeva, hinnangu ja muu järgi.';

  @override
  String get seerrRowsSortOrderDescription =>
      'Sordi Seerri ridu kasvavas või kahanevas järjekorras.';

  @override
  String get externalRowSortDefault => 'Vaikimisi (loendi järjekord)';

  @override
  String get externalRowSortName => 'Nimi';

  @override
  String get externalRowSortReleaseDate => 'Väljalaske kuupäev';

  @override
  String get externalRowSortRating => 'Hinnang';

  @override
  String get externalRowSortPopularity => 'Populaarsus';

  @override
  String get externalRowSortShuffle => 'Juhuesitus';

  @override
  String get audioPlaylists => 'Heliesitusloendid';

  @override
  String get appearance => 'Välimus';

  @override
  String get layout => 'Paigutus';

  @override
  String get theme => 'Teema';

  @override
  String get keyboard => 'Klaviatuur';

  @override
  String get navButtons => 'Nupud';

  @override
  String get rendering => 'Renderdamine';

  @override
  String get mpvConfiguration => 'MPV seadistus';

  @override
  String get cardSize => 'Kaardi suurus';

  @override
  String get externalPlayerApp => 'Väline mängija rakendus';

  @override
  String get externalPlayerAppDescription =>
      'Määra väline mängija, et lubada pika vajutuse esitusvalik';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'Kuva rakenduse valija, kui taasesitus algab.';

  @override
  String get loadingInstalledPlayers => 'Installitud mängijate laadimine...';

  @override
  String get connection => 'Ühendus';

  @override
  String get locallyDecodedCodecs => 'Kohalikult dekodeeritavad koodekid';

  @override
  String get transcodeTargetCodecs => 'Ümberkodeerimise sihtkoodekid';

  @override
  String get passthrough => 'Läbipääs';

  @override
  String get supportedOnThisDevice => 'Selles seadmes toetatud';

  @override
  String get notSupportedOnThisDevice => 'Selles seadmes ei toetata';

  @override
  String get mediaPlayerBehavior => 'Meediumipleieri käitumine';

  @override
  String get playbackEnhancements => 'Taasesituse täiustused';

  @override
  String get alwaysOn => 'Alati sees.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'Asendage Skip Outro järgmise ekraaniga';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'Kuvage ülekate Next Up (Järgmine üles) nupu Skip Outro asemel.';

  @override
  String get playerRouting => 'Mängija marsruutimine';

  @override
  String get preferSoftwareDecoders => 'Eelista tarkvaradekoodereid';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'Kasutage enne riistvaradekoodereid FFmpeg (heli) ja libgav1 (AV1). Keelake, kui HDMI-heli läbilaskevõime katkeb.';

  @override
  String get hevcSoftwareDirectPlay =>
      'HEVC otseesitus (tarkvaraline dekodeerimine)';

  @override
  String get hevcSoftwareDirectPlaySubtitle =>
      'Esita kuni 1080p HEVC-videot originaalfailist, selle asemel et lasta serveril see ümber kodeerida. See Apple TV dekodeerib seda tarkvaraliselt, seega võivad mahukad 10-bitised või suure bitikiirusega failid hakkida.';

  @override
  String get av1SoftwareUhdDirectPlay =>
      '4K AV1 otseesitus (tarkvaraline dekodeerimine)';

  @override
  String get av1SoftwareUhdDirectPlaySubtitle =>
      'Esita üle 1080p AV1-videot, sh HDR10, originaalfailist, selle asemel et lasta serveril see ümber kodeerida. See seade dekodeerib AV1 tarkvaraliselt, seega võivad mahukad 4K- või suure bitikiirusega failid hakkida.';

  @override
  String get cadenceSlowdown => 'Sujuv 24 fps 60 Hz teleris';

  @override
  String get cadenceSlowdownSubtitle =>
      'Kui kaadrisageduse sobitamine on väljas, esitatakse 24 fps videot 0,1% aeglasemalt, et see sobiks teleriga ilma kaadrite kadumiseta. Ei kasutata, kui kasutusel on heli otseedastus ressiiverisse.';

  @override
  String get upscaleLowResolutionVideo =>
      'Tõsta alla 1080p video eraldusvõimet';

  @override
  String get upscaleLowResolutionVideoSubtitle =>
      'Teravustab SD- ja 720p-videot ekraanile sobivaks. Vajab süsteemi iOS, tvOS või macOS 26 ning tarbib rohkem energiat. HDR ja Dolby Vision esitatakse nagu tavaliselt.';

  @override
  String get upscaleFullHdVideo => 'Tõsta 1080p video eraldusvõimet';

  @override
  String get upscaleFullHdVideoSubtitle =>
      'Teravustab 1080p videot üle 1080p ekraanidel, näiteks 4K-teleris. Vajab süsteemi iOS, tvOS või macOS 26 ning tarbib rohkem energiat. Apple TV-s esitatakse Dolby Digital Plus vormingus Dolby Atmos tavalise ruumihelina.';

  @override
  String get upscaleAnimationLineArt =>
      'Tõsta anime eraldusvõimet (joongraafika)';

  @override
  String get upscaleAnimationLineArtSubtitle =>
      'Kasutab joonistatud animatsioonile loodud skaleerijat animasarjade ja žanri „Anime” sisu puhul kuni eraldusvõimeni 1080p. Vajab süsteemi iOS, tvOS või macOS 26 ning tarbib rohkem energiat.';

  @override
  String get hdrToneMapping => 'HDR-toonkaardistus';

  @override
  String get hdrToneMappingDescription =>
      'Määra siin oma ekraani tippheledus ning eredamalt masterdatud HDR10 sisu toonid kaardistatakse ekraani asemel rakenduses Moonfin. Vajab süsteemi tvOS või macOS 26. Dolby Vision ja HDR10+ esitatakse nagu tavaliselt. Apple TV-s esitatakse Dolby Digital Plus vormingus Dolby Atmos tavalise ruumihelina.';

  @override
  String get binauralHeadphones => 'Binauraalne heli kõrvaklappidele';

  @override
  String get binauralHeadphonesSubtitle =>
      'Esitab 5.1- ja 7.1-heli 3D-stereona, nii et ruumiheli kostab sinu ümbert. Kasutatakse ainult siis, kui kõrvaklapid on ühendatud.';

  @override
  String get atmosSpeakerLayout => 'Atmos-kõlaripaigutus';

  @override
  String get atmosSpeakerLayoutDescription =>
      'Säilitab Dolby Atmos heli videotes, mida Apple TV dekodeerib ise, näiteks AV1. Vali oma ressiiveri või heliriba kõlaripaigutus või jäta see välja, kui seadmel pole Atmos-tuge.';

  @override
  String get loudnessTarget => 'Helivaljuse sihtväärtus';

  @override
  String get loudnessTargetDescription =>
      'Tõstab vaikselt miksitud filmide ja sarjade heli ühtlasele valjusele. See ei keera kunagi midagi vaiksemaks. Kui see on sisse lülitatud, esitatakse Atmos tavalise ruumihelina ja otseedastus on väljas.';

  @override
  String get loudnessTargetStandard => 'Standardne (-24 LUFS)';

  @override
  String get loudnessTargetLoud => 'Vali (-16 LUFS)';

  @override
  String get bufferAhead => 'Eelpuhver';

  @override
  String get bufferAheadDescription =>
      'Kui palju videot taasesituse ajal ette laaditakse. Suurem väärtus aitab nõrga ühenduse korral, kuid kasutab rohkem salvestusruumi. See ei mõjuta Otse-TV-d ega ümberkodeeritud videoid.';

  @override
  String get bufferAheadWholeVideo => 'Kogu video';

  @override
  String get cadenceTipTitle => 'Lülita kaadrisageduse sobitamine sisse';

  @override
  String get cadenceTipMessage =>
      'Seda videot ei saa sinu teleri praeguse värskendussagedusega sujuvalt esitada. Ava oma Apple TV-s Seaded > Video ja heli > Sisu sobitamine ja lülita sisse Sobita kaadrisagedust.';

  @override
  String get cadenceTipSlowdownHint =>
      'Või lülita rakenduses Moonfin jaotises Taasesitus > Kvaliteet ja dekodeerimine sisse Sujuv 24 fps 60 Hz teleris.';

  @override
  String get useExternalPlayer => 'Kasutage välist mängijat';

  @override
  String get useExternalPlayerSubtitle =>
      'Avage Android TV valitud välisrakenduses video taasesitus.';

  @override
  String get externalPlayerLiveTvOnly => 'Ainult Otse-TV';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'Kasuta välist pleierit Otse-TV jaoks ja esita kõike muud sisseehitatud pleieris.';

  @override
  String get automaticQueuing => 'Automaatne järjekord';

  @override
  String get preferSdhSubtitles => 'Eelista SDH subtiitreid';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Seadistage automaatsel valimisel prioriteediks SDH/CC subtiitrirajad.';

  @override
  String get preferTextSubtitles => 'Eelista tekstipõhiseid subtiitreid';

  @override
  String get preferTextSubtitlesSubtitle =>
      'Eelista tekstipõhiseid subtiitreid (SRT, VTT) pildipõhistele vormingutele (PGS, VobSub).';

  @override
  String get preferExternalSubtitles => 'Eelista väliseid subtiitreid';

  @override
  String get preferExternalSubtitlesSubtitle =>
      'Eelistab väliseid subtiitrifaile sisseehitatud radadele.';

  @override
  String get rewindSubtitles => 'Subtiitrid lühikesel tagasikerimisel';

  @override
  String get rewindSubtitlesDescription =>
      'Kui subtiitrid on välja lülitatud, kuvatakse neid 30 sekundit või vähem tagasi kerides, kuni taasesitus jõuab järele.';

  @override
  String get quickSubtitleToggle => 'Subtiitrite kiirlülitus';

  @override
  String get quickSubtitleToggleDescriptionTv =>
      'Kui juhtnupud on peidetud, vajuta noolt Üles või tee puldi CC-nupul lühike vajutus, et subtiitrid sisse või välja lülitada. Raja valimiseks hoia CC-nuppu all.';

  @override
  String get quickSubtitleToggleDescriptionMobile =>
      'Subtiitrite sisse- või väljalülitamiseks puuduta subtiitrite nuppu. Raja valimiseks hoia seda all.';

  @override
  String get quickSubtitleToggleDescriptionDesktop =>
      'Subtiitrite sisse- või väljalülitamiseks vajuta klahvi C või klõpsa subtiitrite nupul. Raja valimiseks hoia nuppu all.';

  @override
  String get quickSubtitleToggleToast => 'Subtiitrite lülitamise teavitus';

  @override
  String get quickSubtitleToggleToastDescription =>
      'Kuva subtiitrite kiirlülitamisel lühike teavitus.';

  @override
  String get playerSubtitlesOff => 'Subtiitrid: väljas';

  @override
  String playerSubtitlesOn(String track) {
    return 'Subtiitrid: $track';
  }

  @override
  String get playerNoSubtitlesAvailable => 'Subtiitrid pole saadaval';

  @override
  String get webDiagnostics => 'Veebi diagnostika';

  @override
  String get webDiagnosticsTitle => 'Moonfin Veebidiagnostika';

  @override
  String get webDiagnosticsIntro =>
      'Kasutage seda lehte brauseri ühenduvusprobleemide diagnoosimiseks (CORS, segasisu ja avastusseaded).';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'Tuvastatud segasisu tõrge';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'Tuvastatud CORS-i/lennueelse rike';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Moonfin tuvastas HTTPS-i lehe, mis üritas helistada HTTP-serveri URL-ile. Brauserid blokeerivad selle päringu enne, kui see teie serverisse jõuab.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Moonfin tuvastas brauseri tasemel päringu tõrke, mille tavaliselt põhjustab meediumiserveris puuduv CORS või eelkontrolli päised.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'Siht-URL: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'Üksikasjad: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext =>
      'Praegune käitusaja kontekst';

  @override
  String get webDiagnosticsOrigin => 'Päritolu';

  @override
  String get webDiagnosticsScheme => 'Skeem';

  @override
  String get webDiagnosticsPluginMode => 'Plugina režiim';

  @override
  String get webDiagnosticsWebRtcScan => 'WebRTC skannimine';

  @override
  String get webDiagnosticsForcedServerUrl => 'Sunnitud serveri URL';

  @override
  String get webDiagnosticsDefaultServerUrl => 'Serveri vaike-URL';

  @override
  String get webDiagnosticsDiscoveryProxyUrl => 'Discovery puhverserveri URL';

  @override
  String get notConfigured => 'pole konfigureeritud';

  @override
  String get webDiagnosticsMixedContent => 'Segatud sisu';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'See leht laaditakse HTTPS-i kaudu, kuid üks või mitu konfigureeritud URL-i on HTTP. Brauserid blokeerivad HTTPS-i lehtedel HTTP API-de kutsumise.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'Parandus: teenindage oma meediumiserverit või puhverserveri lõpp-punkti HTTPS-i kaudu või laadige Moonfin HTTP kaudu ainult usaldusväärsetes kohalikes võrkudes.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'Praeguste käitusaja seadete põhjal ei tuvastatud ilmset segasisu konfiguratsiooni.';

  @override
  String get webDiagnosticsCorsChecklist => 'CORSi kontrollnimekiri';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Luba brauseri lähtekoht valikus Access-Control-Allow-Origin.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Lisage jaotisesse Access-Control-Allow-Headers Autoriseerimine, X-Emby-Authorization ja X-Emby-Token.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• Avaldage voogesituse ja otsingu käitumise jaoks sisuvahemikku ja aktsepteerimisvahemikku.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• Naaske 204 OPTIONSi lennueelsete taotluste juurde.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'Päise väljavõtte näide (nginxi stiilis)';

  @override
  String get note => 'Märkus';

  @override
  String get webDiagnosticsNonWebNote =>
      'See diagnostikamarsruut on mõeldud veebi koostamiseks. Kui näete seda mõnel teisel platvormil, ei pruugi need kontrollid kehtida.';

  @override
  String get backToServerSelect => 'Tagasi serverisse Valige';

  @override
  String get signOutAllUsers => 'Logi välja kõik kasutajad';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'Mikrofoni luba on jäädavalt keelatud. Luba see süsteemiseadetes.';

  @override
  String get voiceSearchPermissionRequired =>
      'Häälotsingu jaoks on vaja mikrofoni luba.';

  @override
  String get voiceSearchNoMatch => 'Ei saanud sellest aru. Proovi uuesti.';

  @override
  String get voiceSearchNoSpeechDetected => 'Kõnet ei tuvastatud.';

  @override
  String get voiceSearchMicrophoneError => 'Mikrofoni viga.';

  @override
  String get voiceSearchNeedsInternet => 'Häälotsing vajab Internetti.';

  @override
  String get voiceSearchServiceBusy => 'Kõneteenus on hõivatud. Proovi uuesti.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'Mikrofoni luba on jäädavalt keelatud.';

  @override
  String get microphonePermissionDenied => 'Mikrofoni luba on keelatud.';

  @override
  String get speechRecognitionUnavailable =>
      'Kõnetuvastus pole selles seadmes saadaval.';

  @override
  String get openIosRoutePicker => 'Avage iOS-i marsruudi valija';

  @override
  String get airPlayRoutePickerUnavailable =>
      'AirPlay marsruudi valija pole selles seadmes saadaval.';

  @override
  String get videos => 'Videod';

  @override
  String get programs => 'Programmid';

  @override
  String get songs => 'Laulud';

  @override
  String get photoAlbums => 'Fotoalbumid';

  @override
  String get photos => 'Fotod';

  @override
  String get people => 'Inimesed';

  @override
  String get recentlyReleasedEpisodes => 'Hiljuti avaldatud episoodid';

  @override
  String get watchAgain => 'Vaata uuesti';

  @override
  String get guestAppearances => 'Külalisesinemised';

  @override
  String get appearancesSeerr => 'Esinemised (Seerr)';

  @override
  String get crewContributionsSeerr => 'Meeskonna panused (Seerr)';

  @override
  String get personWebsite => 'Ametlik veebisait';

  @override
  String get watchWithGroup => 'Vaadake koos rühmaga';

  @override
  String get watchPartyGroupSubtitles => 'Subtiitrid kõigile';

  @override
  String get watchPartyOwnSubtitles => 'Igaühe enda valik';

  @override
  String get watchPartyLobby => 'Ooteruumis';

  @override
  String get watchPartyUpNextLabel => 'Järgmisena';

  @override
  String get watchPartyRoomSettings => 'Ruumi seaded';

  @override
  String get watchPartyCodeOrLink => 'Ruumi kood või kutselink';

  @override
  String get watchPartyCopyInvite => 'Kopeeri kutselink';

  @override
  String get watchPartyInviteCopied => 'Kutselink kopeeritud';

  @override
  String get watchPartyLetEveryoneVote => 'Luba kõigil filmide üle hääletada';

  @override
  String get watchPartyVoteHelp =>
      'Lisa filme, mille üle kõik saavad hääletada, ja esita seejärel soovitud film. Sarja episoodid valid endiselt sina.';

  @override
  String get watchPartyGuestVoteHelp =>
      'Hääleta selle poolt, mida soovid vaadata. Ühe neist esitab korraldaja.';

  @override
  String get watchPartySearchMovies => 'Otsi filme';

  @override
  String get watchPartyNoSuggestions => 'Hääletamiseks pole veel filme.';

  @override
  String get watchPartySuggested => 'Lisatud ühisvaatamise hääletusse';

  @override
  String watchPartyVoteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count häält',
      one: '$count hääl',
    );
    return '$_temp0';
  }

  @override
  String get watchParty => 'Ühisvaatamine';

  @override
  String get watchPartyUnavailable => 'See server ei paku ühisvaatamist.';

  @override
  String get watchPartyRoomCode => 'Ruumi kood';

  @override
  String get watchPartyStart => 'Alusta ühisvaatamist';

  @override
  String get watchPartyPickTitle =>
      'Ava film või sari ja vali „Vaata koos grupiga”, et otsustada, mida kõik vaatavad.';

  @override
  String get watchPartyWaitingForHost =>
      'Ootame, kuni korraldaja midagi valib.';

  @override
  String get watchPartyShareCode =>
      'Teised liituvad selle koodiga oma ühisvaatamise ekraanilt.';

  @override
  String get watchPartyReconnecting => 'Ühenduse taastamine...';

  @override
  String get watchPartyOffline => 'ühenduseta';

  @override
  String get watchPartyStartForEveryone => 'Alusta kõigile';

  @override
  String watchPartyResumeAt(String time) {
    return 'Jätka kohast $time';
  }

  @override
  String get watchPartyStartFromBeginning => 'Alusta algusest';

  @override
  String watchPartyResumeWhere(String name) {
    return 'Koht, kus $name pooleli jäi – varaseim punkt, kuhu siin on jõutud.';
  }

  @override
  String get watchPartyResumeEarliest =>
      'Varaseim koht, kuhu siinviibijatest on jõutud.';

  @override
  String get watchPartyResumeYours =>
      'Sealt, kus pooleli jäid. Kõik alustavad samast kohast.';

  @override
  String watchPartyResumeNotStarted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count inimest pole seda veel alustanud.',
      one: '1 inimene pole seda veel alustanud.',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyBackToLobby => 'Tagasi ooteruumi';

  @override
  String get watchPartyGuestsCanPause => 'Külalised saavad esitada ja peatada';

  @override
  String get watchPartyEnd => 'Lõpeta kõigi jaoks';

  @override
  String get watchPartyEnded => 'Ühisvaatamine on lõppenud.';

  @override
  String get watchPartyStaged => 'Valitud ühisvaatamiseks';

  @override
  String watchPartyUpNext(String title) {
    return 'Järgmisena: $title';
  }

  @override
  String get watchParties => 'SyncPlay lubatud';

  @override
  String get watchPartyStartWith => 'Alusta ühisvaatamist teenusega';

  @override
  String get watchPartyServiceMoonbaseHint =>
      'Vestlus, reaktsioonid ja hääletamine. Töötab platvormil Moonbase.';

  @override
  String get watchPartyServiceSyncPlayHint =>
      'Jellyfini enda lahendus. Liituda saavad ka sõbrad teistest Jellyfini rakendustest.';

  @override
  String get watchPartyServiceNote =>
      'Saad liituda mõlemat tüüpi ruumidega. See määrab vaid selle, mida ise alustad.';

  @override
  String get watchPartyDuringParty => 'Ühisvaatamise ajal';

  @override
  String get watchPartyChatOverlay => 'Kuva vestlus video peal';

  @override
  String get watchPartyChatOverlaySubtitle =>
      'Uusi sõnumeid näidatakse paar sekundit';

  @override
  String get watchPartyAlerts => 'Ühisvaatamise teavitused';

  @override
  String get watchPartyAlertsSubtitle =>
      'Anna märku, kui keegi selles serveris ühisvaatamise alustab';

  @override
  String get watchPartyJoinWithCode => 'Liitu koodiga';

  @override
  String get watchPartyOnThisServer => 'Selles serveris';

  @override
  String watchPartyCountOnServer(int count) {
    return '$count selles serveris';
  }

  @override
  String get watchPartyRoomsHint =>
      'Liitumiseks peab sul olema sisule juurdepääs. Ruum suletakse, kui viimane osaleja lahkub.';

  @override
  String get watchPartyRoomsEmpty =>
      'Siin kuvatakse ühisvaatamised, millega saad liituda. Kas said kelleltki koodi? Vali „Liitu koodiga”.';

  @override
  String get watchPartyPasteHint =>
      'Siia saad kleepida ka kutselingi. Telefonis avab link Moonfini otse ühisvaatamises.';

  @override
  String watchPartyWatchingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vaatamas',
      one: '$count vaatamas',
    );
    return '$_temp0';
  }

  @override
  String watchPartyHostsParty(String name) {
    return 'Ühisvaatamine: $name';
  }

  @override
  String get watchPartyEveryoneControlsShort => 'Kõik juhivad';

  @override
  String get watchPartyVotingNow => 'Hääletatakse, mida vaadata';

  @override
  String get watchPartyNeedsMoonbase =>
      'Ühisvaatamised vajavad selles serveris pistikprogrammi Moonbase';

  @override
  String get watchPartyNeedsMoonbaseHint =>
      'Palu serveri haldajal paigaldada pistikprogramm Moonbase. Jellyfinis töötab SyncPlay ka ilma selleta.';

  @override
  String get watchPartyWrongPin => 'See PIN-kood ei toiminud. Proovi uuesti.';

  @override
  String get watchPartyTooManyTries => 'Liiga palju katseid. Oota minut.';

  @override
  String get watchPartyFull => 'See ühisvaatamine on täis.';

  @override
  String get watchPartyNoSuchCode => 'Selle koodiga tuba ei ole.';

  @override
  String get watchPartyNoAccess =>
      'Sul pole juurdepääsu sellele, mida nad vaatavad.';

  @override
  String get watchPartyRemoved => 'Korraldaja eemaldas su ühisvaatamisest.';

  @override
  String get watchPartyYours => 'Sinu ühisvaatamine';

  @override
  String get watchPartyInviteHint =>
      'Kleebi see ükskõik millisesse vestlusse. See avab selles serveris lehe, millel on nupp „Ava Moonfinis”.';

  @override
  String get watchPartySendInvite => 'Saada kutse';

  @override
  String get watchPartyScanInvite =>
      'Skanni telefoniga kutselink ja saada see sealt edasi. Või jaga lihtsalt koodi.';

  @override
  String get watchPartyStartsTogether =>
      'Esitus ootab kõigi mängijate valmisolekut kuni 10 sekundit ja loeb seejärel 3, 2, 1.';

  @override
  String get watchPartyStatusInSync => 'Sünkroonis';

  @override
  String get watchPartyStatusCatchingUp => 'Jõuab järele';

  @override
  String get watchPartyStatusBuffering => 'Puhverdab';

  @override
  String get watchPartyStatusNotWatching => 'Ei vaata';

  @override
  String get watchPartyStatusReady => 'Valmis';

  @override
  String get watchPartyStatusJoining => 'Liitumas';

  @override
  String get watchPartyHost => 'Korraldaja';

  @override
  String watchPartyWaitingFor(String name) {
    return 'Kasutaja $name mängija ootel';
  }

  @override
  String watchPartyWaitingForCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Oodatakse $count mängijat',
      one: 'Oodatakse $count mängijat',
    );
    return '$_temp0';
  }

  @override
  String watchPartyStartingAnyway(int seconds) {
    return 'Algab igal juhul $seconds s pärast';
  }

  @override
  String get watchPartyStartingTogether => 'Alustame koos';

  @override
  String watchPartyToastPaused(String name) {
    return '$name peatas';
  }

  @override
  String watchPartyToastResumed(String name) {
    return '$name jätkas';
  }

  @override
  String watchPartyToastSkipped(String name, String time) {
    return '$name liikus ajale $time';
  }

  @override
  String watchPartyToastJoined(String name) {
    return '$name liitus';
  }

  @override
  String watchPartyToastLeft(String name) {
    return '$name lahkus';
  }

  @override
  String watchPartyToastSwitched(String name, String title) {
    return '$name vahetas sisu: $title';
  }

  @override
  String get watchPartyToastYouAreHost => 'Oled nüüd korraldaja';

  @override
  String watchPartyToastNewHost(String name) {
    return '$name on nüüd korraldaja';
  }

  @override
  String get watchPartyToastEveryoneControls =>
      'Nüüd saavad kõik taasesitust juhtida';

  @override
  String get watchPartyToastHostControls =>
      'Nüüd juhib taasesitust ainult korraldaja';

  @override
  String get watchPartyOnlyHostControls =>
      'Taasesitust saab juhtida ainult korraldaja.';

  @override
  String get watchPartyToastReconnecting =>
      'Ühenduse taastamine ühisvaatamisega...';

  @override
  String get watchPartyToastReconnected => 'Tagasi ühisvaatamises';

  @override
  String watchPartyToastEnded(String name) {
    return '$name lõpetas ühisvaatamise';
  }

  @override
  String get watchPartyChat => 'Vestlus';

  @override
  String get watchPartySendToParty => 'Saada ühisvaatamisse';

  @override
  String get watchPartyBackToClose => 'Sulgemiseks vajuta Tagasi';

  @override
  String get watchPartyType => 'Tüüp';

  @override
  String get watchPartyReplyHaha => 'Haha';

  @override
  String get watchPartyReplyNoWay => 'Ei või olla';

  @override
  String get watchPartyReplyPausePlease => 'Paus, palun';

  @override
  String get watchPartyReplyBrb => 'Kohe tagasi';

  @override
  String get watchPartyReplyAgain => 'Veel kord!';

  @override
  String get watchPartyReactionLove => 'Armastus';

  @override
  String get watchPartyReactionHaha => 'Haha';

  @override
  String get watchPartyReactionWow => 'Vau';

  @override
  String get watchPartyReactionSad => 'Kurb';

  @override
  String get watchPartyReactionFire => 'Tuli';

  @override
  String get watchPartyReactionPopcorn => 'Popkorn';

  @override
  String get watchPartyMakeHost => 'Määra korraldajaks';

  @override
  String get watchPartyEveryoneControls => 'Kõik saavad taasesitust juhtida';

  @override
  String get watchPartyEveryoneControlsHint =>
      'Kõik saavad esitada, peatada ja kerida';

  @override
  String get watchPartyRoomPin => 'Ruumi PIN';

  @override
  String get watchPartyRoomPinHint => 'Küsi enne liitumist PIN-koodi';

  @override
  String get watchPartyPinDigits => '4–8 numbrit';

  @override
  String get watchPartyLeave => 'Lahku';

  @override
  String watchPartyLeaveHandsOver(String name) {
    return 'Lahku · korraldajaks jääb $name';
  }

  @override
  String watchPartyStartedBy(String name) {
    return '$name alustas ühisvaatamist';
  }

  @override
  String watchPartyInLobbyCount(String title, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$title · $count ooteruumis',
      one: '$title · $count ooteruumis',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyFirstOnHome =>
      'See on avalehel ühisvaatamiste seas esimene';

  @override
  String watchPartyAddServerQuestion(String address) {
    return 'See kutse on mõeldud serverile, mida sa pole veel lisanud: $address. Liitumiseks lisa server ja logi sisse.';
  }

  @override
  String get disk => 'Ketas';

  @override
  String get openInBrowser => 'Avage brauseris';

  @override
  String get achievementBadges => 'Saavutusmärgid';

  @override
  String get achievementBadgesSubtitle =>
      'Vaatamise eest teenitud märgid, auastmed ja ülesanded';

  @override
  String get achievementsBadges => 'Märgid';

  @override
  String achievementsBadgeCount(int unlocked, int total) {
    return '$unlocked / $total märgist';
  }

  @override
  String get achievementsUnlockToasts => 'Märgi avamise teavitused';

  @override
  String get achievementsUnlockToastsSubtitle =>
      'Kuva teavitus, kui avad märgi';

  @override
  String get achievementsUnlockedNotification => 'Saavutus avatud';

  @override
  String achievementsUnlockedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count saavutust avatud',
      one: '$count saavutus avatud',
    );
    return '$_temp0';
  }

  @override
  String achievementsUnlockedMore(int count) {
    return '+$count rohkem';
  }

  @override
  String get achievementsQuests => 'Ülesanded';

  @override
  String achievementsQuestCount(int count) {
    return '$count lõpetatud';
  }

  @override
  String get achievementsLeaderboard => 'Edetabel';

  @override
  String get achievementsLeaderboardSubtitle =>
      'Sinu võrdlus selle serveri teiste kasutajatega';

  @override
  String get achievementsRecap => 'Kokkuvõte';

  @override
  String get achievementsRecapSubtitle => 'Mida hiljuti vaatasid';

  @override
  String get achievementsLibraryCompletion => 'Teegi läbimine';

  @override
  String achievementsLibraryCount(int count) {
    return '$count teeki';
  }

  @override
  String achievementsScore(int score) {
    return '$score punkti';
  }

  @override
  String get achievementsScoreLabel => 'Punktid';

  @override
  String get achievementsTopRank => 'Kõrgeim auaste saavutatud';

  @override
  String achievementsPointsToNextRank(int points, String tier) {
    return '$points punkti auastmeni $tier';
  }

  @override
  String achievementsCurrentStreak(int days) {
    return '$days-päevane seeria';
  }

  @override
  String achievementsBestStreak(int days) {
    return 'Parim: $days päeva';
  }

  @override
  String get achievementsShowcase => 'Väljapanek';

  @override
  String get achievementsUnlocked => 'Avatud';

  @override
  String get achievementsLocked => 'Lukustatud';

  @override
  String get achievementsNothingHere => 'Siin pole veel midagi.';

  @override
  String get achievementsHiddenBadge => 'Peidetud saavutus';

  @override
  String achievementsUnlockedOn(String date) {
    return 'Avatud $date';
  }

  @override
  String achievementsPoints(int points) {
    return '$points p';
  }

  @override
  String get achievementsDailyQuests => 'Igapäevane';

  @override
  String get achievementsWeeklyQuests => 'Iganädalane';

  @override
  String achievementsQuestReward(int points) {
    return '+$points';
  }

  @override
  String get achievementsRerollDaily => 'Loosi uued päevaülesanded';

  @override
  String get achievementsRerollWeekly => 'Loosi uued nädalaülesanded';

  @override
  String get achievementsRerollOffer => 'Vaheta see komplekt teise vastu';

  @override
  String get achievementsRerollSpentDaily =>
      'Täna kasutatud, taastub südaööl (UTC)';

  @override
  String get achievementsRerollSpentWeekly =>
      'Sel nädalal kasutatud, taastub esmaspäeval (UTC)';

  @override
  String get achievementsRerollConfirm => 'Kas loosida need ülesanded uuesti?';

  @override
  String get achievementsRerollConfirmBody =>
      'Sul on üks päevane ja üks iganädalane ümberloosimine ning see kulutab selle ära.';

  @override
  String get achievementsRerollFailed =>
      'Neid ülesandeid ei õnnestunud uuesti loosida.';

  @override
  String get achievementsSuggested => 'Vaatamiseks soovitatud';

  @override
  String get achievementsNoSuggestions =>
      'Selle märgi jaoks pole midagi soovitada.';

  @override
  String get achievementsProgressLabel => 'Edenemine';

  @override
  String get achievementsLoadout => 'Varustus';

  @override
  String get achievementsLoadoutSubtitle =>
      'Kulutatavad punktid ja sinu võimendused';

  @override
  String get achievementsAppearance => 'Välimus';

  @override
  String get achievementsAppearanceSubtitle => 'Profiili avatar ja tiitel';

  @override
  String get achievementsAvatars => 'Avatarid';

  @override
  String get achievementsTitles => 'Pealkirjad';

  @override
  String get achievementsEquipped => 'Kasutusel';

  @override
  String get achievementsOwned => 'Olemas';

  @override
  String achievementsEarnedAt(int score) {
    return 'Teenitakse koguskooriga $score';
  }

  @override
  String get achievementsAppearanceEmpty =>
      'Sellel serveril pole kasutatavaid avatare ega tiitleid.';

  @override
  String get achievementsAppearanceFailed =>
      'Profiili välimust ei õnnestunud muuta.';

  @override
  String get achievementsPowerUps => 'Võimendid';

  @override
  String get achievementsStats => 'Statistika';

  @override
  String get achievementsStatsSubtitle => 'Sinu rekordid ja serveri seis';

  @override
  String get achievementsStatsWatched => 'Vaadatud';

  @override
  String get achievementsStatsBests => 'Rekordid';

  @override
  String get achievementsStatsHabits => 'Harjumused';

  @override
  String get achievementsStatsVariety => 'Mitmekülgsus';

  @override
  String get achievementsStatsServer => 'See server';

  @override
  String get achievementsStatsClock => 'Millal vaatad';

  @override
  String get achievementsStatItems => 'Vaadatud üksused';

  @override
  String get achievementsStatMovies => 'Vaadatud filmid';

  @override
  String get achievementsStatSeries => 'Lõpetatud sarjad';

  @override
  String get achievementsStatHours => 'Vaadatud tunnid';

  @override
  String get achievementsStatDays => 'Vaatamispäevad';

  @override
  String get achievementsStatRewatches => 'Uuestivaatamised';

  @override
  String get achievementsStatBestWatchStreak => 'Parim vaatamisseeria';

  @override
  String get achievementsStatBestLoginStreak => 'Parim sisselogimisseeria';

  @override
  String get achievementsStatMostEpisodes => 'Enim episoode päevas';

  @override
  String get achievementsStatMostMovies => 'Enim filme päevas';

  @override
  String get achievementsStatLongestItem => 'Pikim üksus';

  @override
  String get achievementsStatBestCombo => 'Parim kombo';

  @override
  String get achievementsStatLateNight => 'Hilisöised vaatamiskorrad';

  @override
  String get achievementsStatEarlyMorning => 'Varahommikused seansid';

  @override
  String get achievementsStatWeekend => 'Nädalavahetuse seansid';

  @override
  String get achievementsStatDaysSignedIn => 'Sisselogimispäevad';

  @override
  String get achievementsStatLibraries => 'Külastatud teegid';

  @override
  String get achievementsStatGenres => 'Vaadatud žanrid';

  @override
  String get achievementsStatDecades => 'Vaadatud kümnendid';

  @override
  String get achievementsStatCountries => 'Vaadatud riigid';

  @override
  String get achievementsStatLanguages => 'Vaadatud keeled';

  @override
  String get achievementsStatUsers => 'Kasutajad';

  @override
  String get achievementsStatBadgesUnlocked => 'Teenitud märgid';

  @override
  String get achievementsStatScoreEarned => 'Teenitud punktid';

  @override
  String get achievementsStatCommonBadge => 'Kõige levinum märk';

  @override
  String get achievementsActivity => 'Tegevus';

  @override
  String get achievementsActivitySubtitle => 'Mida server on hiljuti avanud';

  @override
  String achievementsActivityUnlocked(String user, String badge) {
    return '$user avas märgi $badge';
  }

  @override
  String get achievementsShop => 'Pood';

  @override
  String get achievementsShopSubtitle => 'Kuluta punkte lisavõimendustele';

  @override
  String achievementsShopPack(String name, int count) {
    return '$name ×$count';
  }

  @override
  String get achievementsShopEmpty => 'Praegu pole midagi müügis.';

  @override
  String get achievementsBuyConfirm => 'Kas osta see?';

  @override
  String get achievementsBuyConfirmBody =>
      'See võetakse otse sinu punktikontolt.';

  @override
  String get achievementsBuyFailed => 'Ost ei õnnestunud.';

  @override
  String get achievementsScoreBank => 'Punktijääk';

  @override
  String get achievementsBoost => 'XP-võimendus';

  @override
  String get achievementsBoostBody =>
      'Kahekordistab skoori üheks tunniks. Uuesti kasutamisel algab tund otsast peale.';

  @override
  String get achievementsDoubleCredit => 'Topeltarvestus';

  @override
  String get achievementsDoubleCreditBody =>
      'Järgmine lõpetatud sisu läheb märkide arvestuses topelt.';

  @override
  String get achievementsStreakFreeze => 'Seeria külmutamine';

  @override
  String get achievementsStreakFreezeBody =>
      'Katab ühe vahelejäänud päeva. Korraga saab varuks hoida ainult ühte.';

  @override
  String achievementsPowerUpHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count olemas',
      one: '1 olemas',
      zero: 'Pole ühtegi',
    );
    return '$_temp0';
  }

  @override
  String get achievementsPowerUpActive => 'Praegu aktiivne';

  @override
  String get achievementsUsePowerUp => 'Kas kasutada seda võimendust?';

  @override
  String get achievementsUsePowerUpBody =>
      'See kulutatakse kohe pärast kinnitamist.';

  @override
  String get achievementsPowerUpFailed =>
      'Seda võimendust ei õnnestunud kasutada.';

  @override
  String get achievementsHours => 'Tunnid';

  @override
  String get achievementsStreak => 'Seeria';

  @override
  String get achievementsPeriodWeek => 'Nädal';

  @override
  String get achievementsPeriodMonth => 'Kuu';

  @override
  String get achievementsPeriodYear => 'Aasta';

  @override
  String achievementsDaysWatched(int count) {
    return '$count päeva vaadatud';
  }

  @override
  String achievementsBadgesEarned(int count) {
    return '$count märki teenitud';
  }

  @override
  String get achievementsTopDirectors => 'Enim vaadatud režissöörid';

  @override
  String get achievementsTopActors => 'Enim vaadatud näitlejad';

  @override
  String get achievementsLoadFailed => 'Sinu saavutusi ei õnnestunud laadida.';

  @override
  String get friends => 'Sõbrad';

  @override
  String get friendsSubtitle =>
      'Vaata, kes on võrgus, ja vestle selle serveri inimestega';

  @override
  String get friendsShowButton => 'Kuva sõprade nupp';

  @override
  String get friendsShowButtonSubtitle =>
      'Sõbrad ja vestlus pistikprogrammist Achievement Badges';

  @override
  String get friendsMessages => 'Sõnumid';

  @override
  String friendsUnreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lugemata sõnumit',
      one: '1 lugemata sõnum',
      zero: 'Lugemata sõnumeid pole',
    );
    return '$_temp0';
  }

  @override
  String get friendsRequests => 'Sõbrakutsed';

  @override
  String friendsRequestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ootab sinu vastust',
      one: '1 ootab sinu vastust',
      zero: 'Pole midagi ootel',
    );
    return '$_temp0';
  }

  @override
  String get friendsAdd => 'Lisa sõpru';

  @override
  String get friendsAddSubtitle => 'Leia inimesi sellest serverist';

  @override
  String get friendsPrivacy => 'Privaatsus';

  @override
  String get friendsPrivacySubtitle => 'Mida sinu sõbrad näevad';

  @override
  String get friendsOnline => 'Võrgus';

  @override
  String get friendsOffline => 'Võrgust väljas';

  @override
  String get friendsNone =>
      'Sõpru pole veel. Lisa sellest serverist inimesi, et neid siin näha.';

  @override
  String friendsWatching(String title) {
    return 'Vaatab: $title';
  }

  @override
  String friendsLastWatched(String title) {
    return 'Viimati vaadatud: $title';
  }

  @override
  String friendsLastSeen(String time) {
    return 'Viimati nähtud: $time';
  }

  @override
  String get friendsLoadFailed =>
      'Laadimine ebaõnnestus. Kontrolli ühendust ja proovi uuesti.';

  @override
  String get friendsActionFailed =>
      'See ei õnnestunud. Proovi hetke pärast uuesti.';

  @override
  String get friendsIncoming => 'Ootab sind';

  @override
  String get friendsOutgoing => 'Sinu saadetud';

  @override
  String get friendsNoRequests => 'Sõbrakutseid pole.';

  @override
  String get friendsAccept => 'Võta vastu';

  @override
  String get friendsDecline => 'Keeldumine';

  @override
  String get friendsCancelRequest => 'Tühista taotlus';

  @override
  String friendsRequestFrom(String name) {
    return '$name soovib sõbraks saada';
  }

  @override
  String friendsCancelRequestBody(String name) {
    return 'Kas tühistad kasutajale $name saadetud taotluse?';
  }

  @override
  String get friendsSearchHint => 'Otsi inimesi';

  @override
  String get friendsNoMatches => 'Selle nimega ei leitud kedagi.';

  @override
  String friendsRequestSent(String name) {
    return 'Taotlus saadetud kasutajale $name';
  }

  @override
  String get friendsSendRequest => 'Lisa sõbraks';

  @override
  String get friendsSendMessage => 'Saada sõnum';

  @override
  String friendsOpenItem(String title) {
    return 'Ava $title';
  }

  @override
  String get friendsRemove => 'Eemalda sõber';

  @override
  String friendsRemoveBody(String name) {
    return 'Kas eemaldada $name sõprade hulgast? Saad ta hiljem uuesti lisada.';
  }

  @override
  String get friendsBlock => 'Blokeeri';

  @override
  String get friendsUnblock => 'Tühista blokeering';

  @override
  String friendsBlockBody(String name) {
    return 'Kas blokeerida kasutaja $name? Kumbki teist ei saa teisele otsesõnumeid saata. Ühised grupivestlused jäävad avatuks.';
  }

  @override
  String friendsUnblockBody(String name) {
    return 'Kas tühistada kasutaja $name blokeering?';
  }

  @override
  String get friendsBlocked => 'Blokeeritud kasutajad';

  @override
  String friendsProfileHidden(String name) {
    return '$name hoiab oma profiili privaatsena.';
  }

  @override
  String get friendsAppearOffline => 'Näi võrguühenduseta';

  @override
  String get friendsAppearOfflineSubtitle =>
      'Sõbrad näevad sind alati võrguühenduseta olekus';

  @override
  String get friendsHideNowPlaying => 'Peida, mida vaatan';

  @override
  String get friendsHideNowPlayingSubtitle =>
      'Sõbrad näevad sind endiselt võrgus, kuid mitte seda, mida esitatakse';

  @override
  String get friendsHideLastWatched => 'Peida viimati vaadatu';

  @override
  String get friendsHideLastWatchedSubtitle =>
      'Kui oled võrguühenduseta, ei näe sõbrad, mida viimati vaatasid';

  @override
  String get friendsMessageNotifications => 'Sõnumiteavitused';

  @override
  String get friendsMessageNotificationsSubtitle =>
      'Kuva bänner, kui sõber sulle sõnumi saadab';

  @override
  String get friendsMuteDuringPlayback => 'Vaigista taasesituse ajal';

  @override
  String get friendsMuteDuringPlaybackSubtitle =>
      'Video või mängu ajal sõnumibännereid ei näidata';

  @override
  String get friendsSaveFailed => 'Sinu seadeid ei õnnestunud salvestada.';

  @override
  String get chatNew => 'Uus sõnum';

  @override
  String get chatNewSubtitle => 'Alusta vestlust sõbraga';

  @override
  String get chatNewGroup => 'Uus grupp';

  @override
  String get chatNewGroupSubtitle => 'Vestle mitme sõbraga korraga';

  @override
  String get chatNone => 'Sõnumeid pole veel.';

  @override
  String get chatYou => 'Sina';

  @override
  String chatYouSaid(String text) {
    return 'Sina: $text';
  }

  @override
  String get chatPhoto => 'Foto';

  @override
  String get chatEmoji => 'Emoji';

  @override
  String get chatEmojiSearch => 'Otsi emojisid';

  @override
  String get chatNoRecentEmoji => 'Hiljutisi emojisid pole';

  @override
  String get chatViewPhoto => 'Vaata fotot';

  @override
  String get chatHint => 'Kirjuta sõnum';

  @override
  String get chatAttach => 'Saada foto';

  @override
  String get chatEdited => 'muudetud';

  @override
  String get chatSeen => 'Nähtud';

  @override
  String get chatSent => 'Saadetud';

  @override
  String get chatEditing => 'Sõnumi muutmine';

  @override
  String get chatMessageOptions => 'Sõnumi valikud';

  @override
  String get chatDeleteBody => 'Kas kustutada see sõnum kõigi jaoks?';

  @override
  String get chatClear => 'Tühjenda vestlus';

  @override
  String get chatClearBody =>
      'Kas kustutada kõik selle vestluse sõnumid kõigi osalejate jaoks?';

  @override
  String get chatGroupInfo => 'Grupi teave';

  @override
  String get chatGroupName => 'Grupi nimi';

  @override
  String chatMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count liiget',
      one: '1 liige',
    );
    return '$_temp0';
  }

  @override
  String get chatOwner => 'Omanik';

  @override
  String get chatAdmin => 'Logo';

  @override
  String get chatMakeAdmin => 'Määra administraatoriks';

  @override
  String get chatRemoveAdmin => 'Eemalda administraatoriõigused';

  @override
  String get chatRemoveMember => 'Eemalda grupist';

  @override
  String get chatAddMember => 'Lisa inimesi';

  @override
  String get chatNobodyToAdd => 'Rohkem pole kedagi lisada.';

  @override
  String get chatLeave => 'Lahku rühmast';

  @override
  String get chatLeaveBody =>
      'Kas soovid sellest grupist lahkuda? Uuesti liitumiseks peab keegi su tagasi lisama.';

  @override
  String get chatCreate => 'Loo grupp';

  @override
  String get chatPickMembers => 'Vali vähemalt kaks sõpra';

  @override
  String chatNewMessageFrom(String name) {
    return 'Uus sõnum saatjalt $name';
  }

  @override
  String get chatImageTooLarge => 'See pilt on suurem kui 8 MB.';

  @override
  String get chatImageUnsupported =>
      'Saata saab ainult PNG-, JPEG-, GIF- ja WebP-pilte.';

  @override
  String get embeddedBrowserNotAvailable =>
      'Manustatud brauser pole sellel platvormil saadaval.';

  @override
  String get adminRestartServerConfirmation =>
      'Kas olete kindel, et soovite serveri taaskäivitada?';

  @override
  String get adminShutdownServerConfirmation =>
      'Kas olete kindel, et soovite serveri sulgeda? Peate selle käsitsi taaskäivitama.';

  @override
  String get internal => 'Sisemine';

  @override
  String get idle => 'Tühikäik';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'Ühtegi kasutajat ei leitud';

  @override
  String get adminNoUsersMatchSearch =>
      'Teie otsingule ei vasta ükski kasutaja';

  @override
  String get adminNoDevicesFound => 'Ühtegi seadet ei leitud';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'Ükski seade ei vasta praegustele filtritele';

  @override
  String get remoteAccess => 'Kaugjuurdepääs';

  @override
  String get localOnly => 'Ainult kohalik';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'Meediaanalüüsi laadimine ebaõnnestus';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'Kombineeritud analüüs kõigis meediumiteekides.';

  @override
  String get analyticsTopArtists => 'Tippkunstnikud';

  @override
  String get analyticsTopAuthors => 'Parimad autorid';

  @override
  String get analyticsTopContributors => 'Peamised panustajad';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kogu',
      one: '1 kogu',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'Selle valiku jaoks pole veel ühtegi indekseeritud meedia kogusummat saadaval.';

  @override
  String get analyticsLibraryDetails => 'Raamatukogu üksikasjad';

  @override
  String get analyticsLibraryBreakdown => 'Raamatukogu jaotus';

  @override
  String get analyticsNoLibrariesAvailable =>
      'Ühtegi raamatukogu pole saadaval.';

  @override
  String get analyticsLibraryShare => 'Sisu osakaal teekide kaupa';

  @override
  String get analyticsTopRating => 'Levinuim vanusepiirang';

  @override
  String get analyticsTypicalRuntime => 'Tüüpiline kestus';

  @override
  String analyticsShareOfItems(String percent) {
    return '$percent% sisust';
  }

  @override
  String get adminServerAdministrationTitle => 'Serveri administreerimine';

  @override
  String get adminServerPathData => 'Andmed';

  @override
  String get adminServerPathImageCache => 'Pildi vahemälu';

  @override
  String get adminServerPathCache => 'Vahemälu';

  @override
  String get adminServerPathLogs => 'Palgid';

  @override
  String get adminServerPathMetadata => 'Metaandmed';

  @override
  String get adminServerPathTranscode => 'Ümberkodeerimine';

  @override
  String get adminServerPathWeb => 'Veeb';

  @override
  String get adminNoServerPathsReturned =>
      'See server ei tagastanud ühtegi serveriteed.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% kasutatud';
  }

  @override
  String get userActivity => 'Kasutaja tegevus';

  @override
  String get systemEvents => 'Süsteemi sündmused';

  @override
  String get needsAttention => 'Vajab Tähelepanu';

  @override
  String get homeVideos => 'Koduvideod';

  @override
  String get mixedContent => 'Segatud sisu';

  @override
  String get homeVideosAndPhotos => 'Koduvideod ja fotod';

  @override
  String get mixedMoviesAndShows => 'Segafilmid ja -saated';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'Salvestisi ei leitud';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return '.$extension arhiivist ei leitud ühtegi pildilehte.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'Manustatud renderdaja ebaõnnestus ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'EPUB-i renderdaja nurjus ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'Lugeja jaoks puudub kohalik fail: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return 'HTTP $status raamatuandmete avamisel aadressilt $uri';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'Loetava raamatu lõpp-punkt pole saadaval';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'Toetamata koomiksiarhiivi vorming: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'CBR-i ekstraheerimise pistikprogramm pole sellel platvormil saadaval.';

  @override
  String get failedToExtractCbrArchive =>
      '.cbr arhiivi ekstraktimine ebaõnnestus.';

  @override
  String get cb7ExtractionUnavailable =>
      'CB7 ekstraheerimine pole sellel platvormil saadaval.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'CB7 ekstraheerimise pistikprogramm pole sellel platvormil saadaval.';

  @override
  String get autoHdrSwitching => 'Automaatne HDR-i vahetamine';

  @override
  String get autoHdrSwitchingDescription =>
      'Lubage HDR-i automaatselt HDR-video taasesitamiseks ja taastage väljumisel kuvarežiim.';

  @override
  String get whenFullscreen => 'Täisekraanil';

  @override
  String get changeArtwork => 'Muuda kujunduspilti';

  @override
  String get missing => 'Puudub';

  @override
  String get clearAllArtworkButton => 'Kas tühjendada kõik kujunduspildid?';

  @override
  String get clearAllArtworkWarning =>
      'Kas oled kindel, et soovid kõik allalaaditud kujunduspildid tühjendada?';

  @override
  String get confirmClear => 'Kinnita tühjendamine';

  @override
  String confirmClearMessage(String itemType) {
    return 'Kas oled kindel, et soovid tühjendada selle: $itemType?';
  }

  @override
  String get uploadButton => 'Kas laadida üles?';

  @override
  String get resolutionLabel => 'Eraldusvõime: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'Näita ainult liidese keeles kujunduspilte';

  @override
  String get confirmClearAll => 'Kinnita kõigi tühjendamine';

  @override
  String get imageUploadSuccess => 'Pilt laaditi edukalt üles!';

  @override
  String imageUploadFailed(String error) {
    return 'Pildi üleslaadimine ebaõnnestus: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'Pildi määramine ebaõnnestus: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'Pildi kustutamine ebaõnnestus: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'Kõigi kujunduspiltide tühjendamine ebaõnnestus: $error';
  }

  @override
  String get yes => 'Jah';

  @override
  String get posterCategory => 'Plakat';

  @override
  String get backdropsCategory => 'Taustapildid';

  @override
  String get bannerCategory => 'Bänner';

  @override
  String get logoCategory => 'Logo';

  @override
  String get thumbnailCategory => 'Pisipilt';

  @override
  String get artCategory => 'Kujunduspilt';

  @override
  String get discArtCategory => 'Plaadi kujundus';

  @override
  String get screenshotCategory => 'Ekraanipilt';

  @override
  String get boxCoverCategory => 'Karbi esikaas';

  @override
  String get boxRearCoverCategory => 'Karbi tagakaas';

  @override
  String get menuArtCategory => 'Menüü kujundus';

  @override
  String get confirmItemPoster => 'plakat';

  @override
  String get confirmItemBackdrop => 'taustapilt';

  @override
  String get confirmItemBanner => 'bänner';

  @override
  String get confirmItemLogo => 'logo';

  @override
  String get confirmItemThumbnail => 'pisipilt';

  @override
  String get confirmItemArt => 'kujunduspilt';

  @override
  String get confirmItemDiscArt => 'plaadi kujundus';

  @override
  String get confirmItemScreenshot => 'ekraanipilt';

  @override
  String get confirmItemBoxCover => 'karbi esikaas';

  @override
  String get confirmItemBoxRearCover => 'karbi tagakaas';

  @override
  String get confirmItemMenuArt => 'menüü kujundus';

  @override
  String get resolutionAll => 'Kõik';

  @override
  String get resolutionHigh => 'Kõrge (1080p+)';

  @override
  String get resolutionMedium => 'Keskmine (720p)';

  @override
  String get resolutionLow => 'Madal (<720p)';

  @override
  String get sources => 'Allikad';

  @override
  String get audiobookChapters => 'Peatükid';

  @override
  String get audiobookBookmarks => 'Järjehoidjad';

  @override
  String get audiobookNotes => 'Märkmed';

  @override
  String get audiobookQueue => 'Järjekord';

  @override
  String get audiobookTimeline => 'Ajajoon';

  @override
  String get audiobookTimelineEmpty => 'Ajajoon on tühi';

  @override
  String get audiobookFocusedTimeline => 'Kitsendatud ajajoon';

  @override
  String get audiobookFullTimeline => 'Täielik ajajoon';

  @override
  String get audiobookExportBookmarks => 'Ekspordi järjehoidjad';

  @override
  String get audiobookExportNotes => 'Ekspordi märkmed';

  @override
  String get audiobookExportAll => 'Ekspordi kõik';

  @override
  String audiobookExportSuccess(String path) {
    return 'Eksporditud asukohta $path';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'Eksportimine ebaõnnestus: $error';
  }

  @override
  String get audiobookLyrics => 'Laulusõnad';

  @override
  String get audiobookAddBookmark => 'Lisa järjehoidja';

  @override
  String get audiobookAddNote => 'Lisa märge';

  @override
  String get audiobookEditNote => 'Muuda märget';

  @override
  String get audiobookNoteHint => 'Kirjuta selle koha kohta märge';

  @override
  String get audiobookSleepTimer => 'Unetaimer';

  @override
  String get audiobookSleepOff => 'Väljas';

  @override
  String get audiobookSleepEndOfChapter => 'Peatüki lõpp';

  @override
  String get audiobookSleepCustom => 'Kohandatud';

  @override
  String audiobookSleepRemaining(String remaining) {
    return '$remaining jäänud';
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
  String get audiobookPlaybackSpeed => 'Esituskiirus';

  @override
  String get audiobookRemainingTime => 'Jäänud';

  @override
  String get audiobookElapsedTime => 'Möödunud';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return 'Tagasi $seconds s';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return 'Edasi $seconds s';
  }

  @override
  String get audiobookPreviousChapter => 'Eelmine peatükk';

  @override
  String get audiobookNextChapter => 'Järgmine peatükk';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'Peatükk $current/$total';
  }

  @override
  String get audiobookNoChapters => 'Peatükke pole';

  @override
  String get audiobookNoBookmarks => 'Järjehoidjaid pole veel';

  @override
  String get audiobookNoNotes => 'Märkmeid pole veel';

  @override
  String audiobookBookmarkAdded(String position) {
    return 'Järjehoidja lisatud kohta $position';
  }

  @override
  String get audiobookSpeedReset => 'Lähtesta kiirusele 1.0x';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'Salvesta';

  @override
  String get audiobookCancel => 'Tühista';

  @override
  String get audiobookDelete => 'Kustuta';

  @override
  String get subtitlePreferencesDescription =>
      'Muuda subtiitrite režiime, vaikekeeli, välimust ja renderdamisvalikuid.';

  @override
  String get subtitleRendering => 'Subtiitrite renderdamine';

  @override
  String get displayOptions => 'Kuvamisvalikud';

  @override
  String get releaseDateAscending => 'Ilmumiskuupäev (kasvav)';

  @override
  String get releaseDateDescending => 'Ilmumiskuupäev (kahanev)';

  @override
  String get groupContributions => 'Rühmita panused';

  @override
  String get groupMultipleRoles => 'Rühmita mitu rolli';

  @override
  String get libraryWriteAccessWarningTitle => 'Kogu kirjutusõiguse hoiatus';

  @override
  String get libraryWriteAccessHowToFix => 'Kuidas seda parandada:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. Anna Jellyfini teenuse kasutajale (nt jellyfin või Dockeri PUID/PGID) kirjutusõigused serveris asuvatele meediakogu kaustadele.\n\n2. Või mine Jellyfini juhtpaneelile -> Kogud, muuda seda kogu ja keela „Salvesta kujunduspildid meediakaustadesse“, et kujunduspilte hoitaks Jellyfini sisemises andmebaasis.';

  @override
  String get dismiss => 'Sulge';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'Sinu kogu \"$libraryName\" on seadistatud salvestama kujunduspilte otse meediakaustadesse (valik „Salvesta kujunduspildid meediakaustadesse“ on lubatud). Jellyfin kontrollis aga kirjutusõigust ja tal pole luba sellesse kataloogi faile kirjutada:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Näib, et Jellyfinil ei õnnestunud kujunduspilti uuendada. Sinu kogu on seadistatud salvestama kujunduspilte otse meediakaustadesse (valik „Salvesta kujunduspildid meediakaustadesse“ on lubatud). See viga tekib tavaliselt siis, kui Jellyfini serveriprotsessil pole luba sinu meediakataloogidesse faile kirjutada.';

  @override
  String get replay => 'Esita uuesti';

  @override
  String get fileInformation => 'Faili teave';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'Suurus: $size  •  Vorming: $format';
  }

  @override
  String dateCreatedFormat(Object date) {
    return 'Lisamiskuupäev: $date';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'Näita kõiki ($count) helirada';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'Näita kõiki ($count) subtiitrirada';
  }

  @override
  String get checkingDirectPlay => 'Otseesituse toe kontrollimine...';

  @override
  String get directPlayCapabilityLabel => 'Otseesituse tugi: ';

  @override
  String get forced => 'Sunnitud';

  @override
  String get transcodeContainerNotSupported =>
      'Mängija ei toeta konteinerivormingut.';

  @override
  String get transcodeVideoCodecNotSupported => 'Videokoodekit ei toetata.';

  @override
  String get transcodeAudioCodecNotSupported => 'Helikoodekit ei toetata.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'Subtiitrivormingut ei toetata (nõuab pildile põletamist).';

  @override
  String get transcodeAudioProfileNotSupported => 'Heliprofiili ei toetata.';

  @override
  String get transcodeVideoProfileNotSupported => 'Videoprofiili ei toetata.';

  @override
  String get transcodeVideoLevelNotSupported => 'Videotaset ei toetata.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'See seade ei toeta video eraldusvõimet.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'Video bitisügavust ei toetata.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'Video kaadrisagedust ei toetata.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'Faili bitikiirus ületab mängija voogedastuse piiri.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'Video bitikiirus ületab voogedastuse piiri.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'Heli bitikiirus ületab voogedastuse piiri.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'Helikanalite arvu ei toetata.';

  @override
  String transcodeAudioCodecWithCodec(String codec) {
    return 'Helikoodek ($codec) pole otse toetatud.';
  }

  @override
  String transcodeAudioCodecHintPassthrough(String codec) {
    return 'Nõuanne: kui sinu ressiiver või ribakõlar toetab koodekit $codec, lülita heliseadetes sisse heli otseedastus.';
  }

  @override
  String transcodeAudioChannelsExceeded(int channels) {
    return 'Helikanalite arv ($channels kan.) ületab mängija piirangu.';
  }

  @override
  String get transcodeAudioChannelsHint =>
      'Nõuanne: kohanda heliseadetes valikut „Maksimaalne helikanalite arv” või mitmekanalilise heli allamiksimist.';

  @override
  String get transcodeSubtitleBurnInAssDisabled =>
      'ASS/SSA-subtiitrid vajavad ümberkodeerimist, kuna otseesitus on välja lülitatud.';

  @override
  String get transcodeSubtitleBurnInAssHint =>
      'Nõuanne: lülita taasesituse seadetes sisse „ASS/SSA otseesitus”, et esitada otse ilma ümberkodeerimiseta.';

  @override
  String get transcodeSubtitleBurnInPgsDisabled =>
      'PGS-subtiitrid nõuavad ümberkodeerimist, kuna otseesitus on välja lülitatud.';

  @override
  String get transcodeSubtitleBurnInPgsHint =>
      'Nõuanne: lülita taasesituse seadetes sisse „PGS otseesitus”, et esitada otse ilma ümberkodeerimiseta.';

  @override
  String transcodeSubtitleNotSupportedWithCodec(String codec) {
    return 'Subtiitrite vormingut ($codec) ei toetata otse ja see tuleb videosse põletada.';
  }

  @override
  String transcodeBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'Faili bitikiirus ($fileBitrate) ületab seadistatud voogedastuspiirangu ($maxBitrate).';
  }

  @override
  String transcodeServerBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'Faili bitikiirus ($fileBitrate) ületab serveris määratud voogedastuspiirangu ($maxBitrate).';
  }

  @override
  String get transcodeBitrateHint =>
      'Nõuanne: otsevoogesituse lubamiseks suurenda taasesituse seadetes väärtust „Maksimaalne voogesituse bitikiirus”.';

  @override
  String get transcodeResolutionHint =>
      'Nõuanne: otsevoogesituse lubamiseks suurenda taasesituse seadetes väärtust „Maksimaalne eraldusvõime”.';

  @override
  String get transcodeVideoRangeNotSupported =>
      'See ekraan ei toeta video dünaamilist ulatust (nt Dolby Vision / HDR).';

  @override
  String get transcodeDolbyVisionProfile7ElDisabled =>
      'Dolby Vision Profile 7 täiustuskihi otseesitus on keelatud.';

  @override
  String get transcodeDolbyVisionProfile7ElHint =>
      'Nõuanne: kui sinu ekraan seda toetab, lülita taasesituse seadetes sisse „Dolby Vision Profile 7 otseesitus”.';

  @override
  String get transcodeDolbyVisionFallbackPreferenceTranscode =>
      'Kasutaja seadete kohaselt eelistatakse Dolby Visioni varurežiimina ümberkodeerimist.';

  @override
  String get transcodeDolbyVisionFallbackHint =>
      'Nõuanne: ümberkodeerimise vältimiseks määra taasesituse seadetes valiku „Dolby Visioni varurežiim” väärtuseks „Esita kui HDR10”.';

  @override
  String get transcodeDisplayReportsNoHdr =>
      'Ühendatud ekraan ei teata HDR-i ega Dolby Visioni toest.';

  @override
  String get transcodeDisplayLacksHdr10ForFallback =>
      'Ühendatud ekraanil puudub Dolby Visioni varurežiimi jaoks vajalik HDR10 tugi.';

  @override
  String get transcodeAudioSampleRateNotSupported =>
      'Heli diskreetimissagedus pole toetatud.';

  @override
  String get transcodeAudioBitDepthNotSupported =>
      'Heli bitisügavus pole toetatud.';

  @override
  String get transcodeRefFramesNotSupported =>
      'Video võrdluskaadrite arv ületab mängija piiranguid.';

  @override
  String get transcodeAnamorphicVideoNotSupported =>
      'Anamorfne video pole toetatud.';

  @override
  String get transcodeInterlacedVideoNotSupported =>
      'Ülerealaotusega videot ei toetata.';

  @override
  String get transcodeSecondaryAudioNotSupported =>
      'Teisene helivoog nõuab ümberkodeerimist.';

  @override
  String get transcodeDirectPlayError =>
      'Selle meediavormingu puhul otseesitust ei toetata.';

  @override
  String get sortServerOrder => 'Serveri järjekord';

  @override
  String get sortAlphabetical => 'Tähestikuline';

  @override
  String get sortReleaseAscending => 'Ilmumisjärjekord (kasvav)';

  @override
  String get sortReleaseDescending => 'Ilmumisjärjekord (kahanev)';

  @override
  String get sortCustomDragDrop => 'Kohandatud (lohistamisega)';

  @override
  String sortCurrent(String option) {
    return 'Sortimine: $option';
  }

  @override
  String get playlistSortOptions => 'Esitusloendi sortimisvalikud';

  @override
  String playlistSortPill(String sort) {
    return 'Sortimine: $sort';
  }

  @override
  String playlistFilterPill(String filter) {
    return 'Filter: $filter';
  }

  @override
  String get resetSort => 'Lähtesta sortimine';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'Vaata uuesti H$season:E$episode';
  }

  @override
  String get rewatchPlaylist => 'Vaata esitusloendit uuesti';

  @override
  String get noSubtitlesFound => 'Subtiitreid ei leitud.';

  @override
  String get adminControls => 'Administraatori juhtnupud';

  @override
  String get impellerRendering => 'Renderdusmootor (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller on Flutteri moodne GPU-renderdaja, mis annab sujuvamad animatsioonid ja vähem tõrkeid. Mõnes TV-boksis ja vanemas GPU-s võib see põhjustada häireid või musta pilti; sel juhul lülita see välja. Automaatne valib sinu seadme jaoks parima vaikeväärtuse. Muudatuse rakendamiseks käivita Moonfin uuesti.';

  @override
  String get impellerAuto => 'Automaatne';

  @override
  String get impellerOn => 'Sees';

  @override
  String get impellerOff => 'Väljas';

  @override
  String get impellerRestartTitle => 'Vajalik on taaskäivitus';

  @override
  String get impellerRestartMessage =>
      'Renderdusmootori muutmiseks tuleb Moonfin taaskäivitada. Sulge rakendus nüüd ja ava see uuesti, et muudatus rakenduks.';

  @override
  String get impellerCloseNow => 'Sulge rakendus nüüd';

  @override
  String get adminRefreshLibrary => 'Värskenda kogu';

  @override
  String get adminRefreshAllLibraries => 'Värskenda kõiki kogusid';

  @override
  String get adminRepoSortDateOldest => 'Lisamiskuupäev (vanimad enne)';

  @override
  String get adminRepoSortDateNewest => 'Lisamiskuupäev (uusimad enne)';

  @override
  String get adminRepoSortNameAsc => 'Tähestikuline (A–Ü)';

  @override
  String get adminRepoSortNameDesc => 'Tähestikuline (Ü–A)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'Serveri analüütika laadimine... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource =>
      'Sama mis lähtefailil';

  @override
  String get imdbTop250Movies => 'IMDb 250 parimat filmi';

  @override
  String get imdbTop250TvShows => 'IMDb 250 parimat sarja';

  @override
  String get imdbMostPopularMovies => 'IMDb populaarseimad filmid';

  @override
  String get imdbMostPopularTvShows => 'IMDb populaarseimad sarjad';

  @override
  String get imdbLowestRatedMovies => 'IMDb madalaima hinnanguga filmid';

  @override
  String get imdbTopEnglishMovies => 'IMDb parimad ingliskeelsed filmid';

  @override
  String get addToWatchlist => 'Lisa vaatamisnimekirja';

  @override
  String get removeFromWatchlist => 'Eemalda vaatamisnimekirjast';

  @override
  String get watchlistUpdateFailed =>
      'Vaatamisnimekirja ei õnnestunud uuendada';

  @override
  String get adminSearchParameters => 'Otsinguparameetrid';

  @override
  String get adminCurrentMetadata => 'Praegused metaandmed';

  @override
  String get adminLabelYear => 'Aasta';

  @override
  String get adminReplaceImages => 'Asenda olemasolevad pildid';

  @override
  String get adminBackToSearch => 'Tagasi otsingukriteeriumide juurde';

  @override
  String get grouping => 'Rühmitamine';

  @override
  String get groupByType => 'Rühmita tüübi järgi';

  @override
  String get playlistTypes => 'Esitusloendi tüübid';

  @override
  String get playlistTypeVideo => 'Video';

  @override
  String get playlistTypeMusicVideo => 'Muusikavideo';

  @override
  String get playlistTypeAudio => 'Heli (muusika)';

  @override
  String get playlistTypeAudiobook => 'Audioraamat';

  @override
  String get playlistTypeBook => 'Raamat';

  @override
  String get playlistTypePhoto => 'Foto';

  @override
  String get playlistTypeMixed => 'Segamini';

  @override
  String get videoPlaylistsSection => 'Videoesitusloendid';

  @override
  String get musicVideoPlaylistsSection => 'Muusikavideote esitusloendid';

  @override
  String get audioPlaylistsSection => 'Heliesitusloendid';

  @override
  String get audiobookPlaylistsSection => 'Audioraamatute esitusloendid';

  @override
  String get bookPlaylistsSection => 'Raamatute esitusloendid';

  @override
  String get photoPlaylistsSection => 'Fotoesitusloendid';

  @override
  String get mixedPlaylistsSection => 'Segaesitusloendid';

  @override
  String get currentTime => 'Praegune kellaaeg';

  @override
  String get playbackTimeDisplay => 'Edenemisriba aeg';

  @override
  String get settingsPlaybackTimeDisplayDescription =>
      'Vali, millised ajamärgised taasesituse edenemisriba ümber kuvatakse.';

  @override
  String get playbackTimeTotal => 'Kogukestus';

  @override
  String get playbackTimeRemaining => 'Järelejäänud aeg';

  @override
  String get playbackTimeEndsAt => 'Lõpeb kell';

  @override
  String get playbackTimeElapsed => 'Kulunud aeg';

  @override
  String get playbackTimeVideoSection => 'Videopleier';

  @override
  String get playbackTimeMusicSection => 'Muusikamängija';

  @override
  String get playbackTimeSlotDescription =>
      'Vali, mida siin kuvatakse, või peida see.';

  @override
  String get playbackTimeAboveBarLeft => 'Riba kohal, vasakul';

  @override
  String get playbackTimeAboveBarCenter => 'Riba kohal, keskel';

  @override
  String get playbackTimeAboveBarRight => 'Riba kohal, paremal';

  @override
  String get playbackTimeBelowBarLeft => 'Riba all, vasakul';

  @override
  String get playbackTimeBelowBarCenter => 'Riba all, keskel';

  @override
  String get playbackTimeBelowBarRight => 'Riba all, paremal';

  @override
  String get settingsMusicPlaybackTimeDescription =>
      'Vali, mida kuvatakse muusika edenemisriba paremal poolel.';

  @override
  String get groupByTitle => 'Rühmitamine';

  @override
  String get groupByDecade => 'Kümnend (aasta)';

  @override
  String get groupByParentalRating => 'Vanusepiirang';

  @override
  String get groupByStudio => 'Stuudio';

  @override
  String get showAlphabeticalFilters => 'Kuva tähestik';

  @override
  String get libraryFolderView => 'Kaustavaade';

  @override
  String get personalRatingStyle => 'Isikliku hinnangu stiil';

  @override
  String get personalRatingThumbs => 'Meeldib / ei meeldi';

  @override
  String get personalRatingStars => '5 tärni';

  @override
  String get personalRatingNumeric => 'Numbriline hinnang 10-st';

  @override
  String get personalRatingIntervals => 'Hinnangusamm';

  @override
  String get personalRatingIntervalWhole => 'Täisarv (1)';

  @override
  String get personalRatingIntervalHalf => 'Pool (0,5)';

  @override
  String get personalRatingIntervalQuarter => 'Veerand (0,25)';

  @override
  String get rate => 'Hinda';

  @override
  String get like => 'Meeldib';

  @override
  String get dislike => 'Ei meeldi';

  @override
  String get personalRatingClear => 'Eemalda hinnang';

  @override
  String get personalRatingRated => 'Hinnatud';

  @override
  String get personalRatingMine => 'Minu hinnang';

  @override
  String get personalRatingSaveFailed => 'Hinnangut ei õnnestunud salvestada';

  @override
  String get increase => 'Suurenda';

  @override
  String get decrease => 'Vähenda';

  @override
  String personalRatingOutOfTen(String rating) {
    return '$rating / 10';
  }

  @override
  String personalRatingOutOfFive(String rating) {
    return '$rating / 5';
  }

  @override
  String get filterInProgress => 'Pooleli';

  @override
  String get filterUnreleased => 'Ilmumata';

  @override
  String get filterTrailers => 'Treilerid';

  @override
  String get filterExtras => 'Lisamaterjalid';

  @override
  String get filterThemeSongs => 'Tunnusmuusika';

  @override
  String get filterThemeVideos => 'Tunnusvideod';

  @override
  String get source => 'Allikas';

  @override
  String get years => 'Aastad';

  @override
  String get audioLanguage => 'Heli keel';

  @override
  String get subtitleLanguage => 'Subtiitrite keel';

  @override
  String get clearFilters => 'Tühjenda filtrid';

  @override
  String get seerrShortcutsRow => 'Seerr: sirvimine';

  @override
  String get seerrReleased => 'Ilmunud';

  @override
  String get seerrMinRating => 'Minimaalne hinnang';

  @override
  String get seerrMinVotes => 'Minimaalne häälte arv';

  @override
  String get seerrOriginalLanguage => 'Algkeel';

  @override
  String get seerrRuntime => 'Kestus';

  @override
  String get seerrStatusReturning => 'Naasev';

  @override
  String get seerrStatusPlanned => 'Plaanitud';

  @override
  String get seerrStatusInProduction => 'Tootmises';

  @override
  String get seerrStatusCanceled => 'Tühistatud';

  @override
  String get seerrStatusPilot => 'Pilootepisood';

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
  String get subtitleHdrSeparate => 'Eraldi HDR-stiil';

  @override
  String get subtitleHdrSeparateSubtitle =>
      'Valge on HDR-is palju eredam kui SDR-is, seega väldib tuhmim stiil siin pimestamist';

  @override
  String get subtitleBold => 'Paks kiri';

  @override
  String get subtitleStrokeWidth => 'Teksti äärejoone laius';

  @override
  String get subtitleFont => 'Font';

  @override
  String get subtitleFontDescription =>
      'Fondid laaditakse esimesel valimisel alla teenusest Google Fonts';

  @override
  String subtitleFontDownloadFailed(String font) {
    return 'Fonti $font ei õnnestunud alla laadida';
  }

  @override
  String get subtitleShadow => 'Teksti vari';

  @override
  String get subtitleShadowIntensity => 'Varju tugevus';

  @override
  String get subtitleShadowOffset => 'Varju nihe';

  @override
  String get subtitleShadowBlur => 'Varju hägustus';

  @override
  String get scrollSensitivity => 'Kerimistundlikkus';

  @override
  String get scrollSensitivitySubtitle =>
      'Kui kaugele kerib üks hiireratta samm';

  @override
  String get mediaDetailsAndSpoilers => 'Meedia üksikasjad ja spoilerid';

  @override
  String get openTrailersExternally => 'Ava treilerid välises rakenduses';

  @override
  String get openTrailersExternallySubtitle =>
      'Treilerid avatakse sisseehitatud mängija asemel YouTube’i rakenduses või brauseris';

  @override
  String get hideDetailsMediaDescription => 'Peida meedia kirjeldus';

  @override
  String get hideDetailsMediaDescriptionSubtitle =>
      'Peida filmi või episoodi kirjeldus.';

  @override
  String get toggleMediaDescriptionVisibility =>
      'Muuda meediakirjelduste nähtavust';

  @override
  String get toggleMediaDescriptionVisibilityDescription =>
      'Peida meediakirjeldused erinevatel üksikasjade lehtedel.';

  @override
  String get mediaDescriptionVisibilityTitle => 'Meediakirjelduste nähtavus';

  @override
  String get hideMediaDescriptionMovie => 'Filmide lehed';

  @override
  String get hideMediaDescriptionMovieSubtitle =>
      'Peida kirjeldused filmide üksikasjade lehtedel';

  @override
  String get hideMediaDescriptionShow => 'Sarjade lehed';

  @override
  String get hideMediaDescriptionShowSubtitle =>
      'Peida kirjeldused sarjade üksikasjade lehtedel';

  @override
  String get hideMediaDescriptionSeason => 'Hooaegade lehed';

  @override
  String get hideMediaDescriptionSeasonSubtitle =>
      'Peida kirjeldused hooaegade üksikasjade lehtedel';

  @override
  String get hideMediaDescriptionEpisode => 'Episoodide lehed';

  @override
  String get hideMediaDescriptionEpisodeSubtitle =>
      'Peida kirjeldused episoodide üksikasjade lehtedel, hooaja episoodiloendites ja mängija paneelil';

  @override
  String get hideMediaDescriptionBoxSet => 'Kogude lehed';

  @override
  String get hideMediaDescriptionBoxSetSubtitle =>
      'Peida kirjeldused kogude ja komplektide lehtedel';

  @override
  String get detailUseSeriesThumbnails => 'Kasuta sarja pisipilte';

  @override
  String get detailUseSeriesThumbnailsSubtitle =>
      'Asenda kõik pisipildid klassikalisel üksikasjade lehel sarja pisipildiga';

  @override
  String get minimalistEpisodeDetails =>
      'Minimalistliku vaate episoodi üksikasjad';

  @override
  String get minimalistEpisodeDetailsSubtitle =>
      'Kuva minimalistliku stiili episoodikaartidel iga episoodi kirjeldus, kestus ja edenemine.';

  @override
  String get hideHomeMediaDescription => 'Peida meedia kirjeldus';

  @override
  String get hideHomeMediaDescriptionSubtitle =>
      'Peida filmi või episoodi kirjeldus.';

  @override
  String get hideHomeWatchProgress => 'Peida vaatamise edenemine';

  @override
  String get hideHomeWatchProgressSubtitle =>
      'Peida edenemisriba plakatitelt, mille vaatamist oled alustanud.';

  @override
  String get hideHomeUnwatchedCount => 'Peida vaatamata episoodide arv';

  @override
  String get hideHomeUnwatchedCountSubtitle =>
      'Peida märk, mis näitab, mitu episoodi on veel vaadata.';

  @override
  String get continueWatchingAndNextUpHeader => 'Jätka vaatamist ja Järgmisena';

  @override
  String get setupSkip => 'Jäta seadistamine vahele';

  @override
  String get setupNavbarQuestion => 'Kuhu paigutada navigeerimisriba?';

  @override
  String get setupMediaBarQuestion =>
      'Kuidas peaks avalehe ülaosa välja nägema?';

  @override
  String get setupHomeRowsQuestion => 'Kuidas peaksid read välja nägema?';

  @override
  String get setupDetailQuestion =>
      'Kuidas peaks film või sari avamisel välja nägema?';

  @override
  String get setupTourQuestion =>
      'Kõik on valmis. Vaata, mida siit veel leiab.';

  @override
  String get setupPlaybackLanguages => 'Taasesituse keeled';

  @override
  String get setupOptional => 'Valikuline';

  @override
  String get setupStyleClassic => 'Klassikaline';

  @override
  String get setupStyleModern => 'Moodne';

  @override
  String get setupRowsClassicHint => 'Kompaktne. Korraga rohkem ridu ekraanil.';

  @override
  String get setupRowsModernHint =>
      'Suuremad kaardid allolevate pealkirjadega.';

  @override
  String get setupRowsCarouselHint =>
      'Plakatid, mille all on suur üksikasjade paneel.';

  @override
  String get setupDetailClassicHint => 'Kõik on joondatud keskele ühte veergu.';

  @override
  String get setupDetailModernHint =>
      'Kinolik, osatäitjate ja lisamaterjalide vahekaartidega.';

  @override
  String get setupStyleSpotlight => 'Fookus';

  @override
  String get setupDetailSpotlightHint =>
      'Suur avapilt esiplaanil ning hüpikkaardid osatäitjate ja lisade jaoks.';

  @override
  String get setupStyleNouveau => 'Nouveau';

  @override
  String get setupDetailNouveauHint =>
      'Täisekraanil, jaotised vahekaartide asemel üksteise all.';

  @override
  String get setupStyleMinimalist => 'Minimalistlik';

  @override
  String get setupDetailMinimalistHint =>
      'Kujundus, üks esitusnupp ja episoodid.';

  @override
  String get setupStyleStage => 'Lava';

  @override
  String get setupDetailStageHint =>
      'Plakat on esiplaanil, esitusnupp selle all ja üksikasjad kõrval.';

  @override
  String get setupStylePremiere => 'Esietendus';

  @override
  String get setupDetailPremiereHint =>
      'Pealkiri on täisekraani taustapildi keskel ja kõik muu asub lehel allpool.';

  @override
  String get setupStyleQuickLook => 'Kiirvaade';

  @override
  String get setupDetailQuickLookHint =>
      'Paneel senise ekraani kohal esitamisnupu ja põhifunktsioonidega – täisleht on ühe vajutuse kaugusel.';

  @override
  String get setupStyleFrost => 'Härmatis';

  @override
  String get setupDetailFrostHint =>
      'Pealkiri on hägustatud pildil asuvas klaasaknas, vahekaardid on nuppude all.';

  @override
  String get setupStyleMarquee => 'Marquee';

  @override
  String get setupDetailMarqueeHint =>
      'Valgustatud vahekaardid pealkirja kohal, piletikujuline esitusnupp ning lehe iga osa eraldi vahekaardil.';

  @override
  String get marqueeNowShowing => 'Praegu ekraanil';

  @override
  String get marqueeDirectorsWriters => 'Režissöörid ja stsenaristid';

  @override
  String get marqueePartOf => 'Kuulub kogudesse';

  @override
  String marqueeEpisodeNumber(int episode) {
    return 'E$episode';
  }

  @override
  String marqueeEpisodeRange(int first, int last) {
    return 'E$first-$last';
  }

  @override
  String get marqueeDirectPlayYes => 'Otseesitus selles seadmes';

  @override
  String get marqueeEpisodeDetails => 'Episoodi üksikasjad';

  @override
  String get marqueeOpenSeason => 'Ava hooaeg';

  @override
  String get marqueeNowReading => 'Praegu lugemisel';

  @override
  String marqueeSeriesBook(String series, int number) {
    return '$series, $number. raamat';
  }

  @override
  String marqueeChapterOf(int number, int count) {
    return 'Peatükk $number/$count';
  }

  @override
  String get marqueePerson => 'Isik';

  @override
  String marqueeInTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count teoses',
      one: '1 teoses',
    );
    return '$_temp0';
  }

  @override
  String get marqueeComingSoon => 'Peagi tulekul';

  @override
  String get marqueeNotInLibrary => 'Pole sinu teegis';

  @override
  String marqueeRequestedOn(String date) {
    return 'Taotletud: $date';
  }

  @override
  String get marqueeArtist => 'Esitaja';

  @override
  String marqueeItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count üksust',
      one: '1 üksus',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filmi',
      one: '1 film',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmOf(int position, int count) {
    return '$position / $count';
  }

  @override
  String marqueeInLibrary(int count) {
    return '$count sinu teegis';
  }

  @override
  String get marqueeDirectPlayNo => 'Ümberkodeerimine selles seadmes';

  @override
  String get setupNavbarStyleQuestion => 'Milline peaks alumine riba olema?';

  @override
  String get setupTopNavbarStyleQuestion =>
      'Kuidas peaks ülariba välja nägema?';

  @override
  String get setupSidebarStyleQuestion => 'Kuidas peaks külgriba välja nägema?';

  @override
  String get setupNavbarStyleDockHint =>
      'Hõljuv kapsel, millel on iga vahekaardi all silt.';

  @override
  String get setupNavbarStyleSplitHint =>
      'Otsingul on oma nupp ning riba tõmbub kerimisel kokku.';

  @override
  String get setupNavbarStyleStripHint =>
      'Täislaiuses riba ekraani alumises servas.';

  @override
  String get setupPickALook => 'Vali välimus';

  @override
  String get setupTourMoreHeader => 'Seadetes ootab veelgi rohkem';

  @override
  String get setupTourBulletRequests => 'Taotlused teenuses Seerr';

  @override
  String get setupTourBulletThemes => 'Kohandatud teemad';

  @override
  String get setupTourBulletDownloads => 'Võrguühenduseta allalaadimised';

  @override
  String get setupTourBulletMore => 'Ja palju muud';

  @override
  String setupStepOf(int current, int total) {
    return 'Samm $current/$total';
  }

  @override
  String get setupCurrent => 'Praegune';

  @override
  String get setupMoonbaseTitle => 'Lisa Moonbase oma serverisse';

  @override
  String get setupMoonbaseHint =>
      'Tasuta serveri pistikprogramm, mis avab rohkem Moonfini võimalusi';

  @override
  String get setupMoonbaseIntro =>
      'Moonbase on tasuta ja töötab sinu serveris. Sellega saab Moonfin:';

  @override
  String get setupMoonbaseAskAdmin =>
      'Seda saab installida ainult serveri administraator. Saada talle see link.';

  @override
  String get setupMoonbaseManualSteps =>
      'Selle installimiseks serverisse tuleb teha paar sammu. Kõik juhised leiad sellelt lingilt.';

  @override
  String get setupMoonbaseInstalling => 'Moonbase\'i installimine...';

  @override
  String get setupMoonbaseInstalled =>
      'Moonbase on installitud. See aktiveerub serveri taaskäivitamisel, mis peatab kogu praeguse taasesituse.';

  @override
  String get setupMoonbaseRestarting =>
      'Server taaskäivitub. Moonbase lülitub sisse, kui server on tagasi.';

  @override
  String get moonbaseFeatureSync => 'Seaded sünkroonitud kõigis sinu seadmetes';

  @override
  String get moonbaseFeatureRatings => 'Lisahinnangud ja TMDB arvustused';

  @override
  String get moonbaseFeatureRows => 'Kohandatud read sinu lemmikloenditest';

  @override
  String get moonbaseFeatureGames => 'Retromängud sünkroonitud salvestustega';

  @override
  String get moonbaseFeatureCalendar => 'Peagi saabuva sisu kalender';

  @override
  String get moonbaseFeatureCollections => 'Iga kogu oma järjestus';

  @override
  String get moonbaseFeatureMessages =>
      'Sõnumid sinu serveri administraatorilt';

  @override
  String setupMoonbaseInstallFailed(String error) {
    return 'Moonbase\'i ei õnnestunud installida. $error';
  }

  @override
  String get setupTvHint =>
      'Üles ja alla eelvaateks · OK valimiseks · Kaks korda Tagasi vahelejätmiseks';

  @override
  String get setupNavbarTopHint => 'Vahekaardid ekraani ülaosas.';

  @override
  String get setupNavbarLeftHint => 'Kitsas ikooniriba vasakus servas.';

  @override
  String get setupNavbarBottomHint =>
      'Vahekaardid alumises servas, mugavalt pöidla ulatuses.';

  @override
  String get setupMediaBarMoonfinHint =>
      'Suur taustapilt, mille peal on pealkiri, üksikasjad ja lühikirjeldus.';

  @override
  String get setupMediaBarMakdHint =>
      'Suur taustapilt esiletõstetud pealkirjalogoga.';

  @override
  String get setupMediaBarBookshelfHint =>
      'Teosed on riiulil raamatuselgadena, esiletõstetud teos on esikaanega väljapoole.';

  @override
  String get setupMediaBarGalleryHint =>
      'Esiletõstetud teos on avatud vaates, järgmised on selle kõrvale reastatud.';

  @override
  String get setupMediaBarBannerHint =>
      'Madalam bänner ridade kohal, et ekraanile mahuks neid rohkem.';

  @override
  String get setupMediaBarAyaHint =>
      'Kujundus esiplaanil raamitud paneelil, sinu read kohe selle all.';

  @override
  String get setupMediaBarOffHint =>
      'Esiletõstetud ala puudub. Avaleht näitab kohe sinu ridu.';

  @override
  String get runSetupAgain => 'Käivita seadistus uuesti';

  @override
  String get serverMessages => 'Sõnumid';

  @override
  String get serverMessagesEmpty => 'Sinu serverilt pole veel sõnumeid';

  @override
  String get serverMessagesMarkAllRead => 'Märgi kõik loetuks';

  @override
  String get serverMessagesShowButton => 'Näita sõnumite nuppu';

  @override
  String get serverMessagesShowButtonSubtitle =>
      'Lisab menüüsse nupu serveri administraatori saadetud sõnumitele';

  @override
  String get showBookDiscoverTab => 'Kuva raamatuteegi vahekaart „Avasta”';

  @override
  String get showBookDiscoverTabDescription =>
      'Sirvi Open Library ja LibriVoxi teoseid oma raamatu- ja audioraamatuteekides';

  @override
  String get bookFoldersAsSeries => 'Käsitle raamatukaustu sarjadena';

  @override
  String get bookFoldersAsSeriesDescription =>
      'Käsitle raamatuid sisaldavaid kaustu sarjadena, selle asemel et tugineda üksikute raamatute metaandmetele';

  @override
  String get autoDownloadNewEpisodes =>
      'Laadi uued episoodid automaatselt alla';

  @override
  String get autoDownloadStop => 'Peata automaatne allalaadimine';

  @override
  String autoDownloadKeepUnwatchedSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Laadib alla uued episoodid, korraga kuni $count vaatamata episoodi',
      one: 'Laadib alla uued episoodid, korraga kuni 1 vaatamata episoodi',
      zero: 'Laadib alla iga uue episoodi',
    );
    return '$_temp0';
  }

  @override
  String autoDownloadStopSubtitle(String quality) {
    return 'Sees • $quality';
  }

  @override
  String get autoDownloadTranscodedForegroundNote =>
      'Ümberkodeeritud kvaliteedivalikud laaditakse alla ainult siis, kui Moonfin on avatud. Algkvaliteet laaditakse alla ka taustal.';

  @override
  String get autoDownloadTranscodedRunningNote =>
      'Ümberkodeeritud allalaadimisi ei saa katkestuse järel jätkata ja need algavad otsast peale. Algkvaliteediga allalaadimisi saab jätkata.';

  @override
  String get autoDownloadForegroundOnly =>
      'Laadib alla ainult siis, kui Moonfin on avatud';

  @override
  String get autoDownloadQualityTitle => 'Automaatse allalaadimise kvaliteet';

  @override
  String autoDownloadEnabledFor(String title) {
    return 'Automaatne allalaadimine on sisse lülitatud: $title';
  }

  @override
  String autoDownloadStoppedFor(String title) {
    return 'Automaatne allalaadimine on peatatud: $title';
  }

  @override
  String get smartDownloadsSection => 'Nutikad allalaadimised';

  @override
  String get smartDownloadsEnable => 'Laadi järgmised episoodid alla';

  @override
  String get smartDownloadsEnableDescription =>
      'Kui vaatad mõnes seadmes episoodi lõpuni, laadib Moonfin alla järgmised. Moonfini allalaaditud episoodid kustutatakse pärast vaatamist.';

  @override
  String get smartDownloadsKeepReady => 'Allalaadituna hoitavad episoodid';

  @override
  String smartDownloadsKeepReadySubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hoiab järgmised $count episoodi allalaadituna',
      one: 'Hoiab järgmise episoodi allalaadituna',
    );
    return '$_temp0';
  }

  @override
  String get smartDownloadsKeepReadyLowered =>
      'Juba allalaaditud episoodid jäävad sinu seadmesse. Uus arv kehtib tulevastele allalaadimistele.';

  @override
  String get autoDownloadSection => 'Automaatsed allalaadimised';

  @override
  String get autoDownloadEnable => 'Lülita automaatsed allalaadimised sisse';

  @override
  String get autoDownloadEnableSubtitle =>
      'Laadib alla jälgitavate sarjade uued episoodid. Olemasolevaid episoode saab endiselt käsitsi alla laadida.';

  @override
  String get autoDownloadKeepUnwatched => 'Säilitatavad vaatamata episoodid';

  @override
  String get autoDownloadKeepAll => 'Kõik';

  @override
  String get autoDownloadDelete => 'Kustuta allalaaditud episoodid';

  @override
  String get autoDownloadDeleteFollowedSubtitle =>
      'Millal eemaldada jälgitavate sarjade jaoks allalaaditud episoodid pärast vaatamist';

  @override
  String get removeWatchedDownloads => 'Eemalda vaadatud allalaadimised';

  @override
  String get removeWatchedDownloadsSubtitle =>
      'Millal eemaldada enda allalaaditud episoodid ja filmid. Eemaldatakse ainult need, mida vaatad pärast selle sisselülitamist';

  @override
  String get removeWatchedAsk => 'Küsi minult';

  @override
  String get deleteFinishedDownloadTitle => 'Kas kustutada see allalaadimine?';

  @override
  String deleteFinishedDownloadMessage(String title) {
    return '„$title” on lõpuni vaadatud. Kustuta allalaadimine ruumi vabastamiseks või jäta see alles ja ära enam küsi.';
  }

  @override
  String get notNow => 'Mitte praegu';

  @override
  String get keepDownloaded => 'Hoia allalaadituna';

  @override
  String get keepDownloadedSubtitle =>
      'Ära eemalda seda pärast vaatamist automaatselt';

  @override
  String get autoDownloadDeleteNever => 'Mitte kunagi';

  @override
  String get autoDownloadDeleteImmediately => 'Kohe pärast vaatamist';

  @override
  String get autoDownloadDeleteAfterDay => '1 päev pärast vaatamist';

  @override
  String get autoDownloadDeleteAfterWeek => '1 nädal pärast vaatamist';

  @override
  String get autoDownloadBackgroundRefresh => 'Kontrolli taustal';

  @override
  String get autoDownloadBackgroundRefreshSubtitle =>
      'Luba süsteemil uusi episoode perioodiliselt kontrollida, kui Moonfin on suletud';

  @override
  String get autoDownloadBackgroundRefreshDenied =>
      'Rakenduste taustal värskendamine on Moonfini jaoks keelatud. Luba see iOS-i seadetes.';

  @override
  String get autoDownloadBackgroundRestrictedAndroid =>
      'Taustakasutus on Moonfini jaoks Androidi seadetes piiratud.';

  @override
  String get autoDownloadCheckNow => 'Kontrolli kohe';

  @override
  String get autoDownloadChecking => 'Kontrollimine...';

  @override
  String get autoDownloadNeverChecked => 'Pole veel kontrollitud';

  @override
  String autoDownloadLastCheck(String when, int queued) {
    String _temp0 = intl.Intl.pluralLogic(
      queued,
      locale: localeName,
      other: '$queued episoodi järjekorras',
      one: '1 episood järjekorras',
      zero: 'midagi uut pole',
    );
    return 'Viimane kontroll $when: $_temp0';
  }

  @override
  String autoDownloadLastCheckFailed(String when, String error) {
    return 'Viimane kontroll ($when) ebaõnnestus: $error';
  }

  @override
  String get autoDownloadFollowedSeries => 'Jälgitavad sarjad';

  @override
  String get autoDownloadNoSubscriptions =>
      'Ava sari ja vali selle allalaadimismenüüst „Laadi uued episoodid automaatselt alla”';

  @override
  String get autoDownloadRemove => 'Lõpeta jälgimine';

  @override
  String get autoDownloadStorageFull => 'Pole piisavalt salvestusruumi';

  @override
  String get autoDownloadWaitingForWifi => 'Ootab Wi-Fi-ühendust';

  @override
  String get downloadNotificationRunning => 'Allalaadimine';

  @override
  String downloadNotificationRunningBatch(int done, int total) {
    return 'Allalaadimine ($done/$total)';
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
      other: 'Allalaadimised lõpetatud',
      one: 'Allalaadimine lõpetatud',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSaved(String name) {
    return '$name on võrguühenduseta vaatamiseks salvestatud';
  }

  @override
  String downloadNotificationSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count üksust salvestatud võrguühenduseta kasutamiseks',
      one: '1 üksus salvestatud võrguühenduseta kasutamiseks',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSeriesEpisodes(String series, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count episoodi',
      one: '1 episood',
    );
    return '$series: $_temp0';
  }

  @override
  String get downloadNotificationFailedTitle => 'Allalaadimine nurjus';

  @override
  String downloadNotificationFailedBody(String name, String error) {
    return '$name: $error';
  }

  @override
  String get serverMessagesNotificationTitle => 'Kaugsõnum';

  @override
  String get serverMessagesNotificationReceived => 'Sõnum vastu võetud';

  @override
  String get downloadStorageLimitReached =>
      'Salvestusruumi limiit on täis. Vabasta ruumi või suurenda limiiti.';

  @override
  String downloadNotEnoughStorage(String needed, String free) {
    return 'Pole piisavalt salvestusruumi: vaja on $needed, vaba on $free';
  }

  @override
  String get autoDownloadStorageFullTitle =>
      'Uute episoodide jaoks pole piisavalt salvestusruumi';

  @override
  String autoDownloadStorageFullBody(int count, String name, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count episoodi ootab ruumi.',
      one: '$name vajab $size ruumi.',
    );
    return '$_temp0 Vabasta ruumi või tõsta allalaadimislimiiti.';
  }

  @override
  String get pageTransitions => 'Leheüleminekud';

  @override
  String get pageTransitionsSubtitle =>
      'Reguleerib hajumise kestust lehtede vahel liikumisel';

  @override
  String get navigationSpeed => 'Navigeerimiskiirus';

  @override
  String get navigationSpeedSubtitle =>
      'Reguleerib, kui kiiresti fookusnäidik üksuste ja ridade vahel liigub';

  @override
  String get modernCardsTransitionSpeed => 'Moodsate kaartide üleminekukiirus';

  @override
  String get modernCardsTransitionSpeedSubtitle =>
      'Reguleerib animatsiooni kiirust fookuses olevate moodsate kaartide laiendamisel';

  @override
  String get animationSpeedExtraSlow => 'Eriti aeglane';

  @override
  String get animationSpeedSlow => 'Aeglane';

  @override
  String get animationSpeedMedium => 'Keskmine';

  @override
  String get animationSpeedFast => 'Kiire';

  @override
  String get animationSpeedOff => 'Väljas';

  @override
  String get pageTransitionFadeNone => 'Hajumiseta';

  @override
  String get pageTransitionFadeShort => 'Lühike hajumine';

  @override
  String get pageTransitionFadeMedium => 'Keskmine hajumine';

  @override
  String get pageTransitionFadeLong => 'Pikk hajumine';

  @override
  String get siriRemoteSwipeSensitivity => 'Puuteplaadi libistamise tundlikkus';

  @override
  String get siriRemoteSwipeSensitivityDescription =>
      'Kui kaugele fookus iga Siri Remote\'i puuteplaadi libistamisega liigub';

  @override
  String get appleTvHomeScreen => 'Apple TV avakuva';

  @override
  String get topShelf => 'Top Shelf';

  @override
  String get topShelfDescription =>
      'Mida Apple TV avakuva näitab Moonfini ikooni kohal, kui see on valitud. See valik jääb sellesse seadmesse.';

  @override
  String get topShelfLatestMedia => 'Uusim meedia';

  @override
  String get topShelfAppBanner => 'Moonfini bänner';

  @override
  String get keepVideoClearOfDynamicIsland =>
      'Hoia video Dynamic Islandist eemal';

  @override
  String get keepVideoClearOfDynamicIslandDescription =>
      'Rõhtpaigutuses katab kaameraava ekraani ühe serva. See hoiab pildi sellest eemal ja mõjutab ainult videoid, mis on piisavalt laiad, et sinnani ulatuda.';

  @override
  String get bottomNavbarStyle => 'Alumise riba stiil';

  @override
  String get bottomNavbarStyleDock => 'Dokk';

  @override
  String get bottomNavbarStyleSplit => 'Jagatud';

  @override
  String get bottomNavbarStyleStrip => 'Riba';

  @override
  String get bottomNavbarTabs => 'Alumise riba vahekaardid';

  @override
  String get bottomNavbarTabsDescription =>
      'Kinnita avalehe ja vahekaardi Sina vahele kuni 3 vahekaarti. Kõik ülejäänu asub alumise navigeerimisriba menüüs.';

  @override
  String get bottomNavbarTabsAutomatic => 'Automaatne';

  @override
  String get bottomNavbarTabsPinned => 'Kinnitatud';

  @override
  String get bottomNavbarTabsAvailable => 'Saadaval';

  @override
  String get bottomNavbarTabsReset => 'Lähtesta automaatseks';

  @override
  String get bottomNavbarTabsLimit =>
      'Kinnitada saab kuni 3 vahekaarti. Teise kinnitamiseks eemalda üks.';

  @override
  String get bottomNavbarTabTurnedOff => 'Jaotises Nupud välja lülitatud';

  @override
  String get bottomNavbarSplitSearchNote =>
      'Stiilis Jagatud on otsingul alati oma nupp.';

  @override
  String get bottomNavbarButtonsNote =>
      'Need määravad, mida kuvatakse alumise navigeerimisriba menüüs ja milliseid vahekaarte saad alumisele ribale kinnitada. Juba ribal olevaid vahekaarte siin ei kuvata.';

  @override
  String get navYou => 'Sina';

  @override
  String get cinemaSkipPrerolls => 'Kinorežiimi vahelejätmise nupp';

  @override
  String get cinemaSkipPrerollsDescription =>
      'Kuva kinorežiimi treilerite, reklaamide ja muude eelklippide ajal nupp „Jäta vahele”.';

  @override
  String get detailsPage => 'Üksikasjade leht';

  @override
  String get storageAndDownloads => 'Salvestusruum ja allalaadimised';

  @override
  String get integrations => 'Integratsioonid';

  @override
  String get settingsSync => 'Seadete sünkroonimine';

  @override
  String get settingsSyncSubtitle =>
      'Moonbase\'i pistikprogrammi sünkroonimine ja kohandamisprofiilid';

  @override
  String get navigationBar => 'Navigeerimisriba';

  @override
  String get homeRows => 'Read';

  @override
  String get arrangeRows => 'Korralda ridu';

  @override
  String get arrangeRowsSubtitle =>
      'Lülita ridu sisse ja välja ning liiguta neid vasaku ja parema noolenupuga';

  @override
  String get homeRowsSubtitle =>
      'Lülita ridu sisse või välja ja muuda nende järjekorda';

  @override
  String get rowOptions => 'Ridade valikud';

  @override
  String get rowOptionsSubtitle => 'Iga rea sortimine ja sisu';

  @override
  String get imageTypePerRow => 'Pilditüüp rea kohta';

  @override
  String get externalSources => 'Välised allikad';

  @override
  String get qualityAndDecoding => 'Kvaliteet ja dekodeerimine';

  @override
  String get qualityAndDecodingSubtitle =>
      'Bitikiirus, eraldusvõime, dekodeerimine, HDR ja Dolby Vision';

  @override
  String get skippingAndAutoplay => 'Vahelejätmine ja automaatesitus';

  @override
  String get advancedPlayback => 'Täpsem taasesitus';

  @override
  String get advancedPlaybackSubtitle =>
      'Mängija suunamine, välised mängijad ja mpv';

  @override
  String get advancedPlaybackOpenInExternalPlayer => 'Ava välises mängijas';

  @override
  String get advancedPlaybackTranscodeHigh =>
      'Ümberkodeeritud voog: kõrge kvaliteet (1080p)';

  @override
  String get advancedPlaybackTranscodeMedium =>
      'Ümberkodeeritud voog: keskmine kvaliteet (720p)';

  @override
  String get advancedPlaybackTranscodeLow =>
      'Ümberkodeeritud voog: madal kvaliteet (480p)';

  @override
  String get settingsAccountSubtitle =>
      'Sisselogimine, PIN-kood, lasterežiim, vanemlik järelevalve ja seadete sünkroonimine';

  @override
  String get settingsGeneralSubtitle => 'Keel, kell, sisend ja jõudlus';

  @override
  String get settingsAppearanceSubtitle =>
      'Navigeerimine, avaleht, teegid, üksikasjade leht ja teemad';

  @override
  String get settingsHomeScreenSubtitle =>
      'Read, meediariba, välimus ja välised allikad';

  @override
  String get settingsLibrariesEntrySubtitle =>
      'Teekide nähtavus, järjekord ja teegilehed';

  @override
  String get settingsDetailsPageSubtitle =>
      'Paigutus, nupud, jaotised, hinnangud ja tunnusmuusika';

  @override
  String get settingsPlaybackSubtitle =>
      'Mängija, kvaliteet, heli, subtiitrid, vahelejätmine ja ühisvaatamine';

  @override
  String get settingsStorageSubtitle =>
      'Allalaadimised, salvestuskoht ja piltide vahemälu';

  @override
  String get settingsServicesSubtitle => 'Seerr ja saavutusmärgid';

  @override
  String get settingsSignInSection => 'Sisselogimine';

  @override
  String get settingsFamilySection => 'Pere';

  @override
  String get settingsServersSection => 'Serverid';

  @override
  String get settingsLanguageSection => 'Keel';

  @override
  String get settingsInputSection => 'Sisend';

  @override
  String get settingsMotionSection => 'Liikumine';

  @override
  String get settingsContentsSection => 'Sisu';

  @override
  String get settingsLooksSection => 'Välimus';

  @override
  String get settingsAudioAndSubtitlesSection => 'Heli ja subtiitrid';

  @override
  String get settingsSkippingAndQueueSection => 'Vahelejätmine ja järjekord';

  @override
  String get settingsWatchTogetherSection => 'SyncPlay lubatud';

  @override
  String get settingsAdvancedSection => 'Täiustatud';

  @override
  String get settingsDecodingAndRenderingSection =>
      'Dekodeerimine ja renderdamine';

  @override
  String get settingsAudioStreamSection => 'Helivoog';

  @override
  String get settingsAudioOutputSection => 'Heliväljund';

  @override
  String get settingsPassthroughSettingsSection => 'Otseedastuse seaded';

  @override
  String get settingsSeerrHomePageRowsSection => 'Seerri avalehe read';

  @override
  String get settingsSavedCustomHomeRowsSection =>
      'Salvestatud kohandatud avalehe read';

  @override
  String get settingsRewatchSection => 'Vaata uuesti';

  @override
  String get favoritesSwitchViewSection => 'Vaheta vaadet';

  @override
  String get playerSettingsSubtitle =>
      'Juhtnupud, kerimine, pleieri nupud ja kiirkerimise eelvaade';

  @override
  String get siloPasswordChangeTitle => 'Vali uus parool';

  @override
  String get siloPasswordChangeMessage =>
      'Sellel kontol on ajutine parool. Sisselogimise lõpetamiseks vali uus parool.';

  @override
  String get siloPasswordChangeNew => 'Uus parool';

  @override
  String get siloPasswordChangeConfirm => 'Kinnita uus parool';

  @override
  String get siloPasswordChangeSubmit => 'Muuda parooli';

  @override
  String siloPasswordChangeTooShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kasuta vähemalt $count tähemärki',
      one: 'Kasuta vähemalt 1 tähemärki',
    );
    return '$_temp0';
  }

  @override
  String get siloPasswordChangeTooLong => 'See parool on liiga pikk';

  @override
  String get siloPasswordChangeMismatch => 'Paroolid ei kattu';

  @override
  String get siloPasswordChangeSameAsTemporary =>
      'Vali ajutisest paroolist erinev parool';

  @override
  String get siloPasswordChangeFailed =>
      'Parooli ei õnnestunud muuta. Proovi uuesti.';

  @override
  String get siloPasswordChangeUnavailable =>
      'Sellel kontol on ajutine parool ja see server ei luba seda siin muuta. Muuda seda Silo veebirakenduses ja logi seejärel uuesti sisse.';

  @override
  String get siloPasswordChangedSignInAgain =>
      'Parool on muudetud. Logi sisse uue parooliga.';

  @override
  String get siloServerRowSubtitle => 'Sinu serverist';

  @override
  String get playlistSortReleaseDate => 'Väljalaske kuupäev';

  @override
  String get playlistSortCriticRating => 'Kriitikute hinnang';

  @override
  String get playlistSortRuntime => 'Kestus';

  @override
  String get playlistSortLastPlayed => 'Viimati mängitud';

  @override
  String get playlistSortPlayCount => 'Esituste arv';

  @override
  String get playlistSortRandom => 'Juhuslik';

  @override
  String playlistFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aktiivset',
      one: '1 aktiivne',
    );
    return '$_temp0';
  }

  @override
  String get playlistNoMatchingTracks =>
      'Ükski rada ei vasta aktiivsetele filtritele';

  @override
  String get librarySortPlaylistOrder => 'Esitusloendi järjekord';

  @override
  String get librarySortDateAdded => 'Lisamiskuupäev';

  @override
  String get librarySortDateEpisodeAdded => 'Episoodi lisamiskuupäev';

  @override
  String get librarySortParentalRating => 'Vanusepiirang';

  @override
  String get librarySortMyRating => 'Minu hinnang';

  @override
  String get librarySortAlbumArtist => 'Albumi esitaja';

  @override
  String get librarySortAlbum => 'Album';

  @override
  String get librarySortArtist => 'Esitaja';

  @override
  String get librarySortTrackNumber => 'Loo number';

  @override
  String get librarySortGenre => 'Žanr';

  @override
  String get librarySortFoldersFirst => 'Kaustad esimesena';

  @override
  String get librarySortLength => 'Pikkus';

  @override
  String get homeScreenBackdrop => 'Avalehe taustapilt';

  @override
  String get homeScreenBackdropFullScreen => 'Täisekraan';

  @override
  String get homeScreenBackdropCorner => 'Nurk';

  @override
  String get homeScreenBackdropTop => 'Ülaosa';

  @override
  String get detailsScreenBackdrop => 'Üksikasjade vaate taustapilt';

  @override
  String get shuffleBackdrops => 'Taustapiltide juhuesitus';

  @override
  String get shuffleBackdropsDescription =>
      'Kuva taustapilte serveri või juhuslikus järjekorras';

  @override
  String get backdropDuration => 'Taustapildi kestus';

  @override
  String get detailsBackdropSize => 'Taustapildi suurus';

  @override
  String get detailsBackdropFullScreen => 'Täisekraan';

  @override
  String get detailsBackdropFit => 'Sobivad';

  @override
  String get libraryBackdrops => 'Teegi taustapildid';

  @override
  String get playbackInfoChannel => 'Kanal';

  @override
  String get playbackInfoProgram => 'Saade';

  @override
  String get playbackInfoWhy => 'Põhjus';

  @override
  String get playbackInfoServerCompatibilityCheck =>
      'Serveri ühilduvuskontroll';

  @override
  String get playbackInfoBitrateUnavailable => 'Bitikiirus pole saadaval';

  @override
  String get playbackInfoQualityLimit => 'Kvaliteedipiirang';

  @override
  String get playbackInfoFrameRate => 'Kaadrisagedus';

  @override
  String get playbackInfoDelivery => 'Edastus';

  @override
  String get playbackInfoFile => 'Fail';

  @override
  String get playbackInfoTechnical => 'Tehniline teave';

  @override
  String get playbackInfoDevice => 'Seade';

  @override
  String get playbackInfoAudioRoute => 'Heliväljund';

  @override
  String get playbackInfoSurround51 => '5.1 ruumiline heli';

  @override
  String get playbackInfoSurround71 => '7.1 ruumiline heli';

  @override
  String playbackInfoChannelCount(int count) {
    return '$count kanalit';
  }

  @override
  String get playbackInfoBurnedIn => 'Serveri poolt videosse põletatud';

  @override
  String playbackInfoOriginal(String value, String original) {
    return '$value (algne $original)';
  }

  @override
  String playbackInfoConvertedFrom(String value, String source) {
    return '$value (teisendatud, algne: $source)';
  }

  @override
  String playbackInfoResolutionConverted(
    String name,
    String size,
    String source,
  ) {
    return '$name ($size, teisendatud eraldusvõimest $source)';
  }

  @override
  String get playbackInfoNoteDirectPlay =>
      'Algset faili esitatakse muutmata kujul.';

  @override
  String get playbackInfoNoteDirectStream =>
      'Server pakib faili ümber ilma seda teisendamata.';

  @override
  String get playbackInfoNoteLiveRelay =>
      'Server edastab kanalit ilma seda teisendamata.';

  @override
  String playbackInfoFrameRateFrom(String rate, String source) {
    return '$rate fps ($source)';
  }

  @override
  String get playbackInfoRateSourceHeader => 'voo päis';

  @override
  String get playbackInfoRateSourceMeasured => 'mõõdetud';

  @override
  String get playbackInfoRateSourceServer => 'server';

  @override
  String get playbackInfoServerFrameRate => 'Serveri kaadrisagedus';

  @override
  String get playbackInfoScan => 'Laotus';

  @override
  String get playbackInfoProgressive => 'Järkjärguline';

  @override
  String get playbackInfoInterlaced => 'Ülerealaotusega';

  @override
  String get playbackInfoRepeatedFields => 'Telecine (korduvad väljad)';

  @override
  String get playbackInfoHdmiOutput => 'HDMI-väljund';

  @override
  String playbackInfoDisplayMode(String width, String height, String rate) {
    return '$width×$height @ $rate Hz';
  }

  @override
  String get playbackInfoRateCorrections => 'Sageduse korrigeerimised';

  @override
  String get playbackInfoAudioOutput => 'Väljund';

  @override
  String playbackInfoPassthroughOf(String codec) {
    return 'Otseedastus ($codec)';
  }

  @override
  String playbackInfoDecodedTo(String channels) {
    return 'Dekodeeritud ($channels)';
  }

  @override
  String get playbackInfoNoteTranscodeVideo =>
      'Server teisendab video, et see seade saaks seda esitada.';

  @override
  String get playbackInfoNoteTranscodeAudio =>
      'Server teisendab heli, et see seade saaks seda esitada.';

  @override
  String get playbackInfoNoteTranscodeBoth =>
      'Server teisendab video ja heli, et see seade saaks neid esitada.';

  @override
  String get playbackInfoNoteTranscodeUnknown =>
      'Server teisendab selle faili, et see seade saaks seda esitada.';

  @override
  String get playbackInfoNoteTranscodeVideoBitrate =>
      'Server teisendab videot, et mitte ületada voogedastuspiirangut.';

  @override
  String get playbackInfoNoteTranscodeAudioBitrate =>
      'Server teisendab heli, et mitte ületada voogedastuspiirangut.';

  @override
  String get playbackInfoNoteTranscodeBothBitrate =>
      'Server teisendab videot ja heli, et mitte ületada voogedastuspiirangut.';

  @override
  String get playbackInfoNoteTranscodeUnknownBitrate =>
      'Server teisendab seda faili, et mitte ületada voogedastuspiirangut.';

  @override
  String get playbackInfoNoteOffline => 'Esitatakse allalaaditud koopiat.';

  @override
  String get playbackInfoWhyForced => 'Seadetes on nõutud ümberkodeerimine';

  @override
  String get playbackInfoWhyBitrate =>
      'Bitikiirus ületab voogedastuse piirangu';

  @override
  String get playbackInfoWhyContainer =>
      'See seade ei saa seda failitüüpi esitada';

  @override
  String get playbackInfoWhyVideo =>
      'See seade ei saa seda videovormingut esitada';

  @override
  String get playbackInfoWhyHdr => 'See seade ei saa seda HDR-vormingut kuvada';

  @override
  String get playbackInfoWhyAudio =>
      'See seade ei saa seda helivormingut esitada';

  @override
  String get playbackInfoWhySubtitles => 'Subtiitrid põletatakse videosse';

  @override
  String get playbackInfoWhyOther => 'Faili ei saanud otse esitada';

  @override
  String playbackInfoWhyBitrateLimit(String bitrate, String limit) {
    return '$bitrate ületab voogedastuse piirmäära ($limit)';
  }

  @override
  String playbackInfoWhyContainerName(String container) {
    return 'See seade ei saa avada faile vormingus $container';
  }

  @override
  String playbackInfoWhyVideoCodec(String codec) {
    return 'See seade ei saa esitada $codec videot';
  }

  @override
  String playbackInfoWhyVideoProfileUnknown(String codec) {
    return 'Server ei suutnud selle voo koodekiprofiili ($codec) kinnitada.';
  }

  @override
  String playbackInfoWhyVideoProfile(String codec, String profile) {
    return 'See seade ei saa esitada $codec $profile videot';
  }

  @override
  String playbackInfoWhyVideoLevel(String codec, String level) {
    return 'See seade ei saa esitada $codec videot (tase $level)';
  }

  @override
  String playbackInfoWhyVideoBitDepth(int bits) {
    return 'See seade ei saa esitada $bits-bitist videot';
  }

  @override
  String playbackInfoWhyVideoResolution(String resolution) {
    return 'See seade ei saa esitada $resolution videot';
  }

  @override
  String playbackInfoWhyVideoFrameRate(String fps) {
    return 'See seade ei saa esitada $fps fps videot';
  }

  @override
  String get playbackInfoWhyInterlaced =>
      'See seade ei saa esitada ülerealaotusega videot';

  @override
  String get playbackInfoWhyAnamorphic =>
      'See seade ei saa esitada anamorfset videot';

  @override
  String playbackInfoWhyHdrName(String range) {
    return 'See seade ei saa kuvada vormingut $range';
  }

  @override
  String playbackInfoWhyAudioCodec(String format) {
    return 'See seade ei saa esitada $format heli';
  }

  @override
  String playbackInfoWhyAudioProfile(String fullFormat) {
    return 'See seade ei saa esitada helivormingut $fullFormat';
  }

  @override
  String playbackInfoWhyAudioChannels(String channels) {
    return 'See seade ei saa esitada $channels heli';
  }

  @override
  String playbackInfoWhyAudioSampleRate(String rate) {
    return 'See seade ei saa esitada $rate kHz heli';
  }

  @override
  String playbackInfoWhyAudioBitDepth(int bits) {
    return 'See seade ei saa esitada $bits-bitist heli';
  }

  @override
  String get playbackInfoWhyAudioExternal => 'Helirada asub eraldi failis';

  @override
  String get playbackInfoWhySecondaryAudio =>
      'See seade saab esitada ainult esimest helirada';

  @override
  String playbackInfoWhySubtitleFormat(String format) {
    return 'Vormingu $format subtiitrid põletatakse videosse';
  }

  @override
  String get playbackInfoDroppedFrames => 'Vahelejäänud kaadrid';

  @override
  String get playFromServer => 'Esita serverist';

  @override
  String get settingsApplePlayerUi => 'Videopleier';

  @override
  String get settingsApplePlayerUiStandard => 'Tavaline';

  @override
  String get settingsApplePlayerUiNative => 'Apple\'i natiivne stiil';

  @override
  String get playerTransportPosition => 'Esitusnupud';

  @override
  String get playerTransportPositionDescription =>
      'Kuva esitamise, vahelejätmise ja kerimise nuppe video keskel või alumisel ribal';

  @override
  String get playerTransportOnScreen => 'Ekraanil';

  @override
  String get playerTransportDocked => 'Dokitud';

  @override
  String get incompleteRecording => 'Mittetäielik';

  @override
  String incompleteRecordingMinutes(int recorded, int expected) {
    return '$recorded/$expected min';
  }

  @override
  String completeShowingScheduled(String dateTime) {
    return 'Täielik näitamine ajastatud: $dateTime';
  }

  @override
  String completeCopyRecorded(String dateTime) {
    return 'Täielik koopia salvestatud: $dateTime';
  }

  @override
  String get noCompleteShowingFound => 'Täielikku näitamist ei leitud';

  @override
  String get keepAsComplete => 'Jäta täielikuna';

  @override
  String get keptAsComplete => 'Märgitud lõpetatuks';

  @override
  String get unableToKeepAsComplete => 'Ei õnnestunud lõpetatuks märkida';

  @override
  String recordPromptTitle(String name) {
    return 'Salvesta: $name';
  }

  @override
  String recordPromptStarted(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          'See saade algas $minutes minutit tagasi, seega jääb salvestisel algus puudu.',
      one:
          'See saade algas 1 minut tagasi, seega jääb salvestisel algus puudu.',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptAlsoRecordLater =>
      'Kas salvestada ka tulevane näitamine, et saada täielik salvestis?';

  @override
  String get recordPromptSearchLater =>
      'Kas salvestada automaatselt ka tulevane eetrikord, kui see leitakse, et saada täielik salvestis?';

  @override
  String get recordPromptNow => 'Nüüd';

  @override
  String get recordPromptLater => 'Tulevane esitus';

  @override
  String recordPromptAired(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min juba eetris olnud',
      one: '1 min juba eetris olnud',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptUncertainMatch =>
      'Leitud ainult pealkirja ja kirjelduse järgi. Kontrolli, kas see on sama saade.';

  @override
  String get recordPromptDescriptionsDiffer =>
      'Kirjeldused erinevad, seega võib see olla teine saade.';

  @override
  String recordPromptSameEpisode(int season, int episode) {
    return 'Sama episood (S$season:E$episode)';
  }

  @override
  String get recordPromptAlreadyScheduled => 'Salvestamine on juba ajastatud';

  @override
  String get recordPromptTomorrow => 'Homme';

  @override
  String get recordNowOnly => 'Salvesta ainult praegune eetriaeg';

  @override
  String recordNowAnd(String when) {
    return 'Salvesta praegu ja $when';
  }

  @override
  String get recordNowAndLater => 'Salvesta praegune ja tulevane eetriaeg';

  @override
  String recordOnlyLater(String when) {
    return 'Salvesta ainult $when';
  }

  @override
  String get recordLaterShowingOnly => 'Salvesta ainult tulevane eetriaeg';

  @override
  String get laterShowingOnlyRequested => 'Tulevane eetrikord salvestatakse.';

  @override
  String get unableToRequestLaterShowingOnly =>
      'Tulevast eetrikorda ei õnnestunud taotleda, seega midagi ei salvestata.';

  @override
  String get laterShowingRequested =>
      'Salvestamine algas. Salvestatakse ka tulevane eetriaeg.';

  @override
  String get unableToRequestLaterShowing =>
      'Salvestamine algas, kuid tulevast eetriaega ei õnnestunud taotleda.';

  @override
  String get siloCodeSignIn => 'Logi sisse koodiga';

  @override
  String siloCodeSignInInstruction(String address) {
    return 'Skanni QR-kood telefoniga või ava mõnes sisselogitud seadmes aadress $address ja sisesta see kood:';
  }

  @override
  String get siloCodeSignInInstructionNoLink =>
      'Sisesta see kood Silos mõnes seadmes, kus oled sisse logitud:';

  @override
  String get siloCodeSignInOpened =>
      'Kood leitud. Kinnita sisselogimine oma teises seadmes.';

  @override
  String get siloCodeSignInDenied => 'See sisselogimine lükati tagasi.';

  @override
  String get siloCodeSignInNewCode => 'Hangi uus kood';

  @override
  String get siloCodeSignInOff =>
      'Koodiga sisselogimine on selles serveris välja lülitatud.';

  @override
  String get siloCodeSignInPasswordChangeRequired =>
      'Sellel kontol on ajutine parool. Selle asendamiseks logi üks kord parooliga sisse.';

  @override
  String get siloApproveSignIn => 'Kinnita sisselogimine';

  @override
  String get siloApproveSignInHint => 'Teises seadmes kuvatav kood';

  @override
  String get siloApproveSignInApprove => 'Kinnita';

  @override
  String get siloApproveSignInDone => 'Kinnitatud. Teine seade logib sisse.';

  @override
  String get siloApproveSignInNoRequest =>
      'Selle koodiga pole ühtegi ootel sisselogimist. Kontrolli koodi või hangi teises seadmes uus kood.';

  @override
  String get siloNativeOfferTitle => 'Kas luua otseühendus Siloga?';

  @override
  String siloNativeOfferMessage(String serverName, String address) {
    return 'See aadress on serveri $serverName Jellyfiniga ühilduv teenus. Moonfin saab luua otseühenduse Siloga aadressil $address, kasutades Silo enda funktsioone.';
  }

  @override
  String get siloNativeOfferUse => 'Kasuta Silo';

  @override
  String get siloNativeOfferKeep => 'Jäta Jellyfin';

  @override
  String get siloAppUpdateRequired =>
      'See Silo server vajab Moonfini uuemat versiooni. Kasutamiseks uuenda Moonfini.';

  @override
  String get siloServerUpdateRequired =>
      'See Silo server on selle Moonfini versiooni jaoks liiga vana. Kasutamiseks uuenda Silot.';

  @override
  String get siloTooManyAttempts =>
      'Liiga palju katseid. Proovi hiljem uuesti.';

  @override
  String siloTooManyAttemptsWait(String wait) {
    return 'Liiga palju katseid. Ooteaeg enne uut katset: $wait.';
  }

  @override
  String get siloServerBusy =>
      'Server on hõivatud või alles käivitub. Proovi hiljem uuesti.';

  @override
  String siloServerBusyWait(String wait) {
    return 'Server on hõivatud või alles käivitub. Proovi uuesti (ooteaeg: $wait).';
  }

  @override
  String siloWaitSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sekundit',
      one: '1 sekund',
    );
    return '$_temp0';
  }

  @override
  String siloWaitMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutit',
      one: '1 minut',
    );
    return '$_temp0';
  }

  @override
  String get siloPlaybackUnavailable =>
      'Taasesitus pole selles Silo serveris saadaval.';

  @override
  String get siloPlaybackUpdateRequired =>
      'See Silo server vajab taasesituseks rakenduse Moonfin uuemat versiooni.';

  @override
  String get siloPlaybackEndedOnServer => 'Taasesitus lõpetati Silo serveris.';

  @override
  String get siloPlaybackStoppedOnServer => 'Taasesitus peatati Silo serveris.';

  @override
  String siloPinTitle(String name) {
    return 'PIN-kood profiilile $name';
  }

  @override
  String get siloPinHint => 'PIN';

  @override
  String get siloPinUnlock => 'Ava lukust';

  @override
  String get siloPinRemember => 'Jäta PIN selles seadmes meelde';

  @override
  String get siloPinWrong => 'See PIN-kood pole õige.';

  @override
  String get siloPinLocked =>
      'Liiga palju valesid PIN-koode. Proovi hiljem uuesti.';

  @override
  String siloPinLockedWait(String wait) {
    return 'Liiga palju valesid PIN-koode. Oota $wait ja proovi uuesti.';
  }

  @override
  String get siloPinFailed => 'PIN-koodi ei saanud kontrollida. Proovi uuesti.';

  @override
  String trailerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count treilerit',
      one: '1 treiler',
    );
    return '$_temp0';
  }

  @override
  String trailerNumber(int number) {
    return 'Treiler $number';
  }

  @override
  String get subtitled => 'Subtiitritega';

  @override
  String get rommAccount => 'RomM-i konto';

  @override
  String get rommAccountIntro =>
      'Seo oma RomM-i konto, et mängida oma RomM-i teegist ja hoida mängusalvestisi RomM-is.';

  @override
  String get rommLinkAccount => 'Seo RomM-i konto';

  @override
  String get rommLinkInstructions =>
      'Logi RomM-i sisse ja sisesta see kood konto sidumiseks.';

  @override
  String rommLinkScanOrVisit(String url) {
    return 'Skanni QR-kood telefoniga või mine aadressile $url';
  }

  @override
  String get rommOpen => 'Ava RomM';

  @override
  String get rommWaitingForApproval => 'Koodi kinnitamise ootel RomM-is...';

  @override
  String rommLinkedAs(String username) {
    return 'Seotud kontoga $username';
  }

  @override
  String get rommLinked => 'Sinu RomM-i konto on seotud.';

  @override
  String get rommUnlinkNote =>
      'Sidumise tühistamisel lõpetab Moonfin sinu RomM-i võtme kasutamise. Võti jääb RomM-i alles, kuni eemaldad selle sealt oma API-tunnuste alt.';

  @override
  String get rommUnlink => 'Eemalda seos';

  @override
  String get rommLinkExpired =>
      'Kood aegus enne kinnitamist. Uue koodi saamiseks seo konto uuesti.';

  @override
  String get rommLinkDenied =>
      'Ühendamistaotlus lükati rakenduses RomM tagasi.';

  @override
  String get rommUnreachable =>
      'Moonfin ei saanud RomM-iga ühendust. Proovi hetke pärast uuesti.';

  @override
  String get rommNotAvailable => 'Sellel serveril pole RomM-i teeki.';

  @override
  String get rommAccountLoadFailed => 'RomM-i kontot ei saanud laadida.';

  @override
  String get reviews => 'Arvustused';

  @override
  String get detailSectionReviews => 'Arvustused';

  @override
  String spotlightReviewsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count arvustust',
      one: '1 arvustus',
    );
    return '$_temp0';
  }

  @override
  String get readOnTmdb => 'Loe TMDB-s';

  @override
  String get addServerButtonSubtitle =>
      'Aadressi järgi või Plexi või Emby Connecti kontoga';

  @override
  String get addServerChooseHow => 'Vali, kuidas soovid ühenduse luua.';

  @override
  String get addServerAddressChoice =>
      'Jellyfin, Emby või Silo sinu võrgus või veebis';

  @override
  String get addServerPlexChoice =>
      'Kasuta oma Plex-kontot selle serverite leidmiseks';

  @override
  String get addServerAddressHelp =>
      'Sama aadress, mille avaksid brauseris, koos pordiga.';

  @override
  String get addServerDetectNote =>
      'Töötab serveritega Jellyfin, Emby ja Silo. Plexi aadress avab Plexi sisselogimise.';

  @override
  String addServerChecking(String address) {
    return 'Aadressi $address kontrollimine';
  }

  @override
  String get addServerUnreachableDetail =>
      'Kontrolli aadressi ja porti ning veendu, et server töötab.';

  @override
  String get addServerFound => 'Server leitud';

  @override
  String get addServerFoundNote => 'Jätka, et valida, kes sisse logib.';

  @override
  String get addServerUseDifferentAddress => 'Kasuta teist aadressi';

  @override
  String musicArtistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count esitajat',
      one: '1 esitaja',
    );
    return '$_temp0';
  }

  @override
  String musicSongCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count laulu',
      one: '1 laul',
    );
    return '$_temp0';
  }

  @override
  String musicPlaylistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count esitusloendit',
      one: '1 esitusloend',
    );
    return '$_temp0';
  }

  @override
  String musicPlayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count esitust',
      one: '1 esitus',
    );
    return '$_temp0';
  }

  @override
  String get allArtists => 'Kõik esitajad';

  @override
  String get libraryZToA => 'Z kuni A';

  @override
  String get musicSortYear => 'Aasta';

  @override
  String get musicFilter => 'Filtreeri';

  @override
  String get musicGenreFilterTitle => 'Filtreeri žanri järgi';

  @override
  String get openAlbum => 'Ava album';

  @override
  String get openPlaylist => 'Ava esitusloend';

  @override
  String get allSongsAToZ => 'Kõik lood A–Z';

  @override
  String get musicMix => 'Mix';

  @override
  String get musicMixEverything => 'Kõik';

  @override
  String get musicMixEverythingSubtitle => '300 juhuslikku lugu';

  @override
  String get mostPlayed => 'Enim esitatud';

  @override
  String get musicMixMostPlayedSubtitle => 'Sinu top 100';

  @override
  String get musicMixFreshArrivals => 'Värsked tulijad';

  @override
  String get musicMixFreshArrivalsSubtitle => '100 uusimat lugu';

  @override
  String get musicMixRediscover => 'Avasta uuesti';

  @override
  String get musicMixRediscoverSubtitle =>
      'Lemmikud, mida sa pole viimasel ajal kuulanud';

  @override
  String get musicSortMostAlbums => 'Enim albumeid';

  @override
  String bookSeriesPosition(int index, int total) {
    return 'Raamat $index / $total';
  }

  @override
  String bookFavoriteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lemmikut',
      one: '1 lemmik',
    );
    return '$_temp0';
  }

  @override
  String get bookSortZToA => 'Z kuni A';

  @override
  String get bookSortMostTitles => 'Enim teoseid';

  @override
  String get bookSurpriseMe => 'Üllata mind';

  @override
  String get bookShuffleAudiobooks => 'Esita audioraamatud juhuslikult';

  @override
  String get bookStartReading => 'Alusta lugemist';

  @override
  String get bookOtherBooks => 'Muud raamatud';

  @override
  String get bookDiscoverSearchBooks => 'Otsi Open Libraryst';

  @override
  String get bookDiscoverSearchAudiobooks => 'Otsi LibriVoxist';

  @override
  String get bookDiscoverFeatured => 'Esiletõstetud';

  @override
  String get bookReaderControlsAutoHide => 'Juhtnupud peidetakse automaatselt';

  @override
  String get bookReaderControlsStayVisible => 'Juhtnupud jäävad nähtavaks';

  @override
  String get settingsLivePreview => 'Reaalajas eelvaade';

  @override
  String get settingsHide => 'Hide settings';

  @override
  String get settingsShow => 'Show settings';

  @override
  String settingsPreviewShowsOn(String screen) {
    return 'Kuvatakse eelvaates: $screen';
  }

  @override
  String get settingsPreviewNotShown => 'Eelvaates ei kuvata';

  @override
  String settingsPreviewAudioRowsOffInHomeRows(String group, String disabled) {
    return 'Albumid, esitajad ja heliesitusloendid on kõik välja lülitatud. Mõne kuvamiseks mine jaotisesse Read, ava jaotises $disabled asuv $group ja lülita see sisse.';
  }

  @override
  String settingsPreviewAudioRowsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'Et näha avalehel albumeid, esitajaid või heliesitusloendeid, lülita esmalt sisse $setting. Seejärel mine jaotisesse Read, ava jaotises $disabled asuv $group ja lülita mõni neist sisse.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRows(
    String group,
    String disabled,
  ) {
    return 'Kogude rida on välja lülitatud. Selle kuvamiseks ava „Read”, vali jaotise „$disabled” alt „$group” ja lülita see sisse.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'Et näha avalehel kogude rida, lülita esmalt sisse „$setting”. Seejärel ava „Read”, vali jaotise „$disabled” alt „$group” ja lülita see sisse.';
  }

  @override
  String get settingsPreviewRowsOffInKidsMode =>
      'Lasterežiim hoiab need read avalehelt eemal, seega need seaded avalehte ei muuda.';

  @override
  String settingsPreviewNeedsRowInRows(String disabled) {
    return 'Lülita ekraanil „Read” mõni rida sisse jaotise $disabled all';
  }

  @override
  String settingsPreviewNeedsSwitchAndRow(String setting) {
    return 'Lülita sisse $setting, seejärel lülita jaotises „Read” mõni rida sisse';
  }

  @override
  String get settingsPreviewKeptOffByKidsMode =>
      'Lasterežiim hoiab selle avalehelt eemal';

  @override
  String get settingsPreviewAudioRowsEmpty =>
      'Kuvatavat muusikat pole, seega ei näidata neid ridu avalehel.';

  @override
  String get settingsPreviewRowsEmpty =>
      'Nendes ridades pole midagi kuvada, seega jätab avaleht need välja.';

  @override
  String get settingsPreviewCollectionsEmpty =>
      'Kuvatavaid kogusid pole, seega ei näidata seda rida avalehel.';

  @override
  String get settingsPreviewShowEpisodesNote =>
      'See muudab ainult jaotises „Read” lisatud üksiku kogu ridu. Kogude rida jääb samaks.';

  @override
  String get settingsPreviewSaved => 'Salvestatud';

  @override
  String get smartSearch => 'Nutikas otsing';

  @override
  String smartSearchOnSeerr(String seerr) {
    return 'Nutikas otsing teenuses $seerr';
  }

  @override
  String get calendar => 'Kalender';

  @override
  String get showCalendarButton => 'Kuva kalendrinupp';

  @override
  String get showCalendarButtonSubtitle =>
      'Näita navigeerimisribal tulevaste episoodide ja filmide kalendrit';

  @override
  String get calendarFullCalendar => 'Täiskalender';

  @override
  String get calendarUpcoming => 'Tulekul';

  @override
  String get calendarRecentlyAired => 'Hiljuti eetris';

  @override
  String get calendarRemindMe => 'Tuleta meelde';

  @override
  String get calendarReminderSet => 'Meeldetuletus määratud';

  @override
  String get calendarReminderFailed => 'Meeldetuletust ei saanud salvestada';

  @override
  String get calendarReadyToWatch => 'Vaatamiseks valmis';

  @override
  String get calendarComingUpThisWeek => 'Sel nädalal tulemas';

  @override
  String get calendarNothingUpcoming => 'Midagi pole tulemas';

  @override
  String get calendarNothingRecent => 'Hiljuti ei läinud midagi eetrisse';

  @override
  String get calendarEmptyDay => 'Sel päeval pole midagi';

  @override
  String get calendarStartsIn => 'Alguseni';

  @override
  String get calendarUnitDays => 'päeva';

  @override
  String get calendarUnitHours => 'h';

  @override
  String get calendarUnitMinutes => 'min';

  @override
  String calendarDayAtTime(String day, String time) {
    return '$day kell $time';
  }

  @override
  String get calendarAllDay => 'Kogu päev';

  @override
  String get calendarBadgeSeriesPremiere => 'Sarja esilinastus';

  @override
  String get calendarBadgeSeasonPremiere => 'Uus hooaeg';

  @override
  String get calendarBadgeSeasonFinale => 'Finaal';

  @override
  String get calendarBadgeMidseasonFinale => 'Poolhooaja finaal';

  @override
  String get calendarBadgeSeriesFinale => 'Sarja finaal';

  @override
  String get calendarBadgeNew => 'UUS';

  @override
  String get calendarStatusInLibrary => 'Teegis';

  @override
  String get calendarNotMonitored => 'Ei jälgita';

  @override
  String get calendarMovieDetails => 'Filmi üksikasjad';

  @override
  String get calendarProblemAdminsOnly =>
      'Selles serveris on kalender nähtav ainult administraatoritele.';

  @override
  String get calendarProblemNeedsSeerr =>
      'Enne kalendri laadimist peab administraator Moonfinis Seerri sisse logima.';

  @override
  String get calendarProblemNotConfigured =>
      'Sonarri ega Radarri serverit pole veel ühendatud.';

  @override
  String get calendarProblemFailed => 'Kalendrit ei õnnestunud laadida.';

  @override
  String get calendarSettingsSubtitle => 'Kalendri stiil, filtrid ja toimingud';

  @override
  String get calendarSettingsView => 'Vaade';

  @override
  String get calendarSettingsStyle => 'Kalendri stiil';

  @override
  String get calendarSettingsStyleDescription =>
      'Mida nupp „Kalender” avab. Täiskuuvaade on mõlemal juhul ühe nupuvajutuse kaugusel.';

  @override
  String get calendarSettingsStyleAgenda => 'Ajakava';

  @override
  String get calendarSettingsStyleCountdown => 'Pöördloendus';

  @override
  String get calendarSettingsWeekStart => 'Nädala alguspäev';

  @override
  String get calendarSettingsWhatShows => 'Kuvatav sisu';

  @override
  String get calendarSettingsScope => 'Kuva';

  @override
  String get calendarSettingsScopeDescription =>
      '„Minu sarjad” jätab alles sarjad, mille oled lemmikuks märkinud või mida oled vaatama hakanud';

  @override
  String get calendarSettingsScopeEverything => 'Kõik';

  @override
  String get calendarSettingsScopeMyShows => 'Minu sarjad';

  @override
  String get calendarSettingsUnmonitored => 'Kaasa jälgimata kirjed';

  @override
  String get calendarSettingsUnmonitoredSubtitle =>
      'Kuva ka episoodid ja filmid, mida Sonarr ja Radarr pole allalaadimiseks määranud';

  @override
  String get calendarSettingsSpecials => 'Eripakkumised';

  @override
  String get calendarSettingsSpecialsSubtitle =>
      '0. hooaja episoodid, näiteks lisamaterjalid ja pühade erisaated';

  @override
  String get calendarSettingsBadges => 'Esmaesituse ja finaali sildid';

  @override
  String get calendarSettingsBadgesSubtitle =>
      'Tähista esilinastused, finaalid ja uued hooajad';

  @override
  String get calendarSettingsColorBy => 'Värvimise alus';

  @override
  String get calendarSettingsColorByDescription =>
      'Tüüp eristab episoode filmidest. Olek näitab, mis on teegis olemas, tulekul või puudu.';

  @override
  String get calendarSettingsColorByType => 'Tüüp';

  @override
  String get calendarSettingsImageType => 'Kaardi pilt';

  @override
  String get calendarSettingsImageTypeDescription =>
      'Pöördloenduse ridade kujunduspilt';

  @override
  String get calendarSettingsSpoilerSafe => 'Spoilerivaba';

  @override
  String get calendarSettingsSpoilerSafeSubtitle =>
      'Peida episoodide pealkirjad ja kaadripildid sarjadel, mille vaatamises oled maha jäänud';

  @override
  String get calendarSettingsActions => 'Tegevused';

  @override
  String get calendarSettingsSelectAction => 'Kirje valimine';

  @override
  String get calendarSettingsSelectActionDescription =>
      'Mida teeb OK või puudutus juba sinu teegis oleva üksusega';

  @override
  String get calendarSettingsSelectDetails => 'Ava üksikasjad';

  @override
  String get calendarSettingsSelectPlay => 'Esita, kui on teegis';

  @override
  String get calendarSettingsRequestButton => 'Taotlusnupp';

  @override
  String get calendarSettingsRequestButtonSubtitle =>
      'Kuva puuduvate filmide ja hooaegade juures Seerri taotlusnupp';

  @override
  String get calendarSettingsReminders => 'Meeldetuletused';

  @override
  String get calendarSettingsRemindersSubtitle =>
      'Kuva nupp „Tuleta meelde”, mis saadab teavituse, kui teos lisandub sinu teeki';

  @override
  String get calendarRowSeeAll => 'Kaart „Kuva kõik”';

  @override
  String get calendarRowSeeAllSubtitle =>
      'Lisa eelseisvate ridade lõppu kalendri avav kaart';

  @override
  String get showNextAirDate => 'Järgmine eetriaeg lõpus';

  @override
  String get showNextAirDateSubtitle =>
      'Kui järgmine episood pole veel sinu teegis, näitab episoodi lõpukaart selle eetriaega';

  @override
  String get afterHoursTitle => 'After Hours';

  @override
  String get afterHoursUnlocked => 'After Hours avatud';

  @override
  String afterHoursPressesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Veel $count vajutust',
      one: 'Veel 1 vajutus',
    );
    return '$_temp0';
  }

  @override
  String afterHoursTapsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Veel $count puudutust',
      one: 'Veel 1 puudutus',
    );
    return '$_temp0';
  }

  @override
  String get afterHoursPlay => 'Esita';

  @override
  String get afterHoursLeaderboards => 'Edetabelid';

  @override
  String get afterHoursTop3 => 'Esikolmik';

  @override
  String afterHoursScoresFrom(String server) {
    return 'Tulemused serverist $server';
  }

  @override
  String get afterHoursScoresOnDevice => 'Tulemused selles seadmes';

  @override
  String get afterHoursGameOver => 'Mäng läbi';

  @override
  String afterHoursNewRank(int rank) {
    return 'Uus $rank. koht edetabelis';
  }

  @override
  String get afterHoursPlayAgain => 'Mängi uuesti';

  @override
  String get afterHoursBackToArcade => 'Tagasi mängusaali';

  @override
  String get afterHoursArcade => 'Arkaad';

  @override
  String get afterHoursLandscapeNote =>
      'Pöörab mängimise ajaks horisontaalvaatesse';

  @override
  String get afterHoursTouch => 'Puutejuhtimine';

  @override
  String get afterHoursNewTag => 'UUS';

  @override
  String get afterHoursNoScores => 'Tulemusi veel pole';

  @override
  String get afterHoursPerfect => 'TÄIUSLIK';

  @override
  String get afterHoursBoxSet => 'KOGUMIK';

  @override
  String get afterHoursBufferRun => 'Puhvrijooks';

  @override
  String get afterHoursBufferRunGenre =>
      'Lõputu jooksumäng gravitatsioonipöördega';

  @override
  String get afterHoursBufferRunPitch =>
      'Laadimisekraani jooksja pääseb lõpuks liikuma. Topelthüpe pöörab gravitatsiooni ümber ja viib ta lakke.';

  @override
  String get afterHoursBufferRunRemote =>
      'OK hüppab, uuesti õhus vahetab poolt. Alla libiseb. Laes on Üles ja Alla vastupidi.';

  @override
  String get afterHoursBufferRunTouch =>
      'Puuduta hüppamiseks ja õhus uuesti pööramiseks. Tõmba libistamiseks jooksupoole suunas.';

  @override
  String get afterHoursFastForward => 'Kiirkerimine';

  @override
  String get afterHoursFastForwardGenre => 'Kolmerajaline jooksumäng';

  @override
  String get afterHoursFastForwardPitch =>
      'Sprint läbi kolme kinofuajee vahekäigu. Hüppa madalatest takistustest üle ja pea meeles, et popkornikärud ei anna kellelegi teed.';

  @override
  String get afterHoursFastForwardRemote =>
      'Üles- ja allanool vahetavad rada. OK hüppab.';

  @override
  String get afterHoursFastForwardTouch =>
      'Raja vahetamiseks tõmba üles või alla. Hüppamiseks puuduta.';

  @override
  String get afterHoursCableCrawl => 'Kaabliroomaja';

  @override
  String get afterHoursCableCrawlGenre => 'Ruudustikuroomaja';

  @override
  String get afterHoursCableCrawlPitch =>
      'Juhi HDMI-kaablit telerikapi taga ja ühenda see signaaliga. Iga signaalipulk teeb selle pikemaks.';

  @override
  String get afterHoursCableCrawlRemote =>
      'Nooled pööravad. Kaabel ei peatu kunagi.';

  @override
  String get afterHoursCableCrawlTouch => 'Pööramiseks tõmba.';

  @override
  String get afterHoursCaseStack => 'Karbitorn';

  @override
  String get afterHoursCaseStackGenre => 'Ühe nupuga tornimäng';

  @override
  String get afterHoursCaseStackPitch =>
      'Ehita riiulikõrgune torn Blu-ray karpidest, millest igaüks on teos sinu enda teegist. Kõik üle ääre ulatuv lõigatakse ära, nii et aseta need täpselt paika.';

  @override
  String get afterHoursCaseStackRemote => 'OK kukutab karbi.';

  @override
  String get afterHoursCaseStackTouch => 'Kukutamiseks puuduta ükskõik kuhu.';

  @override
  String get afterHoursPixelPurge => 'Pikslitõrje';

  @override
  String get afterHoursPixelPurgeGenre => 'Plokilõhkuja';

  @override
  String get afterHoursPixelPurgePitch =>
      'Kehv kodeering jättis pildi täis piksliklotse, mis roomavad iga sekundiga veidi allapoole. Põrgata esitusnuppu kerimisribalt, et need enne kohale jõudmist eemaldada.';

  @override
  String get afterHoursPixelPurgeRemote =>
      'Vasak ja parem nool liigutavad kerimisriba. Pall läheb ise liikvele.';

  @override
  String get afterHoursPixelPurgeTouch => 'Lohista kerimisriba liigutamiseks.';

  @override
  String get afterHoursHowToPlay => 'Kuidas mängida';

  @override
  String get afterHoursStart => 'Algus';

  @override
  String get afterHoursBackToGame => 'Tagasi mängu';

  @override
  String get afterHoursEnemies => 'Vaenlased';

  @override
  String get afterHoursObstacles => 'Takistused';

  @override
  String get afterHoursPowerups => 'Võimendused';

  @override
  String get afterHoursCastShieldLine => 'Kilp, mis peab vastu ühele löögile.';

  @override
  String get afterHoursCastPointsLine => '25 punkti tükk.';

  @override
  String get afterHoursCastLagBat => 'Viitenahkhiir';

  @override
  String get afterHoursCastLagBatLine =>
      'Sööstab pea kõrguselt. Libise alt läbi.';

  @override
  String get afterHoursCastGremlin => 'Sahinagremlin';

  @override
  String get afterHoursCastGremlinLine =>
      'Hüppab mööda põrandat või lage sinu poole. Hüppa üle.';

  @override
  String get afterHoursCastCable => 'Kaablirull';

  @override
  String get afterHoursCastCableLine => 'Madalal põrandal või laes. Hüppa üle.';

  @override
  String get afterHoursCastBanner => 'Puhverbänner';

  @override
  String get afterHoursCastBannerLine =>
      'Libise sildi alt läbi. Post on teisel pool seinaks.';

  @override
  String get afterHoursCastSkipIntro => 'Jäta sissejuhatus vahele';

  @override
  String get afterHoursCastSkipIntroLine =>
      'Kolm sekundit sööstu, mis purustab kõik.';

  @override
  String get afterHoursCastPopcorn => 'Popkorn';

  @override
  String get afterHoursCastRollingReel => 'Lahtine filmirull';

  @override
  String get afterHoursCastRollingReelLine =>
      'Veereb sinu rajal kiiremini kui jooksed. Hüppa üle.';

  @override
  String get afterHoursCastUsher => 'Saaliteenindaja';

  @override
  String get afterHoursCastUsherLine =>
      'Kõnnib sulle vastu ja vahetab korra rada.';

  @override
  String get afterHoursCastVelvetRope => 'Sametköis';

  @override
  String get afterHoursCastVelvetRopeLine =>
      'Madal. Hüppa üle või vaheta rada.';

  @override
  String get afterHoursCastPopcornCart => 'Popkornikäru';

  @override
  String get afterHoursCastPopcornCartLine =>
      'Üle hüppamiseks liiga kõrge. Vaheta rada.';

  @override
  String get afterHoursCastFrontRowPass => 'Esirea pääse';

  @override
  String get afterHoursCastMagnet => 'Magnet';

  @override
  String get afterHoursCastMagnetLine =>
      'Tõmbab kaheksa sekundit pileteid igalt rajalt.';

  @override
  String get afterHoursCastTicket => 'Pilet';

  @override
  String get afterHoursCastBug => 'Häireputukas';

  @override
  String get afterHoursCastBugLine => 'Hulgub juhuslikult ringi.';

  @override
  String get afterHoursCastTangle => 'Kaablipusa';

  @override
  String get afterHoursCastTangleLine => 'Jälitab aeglaselt sinu pistikut.';

  @override
  String get afterHoursCastStatic => 'Paigal';

  @override
  String get afterHoursCastStaticLine =>
      'Surnud ruut. Ilmub iga kolmanda signaali järel.';

  @override
  String get afterHoursCastBrick => 'Toiteplokk';

  @override
  String get afterHoursCastBrickLine => '2×2 plokk iga viienda signaali järel.';

  @override
  String get afterHoursCastGhost => 'Kummitus';

  @override
  String get afterHoursCastGhostLine =>
      'Viis sekundit pääsed kõigest peale serva läbi.';

  @override
  String get afterHoursCastSnip => 'Lõige';

  @override
  String get afterHoursCastSnipLine =>
      'Lõikab kaabli pooleks ja annab boonuspunkte.';

  @override
  String get afterHoursCastSignal => 'Signaal';

  @override
  String get afterHoursCastSignalLine => 'Punktid ja kaks lisalüli.';

  @override
  String get afterHoursCastShelfCat => 'Riiulikass';

  @override
  String get afterHoursCastShelfCatLine =>
      'Äigab saabuvale karbile, et see kiiremini libiseks.';

  @override
  String get afterHoursCastBluCase => 'Blu-ray-karp';

  @override
  String get afterHoursCastBluCaseLine =>
      'Teos sinu teegist. Üle ääre jääv osa lõigatakse ära.';

  @override
  String get afterHoursCastSteelbook => 'Metallkarp';

  @override
  String get afterHoursCastSteelbookLine =>
      'Iga kümnes karp. Libiseb palju kiiremini.';

  @override
  String get afterHoursCastPerfect => 'Täiuslik asetus';

  @override
  String get afterHoursCastPerfectLine =>
      'Aseta täpselt peale ja virn muutub veidi laiemaks.';

  @override
  String get afterHoursCastBoxSet => 'Plaadikomplekt';

  @override
  String get afterHoursCastBoxSetLine =>
      '3 täiuslikku asetust järjest teevad virna palju laiemaks.';

  @override
  String get afterHoursCastDeadPixel => 'Surnud piksel';

  @override
  String get afterHoursCastDeadPixelLine =>
      'Kukub purustatud plokkidest. Püüdes kahandab kerimisriba.';

  @override
  String get afterHoursCastMacroblock => 'Makroplokk';

  @override
  String get afterHoursCastMacroblockLine => 'Üks tabamus eemaldab selle.';

  @override
  String get afterHoursCastKeyframe => 'Võtmekaader';

  @override
  String get afterHoursCastKeyframeLine =>
      'Vajab kolme tabamust ja kukutab võimenduse.';

  @override
  String get afterHoursCastHdrLine =>
      'Kaheksaks sekundiks kaks korda laiem kerimisriba.';

  @override
  String get afterHoursCastBufferNet => 'Puhver';

  @override
  String get afterHoursCastBufferNetLine =>
      'Võrk kerimisriba all, mis päästab ühest möödalasust.';

  @override
  String get afterHoursBufferRunCardTouch =>
      'Puuduta hüppamiseks, õhus poole vahetamiseks. Libistamiseks tõmba oma poole.';

  @override
  String get afterHoursPixelPurgeCardRemote =>
      'Vasak ja Parem liigutavad kerimisriba.';

  @override
  String get remoteMediaNotificationTitle => 'Kaugtaasesituse teavitus';

  @override
  String get remoteMediaNotificationSubtitle =>
      'Kuva teises seadmes vaatamise ajal süsteemi meediajuhtnupud';

  @override
  String get remoteActivityWatching => 'Vaatad Moonfinis';

  @override
  String get remoteActivityListening => 'Kuulad Moonfinis';

  @override
  String get clickpadSeeking => 'Luba klõpsupadjaga kerimine';

  @override
  String get clickpadSeekingDescription =>
      'Määrab, millal vasak ja parem klõps ning puutepadja viiped videot kerivad. Vastasel juhul kuvab esimene vajutus juhtnupud.';

  @override
  String get clickpadSeekingControlsVisible => 'Kui juhtnupud on nähtaval';

  @override
  String get clickpadSeekingPausedOnly => 'Ainult pausi ajal';

  @override
  String get topNavbarStyle => 'Ülariba stiil';

  @override
  String get topNavbarStyleClassic => 'Klassikaline';

  @override
  String get topNavbarStyleTabline => 'Joonriba';

  @override
  String get topNavbarStyleAtlas => 'Atlas';

  @override
  String get topNavbarStyleClassicHint => 'Tavapärane ülariba';

  @override
  String get topNavbarStyleTablineHint =>
      'Allajoonitud tekstivahekaardid ilma taustata';

  @override
  String get topNavbarStyleAtlasHint =>
      'Vahekaardid avavad otseteede ja piltidega paneeli';

  @override
  String get sidebarStyle => 'Küljeriba stiil';

  @override
  String get sidebarStyleClassic => 'Klassikaline';

  @override
  String get sidebarStyleReel => 'Rull';

  @override
  String get sidebarStyleMosaic => 'Mosaiik';

  @override
  String get sidebarStyleClassicHint => 'Tavapärane küljeriba';

  @override
  String get sidebarStyleReelHint => 'Jaotiste vahel pöörlev ratas';

  @override
  String get sidebarStyleMosaicHint => 'Teekide piltidega paaniruudustik';

  @override
  String navContinueIn(String section) {
    return 'Jätka jaotises $section';
  }

  @override
  String navFeatured(String title) {
    return 'Esiletõstetud: $title';
  }

  @override
  String get navOpenMenu => 'Ava menüü';

  @override
  String get navReelSwipeHint => 'Pööramiseks tõmba, avamiseks puuduta keskosa';

  @override
  String siloSectionBecauseYouEnjoy(String genres) {
    return 'Kuna sulle meeldib: $genres';
  }

  @override
  String get siloSectionBecauseYouWatched => 'Kuna vaatasid';

  @override
  String siloSectionBecauseYouWatchedTitle(String title) {
    return 'Kuna vaatasid „$title”';
  }

  @override
  String get siloSectionForYou => 'Sulle';

  @override
  String get siloSectionHiddenGems => 'Peidetud pärlid';

  @override
  String get siloSectionHighlyRatedInLibrary => 'Kõrgelt hinnatud sinu teegis';

  @override
  String get siloSectionNextInYourSeries => 'Järgmisena sinu sarjades';

  @override
  String get siloSectionPickedFromYourHistory => 'Valitud sinu ajaloo põhjal';

  @override
  String get siloSectionPopularOnServer => 'Populaarne selles serveris';

  @override
  String get siloSectionProfilesLikeYouEnjoyed =>
      'Sinu sarnastele profiilidele meeldis';

  @override
  String get siloSectionRandomPicks => 'Juhuslikud valikud';

  @override
  String get siloSectionRecentlyAddedAudiobooks =>
      'Hiljuti lisatud audioraamatud';

  @override
  String get siloSectionRecentlyAddedEbooks => 'Hiljuti lisatud e-raamatud';

  @override
  String siloSectionRecentlyAddedIn(String library) {
    return 'Hiljuti lisatud teegis $library';
  }

  @override
  String get siloSectionRecentlyAddedManga => 'Hiljuti lisatud mangad';

  @override
  String get siloSectionRecentlyAddedMovies => 'Hiljuti lisatud filmid';

  @override
  String get siloSectionRecentlyAddedTv => 'Hiljuti lisatud sarjad';

  @override
  String get siloSectionRecentlyReleasedAudiobooks =>
      'Hiljuti ilmunud audioraamatud';

  @override
  String get siloSectionRecentlyReleasedEbooks => 'Hiljuti ilmunud e-raamatud';

  @override
  String siloSectionRecentlyReleasedEpisodesIn(String library) {
    return 'Hiljuti ilmunud episoodid teegis $library';
  }

  @override
  String siloSectionRecentlyReleasedIn(String library) {
    return 'Hiljuti ilmunud teegis $library';
  }

  @override
  String get siloSectionRecentlyReleasedManga => 'Hiljuti ilmunud mangad';

  @override
  String get siloSectionRecentlyReleasedMovies => 'Hiljuti ilmunud filmid';

  @override
  String get siloSectionRecommendedForYou => 'Sulle soovitatud';

  @override
  String get siloSectionReturningShows => 'Naasvad sarjad';

  @override
  String get siloSectionSeasonalChristmasClassics => 'Jõuluklassika';

  @override
  String get siloSectionSeasonalChristmasComedies => 'Jõulukomöödiad';

  @override
  String get siloSectionSeasonalChristmasFamily => 'Jõulud kogu perele';

  @override
  String get siloSectionSeasonalChristmasFavorites => 'Jõululemmikud';

  @override
  String get siloSectionSeasonalChristmasHallmark => 'Hallmarki jõulud';

  @override
  String get siloSectionSeasonalChristmasRomcoms =>
      'Romantilised jõulukomöödiad';

  @override
  String get siloSectionSeasonalEasterFaith => 'Lihavõttelood';

  @override
  String get siloSectionSeasonalEasterFamily => 'Lihavõttefilmid';

  @override
  String get siloSectionSeasonalFamilyMovieNightFavorites => 'Perelemmikud';

  @override
  String get siloSectionSeasonalFamilyMovieNight => 'Pere filmiõhtu';

  @override
  String get siloSectionSeasonalHalloweenAnimated => 'Animeeritud halloween';

  @override
  String get siloSectionSeasonalHalloweenFamily => 'Halloween kogu perele';

  @override
  String get siloSectionSeasonalHalloweenFavorites => 'Halloweeni lemmikud';

  @override
  String get siloSectionSeasonalHalloweenHorror => 'Halloweeni õudus';

  @override
  String get siloSectionSeasonalHalloweenTv => 'Halloweeni sarjad';

  @override
  String get siloSectionSeasonalNewYearFavorites => 'Uusaastafilmid';

  @override
  String get siloSectionSeasonalSaturdayMorningCartoons =>
      'Laupäevahommikused multifilmid';

  @override
  String get siloSectionSeasonalSaturdayMorningModern =>
      'Laupäevahommikused lemmikud';

  @override
  String get siloSectionSeasonalSaturdayMorningNineties =>
      '90ndate laupäevahommikud';

  @override
  String get siloSectionSeasonalStPatricksIrishFilm => 'Iiri filmid';

  @override
  String get siloSectionSeasonalStPatricksIrishTv => 'Iiri TV';

  @override
  String get siloSectionSeasonalSummerBlockbusters => 'Suvised kassahitid';

  @override
  String get siloSectionSeasonalSummerClassicSummer =>
      'Klassikalised suvefilmid';

  @override
  String get siloSectionSeasonalSummerNostalgia => 'Suvenostalgia';

  @override
  String get siloSectionSeasonalThanksgivingFavorites => 'Tänupüha filmid';

  @override
  String get siloSectionSeasonalThanksgivingFeelGood => 'Hea tuju lemmikud';

  @override
  String get siloSectionSeasonalValentinesFavorites =>
      'Valentinipäeva lemmikud';

  @override
  String get siloSectionSeasonalValentinesLoveStories =>
      'Klassikalised armastuslood';

  @override
  String get siloSectionSeasonalValentinesRomanticDramas =>
      'Romantilised draamad';

  @override
  String get siloSectionSeasonalValentinesRomcoms =>
      'Valentinipäeva romantilised komöödiad';

  @override
  String get siloSectionSeasonalPicks => 'Hooajalised valikud';

  @override
  String siloSectionTopGenre(String genre) {
    return 'Parimad: $genre';
  }

  @override
  String get siloSectionTopPicksToday => 'Tänased tippvalikud';

  @override
  String get siloSectionTopRated => 'Kõrgeima hinnanguga';

  @override
  String get siloSectionTopRatedMovies => 'Kõrgeima hinnanguga filmid';

  @override
  String get siloSectionTopRatedTv => 'Kõrgeima hinnanguga sarjad';

  @override
  String get siloSectionTrendingOnServer => 'Populaarsed serveris';

  @override
  String get siloSectionTrendingThisWeek => 'Sel nädalal populaarsed';

  @override
  String get recordingsScopeMine => 'Minu';

  @override
  String get recordingsScopeEveryone => 'Kõik';

  @override
  String get myRecordings => 'Minu salvestused';

  @override
  String get myRecordingsEmpty => 'Sinu ajastatud salvestused ilmuvad siia.';

  @override
  String get addToMyRecordings => 'Lisa minu salvestustesse';

  @override
  String get addedToMyRecordings => 'Lisatud minu salvestustesse';

  @override
  String get addSeriesToMyRecordings => 'Lisa sari minu salvestustesse';

  @override
  String ownerRecordingOne(String name) {
    return '$name salvestab seda';
  }

  @override
  String ownerRecordingTwo(String first, String second) {
    return '$first ja $second salvestavad seda';
  }

  @override
  String ownerRecordingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count teist kasutajat salvestab seda',
    );
    return '$_temp0';
  }

  @override
  String ownerWaitingOne(String name) {
    return 'Seda ootab ka $name';
  }

  @override
  String ownerWaitingTwo(String first, String second) {
    return 'Seda ootavad ka $first ja $second';
  }

  @override
  String ownerWaitingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ka $count teist kasutajat ootab seda',
    );
    return '$_temp0';
  }

  @override
  String sharedCancelOne(String name) {
    return 'See on ka kasutajal $name jaotises Minu salvestused. Tühistamine peatab selle kõigi jaoks.';
  }

  @override
  String sharedCancelTwo(String first, String second) {
    return 'See on jaotises Minu salvestused ka kasutajatel $first ja $second. Tühistamine peatab selle kõigi jaoks.';
  }

  @override
  String sharedCancelMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Ka $count teisel kasutajal on see jaotises „Minu salvestised“. Tühistamine peatab selle kõigi jaoks.',
    );
    return '$_temp0';
  }

  @override
  String sharedDeleteOne(String name) {
    return 'Ka kasutajal $name on see loendis „Minu salvestused”. Kustutamine eemaldab selle kõigi jaoks.';
  }

  @override
  String sharedDeleteTwo(String first, String second) {
    return 'Ka kasutajatel $first ja $second on see loendis „Minu salvestused”. Kustutamine eemaldab selle kõigi jaoks.';
  }

  @override
  String sharedDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Ka $count teisel kasutajal on see jaotises „Minu salvestised“. Kustutamine eemaldab selle kõigi jaoks.',
    );
    return '$_temp0';
  }

  @override
  String get sharedKeep => 'Hoidke';

  @override
  String get sharedCancelForEveryone => 'Tühista kõigi jaoks';

  @override
  String get sharedDeleteForEveryone => 'Kustuta kõigi jaoks';

  @override
  String get sharedSeriesChange =>
      'Ka teised kasutajad salvestavad seda sarja. Muudatused kehtivad kõigile.';

  @override
  String get sharedKeepAsIs => 'Jäta muutmata';

  @override
  String get sharedChangeForEveryone => 'Muuda kõigi jaoks';

  @override
  String get showOriginalTitle => 'Kuva originaalpealkiri';

  @override
  String get showOriginalTitleDetailsDescription =>
      'Kuva üksikasjade lehtedel originaalpealkiri, kui see erineb lokaliseeritud pealkirjast';

  @override
  String get showOriginalTitleLibraryDescription =>
      'Kuva teegi üksustel originaalpealkiri, kui see erineb lokaliseeritud pealkirjast';

  @override
  String get originalTitleModeOff => 'Väljas';

  @override
  String get originalTitleModeReplace => 'Kuva originaalpealkiri';

  @override
  String get originalTitleModeSubtitle => 'Kuva alapealkirjana';

  @override
  String get originalTitleModeParentheses => 'Kuva sulgudes';

  @override
  String get readerLayoutSingle => 'Üks leht';

  @override
  String get readerLayoutTwoPage => 'Kaks lehte';

  @override
  String get readerLayoutVertical => 'Vertikaalne';

  @override
  String get readerRightToLeft => 'Paremalt vasakule (manga)';

  @override
  String get readerLeftToRight => 'Vasakult paremale';

  @override
  String get readerThumbnails => 'Pisipildid';

  @override
  String get readerHighlight => 'Tõsta esile';

  @override
  String get readerHighlightSaved => 'Esiletõste salvestatud';

  @override
  String get readerTextSelected => 'Tekst valitud';

  @override
  String get readerSearchInDocument => 'Otsi dokumendist';

  @override
  String get readerContents => 'Sisu';

  @override
  String get readerHighlights => 'Esiletõsted';

  @override
  String get readerNoHighlights => 'Esiletõsteid pole veel';

  @override
  String get readerSettings => 'Lugemisseaded';

  @override
  String get readerThemeOriginal => 'Originaal';

  @override
  String get readerThemePaper => 'Paber';

  @override
  String get readerThemeQuiet => 'Rahulik';

  @override
  String get readerThemeCalm => 'Rahulik';

  @override
  String get readerThemeNight => 'Öö';

  @override
  String get readerFontSystem => 'Süsteem';

  @override
  String get readerFontSerif => 'Seriifidega';

  @override
  String get readerFontSans => 'Seriifideta';

  @override
  String get readerFontMono => 'Mono';

  @override
  String get readerJustify => 'Rööpjoondus';

  @override
  String get readerBold => 'Paks kiri';

  @override
  String get readerScroll => 'Kerimine';

  @override
  String get readerInvertColors => 'Pööra värvid ümber';

  @override
  String get readerMarkRead => 'Märgi loetuks';

  @override
  String get readerReload => 'Laadi uuesti';

  @override
  String get readerFontBook => 'Raamat';

  @override
  String get readerLinkFailed => 'Seda linki ei saanud avada';

  @override
  String get readerFitPage => 'Mahuta leht';

  @override
  String get readerFitWidth => 'Mahuta laius';

  @override
  String get readerFitHeight => 'Mahuta kõrgus';

  @override
  String get readerZoom => 'Suumi';

  @override
  String get readerReadNextIssue => 'Loe järgmist numbrit';

  @override
  String get readerPdfWrongPassword => 'See parool ei ava seda PDF-i';

  @override
  String get shufflePickBadge => 'AITA VALIDA';

  @override
  String shufflePickProgress(int current, int total) {
    return 'Küsimus $current / $total';
  }

  @override
  String shufflePickProgressShort(int current, int total) {
    return '$current / $total';
  }

  @override
  String get shufflePickYourAnswers => 'SINU VASTUSED';

  @override
  String get shufflePickChange => 'Muuda';

  @override
  String shufflePickQuestionCaption(int number) {
    return 'KÜSIMUS $number';
  }

  @override
  String get shufflePickTypeTitle => 'Film või sari?';

  @override
  String get shufflePickTypeSub => 'Vali üks või jäta valik lahtiseks.';

  @override
  String get shufflePickMovie => 'Film';

  @override
  String get shufflePickShow => 'Sari';

  @override
  String get shufflePickEither => 'Ükskõik kumb';

  @override
  String get shufflePickAnythingGoes => 'Kõik sobib';

  @override
  String get shufflePickMovieOrShow => 'Film või sari';

  @override
  String shufflePickMovieCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString filmi',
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
      other: '$countString sarja',
      one: '1 sari',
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
      other: '$countString teost',
      one: '1 teos',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickLibraryTitle => 'Milline teek?';

  @override
  String get shufflePickLibrarySubMovies =>
      'Kuvatakse ainult filme sisaldavad teegid.';

  @override
  String get shufflePickLibrarySubShows =>
      'Kuvatakse ainult sarju sisaldavad teegid.';

  @override
  String get shufflePickLibrarySubBoth =>
      'Kuvatakse ainult filme või sarju sisaldavad teegid.';

  @override
  String get shufflePickAllLibraries => 'Kõik teegid';

  @override
  String get shufflePickGenreTitle => 'Mõni kindel žanr?';

  @override
  String get shufflePickGenreSub => 'Vali üks või jäta see lahtiseks.';

  @override
  String get shufflePickAnyGenre => 'Kõik žanrid';

  @override
  String get shufflePickTimeTitle => 'Kui palju aega sul on?';

  @override
  String get shufflePickTimeSub => 'Valime ainult sobiva pikkusega filmid.';

  @override
  String get shufflePickTimeShort => 'Alla 90 minuti';

  @override
  String get shufflePickTimeShortHint => 'Midagi kiiret';

  @override
  String get shufflePickTimeNormal => 'Umbes 2 tundi';

  @override
  String get shufflePickTimeNormalHint => 'Tavaline filmiõhtu';

  @override
  String get shufflePickTimeLong => 'Eepiline film';

  @override
  String get shufflePickTimeLongHint => 'Pikad filmid sobivad';

  @override
  String get shufflePickDoesntMatter => 'Pole vahet';

  @override
  String get shufflePickAnyLength => 'Ükskõik kui pikk';

  @override
  String get shufflePickSeenTitle => 'Kas oled seda varem näinud?';

  @override
  String get shufflePickSeenSub =>
      'Vali midagi uut või pöördu tagasi vana lemmiku juurde.';

  @override
  String get shufflePickSomethingNew => 'Midagi uut';

  @override
  String get shufflePickSomethingNewHint => 'Pole veel vaadanud';

  @override
  String get shufflePickRewatch => 'Kordusvaatamine';

  @override
  String get shufflePickRewatchHint => 'Vana lemmik';

  @override
  String get shufflePickSeenOrNot => 'Vaadatud või vaatamata';

  @override
  String get shufflePickProgressTitle => 'Midagi uut või jätkad vaatamist?';

  @override
  String get shufflePickProgressSub =>
      'Alusta uut sarja või jätka pooleliolevat.';

  @override
  String get shufflePickStartNew => 'Alusta midagi uut';

  @override
  String get shufflePickStartNewHint => 'Sarjad, mida pole veel alustanud';

  @override
  String get shufflePickKeepWatching => 'Jätka vaatamist';

  @override
  String get shufflePickKeepWatchingHint => 'Jätka sealt, kus pooleli jäid';

  @override
  String get shufflePickNewOrStarted => 'Uus või pooleli';

  @override
  String get shufflePickSurprise => 'Üllata mind';

  @override
  String get shufflePickPicked => 'SULLE VALITUD';

  @override
  String get shufflePickClosest => 'LÄHIM VASTE';

  @override
  String shufflePickRelaxed(int count, String answers) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Ükski tulemus ei sobinud kõigi vastustega, seega jätab see soovitus sinu vastused ($answers) kõrvale.',
      one:
          'Ükski tulemus ei sobinud kõigi vastustega, seega jätab see soovitus sinu vastuse ($answers) kõrvale.',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickRelaxSeen => 'vaadatud või vaatamata';

  @override
  String get shufflePickRelaxProgress => 'uus või pooleli';

  @override
  String get shufflePickRelaxTime => 'kestus';

  @override
  String get shufflePickRelaxGenre => 'žanr';

  @override
  String get shufflePickRelaxLibrary => 'teek';

  @override
  String shufflePickAnd(String first, String second) {
    return '$first ja $second';
  }

  @override
  String get shufflePickMoreInfo => 'Rohkem infot';

  @override
  String get shufflePickNotThisOne => 'Mitte see';

  @override
  String get shufflePickShuffleAgain => 'Uus juhuslik valik';

  @override
  String get shufflePickStartOver => 'Alusta uuesti';

  @override
  String shufflePickCount(int current, int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'Valik $current (kokku $totalString vastet)',
      one: 'Valik $current (kokku 1 vaste)',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickAlsoFits => 'SOBIB KA';

  @override
  String get shufflePickInProgress => 'Pooleli';

  @override
  String get shufflePickNothing => 'Pole millegi vahel valida';

  @override
  String get shufflePickLoadFailed => 'Serverist laadimine ebaõnnestus.';

  @override
  String get subtitleSyncTitle => 'Sünkrooni heliga';

  @override
  String get subtitleSyncAction => 'Sünkrooni';

  @override
  String get subtitleSyncReset => 'Lähtesta ajastus';

  @override
  String get subtitleSyncOriginalTiming => 'Algne ajastus';

  @override
  String get subtitleSyncHint =>
      'Server kuulab heli ja nihutab subtiitrid paika. Pika video puhul võib see võtta paar minutit.';

  @override
  String get subtitleSyncQueued => 'Serveri ootel';

  @override
  String get subtitleSyncAnalyzing => 'Heli kuulamine';

  @override
  String get subtitleSyncMatching => 'Subtiitrite sobitamine';

  @override
  String get subtitleSyncAlreadySynced =>
      'Subtiitrid on heliga juba sünkroonis.';

  @override
  String get subtitleSyncNoMatch =>
      'Need subtiitrid ei sobi heliga. Tõenäoliselt on need mõeldud teisele versioonile.';

  @override
  String get subtitleSyncNoAudio => 'Server ei saa selle video heli lugeda.';

  @override
  String get subtitleSyncUnavailable =>
      'Server ei saa praegu subtiitreid sünkroonida. Proovi hiljem uuesti.';

  @override
  String get subtitleSyncChanged =>
      'Subtiitrid muutusid sünkroonimise ajal. Proovi uuesti.';

  @override
  String get subtitleSyncFailed => 'Subtiitreid ei õnnestunud sünkroonida.';

  @override
  String get subtitleSyncResetDone => 'Algne ajastus taastati.';

  @override
  String get subtitleSyncError =>
      'Serveri subtiitrite sünkroonimisega ei õnnestunud ühendust luua.';

  @override
  String get subtitleSyncForbidden =>
      'See konto ei saa subtiitreid sünkroonida.';

  @override
  String subtitleSyncSynced(String offset) {
    return 'Sünkroonitud ($offset)';
  }

  @override
  String get subtitleSyncStillRunning =>
      'Server sünkroonib endiselt. Uus ajastus rakendub järgmisel subtiitrite laadimisel.';

  @override
  String get favoriteMoviesRow => 'Lemmikfilmid';

  @override
  String get favoriteSeriesRow => 'Lemmiksarjad';

  @override
  String get favoriteEpisodesRow => 'Lemmikepisoodid';

  @override
  String get favoritePeopleRow => 'Lemmikinimesed';

  @override
  String get favoriteArtistsRow => 'Lemmikesitajad';

  @override
  String get favoriteMusicVideosRow => 'Lemmikmuusikavideod';

  @override
  String get favoriteAlbumsRow => 'Lemmikalbumid';

  @override
  String get favoriteSongsRow => 'Lemmiklood';

  @override
  String get imdbListsTitle => 'IMDb loendid';

  @override
  String get imdbListsSubtitle => 'Sordi IMDb edetabeli ridu.';

  @override
  String get tmdbListsTitle => 'TMDB loendid';

  @override
  String get tmdbListsSubtitle => 'Sordi TMDB edetabeli ridu.';

  @override
  String get tmdbListsNeedsKey =>
      'Selle funktsiooni kasutamiseks peab Moonbase\'i seadetes olema määratud TMDB API-võti.';

  @override
  String get seerrRowsTitle => 'Seerri read';

  @override
  String get seerrRowsSubtitle => 'Seadista Seerri avastamisread.';

  @override
  String get customRowsTitle => 'Kohandatud read';

  @override
  String get customRowsSubtitle =>
      'EDASIJÕUDNUTELE: seadista kohandatud avalehe ridu erinevatest allikatest.';

  @override
  String get mediaTypeBadgesTitle => 'Meediatüübi märgid';

  @override
  String get mediaTypeBadgesSubtitle =>
      'Kuva avalehe väliste ridade kaartidel silte FILM / SARI';

  @override
  String get refreshCustomRowsTitle => 'Värskenda kohandatud ridu';

  @override
  String get refreshCustomRowsSubtitle =>
      'Käivita kohandatud ridade vahemälude täielik värskendamine.';

  @override
  String get refreshCustomRowsProgressTitle =>
      'Kohandatud ridade värskendamine';

  @override
  String get refreshCustomRowsProgressBody =>
      'Kohandatud ridade ja nende vahemälude värskendamine...';

  @override
  String get refreshCustomRowsDone => 'Kohandatud read on värskendatud.';

  @override
  String refreshCustomRowsFailed(String detail) {
    return 'Kohandatud ridade värskendamine ebaõnnestus: $detail';
  }

  @override
  String get rewatchRowTitle => 'Vaata uuesti';

  @override
  String get displayRewatchRow => 'Kuva kordusvaatamise rida';

  @override
  String get displayRewatchRowSubtitle =>
      'Kuva avalehe jaotistes uuesti vaatamise rida.';

  @override
  String get rewatchSortDescription => 'Vali lõpetatud üksuste sortimismeetod';

  @override
  String get rewatchSortRecentlyWatched => 'Hiljuti vaadatud';

  @override
  String get rewatchSortRandom => 'Juhuslik';

  @override
  String get rewatchIncludeMovies => 'Kaasa filmid';

  @override
  String get rewatchIncludeMoviesSubtitle =>
      'Kuva uuesti vaatamise reas vaadatud filmid';

  @override
  String get rewatchIncludeShows => 'Kaasa sarjad';

  @override
  String get rewatchIncludeShowsSubtitle =>
      'Kuva uuesti vaatamise reas vaadatud sarjad';

  @override
  String get rewatchIncludeCollections => 'Kaasa kogud';

  @override
  String get rewatchIncludeCollectionsSubtitle =>
      'Kuva uuesti vaatamise reas vaadatud kogud';

  @override
  String get homeRowKindCollections => 'Kogude rida';

  @override
  String homeRowKindCollectionsFrom(String server) {
    return 'Kogude rida serverist $server';
  }

  @override
  String get homeRowKindGenres => 'Žanrite rida';

  @override
  String get homeRowKindPlaylists => 'Esitusloendite rida';

  @override
  String get homeRowKindAudio => 'Helirida';

  @override
  String get stillWatchingPromptDescription =>
      'Küsi, kas jätkata vaatamist pärast X järjestikust episoodi.';

  @override
  String get audioRedetectTitle => 'Tuvasta uuesti ja rakenda soovitused';

  @override
  String get audioRedetectSubtitle =>
      'Tuvasta heli uuesti ja lähtesta soovitatud seadetele.';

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
