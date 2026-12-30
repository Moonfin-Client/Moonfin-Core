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
  String get animeMarkerFiller => 'Vulepisode';

  @override
  String get animeMarkerMixed => 'Gemeng';

  @override
  String get animeMarkerAnimeCanon => 'Anime-kanon';

  @override
  String get animeMarkerMangaCanon => 'Manga-kanon';

  @override
  String get animeMarkerSubbed => 'Met onderskrifte';

  @override
  String get animeMarkerDubbed => 'Oorgeklank';

  @override
  String get animeMarkerSubbedAndDubbed => 'Onderskrifte/Oorgeklank';

  @override
  String get animeMarkerSubbedShort => 'Onderskrif';

  @override
  String get animeMarkerDubbedShort => 'Oorklank';

  @override
  String get animeMarkerSubbedAndDubbedShort => 'Onderskrif/Oorklank';

  @override
  String get animeMarkerPending => 'Hangende';

  @override
  String get animeMarkerRecap => 'Terugblik';

  @override
  String get interfaceLanguage => 'Koppelvlaktaal';

  @override
  String get systemLanguageDefault => 'Stelselverstek';

  @override
  String get signIn => 'Meld aan';

  @override
  String get signingIn => 'Meld tans aan...';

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
      'Of skandeer dit met \'n foon wat by jou bediener aangemeld is';

  @override
  String get quickConnectTapOrScanHint =>
      'Tik om in jou blaaier goed te keur, of skandeer dit met \'n ander toestel';

  @override
  String get timesUpTitle => 'Tyd is om';

  @override
  String get timesUpMessage => 'Hierdie rekening is tans nie beskikbaar nie.';

  @override
  String timesUpMessageNamed(String name) {
    return '$name se rekening is tans nie beskikbaar nie.';
  }

  @override
  String timesUpBackIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Terug oor $minutes minute',
      one: 'Terug oor 1 minuut',
    );
    return '$_temp0';
  }

  @override
  String timesUpResumesToday(String time) {
    return 'Jy kan dit weer vandag om $time gebruik.';
  }

  @override
  String timesUpResumesTomorrow(String time) {
    return 'Jy kan dit weer môre om $time gebruik.';
  }

  @override
  String timesUpResumesOn(String day, String time) {
    return 'Jy kan dit weer op $day om $time gebruik.';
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
      'Hierdie rekening kan nie tans aanmeld nie. Dit is dalk buite sy toegelate ure, gesluit of gedeaktiveer. Probeer later weer of vra \'n administrateur.';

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
  String get signedInOnThisDevice => 'Aangemeld op hierdie toestel';

  @override
  String get pinRequired => 'PIN vereis';

  @override
  String get passwordRequired => 'Wagwoord vereis';

  @override
  String continueAsUser(String name) {
    return 'Gaan voort as $name';
  }

  @override
  String switchToUser(String name) {
    return 'Skakel oor na $name';
  }

  @override
  String signedInAsOnServer(String user, String server) {
    return 'Aangemeld as $user op $server';
  }

  @override
  String get accountActive => 'Aktief';

  @override
  String get profilePictureChange => 'Verander prent';

  @override
  String get profilePictureRemove => 'Verwyder prent';

  @override
  String get profilePictureEditHint => 'Verander profielprent';

  @override
  String profilePictureUnsupported(String server) {
    return 'Hierdie prent kan nie as \'n profielprent op $server gebruik word nie';
  }

  @override
  String get profilePictureFailed => 'Kon nie die profielfoto opdateer nie';

  @override
  String get avatarPickerTitle => 'Kies \'n avatar';

  @override
  String get avatarPickerSubtitle =>
      'Dit word jou profielprent op hierdie bediener.';

  @override
  String get avatarPickerPeople => 'Mense';

  @override
  String get avatarPickerAnimals => 'Diere';

  @override
  String get avatarPickerUse => 'Gebruik hierdie avatar';

  @override
  String get avatarPickerUpdated => 'Profielfoto opgedateer';

  @override
  String get avatarPickerUploadPhoto => 'Laai \'n foto op';

  @override
  String get avatarPickerNow => 'Nou';

  @override
  String get avatarPickerNew => 'Nuut';

  @override
  String get avatarPickerYourPicture => 'Jou huidige foto';

  @override
  String get avatarPickerKeepCurrent => 'Behou jou huidige foto';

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
    return 'Word vir musiek, boeke en afspeellyste gebruik terwyl $themeName se uitleg aan is';
  }

  @override
  String get detailScreenStyleMoonfin => 'Klassiek';

  @override
  String get detailScreenStyleModern => 'Modern';

  @override
  String get detailScreenStyleSpotlight => 'Kollig';

  @override
  String get spotlightMoreActions => 'Meer aksies';

  @override
  String get spotlightCastCrewStudios =>
      'Rolverdeling, produksiespan en ateljees';

  @override
  String get spotlightChaptersExtras => 'Hoofstukke en ekstras';

  @override
  String get spotlightFileDetails => 'Lêerbesonderhede';

  @override
  String get spotlightSimilarRecommendations => 'Soortgelyk en aanbevelings';

  @override
  String get spotlightSeasonsEpisodes => 'Seisoene en episodes';

  @override
  String get spotlightMoreEpisodes => 'Meer episodes';

  @override
  String get spotlightFilmography => 'Filmografie';

  @override
  String get spotlightCollectionsCard => 'Versamelings';

  @override
  String get spotlightPlaylistOrder => 'Afspeellysvolgorde';

  @override
  String get spotlightMoviesAndShows => 'Rolprente en reekse';

  @override
  String get spotlightSimilarSeerr => 'Soortgelyk (Seerr)';

  @override
  String get spotlightRecommendationsSeerr => 'Aanbevelings (Seerr)';

  @override
  String spotlightPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mense',
      one: '1 persoon',
    );
    return '$_temp0';
  }

  @override
  String spotlightFactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count feite',
      one: '1 feit',
    );
    return '$_temp0';
  }

  @override
  String spotlightTagsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count merkers',
      one: '1 merker',
    );
    return '$_temp0';
  }

  @override
  String spotlightStudiosCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ateljees',
      one: '1 ateljee',
    );
    return '$_temp0';
  }

  @override
  String spotlightChaptersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hoofstukke',
      one: '1 hoofstuk',
    );
    return '$_temp0';
  }

  @override
  String spotlightExtrasCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ekstras',
      one: '1 ekstra',
    );
    return '$_temp0';
  }

  @override
  String spotlightSeasonsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count seisoene',
      one: '1 seisoen',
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
      other: '$count rolprente',
      one: '1 rolprent',
    );
    return '$_temp0';
  }

  @override
  String spotlightShowsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reekse',
      one: '1 reeks',
    );
    return '$_temp0';
  }

  @override
  String spotlightTracksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count snitte',
      one: '1 snit',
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
      other: '$count versamelings',
      one: '1 versameling',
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
  String get detailScreenStyleMinimalist => 'Minimalisties';

  @override
  String get detailScreenStyleStage => 'Verhoog';

  @override
  String get detailScreenStylePremiere => 'Première';

  @override
  String get detailScreenStyleQuickLook => 'Vinnige oorsig';

  @override
  String get detailScreenStyleFrost => 'Matglas';

  @override
  String get detailScreenStyleMarquee => 'Marquee';

  @override
  String get quickLookOpenFullPage => 'Maak volledige bladsy oop';

  @override
  String get quickLookBackToClose => 'Terug om te sluit';

  @override
  String quickLookSeasonPlayed(int played, int total) {
    return '$played van $total';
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
  String get detailShowFullDate => 'Wys volledige datum';

  @override
  String get detailShowFullDateSubtitle =>
      'Wys die volledige vrystellings- of uitsaaidatum in plaas van net die jaar op besonderhedebladsye';

  @override
  String get recommendationSystem => 'Aanbevelingstelsel';

  @override
  String get recommendationSystemSubtitle =>
      'Gebruik die Moonfin Recommends-algoritme vir jou plaaslike biblioteek of TMDb se aanlyn ooreenkomsmetrieke. Let wel: aanlyn aanbevelings vereis Seerr-integrasie.';

  @override
  String get recommendationSystemMoonfin => 'Moonfin Recommends';

  @override
  String get recommendationSystemJellyfin => 'Bediener beveel aan';

  @override
  String get recommendationSystemTmdb => 'TMDb-ooreenkoms';

  @override
  String get recommendationSystemHybrid => 'Hibried';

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
  String get appIcon => 'Toep-ikoon';

  @override
  String get appIconClassic => 'Klassiek';

  @override
  String get appIconDeepSea => 'Diepsee';

  @override
  String get appIconPearl => 'Pêrel';

  @override
  String get appIconAurora => 'Aurora';

  @override
  String get appIconDusk => 'Skemer';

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
  String get appIconBlossom => 'Bloeisel';

  @override
  String get appIconStarlight => 'Sterlig';

  @override
  String get appIconAndroidCloses =>
      'Moonfin sal sluit om sy ikoon te verander. Maak dit weer met die nuwe ikoon oop.';

  @override
  String get interfaceStyleAutomatic => 'Outomaties';

  @override
  String get interfaceStyleApple => 'Apple';

  @override
  String get interfaceStyleMaterial => 'Material';

  @override
  String get interfaceLayout => 'Koppelvlakuitleg';

  @override
  String get interfaceLayoutSubtitle =>
      'Oorheers die bespeurde uitleg as hierdie toestel verkeerd herken word. Herbegin Moonfin sodat die veranderinge in werking tree.';

  @override
  String get interfaceLayoutAutomatic => 'Outomaties';

  @override
  String get interfaceLayoutTv => 'TV';

  @override
  String get interfaceLayoutDesktop => 'Rekenaar';

  @override
  String get interfaceLayoutPhone => 'Foon';

  @override
  String get glassQuality => 'Glaskwaliteit';

  @override
  String get oledMode => 'OLED-modus';

  @override
  String get oledModeSubtitle =>
      'Verdiep swarttone en verryk kunswerk. Beste op OLED-skerms.';

  @override
  String get oledModeSubtle => 'Subtiel';

  @override
  String get oledModeVivid => 'Lewendig';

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
      'Outo meet hierdie toestel en skaal terug op toestelle met min geheue, sodat minder beelde in geheue gehou word en lokprente as stilbeelde bly. Tree ten volle in werking wanneer jy die toep weer oopmaak.';

  @override
  String get performanceModeAuto => 'Outo';

  @override
  String get performanceModeStandard => 'Standaard';

  @override
  String get performanceModeReduced => 'Verminderd';

  @override
  String get rendererMode => 'Weergewer';

  @override
  String get rendererModeSubtitle =>
      'Outo gebruik Impeller op toestelle waarvan die grafika dit vlot hanteer, en Skia op alle ander. Kies Skia as animasies of video verkeerd lyk. Tree in werking wanneer jy die toep weer oopmaak.';

  @override
  String get rendererModeAuto => 'Outo';

  @override
  String get rendererModeSkia => 'Skia';

  @override
  String get trailerPreviewHeldBack =>
      'Af omdat Werkverrigting vir hierdie toestel op Verminder gestel is';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'Skakel tussen Moonfin en Neon Pulse sonder om die toepassing te herbegin';

  @override
  String get customThemeTitle => 'Pasgemaakte tema';

  @override
  String get customThemeSubtitle =>
      'Pasgemaakte temas verander visuele elemente regoor Moonfin. Kies een van hierdie opsies wat by jou styl pas.';

  @override
  String get keyboardStyle => 'Sleutelbordstyl';

  @override
  String get keyboardStyleDescription =>
      'Inheems gebruik jou TV se eie sleutelbord. Klassiek is die oorspronklike Moonfin-sleutelbord. Glas is \'n matglaspaneel met groter sleutels. Gedok vul die onderkant van die skerm en wys bo die sleutels wat jy tik.';

  @override
  String get keyboardStyleNative => 'Inheems';

  @override
  String get keyboardStyleClassic => 'Klassiek';

  @override
  String get keyboardStyleGlass => 'Glas';

  @override
  String get keyboardStyleDocked => 'Geanker';

  @override
  String get keyboardSpace => 'spasie';

  @override
  String get keyboardHoldForAccents => 'hou in vir aksente';

  @override
  String get keyboardClose => 'sluit';

  @override
  String get controller => 'Beheerder';

  @override
  String get gamepadNavigation => 'Beheerdernavigasie';

  @override
  String get gamepadNavigationDescription =>
      'Laat \'n gekoppelde spelbeheerder fokus beweeg en items kies';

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
  String get signInWithPlex => 'Meld aan met Plex';

  @override
  String get plexLinkInstructions =>
      'Gaan na plex.tv/link op enige toestel en voer hierdie kode in';

  @override
  String get plexOpenLink => 'Maak plex.tv/link oop';

  @override
  String get plexWaitingForApproval =>
      'Wag tans vir jou om die kode goed te keur...';

  @override
  String get plexSignInWithPassword => 'Meld aan met \'n wagwoord';

  @override
  String get plexVerificationCode => 'Verifikasiekode';

  @override
  String get plexNoServers =>
      'Geen Plex-bedieners op hierdie rekening gevind nie';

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
  String get gameOrientation => 'Speloriëntasie';

  @override
  String get gameOrientationSubtitle =>
      'Skermoriëntasie terwyl jy speletjies speel';

  @override
  String get landscape => 'Landskap';

  @override
  String get portrait => 'Portret';

  @override
  String get gameEmulatorSettings => 'Emulator-instellings';

  @override
  String get gameNoCoreOptions =>
      'Hierdie kern het geen verstelbare opsies nie.';

  @override
  String get gameHoldToOpenMenu => 'Hou in om die kieslys oop te maak';

  @override
  String get gameKeepPlaying => 'Speel verder';

  @override
  String get gameSaveAndExit => 'Stoor & verlaat';

  @override
  String get gameExitGame => 'Verlaat speletjie';

  @override
  String get gameSavingBeforeExit => 'Stoor tans…';

  @override
  String get gameSaveFailedStillPlaying =>
      'Kon nie spelstand stoor nie. Speel steeds verder.';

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
  String get seriesStatusUnreleased => 'Nog nie vrygestel nie';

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
  String get uiScaleGrandparents => 'Grootouers';

  @override
  String get uiScaleGreatGrandparents => 'Oorgrootouers';

  @override
  String get scrollDirection => 'Rolrigting';

  @override
  String get scrollDirectionVertical => 'Vertikaal';

  @override
  String get scrollDirectionHorizontal => 'Horisontaal';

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
  String get scrollToTop => 'Rol na bo';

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
  String get latestComics => 'Nuutste strokiesprente';

  @override
  String get comics => 'Strokiesprente';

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
  String get bookFormatComic => 'Strokiesprent';

  @override
  String get noBooksFound => 'Geen boeke vir hierdie skrywer gevind nie.';

  @override
  String get noBooksFoundDescription =>
      'Hierdie biblioteek bevat nog geen boeke, oudioboeke of strokiesprente nie.';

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
  String get additionalParts => 'Bykomende dele';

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
  String get finalizingDownload => 'Finaliseer tans…';

  @override
  String get queuedDownload => 'In waglys';

  @override
  String queuedMoreCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nog $count in die waglys',
      one: 'Nog 1 in die waglys',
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
  String get goToAlbumOrArtist => 'Gaan na album of kunstenaar';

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
    return 'Kon nie uitvee nie weens die volgende fout: $error';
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
  String get noOtherAudioTracks => 'Geen ander oudiosnitte nie';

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
  String get searchingSubtitles => 'Soek tans na onderskrifte…';

  @override
  String get fetchingSubtitles => 'Haal tans onderskrifte op';

  @override
  String get downloadingSubtitle => 'Laai tans onderskrif af…';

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
  String get downloadQualityHigh => 'Hoog';

  @override
  String get downloadQualityMedium => 'Medium';

  @override
  String get downloadQualityLow => 'Laag';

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
  String get downloadScopeTitle => 'Wat om af te laai';

  @override
  String get downloadAllEpisodes => 'Alle episodes';

  @override
  String get downloadUnwatchedEpisodes => 'Alle ongekykte episodes';

  @override
  String get downloadAllMovies => 'Alle rolprente';

  @override
  String get downloadUnwatchedMovies => 'Alle ongekykte rolprente';

  @override
  String get downloadAllItems => 'Alle items';

  @override
  String get downloadUnwatchedItems => 'Alle ongekykte items';

  @override
  String get downloadScopeLoading => 'Laai tans items...';

  @override
  String get downloadScopeLoadFailed => 'Kon nie items kry om af te laai nie';

  @override
  String downloadEstimateTotal(String size) {
    return '~$size totaal';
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
    return '$size totaal';
  }

  @override
  String downloadEstimateUnknownCount(int count) {
    return '$count onbekend';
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
  String get starring => 'HOOFROLLE';

  @override
  String get directors => 'REGISSEURS';

  @override
  String get writer => 'SKRYWER';

  @override
  String get writers => 'SKRYWERS';

  @override
  String get episodeDirector => 'Episoderegisseur';

  @override
  String episodeDirectorWithRole(String role) {
    return '$role (episoderegisseur)';
  }

  @override
  String get episodeWriter => 'Episodeskrywer';

  @override
  String episodeWriterWithRole(String role) {
    return '$role (episodeskrywer)';
  }

  @override
  String get guestStar => 'Gasster';

  @override
  String guestStarWithRole(String role) {
    return '$role (gasster)';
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
  String get shuffleAll => 'Skommel alles';

  @override
  String get shuffleAllMusic => 'Skommel alle musiek';

  @override
  String get carSignInPrompt => 'Meld op jou foon by Moonfin aan';

  @override
  String get carServerUnreachable => 'Kan nie jou bediener bereik nie';

  @override
  String get carListenNow => 'Luister nou';

  @override
  String get carRecentlyPlayed => 'Onlangs gespeel';

  @override
  String get carInstantMix => 'Kitsmengsel';

  @override
  String downloadsCount(int count) {
    return '$count aflaaie';
  }

  @override
  String get perfectMatch => 'Perfekte pasmaat';

  @override
  String get aiTranslated => 'KI-vertaal';

  @override
  String get machineTranslated => 'Masjienvertaal';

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
  String get playerQueue => 'Afspeelwaglys';

  @override
  String get playerPreviousQueueItem => 'Vorige item in waglys';

  @override
  String get playerNextQueueItem => 'Volgende item in waglys';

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
  String get unknownSize => 'Onbekende grootte';

  @override
  String get unknownCodec => 'Onbekende kodek';

  @override
  String get playbackInformation => 'Afspeel inligting';

  @override
  String get showMpvStats => 'Wys mpv-statistiek (Shift+I)';

  @override
  String get hideMpvStats => 'Versteek mpv-statistiek (Shift+I)';

  @override
  String get showPlaybackStats => 'Wys afspeelstatistiek';

  @override
  String get hidePlaybackStats => 'Versteek afspeelstatistiek';

  @override
  String get playbackStatsNetworkActivity => 'Netwerkaktiwiteit';

  @override
  String get playbackStatsBufferHealth => 'Bufferstatus';

  @override
  String get playbackStatsBufferMemory => 'Buffergeheue';

  @override
  String get playbackStatsRebuffers => 'Herbufferings';

  @override
  String get keyboardShortcutsTitle => 'Sleutelbordkortpaaie';

  @override
  String get keyboardShortcutsSubtitle =>
      'Sleutels vir die toep, videospeler en leser';

  @override
  String get keyboardShortcutsPlayerHint =>
      'Druk ? of F1 terwyl \'n video speel om hierdie lys te sien sonder om die speler te verlaat.';

  @override
  String get keyboardShortcutsSectionApp => 'Oral';

  @override
  String get keyboardShortcutsSectionAppScope => 'Op enige skerm';

  @override
  String get keyboardShortcutsSectionPlayer => 'Videospeler';

  @override
  String get keyboardShortcutsSectionPlayerScope =>
      'Terwyl \'n video oop is, speel of gepouseer is';

  @override
  String get keyboardShortcutsSectionReader => 'Boek- en strokiesprentleser';

  @override
  String get keyboardShortcutsSectionReaderScope =>
      'Terwyl jy \'n boek of strokiesprent lees';

  @override
  String get keyNameArrowKeys => 'Pyltjiesleutels';

  @override
  String get keyNameSpace => 'Spasie';

  @override
  String get keyNameEnter => 'Enter';

  @override
  String get keyNameEsc => 'Esc';

  @override
  String get keyNameBackspace => 'Terugvee';

  @override
  String get keyNameDelete => 'Skrap';

  @override
  String get keyNamePageUp => 'Page Up';

  @override
  String get keyNamePageDown => 'Page Down';

  @override
  String get keyNameHome => 'Tuis';

  @override
  String get keyNameEnd => 'Einde';

  @override
  String get keyNameShift => 'Shift';

  @override
  String get keyNameCtrl => 'Ctrl';

  @override
  String get keyNameAlt => 'Alt';

  @override
  String get keyNameScrollWheel => 'Rolwiel';

  @override
  String get shortcutMoveFocus => 'Beweeg tussen items';

  @override
  String get shortcutActivate => 'Maak die gekose item oop';

  @override
  String get shortcutGoBack => 'Gaan terug';

  @override
  String get shortcutToggleFullscreen => 'Volskerm aan of af';

  @override
  String get shortcutQuit => 'Sluit Moonfin af';

  @override
  String get shortcutPlayPause => 'Speel of onderbreek';

  @override
  String get shortcutShowControlsOrPlayPause =>
      'Wys kontroles, of speel/onderbreek as dit gewys word';

  @override
  String get shortcutSeekBack => 'Spoel terug (hou in vir groter spronge)';

  @override
  String get shortcutSeekForward =>
      'Spoel vorentoe (hou in vir groter spronge)';

  @override
  String get shortcutVolumeUp => 'Volume harder';

  @override
  String get shortcutVolumeDown => 'Volume sagter';

  @override
  String get shortcutMute => 'Demp of ontdemp';

  @override
  String get shortcutToggleSubtitles => 'Onderskrifte aan of af';

  @override
  String get shortcutSlower => 'Vertraag';

  @override
  String get shortcutFaster => 'Versnel';

  @override
  String get shortcutPlaybackInfo => 'Wys afspeelinligting';

  @override
  String get shortcutMpvStats => 'mpv-statistieke aan of af';

  @override
  String get shortcutRecropBlackBars => 'Hersny swart balke';

  @override
  String get shortcutLeaveFullscreenOrStop =>
      'Verlaat volskerm, of stop as dit nie volskerm is nie';

  @override
  String get shortcutHideControls => 'Versteek kontroles';

  @override
  String get shortcutStopPlayback => 'Stop afspeel';

  @override
  String get shortcutNextItem => 'Volgende item';

  @override
  String get shortcutPreviousItem => 'Vorige item';

  @override
  String get shortcutSkipSegment =>
      'Slaan intro of aftiteling oor wanneer dit wys';

  @override
  String get shortcutShowShortcuts => 'Wys hierdie lys';

  @override
  String get shortcutNextPage => 'Volgende bladsy';

  @override
  String get shortcutPreviousPage => 'Vorige bladsy';

  @override
  String get shortcutScrollPage => 'Rol die bladsy (e-boeke)';

  @override
  String get shortcutFirstPage => 'Eerste bladsy, of begin van hoofstuk';

  @override
  String get shortcutLastPage => 'Laaste bladsy, of einde van hoofstuk';

  @override
  String get shortcutZoom => 'Zoem in of uit (strokiesprente)';

  @override
  String get shortcutResetZoom => 'Stel zoem terug (strokiesprente)';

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
  String get videoRenderer => 'Videoweergewer';

  @override
  String get videoRendererDescription =>
      'Eie venster gee die gladste beweging en stuur HDR onaangetas na die skerm. Probeer \'n ander opsie as video nie reg werk nie.';

  @override
  String get videoRendererNativeWindow => 'Eie venster (aanbeveel)';

  @override
  String get videoRendererNativeHdrOnly => 'Eie venster slegs vir HDR';

  @override
  String get videoRendererInApp => 'In toepassing (verouderd)';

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
  String get bookReadingUnavailableTitle =>
      'Boeke kan nie op Apple TV gelees word nie';

  @override
  String get bookReadingUnavailableMessage =>
      'Maak dit op \'n foon, tablet of rekenaar in Moonfin oop om dit te lees. Oudioboeke speel steeds hier.';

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
  String get noProgramData => 'Geen programdata nie';

  @override
  String get liveBadge => 'LEEF';

  @override
  String get liveTvJumpToLive => 'Spring na regstreeks';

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
    return 'Volgende reeksopname: $dateTime';
  }

  @override
  String get noUpcomingSeriesRecording =>
      'Reeksopname is geskeduleer, maar die gids het geen komende episodes nie';

  @override
  String get seriesRecordingSkipsShowing =>
      'Die reeksopname sal hierdie uitsending oorslaan';

  @override
  String get seriesRecordingEpisodesQuestion =>
      'Watter episodes moet opgeneem word?';

  @override
  String get seriesRecordingAllEpisodes => 'Alle episodes';

  @override
  String get seriesRecordingAllEpisodesDescription =>
      'Elke uitsending, herhalings ingesluit';

  @override
  String get seriesRecordingNotRecordedEpisodes =>
      'Episodes wat nog nie opgeneem is nie';

  @override
  String get seriesRecordingNotRecordedEpisodesDescription =>
      'Slaan episodes oor wat reeds in jou biblioteek is en neem elke episode een keer op';

  @override
  String get seriesRecordingNewEpisodesOnly => 'Slegs nuwe episodes';

  @override
  String get seriesRecordingNewEpisodesOnlyDescription =>
      'Slegs eerste uitsendings, geen herhalings nie';

  @override
  String get seriesRecordingSettings => 'Reeksinstellings';

  @override
  String get seriesRecordingUpdated => 'Reeksopname opgedateer';

  @override
  String get failedToUpdateSeriesRecording =>
      'Kon nie reeksopname opdateer nie';

  @override
  String get recordCurrentEpisode => 'Neem hierdie episode op';

  @override
  String get recordCurrentProgram => 'Neem hierdie program op';

  @override
  String get cancelCurrentRecording => 'Kanselleer hierdie opname';

  @override
  String get cancelRecordingAction => 'Kanselleer opname';

  @override
  String get programSetToRecord => 'Program gestel om op te neem';

  @override
  String get recordingCancelled => 'Opname gekanselleer';

  @override
  String get unableToCreateRecording => 'Kan nie opname skep nie';

  @override
  String get recordSeries => 'Neem reeks op';

  @override
  String get seriesSetToRecord => 'Reeksopname geskeduleer';

  @override
  String get seriesRecordingCancelled => 'Reeksopname gekanselleer';

  @override
  String get unableToCreateSeriesRecording => 'Kon nie reeksopname skep nie';

  @override
  String get watch => 'Kyk';

  @override
  String get watchChannelLive => 'Kyk kanaal regstreeks';

  @override
  String get liveTvWatchFromStart => 'Kyk van die begin af';

  @override
  String get liveTvRecordingFromStartPrompt =>
      'Hierdie program word tans opgeneem, dus kan jy dit van voor af kyk.';

  @override
  String get close => 'Maak toe';

  @override
  String failedToPlayChannel(String name) {
    return 'Kon nie $name speel nie';
  }

  @override
  String get playbackStreamLost =>
      'Afspeel het gestop en kon nie herstel word nie.';

  @override
  String get playbackVideoUnsupported =>
      'Hierdie toestel kan nie dié videoformaat speel nie. Probeer \'n eksterne speler.';

  @override
  String liveReconnecting(int attempt, int total) {
    return 'Koppel tans weer… ($attempt van $total)';
  }

  @override
  String playerMatchingDisplayRate(String fps) {
    return 'Pas tans skerm by $fps fps aan…';
  }

  @override
  String get playerLoadingStream => 'Laai tans stroom...';

  @override
  String get playerStoppingPrevious => 'Stop tans vorige afspeel...';

  @override
  String get playerRestoringPosition => 'Herstel tans posisie...';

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
    return 'Soek nog in $sources';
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
  String get activeDownloads => 'Aktiewe aflaaie';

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
  String get savedMediaSelectItems => 'Kies items';

  @override
  String get savedMediaNoDownloads => 'Nog niks gestoor nie';

  @override
  String get savedMediaNoDownloadsDetail =>
      'Aflaaie wat jy begin, verskyn hier en speel sonder \'n verbinding.';

  @override
  String get savedMediaNoActiveDownloads => 'Niks laai tans af nie';

  @override
  String get savedMediaNoResults => 'Geen aflaaie pas by daardie soektog nie';

  @override
  String get savedMediaPlayFromStart => 'Speel van voor af';

  @override
  String get savedMediaGoToDetails => 'Gaan na besonderhede';

  @override
  String get savedMediaDeleteDownload => 'Vee aflaai uit';

  @override
  String savedMediaDeleteSeason(String season) {
    return 'Vee $season uit';
  }

  @override
  String savedMediaDeleteEpisodes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Skrap $count episodes',
      one: 'Skrap 1 episode',
    );
    return '$_temp0';
  }

  @override
  String get savedMediaOpenShow => 'Maak reeks oop';

  @override
  String get savedMediaPlayNextUnwatched => 'Speel volgende ongekykte episode';

  @override
  String get savedMediaRead => 'Lees';

  @override
  String get savedMediaCancelDownload => 'Kanselleer aflaai';

  @override
  String get sortBySize => 'Grootte';

  @override
  String get sortByName => 'Naam';

  @override
  String get sortByDateAdded => 'Datum bygevoeg';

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
  String get settingsSearchHint => 'Soek instellings';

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
  String get focusColorThemeDefault => 'Temaverstek';

  @override
  String get watchedIndicators => 'Gekyk aanwysers';

  @override
  String get showPosterLabels => 'Plakkaat-etikette';

  @override
  String get showPosterLabelsSubtitle =>
      'Wys etikette op plakkate, soos 4K of HDR.';

  @override
  String get always => 'Altyd';

  @override
  String get mixedRowsOnly => 'Slegs gemengde rye';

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
  String get loadingAnimation => 'Laai-animasie';

  @override
  String get loadingAnimationDescription =>
      'Pas die laai-animasies aan wat regdeur Moonfin gebruik word';

  @override
  String get loadingAnimationConfiguration => 'Opstelling van laai-animasie';

  @override
  String get loadingAnimationImage => 'Beeld';

  @override
  String get loadingAnimationImageMoonfinLogo => 'Moonfin-logo';

  @override
  String get loadingAnimationImageSpinner => 'Draaier';

  @override
  String get loadingAnimationImageRunner => 'Hardloper';

  @override
  String get loadingAnimationImageMoonPhases => 'Maanfases';

  @override
  String get loadingAnimationImageMoonfinPhases => 'Moonfin-fases';

  @override
  String get loadingAnimationImageNeonfinPhases => 'Neonfin-fases';

  @override
  String get loadingAnimationSize => 'Animasiegrootte';

  @override
  String get loadingAnimationSizeThumbnail => 'Kleinkiekie';

  @override
  String get loadingAnimationSizeSmall => 'Klein';

  @override
  String get loadingAnimationSizeMedium => 'Medium';

  @override
  String get loadingAnimationSizeLarge => 'Groot';

  @override
  String get loadingAnimationPosition => 'Animasieposisie';

  @override
  String get loadingAnimationPositionTopLeft => 'Bo-links';

  @override
  String get loadingAnimationPositionTopCenter => 'Bo-middel';

  @override
  String get loadingAnimationPositionTopRight => 'Bo-regs';

  @override
  String get loadingAnimationPositionMiddleLeft => 'Middel-links';

  @override
  String get loadingAnimationPositionMiddle => 'Middel';

  @override
  String get loadingAnimationPositionMiddleRight => 'Middel-regs';

  @override
  String get loadingAnimationPositionBottomLeft => 'Onder-links';

  @override
  String get loadingAnimationPositionBottomCenter => 'Onder-middel';

  @override
  String get loadingAnimationPositionBottomRight => 'Onder-regs';

  @override
  String get loadingAnimationPositionBouncing => 'Bonsend';

  @override
  String get loadingAnimationSpeed => 'Animasiespoed';

  @override
  String get loadingAnimationSpeedSlow => 'Stadig';

  @override
  String get loadingAnimationSpeedModerate => 'Matig';

  @override
  String get loadingAnimationSpeedFast => 'Vinnig';

  @override
  String get loadingAnimationSpeedUltra => 'Ultra';

  @override
  String get showLoadingAnimationText => 'Wys teks';

  @override
  String get loadingAnimationPreview => 'Voorskou';

  @override
  String get snow => 'Sneeu';

  @override
  String get fireworks => 'Vuurwerke';

  @override
  String get confetti => 'Konfetti';

  @override
  String get fallingLeaves => 'Vallende blare';

  @override
  String get seasonalChristmas => 'Kersfees';

  @override
  String get seasonalPetals => 'Lenteblomblare';

  @override
  String get seasonalFireflies => 'Vuurvliegies';

  @override
  String get seasonalHalloween => 'Halloween';

  @override
  String get seasonalDensity => 'Digtheid';

  @override
  String get seasonalDensityLight => 'Lig';

  @override
  String get seasonalDensityNormal => 'Normaal';

  @override
  String get seasonalDensityHeavy => 'Swaar';

  @override
  String get seasonalFollower => 'Fokusvolger';

  @override
  String get seasonalFollowerDescription =>
      '\'n Feesdagsimbool, soos Halloween se planchette, volg wat jy op Tuis kies';

  @override
  String get seasonalFollowerPointerDescription =>
      '\'n Feesdagfiguur, soos Halloween se planchette, vervang die muiswyser op Tuis';

  @override
  String get seasonalRow => 'Seisoenale ry';

  @override
  String get seasonalRowDescription =>
      'Wys \'n ry vakansierolprente uit jou biblioteek, met Seerr-voorstelle wanneer beskikbaar.';

  @override
  String get seasonalRowSubtitle => 'Seisoenaal';

  @override
  String get seasonalRowCountry => 'Land';

  @override
  String get seasonalRowCountryAuto => 'Outomaties';

  @override
  String get countryUnitedStates => 'Verenigde State';

  @override
  String get countryCanada => 'Kanada';

  @override
  String get seasonalRowCountryOther => 'Ander';

  @override
  String get seasonalRowHolidays => 'Vakansiedae';

  @override
  String get seasonalRowHolidaysHint =>
      'Ontmerk \'n vakansiedag om sy ry te versteek.';

  @override
  String get seasonalRowAllYear => 'Wys die hele jaar';

  @override
  String get seasonalRowAllYearDescription =>
      'Wys ook \'n vakansiedagry buite die vakansiedatums, elke dag \'n ander gemerkte vakansiedag.';

  @override
  String get holidayNewYear => 'Nuwejaar';

  @override
  String get holidayValentines => 'Valentynsdag';

  @override
  String get holidayEaster => 'Paasfees';

  @override
  String get holidayPride => 'Pride';

  @override
  String get holidayHalloween => 'Halloween';

  @override
  String get holidayThanksgiving => 'Danksegging';

  @override
  String get holidayChristmas => 'Kersrolprente';

  @override
  String get holidayLunarNewYear => 'Maan-Nuwejaar';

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
  String get detailsBackgroundOpacity => 'Agtergrond-ondeursigtigheid';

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
  String get cropBlackBars => 'Sny swart balke af';

  @override
  String get settingsCropBlackBarsDescription =>
      'Bespeur geënkodeerde swart balke nadat afspeel begin, sny dit af en vul dan die skerm. Hersny vanaf die speler se zoemknoppie.';

  @override
  String get cropBlackBarsRecropInterval => 'Hersny-interval';

  @override
  String get cropBlackBarsOnce => 'Een keer aan die begin';

  @override
  String get cropBlackBarsEverySecond => 'Elke sekonde';

  @override
  String get settingsCropBlackBarsIntervalDescription =>
      'Volg veranderings in aspekverhouding tydens afspeel.';

  @override
  String get playerRecroppingBlackBars => 'Sny tans swart balke weer af';

  @override
  String get playerBlackBarsCropped => 'Swart balke afgesny';

  @override
  String get playerNoBlackBarsFound => 'Geen swart balke gevind nie';

  @override
  String get playerBlackBarsNotDetected =>
      'Kon nie swart balke bespeur nie. Probeer weer in \'n helderder toneel';

  @override
  String get stretch => 'Strek';

  @override
  String get refreshRateSwitching => 'Verfriskoerswisseling';

  @override
  String get disabled => 'Gedeaktiveer';

  @override
  String get manual => 'Handmatig';

  @override
  String get autoDetect => 'Bespeur outomaties';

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
  String get trickplayDisplayStyleSingle => 'Enkelduimnael';

  @override
  String get trickplayDisplayStyleStrip => 'Filmstrook';

  @override
  String get trickplayModeFull => 'Volskerm';

  @override
  String get trickplaySettingsPreviewHint =>
      'Sleep die skuifbalk om die spoelvoorskou te toets';

  @override
  String get trickplayPreviewScale => 'Voorskougrootte';

  @override
  String get trickplayVerticalOffset => 'Afstand vanaf spoelbalk';

  @override
  String get trickplayFollowScrubPosition => 'Volg spoelposisie';

  @override
  String get trickplayFollowScrubPositionSubtitle =>
      'Voorskou skuif langs die spoelbalk soos jy spoel, in plaas daarvan om in die middel te bly';

  @override
  String get trickplayPauseWhileScrubbing => 'Pouseer tydens deurspoel';

  @override
  String get trickplayPauseWhileScrubbingSubtitle =>
      'Afspeel pouseer terwyl jy deurspoel en hervat wanneer jy Speel druk. Skakel dit af om aan te hou speel en direk na die nuwe plek te spring';

  @override
  String get showDescriptionOnPause => 'Wys beskrywing op pouse';

  @override
  String get dimVideoShowOverview =>
      'Verduister video en wys oorsigteks terwyl dit onderbreek word';

  @override
  String get showChapterMarkers => 'Hoofstukmerkers';

  @override
  String get showChapterMarkersDescription =>
      'Merk waar elke hoofstuk op die soekbalk begin';

  @override
  String get osdLockButton => 'OSD-slotknoppie';

  @override
  String get osdLockButtonDescription =>
      'Wys \'n sluitknoppie wat aanraakinvoer blokkeer totdat dit lank ingedruk word';

  @override
  String get playerSwipeGestures => 'Volume- en helderheidswiepe';

  @override
  String get playerSwipeGesturesDescription =>
      'Swiep op of af op die speler om helderheid links en volume regs te verander';

  @override
  String get playerSwipeSeek => 'Swiep om te spoel';

  @override
  String get playerSwipeSeekDescription =>
      'Swiep links of regs op die speler om terug of vorentoe te gaan terwyl die kontroles versteek is';

  @override
  String get invertGestureIndicators => 'Keer gebaaraanwysers om';

  @override
  String get invertGestureIndicatorsDescription =>
      'Plaas helderheids- en volume-aanwysers aan dieselfde of die teenoorgestelde kant van die skerm as die swiep';

  @override
  String get gestureIndicatorSame => 'Dieselfde';

  @override
  String get gestureIndicatorInverted => 'Omgekeer';

  @override
  String get osdButtons => 'Spelerknoppies';

  @override
  String get osdButtonsDescription => 'Kies watter knoppies die speler vertoon';

  @override
  String get osdButtonsSectionDescription =>
      'Afspeelkontroles word altyd gewys. Alles hieronder is jou keuse, en elke soort toestel hou sy eie lys.';

  @override
  String get detailButtons => 'Aksieknoppies';

  @override
  String get detailButtonsDescription =>
      'Kies watter knoppies die besonderhedeskerm vertoon';

  @override
  String get detailButtonsSectionDescription =>
      'Speel is altyd eerste en die geslote knoppies word altyd gewys. Alles anders is jou keuse, en elke soort toestel hou sy eie lys.';

  @override
  String get actionButtonsOnScreen => 'Aksieknoppies op skerm';

  @override
  String get actionButtonsOnScreenDescription =>
      'Pas aan hoeveel aksieknoppies vertoon word voordat die res in die \"Meer aksies\"-kieslys saamgevat word.';

  @override
  String get actionButtonsOnScreenCappedDescription =>
      'Stage wys hoogstens 5 knoppies, Quick Look 6, en Frost 5 of 6, afhangend van die skerm. Die res is onder Meer.';

  @override
  String get actionButtonsOnScreenAuto => 'Outomaties (temaverstek)';

  @override
  String get actionButtonsOnScreenPlayOnly => '1 (slegs Speel)';

  @override
  String get actionButtonsOnScreenAll => 'Almal (horisontale rol)';

  @override
  String get detailMetadata => 'Metadatary';

  @override
  String get detailMetadataDescription =>
      'Kies en herrangskik watter metadata die besonderhedeskerm vertoon';

  @override
  String get detailMetadataSectionDescription =>
      'Skakel metadata-items aan of af, en rangskik die volgorde waarin dit op die besonderhedeskerm verskyn. Elke soort toestel hou sy eie lys.';

  @override
  String get detailMetadataYear => 'Vrystellingsjaar';

  @override
  String get detailMetadataParentalRating => 'Ouderdomsgradering';

  @override
  String get detailMetadataRuntimeAndSeasons => 'Speeltyd en seisoene';

  @override
  String get detailMetadataStatus => 'Reeks Status';

  @override
  String get detailMetadataStatusSubtitle =>
      'Wys of die reeks voortgaan, geëindig het of terugkeer';

  @override
  String get detailMetadataGenres => 'Genres';

  @override
  String get detailMetadataSeerrAvailability => 'Seerr-beskikbaarheid';

  @override
  String get detailMetadataSeerrAvailabilitySubtitle =>
      'Wys versoek- en mediabeskikbaarheidstatus vanaf Seerr';

  @override
  String get detailMetadataUpcomingEpisodeDate => 'Komende episodes';

  @override
  String get detailMetadataUpcomingEpisodeDateSubtitle =>
      'Gebruik Sonarr en TMDB om komende vrystellingsdatums te wys';

  @override
  String get detailSections => 'Afdelings';

  @override
  String get detailSectionsDescription =>
      'Kies watter afdelings van die besonderhedeskerm vertoon word';

  @override
  String get detailSectionsScreenDescription =>
      'Net die afdelings wat die huidige besonderhedeskerm-styl kan wys, word gelys. As jy een versteek, word dit in elke styl versteek wat dit het.';

  @override
  String get detailSectionGroupHeader => 'Kopstuk';

  @override
  String get detailSectionGroupSections => 'Afdelings';

  @override
  String get detailSectionGroupPerson => 'Persoonbladsye';

  @override
  String get detailSectionGroupCollection => 'Versamelingsbladsye';

  @override
  String get detailSectionGroupOther => 'Ander';

  @override
  String get detailSectionLogo => 'Logo';

  @override
  String get detailSectionLogoSubtitle =>
      'Wys die titel as teks wanneer dit af is';

  @override
  String get detailSectionTagline => 'Byskrif';

  @override
  String get detailSectionPoster => 'Plakkaat';

  @override
  String get detailSectionVersionBadge => 'Weergawekenteken';

  @override
  String get detailSectionUpNext => 'Volgende';

  @override
  String get detailSectionLyrics => 'Lirieke';

  @override
  String get detailSectionCast => 'Cast';

  @override
  String get detailSectionCastSubtitle => 'Ook op versamelingsbladsye';

  @override
  String get detailSectionCrew => 'Regisseurs en skrywers';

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
      'Ook soortgelyke albums en kunstenaars';

  @override
  String get detailSectionMoreEpisodes => 'Meer episodes';

  @override
  String get detailSectionMoreEpisodesSubtitle => 'Op episodebladsye';

  @override
  String get detailSectionMediaInfo => 'Media-inligting';

  @override
  String get detailSectionMediaInfoSubtitle =>
      'Lêer, strome en toets vir direkte afspeel';

  @override
  String get detailSectionSeerrGenresTags => 'Genres & etikette';

  @override
  String get detailSectionSeerrStats => 'Statistiek';

  @override
  String get detailSectionSeerrStreaming => 'Stroomdienste';

  @override
  String get seerrStreamingOn => 'Stroom op';

  @override
  String get detailSectionSeerrRecommendations => 'Aanbevelings';

  @override
  String get detailSectionSeerrSimilar => 'Soortgelyke titels';

  @override
  String get detailSectionSeerrCollection => 'Versamelingsbanier';

  @override
  String get detailSectionSeerrPersonAppearances => 'Verskynings';

  @override
  String get detailSectionSeerrPersonCrew => 'Produksiespan-rolle';

  @override
  String get detailSectionPersonPagesSubtitle => 'Op persoonbladsye';

  @override
  String get detailSectionBiography => 'Biografie';

  @override
  String get detailSectionBirthplace => 'Geboorteplek';

  @override
  String get detailSectionPersonLinks => 'Skakels';

  @override
  String get detailSectionPersonLinksSubtitle => 'IMDb, TMDB en sosiale media';

  @override
  String get detailSectionMinimalistFallbackSubtitle =>
      'Word gewys op bladsye wat Minimalist aan Spotlight oorhandig';

  @override
  String get detailSectionGuestAppearances => 'Gasverskynings';

  @override
  String get detailSectionMusicVideos => 'Musiekvideo\'s';

  @override
  String get detailSectionPlaylistOrder => 'Afspeellysvolgorde';

  @override
  String get detailSectionBookGenres => 'Boekgenres';

  @override
  String get detailSectionPhotoExif => 'Fotobesonderhede';

  @override
  String upcomingEpisodeNext(String date, int season, int episode) {
    return 'Volgende: $date (S$season:E$episode)';
  }

  @override
  String get upcomingEpisodeToday => 'Vandag';

  @override
  String get upcomingEpisodeTomorrow => 'Môre';

  @override
  String get radarrCalendarRow => 'Opkomende rolprente (Radarr)';

  @override
  String get sonarrCalendarRow => 'Opkomende TV-reekse (Sonarr)';

  @override
  String get mergedCalendarRow => 'Komende vrystellings';

  @override
  String get arrCalendarsRowSubtitle => 'Radarr- en Sonarr-kalenders';

  @override
  String get radarrCalendarRowSubtitle => 'Radarr-kalender';

  @override
  String get sonarrCalendarRowSubtitle => 'Sonarr-kalender';

  @override
  String calendarReleaseIn(int days, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Oor $days dae',
      one: 'Môre',
      zero: 'Vandag',
    );
    return '$_temp0 ($date)';
  }

  @override
  String get calendarReleaseCinema => 'Bioskoop';

  @override
  String get calendarReleaseDigital => 'Digitaal';

  @override
  String get calendarReleasePhysical => 'Fisies';

  @override
  String get upcomingCalendars => 'Komende kalenders';

  @override
  String get upcomingCalendarsDescription =>
      'Kies wat die Radarr- en Sonarr-rye wys.';

  @override
  String get radarrCalendarShowCinema => 'Wys opkomende bioskoopvrystellings';

  @override
  String get radarrCalendarShowDigital => 'Wys opkomende digitale vrystellings';

  @override
  String get radarrCalendarShowPhysical => 'Wys opkomende fisiese vrystellings';

  @override
  String get calendarShowReleaseDate => 'Wys vrystellingsdatum op tuisskerm';

  @override
  String get radarrCalendarHideDownloaded =>
      'Versteek rolprente wat reeds op die bediener is';

  @override
  String get sonarrCalendarShowEpisodeInfo => 'Wys episode-inligting';

  @override
  String get sonarrCalendarHideDownloaded =>
      'Versteek episodes wat reeds op die bediener is';

  @override
  String get mergeRadarrSonarrCalendars =>
      'Voeg Sonarr- en Radarr-kalenders saam';

  @override
  String get moveUp => 'Beweeg op';

  @override
  String get moveDown => 'Beweeg af';

  @override
  String get buttonOrderHint =>
      'Gebruik die pyle om die volgorde te verander. Op \'n afstandbeheer beweeg links en regs die verligte knoppie. As jy een afskakel, skuif dit onder die res in.';

  @override
  String get buttonShownInSyncPlayGroup =>
      'Wys slegs terwyl jy in \'n kykparty is';

  @override
  String get orientationLock => 'Oriëntasieslot';

  @override
  String get fullscreen => 'Volskerm';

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
      'Kies die snit wat die lêer as verstek merk voordat tale gepas word.';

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
  String get transcodeAudioCodecs => 'Oudiokodeks om te transkodeer';

  @override
  String get transcodeAudioCodecsDescription =>
      'Die bediener skakel oudio in hierdie formate om in plaas daarvan om dit onveranderd te stuur.';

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
      'Hoe saamgeperste omringklank jou TV of ontvanger bereik.';

  @override
  String get settingsAudioDelayDecoded => 'Oudiovertraging (gedekodeer)';

  @override
  String get settingsAudioDelayDecodedDescription =>
      'Word op elke video toegepas wanneer hierdie toestel die oudio dekodeer. Negatief speel die klank vroeër.';

  @override
  String get settingsAudioDelayPassthrough => 'Oudiovertraging (deurlaat)';

  @override
  String get settingsAudioDelayPassthroughDescription =>
      'Word op elke video toegepas wanneer die oudio na jou TV of ontvanger deurgelaat word. Negatief speel die klank vroeër.';

  @override
  String get settingsAudioPassthroughModeDisabled =>
      'Gedeaktiveer (dekodeer altyd op hierdie toestel)';

  @override
  String get settingsAudioPassthroughModeAuto =>
      'Outomaties (volgens bespeurde toestelondersteuning)';

  @override
  String get settingsAudioPassthroughModeManual =>
      'Handmatig (kies formate hieronder)';

  @override
  String get settingsAudioPassthroughSystemNote =>
      'Jou Apple-toestel besluit self watter oudio jou ontvanger onaangetas bereik. DTS en TrueHD word altyd eers op die toestel gedekodeer.';

  @override
  String get settingsAudioPassthroughOutput => 'Deurlaatuitset';

  @override
  String get settingsAudioPassthroughOutputDescription =>
      'Bepaal wat bisstrome vir die HDMI-skakel verpak. Probeer die toepverpakker as deurlaat op hierdie toestel stil is of haper.';

  @override
  String get settingsAudioPassthroughOutputPlatform =>
      'Outomaties, stelselverpakker (AudioTrack RAW)';

  @override
  String get settingsAudioPassthroughOutputIec =>
      'Toepverpakker (AudioTrack IEC)';

  @override
  String get settingsAudioPassthroughOutputIecLabel => 'Toep (IEC)';

  @override
  String get settingsAudioPassthroughOutputIecTrueHd =>
      'Toepverpakker net vir TrueHD';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdLabel =>
      'Toep (net TrueHD)';

  @override
  String get settingsAudioPassthroughOutputPlatformHint =>
      'Werk met die meeste TV\'s en ontvangers. Begin hier.';

  @override
  String get settingsAudioPassthroughOutputIecHint =>
      'Probeer dit as deurlaat met Outomaties stil is of haper.';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdHint =>
      'Probeer dit as TrueHD sonder Atmos op Outomaties speel, maar ander formate nie met die toepverpakker wil begin nie.';

  @override
  String get settingsAudioPassthroughFallback => 'Dekodeer stil deurlaat';

  @override
  String get settingsAudioPassthroughFallbackDescription =>
      'As die uitvoer nie \'n deurlaatsnit kan speel nie en stil bly, dekodeer dit eerder op hierdie toestel.';

  @override
  String get settingsDownmixToStereoDescription =>
      'Meng alle gedekodeerde oudio af na twee kanale.';

  @override
  String get settingsAudioEac3IncludesAtmos =>
      'Laat E-AC-3 as bisstroom deur, insluitend Dolby Atmos (JOC).';

  @override
  String get settingsAudioDtsHdIncludesDtsX =>
      'Laat DTS-HD as bisstroom deur, insluitend DTS:X.';

  @override
  String get settingsAudioTrueHdIncludesAtmos =>
      'Laat TrueHD as bisstroom deur, insluitend Dolby Atmos.';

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
  String get subtitleDownloadLanguages => 'Aflaaitale vir onderskrifte';

  @override
  String get subtitleDownloadLanguagesDescription =>
      'Tale om na te soek wanneer onderskrifte afgelaai word, tot 5. Outo soek na een taal wat uit jou verstektaal vir onderskrifte of die video gekies word.';

  @override
  String get preferredSecondarySubtitleLanguage =>
      'Voorkeurtaal vir sekondêre onderskrifte';

  @override
  String get secondarySubtitlesEnabledSubtitle =>
      'Wys \'n tweede onderskrifsnit gelyktydig. Die onderskrifkieslys vra dan eers vir die primêre of sekondêre snit';

  @override
  String get defaultToNoSubtitles => 'Verstek op Geen onderskrifte';

  @override
  String get turnOffSubtitlesByDefault => 'Skakel onderskrifte by verstek af';

  @override
  String get subtitleSize => 'Onderskrif grootte';

  @override
  String get primarySubtitleSlot => 'Primêre snit';

  @override
  String get secondarySubtitleSlot => 'Sekondêre snit';

  @override
  String get secondarySubtitleTrack => 'Sekondêre onderskrifte';

  @override
  String get secondaryDelayAdjustment => 'Sekondêre vertragingsaanpassing';

  @override
  String decreaseValue(String setting) {
    return 'Verlaag $setting';
  }

  @override
  String increaseValue(String setting) {
    return 'Verhoog $setting';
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
  String get semiTransparentWhite => 'Halfdeursigtige wit';

  @override
  String get lightGray => 'Liggrys';

  @override
  String get darkGray => 'Donkergrys';

  @override
  String get blue => 'Blou';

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
    return 'Stel $profile terug?';
  }

  @override
  String resetProfileDescription(String profile) {
    return 'Dit vee die $profile-profiel van die bediener af uit en stel elke gesinkroniseerde instelling op hierdie toestel na sy verstekwaarde terug.';
  }

  @override
  String get resetGlobalProfileDescription =>
      'Dit vee elke gestoorde profiel van die bediener af uit en stel elke gesinkroniseerde instelling op hierdie toestel na sy verstekwaarde terug.';

  @override
  String profileReset(String profile) {
    return 'Die $profile-profiel is na verstekwaardes teruggestel.';
  }

  @override
  String get resetRatingsTitle => 'Stel graderings terug?';

  @override
  String get resetRatingsDescription =>
      'Dit stel elke graderingsinstelling na sy verstekwaarde terug, insluitend watter bronne gewys word en die volgorde waarin hulle verskyn.';

  @override
  String get ratingsReset => 'Graderings is na verstekwaardes teruggestel.';

  @override
  String failedToResetProfile(String profile) {
    return 'Kon nie die $profile-profiel terugstel nie.';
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
  String get tvOfflineDownloads => 'Aktiveer vanlyn aflaaie';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Wys aflaaihandelinge op itembladsye';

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
  String get sdCard => 'SD-kaart';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android laat Moonfin net toe om na gidse te skryf wat dit besit, en hierdie toestel het geen verwyderbare berging nie. Skakel Stoor in Aflaaie-gids hier bo aan om aflaaie te hou waar ander toeps dit kan bereik.';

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
      'Transkodering: Oorblywende tyd nie beskikbaar nie';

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
  String get showLiveTvButton => 'Wys Regstreekse TV-knoppie';

  @override
  String get showDownloadsButton => 'Wys aflaaiknoppie';

  @override
  String get showLibrariesInButton => 'Wys biblioteke in Toolbar';

  @override
  String get showLibrariesIndividually => 'Wys biblioteke afsonderlik';

  @override
  String get showLibrariesIndividuallySubtitle =>
      'Wys elke biblioteek as sy eie knoppie in die navigasiebalk in plaas van in die Biblioteke-kieslys';

  @override
  String get navbarAlwaysExpanded => 'Wys navigasie-etikette altyd';

  @override
  String get showSeerrButton => 'Wys Seerr-knoppie';

  @override
  String get navbarOpacity => 'Navbar Ondeursigtigheid';

  @override
  String get navbarColor => 'Navbar kleur';

  @override
  String get mediaBarOverlayColor => 'Oorlegkleur';

  @override
  String get mediaBarOverlayOpacity => 'Oorleg-ondeursigtigheid';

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
  String get mergeLibrariesByType =>
      'Voeg rolprent- en TV-programbiblioteke saam';

  @override
  String get mergeLibrariesByTypeDescription =>
      'Met multibediener-biblioteke aan, wys een Rolprente-biblioteek en een TV-programme-biblioteek vir alle bedieners. \'n Titel wat op verskeie bedieners is, word een keer gelys.';

  @override
  String mergedServerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Op $count bedieners',
    );
    return '$_temp0';
  }

  @override
  String mergedCopiesNotChanged(String servers) {
    return 'Nie op $servers verander nie';
  }

  @override
  String get recentlyAddedAndReleased => 'Onlangs bygevoeg en vrygestel';

  @override
  String get hideWatchedInRecentRows => 'Versteek gekykte inhoud';

  @override
  String get hideWatchedInRecentRowsDescription =>
      'Versteek gekykte inhoud uit die tuisrye Onlangs bygevoeg en Onlangs vrygestel.';

  @override
  String get mergeRecentRowsByType => 'Voeg onlangse rye volgens tipe saam';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Kombineer afsonderlike biblioteke van dieselfde tipe vir die \"Onlangs bygevoeg\"- en \"Onlangs vrygestel\"-tuisrye.';

  @override
  String get libraryView => 'Biblioteekaansig';

  @override
  String get libraryStyle => 'Styl van videobiblioteek';

  @override
  String get libraryStyleDescription =>
      'Klassiek is die oorspronklike kopstuk met ikoonknoppies. Modern plaas soektog en benoemde sorteer-, groepeer- en filterknoppies in een balk. Vasgeheg skuif die kontroles en die letters na \'n sypaneel.';

  @override
  String get libraryStyleDescriptionPhone =>
      'Klassiek is die oorspronklike kopstuk met ikoonknoppies. Modern voeg benoemde sorteer-, groepeer- en filterskyfies onder die soektog by. Vasgeheg hou die kontroles in \'n balk onderaan die skerm.';

  @override
  String get libraryStyleClassic => 'Klassiek';

  @override
  String get libraryStyleModern => 'Moderne';

  @override
  String get libraryStyleDocked => 'Geanker';

  @override
  String get bookLibraryStyle => 'Boekbiblioteekstyl';

  @override
  String get bookLibraryStyleDescription =>
      'Klassiek is die oorspronklike rakke onder \'n uitgeligte titel. Leeskamer begin met wat jy lees op groot kaarte. Boekwinkel laat jou in \'n rooster deur die hele biblioteek blaai.';

  @override
  String get bookLibraryStyleClassic => 'Klassiek';

  @override
  String get bookLibraryStyleReadingRoom => 'Leeskamer';

  @override
  String get bookLibraryStyleBookstore => 'Boekwinkel';

  @override
  String get musicLibraryStyle => 'Musiekbiblioteekstyl';

  @override
  String get musicLibraryStyleDescription =>
      'Klassiek is die oorspronklike rye onder \'n \"Spring weer in\"-kaart. Vinnige toegang begin met \'n rooster van jou onlangse albums en afspeellyste. Meeslepend begin met die album waarna jy luister.';

  @override
  String get musicLibraryStyleClassic => 'Klassiek';

  @override
  String get musicLibraryStyleQuickAccess => 'Vinnige toegang';

  @override
  String get musicLibraryStyleImmersive => 'Meesleurend';

  @override
  String get jumpBackIn => 'Luister verder';

  @override
  String get yourPlaylists => 'Jou afspeellyste';

  @override
  String get fromThisAlbum => 'Uit hierdie album';

  @override
  String get searchMusic => 'Soek musiek';

  @override
  String bookSeriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reekse',
      one: '1 reeks',
    );
    return '$_temp0';
  }

  @override
  String bookInProgressCount(int count) {
    return '$count aan die gang';
  }

  @override
  String bookBrowseAllTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Blaai deur al $count titels',
      one: 'Blaai deur 1 titel',
    );
    return '$_temp0';
  }

  @override
  String get searchBooks => 'Soek boeke';

  @override
  String get libraryShowLabel => 'Wys';

  @override
  String get libraryAToZ => 'A tot Z';

  @override
  String get libraryJumpToLetter => 'Spring na letter';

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
  String get libraryOrder => 'Biblioteekvolgorde';

  @override
  String get libraryOrderSubtitle => 'Kies die volgorde van jou biblioteke';

  @override
  String get libraryOrderDescription =>
      'Jou biblioteke verskyn in hierdie volgorde op My Media, die onlangs bygevoegde rye en die navigasiebalk. Die volgorde word op jou bedienerrekening gestoor, sodat ander programme waarby jy aanmeld, dit ook gebruik.';

  @override
  String get libraryOrderTvHint =>
      'Druk links of regs om die uitgeligte biblioteek te skuif.';

  @override
  String get libraryOrderSaveFailed =>
      'Kon nie die biblioteekvolgorde stoor nie';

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
  String get peekHomeRows => 'Wys bokant van Tuis-rye';

  @override
  String get peekHomeRowsDescription =>
      'Wys die boonste helfte van die eerste ry langs die onderkant van die mediabalk';

  @override
  String get mediaBarModeMoonfin => 'Moonfin';

  @override
  String get mediaBarModeMakd => 'MakD';

  @override
  String get mediaBarModeOff => 'Af';

  @override
  String get mediaBarModeBookshelf => 'Boekrak';

  @override
  String get mediaBarModeGallery => 'Galery';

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
  String get mediaBarSourceType => 'Bron';

  @override
  String get mediaBarSourceRandom => 'Ewekansig';

  @override
  String get mediaBarSortOrder => 'Sorteervolgorde';

  @override
  String get mediaBarSortOrderDescription =>
      'Volgorde waarin geselekteerde mediabalkskyfies gewys word';

  @override
  String get mediaBarSortDefault => 'Bronverstek';

  @override
  String get mediaBarSortRandom => 'Ewekansig';

  @override
  String get mediaBarSortDateAddedNewest => 'Datum bygevoeg (nuutste eerste)';

  @override
  String get mediaBarSortDateAddedOldest => 'Datum bygevoeg (oudste eerste)';

  @override
  String get mediaBarSortReleaseDateNewest =>
      'Vrystellingsdatum (nuutste eerste)';

  @override
  String get mediaBarSortReleaseDateOldest =>
      'Vrystellingsdatum (oudste eerste)';

  @override
  String get mediaBarNewReleaseBanner => 'Banier vir nuwe vrystellings';

  @override
  String get mediaBarNewReleaseDaysDescription =>
      'Hoe lank ná uitsending \'n episode nog as nuut tel.';

  @override
  String get mediaBarNewSeries => 'Nuwe reeks';

  @override
  String get mediaBarNewSeason => 'Nuwe seisoen';

  @override
  String get mediaBarNewEpisode => 'Nuwe episode';

  @override
  String get mediaBarNewEpisodes => 'Nuwe episodes';

  @override
  String get mediaBarNewMovie => 'Nuwe rolprent';

  @override
  String get mediaBarNewReleasesSection => 'Nuwe vrystellings';

  @override
  String get mediaBarSourceNewReleasesAll => 'Nuwe vrystellings';

  @override
  String get mediaBarNewReleaseBannerAllDescription =>
      'Merk nuwe reekse, seisoene, episodes en rolprente.';

  @override
  String get mediaBarNewReleaseKinds => 'Etikette';

  @override
  String get mediaBarNewEpisodeDays => 'Tydperk vir nuwe episodes';

  @override
  String get mediaBarNewMovieDays => 'Tydperk vir nuwe rolprente';

  @override
  String get mediaBarNewMovieDaysDescription =>
      'Hoe lank \'n rolprent nuut bly nadat dit vrygestel is. Bioskooprolprente bereik bedieners dikwels eers \'n ruk ná hul vrystelling; gee dit dus langer as vir episodes.';

  @override
  String get mediaBarNewMovieDetail => 'Wys slagspreuk';

  @override
  String get mediaBarNewMovieDetailDescription =>
      'Wys die rolprent se slagspreuk onder Nuwe rolprent. As daar nie een is nie, bly die etiket op sy eie.';

  @override
  String get mediaBarFollowedFirst => 'Gevolgde reekse eerste';

  @override
  String get mediaBarFollowedFirstDescription =>
      'Reekse wat jy begin het of as gunsteling gemerk het, kom eerste.';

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
  String get trailerVolume => 'Lokprentvolume';

  @override
  String get trailerVolumeDescription =>
      'Hoe hard lokprente in die mediabalk speel';

  @override
  String get trailerCaptions => 'Onderskrifte vir lokprente';

  @override
  String get trailerCaptionsDescription =>
      'Wys onderskrifte op YouTube-lokprente';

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
  String get previewVolume => 'Voorskouvolume';

  @override
  String get previewVolumeDescription =>
      'Hoe hard mediavoorskoue op kaarte speel';

  @override
  String get latestMedia => 'Nuutste media';

  @override
  String get recentlyReleased => 'Onlangs vrygestel';

  @override
  String get recentlyReleasedSeriesType =>
      'Sorteer onlangs vrygestelde reekse volgens';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Sorteer tuisrye van onlangs vrygestelde reekse volgens reeks, nuutste seisoen of uitsaaidatum van die nuutste episode';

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
  String get favoriteChannels => 'Gunstelingkanale';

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
  String get continueWatchingDefaultAction => 'Verstekaksie';

  @override
  String get continueWatchingDefaultActionDescription =>
      'Wat gebeur wanneer jy \'n item in Kyk verder of Volgende kies';

  @override
  String get goToDetailsScreen => 'Gaan na besonderhede';

  @override
  String get playImmediately => 'Speel onmiddellik';

  @override
  String get nextUpMaxDays => 'Maksimum dae in Volgende';

  @override
  String get nextUpMaxDaysDescription =>
      'Hoe lank \'n reeks in Volgende bly nadat jy dit laas gekyk het';

  @override
  String daysValue(int days) {
    return '$days dae';
  }

  @override
  String get fullScreenRows => 'Uitgebreide tuisrye';

  @override
  String get fullScreenRowsDescription => 'Beperk tuisrye tot 1 ry per skerm';

  @override
  String get homeRowsPadding => 'Ryspasiëring';

  @override
  String get homeRowsPaddingDescription =>
      'Pas die spasiëring tussen tuisrye aan';

  @override
  String get homeRowsPaddingClassic => 'Spasiëring vir klassieke rye';

  @override
  String get homeRowsPaddingModern => 'Spasiëring vir moderne rye';

  @override
  String get homeRowsGenresAndStudios => 'Genres en ateljees';

  @override
  String get homeRowsExternalLists => 'Eksterne lyste';

  @override
  String get homeRowsStreamingServices => 'Stroomdienste';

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
  String get pinSynced => 'PIN gesinkroniseer';

  @override
  String get pinResetFailed =>
      'Die PIN op die bediener kon nie gewis word nie. As dit steeds gestel is, vra \'n bedieneradministrateur om dit te verwyder.';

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
  String get screensaverDuringAudio => 'Wys tydens musiek en oudioboeke';

  @override
  String get screensaverDuringAudioDescription =>
      'Laat die skermbeveiliger begin terwyl oudio speel, sodat omslagkuns nie ure lank op die skerm bly nie.';

  @override
  String get sleepAfterIdle => 'Laat TV slaap ná';

  @override
  String get sleepAfterIdleDescriptionAndroid =>
      'Maak Moonfin toe ná hierdie tyd sonder \'n knoppiedruk sodat jou TV se eie skermbeveiliger en slaaptydteller kan oorneem. Enigiets wat gepouseer is, word eers gestop sodat dit sy hervatpunt behou.';

  @override
  String get sleepAfterIdleDescriptionAppleTv =>
      'Gee die skerm ná so lank sonder \'n knoppiedruk terug aan jou Apple TV se eie skermspaarder en slaapinstelling. Moonfin bly oop, sodat jy presies kan voortgaan waar jy opgehou het.';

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
  String get screensaverVisualComponents => 'Visuele komponente';

  @override
  String get screensaverLibraryContent => 'Biblioteekinhoud';

  @override
  String get screensaverBackdrop => 'Agtergrond';

  @override
  String get screensaverBackdropBlack => 'Swart';

  @override
  String get screensaverBackdropMoonfin => 'Moonfin';

  @override
  String get screensaverBackdropCalm => 'Kalm';

  @override
  String get screensaverBackdropNeonPulse => 'Neon polsslag';

  @override
  String get screensaverBackdropAurora => 'Aurora';

  @override
  String get screensaverAdditionalComponent => 'Bykomende komponent';

  @override
  String get screensaverComponentMoonfinLogo => 'Moonfin-logo';

  @override
  String get screensaverComponentRunner => 'Hardloper';

  @override
  String get screensaverComponentMovement => 'Komponentbeweging';

  @override
  String get screensaverComponentPosition => 'Komponentposisie';

  @override
  String get screensaverComponentSize => 'Komponentgrootte';

  @override
  String get screensaverSourceLibrariesDefault => 'Almal (verstek)';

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
  String get mdblistWatchingNow => 'Kyk tans op MDBList';

  @override
  String watchingNowWatchersCount(int count) {
    return '$count kyk tans';
  }

  @override
  String watchingNowLiveSummary(String users, String movies, String shows) {
    return '$users kyk tans · $movies rolprente · $shows reekse';
  }

  @override
  String watchingNowLiveSummaryToday(
    String users,
    String movies,
    String shows,
  ) {
    return '$users het vandag gekyk · $movies rolprente · $shows reekse';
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
  String get moonbaseAddress => 'Moonbase-adres';

  @override
  String get pluginConnected => 'Gekoppel';

  @override
  String pluginConnectedVersion(String version) {
    return 'Gekoppel, weergawe $version';
  }

  @override
  String get pluginSyncOn => 'Sinkronisering aan';

  @override
  String get pluginSyncOff => 'Sinkronisering af';

  @override
  String get syncProfileDescription =>
      'Hierdie toestel sinkroniseer met die profiel wat jy kies totdat jy \'n ander een kies.';

  @override
  String get profileAppliesEverywhere => 'Geld oral';

  @override
  String get profileOverridesGlobal => 'Oorskryf globaal';

  @override
  String get profileThisDevice => 'Hierdie toestel';

  @override
  String get profileLoad => 'Laai';

  @override
  String get profileLoadSubtitle => 'Bediener na hierdie toestel';

  @override
  String get profileSaveSubtitle => 'Hierdie toestel na bediener';

  @override
  String resetNamedProfile(String profile) {
    return 'Stel $profile-profiel terug';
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
  String get genresAndTags => 'Genres en merkers';

  @override
  String get seerrDiscoveryRows => 'Seerr-ontdekkingsrye';

  @override
  String get seerrDiscoverSliders => 'Seerr Ontdek-glyers';

  @override
  String get yourWatchlist => 'Jou kyklys';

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
  String get showMissingCollectionItems => 'Wys ontbrekende versamelingsitems';

  @override
  String get showMissingCollectionItemsDesc =>
      'Sluit ontbrekende items op versamelingsbladsye in';

  @override
  String get showSeerrAvailabilityBadges =>
      'Wys Seerr-beskikbaarheidskentekens';

  @override
  String get showSeerrAvailabilityBadgesDescription =>
      'Wys die Seerr-status op plakkate en seisoene regdeur die app';

  @override
  String get seerrBadgeStyle => 'Kentekenstyl';

  @override
  String get seerrBadgeStyleDescription =>
      'Kenteken plaas Seerr se kolletjie in \'n hoek. Banier wys die status bo-oor die plakkaat.';

  @override
  String get seerrBadgeStyleBadge => 'Kenteken';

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
  String get seerrNotifyNewMediaTitle => 'Nuwe media bygevoeg';

  @override
  String get seerrNotifyNewMediaSubtitle =>
      'Enigiets nuuts wat by die bedienerbiblioteek gevoeg word';

  @override
  String get seerrTestNotification => 'Stuur toetskennisgewing';

  @override
  String get seerrTestNotificationDesc =>
      'Bevestig stootaflewering in die toep en op die agtergrond';

  @override
  String seerrTestNotificationSentBody(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString toestelle',
      one: '1 toestel',
    );
    return 'Versend na $_temp0.';
  }

  @override
  String get seerrTestNotificationPushDisabled =>
      'Inprogram-kennisgewing gestuur. Stootkennisgewings op die bediener is nie geaktiveer nie.';

  @override
  String get seerrTestNotificationFailed =>
      'Kon nie toetskennisgewing stuur nie';

  @override
  String get seerrPushServerStatus => 'Bediener-stootkennisgewings';

  @override
  String get seerrPushDeviceStatus => 'Toestel-stootkennisgewings';

  @override
  String get seerrPushDeviceRegistered => 'Geregistreer';

  @override
  String get seerrPushDeviceNotRegistered => 'Nie geregistreer nie';

  @override
  String get notificationsTitle => 'Kennisgewings';

  @override
  String get notificationsSettingsSubtitle =>
      'Meldings van jou bediener, stil ure en geskiedenis';

  @override
  String get notificationsSeerrLink =>
      'Kies watter versoek-, probleem- en biblioteekmeldings jy kry';

  @override
  String get notificationsLibrarySection => 'Biblioteek';

  @override
  String get notificationsNewEpisodes => 'Nuwe episodes';

  @override
  String get notificationsNewEpisodesDescription =>
      'Rolprente stuur altyd kennisgewings. Reekse wat jy kyk, is dié wat jy as gunsteling gemerk of begin het.';

  @override
  String get notificationsNewEpisodesAll => 'Alle reekse';

  @override
  String get notificationsNewEpisodesWatching => 'Net reekse wat ek kyk';

  @override
  String get notificationsRecordings => 'Opnames';

  @override
  String get notificationsRecordingsSubtitle =>
      'Wanneer \'n opname wat jy geskeduleer het, voltooi is of misluk';

  @override
  String get notificationsOtherSection => 'Ander';

  @override
  String get quietHours => 'Stil ure';

  @override
  String get quietHoursSubtitle =>
      'Hou foonkennisgewings terug en stuur een opsomming wanneer dit eindig';

  @override
  String get quietHoursStart => 'Begin';

  @override
  String get quietHoursEnd => 'Eindig';

  @override
  String get notificationHistory => 'Geskiedenis van kennisgewings';

  @override
  String notificationHistoryUnread(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ongelees',
      one: '1 ongelees',
      zero: 'Niks ongelees nie',
    );
    return '$_temp0';
  }

  @override
  String get notificationHistoryEmpty => 'Nog geen kennisgewings nie';

  @override
  String testNotificationSent(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString toestelle',
      one: '1 toestel',
    );
    return 'Gestuur na $_temp0.';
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
          '$countString toestelle is nie meer geregistreer nie en is verwyder.',
      one: '1 toestel is nie meer geregistreer nie en is verwyder.',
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
      other: '$countString toestelle kon nie bereik word nie.',
      one: '1 toestel kon nie bereik word nie.',
    );
    return '$_temp0';
  }

  @override
  String get testNotificationNoDevices =>
      'Inprogram-kennisgewing gestuur. Geen toestelle is vir stootkennisgewings geregistreer nie.';

  @override
  String get notificationChannelGeneral => 'Algemeen';

  @override
  String get notificationChannelRequests => 'Nuwe versoeke';

  @override
  String get notificationChannelRequestUpdates => 'Versoekopdaterings';

  @override
  String get notificationChannelIssues => 'Kwessies';

  @override
  String get notificationChannelNewMedia => 'Nuwe media';

  @override
  String get notificationChannelReminders => 'Herinnerings';

  @override
  String get notificationChannelMessages => 'Bedienerboodskappe';

  @override
  String get notificationChannelWatchParty => 'Kykpartytjies';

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
    return 'Laai tans af · $done / $total';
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
  String get seerrWaitingForImport => 'Afgelaai, wag vir invoer';

  @override
  String get seerrDownloadStalled => 'Vasgeloop';

  @override
  String get seerrDownloadFailed => 'Aflaai het misluk';

  @override
  String get seerrImportBlocked => 'Invoer geblokkeer';

  @override
  String get seerrNotFoundYet => 'Nog nie gevind nie';

  @override
  String get seerrSearchingIndexers => 'Deursoek tans indekseerders';

  @override
  String seerrNotFoundYetSearched(String when) {
    return 'Nog nie gevind nie · $when deursoek';
  }

  @override
  String get seerrNotAvailableYet => 'Nog nie beskikbaar nie';

  @override
  String seerrAvailableOn(String date) {
    return 'Beskikbaar $date';
  }

  @override
  String seerrNextEpisodeOn(String date) {
    return 'Volgende episode $date';
  }

  @override
  String get seerrGetDifferentRelease => 'Kry \'n ander vrystelling';

  @override
  String seerrGetDifferentReleaseConfirm(String service, String release) {
    return '$service sal $release uit die aflaaikliënt verwyder, dit blokkeer sodat dit nie weer gegryp word nie, en na \'n ander vrystelling soek.';
  }

  @override
  String seerrGetDifferentReleaseDone(String service) {
    return 'Verwyder. $service soek nou na \'n ander vrystelling.';
  }

  @override
  String get seerrGetDifferentReleaseFailed =>
      'Kon nie die aflaai verwyder nie';

  @override
  String itemsCount(int count) {
    return '$count Items';
  }

  @override
  String get seerrSettings => 'Seerr-instellings';

  @override
  String get requestMore => 'Versoek meer';

  @override
  String get requestMore4k => 'Versoek meer in 4K';

  @override
  String get request => 'Versoek';

  @override
  String get request4k => 'Versoek 4K';

  @override
  String get requested4k => '4K versoek';

  @override
  String get cancelRequest => 'Kanselleer versoek';

  @override
  String get cancelRequest4k => 'Kanselleer 4K-versoek';

  @override
  String get playInMoonfin => 'Speel in Moonfin';

  @override
  String get requestedByLabel => 'Versoek deur';

  @override
  String requestedByName(String name) {
    return 'Versoek deur $name';
  }

  @override
  String get manageRequests => 'Bestuur versoeke';

  @override
  String get watchlist => 'Kyklys';

  @override
  String get onWatchlist => 'Op kyklys';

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
  String get removeRequest => 'Verwyder versoek';

  @override
  String removeFailedRequestForTitle(String title) {
    return 'Jou mislukte versoek vir \"$title\" sal geskrap word. Jy kan dit later weer versoek.';
  }

  @override
  String get removeFailedRequestRefused =>
      'Die versoek is nie verwyder nie. Dit is weer probeer, of \'n deel daarvan het aangekom.';

  @override
  String removeOthersFailedRequestForTitle(String title, String name) {
    return 'Die mislukte versoek vir \"$title\" deur $name sal geskrap word. Hulle kan dit later weer versoek.';
  }

  @override
  String get removeFailedRequestError =>
      'Kon nie die versoek verwyder nie. Probeer weer.';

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
    return 'Versoek 4K-$type';
  }

  @override
  String get submitRequest => 'Dien Versoek in';

  @override
  String get allSeasons => 'Alle Seisoene';

  @override
  String get seerrSeriesContinuing =>
      'Reeks duur voort · Toekomstige seisoene kan versoek word';

  @override
  String get seerrSeriesMatchDescription =>
      'Ons kon nie outomaties \'n pasmaat vir hierdie reeks vind nie. Kies die regte een hieronder.';

  @override
  String get seerrSeriesNoMatch =>
      'Ons kon nie \'n pasmaat vir hierdie reeks vind nie, so dit kan nie versoek word nie.';

  @override
  String get seerrSeriesMatchFailed =>
      'Sonarr kon nie \'n pasmaat vir hierdie reeks vind nie, of kon nie bereik word nie. Probeer weer, of gaan die reeks op Seerr na.';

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
  String get issueTypeMetadata => 'Besonderhede of kunswerk';

  @override
  String get issueTypeVersion => 'Verkeerde weergawe of uitgawe';

  @override
  String get issueDetailsOptional => 'Besonderhede (opsioneel)';

  @override
  String get issueDetailsRequiredHint =>
      'Beskryf die probleem om dit onder Ander te rapporteer.';

  @override
  String issueDetailsTooLong(int max) {
    return 'Gebruik $max karakters of minder.';
  }

  @override
  String get issueReportPrivate =>
      'Net jy en die administrateurs kan jou verslag sien.';

  @override
  String get issueReportSharedWithTracker =>
      'Net jy en die administrateurs kan jou verslag in Silo sien. Dit word ook, saam met jou naam, na die administrateurs se probleemnaspoorder gestuur.';

  @override
  String get issueReported => 'Probleem gerapporteer';

  @override
  String get issueStatusDismissed => 'Afgewys';

  @override
  String issueReportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count verslae',
      one: '1 verslag',
    );
    return '$_temp0';
  }

  @override
  String reportedByNameAndOthers(String name, int count) {
    return 'Gerapporteer deur $name en nog $count';
  }

  @override
  String get issueCommentSharedWithTracker =>
      'Opmerkings gaan ook na die probleemnaspoorder wat jou bediener se administrateurs gebruik.';

  @override
  String get withdrawIssueAction => 'Trek probleem terug';

  @override
  String get withdrawIssueConfirm =>
      'Trek hierdie probleem terug? Jou verslag en opmerkings sal uitgevee word.';

  @override
  String get deleteSiloIssueConfirm =>
      'Vee hierdie probleem uit? Sy verslae en tydlyn sal uitgevee word. Enige kopie in die probleemopspoorder bly behoue.';

  @override
  String get issueReportDisabled =>
      'Probleemverslae is op hierdie bediener afgeskakel.';

  @override
  String get issueReportUnavailable =>
      'Hierdie titel is nie meer vir jou beskikbaar nie.';

  @override
  String get issueReportQuota =>
      'Jy het te veel oop probleme. Jy kan meer rapporteer sodra sommige opgelos is.';

  @override
  String get issueReportLater =>
      'Jy kan nie nou meer probleme rapporteer nie. Probeer later weer.';

  @override
  String get issueReportFailed =>
      'Kon nie hierdie probleem rapporteer nie. Probeer weer.';

  @override
  String get issueActionFailed =>
      'Kon nie hierdie probleem opdateer nie. Probeer weer.';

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
      'Regstreekse TV vereis Emby Premiere. Daarsonder voer die bediener geen kanale in nie en neem dit niks op nie.';

  @override
  String get adminPremiereNoteBackups =>
      'Backup & Restore vereis Emby Premiere sodra die proeftydperk eindig.';

  @override
  String get adminGeneralRunAtStartup => 'Laat die bediener met opstart loop';

  @override
  String get adminGeneralLaunchWebApp =>
      'Maak die webtoep in \'n blaaier oop wanneer die bediener begin';

  @override
  String get adminGeneralBannerText => 'Banierteks op tuisskerm';

  @override
  String get adminGeneralBannerTextHelp =>
      'Word op elke gebruiker se tuisskerm gewys';

  @override
  String get adminGeneralSectionMaintenance => 'Onderhoudsmodus';

  @override
  String get adminGeneralMaintenanceMode =>
      'Plaas die bediener in onderhoudsmodus';

  @override
  String get adminGeneralMaintenanceModeHelp =>
      'Gebruikers sien net die onderhoudsboodskap.';

  @override
  String get adminGeneralMaintenanceMessage => 'Onderhoudsboodskap';

  @override
  String get adminGeneralMaintenanceMessageHelp =>
      'Laat dit leeg vir \'n algemene boodskap in elke gebruiker se taal.';

  @override
  String get adminGeneralSectionUpdates => 'Outomatiese opdaterings';

  @override
  String get adminGeneralAutoUpdate => 'Dateer die bediener outomaties op';

  @override
  String get adminGeneralAutoRestart =>
      'Herbegin outomaties om opdaterings toe te pas';

  @override
  String get adminGeneralAutoRestartHelp =>
      'Die bediener herbegin net wanneer geen gebruikers aktief is nie.';

  @override
  String adminTaskTriggerSystemEvent(String event) {
    return 'Ná \'n stelselgebeurtenis ($event)';
  }

  @override
  String get adminPluginNeedsPremiere =>
      'Vereis Emby Premiere ná \'n gratis proeftydperk van 14 dae';

  @override
  String get adminEmbyBackupsHelp =>
      'Emby maak rugsteune deur sy Backup & Restore-inprop.';

  @override
  String get adminEmbyBackupsNoPlugin =>
      'Die Backup & Restore-inprop is nie geïnstalleer nie. Installeer dit uit die inpropkatalogus om hierdie bediener te rugsteun.';

  @override
  String get adminEmbyBackupNow => 'Rugsteun nou';

  @override
  String get adminEmbyFullBackup => 'Volledige rugsteun';

  @override
  String get adminEmbyLightBackups => 'Databasisrugsteune';

  @override
  String adminEmbyBackupServerVersion(String version) {
    return 'Emby $version';
  }

  @override
  String adminEmbyRestoreConfirm(String name) {
    return 'Herstel $name? Dit vervang hierdie bediener se biblioteke, instellings, gebruikers en wagwoorde, en die bediener skakel af wanneer dit klaar is. Jy sal dit dalk self weer moet opstart.';
  }

  @override
  String get adminEmbyRestoreServerId => 'Herstel die bediener-ID';

  @override
  String get adminEmbyRestoreServerIdHelp =>
      'Skakel dit af wanneer jy dieselfde rugsteun op meer as een bediener herstel.';

  @override
  String get adminEmbyRestoreShuttingDown =>
      'Die herstel is klaar en die bediener skakel tans af. Skakel dit weer aan as dit nie vanself herbegin nie.';

  @override
  String get adminHiddenRemotely =>
      'Versteek op aanmeldskerms tydens afstandverbinding';

  @override
  String get adminHiddenFromUnusedDevices =>
      'Versteek op aanmeldskerms op toestelle waarop hulle nog nooit aangemeld het nie';

  @override
  String get adminSimultaneousStreamLimitHelp =>
      'Beperk hoeveel video\'s hierdie gebruiker gelyktydig kan speel.';

  @override
  String get adminUnlimited => 'Onbeperk';

  @override
  String get adminAutoRemoteQuality => 'Outomatiese afstandgehalte (Mbps)';

  @override
  String get adminAutoRemoteQualityHelp =>
      'Word op afstand gebruik wanneer die speler op outomatiese gehalte gestel is. Laat leeg om dit te bespeur.';

  @override
  String get adminAllowCameraUpload => 'Laat kamera-oplaai toe';

  @override
  String get adminAllowSubtitleDownloading =>
      'Laat aflaai van onderskrifte toe';

  @override
  String get adminAllowMediaConversion => 'Laat media-omskakeling toe';

  @override
  String get adminAllowSyncTranscoding =>
      'Laat aflaaie toe wat transkodering vereis';

  @override
  String get adminAllowSharingPersonalItems =>
      'Laat deel van afspeellyste met ander gebruikers toe';

  @override
  String get adminAllowPreferenceAccess =>
      'Laat toe om eie wagwoord en profielbeeld te verander';

  @override
  String get adminTagMode => 'Merkermodus';

  @override
  String get adminEmbyConnect => 'Emby Koppel';

  @override
  String get adminEmbyConnectUser =>
      'Emby Connect-gebruikersnaam of -e-posadres';

  @override
  String get adminEmbyConnectHelp =>
      'Laat hierdie gebruiker vanaf enige Emby-toepassing aanmeld sonder om die bedieneradres te ken.';

  @override
  String get adminEmbyConnectLink => 'Koppel';

  @override
  String get adminEmbyConnectUnlink => 'Ontkoppel';

  @override
  String get adminEmbyConnectLinked => 'Gekoppel aan Emby Connect';

  @override
  String get adminEmbyConnectPending =>
      'Uitnodiging gestuur. Die koppeling word voltooi sodra dit aanvaar word.';

  @override
  String get adminEmbyConnectUnlinked => 'Emby Connect-koppeling verwyder';

  @override
  String get adminEmbyConnectNotFound =>
      'Geen Emby Connect-rekening het daardie gebruikersnaam of e-posadres nie.';

  @override
  String get adminLibImportPlaylists => 'Voer afspeellyslêers in';

  @override
  String get adminLibExcludeFromSearch => 'Sluit van globale soektog uit';

  @override
  String get adminLibForcedSubtitlesOnly =>
      'Laai slegs gedwonge onderskrifte af';

  @override
  String get adminLibImportCollections =>
      'Voer versamelings vanaf metadata-aflaaiers in';

  @override
  String get adminLibThumbnailInterval => 'Tussenpose vir voorskouduimnaels';

  @override
  String adminLibThumbnailEverySeconds(int count) {
    return 'Elke $count sekondes';
  }

  @override
  String get adminLibThumbnailAtChapters => 'By hoofstukmerkers';

  @override
  String get adminLibSaveThumbnailsWithMedia =>
      'Stoor voorskouduimnaels in mediavouers';

  @override
  String get adminLibrarySectionMarkers => 'Intromerkers';

  @override
  String get adminLibIntroDetection => 'Bespeur intro\'s';

  @override
  String get adminLibIntroDetectionDuringScan =>
      'Bespeur intro\'s tydens die biblioteekskandering';

  @override
  String get adminProviderEmbyGuide => 'Emby-gidsdata';

  @override
  String get adminLiveTvEmbyGuideSelectLineup =>
      'Kies \'n kanaallys. As geeneen gelys word nie, gaan die poskode na. Kanaallyste vereis Emby Premiere.';

  @override
  String get adminLiveTvWakeServer => 'Maak die bediener wakker vir opnames';

  @override
  String get adminDrawerLiveTvChannels => 'Regstreekse TV-kanale';

  @override
  String get adminPageDescLiveTvChannels =>
      'Skakel kanale aan en af en stel hul volgorde in';

  @override
  String get adminLiveTvChannelsEmpty =>
      'Nog geen kanale nie. Dit verskyn hier sodra \'n ontvanger opgestel is en die bediener sy kanale ingevoer het.';

  @override
  String get adminTranscodingHwaAdvanced => 'Gevorderd';

  @override
  String get adminTranscodingHwaHelp =>
      'Met Gevorderd kan jy die hardewarekodeks kies en rangskik.';

  @override
  String get adminTranscodingHwDecoders => 'Voorkeur-hardewaredekodeerders';

  @override
  String get adminTranscodingHwEncoders => 'Voorkeur-hardeware-enkodeerders';

  @override
  String get adminTranscodingTempPathHelp =>
      'Waar die transkodeerder sy werklêers stoor. Laat dit leeg om die bediener se datavouer te gebruik.';

  @override
  String get adminTranscodingThrottleHelp =>
      'Vertraag transkodering sodra genoeg in die buffer is om CPU-gebruik te verminder.';

  @override
  String get adminTranscodingDownmixHelp =>
      'Verhoog die volume wanneer oudio afgemeng word. 1 behou die oorspronklike volume.';

  @override
  String get adminTranscodingFontExtraction =>
      'Laat intydse lettertipe-onttrekking toe';

  @override
  String get adminTranscodingMaxResolution => 'Maks. transkoderingsresolusie';

  @override
  String get adminTranscodingMaxResolutionHelp =>
      '\'n Limiet op elke transkodering, ongeag watter gehalte die toepassing aanvra.';

  @override
  String get adminTranscodingToneMapSoftware =>
      'Toonkartering in sagteware-transkodering';

  @override
  String get adminTranscodingToneMapHardware =>
      'Toonkartering in hardeware-transkodering';

  @override
  String get adminTranscodingToneMapHelp =>
      'Voorkom dat HDR-video dof en verbleik lyk wanneer dit getranskodeer word.';

  @override
  String get adminNetworkingLocalAddress => 'Plaaslike IP-adres';

  @override
  String get adminNetworkingLocalAddressHelp =>
      'Die plaaslike adres wat die bediener aan toepassings gee. Laat dit leeg om dit outomaties op te spoor.';

  @override
  String get adminNetworkingBehindProxy =>
      'HTTPS word deur \'n omgekeerde instaanbediener hanteer';

  @override
  String get adminNetworkingExternalDomain => 'Eksterne domein';

  @override
  String get adminNetworkingExternalDomainHelp =>
      '\'n Domein of dinamiese DNS-naam vir afstandverbindings, sonder die protokol of poort. \'n Pasgemaakte sertifikaat vereis dit.';

  @override
  String get adminNetworkingUpnp => 'Aktiveer outomatiese poortkartering';

  @override
  String get adminNetworkingUpnpHelp =>
      'Probeer om die openbare poort met UPnP na die plaaslike poort te karteer. Sommige roeteerders ondersteun dit nie.';

  @override
  String get adminNetworkingProxyHeaders =>
      'Lees instaanbediener-kopskrifte vir kliëntadresse';

  @override
  String get adminNetworkingProxyHeadersHelp =>
      'Gebruik kopskrifte soos X-Forwarded-For om elke kliënt se adres te vind. Skakel dit slegs agter \'n omgekeerde instaanbediener aan.';

  @override
  String get adminNetworkingProxyHeadersRemote =>
      'Slegs wanneer dit afstandadresse bevat';

  @override
  String get adminNetworkingIpv4Only => 'Gebruik IPv4 vir uitgaande versoeke';

  @override
  String get adminNetworkingIpv4OnlyHelp =>
      'Vir wanneer metadataverskaffers en ander dienste nie oor IPv6 bereik kan word nie.';

  @override
  String get adminOnePerLine => 'Een per reël';

  @override
  String get adminStreamingStreamLimit => 'Maks. gelyktydige videostrome';

  @override
  String get adminStreamingStreamLimitHelp =>
      'Hoeveel video\'s gelyktydig op die bediener kan speel. 0 beteken geen limiet nie.';

  @override
  String get adminSyncJobsConversions => 'Omskakelingstake';

  @override
  String get adminSyncJobsDownloads => 'Aflaaitake';

  @override
  String get adminSyncJobsEmpty => 'Geen take nie';

  @override
  String get adminSyncJobCancel => 'Kanselleer taak';

  @override
  String adminSyncJobCancelConfirm(String name) {
    return 'Kanselleer $name en verwyder dit uit die lys?';
  }

  @override
  String get adminSyncJobConverting => 'Skakel tans om';

  @override
  String get adminSyncJobReady => 'Gereed om oor te dra';

  @override
  String get adminSyncJobTransferring => 'Dra tans oor';

  @override
  String get adminSyncJobCompletedWithError => 'Voltooi met foute';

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
  String get adminDrawerDatabase => 'Databasis';

  @override
  String get adminPageDescDatabase => 'Kasgrootte en onderhoud';

  @override
  String get adminDatabaseWarning =>
      'Hierdie is gevorderde opsies. Laat dit op die verstekwaardes tensy jy \'n rede het om dit te verander.';

  @override
  String get adminDatabaseCacheSize => 'Databasiskasgrootte (MB)';

  @override
  String get adminDatabaseCacheSizeHelp =>
      'Hoeveel van elke databasislêer die bediener in geheue hou. Meer kan die bediener vinniger maak. Tree in werking ná \'n herbegin.';

  @override
  String get adminDatabaseOptimize =>
      'Optimaliseer die databasis wanneer die bediener afskakel';

  @override
  String get adminDatabaseOptimizeHelp =>
      'Gewoonlik doen dit niks nie, maar nou en dan voer dit \'n ontleding uit wat die bediener se navrae help. Afskakelings kan langer duur.';

  @override
  String get adminDatabaseAnalysisLimit => 'Rylimiet vir ontleding';

  @override
  String get adminDatabaseAnalysisLimitHelp =>
      'Ongeveer hoeveel rye van elke indeks die optimaliseringsstap lees. Meer rye werk beter, maar kan afskakelings vertraag.';

  @override
  String get adminDatabaseVacuum =>
      'Kompakteer die databasis tydens die volgende opstart';

  @override
  String get adminDatabaseVacuumHelp =>
      'Herbou die databasislêer sodat dit die minste spasie opneem, wat werkverrigting kan verbeter. Die bediener kan nie gebruik word terwyl dit loop nie en wys geen vordering nie; moet dit dus nie dwing om te sluit nie. Dit skakel ná daardie opstart self weer af.';

  @override
  String get adminDrawerCinemaIntros => 'Bioskoopintro\'s';

  @override
  String get adminPageDescCinemaIntros => 'Lokprente en intro\'s voor afspeel';

  @override
  String get adminCinemaIntrosPlayBefore => 'Speel intro\'s voor';

  @override
  String get adminCinemaIntrosUpcoming =>
      'Sluit lokprente van nuwe en opkomende rolprente in';

  @override
  String get adminCinemaIntrosOlder => 'Sluit lokprente van ouer rolprente in';

  @override
  String get adminCinemaIntrosLibrary =>
      'Sluit lokprente van rolprente in my biblioteke in';

  @override
  String get adminCinemaIntrosLibraryHelp =>
      'Vereis dat plaaslike lokprente opgestel is.';

  @override
  String get adminCinemaIntrosCount => 'Aantal lokprente om te speel';

  @override
  String get adminCinemaIntrosParental => 'Slim ouerbeheer';

  @override
  String get adminCinemaIntrosParentalHelp =>
      'Kies slegs lokprente met dieselfde of \'n laer gradering as dit wat gekyk word.';

  @override
  String get adminCinemaIntrosUnwatchedOnly =>
      'Speel intro\'s slegs voor ongekykte inhoud';

  @override
  String get adminCinemaIntrosSimilarOnly =>
      'Speel slegs lokprente wat soortgelyk is aan dit wat gekyk word';

  @override
  String get adminCinemaIntrosSimilarOnlyHelp =>
      'Gegrond op gedeelde genres, merkers, ateljees en so meer.';

  @override
  String get adminCinemaIntrosCustom => 'Pasgemaakte intro\'s';

  @override
  String get adminCinemaIntrosCustomPath => 'Vouer vir pasgemaakte intro\'s';

  @override
  String get adminCinemaIntrosCustomPathHelp =>
      '\'n Vouer met video\'s. Een word lukraak gekies en ná die lokprente gespeel.';

  @override
  String get adminCinemaIntrosCodecPath => 'Vouer vir kodekintro\'s';

  @override
  String get adminCinemaIntrosCodecPathHelp =>
      '\'n Vouer met video\'s. Een waarvan die lêernaam met die videokodek, oudiokodek, oudioprofiel of \'n merker ooreenstem, word voor die hoofrolprent gespeel.';

  @override
  String get adminDrawerDlna => 'DLNA';

  @override
  String get adminPageDescDlna => 'Speel na en die DLNA-bediener';

  @override
  String get adminDlnaPlayTo => 'Aktiveer Speel na vir DLNA';

  @override
  String get adminDlnaPlayToHelp =>
      'Emby kan toestelle op jou netwerk vind en dit op afstand beheer.';

  @override
  String get adminDlnaServer => 'Aktiveer die DLNA-bediener';

  @override
  String get adminDlnaServerHelp =>
      'Laat die bediener media na DLNA-toestelle stroom.';

  @override
  String get adminDlnaDefaultUser => 'Verstekgebruiker';

  @override
  String get adminDlnaDefaultUserHelp =>
      'Wie se biblioteke gekoppelde toestelle sien. \'n Toestelprofiel kan dit oorheers.';

  @override
  String get adminDlnaDebugLog => 'Aktiveer DLNA-ontfoutingslogboek';

  @override
  String get adminDlnaDebugLogHelp =>
      'Skep groot loglêers. Skakel dit slegs aan terwyl jy probleme oplos.';

  @override
  String get adminDrawerCameraUpload => 'Kamera-oplaai';

  @override
  String get adminPageDescCameraUpload =>
      'Waar foto\'s vanaf fone gestoor word';

  @override
  String get adminCameraUploadPath => 'Vouer vir kamera-oplaai';

  @override
  String get adminCameraUploadPathHelp =>
      'Laat dit leeg om die verstekvouer te gebruik. \'n Pasgemaakte vouer moet ook as \'n biblioteek bygevoeg word.';

  @override
  String get adminCameraUploadSubfolders =>
      'Skep \'n subvouer vir elke toestel';

  @override
  String get adminDrawerConversions => 'Omskakelings';

  @override
  String get adminPageDescConversions => 'Omgeskakelde media en aflaaie';

  @override
  String get adminConversionsTempPath => 'Vouer vir tydelike lêers';

  @override
  String get adminConversionsTempPathHelp =>
      'Waar media gestoor word terwyl dit omgeskakel word.';

  @override
  String get adminConversionsFullSpeed => 'Skakel teen volle spoed om';

  @override
  String get adminConversionsFullSpeedHelp =>
      'Omskakelings loop by verstek stadig om die belasting laag te hou.';

  @override
  String get adminDrawerPremiere => 'Emby Premiere';

  @override
  String get adminPageDescPremiere => 'Lisensiestatus en -sleutel';

  @override
  String get adminPremiereActive => 'Premiere is aktief op hierdie bediener.';

  @override
  String get adminPremiereInactive =>
      'Hierdie bediener het geen Premiere-sleutel nie.';

  @override
  String get adminPremiereKeyInvalid =>
      '\'n Sleutel is ingestel, maar is nie aktief nie. Dit is dalk verkeerd ingetik of het verval.';

  @override
  String get adminPremiereCurrentKey => 'Huidige sleutel';

  @override
  String get adminPremiereNewKey => 'Nuwe sleutel';

  @override
  String get adminPremiereNewKeyHint =>
      'Plak die sleutel uit jou Emby Premiere-e-pos.';

  @override
  String get adminPremiereSaveKey => 'Stoor sleutel';

  @override
  String get adminPremiereRemoveKey => 'Verwyder sleutel';

  @override
  String get adminPremiereKeyRejected =>
      'Emby het die sleutel gestoor, maar het dit nie aanvaar nie.';

  @override
  String get adminPremiereLoadFailed => 'Kon nie die Premiere-status laai nie';

  @override
  String get embyPremiereRequiredTitle => 'Emby Premiere vereis';

  @override
  String get embyPremiereRequiredBody =>
      'Dit vereis \'n aktiewe Emby Premiere-intekening op die bediener.';

  @override
  String get embyPremiereRequiredSaveBody =>
      'Dit vereis \'n aktiewe Emby Premiere-intekening. Emby behou die instelling, maar sal dit nie gebruik totdat Premiere aktief is nie.';

  @override
  String get embyPremiereLearnMore => 'Kom meer te wete';

  @override
  String get embyPremiereSaveAnyway => 'Stoor in elk geval';

  @override
  String get embyPremiereEnterKey => 'Voer sleutel in';

  @override
  String get adminPremiereNote =>
      'Vereis Emby Premiere. Die bediener behou hierdie instelling, maar sal dit nie gebruik totdat Premiere aktief is nie.';

  @override
  String adminExternalIdLabel(String name) {
    return '$name-ID';
  }

  @override
  String get adminExternalIdTypePerson => 'Persoon';

  @override
  String get adminExternalIdTypeArtist => 'Kunstenaar';

  @override
  String get adminExternalIdTypeAlbumArtist => 'Albumkunstenaar';

  @override
  String get adminExternalIdTypeOtherArtist => 'Ander kunstenaar';

  @override
  String get adminExternalIdTypeReleaseGroup => 'Vrystellingsgroep';

  @override
  String get adminExternalIdTypeBook => 'Boek';

  @override
  String get adminPlaybackHwAccelWarning =>
      'Hardewareversnelling kan op sommige stelsels onstabiel wees. Hou die bedryfstelsel en videodrywers op datum, en stel dit terug na Geen as video ophou speel.';

  @override
  String get adminLibMetadataChangeHelp =>
      'Wysigings aan metadata-instellings geld vir nuwe inhoud. Om bestaande inhoud op te dateer, verfris dit vanaf die besonderhedebladsy of verfris die biblioteek.';

  @override
  String get adminLibFetcherSettings => 'Ophaalinstellings';

  @override
  String adminLibImageOptionsTitle(String type) {
    return 'Beeldopsies vir $type';
  }

  @override
  String get adminLibFetchImages => 'Haal beelde op';

  @override
  String get adminLibMaxBackdrops => 'Maksimum getal agtergrondbeelde per item';

  @override
  String get adminLibMinBackdropWidth =>
      'Minimum aflaaiwydte vir agtergrondbeelde';

  @override
  String get adminImageTypeArt => 'Clearart';

  @override
  String get adminImageTypeBox => 'Boks';

  @override
  String get adminImageTypeBoxRear => 'Boks (agterkant)';

  @override
  String get adminImageTypeDisc => 'Skyf';

  @override
  String get adminImageTypeMenu => 'Kieslys';

  @override
  String get adminActivityMediaDetails => 'Mediabesonderhede';

  @override
  String get adminNetworkingOtherPublishedUriHint =>
      'bv. 192.168.1.0/24=http://192.168.1.5:8096';

  @override
  String get adminMetadataFieldOriginalLanguage => 'Oorspronklike taal';

  @override
  String get adminMetadataFieldDateAdded => 'Datum bygevoeg';

  @override
  String get adminMetadataFieldArtists => 'Kunstenaars';

  @override
  String get adminMetadataFieldAlbumArtists => 'Albumkunstenaars';

  @override
  String get adminMetadataFieldAlbum => 'Album';

  @override
  String get adminMetadataFieldSeriesName => 'Reeksnaam';

  @override
  String get adminMetadataFieldEpisodeNumber => 'Episodenommer';

  @override
  String get adminMetadataFieldSeasonNumber => 'Seisoennommer';

  @override
  String get adminMetadataFieldTrackNumber => 'Snitnommer';

  @override
  String get adminMetadataFieldDiscNumber => 'Skyfnommer';

  @override
  String get adminMetadataFieldAirTime => 'Uitsaaityd';

  @override
  String get adminMetadataFieldRuntime => 'Looptyd in minute';

  @override
  String get adminMetadataFieldPlaceOfBirth => 'Geboorteplek';

  @override
  String get adminMetadataFieldBirthDate => 'Geboortedatum';

  @override
  String get adminMetadataFieldBirthYear => 'Geboortejaar';

  @override
  String get adminMetadataFieldDeathDate => 'Sterfdatum';

  @override
  String get adminMetadataFieldAspectRatio => 'Oorspronklike aspekverhouding';

  @override
  String get adminMetadataFieldAirsBeforeSeason => 'Uitgesaai voor seisoen';

  @override
  String get adminMetadataFieldAirsAfterSeason => 'Uitgesaai ná seisoen';

  @override
  String get adminMetadataFieldAirsBeforeEpisode => 'Uitgesaai voor episode';

  @override
  String get adminMetadataNamesHelp => 'Skei verskeie name met \'n kommapunt.';

  @override
  String get adminMetadataSectionRatings => 'Graderings';

  @override
  String get adminMetadataItemLocked =>
      'Hierdie item se metadata is gesluit. Ontsluit dit voordat jy dit identifiseer.';

  @override
  String get adminMetadataNameOrIdRequired =>
      'Voer \'n naam of \'n eksterne ID in.';

  @override
  String get adminLibMetadataReaders => 'Metadatalesers';

  @override
  String adminLibSimilarProvidersFor(String type) {
    return 'Verskaffers van soortgelyke items: $type';
  }

  @override
  String get adminLibMediaSegmentProviders => 'Verskaffers van mediasegmente';

  @override
  String get adminLibEnableLibrary => 'Aktiveer die biblioteek';

  @override
  String get adminLibEnableLibraryHelp =>
      'As jy die biblioteek deaktiveer, word dit uit alle gebruikersaansigte versteek.';

  @override
  String get adminLibSaveLyricsWithMedia => 'Stoor lirieke in mediavouers';

  @override
  String get adminLibUseCustomTagDelimiters =>
      'Gebruik pasgemaakte merkerskeier';

  @override
  String get adminLibCustomTagDelimiters => 'Pasgemaakte merkerskeier';

  @override
  String get adminLibCustomTagDelimitersHelp =>
      'Karakters wat as skeiers gebruik word om merkers te skei.';

  @override
  String get adminLibDelimiterWhitelist => 'Witlys van skeiers';

  @override
  String get adminLibDelimiterWhitelistHelp =>
      'Items wat van merkersplitsing uitgesluit moet word, een per reël.';

  @override
  String get adminLibDownloadLanguages => 'Aflaaitale';

  @override
  String get adminLibraryFolderRequired =>
      'Voeg minstens een vouer by hierdie biblioteek.';

  @override
  String get adminRenameLibraryWarning =>
      'As jy \'n biblioteek hernoem, gaan al sy metadata verlore. Gaan versigtig voort.';

  @override
  String adminDeleteLibraryConfirm(String name) {
    return 'Verwyder die biblioteek \"$name\"? Lêers op skyf word nie uitgevee nie.';
  }

  @override
  String get adminDeleteLibraryLocations =>
      'Hierdie medialiggings sal uit die biblioteek verwyder word:';

  @override
  String get adminRefreshMode => 'Verfrismodus';

  @override
  String get adminRefreshModeScan => 'Skandeer vir nuwe en bygewerkte lêers';

  @override
  String get adminRefreshModeMissing => 'Soek na ontbrekende metadata';

  @override
  String get adminReplaceTrickplayImages =>
      'Vervang bestaande trickplay-beelde';

  @override
  String get adminRefreshDialogHelp =>
      'Metadata word verfris op grond van die instellings en internetdienste wat in die kontroleskerm geaktiveer is.';

  @override
  String adminActivityCount(String shown, String total) {
    return '$shown van $total';
  }

  @override
  String get adminLiveTvTabSources => 'Ontvangers en gids';

  @override
  String get adminLiveTvTabRecordings => 'Opnames';

  @override
  String get adminLiveTvAddTuner => 'Voeg ontvangertoestel by';

  @override
  String get adminLiveTvEditTuner => 'Wysig ontvangertoestel';

  @override
  String get adminLiveTvTunerType => 'Ontvangertipe';

  @override
  String get adminLiveTvDetectDevices => 'Bespeur my toestelle';

  @override
  String get adminLiveTvNoNewDevices => 'Geen nuwe toestelle gevind nie';

  @override
  String get adminLiveTvDrmNote => 'Kanale met DRM sal nie ingevoer word nie.';

  @override
  String get adminLiveTvTunerSaved => 'Ontvanger gestoor';

  @override
  String get adminLiveTvDeleteTuner => 'Vee ontvangertoestel uit';

  @override
  String get adminLiveTvDeleteTunerConfirm =>
      'Is jy seker jy wil hierdie ontvangertoestel uitvee?';

  @override
  String get adminLiveTvDeleteProvider => 'Vee gidsverskaffer uit';

  @override
  String get adminLiveTvDeleteProviderConfirm =>
      'Is jy seker jy wil hierdie gidsverskaffer uitvee?';

  @override
  String get adminLiveTvProviderSaved => 'Gidsverskaffer gestoor';

  @override
  String get adminLiveTvAddProvider => 'Voeg verskaffer by';

  @override
  String get adminLiveTvRefreshGuide => 'Verfris gidsdata';

  @override
  String get adminLiveTvMapChannels => 'Koppel kanale';

  @override
  String get adminLiveTvNoTunerChannels => 'Geen ontvangerkanale gevind nie';

  @override
  String get adminLiveTvXmltvPathHelp =>
      '\'n Pad of URL na \'n XMLTV-lêer. Die bediener lees dit en kontroleer dit vir opdaterings. Jy is verantwoordelik daarvoor om die lêer te skep en by te werk.';

  @override
  String adminLiveTvSdCreateAccount(String url) {
    return 'Skep \'n rekening by $url';
  }

  @override
  String get adminLiveTvSdSignIn => 'Meld aan';

  @override
  String get adminLiveTvSdLineup => 'Kanaallys';

  @override
  String get adminLiveTvSdSelectLineup =>
      'Kies \'n kanaallys. As geeneen gelys word nie, gaan jou gebruikersnaam, wagwoord en poskode na.';

  @override
  String get adminLiveTvGuideDays => 'Aantal dae se gidsdata om af te laai';

  @override
  String get adminLiveTvGuideDaysHelp =>
      'Meer dae laat jou verder vooruit skeduleer en meer programme sien, maar die aflaai neem langer. Outomaties kies \'n waarde op grond van die aantal kanale.';

  @override
  String get adminLiveTvRecordingPath => 'Verstek opnamepad';

  @override
  String get adminLiveTvRecordingPathHelp =>
      'Waar opnames gestoor word. As dit leeg is, word die bediener se programdatavouer gebruik.';

  @override
  String get adminLiveTvStartWhenPossible => 'Begin wanneer moontlik';

  @override
  String get adminLiveTvStopWhenPossible => 'Stop wanneer moontlik';

  @override
  String get adminLiveTvMinutesBefore => 'minute vooraf';

  @override
  String get adminLiveTvMinutesAfter => 'minute agterna';

  @override
  String get adminLiveTvSectionGuide => 'Gidsdata';

  @override
  String get adminLiveTvSectionDefaultRecording => 'Verstek opname-instellings';

  @override
  String get adminLiveTvSectionMetadata => 'Opnamemetadata';

  @override
  String adminUserLastActivity(String time) {
    return 'Laaste aktiwiteit $time';
  }

  @override
  String get adminCurrentPassword => 'Huidige wagwoord';

  @override
  String get adminChannelAccess => 'Kanaaltoegang';

  @override
  String get adminDeviceAccess => 'Toesteltoegang';

  @override
  String get adminDeleteFromAllLibraries => 'Alle biblioteke';

  @override
  String get adminUserDisabledBanner =>
      'Hierdie gebruiker is gedeaktiveer. Skakel Gedeaktiveer onder Toestemmings af om die gebruiker weer te laat aanmeld.';

  @override
  String get adminNewPasswordEmpty => 'Nuwe wagwoord kan nie leeg wees nie';

  @override
  String get adminScheduleStartBeforeEnd =>
      'Die begintyd moet voor die eindtyd wees';

  @override
  String get adminDashboardAlerts => 'Waarskuwings';

  @override
  String get adminSessionGoHome => 'Gaan na tuisskerm';

  @override
  String get adminPlayMethodRemux => 'Hermuks tans';

  @override
  String get adminPlayMethodDirectStream => 'Stroom tans direk';

  @override
  String get adminPlayMethodDirectPlay => 'Speel tans direk';

  @override
  String get adminLogLevelTrace => 'Nasporing';

  @override
  String get adminLogLevelDebug => 'Ontfouting';

  @override
  String get adminLogLevelInformation => 'Inligting';

  @override
  String get adminLogLevelWarning => 'Waarskuwing';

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
    return 'Laas uitgevoer $time en het $duration geduur.';
  }

  @override
  String get adminTaskResultFailed => 'Misluk';

  @override
  String get adminTaskResultCancelled => 'Gekanselleer';

  @override
  String get adminTaskResultAborted => 'Afgebreek deur bedienerafskakeling';

  @override
  String adminDurationSecondsShort(String seconds) {
    return '${seconds}s';
  }

  @override
  String get adminDeleteTaskTrigger => 'Vee taaksneller uit';

  @override
  String get adminDeleteTaskTriggerConfirm =>
      'Is jy seker jy wil hierdie taaksneller uitvee?';

  @override
  String adminTaskTriggerEveryMinutes(String minutes) {
    return 'Elke $minutes minute';
  }

  @override
  String adminTaskTriggerEveryHours(String hours) {
    return 'Elke $hours uur';
  }

  @override
  String adminTaskMinutesValue(String minutes) {
    return '$minutes minute';
  }

  @override
  String adminTaskHoursValue(String hours) {
    return '$hours uur';
  }

  @override
  String get adminTimeLimitHours => 'Tydsbeperking (ure)';

  @override
  String get adminTranscodingDecodingFor => 'Aktiveer hardewaredekodering vir';

  @override
  String get adminTranscodingThreadCountHelp =>
      'Die maksimum aantal drade wat \'n transkodering kan gebruik. Minder drade verlaag SVE-gebruik, maar kan te stadig wees vir gladde afspeel.';

  @override
  String get adminTranscodingThreadMax => 'Maks';

  @override
  String get adminTranscodingFfmpegPath => 'FFmpeg-pad';

  @override
  String get adminTranscodingFfmpegPathHelp =>
      'Die FFmpeg wat die bediener uitvoer. Dit word op die bediener ingestel, nie hier nie.';

  @override
  String get adminTranscodingAudioSeek => 'Oudio-soekstrategie';

  @override
  String get adminTranscodingAudioSeekHelp =>
      'Hoe die bediener oudio hanteer wanneer jy in \'n HLS-stroom soek.';

  @override
  String get adminTranscodingTrimCopiedAudio => 'Knip gekopieerde oudio';

  @override
  String get adminTranscodingTranscodeAudio => 'Transkodeer oudio';

  @override
  String get adminResumeMinAudiobookMinutes =>
      'Minimum hervattyd vir oudioboeke (minute)';

  @override
  String get adminResumeMinAudiobookHelp =>
      'Oudioboeke wat voor hierdie tyd gestop word, tel as ongespeel.';

  @override
  String get adminResumeAudiobookRemaining =>
      'Oorblywende minute om oudioboek te hervat';

  @override
  String get adminResumeAudiobookRemainingHelp =>
      'Oudioboeke wat met minder as soveel minute oor gestop word, tel as gespeel.';

  @override
  String get adminBrandingSplashSection => 'Opstartskerm';

  @override
  String get adminBrandingSectionWebClient => 'Webkliënt';

  @override
  String get adminBrandingSplashSizeHint =>
      'Pasgemaakte beelde moet \'n beeldverhouding van 16x9 hê en \'n minimum grootte van 1920x1080.';

  @override
  String get adminNetworkingSectionServerAddress => 'Bedieneradres-instellings';

  @override
  String get adminNetworkingSectionHttps => 'HTTPS-instellings';

  @override
  String get adminNetworkingSectionRemoteAccess =>
      'Instellings vir afstandstoegang';

  @override
  String get adminNetworkingSectionIpProtocols => 'IP-protokolle';

  @override
  String get adminNetworkingSectionDiscovery => 'Netwerkontdekking';

  @override
  String get adminNetworkingSectionFirewall =>
      'Instellings vir brandmuur en instaanbediener';

  @override
  String get adminNetworkingLocalHttpPort => 'Plaaslike HTTP-poortnommer';

  @override
  String get adminNetworkingLocalHttpPortHelp =>
      'Die TCP-poortnommer vir die HTTP-bediener.';

  @override
  String get adminNetworkingEnableHttpsHelp =>
      'Luister op die HTTPS-poort. \'n Geldige sertifikaat moet ook ingestel wees voordat dit in werking tree.';

  @override
  String get adminNetworkingLocalHttpsPort => 'Plaaslike HTTPS-poortnommer';

  @override
  String get adminNetworkingLocalHttpsPortHelp =>
      'Die TCP-poortnommer vir die HTTPS-bediener.';

  @override
  String get adminNetworkingBaseUrlHelp =>
      'Voeg \'n subgids by die bediener-URL, byvoorbeeld https://example.com/jellyfin.';

  @override
  String get adminNetworkingBindAddress => 'Bind aan plaaslike netwerkadres';

  @override
  String get adminNetworkingBindAddressHelp =>
      'Oorskryf die plaaslike IP-adres van die HTTP-bediener. Laat dit leeg om aan alle adresse te bind. \'n Verandering vereis \'n herbegin.';

  @override
  String get adminNetworkingLanNetworksHelp =>
      'IP-adresse of IP/netmasker-inskrywings van netwerke wat vir bandwydte- en afstandstoegangsbeperkings as plaaslik beskou word. Laat dit leeg om alle RFC1918-adresse as plaaslik te beskou.';

  @override
  String get adminNetworkingKnownProxiesHelp =>
      'IP-adresse of gasheernames van die instaanbedieners voor hierdie bediener. Nodig om X-Forwarded-For-opskrifte te lees. \'n Verandering vereis \'n herbegin.';

  @override
  String get adminNetworkingCustomCertPath => 'Pasgemaakte SSL-sertifikaatpad';

  @override
  String get adminNetworkingCertPathHelp =>
      'Pad na \'n PKCS #12-lêer met \'n sertifikaat en privaatsleutel, vir TLS op \'n pasgemaakte domein.';

  @override
  String get adminNetworkingCertPasswordHelp =>
      'Voer die wagwoord in as jou sertifikaat een nodig het.';

  @override
  String get adminNetworkingAllowRemote =>
      'Laat afstandsverbindings met hierdie bediener toe';

  @override
  String get adminNetworkingAllowRemoteHelp =>
      'Wanneer dit afgeskakel is, word alle afstandsverbindings geblokkeer.';

  @override
  String get adminNetworkingRemoteIpFilterHelp =>
      'IP-adresse of IP/netmasker-inskrywings van afstandsnetwerke. Laat dit leeg om alle afstandsadresse toe te laat.';

  @override
  String get adminNetworkingRemoteIpFilterMode =>
      'Filtermodus vir afstands-IP-adresse';

  @override
  String get adminNetworkingPublicHttpPortHelp =>
      'Die openbare poort wat na die plaaslike HTTP-poort gekarteer word.';

  @override
  String get adminNetworkingPublicHttpsPortHelp =>
      'Die openbare poort wat na die plaaslike HTTPS-poort gekarteer word.';

  @override
  String get adminNetworkingAutoDiscoveryLabel => 'Aktiveer outo-ontdekking';

  @override
  String get adminNetworkingAutoDiscoveryHelp =>
      'Laat toepassings toe om hierdie bediener op UDP-poort 7359 te vind.';

  @override
  String get adminNetworkingSamePublishedUri =>
      'Gebruik dieselfde gepubliseerde bediener-URI vir interne en eksterne toegang';

  @override
  String get adminNetworkingPublishedUri => 'Gepubliseerde bediener-URI';

  @override
  String get adminNetworkingPublishedUriHelp =>
      'Oorskryf die URI wat die bediener uitgee, gegrond op die koppelvlak of die kliënt se IP-adres.';

  @override
  String get adminNetworkingInternalUri => 'Interne URI';

  @override
  String get adminNetworkingInternalUriHelp =>
      'Gepubliseerde bediener-URI vir interne toegang.';

  @override
  String get adminNetworkingExternalUri => 'Eksterne URI';

  @override
  String get adminNetworkingExternalUriHelp =>
      'Gepubliseerde bediener-URI vir eksterne toegang.';

  @override
  String get adminNetworkingOtherPublishedUris => 'Ander gepubliseerde URI\'s';

  @override
  String get adminNetworkingOtherPublishedUrisHelp =>
      'URI\'s vir een subnet of koppelvlak, geskryf as subnet=URI.';

  @override
  String get adminBackupsHelp =>
      'Skep en herstel momentopnames van jou bediener. Dit kan die databasis, metadata, onderskrifte en trickplay-beelde insluit.';

  @override
  String get adminBackupDisclaimer =>
      'Afhangende van die grootte van jou biblioteek kan die rugsteun \'n rukkie duur.';

  @override
  String get adminBackupTasksWarningTitle =>
      'Geskeduleerde take word tans uitgevoer';

  @override
  String get adminBackupTasksWarning =>
      'Stop hierdie take of wag totdat dit klaar is voordat jy \'n rugsteun skep.';

  @override
  String get adminBackupArchiveNotFound =>
      'Die bediener kon nie hierdie rugsteunargief vind nie.';

  @override
  String get adminRestoreInProgress => 'Herstel tans';

  @override
  String get adminRestoreWaitingForServer =>
      'Wag tans dat die bediener weer beskikbaar is.';

  @override
  String get adminRestoreSucceeded => 'Herstel voltooi';

  @override
  String get adminLogWatch => 'Kyk';

  @override
  String get adminLogStopWatching => 'Hou op kyk';

  @override
  String get adminPluginInstallConfirmTitle => 'Bevestig inpropinstallasie';

  @override
  String get adminPluginInstallDisclaimer =>
      'Die installering van \'n derdeparty-inprop hou risiko\'s in. Dit kan onstabiele of kwaadwillige kode bevat en kan enige tyd verander. Installeer slegs inproppe van outeurs wat jy vertrou, en maak seker jy weet wat dit kan doen, soos om eksterne dienste te raadpleeg, biblioteekskanderings te vertraag of agtergrondtake by te voeg.';

  @override
  String get adminGroupOverview => 'Oorsig';

  @override
  String get adminGroupLibrary => 'Biblioteek';

  @override
  String get adminGroupPlayback => 'Afspeel';

  @override
  String get adminGroupPeople => 'Mense';

  @override
  String get adminGroupSystem => 'Stelsel';

  @override
  String get adminAreasLabel => 'Admin-afdelings';

  @override
  String get adminPagesLabel => 'Bladsye';

  @override
  String get adminPageDescDashboard =>
      'Bedienergesondheid, sessies en onlangse aktiwiteit';

  @override
  String get adminPageDescAnalytics => 'Biblioteekgroottes, kodeks en formate';

  @override
  String get adminPageDescActivity => 'Alles wat op die bediener gebeur het';

  @override
  String get adminPageDescTasks => 'Skanderings, opruimings en hul snellers';

  @override
  String get adminPageDescLibraries =>
      'Vouers, skandeerders en metadata-ophalers';

  @override
  String get adminPageDescDisplay => 'Hoe biblioteke aan gebruikers gewys word';

  @override
  String get adminPageDescMetadata => 'Verstektaal, land en beelde';

  @override
  String get adminPageDescNfo => 'Lees en stoor van Kodi NFO-lêers';

  @override
  String get adminPageDescLiveTv => 'Instemmers, gidsdata en opnames';

  @override
  String get adminPageDescTranscoding =>
      'Hardewareversnelling, enkodeerders, toonkartering';

  @override
  String get adminPageDescResume => 'Wanneer items as begin of gespeel tel';

  @override
  String get adminPageDescStreaming => 'Bistempobeperking vir afstandstoegang';

  @override
  String get adminPageDescTrickplay => 'Soekvoorskou-duimnaels';

  @override
  String get adminPageDescUsers => 'Rekeninge, toegang en ouerbeheer';

  @override
  String get adminPageDescDevices => 'Aangemelde toestelle en hul name';

  @override
  String get adminPageDescApiKeys => 'Sleutels vir toepassings en skripte';

  @override
  String get adminPageDescSettings =>
      'Bedienernaam, taal, paaie, werkverrigting';

  @override
  String get adminPageDescBranding =>
      'Aanmeldboodskap, pasgemaakte CSS, opstartskerm';

  @override
  String get adminPageDescNetworking => 'Poorte, HTTPS, LAN en afstandstoegang';

  @override
  String get adminPageDescPlugins => 'Geïnstalleerde inproppe en die katalogus';

  @override
  String get adminPageDescRepositories => 'Waar inproppe vandaan kom';

  @override
  String get adminPageDescBackups => 'Skep en herstel bedienerrugsteune';

  @override
  String get adminPageDescLogs => 'Bedienerloglêers';

  @override
  String adminSearchSettingsHint(int count) {
    return 'Soek $count instellings';
  }

  @override
  String get adminSearchNoResults => 'Geen ooreenstemmende instellings nie';

  @override
  String get adminSearchClear => 'Maak soekveld skoon';

  @override
  String get adminUnsavedChanges => 'Ongestoorde wysigings';

  @override
  String get adminDiscard => 'Verwerp';

  @override
  String get adminLeaveTitle => 'Verwerp ongestoorde wysigings?';

  @override
  String get adminLeaveMessage =>
      'Die wysigings op hierdie bladsy is nog nie gestoor nie.';

  @override
  String get adminKeepEditing => 'Hou aan wysig';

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
  String get adminMetadataFieldCustomRating => 'Pasgemaakte gradering';

  @override
  String get adminMetadataFieldTagline => 'Byskrif';

  @override
  String get adminMetadataFieldOverview => 'Oorsig';

  @override
  String get adminMetadataFieldDisplayOrder => 'Vertoonvolgorde';

  @override
  String get adminMetadataDisplayOrderAired => 'Uitgesaai';

  @override
  String get adminMetadataDisplayOrderOriginalAirDate =>
      'Oorspronklike uitsaaidatum';

  @override
  String get adminMetadataDisplayOrderAbsolute => 'Absoluut';

  @override
  String get adminMetadataDisplayOrderDvd => 'DVD';

  @override
  String get adminMetadataDisplayOrderDigital => 'Digitaal';

  @override
  String get adminMetadataDisplayOrderStoryArc => 'Storielyn';

  @override
  String get adminMetadataDisplayOrderProduction => 'Produksie';

  @override
  String get adminMetadataDisplayOrderTv => 'TV';

  @override
  String get adminMetadataDisplayOrderAlternate => 'Alternatief';

  @override
  String get adminMetadataDisplayOrderRegional => 'Streeksgewys';

  @override
  String get adminMetadataDisplayOrderAlternateDvd => 'Alternatiewe DVD';

  @override
  String get adminMetadataDisplayOrderDateModified => 'Datum gewysig';

  @override
  String get adminMetadataDisplayOrderSortName => 'Sorteernaam';

  @override
  String get adminMetadataDisplayOrderReleaseDate => 'Vrystellingsdatum';

  @override
  String get adminMetadataSettings => 'Metadata-instellings';

  @override
  String get adminMetadataDownloadLanguage => 'Voorkeuraflaaitaal';

  @override
  String get adminMetadataCountryRegion => 'Land/streek';

  @override
  String get adminMetadataInheritHelp =>
      'Laat dit op Verstek om die instelling van \'n oueritem of van die bedienerverstek te erf.';

  @override
  String get adminMetadataField3DFormat => '3D-formaat';

  @override
  String get adminMetadataPersonKindActor => 'Akteur';

  @override
  String get adminMetadataPersonKindDirector => 'Regisseur';

  @override
  String get adminMetadataPersonKindComposer => 'Komponis';

  @override
  String get adminMetadataPersonKindWriter => 'Skrywer';

  @override
  String get adminMetadataPersonKindGuestStar => 'Gasster';

  @override
  String get adminMetadataPersonKindProducer => 'Vervaardiger';

  @override
  String get adminMetadataPersonKindConductor => 'Dirigent';

  @override
  String get adminMetadataPersonKindLyricist => 'Liriekskrywer';

  @override
  String get adminMetadataPersonKindArranger => 'Verwerker';

  @override
  String get adminMetadataPersonKindEngineer => 'Ingenieur';

  @override
  String get adminMetadataPersonKindMixer => 'Menger';

  @override
  String get adminMetadataPersonKindRemixer => 'Hermenger';

  @override
  String get adminMetadataPersonKindCreator => 'Skepper';

  @override
  String get adminMetadataPersonKindArtist => 'Kunstenaar';

  @override
  String get adminMetadataPersonKindAlbumArtist => 'Albumkunstenaar';

  @override
  String get adminMetadataPersonKindAuthor => 'Skrywer';

  @override
  String get adminMetadataPersonKindIllustrator => 'Illustreerder';

  @override
  String get adminMetadataPersonKindPenciller => 'Potloodkunstenaar';

  @override
  String get adminMetadataPersonKindInker => 'Inkkunstenaar';

  @override
  String get adminMetadataPersonKindColorist => 'Inkleurder';

  @override
  String get adminMetadataPersonKindLetterer => 'Beletteraar';

  @override
  String get adminMetadataPersonKindCoverArtist => 'Omslagkunstenaar';

  @override
  String get adminMetadataPersonKindEditor => 'Redakteur';

  @override
  String get adminMetadataPersonKindTranslator => 'Vertaler';

  @override
  String get adminMetadataPersonKindNarrator => 'Verteller';

  @override
  String get adminMetadataAirDays => 'Uitsaaidae';

  @override
  String get adminMetadataLockItem =>
      'Sluit hierdie item om toekomstige metadataveranderinge te voorkom';

  @override
  String get adminMetadataEnabledFields => 'Geaktiveerde velde';

  @override
  String get adminMetadataEnabledFieldsHelp =>
      'Ontmerk \'n veld om dit te sluit en te voorkom dat die data daarvan verander word.';

  @override
  String get adminMetadataLockFieldName => 'Naam';

  @override
  String get adminMetadataLockFieldOverview => 'Oorsig';

  @override
  String get adminMetadataLockFieldGenres => 'Genres';

  @override
  String get adminMetadataLockFieldOfficialRating => 'Ouderdomsgradering';

  @override
  String get adminMetadataLockFieldCast => 'Mense';

  @override
  String get adminMetadataLockFieldProductionLocations => 'Produksieliggings';

  @override
  String get adminMetadataLockFieldBirthLocation => 'Geboorteplek';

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
  String get adminPluginsRestartRequired => 'Herbegin vereis';

  @override
  String get adminPluginsNoSearchResults =>
      'Geen plugins pas by jou soektog nie';

  @override
  String get adminPluginsNoneInstalled => 'Geen plugins geïnstalleer nie';

  @override
  String get adminPluginsNoneActive => 'Geen aktiewe inproppe nie';

  @override
  String get adminPluginsNoneRequireRestart =>
      'Geen inproppe vereis \'n herbegin van die bediener nie';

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
  String get syncPlayRepeatSubtitle =>
      'Speel een item of die hele waglys weer af';

  @override
  String get syncPlayRepeatOne => 'Een';

  @override
  String get syncPlayShuffleSubtitle =>
      'Speel die waglys in volgorde of geskommel af';

  @override
  String get syncPlayShuffleModeShuffled => 'Geskommel';

  @override
  String get syncPlayShuffleModeSorted => 'Gesorteer';

  @override
  String get syncPlayParticipantYou => 'Jy';

  @override
  String syncPlayGroupSubtitle(String participants, String detail) {
    return '$participants · $detail';
  }

  @override
  String get syncPlayNothingQueued => 'nog niks in die waglys nie';

  @override
  String get syncPlayOthersCanJoinHint =>
      'Ander kan vanaf hul SyncPlay-skerm aansluit terwyl hierdie groep bestaan.';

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
  String get syncPlayCreateGroupSubtitle => 'Kyk saam met almal wat aansluit';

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
    return 'Beskikbare groepe · $count';
  }

  @override
  String get syncPlayNoGroupsAvailable => 'Geen groepe beskikbaar nie';

  @override
  String get syncPlayNoGroupsAvailableHint =>
      'Groepe wat ander mense op hierdie bediener skep, sal hier verskyn.';

  @override
  String get syncPlayJoinGroupQuestion => 'Sluit aan by SyncPlay-groep?';

  @override
  String get syncPlayJoinGroupWarning =>
      'Om by \'n SyncPlay-groep aan te sluit, kan dalk jou huidige terugspeelwaglys vervang. Gaan voort?';

  @override
  String get syncPlayJoinReplacesQueueNote =>
      'As jy by \'n groep aansluit, kan dit jou huidige afspeelwaglys vervang.';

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
  String get kidsMode => 'Kindermodus';

  @override
  String get kidsModeSubtitle =>
      'Vereenvoudig die app en sluit uitgang met \'n PIN';

  @override
  String get kidsModeExit => 'Verlaat kindermodus';

  @override
  String get kidsModeExitSubtitle =>
      'Voer jou PIN in om die volledige toepassing te herstel';

  @override
  String get kidsModeNoPin =>
      'Daar is geen Kindermodus-PIN op hierdie toestel nie, dus bly Kindermodus aan. As jy die toep se data uitvee, word dit afgeskakel.';

  @override
  String get kidsShowsTitle => 'My reekse';

  @override
  String get kidsShowsSayIt => 'Sê dit';

  @override
  String get kidsShowsSpellIt => 'Spel dit';

  @override
  String get kidsShowsEmpty => 'Nog geen reekse hier nie';

  @override
  String get kidsSpellPickLetter => 'Kies \'n letter';

  @override
  String kidsSpellNoMatch(String letters) {
    return 'Niks met die naam “$letters” nie';
  }

  @override
  String get kidsSpellTryAnother =>
      'Probeer \'n ander letter, of kies een van dié';

  @override
  String get kidsMoviesTitle => 'My rolprente';

  @override
  String get kidsMoviesEmpty => 'Nog geen rolprente hier nie';

  @override
  String get kidsGamesTitle => 'My speletjies';

  @override
  String get kidsGamesEmpty => 'Nog geen speletjies hier nie';

  @override
  String kidsHomeGreeting(String name) {
    return 'Hallo, $name!';
  }

  @override
  String kidsModeAsk(String names) {
    return 'Vra vir $names';
  }

  @override
  String get kidsModeAskSubtitle =>
      'Stuur vir hulle \'n boodskap om Kindermodus af te skakel';

  @override
  String kidsModeAskOr(String first, String last) {
    return '$first of $last';
  }

  @override
  String kidsModeAskWaiting(String names) {
    return 'Wag vir $names om te antwoord';
  }

  @override
  String kidsModeAskYes(String title) {
    return '$title het ja gesê';
  }

  @override
  String kidsModeAskNo(String title) {
    return '$title het gesê nie nou nie';
  }

  @override
  String get kidsModeAskEnded =>
      'Niemand het geantwoord nie. Jy kan later weer vra.';

  @override
  String get kidsModeAskFailed =>
      'Die boodskap het nie deurgegaan nie. Probeer weer.';

  @override
  String kidsAskTitle(String name) {
    return '$name wil Kindermodus verlaat';
  }

  @override
  String kidsAskBody(String name) {
    return 'As jy goedkeur, word Kindermodus afgeskakel op die toestel wat $name gebruik.';
  }

  @override
  String kidsAskApproved(String name) {
    return 'Kindermodus skakel tans af vir $name';
  }

  @override
  String kidsAskDenied(String name) {
    return 'Kindermodus bly aan vir $name';
  }

  @override
  String kidsAskAlreadyAnswered(String title) {
    return '$title het reeds geantwoord';
  }

  @override
  String get kidsAskGone => 'Hierdie versoek het geëindig';

  @override
  String get kidsAskInKidsMode =>
      'Hierdie toestel is in Kindermodus, so \'n volwassene moet op hul eie toestel antwoord.';

  @override
  String kidsModePinToSwitchUser(String name) {
    return 'Voer die Kindermodus-PIN in om na $name oor te skakel';
  }

  @override
  String get kidsPlayerWords => 'Woorde op skerm';

  @override
  String get kidsPlayerAlmostDone => 'Amper klaar!';

  @override
  String get pinIncorrect => 'Verkeerde PIN';

  @override
  String pinTryAgainIn(String wait) {
    return 'Te veel pogings. Probeer oor $wait weer.';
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
  String get removeFromPlaylist => 'Verwyder uit afspeellys';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return 'Verwyder $item uit $playlist?';
  }

  @override
  String get removeFromPlaylistFailed => 'Kon nie uit afspeellys verwyder nie';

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
  String get playerTooltipPictureInPicture => 'Prent-in-prent';

  @override
  String get playerTooltipExitPictureInPicture => 'Verlaat prent-in-prent';

  @override
  String get playerPlayingInPictureInPicture => 'Speel tans in prent-in-prent';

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
  String get playerTooltipMinimize => 'Minimaliseer speler';

  @override
  String get miniPlayerOpenPlayer => 'Maak speler oop';

  @override
  String get contextMenuMarkWatched => 'Merk as gekyk';

  @override
  String get contextMenuMarkUnwatched => 'Merk as ongekyk';

  @override
  String get contextMenuAddToFavorites => 'Voeg by gunstelinge';

  @override
  String get contextMenuRemoveFromFavorites => 'Verwyder uit gunstelinge';

  @override
  String get contextMenuGoToSeason => 'Gaan na seisoen';

  @override
  String get contextMenuGoToSeries => 'Gaan na Reeks';

  @override
  String get contextMenuHideFromContinueWatching => 'Versteek uit Hou aan kyk';

  @override
  String get contextMenuHideFromNextUp => 'Versteek uit Volgende';

  @override
  String get contextMenuAddToCollection => 'Voeg by versameling';

  @override
  String get contextMenuRemoveFromCollection => 'Verwyder uit versameling';

  @override
  String removeFromCollectionConfirm(String item, String collection) {
    return 'Verwyder $item uit $collection? Die item bly in jou biblioteek.';
  }

  @override
  String get removeFromCollectionFailed =>
      'Kon nie uit versameling verwyder nie';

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
      'Hierdie bediener se sertifikaat word nie vertrou nie. As dit jou eie bediener is en \'n selfondertekende of privaat sertifikaat gebruik, kan jy dit hier toelaat.';

  @override
  String get clientCertTitle => 'Kliëntsertifikaat';

  @override
  String clientCertHost(String host) {
    return 'Sertifikaat vir $host';
  }

  @override
  String get clientCertChooseFile => 'Kies lêer';

  @override
  String get clientCertPassword => 'Sertifikaatwagwoord';

  @override
  String get clientCertStartUpload => 'Stuur vanaf foon';

  @override
  String get clientCertUploadHint =>
      'Skandeer hierdie kode met jou foon, of maak die adres in sy blaaier oop, kies dan die lêer en voer die wagwoord daarvan in.';

  @override
  String get clientCertStopUpload => 'Hou op wag';

  @override
  String get clientCertNoFileData => 'Kon nie die lêer lees nie. Probeer weer.';

  @override
  String get clientCertPickFailed => 'Kon nie die lêerkieser oopmaak nie.';

  @override
  String get clientCertUploadFailed =>
      'Kon nie die oplaaibladsy opstart nie. Probeer weer.';

  @override
  String get clientCertNoSecureStorage =>
      'Hierdie toestel het nie veilige berging nie, so die sertifikaat kan nie gestoor word nie. Installeer libsecret op Linux en probeer weer.';

  @override
  String get clientCertDecodeFailed =>
      'Kon nie daardie lêer as \'n sertifikaat lees nie. Maak seker dit is \'n .p12 of .pfx.';

  @override
  String get clientCertWrongPassword =>
      'Daardie wagwoord ontsluit nie hierdie sertifikaat nie.';

  @override
  String get clientCertRequired =>
      'Hierdie bediener vereis \'n kliëntsertifikaat (mTLS). Voeg een vir hierdie gasheer by om voort te gaan.';

  @override
  String clientCertExpired(String date) {
    return 'Die sertifikaat vir hierdie bediener het op $date verval. Vervang dit om voort te gaan.';
  }

  @override
  String get clientCertAddButton => 'Voeg kliëntsertifikaat by';

  @override
  String get settingsClientCertificates => 'Kliëntsertifikate';

  @override
  String get settingsClientCertificatesSubtitle =>
      'Sertifikate wat hierdie app aan bedieners voorlê wat een vereis (mTLS)';

  @override
  String get clientCertSubject => 'Onderwerp';

  @override
  String clientCertExpires(String date) {
    return 'Verval op $date';
  }

  @override
  String get clientCertReplace => 'Vervang';

  @override
  String get clientCertAdd => 'Voeg sertifikaat by';

  @override
  String get clientCertAddHostPrompt =>
      'Watter bedienergasheer het \'n sertifikaat nodig?';

  @override
  String get itemBlockedByParentalControls => 'Dit is nie beskikbaar nie';

  @override
  String get blockedRatingsCeilingHint =>
      'As jy \'n gradering blokkeer, word alle hoër graderings ook geblokkeer.';

  @override
  String get blockedRatingsUnrankedSection => 'Blokkeer net homself';

  @override
  String get settingsHomePage => 'Tuisblad';

  @override
  String get settingsTwentyFourHourClock => '24-uur klok';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Gebruik 24-uur tydformatering waar ook al die horlosie gewys word';

  @override
  String get settingsDateFormat => 'Datumformaat';

  @override
  String get settingsDateFormatDescription =>
      'Kies tussen maand-dag, dag-maand of landstreekverstek vir kalender- en vrystellingsdatums';

  @override
  String get dateFormatSystem => 'Landstreekverstek';

  @override
  String get dateFormatMonthDay => 'Maand / dag (Nov 10)';

  @override
  String get dateFormatDayMonth => 'Dag / maand (10 Nov)';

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
      'Wys die Regstreekse TV-knoppie in die navigasiebalk wanneer die bediener \'n Regstreekse TV-biblioteek het';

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
  String get useNativeEmulator => 'Inheemse emulasie';

  @override
  String get useNativeEmulatorSubtitle =>
      'Speel speletjies met inheemse kerns in plaas van die EmulatorJS-webspeler';

  @override
  String get emulatorCores => 'Emulatorkerns';

  @override
  String get emulatorCoresSubtitle =>
      'Laai stelsels af om speletjies inheems te speel';

  @override
  String get emulatorCoresDescription =>
      'Kies watter stelsels om te installeer. Kerns word deur die libretro-projek verskaf en laat speletjies inheems loop in plaas van in \'n blaaieraansig.';

  @override
  String get emulatorCoreDownloading => 'Laai tans af';

  @override
  String get emulatorCoreUnavailable =>
      'Nie vir hierdie toestel beskikbaar nie';

  @override
  String get emulatorCoreDownloadFailed =>
      'Kon nie die kern aflaai nie. Gaan jou verbinding na en probeer weer.';

  @override
  String emulatorCoreResetSettings(String system) {
    return 'Stel $system-instellings terug na verstek';
  }

  @override
  String get emulatorCoreSettingsReset =>
      'Instellings is na verstek teruggestel.';

  @override
  String get emulatorCoreResetSettingsFailed =>
      'Kon nie instellings terugstel nie. Gaan jou verbinding na en probeer weer.';

  @override
  String get downloadedGames => 'Afgelaaide speletjies';

  @override
  String get downloadedGamesSubtitle =>
      'Maak spasie vry wat deur speletjielêers gebruik word';

  @override
  String get downloadedGamesDescription =>
      'Speletjies word na hierdie toestel gekopieer voordat hulle gespeel word. Verwyder dié waarmee jy klaar is om spasie vry te maak. Gestoorde vordering word op die bediener gehou en word nie uitgevee nie.';

  @override
  String get downloadedGamesEmpty =>
      'Geen speletjies is nog na hierdie toestel afgelaai nie.';

  @override
  String downloadedGamesTotal(int count, String size) {
    return '$count speletjies, $size';
  }

  @override
  String get removeAllDownloadedGames => 'Verwyder alles';

  @override
  String removeDownloadedGameConfirm(String title) {
    return 'Verwyder $title van hierdie toestel? Dit sal weer aflaai die volgende keer wat jy dit speel.';
  }

  @override
  String get removeAllDownloadedGamesConfirm =>
      'Verwyder alle afgelaaide speletjies van hierdie toestel? Hulle sal weer aflaai die volgende keer wat jy hulle speel.';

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
    return '$segment-segmente';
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
  String get settingsSkipButtonAutoHide =>
      'Versteek oorslaanknoppie outomaties';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Versteek die oorslaanknoppie vir intro en aftiteling outomaties ná \'n paar sekondes.';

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
  String get settingsRedetectDisplay => 'Bespeur skerm weer';

  @override
  String get settingsRedetectDisplayDescription =>
      'Vra die TV weer watter HDR-formate dit ondersteun. Gebruik dit as Dolby Vision- of HDR10-titels getranskodeer word nadat die TV of ontvanger laat aangeskakel is.';

  @override
  String get settingsDisplayIsSdr => 'My TV is nie HDR nie';

  @override
  String get settingsDisplayIsSdrDescription =>
      'Hou op om HDR-ondersteuning vir hierdie skerm te meld. Gebruik dit slegs as bespeuring aanhou om HDR te rapporteer wat jou TV nie werklik kan wys nie.';

  @override
  String settingsDisplayRedetected(String formats) {
    return 'Skerm weer bespeur: $formats';
  }

  @override
  String get settingsDisplayNoHdrDetected => 'Geen HDR-formate bespeur nie';

  @override
  String get settingsDisplayMarkedSdr => 'Skerm as SDR gestoor';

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
  String get settingsHideControlsAfter => 'Versteek kontroles ná';

  @override
  String get settingsHideControlsAfterDescription =>
      'Hoe lank die spelerkontroles op die skerm bly nadat jy laas \'n knoppie gedruk, getik of die muis beweeg het.';

  @override
  String get settingsHdrControlsDimming => 'Verdof kontroles in HDR';

  @override
  String get settingsHdrControlsDimmingDescription =>
      'Wit lyk baie helderder langs HDR-video, dus verdof die spelerkontroles soveel tydens afspeel.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'Bitstroom AC3 na eksterne dekodeerder';

  @override
  String get settingsCinemaMode => 'Bioskoopmodus';

  @override
  String get settingsCinemaModeSubtitle =>
      'Speel lokprente/prerolls voor \'n hoofkenmerk';

  @override
  String get settingsCinemaModeEpisodes => 'Bioskoopmodus vir episodes';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Speel ook voorsnitte voor TV-episodes';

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
      'Speel Dolby Vision met HDR10+ as HDR10+';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'Laat die Dolby Vision-laag weg by video\'s wat ook HDR10+ het. Skakel dit aan as daardie video\'s met klank maar \'n swart skerm speel.';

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
  String get libraryCardTitles => 'Titels onder plakkate';

  @override
  String get libraryCardTitlesDescription =>
      'Wys elke item se titel en besonderhede onder sy kunswerk in biblioteekroosters.';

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
      'Kon nie dié tema aflaai nie. Gaan jou verbinding na en probeer weer.';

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
      'Temas van jou bediener en dié wat jy in die Temawinkel gestoor het. Slegs Temawinkel-temas kan hier uitgevee word.';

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
  String get themePreview => 'Voorskou';

  @override
  String get themePreviewKeep => 'Hou';

  @override
  String get themePreviewRevert => 'Herstel';

  @override
  String themeLayoutPromptTitle(String themeName) {
    return '$themeName het sy eie uitleg';
  }

  @override
  String themeLayoutPromptMessage(String settings) {
    return 'Gebruik sy uitleg ook op hierdie toestel? Dit verander: $settings.';
  }

  @override
  String get themeLayoutUse => 'Gebruik sy uitleg';

  @override
  String get themeLayoutKeepMine => 'Behou myne';

  @override
  String get themeLayoutRestore => 'Herstel my vorige uitleg';

  @override
  String get themeLayoutScreens => 'Uitleg van besonderhedebladsy';

  @override
  String get themeLayoutMediaBar => 'Uitleg van mediabalk';

  @override
  String get themeScreenLayouts => 'Gebruik die tema se uitleg';

  @override
  String themeMediaBarLayoutSubtitle(String themeName) {
    return '$themeName lê die mediabalk op sy eie manier uit, in plaas van die modus hierbo';
  }

  @override
  String themeScreenLayoutsSubtitle(String themeName) {
    return '$themeName lê hierdie bladsy op sy eie manier uit, in plaas van die styl hierbo';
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
  String get homeRowsStyleCarousel => 'Karrousel';

  @override
  String get homeRowsSection => 'Tuis Rye';

  @override
  String get rowsType => 'Tipe rye';

  @override
  String get rowsTypeDescription =>
      'Klassiek hou per-ry beeldtipe en inligting-oorleg. Moderne gebruik portret-na-agtergrond-rye.';

  @override
  String get modernCardsOnMyMediaRow => 'Moderne kaarte in My media-ry';

  @override
  String get modernCardsOnMyMediaRowDescription =>
      'Wys aanpasbare plakkate wat vergroot wanneer dit fokus kry. Deaktiveer om altyd \'n landskapduimnael te wys.';

  @override
  String get homeRowsAllRows => 'Alle rye';

  @override
  String get homeRowsAllRowsTypeDescription =>
      'Rye wat op Volg alle rye gestel is, gebruik dit';

  @override
  String get homeRowsAllRowsImageTypeDescription =>
      'Kaartbeeld vir rye wat op Volg alle rye gestel is';

  @override
  String get homeRowTypeCarouselDescription =>
      'Besonderhedepaneel onder die ry';

  @override
  String get homeRowTypeModernDescription =>
      'Kort inligtingsreël onder die kaart';

  @override
  String get homeRowTypeClassicDescription =>
      'Kies \'n beeldtipe, besonderhede boaan Tuis';

  @override
  String get homeRowTypeClassicPlainDescription =>
      'Kaarte behou hul vorm, geen besonderhede';

  @override
  String get homeRowFollowAllRows => 'Volg alle rye';

  @override
  String homeRowFollowAllRowsNow(String type) {
    return 'Tans $type';
  }

  @override
  String homeRowFollowAllRowsLine(String type) {
    return 'Volg alle rye ($type)';
  }

  @override
  String get homeRowDetailsOn => 'Besonderhede aan';

  @override
  String get homeRowDetailsOff => 'Besonderhede af';

  @override
  String get homeRowDetailsCarouselDescription =>
      'Wys die gefokusde item se besonderhede in die paneel onder die ry';

  @override
  String get homeRowDetailsModernDescription =>
      'Wys die gefokusde item se graderings en oorsig onder sy kaart';

  @override
  String get homeRowDetailsClassicDescription =>
      'Wys die gefokusde item se besonderhede boaan Tuis';

  @override
  String get homeRowImageTypeDescription => 'Kaartbeeld vir hierdie ry';

  @override
  String get homeRowOptions => 'Opsies';

  @override
  String get homeRowShowOnHome => 'Wys op Tuis';

  @override
  String get homeRowMusicNote =>
      'Musiekrye behou vierkantige omslae en wys nooit besonderhede nie, dus word Karrousel, Beeldtipe en Besonderhede nie hier aangebied nie.';

  @override
  String get homeRowMyMediaNote =>
      'My media behou sy biblioteekteëls en wys nooit besonderhede nie, dus word Karrousel, Beeldtipe en Besonderhede nie hier aangebied nie.';

  @override
  String get homeRowMergedNextUpNote =>
      'Saamgevoeg met Kyk verder, wat hierdie ry se voorkoms bepaal.';

  @override
  String get sortOrder => 'Sorteervolgorde';

  @override
  String get ascending => 'Oplopend';

  @override
  String get descending => 'Dalend';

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
      'Sorteer Gunstelinge-rye in stygende of dalende volgorde.';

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
      'Sorteer Versamelings-rye in stygende of dalende volgorde.';

  @override
  String get collectionsRowShowEpisodes => 'Wys individuele episodes';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Vou TV-reekse uit om elke episode afsonderlik te wys.';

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
      'Sorteer Genres-rye in stygende of dalende volgorde.';

  @override
  String get genresRowItems => 'Genres ry-items';

  @override
  String get genresRowItemsDescription =>
      'Wys flieks, reekse of albei in genres-rye.';

  @override
  String get displayStudiosRows => 'Wys ateljee-ry';

  @override
  String get displayStudiosRowsSubtitle => 'Wys Ateljee-ry in Tuis-afdelings.';

  @override
  String get sinceYouWatched => 'Omdat jy gekyk het';

  @override
  String get sinceYouWatchedRowTitle => 'Omdat jy gekyk het';

  @override
  String sinceYouWatchedItemRowTitle(String title) {
    return 'Omdat jy \"$title\" gekyk het';
  }

  @override
  String sinceYouWatchedRowNumber(int number) {
    return '\"Omdat jy gekyk het\"-ry $number';
  }

  @override
  String get displaySinceYouWatchedRows => 'Vertoon \"Omdat jy gekyk het\"-rye';

  @override
  String get displaySinceYouWatchedRowsSubtitle =>
      'Wys en pas \"Omdat jy gekyk het\"-rye in Tuisafdelings aan.';

  @override
  String get sinceYouWatchedSource => 'Aanbevelingsbron';

  @override
  String get sinceYouWatchedSourceDescription =>
      'Kies \'n aanbevelingsbron (Moonfin beveel aan – eie plaaslike algoritme, Bediener beveel aan – van jou mediabediener, of TMDb se ooreenkomsmaatstawwe. Let wel: Aanlynaanbevelings vereis Seerr-integrasie).';

  @override
  String get sinceYouWatchedSourceLocal => 'Moonfin Recommends';

  @override
  String get sinceYouWatchedSourceServer => 'Bediener beveel aan';

  @override
  String get sinceYouWatchedSourceOnline => 'TMDb-ooreenkoms';

  @override
  String get sinceYouWatchedSourceType => 'Brontipe';

  @override
  String get sinceYouWatchedSourceTypeDescription =>
      'Kies die tipe items om aan te beveel';

  @override
  String get sinceYouWatchedSourceItem => 'Bronitem';

  @override
  String get sinceYouWatchedSourceItemDescription =>
      'Kies op watter bronitem aanbevelings gebaseer word';

  @override
  String get sinceYouWatchedRecentlyWatched => 'Onlangs gekyk';

  @override
  String get sinceYouWatchedNumRows => 'Aantal rye om by te voeg';

  @override
  String get sinceYouWatchedNumRowsDescription =>
      'Kies hoeveel \"Omdat jy gekyk het\"-rye vertoon word (1-5)';

  @override
  String get sinceYouWatchedIncludeWatched => 'Sluit voorheen gekykte items in';

  @override
  String get sinceYouWatchedIncludeWatchedSubtitle =>
      'Sluit gekykte items by aanbevelings in';

  @override
  String get studiosRowSorting => 'Sortering van ateljeerye';

  @override
  String get studiosRowSortingDescription =>
      'Ateljeery volgens naam, onlangs bygevoeg en meer.';

  @override
  String get studiosRowSortOrderDescription =>
      'Kies stygende of dalende sorteervolgorde.';

  @override
  String get selectStudiosToInclude => 'Kies ateljees om in te sluit';

  @override
  String get selectStudiosToIncludeDescription =>
      'Kies watter ateljees in die tuisry ingesluit moet word.';

  @override
  String get selectAllStudios => 'Kies Alles';

  @override
  String get deselectAllStudios => 'Ontkies alles';

  @override
  String get tvStudiosFilter => 'TV-ateljees';

  @override
  String get movieStudiosFilter => 'Rolprentateljees';

  @override
  String get selectedStudiosFilter => 'Gekose ateljees';

  @override
  String get unselectedStudiosFilter => 'Nie-gekose ateljees';

  @override
  String get filtersHeader => 'Filters';

  @override
  String get showHeader => 'Wys';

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
      'Sorteer Afspeellys-rye in stygende of dalende volgorde.';

  @override
  String get playlistsRowShowEpisodes => 'Wys individuele episodes';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Vou TV-reekse uit om elke episode afsonderlik te wys.';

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
      'Sorteer Oudio-rye in stygende of dalende volgorde.';

  @override
  String get sorting => 'Sortering';

  @override
  String get imdbRowsSorting => 'IMDb-rysortering';

  @override
  String get imdbRowsSortingDescription =>
      'Sorteer IMDb-rye volgens naam, vrystellingsdatum, gradering en meer.';

  @override
  String get imdbRowsSortOrderDescription =>
      'Sorteer IMDb-rye in stygende of dalende volgorde.';

  @override
  String get tmdbRowsSorting => 'TMDB-rysortering';

  @override
  String get tmdbRowsSortingDescription =>
      'Sorteer TMDB-rye volgens naam, vrystellingsdatum, gradering en meer.';

  @override
  String get tmdbRowsSortOrderDescription =>
      'Sorteer TMDB-rye in stygende of dalende volgorde.';

  @override
  String get seerrRowsSorting => 'Seerr-rysortering';

  @override
  String get seerrRowsSortingDescription =>
      'Sorteer Seerr-rye volgens naam, vrystellingsdatum, gradering en meer.';

  @override
  String get seerrRowsSortOrderDescription =>
      'Sorteer Seerr-rye in stygende of dalende volgorde.';

  @override
  String get externalRowSortDefault => 'Verstek (lysvolgorde)';

  @override
  String get externalRowSortName => 'Naam';

  @override
  String get externalRowSortReleaseDate => 'Vrystellingsdatum';

  @override
  String get externalRowSortRating => 'Gradering';

  @override
  String get externalRowSortPopularity => 'Gewildheid';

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
  String get locallyDecodedCodecs => 'Plaaslik gedekodeerde kodeks';

  @override
  String get transcodeTargetCodecs => 'Teikenkodeks vir transkodering';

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
  String get hevcSoftwareDirectPlay =>
      'Direkte afspeel van HEVC (sagtewaredekodering)';

  @override
  String get hevcSoftwareDirectPlaySubtitle =>
      'Speel HEVC tot 1080p uit die oorspronklike lêer af in plaas daarvan om die bediener te vra om dit te transkodeer. Hierdie Apple TV dekodeer dit in sagteware, dus kan swaar 10-bis-lêers of lêers met \'n hoë bistempo hakkel.';

  @override
  String get av1SoftwareUhdDirectPlay =>
      'Direkte afspeel van 4K AV1 (sagtewaredekodering)';

  @override
  String get av1SoftwareUhdDirectPlaySubtitle =>
      'Speel AV1 bo 1080p, insluitend HDR10, uit die oorspronklike lêer af in plaas daarvan om die bediener te vra om dit te transkodeer. Hierdie toestel dekodeer AV1 in sagteware, dus kan swaar 4K-lêers of lêers met \'n hoë bistempo hakkel.';

  @override
  String get cadenceSlowdown => 'Gladde 24 fps op \'n 60 Hz-TV';

  @override
  String get cadenceSlowdownSubtitle =>
      'Wanneer Pas raamtempo af is, speel 24 fps-video 0,1% stadiger sodat dit by die TV pas sonder verlore rame. Word nie gebruik wanneer oudio na \'n ontvanger deurgelaat word nie.';

  @override
  String get upscaleLowResolutionVideo => 'Skaal video onder 1080p op';

  @override
  String get upscaleLowResolutionVideoSubtitle =>
      'Verskerp SD- en 720p-video om by jou skerm te pas. Vereis iOS, tvOS of macOS 26 en gebruik meer krag. HDR en Dolby Vision speel soos gewoonlik.';

  @override
  String get upscaleFullHdVideo => 'Skaal 1080p-video op';

  @override
  String get upscaleFullHdVideoSubtitle =>
      'Verskerp 1080p-video op skerms bo 1080p, soos \'n 4K-TV. Vereis iOS, tvOS of macOS 26 en gebruik meer krag. Op Apple TV speel Dolby Atmos in Dolby Digital Plus as gewone omringklank.';

  @override
  String get upscaleAnimationLineArt => 'Skaal anime met lynkuns op';

  @override
  String get upscaleAnimationLineArtSubtitle =>
      'Gebruik \'n opskaler wat vir getekende animasie gemaak is op geanimeerde reekse en enigiets in die Anime-genre, tot 1080p. Vereis iOS, tvOS of macOS 26 en gebruik meer krag.';

  @override
  String get hdrToneMapping => 'HDR-toonkartering';

  @override
  String get hdrToneMappingDescription =>
      'Stel dit op jou skerm se piekhelderheid, dan word HDR10-titels wat helderder gemeester is, deur Moonfin na daardie vlak gekarteer in plaas van deur die skerm. Vereis tvOS of macOS 26. Dolby Vision en HDR10+ speel soos gewoonlik. Op Apple TV speel Dolby Atmos in Dolby Digital Plus as gewone omringklank.';

  @override
  String get binauralHeadphones => 'Binaurale oudio vir oorfone';

  @override
  String get binauralHeadphonesSubtitle =>
      'Speel 5.1- en 7.1-oudio as 3D-stereo, sodat omringklank van rondom jou kom. Word net gebruik terwyl oorfone gekoppel is.';

  @override
  String get atmosSpeakerLayout => 'Atmos-luidsprekeruitleg';

  @override
  String get atmosSpeakerLayoutDescription =>
      'Behou Dolby Atmos op video\'s wat die Apple TV self dekodeer, soos AV1. Kies die luidsprekeruitleg van jou ontvanger of klankbalk, of laat dit af as dit nie Atmos het nie.';

  @override
  String get loudnessTarget => 'Luidheidsteiken';

  @override
  String get loudnessTargetDescription =>
      'Verhoog sag gemengde rolprente en reekse na \'n gelykmatige luidheid. Dit draai nooit enigiets sagter nie. Terwyl dit aan is, speel Atmos as gewone omringklank en is deurlaat af.';

  @override
  String get loudnessTargetStandard => 'Standaard (-24 LUFS)';

  @override
  String get loudnessTargetLoud => 'Hard (-16 LUFS)';

  @override
  String get bufferAhead => 'Vooruitbuffer';

  @override
  String get bufferAheadDescription =>
      'Hoe ver vooruit \'n video laai terwyl dit speel. Meer help op \'n swak verbinding, maar gebruik meer stoorplek. Regstreekse TV en getranskodeerde video\'s word nie geraak nie.';

  @override
  String get bufferAheadWholeVideo => 'Hele video';

  @override
  String get cadenceTipTitle => 'Skakel Pas raamtempo aan';

  @override
  String get cadenceTipMessage =>
      'Hierdie video kan nie glad teen jou TV se huidige verfristempo speel nie. Maak Instellings > Video en oudio > Pas inhoud aan op jou Apple TV oop en skakel Pas raamtempo aan.';

  @override
  String get cadenceTipSlowdownHint =>
      'Of skakel Gladde 24 fps op \'n 60 Hz-TV in Moonfin aan onder Afspeel > Gehalte en dekodering.';

  @override
  String get useExternalPlayer => 'Gebruik eksterne speler';

  @override
  String get useExternalPlayerSubtitle =>
      'Maak videoterugspeel oop in jou geselekteerde eksterne toepassing op Android TV.';

  @override
  String get externalPlayerLiveTvOnly => 'Net regstreekse TV';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'Gebruik die eksterne speler vir regstreekse TV en hou alles anders in die ingeboude speler.';

  @override
  String get automaticQueuing => 'Outomatiese toustaan';

  @override
  String get preferSdhSubtitles => 'Verkies SDH-onderskrifte';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Prioritiseer SDH/CC-onderskrifsnitte wanneer u outomaties kies.';

  @override
  String get preferTextSubtitles => 'Verkies teksonderskrifte';

  @override
  String get preferTextSubtitlesSubtitle =>
      'Prioritiseer teksgebaseerde onderskrifte (SRT, VTT) bo beeldgebaseerde formate (PGS, VobSub).';

  @override
  String get preferExternalSubtitles => 'Verkies eksterne onderskrifte';

  @override
  String get preferExternalSubtitlesSubtitle =>
      'Prioritiseer eksterne onderskriflêers bo ingebedde snitte.';

  @override
  String get rewindSubtitles => 'Onderskrifte met kort terugspoel';

  @override
  String get rewindSubtitlesDescription =>
      'Wanneer onderskrifte af is en jy 30 sekondes of minder terugspoel, word dit gewys totdat afspeel inhaal.';

  @override
  String get quickSubtitleToggle => 'Vinnige onderskrifskakelaar';

  @override
  String get quickSubtitleToggleDescriptionTv =>
      'Druk Op terwyl kontroles versteek is of druk kort op die CC-afstandbeheerknoppie om onderskrifte aan en af te skakel. Druk lank op CC om \'n snit te kies.';

  @override
  String get quickSubtitleToggleDescriptionMobile =>
      'Tik op die onderskrifknoppie om onderskrifte aan en af te skakel. Druk lank daarop om \'n snit te kies.';

  @override
  String get quickSubtitleToggleDescriptionDesktop =>
      'Druk C of klik op die onderskrifknoppie om onderskrifte aan en af te skakel. Druk lank op die knoppie om \'n snit te kies.';

  @override
  String get quickSubtitleToggleToast => 'Kennisgewing vir onderskrifskakeling';

  @override
  String get quickSubtitleToggleToastDescription =>
      'Wys \'n kort kennisgewing wanneer onderskrifte vinnig aan- of afgeskakel word.';

  @override
  String get playerSubtitlesOff => 'Onderskrifte: Af';

  @override
  String playerSubtitlesOn(String track) {
    return 'Onderskrifte: $track';
  }

  @override
  String get playerNoSubtitlesAvailable => 'Geen onderskrifte beskikbaar nie';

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
  String get personWebsite => 'Amptelike webwerf';

  @override
  String get watchWithGroup => 'Kyk saam met die groep';

  @override
  String get watchPartyGroupSubtitles => 'Onderskrifte vir almal';

  @override
  String get watchPartyOwnSubtitles => 'Elkeen se eie keuse';

  @override
  String get watchPartyLobby => 'In die voorportaal';

  @override
  String get watchPartyUpNextLabel => 'Volgende';

  @override
  String get watchPartyRoomSettings => 'Kamerinstellings';

  @override
  String get watchPartyCodeOrLink => 'Kamerkode of uitnodigingskakel';

  @override
  String get watchPartyCopyInvite => 'Kopieer uitnodigingskakel';

  @override
  String get watchPartyInviteCopied => 'Uitnodigingskakel gekopieer';

  @override
  String get watchPartyLetEveryoneVote => 'Laat almal oor rolprente stem';

  @override
  String get watchPartyVoteHelp =>
      'Voeg rolprente by waaroor almal kan stem, en speel dan dié wat jy wil hê. TV-episodes bly jou keuse.';

  @override
  String get watchPartyGuestVoteHelp =>
      'Stem vir wat jy wil kyk. Die gasheer speel een.';

  @override
  String get watchPartySearchMovies => 'Soek rolprente';

  @override
  String get watchPartyNoSuggestions =>
      'Nog geen rolprente om oor te stem nie.';

  @override
  String get watchPartySuggested => 'By die Saamkyk-stemming gevoeg';

  @override
  String watchPartyVoteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stemme',
      one: '$count stem',
    );
    return '$_temp0';
  }

  @override
  String get watchParty => 'Saamkyk';

  @override
  String get watchPartyUnavailable =>
      'Hierdie bediener bied nie Saamkyk aan nie.';

  @override
  String get watchPartyRoomCode => 'Kamerkode';

  @override
  String get watchPartyStart => 'Begin \'n kykpartytjie';

  @override
  String get watchPartyPickTitle =>
      'Maak \'n titel oop en kies Kyk saam met groep om te kies wat almal kyk.';

  @override
  String get watchPartyWaitingForHost =>
      'Wag tans vir die gasheer om iets te kies.';

  @override
  String get watchPartyShareCode =>
      'Ander sluit met hierdie kode vanaf hul Saamkyk-skerm aan.';

  @override
  String get watchPartyReconnecting => 'Koppel tans weer...';

  @override
  String get watchPartyOffline => 'vanlyn';

  @override
  String get watchPartyStartForEveryone => 'Begin vir almal';

  @override
  String watchPartyResumeAt(String time) {
    return 'Hervat by $time';
  }

  @override
  String get watchPartyStartFromBeginning => 'Begin van voor af';

  @override
  String watchPartyResumeWhere(String name) {
    return 'Waar $name opgehou het, die vroegste punt wat enigiemand hier bereik het.';
  }

  @override
  String get watchPartyResumeEarliest =>
      'Die vroegste punt wat enigeen hier bereik het.';

  @override
  String get watchPartyResumeYours =>
      'Waar jy opgehou het. Almal begin van daar af.';

  @override
  String watchPartyResumeNotStarted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mense het dit nog nie begin nie.',
      one: '1 persoon het dit nog nie begin nie.',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyBackToLobby => 'Terug na voorportaal';

  @override
  String get watchPartyGuestsCanPause => 'Gaste kan speel en pouseer';

  @override
  String get watchPartyEnd => 'Beëindig vir almal';

  @override
  String get watchPartyEnded => 'Die Saamkyk het geëindig.';

  @override
  String get watchPartyStaged => 'Gekies vir die Saamkyk';

  @override
  String watchPartyUpNext(String title) {
    return 'Volgende: $title';
  }

  @override
  String get watchParties => 'SyncPlay geaktiveer';

  @override
  String get watchPartyStartWith => 'Begin kykpartytjies met';

  @override
  String get watchPartyServiceMoonbaseHint =>
      'Klets, reaksies en stemming. Werk op Moonbase.';

  @override
  String get watchPartyServiceSyncPlayHint =>
      'Jellyfin se eie. Vriende op ander Jellyfin-toepassings kan aansluit.';

  @override
  String get watchPartyServiceNote =>
      'Jy kan by albei soorte kamers aansluit. Dit kies net wat jy begin.';

  @override
  String get watchPartyDuringParty => 'Tydens \'n kykparty';

  @override
  String get watchPartyChatOverlay => 'Wys klets oor die video';

  @override
  String get watchPartyChatOverlaySubtitle =>
      'Nuwe boodskappe verskyn vir \'n paar sekondes';

  @override
  String get watchPartyAlerts => 'Partytjiewaarskuwings';

  @override
  String get watchPartyAlertsSubtitle =>
      'Laat weet my wanneer iemand op hierdie bediener een begin';

  @override
  String get watchPartyJoinWithCode => 'Sluit aan met \'n kode';

  @override
  String get watchPartyOnThisServer => 'Op hierdie bediener';

  @override
  String watchPartyCountOnServer(int count) {
    return '$count op hierdie bediener';
  }

  @override
  String get watchPartyRoomsHint =>
      'Jy het toegang tot die item nodig om aan te sluit. \'n Kamer sluit wanneer die laaste persoon dit verlaat.';

  @override
  String get watchPartyRoomsEmpty =>
      'Partytjies wat jy kan kyk, verskyn hier. Het jy \'n kode by iemand gekry? Kies Sluit aan met \'n kode.';

  @override
  String get watchPartyPasteHint =>
      'Jy kan ook \'n uitnodigingskakel hier plak. Op \'n foon maak die skakel Moonfin direk in die kykparty oop.';

  @override
  String watchPartyWatchingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kyk',
      one: '$count kyk',
    );
    return '$_temp0';
  }

  @override
  String watchPartyHostsParty(String name) {
    return '$name se kykparty';
  }

  @override
  String get watchPartyEveryoneControlsShort => 'Almal beheer';

  @override
  String get watchPartyVotingNow => 'Stem tans oor wat om te kyk';

  @override
  String get watchPartyNeedsMoonbase =>
      'Kykpartytjies vereis Moonbase op hierdie bediener';

  @override
  String get watchPartyNeedsMoonbaseHint =>
      'Vra die persoon wat die bediener bestuur om die Moonbase-inprop te installeer. Op Jellyfin werk SyncPlay steeds daarsonder.';

  @override
  String get watchPartyWrongPin =>
      'Daardie PIN het nie gewerk nie. Probeer weer.';

  @override
  String get watchPartyTooManyTries => 'Te veel pogings. Wag \'n minuut.';

  @override
  String get watchPartyFull => 'Hierdie kykpartytjie is vol.';

  @override
  String get watchPartyNoSuchCode => 'Geen kamer het daardie kode nie.';

  @override
  String get watchPartyNoAccess => 'Jy het nie toegang tot wat hulle kyk nie.';

  @override
  String get watchPartyRemoved =>
      'Die gasheer het jou uit die kykpartytjie verwyder.';

  @override
  String get watchPartyYours => 'Jou kykpartytjie';

  @override
  String get watchPartyInviteHint =>
      'Plak dit in enige klets. Dit maak \'n bladsy op hierdie bediener oop met \'n \"Maak oop in Moonfin\"-knoppie.';

  @override
  String get watchPartySendInvite => 'Stuur die uitnodiging';

  @override
  String get watchPartyScanInvite =>
      'Skandeer met jou foon om die uitnodigingskakel te kry en stuur dit dan van daar af. Of deel net die kode.';

  @override
  String get watchPartyStartsTogether =>
      'Speel wag vir almal se speler, hoogstens 10 sekondes, en tel dan 3, 2, 1 af.';

  @override
  String get watchPartyStatusInSync => 'Gesinkroniseer';

  @override
  String get watchPartyStatusCatchingUp => 'Haal tans in';

  @override
  String get watchPartyStatusBuffering => 'Buffer tans';

  @override
  String get watchPartyStatusNotWatching => 'Kyk nie';

  @override
  String get watchPartyStatusReady => 'Gereed';

  @override
  String get watchPartyStatusJoining => 'Sluit tans aan';

  @override
  String get watchPartyHost => 'Gasheer';

  @override
  String watchPartyWaitingFor(String name) {
    return 'Wag tans vir $name se speler';
  }

  @override
  String watchPartyWaitingForCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wag tans vir $count spelers',
      one: 'Wag tans vir $count speler',
    );
    return '$_temp0';
  }

  @override
  String watchPartyStartingAnyway(int seconds) {
    return 'Begin in elk geval oor $seconds s';
  }

  @override
  String get watchPartyStartingTogether => 'Begin saam';

  @override
  String watchPartyToastPaused(String name) {
    return '$name het gepouseer';
  }

  @override
  String watchPartyToastResumed(String name) {
    return '$name het hervat';
  }

  @override
  String watchPartyToastSkipped(String name, String time) {
    return '$name het na $time gespring';
  }

  @override
  String watchPartyToastJoined(String name) {
    return '$name het aangesluit';
  }

  @override
  String watchPartyToastLeft(String name) {
    return '$name het vertrek';
  }

  @override
  String watchPartyToastSwitched(String name, String title) {
    return '$name het oorgeskakel na $title';
  }

  @override
  String get watchPartyToastYouAreHost => 'Jy is nou die gasheer';

  @override
  String watchPartyToastNewHost(String name) {
    return '$name is nou die gasheer';
  }

  @override
  String get watchPartyToastEveryoneControls => 'Almal kan nou afspeel beheer';

  @override
  String get watchPartyToastHostControls =>
      'Net die gasheer beheer nou afspeel';

  @override
  String get watchPartyOnlyHostControls =>
      'Net die gasheer kan afspeel beheer.';

  @override
  String get watchPartyToastReconnecting =>
      'Herkoppel tans aan die kykpartytjie...';

  @override
  String get watchPartyToastReconnected => 'Terug in die saamkykgroep';

  @override
  String watchPartyToastEnded(String name) {
    return '$name het die kykparty beëindig';
  }

  @override
  String get watchPartyChat => 'Klets';

  @override
  String get watchPartySendToParty => 'Stuur aan die kykpartytjie';

  @override
  String get watchPartyBackToClose => 'Terug om te sluit';

  @override
  String get watchPartyType => 'Tik';

  @override
  String get watchPartyReplyHaha => 'Haha';

  @override
  String get watchPartyReplyNoWay => 'Kan nie wees nie';

  @override
  String get watchPartyReplyPausePlease => 'Pouseer asseblief';

  @override
  String get watchPartyReplyBrb => 'Nou terug';

  @override
  String get watchPartyReplyAgain => 'Weer!';

  @override
  String get watchPartyReactionLove => 'Liefde';

  @override
  String get watchPartyReactionHaha => 'Haha';

  @override
  String get watchPartyReactionWow => 'Sjoe';

  @override
  String get watchPartyReactionSad => 'Hartseer';

  @override
  String get watchPartyReactionFire => 'Vuur';

  @override
  String get watchPartyReactionPopcorn => 'Springmielies';

  @override
  String get watchPartyMakeHost => 'Maak gasheer';

  @override
  String get watchPartyEveryoneControls => 'Almal kan afspeel beheer';

  @override
  String get watchPartyEveryoneControlsHint =>
      'Enigeen kan speel, onderbreek en oorslaan';

  @override
  String get watchPartyRoomPin => 'Kamer-PIN';

  @override
  String get watchPartyRoomPinHint =>
      'Vra vir \'n PIN voordat enigeen aansluit';

  @override
  String get watchPartyPinDigits => '4 tot 8 syfers';

  @override
  String get watchPartyLeave => 'Verlaat';

  @override
  String watchPartyLeaveHandsOver(String name) {
    return 'Verlaat · $name is gasheer';
  }

  @override
  String watchPartyStartedBy(String name) {
    return '$name het \'n kykpartytjie begin';
  }

  @override
  String watchPartyInLobbyCount(String title, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$title · $count in die voorportaal',
      one: '$title · $count in die voorportaal',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyFirstOnHome => 'Dis eerste onder Saamkyksessies op Tuis';

  @override
  String watchPartyAddServerQuestion(String address) {
    return 'Hierdie uitnodiging is vir \'n bediener wat jy nog nie bygevoeg het nie, $address. Voeg dit by en meld aan om aan te sluit.';
  }

  @override
  String get disk => 'Skyf';

  @override
  String get openInBrowser => 'Maak oop in blaaier';

  @override
  String get achievementBadges => 'Prestasiekentekens';

  @override
  String get achievementBadgesSubtitle =>
      'Kentekens, range en missies wat jy verdien deur te kyk';

  @override
  String get achievementsBadges => 'Kentekens';

  @override
  String achievementsBadgeCount(int unlocked, int total) {
    return '$unlocked van $total kentekens';
  }

  @override
  String get achievementsUnlockToasts => 'Ontsluitkennisgewings';

  @override
  String get achievementsUnlockToastsSubtitle =>
      'Wys \'n kennisgewing wanneer jy \'n kenteken ontsluit';

  @override
  String get achievementsUnlockedNotification => 'Prestasie ontsluit';

  @override
  String achievementsUnlockedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count prestasies ontsluit',
      one: '$count prestasie ontsluit',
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
    return '$count voltooi';
  }

  @override
  String get achievementsLeaderboard => 'Ranglys';

  @override
  String get achievementsLeaderboardSubtitle =>
      'Hoe jy met ander gebruikers op hierdie bediener vergelyk';

  @override
  String get achievementsRecap => 'Terugblik';

  @override
  String get achievementsRecapSubtitle => 'Wat jy onlangs gekyk het';

  @override
  String get achievementsLibraryCompletion => 'Biblioteekvoltooiing';

  @override
  String achievementsLibraryCount(int count) {
    return '$count biblioteke';
  }

  @override
  String achievementsScore(int score) {
    return '$score punte';
  }

  @override
  String get achievementsScoreLabel => 'Telling';

  @override
  String get achievementsTopRank => 'Hoogste rang bereik';

  @override
  String achievementsPointsToNextRank(int points, String tier) {
    return '$points punte tot $tier';
  }

  @override
  String achievementsCurrentStreak(int days) {
    return '$days-dag-opeenvolging';
  }

  @override
  String achievementsBestStreak(int days) {
    return 'Beste: $days dae';
  }

  @override
  String get achievementsShowcase => 'Vertoonkas';

  @override
  String get achievementsUnlocked => 'Ontsluit';

  @override
  String get achievementsLocked => 'Gesluit';

  @override
  String get achievementsNothingHere => 'Nog niks hier nie.';

  @override
  String get achievementsHiddenBadge => 'Versteekte prestasie';

  @override
  String achievementsUnlockedOn(String date) {
    return 'Ontsluit op $date';
  }

  @override
  String achievementsPoints(int points) {
    return '$points pte';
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
  String get achievementsRerollDaily => 'Vernuwe daaglikse missies';

  @override
  String get achievementsRerollWeekly => 'Vernuwe weeklikse missies';

  @override
  String get achievementsRerollOffer =>
      'Ruil hierdie stel vir \'n ander een om';

  @override
  String get achievementsRerollSpentDaily =>
      'Vandag gebruik, weer beskikbaar om middernag UTC';

  @override
  String get achievementsRerollSpentWeekly =>
      'Hierdie week gebruik, weer beskikbaar op Maandag UTC';

  @override
  String get achievementsRerollConfirm => 'Vernuwe hierdie missies?';

  @override
  String get achievementsRerollConfirmBody =>
      'Jy kry een daaglikse en een weeklikse nuwe trekking, en dit gebruik een op.';

  @override
  String get achievementsRerollFailed => 'Kon nie daardie missies herrol nie.';

  @override
  String get achievementsSuggested => 'Voorgestelde items om te kyk';

  @override
  String get achievementsNoSuggestions =>
      'Niks om vir hierdie kenteken voor te stel nie.';

  @override
  String get achievementsProgressLabel => 'Vordering';

  @override
  String get achievementsLoadout => 'Uitrusting';

  @override
  String get achievementsLoadoutSubtitle =>
      'Punte om te bestee en die hupstote wat jy het';

  @override
  String get achievementsAppearance => 'Voorkoms';

  @override
  String get achievementsAppearanceSubtitle =>
      'Die avatar en titel op jou profiel';

  @override
  String get achievementsAvatars => 'Avatars';

  @override
  String get achievementsTitles => 'Titels';

  @override
  String get achievementsEquipped => 'Toegerus';

  @override
  String get achievementsOwned => 'In besit';

  @override
  String achievementsEarnedAt(int score) {
    return 'Verdien op \'n lewenstydtelling van $score';
  }

  @override
  String get achievementsAppearanceEmpty =>
      'Hierdie bediener het geen avatars of titels om te dra nie.';

  @override
  String get achievementsAppearanceFailed =>
      'Kon nie die profiel se voorkoms verander nie.';

  @override
  String get achievementsPowerUps => 'Kragbonusse';

  @override
  String get achievementsStats => 'Statistiek';

  @override
  String get achievementsStatsSubtitle =>
      'Jou rekords en hoe die bediener vaar';

  @override
  String get achievementsStatsWatched => 'Gekyk';

  @override
  String get achievementsStatsBests => 'Rekords';

  @override
  String get achievementsStatsHabits => 'Gewoontes';

  @override
  String get achievementsStatsVariety => 'Verskeidenheid';

  @override
  String get achievementsStatsServer => 'Hierdie bediener';

  @override
  String get achievementsStatsClock => 'Wanneer jy kyk';

  @override
  String get achievementsStatItems => 'Items gekyk';

  @override
  String get achievementsStatMovies => 'Rolprente gekyk';

  @override
  String get achievementsStatSeries => 'Reekse voltooi';

  @override
  String get achievementsStatHours => 'Ure gekyk';

  @override
  String get achievementsStatDays => 'Dae gekyk';

  @override
  String get achievementsStatRewatches => 'Kere weer gekyk';

  @override
  String get achievementsStatBestWatchStreak => 'Beste kykopeenvolging';

  @override
  String get achievementsStatBestLoginStreak => 'Beste aanmeldopeenvolging';

  @override
  String get achievementsStatMostEpisodes => 'Meeste episodes in een dag';

  @override
  String get achievementsStatMostMovies => 'Meeste rolprente in een dag';

  @override
  String get achievementsStatLongestItem => 'Langste enkele item';

  @override
  String get achievementsStatBestCombo => 'Beste kombinasie';

  @override
  String get achievementsStatLateNight => 'Laatnagsessies';

  @override
  String get achievementsStatEarlyMorning => 'Vroegoggendsessies';

  @override
  String get achievementsStatWeekend => 'Naweeksittings';

  @override
  String get achievementsStatDaysSignedIn => 'Dae aangemeld';

  @override
  String get achievementsStatLibraries => 'Biblioteke besoek';

  @override
  String get achievementsStatGenres => 'Genres gekyk';

  @override
  String get achievementsStatDecades => 'Dekades gekyk';

  @override
  String get achievementsStatCountries => 'Lande gekyk';

  @override
  String get achievementsStatLanguages => 'Tale gekyk';

  @override
  String get achievementsStatUsers => 'Gebruikers';

  @override
  String get achievementsStatBadgesUnlocked => 'Kentekens ontsluit';

  @override
  String get achievementsStatScoreEarned => 'Telling verdien';

  @override
  String get achievementsStatCommonBadge => 'Algemeenste kenteken';

  @override
  String get achievementsActivity => 'Aktiwiteit';

  @override
  String get achievementsActivitySubtitle =>
      'Wat die bediener onlangs ontsluit het';

  @override
  String achievementsActivityUnlocked(String user, String badge) {
    return '$user het $badge ontsluit';
  }

  @override
  String get achievementsShop => 'Winkel';

  @override
  String get achievementsShopSubtitle => 'Bestee telling aan meer hupstote';

  @override
  String achievementsShopPack(String name, int count) {
    return '$name ×$count';
  }

  @override
  String get achievementsShopEmpty => 'Niks tans te koop nie.';

  @override
  String get achievementsBuyConfirm => 'Koop dit?';

  @override
  String get achievementsBuyConfirmBody =>
      'Dit word direk uit jou puntebank afgetrek.';

  @override
  String get achievementsBuyFailed => 'Kon dit nie koop nie.';

  @override
  String get achievementsScoreBank => 'Puntebank';

  @override
  String get achievementsBoost => 'XP-hupstoot';

  @override
  String get achievementsBoostBody =>
      'Verdubbel telling vir \'n uur. As jy dit weer gebruik, begin die uur van voor af.';

  @override
  String get achievementsDoubleCredit => 'Dubbele krediet';

  @override
  String get achievementsDoubleCreditBody =>
      'Die volgende item wat jy voltooi, tel dubbel vir kentekens.';

  @override
  String get achievementsStreakFreeze => 'Opeenvolging-vries';

  @override
  String get achievementsStreakFreezeBody =>
      'Dek een gemiste dag. Net een kan gestoor word.';

  @override
  String achievementsPowerUpHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count in besit',
      one: '1 in besit',
      zero: 'Geen in besit nie',
    );
    return '$_temp0';
  }

  @override
  String get achievementsPowerUpActive => 'Tans aktief';

  @override
  String get achievementsUsePowerUp => 'Wil jy hierdie kraghupstoot gebruik?';

  @override
  String get achievementsUsePowerUpBody =>
      'Dit word opgebruik sodra jy bevestig.';

  @override
  String get achievementsPowerUpFailed =>
      'Kon nie daardie kragbonus gebruik nie.';

  @override
  String get achievementsHours => 'Ure';

  @override
  String get achievementsStreak => 'Opeenvolging';

  @override
  String get achievementsPeriodWeek => 'Week';

  @override
  String get achievementsPeriodMonth => 'Maand';

  @override
  String get achievementsPeriodYear => 'Jaar';

  @override
  String achievementsDaysWatched(int count) {
    return '$count dae gekyk';
  }

  @override
  String achievementsBadgesEarned(int count) {
    return '$count kentekens verdien';
  }

  @override
  String get achievementsTopDirectors => 'Topregisseurs';

  @override
  String get achievementsTopActors => 'Topakteurs';

  @override
  String get achievementsLoadFailed => 'Kon nie jou prestasies laai nie.';

  @override
  String get friends => 'Vriende';

  @override
  String get friendsSubtitle =>
      'Sien wie aanlyn is en gesels met mense op hierdie bediener';

  @override
  String get friendsShowButton => 'Wys Vriende-knoppie';

  @override
  String get friendsShowButtonSubtitle =>
      'Vriende en klets vanaf die Achievement Badges-inprop';

  @override
  String get friendsMessages => 'Boodskappe';

  @override
  String friendsUnreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ongeleesde boodskappe',
      one: '1 ongeleesde boodskap',
      zero: 'Geen ongeleesde boodskappe nie',
    );
    return '$_temp0';
  }

  @override
  String get friendsRequests => 'Vriendskapsversoeke';

  @override
  String friendsRequestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wag vir jou',
      one: '1 wag vir jou',
      zero: 'Niks wag nie',
    );
    return '$_temp0';
  }

  @override
  String get friendsAdd => 'Voeg vriende by';

  @override
  String get friendsAddSubtitle => 'Vind mense op hierdie bediener';

  @override
  String get friendsPrivacy => 'Privaatheid';

  @override
  String get friendsPrivacySubtitle => 'Wat jou vriende kan sien';

  @override
  String get friendsOnline => 'Aanlyn';

  @override
  String get friendsOffline => 'Aflyn';

  @override
  String get friendsNone =>
      'Nog geen vriende nie. Voeg mense van hierdie bediener by om hulle hier te sien.';

  @override
  String friendsWatching(String title) {
    return 'Kyk tans na $title';
  }

  @override
  String friendsLastWatched(String title) {
    return 'Laas gekyk: $title';
  }

  @override
  String friendsLastSeen(String time) {
    return 'Laas gesien $time';
  }

  @override
  String get friendsLoadFailed =>
      'Kon dit nie laai nie. Gaan jou verbinding na en probeer weer.';

  @override
  String get friendsActionFailed =>
      'Dit het nie gewerk nie. Probeer oor \'n oomblik weer.';

  @override
  String get friendsIncoming => 'Wag vir jou';

  @override
  String get friendsOutgoing => 'Deur jou gestuur';

  @override
  String get friendsNoRequests => 'Geen vriendskapsversoeke nie.';

  @override
  String get friendsAccept => 'Aanvaar';

  @override
  String get friendsDecline => 'Weier';

  @override
  String get friendsCancelRequest => 'Kanselleer versoek';

  @override
  String friendsRequestFrom(String name) {
    return '$name wil vriende wees';
  }

  @override
  String friendsCancelRequestBody(String name) {
    return 'Wil jy die versoek wat jy aan $name gestuur het, terugtrek?';
  }

  @override
  String get friendsSearchHint => 'Soek mense';

  @override
  String get friendsNoMatches => 'Niemand pas by daardie naam nie.';

  @override
  String friendsRequestSent(String name) {
    return 'Versoek aan $name gestuur';
  }

  @override
  String get friendsSendRequest => 'Voeg as vriend by';

  @override
  String get friendsSendMessage => 'Stuur boodskap';

  @override
  String friendsOpenItem(String title) {
    return 'Maak $title oop';
  }

  @override
  String get friendsRemove => 'Verwyder vriend';

  @override
  String friendsRemoveBody(String name) {
    return 'Verwyder $name uit jou vriendelys? Jy kan hulle later weer byvoeg.';
  }

  @override
  String get friendsBlock => 'Blokkeer';

  @override
  String get friendsUnblock => 'Deblokkeer';

  @override
  String friendsBlockBody(String name) {
    return 'Wil jy $name blokkeer? Geeneen van julle sal vir mekaar direkte boodskappe kan stuur nie. Groepkletse wat julle deel, bly oop.';
  }

  @override
  String friendsUnblockBody(String name) {
    return 'Deblokkeer $name?';
  }

  @override
  String get friendsBlocked => 'Geblokkeerde gebruikers';

  @override
  String friendsProfileHidden(String name) {
    return '$name hou hul profiel privaat.';
  }

  @override
  String get friendsAppearOffline => 'Wys as vanlyn';

  @override
  String get friendsAppearOfflineSubtitle => 'Vriende sien jou altyd as vanlyn';

  @override
  String get friendsHideNowPlaying => 'Versteek wat ek kyk';

  @override
  String get friendsHideNowPlayingSubtitle =>
      'Vriende sien jou steeds aanlyn, maar nie wat tans speel nie';

  @override
  String get friendsHideLastWatched => 'Versteek wat ek laas gekyk het';

  @override
  String get friendsHideLastWatchedSubtitle =>
      'Vriende sal nie sien wat jy laas gekyk het terwyl jy vanlyn is nie';

  @override
  String get friendsMessageNotifications => 'Boodskapkennisgewings';

  @override
  String get friendsMessageNotificationsSubtitle =>
      'Wys \'n banier wanneer \'n vriend vir jou \'n boodskap stuur';

  @override
  String get friendsMuteDuringPlayback => 'Demp tydens afspeel';

  @override
  String get friendsMuteDuringPlaybackSubtitle =>
      'Geen boodskapbaniere terwyl \'n video of speletjie speel nie';

  @override
  String get friendsSaveFailed => 'Kon nie jou instellings stoor nie.';

  @override
  String get chatNew => 'Nuwe boodskap';

  @override
  String get chatNewSubtitle => 'Begin \'n klets met \'n vriend';

  @override
  String get chatNewGroup => 'Nuwe groep';

  @override
  String get chatNewGroupSubtitle => 'Klets met verskeie vriende tegelyk';

  @override
  String get chatNone => 'Nog geen boodskappe nie.';

  @override
  String get chatYou => 'Jy';

  @override
  String chatYouSaid(String text) {
    return 'Jy: $text';
  }

  @override
  String get chatPhoto => 'Foto';

  @override
  String get chatEmoji => 'Emoji';

  @override
  String get chatEmojiSearch => 'Soek emoji';

  @override
  String get chatNoRecentEmoji => 'Geen onlangse emoji nie';

  @override
  String get chatViewPhoto => 'Bekyk foto';

  @override
  String get chatHint => 'Skryf \'n boodskap';

  @override
  String get chatAttach => 'Stuur \'n foto';

  @override
  String get chatEdited => 'gewysig';

  @override
  String get chatSeen => 'Gesien';

  @override
  String get chatSent => 'Gestuur';

  @override
  String get chatEditing => 'Wysig tans boodskap';

  @override
  String get chatMessageOptions => 'Boodskapopsies';

  @override
  String get chatDeleteBody => 'Vee hierdie boodskap vir almal uit?';

  @override
  String get chatClear => 'Vee gesprek uit';

  @override
  String get chatClearBody =>
      'Vee elke boodskap in hierdie klets vir almal daarin uit?';

  @override
  String get chatGroupInfo => 'Groepinligting';

  @override
  String get chatGroupName => 'Groepnaam';

  @override
  String chatMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lede',
      one: '1 lid',
    );
    return '$_temp0';
  }

  @override
  String get chatOwner => 'Eienaar';

  @override
  String get chatAdmin => 'Admin';

  @override
  String get chatMakeAdmin => 'Maak administrateur';

  @override
  String get chatRemoveAdmin => 'Verwyder as admin';

  @override
  String get chatRemoveMember => 'Verwyder uit groep';

  @override
  String get chatAddMember => 'Voeg mense by';

  @override
  String get chatNobodyToAdd => 'Niemand oor om by te voeg nie.';

  @override
  String get chatLeave => 'Verlaat groep';

  @override
  String get chatLeaveBody =>
      'Verlaat hierdie groep? Iemand sal jou weer moet byvoeg om opnuut aan te sluit.';

  @override
  String get chatCreate => 'Skep groep';

  @override
  String get chatPickMembers => 'Kies ten minste twee vriende';

  @override
  String chatNewMessageFrom(String name) {
    return 'Nuwe boodskap van $name';
  }

  @override
  String get chatImageTooLarge => 'Daardie prent is groter as 8 MB.';

  @override
  String get chatImageUnsupported =>
      'Net PNG-, JPEG-, GIF- en WebP-prente kan gestuur word.';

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
  String get analyticsLibraryShare => 'Aandeel items per biblioteek';

  @override
  String get analyticsTopRating => 'Mees algemene gradering';

  @override
  String get analyticsTypicalRuntime => 'Tipiese looptyd';

  @override
  String analyticsShareOfItems(String percent) {
    return '$percent% van items';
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
  String get audiobookFullTimeline => 'Volledige tydlyn';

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
    return 'Datum bygevoeg: $date';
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
    return 'Oudiokodek ($codec) word nie direk ondersteun nie.';
  }

  @override
  String transcodeAudioCodecHintPassthrough(String codec) {
    return 'Wenk: As jou oudio-ontvanger of klankbalk $codec ondersteun, skakel Oudiodeurlaat in Oudio-instellings aan.';
  }

  @override
  String transcodeAudioChannelsExceeded(int channels) {
    return 'Die aantal oudiokanale ($channels) oorskry die spelerlimiet.';
  }

  @override
  String get transcodeAudioChannelsHint =>
      'Wenk: Pas \'Maks. oudiokanale\' of multikanaal-afmenging in Oudio-instellings aan.';

  @override
  String get transcodeSubtitleBurnInAssDisabled =>
      'ASS/SSA-onderskrifte vereis transkodering omdat direkte afspeel afgeskakel is.';

  @override
  String get transcodeSubtitleBurnInAssHint =>
      'Wenk: Skakel \'ASS/SSA direkte afspeel\' in Afspeelinstellings aan om direk sonder transkodering te speel.';

  @override
  String get transcodeSubtitleBurnInPgsDisabled =>
      'PGS-onderskrifte vereis transkodering omdat direkte afspeel afgeskakel is.';

  @override
  String get transcodeSubtitleBurnInPgsHint =>
      'Wenk: Skakel \'PGS direkte afspeel\' in Afspeelinstellings aan om direk sonder transkodering te speel.';

  @override
  String transcodeSubtitleNotSupportedWithCodec(String codec) {
    return 'Onderskrifformaat ($codec) word nie direk ondersteun nie en moet ingebrand word.';
  }

  @override
  String transcodeBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'Lêerbistempo ($fileBitrate) oorskry die ingestelde stroomlimiet ($maxBitrate).';
  }

  @override
  String transcodeServerBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'Die lêerbistempo ($fileBitrate) oorskry die stroomlimiet wat op die bediener gestel is ($maxBitrate).';
  }

  @override
  String get transcodeBitrateHint =>
      'Wenk: Verhoog \'Maks. stroombistempo\' in Afspeelinstellings om direkte stroom toe te laat.';

  @override
  String get transcodeResolutionHint =>
      'Wenk: Verhoog \'Maksimum resolusie\' in Afspeelinstellings om direkte stroom toe te laat.';

  @override
  String get transcodeVideoRangeNotSupported =>
      'Video se dinamiese omvang (bv. Dolby Vision / HDR) word nie deur hierdie skerm ondersteun nie.';

  @override
  String get transcodeDolbyVisionProfile7ElDisabled =>
      'Direkte afspeel van die Dolby Vision-profiel 7-verbeteringslaag is gedeaktiveer.';

  @override
  String get transcodeDolbyVisionProfile7ElHint =>
      'Wenk: Skakel \'Dolby Vision-profiel 7 direkte afspeel\' in Afspeelinstellings aan as jou skerm dit ondersteun.';

  @override
  String get transcodeDolbyVisionFallbackPreferenceTranscode =>
      'Transkodering word volgens gebruikersinstellings vir Dolby Vision-terugval verkies.';

  @override
  String get transcodeDolbyVisionFallbackHint =>
      'Wenk: Stel \'Dolby Vision-terugval\' in Afspeelinstellings op \'Speel as HDR10\' om transkodering te vermy.';

  @override
  String get transcodeDisplayReportsNoHdr =>
      'Gekoppelde skerm rapporteer nie ondersteuning vir HDR of Dolby Vision nie.';

  @override
  String get transcodeDisplayLacksHdr10ForFallback =>
      'Gekoppelde skerm het nie die HDR10-ondersteuning wat vir Dolby Vision-terugval nodig is nie.';

  @override
  String get transcodeAudioSampleRateNotSupported =>
      'Oudiomonstertempo word nie ondersteun nie.';

  @override
  String get transcodeAudioBitDepthNotSupported =>
      'Oudiobisdiepte word nie ondersteun nie.';

  @override
  String get transcodeRefFramesNotSupported =>
      'Videoverwysingsrame oorskry die speler se limiete.';

  @override
  String get transcodeAnamorphicVideoNotSupported =>
      'Anamorfiese video word nie ondersteun nie.';

  @override
  String get transcodeInterlacedVideoNotSupported =>
      'Verweefde video word nie ondersteun nie.';

  @override
  String get transcodeSecondaryAudioNotSupported =>
      'Sekondêre oudiostroom vereis transkodering.';

  @override
  String get transcodeDirectPlayError =>
      'Direkte afspeel word nie vir hierdie mediaformaat ondersteun nie.';

  @override
  String get sortServerOrder => 'Bedienervolgorde';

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
    return 'Sorteer: $option';
  }

  @override
  String get playlistSortOptions => 'Snitlys-sorteeropsies';

  @override
  String playlistSortPill(String sort) {
    return 'Sorteer: $sort';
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
  String get addToWatchlist => 'Voeg by kyklys';

  @override
  String get removeFromWatchlist => 'Verwyder uit kyklys';

  @override
  String get watchlistUpdateFailed => 'Kon nie kyklys opdateer nie';

  @override
  String get adminSearchParameters => 'Soekparameters';

  @override
  String get adminCurrentMetadata => 'Huidige metadata';

  @override
  String get adminLabelYear => 'Jaar';

  @override
  String get adminReplaceImages => 'Vervang bestaande beelde';

  @override
  String get adminBackToSearch => 'Terug na soekkriteria';

  @override
  String get grouping => 'Groepering';

  @override
  String get groupByType => 'Groepeer volgens tipe';

  @override
  String get playlistTypes => 'Afspeellystipes';

  @override
  String get playlistTypeVideo => 'Video';

  @override
  String get playlistTypeMusicVideo => 'Musiekvideo';

  @override
  String get playlistTypeAudio => 'Oudio (musiek)';

  @override
  String get playlistTypeAudiobook => 'Oudioboek';

  @override
  String get playlistTypeBook => 'Boek';

  @override
  String get playlistTypePhoto => 'Foto';

  @override
  String get playlistTypeMixed => 'Gemeng';

  @override
  String get videoPlaylistsSection => 'Video-afspeellyste';

  @override
  String get musicVideoPlaylistsSection => 'Musiekvideo-afspeellyste';

  @override
  String get audioPlaylistsSection => 'Oudio-snitlyste';

  @override
  String get audiobookPlaylistsSection => 'Oudioboek-afspeellyste';

  @override
  String get bookPlaylistsSection => 'Boekafspeellyste';

  @override
  String get photoPlaylistsSection => 'Foto-afspeellyste';

  @override
  String get mixedPlaylistsSection => 'Gemengde afspeellyste';

  @override
  String get currentTime => 'Huidige tyd';

  @override
  String get playbackTimeDisplay => 'Tyd by vorderingsbalk';

  @override
  String get settingsPlaybackTimeDisplayDescription =>
      'Kies watter tydetikette rondom die afspeelvorderingsbalk verskyn.';

  @override
  String get playbackTimeTotal => 'Totale duur';

  @override
  String get playbackTimeRemaining => 'Oorblywende tyd';

  @override
  String get playbackTimeEndsAt => 'Eindig om';

  @override
  String get playbackTimeElapsed => 'Verstreke tyd';

  @override
  String get playbackTimeVideoSection => 'Videospeler';

  @override
  String get playbackTimeMusicSection => 'Musiekspeler';

  @override
  String get playbackTimeSlotDescription =>
      'Kies wat hier vertoon word, of versteek dit.';

  @override
  String get playbackTimeAboveBarLeft => 'Bo balk, links';

  @override
  String get playbackTimeAboveBarCenter => 'Bo balk, middel';

  @override
  String get playbackTimeAboveBarRight => 'Bo balk, regs';

  @override
  String get playbackTimeBelowBarLeft => 'Onder balk, links';

  @override
  String get playbackTimeBelowBarCenter => 'Onder balk, middel';

  @override
  String get playbackTimeBelowBarRight => 'Onder balk, regs';

  @override
  String get settingsMusicPlaybackTimeDescription =>
      'Kies wat aan die regterkant van die musiekvorderingsbalk vertoon word.';

  @override
  String get groupByTitle => 'Groepeer volgens';

  @override
  String get groupByDecade => 'Dekade (jaar)';

  @override
  String get groupByParentalRating => 'Ouderdomsgradering';

  @override
  String get groupByStudio => 'Ateljee';

  @override
  String get showAlphabeticalFilters => 'Wys alfabet';

  @override
  String get libraryFolderView => 'Voueraansig';

  @override
  String get personalRatingStyle => 'Styl vir persoonlike graderings';

  @override
  String get personalRatingThumbs => 'Hou van / hou nie van nie';

  @override
  String get personalRatingStars => '5 sterre';

  @override
  String get personalRatingNumeric => 'Numeriese telling uit 10';

  @override
  String get personalRatingIntervals => 'Graderingsintervalle';

  @override
  String get personalRatingIntervalWhole => 'Heel (1)';

  @override
  String get personalRatingIntervalHalf => 'Half (0,5)';

  @override
  String get personalRatingIntervalQuarter => 'Kwart (0,25)';

  @override
  String get rate => 'Gradeer';

  @override
  String get like => 'Hou van';

  @override
  String get dislike => 'Hou nie van nie';

  @override
  String get personalRatingClear => 'Vee gradering uit';

  @override
  String get personalRatingRated => 'Gegradeer';

  @override
  String get personalRatingMine => 'My gradering';

  @override
  String get personalRatingSaveFailed => 'Kon nie gradering stoor nie';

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
  String get filterInProgress => 'Aan die gang';

  @override
  String get filterUnreleased => 'Nog nie vrygestel nie';

  @override
  String get filterTrailers => 'Lokprente';

  @override
  String get filterExtras => 'Ekstras';

  @override
  String get filterThemeSongs => 'Temaliedjies';

  @override
  String get filterThemeVideos => 'Temavideo\'s';

  @override
  String get source => 'Bron';

  @override
  String get years => 'Jare';

  @override
  String get audioLanguage => 'Oudiotaal';

  @override
  String get subtitleLanguage => 'Onderskriftaal';

  @override
  String get clearFilters => 'Vee filters uit';

  @override
  String get seerrShortcutsRow => 'Seerr-blaai';

  @override
  String get seerrReleased => 'Vrygestel';

  @override
  String get seerrMinRating => 'Minimum gradering';

  @override
  String get seerrMinVotes => 'Minimum stemme';

  @override
  String get seerrOriginalLanguage => 'Oorspronklike taal';

  @override
  String get seerrRuntime => 'Looptyd';

  @override
  String get seerrStatusReturning => 'Keer terug';

  @override
  String get seerrStatusPlanned => 'Beplan';

  @override
  String get seerrStatusInProduction => 'In produksie';

  @override
  String get seerrStatusCanceled => 'Gekanselleer';

  @override
  String get seerrStatusPilot => 'Loodsepisode';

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
  String get subtitleHdrSeparate => 'Afsonderlike HDR-styl';

  @override
  String get subtitleHdrSeparateSubtitle =>
      'Wit is baie helderder in HDR as in SDR, dus voorkom \'n dowwer styl hier verblinding';

  @override
  String get subtitleBold => 'Vetdruk';

  @override
  String get subtitleStrokeWidth => 'Dikte van teksomlyning';

  @override
  String get subtitleFont => 'Lettertipe';

  @override
  String get subtitleFontDescription =>
      'Lettertipes word van Google Fonts afgelaai wanneer jy dit die eerste keer kies';

  @override
  String subtitleFontDownloadFailed(String font) {
    return 'Kon nie $font aflaai nie';
  }

  @override
  String get subtitleShadow => 'Teksskaduwee';

  @override
  String get subtitleShadowIntensity => 'Skaduwee-intensiteit';

  @override
  String get subtitleShadowOffset => 'Skaduweeverskuiwing';

  @override
  String get subtitleShadowBlur => 'Skaduweevervaging';

  @override
  String get scrollSensitivity => 'Rolsensitiwiteit';

  @override
  String get scrollSensitivitySubtitle =>
      'Hoe ver een kerf van die muiswiel rol';

  @override
  String get mediaDetailsAndSpoilers => 'Mediabesonderhede en bederwers';

  @override
  String get openTrailersExternally => 'Maak lokprente in eksterne app oop';

  @override
  String get openTrailersExternallySubtitle =>
      'Lokprente maak in die YouTube-app of blaaier oop in plaas van die ingeboude speler';

  @override
  String get hideDetailsMediaDescription => 'Versteek mediabeskrywing';

  @override
  String get hideDetailsMediaDescriptionSubtitle =>
      'Versteek die beskrywing van die rolprent of episode.';

  @override
  String get toggleMediaDescriptionVisibility =>
      'Wissel sigbaarheid van mediabeskrywings';

  @override
  String get toggleMediaDescriptionVisibilityDescription =>
      'Versteek mediabeskrywings op verskeie besonderhedebladsye.';

  @override
  String get mediaDescriptionVisibilityTitle =>
      'Sigbaarheid van mediabeskrywings';

  @override
  String get hideMediaDescriptionMovie => 'Rolprentbladsye';

  @override
  String get hideMediaDescriptionMovieSubtitle =>
      'Versteek beskrywings op besonderhedebladsye vir rolprente';

  @override
  String get hideMediaDescriptionShow => 'Reeksbladsye';

  @override
  String get hideMediaDescriptionShowSubtitle =>
      'Versteek beskrywings op besonderhedebladsye vir TV-reekse';

  @override
  String get hideMediaDescriptionSeason => 'Seisoenbladsye';

  @override
  String get hideMediaDescriptionSeasonSubtitle =>
      'Versteek beskrywings op besonderhedebladsye vir seisoene';

  @override
  String get hideMediaDescriptionEpisode => 'Episodebladsye';

  @override
  String get hideMediaDescriptionEpisodeSubtitle =>
      'Versteek beskrywings op besonderhedebladsye vir episodes, episodelyste per seisoen en die spelerpaneel';

  @override
  String get hideMediaDescriptionBoxSet => 'Versamelingsbladsye';

  @override
  String get hideMediaDescriptionBoxSetSubtitle =>
      'Versteek beskrywings op bladsye vir versamelings en boksstelle';

  @override
  String get detailUseSeriesThumbnails => 'Gebruik reeksduimnaels';

  @override
  String get detailUseSeriesThumbnailsSubtitle =>
      'Vervang alle duimnaels op die Klassiek-besonderhedebladsy met die reeksduimnael';

  @override
  String get minimalistEpisodeDetails => 'Minimalistiese episodebesonderhede';

  @override
  String get minimalistEpisodeDetailsSubtitle =>
      'Wys elke episode se beskrywing, speeltyd en vordering op episodekaarte in die Minimalistiese styl.';

  @override
  String get hideHomeMediaDescription => 'Versteek mediabeskrywing';

  @override
  String get hideHomeMediaDescriptionSubtitle =>
      'Versteek die beskrywing van die rolprent of episode.';

  @override
  String get hideHomeWatchProgress => 'Versteek kykvordering';

  @override
  String get hideHomeWatchProgressSubtitle =>
      'Versteek die vorderingsbalk op plakkate wat jy begin kyk het.';

  @override
  String get hideHomeUnwatchedCount => 'Versteek ongekyk-telling';

  @override
  String get hideHomeUnwatchedCountSubtitle =>
      'Versteek die kenteken wat wys hoeveel episodes oor is om te kyk.';

  @override
  String get continueWatchingAndNextUpHeader => 'Kyk verder en Volgende';

  @override
  String get setupSkip => 'Slaan opstelling oor';

  @override
  String get setupNavbarQuestion => 'Waar wil jy die navigasiebalk hê?';

  @override
  String get setupMediaBarQuestion =>
      'Hoe moet die bokant van jou tuisskerm lyk?';

  @override
  String get setupHomeRowsQuestion => 'Hoe moet jou rye lyk?';

  @override
  String get setupDetailQuestion =>
      'Hoe moet \'n rolprent of reeks lyk wanneer jy dit oopmaak?';

  @override
  String get setupTourQuestion => 'Jy is gereed. Kyk wat nog alles hier is.';

  @override
  String get setupPlaybackLanguages => 'Afspeeltale';

  @override
  String get setupOptional => 'Opsioneel';

  @override
  String get setupStyleClassic => 'Klassiek';

  @override
  String get setupStyleModern => 'Moderne';

  @override
  String get setupRowsClassicHint =>
      'Kompak. Meer rye gelyktydig op die skerm.';

  @override
  String get setupRowsModernHint => 'Groter kaarte met titels daaronder.';

  @override
  String get setupRowsCarouselHint =>
      'Plakkate met \'n groot besonderhedepaneel onderaan.';

  @override
  String get setupDetailClassicHint => 'Alles in een stapel gesentreer.';

  @override
  String get setupDetailModernHint =>
      'Kinematografies, met oortjies vir rolverdeling en ekstras.';

  @override
  String get setupStyleSpotlight => 'Kollig';

  @override
  String get setupDetailSpotlightHint =>
      'Hoofbeeld eerste, met opspringkaarte vir rolverdeling en ekstras.';

  @override
  String get setupStyleNouveau => 'Nouveau';

  @override
  String get setupDetailNouveauHint =>
      'Volskerm, met afdelings onder mekaar in plaas van oortjies.';

  @override
  String get setupStyleMinimalist => 'Minimalisties';

  @override
  String get setupDetailMinimalistHint =>
      'Kunswerk, een speelknoppie en die episodes.';

  @override
  String get setupStyleStage => 'Verhoog';

  @override
  String get setupDetailStageHint =>
      'Die plakkaat vooraan, met Speel daaronder en die besonderhede langsaan.';

  @override
  String get setupStylePremiere => 'Première';

  @override
  String get setupDetailPremiereHint =>
      'Die titel gesentreer oor \'n volskerm-agtergrondbeeld, met al die res laer op die bladsy.';

  @override
  String get setupStyleQuickLook => 'Vinnige oorsig';

  @override
  String get setupDetailQuickLookHint =>
      '\'n Skuifpaneel oor die skerm waarop jy was, met speel en die basiese opsies, en die volledige bladsy net een druk ver.';

  @override
  String get setupStyleFrost => 'Matglas';

  @override
  String get setupDetailFrostHint =>
      'Die titel in \'n glasvenster oor sy vervaagde kunswerk, met oortjies onder die knoppies.';

  @override
  String get setupStyleMarquee => 'Marquee';

  @override
  String get setupDetailMarqueeHint =>
      'Verligte oortjies bo die titel, \'n kaartjie om te speel en elke deel van die bladsy agter sy eie oortjie.';

  @override
  String get marqueeNowShowing => 'Nou op skerm';

  @override
  String get marqueeDirectorsWriters => 'Regisseurs en skrywers';

  @override
  String get marqueePartOf => 'Deel van';

  @override
  String marqueeEpisodeNumber(int episode) {
    return 'E$episode';
  }

  @override
  String marqueeEpisodeRange(int first, int last) {
    return 'E$first-$last';
  }

  @override
  String get marqueeDirectPlayYes => 'Direkte afspeel op hierdie toestel';

  @override
  String get marqueeEpisodeDetails => 'Episodebesonderhede';

  @override
  String get marqueeOpenSeason => 'Maak seisoen oop';

  @override
  String get marqueeNowReading => 'Lees tans';

  @override
  String marqueeSeriesBook(String series, int number) {
    return '$series, boek $number';
  }

  @override
  String marqueeChapterOf(int number, int count) {
    return 'Hoofstuk $number van $count';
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
  String get marqueeComingSoon => 'Binnekort';

  @override
  String get marqueeNotInLibrary => 'Nie in jou biblioteek nie';

  @override
  String marqueeRequestedOn(String date) {
    return 'Versoek op $date';
  }

  @override
  String get marqueeArtist => 'Kunstenaar';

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
      other: '$count rolprente',
      one: '1 rolprent',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmOf(int position, int count) {
    return '$position van $count';
  }

  @override
  String marqueeInLibrary(int count) {
    return '$count in jou biblioteek';
  }

  @override
  String get marqueeDirectPlayNo => 'Transkodeer op hierdie toestel';

  @override
  String get setupNavbarStyleQuestion => 'Hoe moet die onderste balk lyk?';

  @override
  String get setupTopNavbarStyleQuestion => 'Hoe moet die boonste balk lyk?';

  @override
  String get setupSidebarStyleQuestion => 'Hoe moet die sybalk lyk?';

  @override
  String get setupNavbarStyleDockHint =>
      '\'n Swewende pil met etikette onder elke oortjie.';

  @override
  String get setupNavbarStyleSplitHint =>
      'Soek kry sy eie knoppie, en die balk krimp terwyl jy rol.';

  @override
  String get setupNavbarStyleStripHint =>
      '\'n Balk oor die volle breedte langs die onderste rand.';

  @override
  String get setupPickALook => 'Kies \'n voorkoms';

  @override
  String get setupTourMoreHeader => 'Daar wag nog meer in Instellings';

  @override
  String get setupTourBulletRequests => 'Seerr-versoeke';

  @override
  String get setupTourBulletThemes => 'Pasgemaakte temas';

  @override
  String get setupTourBulletDownloads => 'Aflyn-aflaaie';

  @override
  String get setupTourBulletMore => 'En nog baie meer';

  @override
  String setupStepOf(int current, int total) {
    return 'Stap $current van $total';
  }

  @override
  String get setupCurrent => 'Huidig';

  @override
  String get setupMoonbaseTitle => 'Voeg Moonbase by jou bediener';

  @override
  String get setupMoonbaseHint =>
      '\'n Gratis bedienerinprop wat meer van Moonfin ontsluit';

  @override
  String get setupMoonbaseIntro =>
      'Moonbase is gratis en loop op jou bediener. Daarmee kry Moonfin:';

  @override
  String get setupMoonbaseAskAdmin =>
      'Net \'n bedieneradministrateur kan dit installeer. Stuur hierdie skakel vir hulle.';

  @override
  String get setupMoonbaseManualSteps =>
      'Dit verg \'n paar stappe op jou bediener om dit te installeer. Almal is by hierdie skakel.';

  @override
  String get setupMoonbaseInstalling => 'Installeer tans Moonbase...';

  @override
  String get setupMoonbaseInstalled =>
      'Moonbase is geïnstalleer. Dit skakel aan wanneer die bediener herbegin, wat enigiets stop wat tans speel.';

  @override
  String get setupMoonbaseRestarting =>
      'Die bediener herbegin tans. Moonbase skakel aan sodra dit terug is.';

  @override
  String get moonbaseFeatureSync =>
      'Instellings gesinkroniseer oor jou toestelle';

  @override
  String get moonbaseFeatureRatings => 'Ekstra graderings en TMDB-resensies';

  @override
  String get moonbaseFeatureRows => 'Pasgemaakte rye uit jou gunstelinglyste';

  @override
  String get moonbaseFeatureGames =>
      'Retrospeletjies met gesinkroniseerde stoorlêers';

  @override
  String get moonbaseFeatureCalendar => '\'n Kalender van wat voorlê';

  @override
  String get moonbaseFeatureCollections =>
      'Jou eie volgorde vir elke versameling';

  @override
  String get moonbaseFeatureMessages =>
      'Boodskappe van jou bedieneradministrateur';

  @override
  String setupMoonbaseInstallFailed(String error) {
    return 'Moonbase kon nie geïnstalleer word nie. $error';
  }

  @override
  String get setupTvHint =>
      'Op en af vir voorskou · OK om te kies · Terug twee keer om oor te slaan';

  @override
  String get setupNavbarTopHint => 'Oortjies boaan die skerm.';

  @override
  String get setupNavbarLeftHint =>
      '\'n Skraal strook ikone langs die linkerkant.';

  @override
  String get setupNavbarBottomHint =>
      'Oortjies langs die onderste rand, maklik binne jou duim se bereik.';

  @override
  String get setupMediaBarMoonfinHint =>
      'Groot kunswerk met die titel, besonderhede en oorsig bo-oor.';

  @override
  String get setupMediaBarMakdHint =>
      'Groot kunswerk met \'n groot titellogo voorop.';

  @override
  String get setupMediaBarBookshelfHint =>
      'Titels gerangskik soos boekrûe, met die uitgestalde een na vore gerig.';

  @override
  String get setupMediaBarGalleryHint =>
      'Die uitgestalde titel oopgemaak, met die volgende paar langsaan in \'n ry.';

  @override
  String get setupMediaBarBannerHint =>
      '\'n Korter banier bo jou rye, sodat meer daarvan op die skerm pas.';

  @override
  String get setupMediaBarAyaHint =>
      'Kunswerk eerste in \'n geraamde paneel, met jou rye direk daaronder.';

  @override
  String get setupMediaBarOffHint =>
      'Geen uitgeligte area nie. Tuis maak direk op jou rye oop.';

  @override
  String get runSetupAgain => 'Voer opstelling weer uit';

  @override
  String get serverMessages => 'Boodskappe';

  @override
  String get serverMessagesEmpty => 'Nog geen boodskappe van jou bediener nie';

  @override
  String get serverMessagesMarkAllRead => 'Merk alles as gelees';

  @override
  String get serverMessagesShowButton => 'Wys Boodskappe-knoppie';

  @override
  String get serverMessagesShowButtonSubtitle =>
      'Voeg \'n knoppie by die kieslys vir boodskappe van jou bedieneradministrateur';

  @override
  String get showBookDiscoverTab => 'Wys ontdekking in boekbiblioteek';

  @override
  String get showBookDiscoverTabDescription =>
      'Blaai deur titels van Open Library en LibriVox in jou boek- en oudioboekbiblioteke';

  @override
  String get bookFoldersAsSeries => 'Hanteer boekvouers as reekse';

  @override
  String get bookFoldersAsSeriesDescription =>
      'Behandel vouers wat boeke bevat as reekse in plaas daarvan om op elke boek se metadata staat te maak';

  @override
  String get autoDownloadNewEpisodes => 'Laai nuwe episodes outomaties af';

  @override
  String get autoDownloadStop => 'Stop outomatiese aflaai';

  @override
  String autoDownloadKeepUnwatchedSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Laai nuwe episodes af, tot $count ongekykte episodes op \'n slag',
      one: 'Laai nuwe episodes af, tot 1 ongekykte episode op \'n slag',
      zero: 'Laai elke nuwe episode af',
    );
    return '$_temp0';
  }

  @override
  String autoDownloadStopSubtitle(String quality) {
    return 'Aan • $quality';
  }

  @override
  String get autoDownloadTranscodedForegroundNote =>
      'Getranskodeerde gehaltes laai net af terwyl Moonfin oop is. Oorspronklike gehalte laai ook in die agtergrond af.';

  @override
  String get autoDownloadTranscodedRunningNote =>
      'Getranskodeerde aflaaie kan nie ná \'n onderbreking hervat nie en begin weer van voor af. Oorspronklike gehalte kan hervat.';

  @override
  String get autoDownloadForegroundOnly => 'Laai net af terwyl Moonfin oop is';

  @override
  String get autoDownloadQualityTitle => 'Gehalte vir outomatiese aflaai';

  @override
  String autoDownloadEnabledFor(String title) {
    return 'Outomatiese aflaai geaktiveer vir $title';
  }

  @override
  String autoDownloadStoppedFor(String title) {
    return 'Outomatiese aflaai gestop vir $title';
  }

  @override
  String get smartDownloadsSection => 'Slim aflaaie';

  @override
  String get smartDownloadsEnable => 'Laai volgende episodes af';

  @override
  String get smartDownloadsEnableDescription =>
      'Wanneer jy \'n episode op enige toestel klaar gekyk het, laai Moonfin die volgende episodes af. Episodes wat dit aflaai, word geskrap sodra dit gekyk is.';

  @override
  String get smartDownloadsKeepReady => 'Episodes om afgelaai te hou';

  @override
  String smartDownloadsKeepReadySubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hou die volgende $count episodes afgelaai',
      one: 'Hou die volgende episode afgelaai',
    );
    return '$_temp0';
  }

  @override
  String get smartDownloadsKeepReadyLowered =>
      'Episodes wat reeds afgelaai is, bly op jou toestel. Die nuwe aantal geld vir toekomstige aflaaie.';

  @override
  String get autoDownloadSection => 'Outomatiese aflaaie';

  @override
  String get autoDownloadEnable => 'Aktiveer outomatiese aflaaie';

  @override
  String get autoDownloadEnableSubtitle =>
      'Laai nuwe episodes af van die reekse wat jy volg. Bestaande episodes kan steeds handmatig afgelaai word.';

  @override
  String get autoDownloadKeepUnwatched => 'Hou ongekykte episodes';

  @override
  String get autoDownloadKeepAll => 'Almal';

  @override
  String get autoDownloadDelete => 'Skrap afgelaaide episodes';

  @override
  String get autoDownloadDeleteFollowedSubtitle =>
      'Wanneer afgelaaide episodes van reekse wat jy volg, verwyder word nadat jy dit gekyk het';

  @override
  String get removeWatchedDownloads => 'Verwyder gekykte aflaaie';

  @override
  String get removeWatchedDownloadsSubtitle =>
      'Wanneer episodes en rolprente wat jy self afgelaai het, verwyder word. Slegs dié wat jy kyk nadat jy dit aangeskakel het, word verwyder';

  @override
  String get removeWatchedAsk => 'Vra my';

  @override
  String get deleteFinishedDownloadTitle => 'Skrap hierdie aflaai?';

  @override
  String deleteFinishedDownloadMessage(String title) {
    return 'Jy het $title klaar gekyk. Skrap die aflaai om spasie vry te stel, of hou dit en moenie weer vra nie.';
  }

  @override
  String get notNow => 'Nie nou nie';

  @override
  String get keepDownloaded => 'Hou afgelaai';

  @override
  String get keepDownloadedSubtitle =>
      'Verwyder dit nooit outomaties nadat dit gekyk is nie';

  @override
  String get autoDownloadDeleteNever => 'Nooit nie';

  @override
  String get autoDownloadDeleteImmediately => 'Direk nadat dit gekyk is';

  @override
  String get autoDownloadDeleteAfterDay => '1 dag nadat dit gekyk is';

  @override
  String get autoDownloadDeleteAfterWeek => '1 week nadat dit gekyk is';

  @override
  String get autoDownloadBackgroundRefresh => 'Kontroleer in die agtergrond';

  @override
  String get autoDownloadBackgroundRefreshSubtitle =>
      'Laat die stelsel gereeld vir nuwe episodes kontroleer terwyl Moonfin toe is';

  @override
  String get autoDownloadBackgroundRefreshDenied =>
      'Agtergrond-appverfrissing is vir Moonfin gedeaktiveer. Aktiveer dit in iOS-instellings.';

  @override
  String get autoDownloadBackgroundRestrictedAndroid =>
      'Agtergrondgebruik is vir Moonfin in Android-instellings beperk.';

  @override
  String get autoDownloadCheckNow => 'Kontroleer nou';

  @override
  String get autoDownloadChecking => 'Gaan tans na...';

  @override
  String get autoDownloadNeverChecked => 'Nog nie gekontroleer nie';

  @override
  String autoDownloadLastCheck(String when, int queued) {
    String _temp0 = intl.Intl.pluralLogic(
      queued,
      locale: localeName,
      other: '$queued episodes in die waglys',
      one: '1 episode in die waglys',
      zero: 'niks nuuts nie',
    );
    return 'Laaste kontrole $when: $_temp0';
  }

  @override
  String autoDownloadLastCheckFailed(String when, String error) {
    return 'Laaste kontrole $when het misluk: $error';
  }

  @override
  String get autoDownloadFollowedSeries => 'Gevolgde reekse';

  @override
  String get autoDownloadNoSubscriptions =>
      'Maak \'n reeks oop en kies \"Laai nuwe episodes outomaties af\" in sy aflaaikieslys';

  @override
  String get autoDownloadRemove => 'Hou op volg';

  @override
  String get autoDownloadStorageFull => 'Nie genoeg stoorplek nie';

  @override
  String get autoDownloadWaitingForWifi => 'Wag vir Wi-Fi';

  @override
  String get downloadNotificationRunning => 'Laai tans af';

  @override
  String downloadNotificationRunningBatch(int done, int total) {
    return 'Laai tans af ($done/$total)';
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
      other: 'Aflaaie voltooi',
      one: 'Aflaai voltooi',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSaved(String name) {
    return '$name vir aflyngebruik gestoor';
  }

  @override
  String downloadNotificationSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items vir vanlyn gebruik gestoor',
      one: '1 item vir vanlyn gebruik gestoor',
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
  String get downloadNotificationFailedTitle => 'Aflaai het misluk';

  @override
  String downloadNotificationFailedBody(String name, String error) {
    return '$name: $error';
  }

  @override
  String get serverMessagesNotificationTitle => 'Afgeleë boodskap';

  @override
  String get serverMessagesNotificationReceived => 'Boodskap ontvang';

  @override
  String get downloadStorageLimitReached =>
      'Stoorlimiet bereik. Stel spasie vry of verhoog die limiet.';

  @override
  String downloadNotEnoughStorage(String needed, String free) {
    return 'Nie genoeg stoorplek nie: $needed nodig, $free beskikbaar';
  }

  @override
  String get autoDownloadStorageFullTitle =>
      'Nie genoeg stoorplek vir nuwe episodes nie';

  @override
  String autoDownloadStorageFullBody(int count, String name, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count episodes wag vir spasie.',
      one: '$name het $size nodig.',
    );
    return '$_temp0 Maak spasie vry of verhoog die aflaailimiet.';
  }

  @override
  String get pageTransitions => 'Bladsy-oorgange';

  @override
  String get pageTransitionsSubtitle =>
      'Pas die vervaagtyd aan wanneer jy tussen bladsye navigeer';

  @override
  String get navigationSpeed => 'Navigasiespoed';

  @override
  String get navigationSpeedSubtitle =>
      'Pas aan hoe vinnig die fokusaanwyser tussen items en rye beweeg';

  @override
  String get modernCardsTransitionSpeed => 'Oorgangspoed van moderne kaarte';

  @override
  String get modernCardsTransitionSpeedSubtitle =>
      'Pas die animasiespoed aan wanneer gefokuste moderne kaarte vergroot';

  @override
  String get animationSpeedExtraSlow => 'Ekstra stadig';

  @override
  String get animationSpeedSlow => 'Stadig';

  @override
  String get animationSpeedMedium => 'Medium';

  @override
  String get animationSpeedFast => 'Vinnig';

  @override
  String get animationSpeedOff => 'Af';

  @override
  String get pageTransitionFadeNone => 'Geen vervaging';

  @override
  String get pageTransitionFadeShort => 'Kort vervaging';

  @override
  String get pageTransitionFadeMedium => 'Medium vervaging';

  @override
  String get pageTransitionFadeLong => 'Lang vervaging';

  @override
  String get siriRemoteSwipeSensitivity => 'Raakvlak-veegsensitiwiteit';

  @override
  String get siriRemoteSwipeSensitivityDescription =>
      'Hoe ver die fokus beweeg vir elke veeg op die Siri Remote-raakvlak';

  @override
  String get appleTvHomeScreen => 'Apple TV-tuisskerm';

  @override
  String get topShelf => 'Top Shelf';

  @override
  String get topShelfDescription =>
      'Wat die Apple TV-tuisskerm bo die Moonfin-ikoon wys wanneer dit gekies is. Hierdie instelling bly op hierdie toestel.';

  @override
  String get topShelfLatestMedia => 'Nuutste media';

  @override
  String get topShelfAppBanner => 'Moonfin-banier';

  @override
  String get keepVideoClearOfDynamicIsland =>
      'Hou video weg van die Dynamic Island';

  @override
  String get keepVideoClearOfDynamicIslandDescription =>
      'In landskapmodus bedek die kamerabehuising een rand van die skerm. Dit hou die beeld daarvan weg, wat slegs \'n verskil maak vir video wat wyd genoeg is om so ver te reik.';

  @override
  String get bottomNavbarStyle => 'Styl van onderste balk';

  @override
  String get bottomNavbarStyleDock => 'Dok';

  @override
  String get bottomNavbarStyleSplit => 'Gesplits';

  @override
  String get bottomNavbarStyleStrip => 'Strook';

  @override
  String get bottomNavbarTabs => 'Oortjies op onderste balk';

  @override
  String get bottomNavbarTabsDescription =>
      'Speld tot 3 oortjies tussen Tuis en Jy vas. Alles anders is in die sentrum van die onderste navigasiebalk.';

  @override
  String get bottomNavbarTabsAutomatic => 'Outomaties';

  @override
  String get bottomNavbarTabsPinned => 'Vasgespeld';

  @override
  String get bottomNavbarTabsAvailable => 'Beskikbaar';

  @override
  String get bottomNavbarTabsReset => 'Stel terug na outomaties';

  @override
  String get bottomNavbarTabsLimit =>
      'Jy kan tot 3 oortjies vasspeld. Verwyder een om \'n ander een vas te speld.';

  @override
  String get bottomNavbarTabTurnedOff => 'Afgeskakel onder Knoppies';

  @override
  String get bottomNavbarSplitSearchNote =>
      'In die Gesplits-styl het Soek altyd sy eie knoppie.';

  @override
  String get bottomNavbarButtonsNote =>
      'Dit bepaal wat in die sentrum van die onderste navigasiebalk wys en watter oortjies jy op die onderste balk kan vasspeld. Oortjies wat reeds op die balk is, word nie hier gelys nie.';

  @override
  String get navYou => 'Jy';

  @override
  String get cinemaSkipPrerolls => 'Oorslaanknoppie vir Bioskoopmodus';

  @override
  String get cinemaSkipPrerollsDescription =>
      'Wys \'n \"Slaan oor\"-knoppie tydens Bioskoopmodus-lokprente, advertensies en ander voorafvideo\'s.';

  @override
  String get detailsPage => 'Besonderhedebladsy';

  @override
  String get storageAndDownloads => 'Stoorplek & aflaaie';

  @override
  String get integrations => 'Integrasies';

  @override
  String get settingsSync => 'Instellings-sinkronisering';

  @override
  String get settingsSyncSubtitle =>
      'Moonbase-inpropsinkronisering en aanpassingsprofiele';

  @override
  String get navigationBar => 'Navigasiebalk';

  @override
  String get homeRows => 'Rye';

  @override
  String get arrangeRows => 'Rangskik rye';

  @override
  String get arrangeRowsSubtitle =>
      'Skakel rye aan en af en skuif dit met Links en Regs';

  @override
  String get homeRowsSubtitle =>
      'Skakel rye aan of af en verander hul volgorde';

  @override
  String get rowOptions => 'Ry-opsies';

  @override
  String get rowOptionsSubtitle => 'Sortering en inhoud vir elke ry';

  @override
  String get imageTypePerRow => 'Beeldtipe per ry';

  @override
  String get externalSources => 'Eksterne bronne';

  @override
  String get qualityAndDecoding => 'Gehalte en dekodering';

  @override
  String get qualityAndDecodingSubtitle =>
      'Bistempo, resolusie, dekodering, HDR en Dolby Vision';

  @override
  String get skippingAndAutoplay => 'Oorslaan en outospeel';

  @override
  String get advancedPlayback => 'Gevorderde afspeel';

  @override
  String get advancedPlaybackSubtitle =>
      'Spelerroetering, eksterne spelers en mpv';

  @override
  String get advancedPlaybackOpenInExternalPlayer =>
      'Maak in eksterne speler oop';

  @override
  String get advancedPlaybackTranscodeHigh =>
      'Transkodeer stroom: Hoë gehalte (1080p)';

  @override
  String get advancedPlaybackTranscodeMedium =>
      'Transkodeer stroom: Medium gehalte (720p)';

  @override
  String get advancedPlaybackTranscodeLow =>
      'Transkodeer stroom: Lae gehalte (480p)';

  @override
  String get settingsAccountSubtitle =>
      'Aanmelding, PIN-kode, kindermodus, ouerbeheer en sinkronisering van instellings';

  @override
  String get settingsGeneralSubtitle =>
      'Taal, horlosie, toevoer en werkverrigting';

  @override
  String get settingsAppearanceSubtitle =>
      'Navigasie, tuisskerm, biblioteke, besonderhedebladsy en temas';

  @override
  String get settingsHomeScreenSubtitle =>
      'Rye, mediabalk, voorkoms en eksterne bronne';

  @override
  String get settingsLibrariesEntrySubtitle =>
      'Biblioteeksigbaarheid, -volgorde en -bladsye';

  @override
  String get settingsDetailsPageSubtitle =>
      'Uitleg, knoppies, afdelings, graderings en temamusiek';

  @override
  String get settingsPlaybackSubtitle =>
      'Speler, gehalte, oudio, onderskrifte, oorslaan en kykpartytjies';

  @override
  String get settingsStorageSubtitle => 'Aflaaie, stoorligging en die beeldkas';

  @override
  String get settingsServicesSubtitle => 'Seerr en prestasiekentekens';

  @override
  String get settingsSignInSection => 'Aanmelding';

  @override
  String get settingsFamilySection => 'Gesin';

  @override
  String get settingsServersSection => 'Bedieners';

  @override
  String get settingsLanguageSection => 'Taal';

  @override
  String get settingsInputSection => 'Toevoer';

  @override
  String get settingsMotionSection => 'Beweging';

  @override
  String get settingsContentsSection => 'Inhoud';

  @override
  String get settingsLooksSection => 'Voorkoms';

  @override
  String get settingsAudioAndSubtitlesSection => 'Oudio en onderskrifte';

  @override
  String get settingsSkippingAndQueueSection => 'Oorslaan en waglys';

  @override
  String get settingsWatchTogetherSection => 'SyncPlay geaktiveer';

  @override
  String get settingsAdvancedSection => 'Gevorderd';

  @override
  String get settingsDecodingAndRenderingSection => 'Dekodering en weergawe';

  @override
  String get settingsAudioStreamSection => 'Oudiostroom';

  @override
  String get settingsAudioOutputSection => 'Oudio-uitvoer';

  @override
  String get settingsPassthroughSettingsSection => 'Deurlaatinstellings';

  @override
  String get settingsSeerrHomePageRowsSection => 'Seerr-rye op tuisbladsy';

  @override
  String get settingsSavedCustomHomeRowsSection =>
      'Gestoorde pasgemaakte tuisrye';

  @override
  String get settingsRewatchSection => 'Kyk weer';

  @override
  String get favoritesSwitchViewSection => 'Wissel aansig';

  @override
  String get playerSettingsSubtitle =>
      'Kontroles, spoel, spelerknoppies en spoelvoorskoue';

  @override
  String get siloPasswordChangeTitle => 'Kies \'n nuwe wagwoord';

  @override
  String get siloPasswordChangeMessage =>
      'Hierdie rekening het \'n tydelike wagwoord. Kies \'n nuwe een om aanmelding te voltooi.';

  @override
  String get siloPasswordChangeNew => 'Nuwe wagwoord';

  @override
  String get siloPasswordChangeConfirm => 'Bevestig nuwe wagwoord';

  @override
  String get siloPasswordChangeSubmit => 'Verander wagwoord';

  @override
  String siloPasswordChangeTooShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Gebruik minstens $count karakters',
      one: 'Gebruik minstens 1 karakter',
    );
    return '$_temp0';
  }

  @override
  String get siloPasswordChangeTooLong => 'Daardie wagwoord is te lank';

  @override
  String get siloPasswordChangeMismatch => 'Die wagwoorde stem nie ooreen nie';

  @override
  String get siloPasswordChangeSameAsTemporary =>
      'Kies \'n wagwoord wat van die tydelike een verskil';

  @override
  String get siloPasswordChangeFailed =>
      'Kon nie die wagwoord verander nie. Probeer weer.';

  @override
  String get siloPasswordChangeUnavailable =>
      'Hierdie rekening het \'n tydelike wagwoord, en hierdie bediener laat nie toe dat dit hier verander word nie. Verander dit in Silo se webtoepassing en meld dan weer aan.';

  @override
  String get siloPasswordChangedSignInAgain =>
      'Jou wagwoord is verander. Meld aan met die nuwe wagwoord.';

  @override
  String get siloServerRowSubtitle => 'Van jou bediener';

  @override
  String get playlistSortReleaseDate => 'Vrystellingsdatum';

  @override
  String get playlistSortCriticRating => 'Resensentegradering';

  @override
  String get playlistSortRuntime => 'Looptyd';

  @override
  String get playlistSortLastPlayed => 'Laas gespeel';

  @override
  String get playlistSortPlayCount => 'Afspeeltelling';

  @override
  String get playlistSortRandom => 'Ewekansig';

  @override
  String playlistFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aktief',
      one: '1 aktief',
    );
    return '$_temp0';
  }

  @override
  String get playlistNoMatchingTracks =>
      'Geen snitte pas by die aktiewe filters nie';

  @override
  String get librarySortPlaylistOrder => 'Afspeellysvolgorde';

  @override
  String get librarySortDateAdded => 'Datum bygevoeg';

  @override
  String get librarySortDateEpisodeAdded => 'Datum episode bygevoeg';

  @override
  String get librarySortParentalRating => 'Ouderdomsgradering';

  @override
  String get librarySortMyRating => 'My gradering';

  @override
  String get librarySortAlbumArtist => 'Albumkunstenaar';

  @override
  String get librarySortAlbum => 'Album';

  @override
  String get librarySortArtist => 'Kunstenaar';

  @override
  String get librarySortTrackNumber => 'Snitnommer';

  @override
  String get librarySortGenre => 'Genre';

  @override
  String get librarySortFoldersFirst => 'Vouers eerste';

  @override
  String get librarySortLength => 'Lengte';

  @override
  String get homeScreenBackdrop => 'Tuisskerm-agtergrondbeeld';

  @override
  String get homeScreenBackdropFullScreen => 'Volskerm';

  @override
  String get homeScreenBackdropCorner => 'Hoek';

  @override
  String get homeScreenBackdropTop => 'Bokant';

  @override
  String get detailsScreenBackdrop => 'Agtergrondbeeld op besonderhedeskerm';

  @override
  String get shuffleBackdrops => 'Skommel agtergrondbeelde';

  @override
  String get shuffleBackdropsDescription =>
      'Wys agtergrondbeelde in bediener- of ewekansige volgorde';

  @override
  String get backdropDuration => 'Duur van agtergrondbeeld';

  @override
  String get detailsBackdropSize => 'Agtergrondbeeldgrootte';

  @override
  String get detailsBackdropFullScreen => 'Volskerm';

  @override
  String get detailsBackdropFit => 'Gepas';

  @override
  String get libraryBackdrops => 'Biblioteek-agtergrondbeelde';

  @override
  String get playbackInfoChannel => 'Kanaal';

  @override
  String get playbackInfoProgram => 'Program';

  @override
  String get playbackInfoWhy => 'Hoekom';

  @override
  String get playbackInfoServerCompatibilityCheck =>
      'Bedienerversoenbaarheidstoets';

  @override
  String get playbackInfoBitrateUnavailable => 'Bistempo nie beskikbaar nie';

  @override
  String get playbackInfoQualityLimit => 'Gehaltelimiet';

  @override
  String get playbackInfoFrameRate => 'Raamtempo';

  @override
  String get playbackInfoDelivery => 'Lewering';

  @override
  String get playbackInfoFile => 'Lêer';

  @override
  String get playbackInfoTechnical => 'Tegnies';

  @override
  String get playbackInfoDevice => 'Toestel';

  @override
  String get playbackInfoAudioRoute => 'Oudioroete';

  @override
  String get playbackInfoSurround51 => '5.1-omringklank';

  @override
  String get playbackInfoSurround71 => '7.1-omringklank';

  @override
  String playbackInfoChannelCount(int count) {
    return '$count kanale';
  }

  @override
  String get playbackInfoBurnedIn => 'Deur die bediener ingebrand';

  @override
  String playbackInfoOriginal(String value, String original) {
    return '$value (oorspronklik $original)';
  }

  @override
  String playbackInfoConvertedFrom(String value, String source) {
    return '$value (omgeskakel van $source)';
  }

  @override
  String playbackInfoResolutionConverted(
    String name,
    String size,
    String source,
  ) {
    return '$name ($size, omgeskakel van $source)';
  }

  @override
  String get playbackInfoNoteDirectPlay =>
      'Speel tans die oorspronklike lêer soos dit is.';

  @override
  String get playbackInfoNoteDirectStream =>
      'Die bediener verpak tans die lêer oor sonder om dit om te skakel.';

  @override
  String get playbackInfoNoteLiveRelay =>
      'Die bediener stuur die kanaal sonder omskakeling deur.';

  @override
  String playbackInfoFrameRateFrom(String rate, String source) {
    return '$rate fps ($source)';
  }

  @override
  String get playbackInfoRateSourceHeader => 'stroomkopskrif';

  @override
  String get playbackInfoRateSourceMeasured => 'gemeet';

  @override
  String get playbackInfoRateSourceServer => 'bediener';

  @override
  String get playbackInfoServerFrameRate => 'Bedienerraamtempo';

  @override
  String get playbackInfoScan => 'Skandering';

  @override
  String get playbackInfoProgressive => 'Progressief';

  @override
  String get playbackInfoInterlaced => 'Geïnterlinieerd';

  @override
  String get playbackInfoRepeatedFields => 'Telecine (herhaalde velde)';

  @override
  String get playbackInfoHdmiOutput => 'HDMI-uitvoer';

  @override
  String playbackInfoDisplayMode(String width, String height, String rate) {
    return '$width×$height @ $rate Hz';
  }

  @override
  String get playbackInfoRateCorrections => 'Tempokorreksies';

  @override
  String get playbackInfoAudioOutput => 'Uitvoer';

  @override
  String playbackInfoPassthroughOf(String codec) {
    return 'Deurlaat ($codec)';
  }

  @override
  String playbackInfoDecodedTo(String channels) {
    return 'Gedekodeer ($channels)';
  }

  @override
  String get playbackInfoNoteTranscodeVideo =>
      'Die bediener skakel tans die video om sodat hierdie toestel dit kan speel.';

  @override
  String get playbackInfoNoteTranscodeAudio =>
      'Die bediener skakel tans die oudio om sodat hierdie toestel dit kan speel.';

  @override
  String get playbackInfoNoteTranscodeBoth =>
      'Die bediener skakel tans die video en oudio om sodat hierdie toestel dit kan speel.';

  @override
  String get playbackInfoNoteTranscodeUnknown =>
      'Die bediener skakel tans hierdie lêer om sodat hierdie toestel dit kan speel.';

  @override
  String get playbackInfoNoteTranscodeVideoBitrate =>
      'Die bediener skakel die video om sodat dit onder die stroomlimiet bly.';

  @override
  String get playbackInfoNoteTranscodeAudioBitrate =>
      'Die bediener skakel die oudio om sodat dit onder die stroomlimiet bly.';

  @override
  String get playbackInfoNoteTranscodeBothBitrate =>
      'Die bediener skakel die video en oudio om sodat dit onder die stroomlimiet bly.';

  @override
  String get playbackInfoNoteTranscodeUnknownBitrate =>
      'Die bediener skakel hierdie lêer om sodat dit onder die stroomlimiet bly.';

  @override
  String get playbackInfoNoteOffline => 'Speel tans \'n afgelaaide kopie.';

  @override
  String get playbackInfoWhyForced =>
      'Transkodering word in instellings afgedwing';

  @override
  String get playbackInfoWhyBitrate =>
      'Die bistempo is hoër as die stroomlimiet';

  @override
  String get playbackInfoWhyContainer =>
      'Hierdie toestel kan nie hierdie lêertipe speel nie';

  @override
  String get playbackInfoWhyVideo =>
      'Hierdie toestel kan nie hierdie videoformaat speel nie';

  @override
  String get playbackInfoWhyHdr =>
      'Hierdie toestel kan nie hierdie HDR-formaat vertoon nie';

  @override
  String get playbackInfoWhyAudio =>
      'Hierdie toestel kan nie hierdie oudioformaat speel nie';

  @override
  String get playbackInfoWhySubtitles =>
      'Onderskrifte word in die video ingebrand';

  @override
  String get playbackInfoWhyOther => 'Die lêer kon nie direk gespeel word nie';

  @override
  String playbackInfoWhyBitrateLimit(String bitrate, String limit) {
    return '$bitrate oorskry die stroomlimiet van $limit';
  }

  @override
  String playbackInfoWhyContainerName(String container) {
    return 'Hierdie toestel kan nie $container-lêers oopmaak nie';
  }

  @override
  String playbackInfoWhyVideoCodec(String codec) {
    return 'Hierdie toestel kan nie $codec-video speel nie';
  }

  @override
  String playbackInfoWhyVideoProfileUnknown(String codec) {
    return 'Die bediener kon nie hierdie stroom se $codec-profiel verifieer nie.';
  }

  @override
  String playbackInfoWhyVideoProfile(String codec, String profile) {
    return 'Hierdie toestel kan nie $codec-video ($profile) speel nie';
  }

  @override
  String playbackInfoWhyVideoLevel(String codec, String level) {
    return 'Hierdie toestel kan nie $codec-video op vlak $level speel nie';
  }

  @override
  String playbackInfoWhyVideoBitDepth(int bits) {
    return 'Hierdie toestel kan nie $bits-bis-video speel nie';
  }

  @override
  String playbackInfoWhyVideoResolution(String resolution) {
    return 'Hierdie toestel kan nie $resolution-video speel nie';
  }

  @override
  String playbackInfoWhyVideoFrameRate(String fps) {
    return 'Hierdie toestel kan nie video teen $fps fps speel nie';
  }

  @override
  String get playbackInfoWhyInterlaced =>
      'Hierdie toestel kan nie geïnterlinieerde video speel nie';

  @override
  String get playbackInfoWhyAnamorphic =>
      'Hierdie toestel kan nie anamorfiese video speel nie';

  @override
  String playbackInfoWhyHdrName(String range) {
    return 'Hierdie toestel kan nie $range vertoon nie';
  }

  @override
  String playbackInfoWhyAudioCodec(String format) {
    return 'Hierdie toestel kan nie $format-oudio speel nie';
  }

  @override
  String playbackInfoWhyAudioProfile(String fullFormat) {
    return 'Hierdie toestel kan nie $fullFormat speel nie';
  }

  @override
  String playbackInfoWhyAudioChannels(String channels) {
    return 'Hierdie toestel kan nie $channels-oudio speel nie';
  }

  @override
  String playbackInfoWhyAudioSampleRate(String rate) {
    return 'Hierdie toestel kan nie oudio teen $rate kHz speel nie';
  }

  @override
  String playbackInfoWhyAudioBitDepth(int bits) {
    return 'Hierdie toestel kan nie $bits-bis-oudio speel nie';
  }

  @override
  String get playbackInfoWhyAudioExternal =>
      'Die oudiosnit is in \'n aparte lêer';

  @override
  String get playbackInfoWhySecondaryAudio =>
      'Hierdie toestel kan slegs die eerste oudiosnit speel';

  @override
  String playbackInfoWhySubtitleFormat(String format) {
    return '$format-onderskrifte word in die video ingebrand';
  }

  @override
  String get playbackInfoDroppedFrames => 'Verlore rame';

  @override
  String get playFromServer => 'Speel vanaf bediener';

  @override
  String get settingsApplePlayerUi => 'Videospeler';

  @override
  String get settingsApplePlayerUiStandard => 'Standaard';

  @override
  String get settingsApplePlayerUiNative => 'Inheemse Apple-styl';

  @override
  String get playerTransportPosition => 'Afspeelknoppies';

  @override
  String get playerTransportPositionDescription =>
      'Wys die speel-, oorslaan- en spoelknoppies in die middel van die video of vasgeheg in die onderste balk';

  @override
  String get playerTransportOnScreen => 'Op die skerm';

  @override
  String get playerTransportDocked => 'Geanker';

  @override
  String get incompleteRecording => 'Onvolledig';

  @override
  String incompleteRecordingMinutes(int recorded, int expected) {
    return '$recorded van $expected min';
  }

  @override
  String completeShowingScheduled(String dateTime) {
    return 'Volledige uitsending geskeduleer: $dateTime';
  }

  @override
  String completeCopyRecorded(String dateTime) {
    return 'Volledige kopie opgeneem: $dateTime';
  }

  @override
  String get noCompleteShowingFound => 'Geen volledige uitsending gevind nie';

  @override
  String get keepAsComplete => 'Behou as volledig';

  @override
  String get keptAsComplete => 'As voltooid gemerk';

  @override
  String get unableToKeepAsComplete => 'Kon nie as voltooi merk nie';

  @override
  String recordPromptTitle(String name) {
    return 'Neem $name op';
  }

  @override
  String recordPromptStarted(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          'Hierdie uitsending het $minutes minute gelede begin, dus sal die opname die begin mis.',
      one: 'Hierdie uitsending het 1 minuut gelede begin, dus sal die opname die begin mis.',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptAlsoRecordLater =>
      'Wil jy ook die toekomstige uitsending opneem om \'n volledige opname te kry?';

  @override
  String get recordPromptSearchLater =>
      'Neem ook \'n toekomstige uitsending outomaties op sodra een gevind word, om \'n volledige opname te kry?';

  @override
  String get recordPromptNow => 'Nou';

  @override
  String get recordPromptLater => 'Toekomstige uitsending';

  @override
  String recordPromptAired(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min reeds uitgesaai',
      one: '1 min reeds uitgesaai',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptUncertainMatch =>
      'Slegs volgens titel en beskrywing gepas. Maak seker dis dieselfde program.';

  @override
  String get recordPromptDescriptionsDiffer =>
      'Die beskrywings verskil, dus kan dit \'n ander program wees.';

  @override
  String recordPromptSameEpisode(int season, int episode) {
    return 'Dieselfde episode (S$season:E$episode)';
  }

  @override
  String get recordPromptAlreadyScheduled => 'Reeds geskeduleer om op te neem';

  @override
  String get recordPromptTomorrow => 'Môre';

  @override
  String get recordNowOnly => 'Neem slegs nou op';

  @override
  String recordNowAnd(String when) {
    return 'Neem nou en $when op';
  }

  @override
  String get recordNowAndLater => 'Neem nou en toekomstige uitsending op';

  @override
  String recordOnlyLater(String when) {
    return 'Neem slegs $when op';
  }

  @override
  String get recordLaterShowingOnly => 'Neem slegs toekomstige uitsending op';

  @override
  String get laterShowingOnlyRequested =>
      'Die toekomstige uitsending sal opgeneem word.';

  @override
  String get unableToRequestLaterShowingOnly =>
      'Kon nie die toekomstige uitsending aanvra nie, dus sal niks opgeneem word nie.';

  @override
  String get laterShowingRequested =>
      'Opname het begin. \'n Toekomstige uitsending sal ook opgeneem word.';

  @override
  String get unableToRequestLaterShowing =>
      'Opname het begin, maar kon nie \'n toekomstige uitsending versoek nie.';

  @override
  String get siloCodeSignIn => 'Meld aan met \'n kode';

  @override
  String siloCodeSignInInstruction(String address) {
    return 'Skandeer die QR-kode met jou foon, of gaan na $address op enige aangemelde toestel en voer hierdie kode in:';
  }

  @override
  String get siloCodeSignInInstructionNoLink =>
      'Voer hierdie kode in Silo in op \'n toestel waar jy aangemeld is:';

  @override
  String get siloCodeSignInOpened =>
      'Kode gevind. Keur die aanmelding op jou ander toestel goed.';

  @override
  String get siloCodeSignInDenied => 'Hierdie aanmelding is afgekeur.';

  @override
  String get siloCodeSignInNewCode => 'Kry \'n nuwe kode';

  @override
  String get siloCodeSignInOff =>
      'Aanmelding met \'n kode is op hierdie bediener afgeskakel.';

  @override
  String get siloCodeSignInPasswordChangeRequired =>
      'Hierdie rekening het \'n tydelike wagwoord. Meld een keer met die wagwoord aan om dit te vervang.';

  @override
  String get siloApproveSignIn => 'Keur \'n aanmelding goed';

  @override
  String get siloApproveSignInHint =>
      'Kode wat op die ander toestel gewys word';

  @override
  String get siloApproveSignInApprove => 'Keur goed';

  @override
  String get siloApproveSignInDone =>
      'Goedgekeur. Die ander toestel meld tans aan.';

  @override
  String get siloApproveSignInNoRequest =>
      'Daar wag geen aanmelding met daardie kode nie. Gaan dit na, of kry \'n nuwe kode op die ander toestel.';

  @override
  String get siloNativeOfferTitle => 'Direk aan Silo koppel?';

  @override
  String siloNativeOfferMessage(String serverName, String address) {
    return 'Hierdie adres is die Jellyfin-versoenbare diens van $serverName. Moonfin kan direk by $address aan Silo koppel, met Silo se eie kenmerke.';
  }

  @override
  String get siloNativeOfferUse => 'Gebruik Silo';

  @override
  String get siloNativeOfferKeep => 'Behou Jellyfin';

  @override
  String get siloAppUpdateRequired =>
      'Hierdie Silo-bediener vereis \'n nuwer weergawe van Moonfin. Dateer Moonfin op om dit te gebruik.';

  @override
  String get siloServerUpdateRequired =>
      'Hierdie Silo-bediener is te oud vir hierdie weergawe van Moonfin. Dateer Silo op om dit te gebruik.';

  @override
  String get siloTooManyAttempts => 'Te veel pogings. Probeer later weer.';

  @override
  String siloTooManyAttemptsWait(String wait) {
    return 'Te veel pogings. Probeer oor $wait weer.';
  }

  @override
  String get siloServerBusy =>
      'Die bediener is besig of start nog op. Probeer later weer.';

  @override
  String siloServerBusyWait(String wait) {
    return 'Die bediener is besig of start nog op. Probeer oor $wait weer.';
  }

  @override
  String siloWaitSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sekondes',
      one: '1 sekonde',
    );
    return '$_temp0';
  }

  @override
  String siloWaitMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minute',
      one: '1 minuut',
    );
    return '$_temp0';
  }

  @override
  String get siloPlaybackUnavailable =>
      'Afspeel is nie op hierdie Silo-bediener beskikbaar nie.';

  @override
  String get siloPlaybackUpdateRequired =>
      'Hierdie Silo-bediener vereis \'n nuwer weergawe van Moonfin om te speel.';

  @override
  String get siloPlaybackEndedOnServer =>
      'Afspeel is op die Silo-bediener beëindig.';

  @override
  String get siloPlaybackStoppedOnServer =>
      'Afspeel is op die Silo-bediener gestop.';

  @override
  String siloPinTitle(String name) {
    return 'PIN vir $name';
  }

  @override
  String get siloPinHint => 'PIN';

  @override
  String get siloPinUnlock => 'Ontsluit';

  @override
  String get siloPinRemember => 'Onthou PIN op hierdie toestel';

  @override
  String get siloPinWrong => 'Daardie PIN is nie reg nie.';

  @override
  String get siloPinLocked => 'Te veel verkeerde PIN\'s. Probeer later weer.';

  @override
  String siloPinLockedWait(String wait) {
    return 'Te veel verkeerde PIN\'s. Probeer weer oor $wait.';
  }

  @override
  String get siloPinFailed =>
      'Die PIN kon nie nagegaan word nie. Probeer weer.';

  @override
  String trailerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lokprente',
      one: '1 lokprent',
    );
    return '$_temp0';
  }

  @override
  String trailerNumber(int number) {
    return 'Lokprent $number';
  }

  @override
  String get subtitled => 'Met onderskrifte';

  @override
  String get rommAccount => 'RomM-rekening';

  @override
  String get rommAccountIntro =>
      'Koppel jou RomM-rekening om uit jou eie RomM-biblioteek te speel en jou gestoorde vordering in RomM te behou.';

  @override
  String get rommLinkAccount => 'Koppel RomM-rekening';

  @override
  String get rommLinkInstructions =>
      'Meld by RomM aan en voer hierdie kode in om jou rekening te koppel.';

  @override
  String rommLinkScanOrVisit(String url) {
    return 'Skandeer die QR-kode met jou foon, of gaan na $url';
  }

  @override
  String get rommOpen => 'Maak RomM oop';

  @override
  String get rommWaitingForApproval =>
      'Wag tans vir jou om die kode in RomM goed te keur...';

  @override
  String rommLinkedAs(String username) {
    return 'Gekoppel as $username';
  }

  @override
  String get rommLinked => 'Jou RomM-rekening is gekoppel.';

  @override
  String get rommUnlinkNote =>
      'Ontkoppeling keer dat Moonfin jou RomM-sleutel gebruik. Die sleutel bly in RomM totdat jy dit daar uit jou API-tokens verwyder.';

  @override
  String get rommUnlink => 'Ontkoppel';

  @override
  String get rommLinkExpired =>
      'Die kode het verval voordat dit goedgekeur is. Koppel weer om \'n nuwe een te kry.';

  @override
  String get rommLinkDenied => 'Die koppeling is in RomM afgekeur.';

  @override
  String get rommUnreachable =>
      'Moonfin kon nie RomM bereik nie. Probeer oor \'n oomblik weer.';

  @override
  String get rommNotAvailable =>
      'Hierdie bediener het geen RomM-biblioteek nie.';

  @override
  String get rommAccountLoadFailed => 'Kon nie jou RomM-rekening laai nie.';

  @override
  String get reviews => 'Resensies';

  @override
  String get detailSectionReviews => 'Resensies';

  @override
  String spotlightReviewsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count resensies',
      one: '1 resensie',
    );
    return '$_temp0';
  }

  @override
  String get readOnTmdb => 'Lees op TMDB';

  @override
  String get addServerButtonSubtitle =>
      'Volgens adres, of met \'n Plex- of Emby Connect-rekening';

  @override
  String get addServerChooseHow => 'Kies hoe jy wil koppel.';

  @override
  String get addServerAddressChoice =>
      'Jellyfin, Emby of Silo op jou netwerk of aanlyn';

  @override
  String get addServerPlexChoice =>
      'Gebruik jou Plex-rekening om sy bedieners te vind';

  @override
  String get addServerAddressHelp =>
      'Dieselfde adres wat jy in \'n blaaier sou oopmaak, insluitend die poort.';

  @override
  String get addServerDetectNote =>
      'Werk met Jellyfin, Emby en Silo. \'n Plex-adres maak die Plex-aanmelding oop.';

  @override
  String addServerChecking(String address) {
    return 'Gaan $address tans na';
  }

  @override
  String get addServerUnreachableDetail =>
      'Gaan die adres en poort na, en maak seker die bediener loop.';

  @override
  String get addServerFound => 'Bediener gevind';

  @override
  String get addServerFoundNote => 'Gaan voort om te kies wie aanmeld.';

  @override
  String get addServerUseDifferentAddress => 'Gebruik \'n ander adres';

  @override
  String musicArtistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kunstenaars',
      one: '1 kunstenaar',
    );
    return '$_temp0';
  }

  @override
  String musicSongCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count liedjies',
      one: '1 liedjie',
    );
    return '$_temp0';
  }

  @override
  String musicPlaylistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count afspeellyste',
      one: '1 afspeellys',
    );
    return '$_temp0';
  }

  @override
  String musicPlayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count keer gespeel',
      one: '1 keer gespeel',
    );
    return '$_temp0';
  }

  @override
  String get allArtists => 'Alle kunstenaars';

  @override
  String get libraryZToA => 'Z tot A';

  @override
  String get musicSortYear => 'Jaar';

  @override
  String get musicFilter => 'Filter';

  @override
  String get musicGenreFilterTitle => 'Filter volgens genre';

  @override
  String get openAlbum => 'Maak album oop';

  @override
  String get openPlaylist => 'Maak afspeellys oop';

  @override
  String get allSongsAToZ => 'Alle liedjies A tot Z';

  @override
  String get musicMix => 'Miks';

  @override
  String get musicMixEverything => 'Alles';

  @override
  String get musicMixEverythingSubtitle => '300 liedjies lukraak';

  @override
  String get mostPlayed => 'Mees gespeel';

  @override
  String get musicMixMostPlayedSubtitle => 'Jou top-100';

  @override
  String get musicMixFreshArrivals => 'Vars toevoegings';

  @override
  String get musicMixFreshArrivalsSubtitle => 'Die nuutste 100 liedjies';

  @override
  String get musicMixRediscover => 'Herontdek';

  @override
  String get musicMixRediscoverSubtitle =>
      'Gunstelinge wat jy lanklaas gespeel het';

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
      other: '$count gunstelinge',
      one: '1 gunsteling',
    );
    return '$_temp0';
  }

  @override
  String get bookSortZToA => 'Z tot A';

  @override
  String get bookSortMostTitles => 'Meeste titels';

  @override
  String get bookSurpriseMe => 'Verras my';

  @override
  String get bookShuffleAudiobooks => 'Skommel oudioboeke';

  @override
  String get bookStartReading => 'Begin lees';

  @override
  String get bookOtherBooks => 'Ander boeke';

  @override
  String get bookDiscoverSearchBooks => 'Soek op Open Library';

  @override
  String get bookDiscoverSearchAudiobooks => 'Soek op LibriVox';

  @override
  String get bookDiscoverFeatured => 'Uitgelig';

  @override
  String get bookReaderControlsAutoHide => 'Kontroles versteek outomaties';

  @override
  String get bookReaderControlsStayVisible => 'Kontroles bly sigbaar';

  @override
  String get settingsLivePreview => 'Regstreekse voorskou';

  @override
  String get settingsHide => 'Hide settings';

  @override
  String get settingsShow => 'Show settings';

  @override
  String settingsPreviewShowsOn(String screen) {
    return 'Wys op die $screen-voorskou';
  }

  @override
  String get settingsPreviewNotShown => 'Nie in die voorskou gewys nie';

  @override
  String settingsPreviewAudioRowsOffInHomeRows(String group, String disabled) {
    return 'Albums, Kunstenaars en Oudio-afspeellyste is almal afgeskakel. Om een te wys, gaan na Rye, maak $group onder $disabled oop en skakel dit aan.';
  }

  @override
  String settingsPreviewAudioRowsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'Om Albums, Kunstenaars of Oudio-afspeellyste op Tuis te sien, skakel eers $setting aan. Gaan dan na Rye, maak $group onder $disabled oop en skakel een aan.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRows(
    String group,
    String disabled,
  ) {
    return 'Die Versamelings-ry is afgeskakel. Gaan na Rye, maak $group onder $disabled oop en skakel dit aan om dit te wys.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'Om die Versamelings-ry op Tuis te sien, skakel eers $setting aan. Gaan dan na Rye, maak $group onder $disabled oop en skakel dit aan.';
  }

  @override
  String get settingsPreviewRowsOffInKidsMode =>
      'Kindermodus hou dié rye weg van Tuis, dus verander hierdie instellings dit nie.';

  @override
  String settingsPreviewNeedsRowInRows(String disabled) {
    return 'Skakel \'n ry in Rye aan, onder $disabled';
  }

  @override
  String settingsPreviewNeedsSwitchAndRow(String setting) {
    return 'Skakel $setting aan en skakel dan \'n ry in Rye aan';
  }

  @override
  String get settingsPreviewKeptOffByKidsMode =>
      'Kindermodus hou dit weg van Tuis';

  @override
  String get settingsPreviewAudioRowsEmpty =>
      'Daar is geen musiek om te wys nie, dus laat Tuis hierdie rye uit.';

  @override
  String get settingsPreviewRowsEmpty =>
      'Daar is niks om in hierdie rye te wys nie, dus laat Tuis dit uit.';

  @override
  String get settingsPreviewCollectionsEmpty =>
      'Daar is geen versamelings om te wys nie, dus laat Tuis hierdie ry uit.';

  @override
  String get settingsPreviewShowEpisodesNote =>
      'Dit verander net rye vir \'n enkele versameling wat in Rye bygevoeg is. Die Versamelings-ry lyk dieselfde.';

  @override
  String get settingsPreviewSaved => 'Gestoor';

  @override
  String get smartSearch => 'Slim soektog';

  @override
  String smartSearchOnSeerr(String seerr) {
    return 'Slim soektog op $seerr';
  }

  @override
  String get calendar => 'Kalender';

  @override
  String get showCalendarButton => 'Wys kalenderknoppie';

  @override
  String get showCalendarButtonSubtitle =>
      'Wys die kalender van opkomende episodes en rolprente in die navigasiebalk';

  @override
  String get calendarFullCalendar => 'Volledige kalender';

  @override
  String get calendarUpcoming => 'Komende';

  @override
  String get calendarRecentlyAired => 'Onlangs uitgesaai';

  @override
  String get calendarRemindMe => 'Herinner my';

  @override
  String get calendarReminderSet => 'Herinnering gestel';

  @override
  String get calendarReminderFailed => 'Kon nie die herinnering stoor nie';

  @override
  String get calendarReadyToWatch => 'Gereed om te kyk';

  @override
  String get calendarComingUpThisWeek => 'Kom hierdie week';

  @override
  String get calendarNothingUpcoming => 'Niks op pad nie';

  @override
  String get calendarNothingRecent => 'Niks is onlangs uitgesaai nie';

  @override
  String get calendarEmptyDay => 'Niks op hierdie dag nie';

  @override
  String get calendarStartsIn => 'Begin oor';

  @override
  String get calendarUnitDays => 'dae';

  @override
  String get calendarUnitHours => 'uur';

  @override
  String get calendarUnitMinutes => 'min';

  @override
  String calendarDayAtTime(String day, String time) {
    return '$day om $time';
  }

  @override
  String get calendarAllDay => 'Heeldag';

  @override
  String get calendarBadgeSeriesPremiere => 'Reekspremière';

  @override
  String get calendarBadgeSeasonPremiere => 'Nuwe seisoen';

  @override
  String get calendarBadgeSeasonFinale => 'Finale';

  @override
  String get calendarBadgeMidseasonFinale => 'Midseisoenfinale';

  @override
  String get calendarBadgeSeriesFinale => 'Reeksfinale';

  @override
  String get calendarBadgeNew => 'NUUT';

  @override
  String get calendarStatusInLibrary => 'In biblioteek';

  @override
  String get calendarNotMonitored => 'Nie gemonitor nie';

  @override
  String get calendarMovieDetails => 'Rolprentbesonderhede';

  @override
  String get calendarProblemAdminsOnly =>
      'Die kalender is op hierdie bediener tot administrateurs beperk.';

  @override
  String get calendarProblemNeedsSeerr =>
      '\'n Administrateur moet in Moonfin by Seerr aanmeld voordat die kalender kan laai.';

  @override
  String get calendarProblemNotConfigured =>
      'Geen Sonarr- of Radarr-bediener is nog gekoppel nie.';

  @override
  String get calendarProblemFailed => 'Kon nie die kalender laai nie.';

  @override
  String get calendarSettingsSubtitle =>
      'Styl, filters en aksies vir die kalender';

  @override
  String get calendarSettingsView => 'Uitsig';

  @override
  String get calendarSettingsStyle => 'Kalenderstyl';

  @override
  String get calendarSettingsStyleDescription =>
      'Wat die Kalender-knoppie oopmaak. Die volle maand is in albei een knoppie ver.';

  @override
  String get calendarSettingsStyleAgenda => 'Agenda';

  @override
  String get calendarSettingsStyleCountdown => 'Aftelling';

  @override
  String get calendarSettingsWeekStart => 'Week begin op';

  @override
  String get calendarSettingsWhatShows => 'Wat gewys word';

  @override
  String get calendarSettingsScope => 'Wys';

  @override
  String get calendarSettingsScopeDescription =>
      'My reekse behou die reekse wat jy as gunsteling gemerk of begin kyk het';

  @override
  String get calendarSettingsScopeEverything => 'Alles';

  @override
  String get calendarSettingsScopeMyShows => 'My reekse';

  @override
  String get calendarSettingsUnmonitored => 'Sluit ongemoniteerde titels in';

  @override
  String get calendarSettingsUnmonitoredSubtitle =>
      'Lys ook episodes en rolprente wat Sonarr en Radarr nie ingestel is om af te laai nie';

  @override
  String get calendarSettingsSpecials => 'Spesiale aanbiedinge';

  @override
  String get calendarSettingsSpecialsSubtitle =>
      'Seisoen 0-episodes, soos ekstra\'s en spesiale vakansie-episodes';

  @override
  String get calendarSettingsBadges => 'Première- en finale-etikette';

  @override
  String get calendarSettingsBadgesSubtitle =>
      'Merk premières, finales en nuwe seisoene';

  @override
  String get calendarSettingsColorBy => 'Kleur volgens';

  @override
  String get calendarSettingsColorByDescription =>
      'Tipe onderskei episodes van rolprente. Status wys wat in jou biblioteek is, wat voorlê of wat ontbreek.';

  @override
  String get calendarSettingsColorByType => 'Tik';

  @override
  String get calendarSettingsImageType => 'Kaartbeeld';

  @override
  String get calendarSettingsImageTypeDescription =>
      'Die kunswerk op die Aftelling-rye';

  @override
  String get calendarSettingsSpoilerSafe => 'Sonder bederwers';

  @override
  String get calendarSettingsSpoilerSafeSubtitle =>
      'Versteek episodetitels en stilfoto\'s vir reekse waarmee jy agter is';

  @override
  String get calendarSettingsActions => 'Aksies';

  @override
  String get calendarSettingsSelectAction => 'Wanneer \'n item gekies word';

  @override
  String get calendarSettingsSelectActionDescription =>
      'Wat OK of \'n tik doen op iets wat reeds in jou biblioteek is';

  @override
  String get calendarSettingsSelectDetails => 'Maak besonderhede oop';

  @override
  String get calendarSettingsSelectPlay => 'Speel indien in biblioteek';

  @override
  String get calendarSettingsRequestButton => 'Versoekknoppie';

  @override
  String get calendarSettingsRequestButtonSubtitle =>
      'Wys die Seerr-versoekknoppie op ontbrekende rolprente en seisoene';

  @override
  String get calendarSettingsReminders => 'Herinnerings';

  @override
  String get calendarSettingsRemindersSubtitle =>
      'Wys Herinner my, wat \'n kennisgewing stuur wanneer \'n titel in jou biblioteek verskyn';

  @override
  String get calendarRowSeeAll => '\"Sien alles\"-kaart';

  @override
  String get calendarRowSeeAllSubtitle =>
      'Sluit die komende rye af met \'n kaart wat die kalender oopmaak';

  @override
  String get showNextAirDate => 'Volgende uitsaaidatum aan die einde';

  @override
  String get showNextAirDateSubtitle =>
      'Wanneer die volgende episode nog nie in jou biblioteek is nie, wys die kaart aan die einde van die episode wanneer dit uitgesaai word';

  @override
  String get afterHoursTitle => 'After Hours';

  @override
  String get afterHoursUnlocked => 'After Hours ontsluit';

  @override
  String afterHoursPressesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Druk nog $count keer',
      one: 'Druk nog 1 keer',
    );
    return '$_temp0';
  }

  @override
  String afterHoursTapsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tik nog $count keer',
      one: 'Tik nog 1 keer',
    );
    return '$_temp0';
  }

  @override
  String get afterHoursPlay => 'Speel';

  @override
  String get afterHoursLeaderboards => 'Ranglyste';

  @override
  String get afterHoursTop3 => 'Top 3';

  @override
  String afterHoursScoresFrom(String server) {
    return 'Tellings van $server';
  }

  @override
  String get afterHoursScoresOnDevice => 'Tellings op hierdie toestel';

  @override
  String get afterHoursGameOver => 'Speletjie verby';

  @override
  String afterHoursNewRank(int rank) {
    return 'Nuwe #$rank op die ranglys';
  }

  @override
  String get afterHoursPlayAgain => 'Speel weer';

  @override
  String get afterHoursBackToArcade => 'Terug na die arkade';

  @override
  String get afterHoursArcade => 'Arkade';

  @override
  String get afterHoursLandscapeNote => 'Draai na landskap terwyl jy speel';

  @override
  String get afterHoursTouch => 'Raakbeheer';

  @override
  String get afterHoursNewTag => 'NUUT';

  @override
  String get afterHoursNoScores => 'Nog geen tellings nie';

  @override
  String get afterHoursPerfect => 'PERFEK';

  @override
  String get afterHoursBoxSet => 'BOKSSTEL';

  @override
  String get afterHoursBufferRun => 'Bufferlopie';

  @override
  String get afterHoursBufferRunGenre =>
      'Eindelose hardloper met swaartekragwisseling';

  @override
  String get afterHoursBufferRunPitch =>
      'Die hardloper op die laaiskerm kry uiteindelik iewers om heen te gaan. Dubbelspring, en swaartekrag draai dit onderstebo teen die plafon.';

  @override
  String get afterHoursBufferRunRemote =>
      'OK spring. Druk weer in die lug om kant te ruil. Af gly. Op die plafon ruil Op en Af om.';

  @override
  String get afterHoursBufferRunTouch =>
      'Tik om te spring, en weer in die lug om te draai. Vee na jou kant om te gly.';

  @override
  String get afterHoursFastForward => 'Spoel vorentoe';

  @override
  String get afterHoursFastForwardGenre => 'Driebaanhardloper';

  @override
  String get afterHoursFastForwardPitch =>
      '\'n Naelloop deur drie voorportaalgange. Spring oor die lae hindernisse, en onthou die springmieliewaentjies gee vir niemand pad nie.';

  @override
  String get afterHoursFastForwardRemote => 'Op en af wissel bane. OK spring.';

  @override
  String get afterHoursFastForwardTouch =>
      'Vee op of af om van baan te verander. Tik om te spring.';

  @override
  String get afterHoursCableCrawl => 'Kabelkruip';

  @override
  String get afterHoursCableCrawlGenre => 'Roosterkruiper';

  @override
  String get afterHoursCableCrawlPitch =>
      'Stuur \'n HDMI-kabel agter die TV-kas om en prop dit by die sein in. Elke strepie maak dit langer.';

  @override
  String get afterHoursCableCrawlRemote =>
      'Pyltjies draai. Die kabel stop nooit nie.';

  @override
  String get afterHoursCableCrawlTouch => 'Vee om te draai.';

  @override
  String get afterHoursCaseStack => 'Houerstapel';

  @override
  String get afterHoursCaseStackGenre => 'Eenknop-stapelaar';

  @override
  String get afterHoursCaseStackPitch =>
      'Bou \'n rakhoë toring van Blu-ray-houers, elk \'n titel uit jou eie biblioteek. Wat oor die rand hang, word afgesny, dus mik kolskoot.';

  @override
  String get afterHoursCaseStackRemote => 'OK laat val die houer.';

  @override
  String get afterHoursCaseStackTouch => 'Tik enige plek om te laat val.';

  @override
  String get afterHoursPixelPurge => 'Pikselwis';

  @override
  String get afterHoursPixelPurgeGenre => 'Blokbreker met spaan';

  @override
  String get afterHoursPixelPurgePitch =>
      '\'n Swak enkodering het die beeld vol blokkerige artefakte gelaat, en hulle kruip elke sekonde \'n bietjie laer. Laat die speelknoppie teen die spoelbalk bons om hulle weg te ruim voordat hulle dit bereik.';

  @override
  String get afterHoursPixelPurgeRemote =>
      'Links en Regs skuif die spoelbalk. Die bal lanseer vanself.';

  @override
  String get afterHoursPixelPurgeTouch => 'Sleep om die spoelbalk te skuif.';

  @override
  String get afterHoursHowToPlay => 'Hoe om te speel';

  @override
  String get afterHoursStart => 'Begin';

  @override
  String get afterHoursBackToGame => 'Terug na die speletjie';

  @override
  String get afterHoursEnemies => 'Vyande';

  @override
  String get afterHoursObstacles => 'Hindernisse';

  @override
  String get afterHoursPowerups => 'Kragbonusse';

  @override
  String get afterHoursCastShieldLine => '\'n Skild wat een hou keer.';

  @override
  String get afterHoursCastPointsLine => '25 punte elk.';

  @override
  String get afterHoursCastLagBat => 'Traagvlermuis';

  @override
  String get afterHoursCastLagBatLine => 'Duik op kophoogte in. Gly onderdeur.';

  @override
  String get afterHoursCastGremlin => 'Ruisgremlin';

  @override
  String get afterHoursCastGremlinLine =>
      'Hop oor vloer of plafon na jou toe. Spring oor.';

  @override
  String get afterHoursCastCable => 'Kabelspoel';

  @override
  String get afterHoursCastCableLine =>
      'Laag op die vloer of plafon. Spring oor.';

  @override
  String get afterHoursCastBanner => 'Bufferbanier';

  @override
  String get afterHoursCastBannerLine =>
      'Gly onder die bord deur. Die paal is anderkant \'n muur.';

  @override
  String get afterHoursCastSkipIntro => 'Slaan intro oor';

  @override
  String get afterHoursCastSkipIntroLine =>
      'Drie sekondes se stormloop wat deur alles bars.';

  @override
  String get afterHoursCastPopcorn => 'Springmielies';

  @override
  String get afterHoursCastRollingReel => 'Los spoel';

  @override
  String get afterHoursCastRollingReelLine =>
      'Rol vinniger as jy in jou baan. Spring daaroor.';

  @override
  String get afterHoursCastUsher => 'Plekaanwyser';

  @override
  String get afterHoursCastUsherLine =>
      'Loop na jou toe en verander een keer van baan.';

  @override
  String get afterHoursCastVelvetRope => 'Fluweeltou';

  @override
  String get afterHoursCastVelvetRopeLine =>
      'Laag. Spring daaroor of verander van baan.';

  @override
  String get afterHoursCastPopcornCart => 'Springmieliekar';

  @override
  String get afterHoursCastPopcornCartLine =>
      'Te hoog om oor te spring. Verander van baan.';

  @override
  String get afterHoursCastFrontRowPass => 'Voorrypas';

  @override
  String get afterHoursCastMagnet => 'Magneet';

  @override
  String get afterHoursCastMagnetLine =>
      'Trek agt sekondes lank kaartjies uit elke baan in.';

  @override
  String get afterHoursCastTicket => 'Kaartjie';

  @override
  String get afterHoursCastBug => 'Steuringsgogga';

  @override
  String get afterHoursCastBugLine => 'Dwaal lukraak rond.';

  @override
  String get afterHoursCastTangle => 'Warboel';

  @override
  String get afterHoursCastTangleLine => 'Jaag jou prop stadig agterna.';

  @override
  String get afterHoursCastStatic => 'Staties';

  @override
  String get afterHoursCastStaticLine =>
      '\'n Dooie sel. Een verskyn elke derde sein.';

  @override
  String get afterHoursCastBrick => 'Kragblok';

  @override
  String get afterHoursCastBrickLine => '\'n 2×2-blok elke vyfde sein.';

  @override
  String get afterHoursCastGhost => 'Spook';

  @override
  String get afterHoursCastGhostLine =>
      'Beweeg vyf sekondes lank deur alles behalwe die rand.';

  @override
  String get afterHoursCastSnip => 'Knip';

  @override
  String get afterHoursCastSnipLine => 'Knip die kabel in twee vir bonuspunte.';

  @override
  String get afterHoursCastSignal => 'Sein';

  @override
  String get afterHoursCastSignalLine => 'Punte, en nog twee segmente.';

  @override
  String get afterHoursCastShelfCat => 'Rakkat';

  @override
  String get afterHoursCastShelfCatLine =>
      'Slaan \'n inkomende houer sodat dit vinniger gly.';

  @override
  String get afterHoursCastBluCase => 'Blu-ray-houer';

  @override
  String get afterHoursCastBluCaseLine =>
      '\'n Titel uit jou biblioteek. Die oorhang word afgesny.';

  @override
  String get afterHoursCastSteelbook => 'Staalhouer';

  @override
  String get afterHoursCastSteelbookLine =>
      'Elke tiende houer. Gly baie vinniger.';

  @override
  String get afterHoursCastPerfect => 'Perfekte val';

  @override
  String get afterHoursCastPerfectLine =>
      'Laat dit presies land en die stapel word effens breër.';

  @override
  String get afterHoursCastBoxSet => 'Boksstel';

  @override
  String get afterHoursCastBoxSetLine =>
      'Drie perfekte valle na mekaar maak dit heelwat breër.';

  @override
  String get afterHoursCastDeadPixel => 'Dooie pieksel';

  @override
  String get afterHoursCastDeadPixelLine =>
      'Val uit gewiste blokke. Vang dit en die tydbalk krimp.';

  @override
  String get afterHoursCastMacroblock => 'Makroblok';

  @override
  String get afterHoursCastMacroblockLine => 'Een treffer verwyder dit.';

  @override
  String get afterHoursCastKeyframe => 'Sleutelraam';

  @override
  String get afterHoursCastKeyframeLine =>
      'Vereis drie treffers en laat \'n kragbonus val.';

  @override
  String get afterHoursCastHdrLine =>
      '\'n Tydbalk wat agt sekondes lank dubbel so breed is.';

  @override
  String get afterHoursCastBufferNet => 'Buffer';

  @override
  String get afterHoursCastBufferNetLine =>
      '\'n Net onder die tydbalk wat jou een keer red.';

  @override
  String get afterHoursBufferRunCardTouch =>
      'Tik om te spring, weer in die lug om van kant te ruil. Vee na jou kant om te gly.';

  @override
  String get afterHoursPixelPurgeCardRemote =>
      'Links en Regs skuif die tydbalk.';

  @override
  String get remoteMediaNotificationTitle => 'Kennisgewing vir afstandafspeel';

  @override
  String get remoteMediaNotificationSubtitle =>
      'Wys stelselmediabeheer wanneer jy op \'n ander toestel kyk';

  @override
  String get remoteActivityWatching => 'Kyk tans op Moonfin';

  @override
  String get remoteActivityListening => 'Luister tans op Moonfin';

  @override
  String get clickpadSeeking => 'Laat spoel met Clickpad toe';

  @override
  String get clickpadSeekingDescription =>
      'Wanneer jy met Links, Regs of \'n vee op die raakvlak kan spoel. Anders wys die eerste een eers die kontroles.';

  @override
  String get clickpadSeekingControlsVisible => 'Wanneer kontroles gewys word';

  @override
  String get clickpadSeekingPausedOnly => 'Slegs terwyl dit gepouseer is';

  @override
  String get topNavbarStyle => 'Bobalkstyl';

  @override
  String get topNavbarStyleClassic => 'Klassiek';

  @override
  String get topNavbarStyleTabline => 'Oortjielyn';

  @override
  String get topNavbarStyleAtlas => 'Atlas';

  @override
  String get topNavbarStyleClassicHint => 'Die standaardbalk';

  @override
  String get topNavbarStyleTablineHint =>
      'Teksoortjies met onderstreping, sonder pil';

  @override
  String get topNavbarStyleAtlasHint =>
      'Oortjies open \'n paneel met kortpaaie en kunswerk';

  @override
  String get sidebarStyle => 'Sybalkstyl';

  @override
  String get sidebarStyleClassic => 'Klassiek';

  @override
  String get sidebarStyleReel => 'Rol';

  @override
  String get sidebarStyleMosaic => 'Mosaïek';

  @override
  String get sidebarStyleClassicHint => 'Die standaardsybalk';

  @override
  String get sidebarStyleReelHint => '\'n Wiel wat deur die bestemmings draai';

  @override
  String get sidebarStyleMosaicHint =>
      '\'n Paneel teëls met biblioteek-kunswerk';

  @override
  String navContinueIn(String section) {
    return 'Kyk verder in $section';
  }

  @override
  String navFeatured(String title) {
    return 'Uitgelig: $title';
  }

  @override
  String get navOpenMenu => 'Maak kieslys oop';

  @override
  String get navReelSwipeHint =>
      'Vee om dit te draai, tik in die middel om te gaan';

  @override
  String siloSectionBecauseYouEnjoy(String genres) {
    return 'Omdat jy van $genres hou';
  }

  @override
  String get siloSectionBecauseYouWatched => 'Omdat jy gekyk het';

  @override
  String siloSectionBecauseYouWatchedTitle(String title) {
    return 'Omdat jy $title gekyk het';
  }

  @override
  String get siloSectionForYou => 'Vir jou';

  @override
  String get siloSectionHiddenGems => 'Verborge juwele';

  @override
  String get siloSectionHighlyRatedInLibrary =>
      'Hoog gegradeer in jou biblioteek';

  @override
  String get siloSectionNextInYourSeries => 'Volgende in jou reeks';

  @override
  String get siloSectionPickedFromYourHistory => 'Gekies uit jou geskiedenis';

  @override
  String get siloSectionPopularOnServer => 'Gewild op hierdie bediener';

  @override
  String get siloSectionProfilesLikeYouEnjoyed =>
      'Profiele soos joune het dit geniet';

  @override
  String get siloSectionRandomPicks => 'Ewekansige keuses';

  @override
  String get siloSectionRecentlyAddedAudiobooks =>
      'Onlangs bygevoegde oudioboeke';

  @override
  String get siloSectionRecentlyAddedEbooks => 'Onlangs bygevoegde e-boeke';

  @override
  String siloSectionRecentlyAddedIn(String library) {
    return 'Onlangs bygevoeg in $library';
  }

  @override
  String get siloSectionRecentlyAddedManga => 'Onlangs bygevoegde manga';

  @override
  String get siloSectionRecentlyAddedMovies => 'Onlangs bygevoegde rolprente';

  @override
  String get siloSectionRecentlyAddedTv => 'Onlangs bygevoegde TV-reekse';

  @override
  String get siloSectionRecentlyReleasedAudiobooks =>
      'Onlangs vrygestelde oudioboeke';

  @override
  String get siloSectionRecentlyReleasedEbooks => 'Onlangs vrygestelde e-boeke';

  @override
  String siloSectionRecentlyReleasedEpisodesIn(String library) {
    return 'Onlangs vrygestelde episodes in $library';
  }

  @override
  String siloSectionRecentlyReleasedIn(String library) {
    return 'Onlangs vrygestel in $library';
  }

  @override
  String get siloSectionRecentlyReleasedManga => 'Onlangs vrygestelde manga';

  @override
  String get siloSectionRecentlyReleasedMovies =>
      'Onlangs vrygestelde rolprente';

  @override
  String get siloSectionRecommendedForYou => 'Aanbeveel vir jou';

  @override
  String get siloSectionReturningShows => 'Terugkerende reekse';

  @override
  String get siloSectionSeasonalChristmasClassics => 'Kersklassieke';

  @override
  String get siloSectionSeasonalChristmasComedies => 'Kerskomedies';

  @override
  String get siloSectionSeasonalChristmasFamily => 'Kersfees vir die gesin';

  @override
  String get siloSectionSeasonalChristmasFavorites => 'Kersgunstelinge';

  @override
  String get siloSectionSeasonalChristmasHallmark => 'Hallmark-Kersfees';

  @override
  String get siloSectionSeasonalChristmasRomcoms => 'Romantiese Kerskomedies';

  @override
  String get siloSectionSeasonalEasterFaith => 'Paasverhale';

  @override
  String get siloSectionSeasonalEasterFamily => 'Paasrolprente';

  @override
  String get siloSectionSeasonalFamilyMovieNightFavorites =>
      'Gesinsgunstelinge';

  @override
  String get siloSectionSeasonalFamilyMovieNight => 'Gesinsrolprentaand';

  @override
  String get siloSectionSeasonalHalloweenAnimated => 'Geanimeerde Halloween';

  @override
  String get siloSectionSeasonalHalloweenFamily => 'Halloween vir die gesin';

  @override
  String get siloSectionSeasonalHalloweenFavorites => 'Halloween-gunstelinge';

  @override
  String get siloSectionSeasonalHalloweenHorror => 'Halloween-gruwels';

  @override
  String get siloSectionSeasonalHalloweenTv => 'Halloween-TV';

  @override
  String get siloSectionSeasonalNewYearFavorites => 'Nuwejaarsrolprente';

  @override
  String get siloSectionSeasonalSaturdayMorningCartoons =>
      'Saterdagoggend-tekenprente';

  @override
  String get siloSectionSeasonalSaturdayMorningModern =>
      'Saterdagoggend-gunstelinge';

  @override
  String get siloSectionSeasonalSaturdayMorningNineties =>
      '90\'s-Saterdagoggende';

  @override
  String get siloSectionSeasonalStPatricksIrishFilm => 'Ierse rolprente';

  @override
  String get siloSectionSeasonalStPatricksIrishTv => 'Ierse TV';

  @override
  String get siloSectionSeasonalSummerBlockbusters => 'Somertreffers';

  @override
  String get siloSectionSeasonalSummerClassicSummer =>
      'Klassieke somerrolprente';

  @override
  String get siloSectionSeasonalSummerNostalgia => 'Somernostalgie';

  @override
  String get siloSectionSeasonalThanksgivingFavorites =>
      'Dankseggingsrolprente';

  @override
  String get siloSectionSeasonalThanksgivingFeelGood => 'Goedvoel-gunstelinge';

  @override
  String get siloSectionSeasonalValentinesFavorites => 'Valentynsgunstelinge';

  @override
  String get siloSectionSeasonalValentinesLoveStories =>
      'Klassieke liefdesverhale';

  @override
  String get siloSectionSeasonalValentinesRomanticDramas => 'Romantiese dramas';

  @override
  String get siloSectionSeasonalValentinesRomcoms =>
      'Romantiese Valentynskomedies';

  @override
  String get siloSectionSeasonalPicks => 'Seisoenale keuses';

  @override
  String siloSectionTopGenre(String genre) {
    return 'Beste $genre';
  }

  @override
  String get siloSectionTopPicksToday => 'Vandag se topkeuses';

  @override
  String get siloSectionTopRated => 'Hoogs gegradeer';

  @override
  String get siloSectionTopRatedMovies => 'Topgegradeerde rolprente';

  @override
  String get siloSectionTopRatedTv => 'Topgegradeerde TV-reekse';

  @override
  String get siloSectionTrendingOnServer => 'Gewild op die bediener';

  @override
  String get siloSectionTrendingThisWeek => 'Gewild hierdie week';

  @override
  String get recordingsScopeMine => 'Myne';

  @override
  String get recordingsScopeEveryone => 'Almal';

  @override
  String get myRecordings => 'My opnames';

  @override
  String get myRecordingsEmpty => 'Opnames wat jy skeduleer, sal hier verskyn.';

  @override
  String get addToMyRecordings => 'Voeg by My opnames';

  @override
  String get addedToMyRecordings => 'By My opnames gevoeg';

  @override
  String get addSeriesToMyRecordings => 'Voeg reeks by My opnames';

  @override
  String ownerRecordingOne(String name) {
    return '$name neem dit op';
  }

  @override
  String ownerRecordingTwo(String first, String second) {
    return '$first en $second neem dit op';
  }

  @override
  String ownerRecordingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ander gebruikers neem dit op',
    );
    return '$_temp0';
  }

  @override
  String ownerWaitingOne(String name) {
    return '$name wag ook hiervoor';
  }

  @override
  String ownerWaitingTwo(String first, String second) {
    return '$first en $second wag ook hiervoor';
  }

  @override
  String ownerWaitingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ander gebruikers wag ook hiervoor',
    );
    return '$_temp0';
  }

  @override
  String sharedCancelOne(String name) {
    return '$name het dit ook in My opnames. Kansellasie stop dit vir almal.';
  }

  @override
  String sharedCancelTwo(String first, String second) {
    return '$first en $second het dit ook in My opnames. Kansellasie stop dit vir almal.';
  }

  @override
  String sharedCancelMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count ander gebruikers het dit ook in My opnames. As jy kanselleer, stop dit vir almal.',
    );
    return '$_temp0';
  }

  @override
  String sharedDeleteOne(String name) {
    return '$name het dit ook in My opnames. As jy dit skrap, word dit vir almal verwyder.';
  }

  @override
  String sharedDeleteTwo(String first, String second) {
    return '$first en $second het dit ook in My opnames. As jy dit skrap, word dit vir almal verwyder.';
  }

  @override
  String sharedDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count ander gebruikers het dit ook in My opnames. As jy dit skrap, word dit vir almal verwyder.',
    );
    return '$_temp0';
  }

  @override
  String get sharedKeep => 'Hou';

  @override
  String get sharedCancelForEveryone => 'Kanselleer vir almal';

  @override
  String get sharedDeleteForEveryone => 'Skrap vir almal';

  @override
  String get sharedSeriesChange =>
      'Ander gebruikers neem ook hierdie reeks op. Veranderinge geld vir almal.';

  @override
  String get sharedKeepAsIs => 'Behou soos dit is';

  @override
  String get sharedChangeForEveryone => 'Wysig vir almal';

  @override
  String get showOriginalTitle => 'Wys oorspronklike titel';

  @override
  String get showOriginalTitleDetailsDescription =>
      'Wys die oorspronklike titel op besonderhedebladsye wanneer dit van die gelokaliseerde titel verskil';

  @override
  String get showOriginalTitleLibraryDescription =>
      'Wys die oorspronklike titel op biblioteekitems wanneer dit van die gelokaliseerde titel verskil';

  @override
  String get originalTitleModeOff => 'Af';

  @override
  String get originalTitleModeReplace => 'Wys oorspronklike titel';

  @override
  String get originalTitleModeSubtitle => 'Wys as subtitel';

  @override
  String get originalTitleModeParentheses => 'Wys tussen hakies';

  @override
  String get readerLayoutSingle => 'Enkelbladsy';

  @override
  String get readerLayoutTwoPage => 'Tweebladsy';

  @override
  String get readerLayoutVertical => 'Vertikaal';

  @override
  String get readerRightToLeft => 'Regs na links (manga)';

  @override
  String get readerLeftToRight => 'Links na regs';

  @override
  String get readerThumbnails => 'Duimnaels';

  @override
  String get readerHighlight => 'Verlig';

  @override
  String get readerHighlightSaved => 'Verligting gestoor';

  @override
  String get readerTextSelected => 'Teks gekies';

  @override
  String get readerSearchInDocument => 'Soek in dokument';

  @override
  String get readerContents => 'Inhoud';

  @override
  String get readerHighlights => 'Uitgeligte teks';

  @override
  String get readerNoHighlights => 'Nog geen uitgeligte teks nie';

  @override
  String get readerSettings => 'Leesinstellings';

  @override
  String get readerThemeOriginal => 'Oorspronklik';

  @override
  String get readerThemePaper => 'Papier';

  @override
  String get readerThemeQuiet => 'Rustig';

  @override
  String get readerThemeCalm => 'Kalm';

  @override
  String get readerThemeNight => 'Nag';

  @override
  String get readerFontSystem => 'Stelsel';

  @override
  String get readerFontSerif => 'Skreef';

  @override
  String get readerFontSans => 'Skreefloos';

  @override
  String get readerFontMono => 'Mono';

  @override
  String get readerJustify => 'Blokbelyn';

  @override
  String get readerBold => 'Vetdruk';

  @override
  String get readerScroll => 'Rol';

  @override
  String get readerInvertColors => 'Keer kleure om';

  @override
  String get readerMarkRead => 'Merk as gelees';

  @override
  String get readerReload => 'Herlaai';

  @override
  String get readerFontBook => 'Boek';

  @override
  String get readerLinkFailed => 'Kon nie hierdie skakel oopmaak nie';

  @override
  String get readerFitPage => 'Hele bladsy';

  @override
  String get readerFitWidth => 'Volle breedte';

  @override
  String get readerFitHeight => 'Volle hoogte';

  @override
  String get readerZoom => 'Zoem';

  @override
  String get readerReadNextIssue => 'Lees volgende uitgawe';

  @override
  String get readerPdfWrongPassword =>
      'Daardie wagwoord maak nie hierdie PDF oop nie';

  @override
  String get shufflePickBadge => 'HELP MY KIES';

  @override
  String shufflePickProgress(int current, int total) {
    return 'Vraag $current van $total';
  }

  @override
  String shufflePickProgressShort(int current, int total) {
    return '$current van $total';
  }

  @override
  String get shufflePickYourAnswers => 'JOU ANTWOORDE';

  @override
  String get shufflePickChange => 'Verander';

  @override
  String shufflePickQuestionCaption(int number) {
    return 'VRAAG $number';
  }

  @override
  String get shufflePickTypeTitle => 'Rolprent of reeks?';

  @override
  String get shufflePickTypeSub => 'Kies een, of laat dit enigeen wees.';

  @override
  String get shufflePickMovie => '\'n Rolprent';

  @override
  String get shufflePickShow => '\'n Reeks';

  @override
  String get shufflePickEither => 'Enigeen';

  @override
  String get shufflePickAnythingGoes => 'Enigiets is reg';

  @override
  String get shufflePickMovieOrShow => 'Rolprent of reeks';

  @override
  String shufflePickMovieCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString rolprente',
      one: '1 rolprent',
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
      other: '$countString reekse',
      one: '1 reeks',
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
  String get shufflePickLibraryTitle => 'Watter biblioteek?';

  @override
  String get shufflePickLibrarySubMovies =>
      'Net biblioteke met rolprente word gelys.';

  @override
  String get shufflePickLibrarySubShows =>
      'Net biblioteke met reekse word gelys.';

  @override
  String get shufflePickLibrarySubBoth =>
      'Net biblioteke met rolprente of reekse word gelys.';

  @override
  String get shufflePickAllLibraries => 'Alle biblioteke';

  @override
  String get shufflePickGenreTitle => 'Enige genre in gedagte?';

  @override
  String get shufflePickGenreSub => 'Kies een, of laat dit oop.';

  @override
  String get shufflePickAnyGenre => 'Enige genre';

  @override
  String get shufflePickTimeTitle => 'Hoeveel tyd het jy?';

  @override
  String get shufflePickTimeSub => 'Ons kies net rolprente wat pas.';

  @override
  String get shufflePickTimeShort => 'Onder 90 minute';

  @override
  String get shufflePickTimeShortHint => 'Iets vinnigs';

  @override
  String get shufflePickTimeNormal => 'Ongeveer 2 uur';

  @override
  String get shufflePickTimeNormalHint => '\'n Gewone rolprentaand';

  @override
  String get shufflePickTimeLong => '\'n Epos';

  @override
  String get shufflePickTimeLongHint => 'Langes is welkom';

  @override
  String get shufflePickDoesntMatter => 'Maak nie saak nie';

  @override
  String get shufflePickAnyLength => 'Enige lengte';

  @override
  String get shufflePickSeenTitle => 'Al voorheen gesien?';

  @override
  String get shufflePickSeenSub =>
      'Hou by nuwes, of keer terug na \'n ou gunsteling.';

  @override
  String get shufflePickSomethingNew => 'Iets nuuts';

  @override
  String get shufflePickSomethingNewHint => 'Nog nie gekyk nie';

  @override
  String get shufflePickRewatch => 'Weer kyk';

  @override
  String get shufflePickRewatchHint => '\'n Ou gunsteling';

  @override
  String get shufflePickSeenOrNot => 'Gesien of nie';

  @override
  String get shufflePickProgressTitle => 'Iets nuuts of kyk verder?';

  @override
  String get shufflePickProgressSub => 'Begin \'n nuwe reeks of hervat een.';

  @override
  String get shufflePickStartNew => 'Begin iets nuuts';

  @override
  String get shufflePickStartNewHint => 'Reekse wat jy nog nie begin het nie';

  @override
  String get shufflePickKeepWatching => 'Kyk verder';

  @override
  String get shufflePickKeepWatchingHint => 'Gaan voort waar jy opgehou het';

  @override
  String get shufflePickNewOrStarted => 'Nuut of begin';

  @override
  String get shufflePickSurprise => 'Verras my';

  @override
  String get shufflePickPicked => 'VIR JOU GEKIES';

  @override
  String get shufflePickClosest => 'NAASTE TREFFER';

  @override
  String shufflePickRelaxed(int count, String answers) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Niks het by elke antwoord gepas nie, dus ignoreer hierdie keuse jou antwoorde vir $answers.',
      one:
          'Niks het by elke antwoord gepas nie, dus ignoreer hierdie keuse jou antwoord vir $answers.',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickRelaxSeen => 'al gesien';

  @override
  String get shufflePickRelaxProgress => 'nuut of begin';

  @override
  String get shufflePickRelaxTime => 'tyd';

  @override
  String get shufflePickRelaxGenre => 'genre';

  @override
  String get shufflePickRelaxLibrary => 'biblioteek';

  @override
  String shufflePickAnd(String first, String second) {
    return '$first en $second';
  }

  @override
  String get shufflePickMoreInfo => 'Meer inligting';

  @override
  String get shufflePickNotThisOne => 'Nie hierdie een nie';

  @override
  String get shufflePickShuffleAgain => 'Skommel weer';

  @override
  String get shufflePickStartOver => 'Begin oor';

  @override
  String shufflePickCount(int current, int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'Keuse $current van $totalString resultate',
      one: 'Keuse $current van 1 resultaat',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickAlsoFits => 'PAS OOK';

  @override
  String get shufflePickInProgress => 'Aan die gang';

  @override
  String get shufflePickNothing => 'Niks om uit te kies nie';

  @override
  String get shufflePickLoadFailed => 'Kon nie van die bediener af laai nie.';

  @override
  String get subtitleSyncTitle => 'Sinkroniseer met oudio';

  @override
  String get subtitleSyncAction => 'Sinkroniseer';

  @override
  String get subtitleSyncReset => 'Stel tydsberekening terug';

  @override
  String get subtitleSyncOriginalTiming => 'Oorspronklike tydsberekening';

  @override
  String get subtitleSyncHint =>
      'Die bediener luister na die oudio en skuif die onderskrifte om daarmee ooreen te stem. Op \'n lang video kan dit \'n paar minute neem.';

  @override
  String get subtitleSyncQueued => 'Wag tans vir die bediener';

  @override
  String get subtitleSyncAnalyzing => 'Luister tans na die oudio';

  @override
  String get subtitleSyncMatching => 'Belyn tans die onderskrifte';

  @override
  String get subtitleSyncAlreadySynced =>
      'Die onderskrifte stem reeds met die oudio ooreen.';

  @override
  String get subtitleSyncNoMatch =>
      'Hierdie onderskrifte stem nie met die oudio ooreen nie. Dit is waarskynlik vir \'n ander vrystelling.';

  @override
  String get subtitleSyncNoAudio =>
      'Die bediener kan nie hierdie video se oudio lees nie.';

  @override
  String get subtitleSyncUnavailable =>
      'Die bediener kan nie tans onderskrifte sinkroniseer nie. Probeer later weer.';

  @override
  String get subtitleSyncChanged =>
      'Die onderskrifte het verander terwyl dit gesinkroniseer is. Probeer weer.';

  @override
  String get subtitleSyncFailed =>
      'Die onderskrifte kon nie gesinkroniseer word nie.';

  @override
  String get subtitleSyncResetDone => 'Oorspronklike tydsberekening herstel.';

  @override
  String get subtitleSyncError =>
      'Kon nie die bediener se onderskrifsinkronisering bereik nie.';

  @override
  String get subtitleSyncForbidden =>
      'Hierdie rekening kan nie onderskrifte sinkroniseer nie.';

  @override
  String subtitleSyncSynced(String offset) {
    return 'Gesinkroniseer ($offset)';
  }

  @override
  String get subtitleSyncStillRunning =>
      'Die bediener sinkroniseer steeds. Die nuwe tydberekening verskyn die volgende keer wanneer die onderskrifte laai.';

  @override
  String get favoriteMoviesRow => 'Gunstelingrolprente';

  @override
  String get favoriteSeriesRow => 'Gunstelingreekse';

  @override
  String get favoriteEpisodesRow => 'Gunstelingepisodes';

  @override
  String get favoritePeopleRow => 'Gunstelingmense';

  @override
  String get favoriteArtistsRow => 'Gunstelingkunstenaars';

  @override
  String get favoriteMusicVideosRow => 'Gunstelingmusiekvideo\'s';

  @override
  String get favoriteAlbumsRow => 'Gunstelingalbums';

  @override
  String get favoriteSongsRow => 'Gunstelingliedjies';

  @override
  String get imdbListsTitle => 'IMDb-lyste';

  @override
  String get imdbListsSubtitle => 'Sorteer die IMDb-ranglysrye.';

  @override
  String get tmdbListsTitle => 'TMDB-lyste';

  @override
  String get tmdbListsSubtitle => 'Sorteer die TMDB-ranglysrye.';

  @override
  String get tmdbListsNeedsKey =>
      '\'n TMDB-API-sleutel moet in Moonbase-instellings opgestel word om hierdie kenmerk te gebruik.';

  @override
  String get seerrRowsTitle => 'Seerr-rye';

  @override
  String get seerrRowsSubtitle => 'Stel Seerr-ontdekkingsrye op.';

  @override
  String get customRowsTitle => 'Pasgemaakte rye';

  @override
  String get customRowsSubtitle =>
      'GEVORDERD: Stel pasgemaakte tuisskermrye uit verskeie bronne op.';

  @override
  String get mediaTypeBadgesTitle => 'Mediatipe-kentekens';

  @override
  String get mediaTypeBadgesSubtitle =>
      'Wys ROLPRENT- / REEKS-etikette op eksterne tuisrykaarte';

  @override
  String get refreshCustomRowsTitle => 'Verfris pasgemaakte rye';

  @override
  String get refreshCustomRowsSubtitle =>
      'Forseer \'n volledige opdatering van die kasgeheue vir pasgemaakte rye.';

  @override
  String get refreshCustomRowsProgressTitle => 'Verfris tans pasgemaakte rye';

  @override
  String get refreshCustomRowsProgressBody =>
      'Verfris tans jou pasgemaakte rye en werk hul kasgeheue by...';

  @override
  String get refreshCustomRowsDone => 'Jou pasgemaakte rye is verfris.';

  @override
  String refreshCustomRowsFailed(String detail) {
    return 'Kon nie pasgemaakte rye verfris nie: $detail';
  }

  @override
  String get rewatchRowTitle => 'Kyk weer';

  @override
  String get displayRewatchRow => 'Wys herkyk-ry';

  @override
  String get displayRewatchRowSubtitle => 'Wys Herkyk-ry in Tuis-afdelings.';

  @override
  String get rewatchSortDescription =>
      'Kies die sorteermetode vir voltooide items';

  @override
  String get rewatchSortRecentlyWatched => 'Onlangs gekyk';

  @override
  String get rewatchSortRandom => 'Ewekansig';

  @override
  String get rewatchIncludeMovies => 'Sluit rolprente in';

  @override
  String get rewatchIncludeMoviesSubtitle =>
      'Wys gekykte rolprente in die Herkyk-ry';

  @override
  String get rewatchIncludeShows => 'Sluit reekse in';

  @override
  String get rewatchIncludeShowsSubtitle =>
      'Wys gekykte TV-reekse in die Herkyk-ry';

  @override
  String get rewatchIncludeCollections => 'Sluit versamelings in';

  @override
  String get rewatchIncludeCollectionsSubtitle =>
      'Wys gekykte versamelings in die Herkyk-ry';

  @override
  String get homeRowKindCollections => 'Versamelingsry';

  @override
  String homeRowKindCollectionsFrom(String server) {
    return 'Versamelingsry van $server';
  }

  @override
  String get homeRowKindGenres => 'Genres-ry';

  @override
  String get homeRowKindPlaylists => 'Afspeellyste-ry';

  @override
  String get homeRowKindAudio => 'Oudio-ry';

  @override
  String get stillWatchingPromptDescription =>
      'Vra ná X opeenvolgende episodes of jy verder wil kyk.';

  @override
  String get audioRedetectTitle => 'Bespeur weer & pas aanbevelings toe';

  @override
  String get audioRedetectSubtitle =>
      'Voer oudiobespeuring weer uit en stel terug na die aanbevole instellings.';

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
