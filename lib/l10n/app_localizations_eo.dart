// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Esperanto (`eo`).
class AppLocalizationsEo extends AppLocalizations {
  AppLocalizationsEo([String locale = 'eo']) : super(locale);

  @override
  String get appTitle => 'Moonfin';

  @override
  String get animeMarkerFiller => 'Plenigaĵo';

  @override
  String get animeMarkerMixed => 'Miksita';

  @override
  String get animeMarkerAnimeCanon => 'Animea kanono';

  @override
  String get animeMarkerMangaCanon => 'Mangaa kanono';

  @override
  String get animeMarkerSubbed => 'Subtitolita';

  @override
  String get animeMarkerDubbed => 'Dublita';

  @override
  String get animeMarkerSubbedAndDubbed => 'Subtitolita/Dublita';

  @override
  String get animeMarkerSubbedShort => 'Sub';

  @override
  String get animeMarkerDubbedShort => 'Dub';

  @override
  String get animeMarkerSubbedAndDubbedShort => 'Sub/Dub';

  @override
  String get animeMarkerPending => 'Pritraktata';

  @override
  String get animeMarkerRecap => 'Rekapitulo';

  @override
  String get interfaceLanguage => 'Interfaca lingvo';

  @override
  String get systemLanguageDefault => 'Sistema defaŭlto';

  @override
  String get signIn => 'Ensalutu';

  @override
  String get signingIn => 'Ensalutante...';

  @override
  String get empty => 'Malplena';

  @override
  String connectingToServer(String serverName) {
    return 'Konektante al $serverName';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'Pasvorto';

  @override
  String get username => 'Uzantnomo';

  @override
  String get email => 'Retpoŝto';

  @override
  String get quickConnectInstruction =>
      'Enigu ĉi tiun kodon en la retpanelo de via servilo:';

  @override
  String get quickConnectScanHint =>
      'Aŭ skanu ĉi tion per telefono ensalutinta al via servilo';

  @override
  String get quickConnectTapOrScanHint =>
      'Frapetu por aprobi en via retumilo, aŭ skanu ĉi tion per alia aparato';

  @override
  String get timesUpTitle => 'La tempo finiĝis';

  @override
  String get timesUpMessage => 'Ĉi tiu konto ne disponeblas nun.';

  @override
  String timesUpMessageNamed(String name) {
    return 'La konto de $name nun ne disponeblas.';
  }

  @override
  String timesUpBackIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Revenu post $minutes minutoj',
      one: 'Revenu post 1 minuto',
    );
    return '$_temp0';
  }

  @override
  String timesUpResumesToday(String time) {
    return 'Vi povas denove uzi ĝin hodiaŭ je $time.';
  }

  @override
  String timesUpResumesTomorrow(String time) {
    return 'Vi povas denove uzi ĝin morgaŭ je $time.';
  }

  @override
  String timesUpResumesOn(String day, String time) {
    return 'Vi povas denove uzi ĝin je $day, $time.';
  }

  @override
  String get waitingForAuthorization => 'Atendante rajtigon...';

  @override
  String get back => 'Reen';

  @override
  String get serverUnavailable => 'Servilo estas nedisponebla';

  @override
  String get loginFailed => 'Ensaluto malsukcesis';

  @override
  String get loginForbidden =>
      'Ĉi tiu konto ne povas ensaluti nun. Ĝi eble estas ekster siaj permesitaj horoj, ŝlosita aŭ malaktivigita. Provu denove poste aŭ kontaktu administranton.';

  @override
  String quickConnectUnavailable(String detail) {
    return 'QuickConnect nedisponebla: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'QuickConnect nedisponebla ($status): $detail';
  }

  @override
  String get whosWatching => 'Kiu rigardas?';

  @override
  String get signedInOnThisDevice => 'Ensalutinta en ĉi tiu aparato';

  @override
  String get pinRequired => 'PIN bezonata';

  @override
  String get passwordRequired => 'Pasvorto bezonata';

  @override
  String continueAsUser(String name) {
    return 'Daŭrigu kiel $name';
  }

  @override
  String switchToUser(String name) {
    return 'Ŝanĝu al $name';
  }

  @override
  String signedInAsOnServer(String user, String server) {
    return 'Ensalutinta kiel $user ĉe $server';
  }

  @override
  String get accountActive => 'Aktiva';

  @override
  String get profilePictureChange => 'Ŝanĝu bildon';

  @override
  String get profilePictureRemove => 'Forigu bildon';

  @override
  String get profilePictureEditHint => 'Ŝanĝu profilbildon';

  @override
  String profilePictureUnsupported(String server) {
    return 'Ĉi tiu bildo ne uzeblas kiel profilbildo en $server';
  }

  @override
  String get profilePictureFailed => 'Ne eblis ĝisdatigi la profilan bildon';

  @override
  String get avatarPickerTitle => 'Elektu avataron';

  @override
  String get avatarPickerSubtitle =>
      'Ĉi tio fariĝos via profilbildo en ĉi tiu servilo.';

  @override
  String get avatarPickerPeople => 'Homoj';

  @override
  String get avatarPickerAnimals => 'Bestoj';

  @override
  String get avatarPickerUse => 'Uzu ĉi tiun avataron';

  @override
  String get avatarPickerUpdated => 'Profila bildo ĝisdatigita';

  @override
  String get avatarPickerUploadPhoto => 'Alŝutu foton';

  @override
  String get avatarPickerNow => 'Nun';

  @override
  String get avatarPickerNew => 'Nova';

  @override
  String get avatarPickerYourPicture => 'Via nuna bildo';

  @override
  String get avatarPickerKeepCurrent => 'Konservu vian nunan bildon';

  @override
  String get addUser => 'Aldoni Uzanton';

  @override
  String get selectServer => 'Elektu Servilon';

  @override
  String appVersionFooter(String version) {
    return 'Moonfin versio $version';
  }

  @override
  String get savedServers => 'Savitaj Serviloj';

  @override
  String get discoveredServers => 'Malkovritaj Serviloj';

  @override
  String get noneFound => 'Neniu trovita';

  @override
  String get unableToConnectToServer => 'Ne eblas konektiĝi al servilo';

  @override
  String get addServer => 'Aldonu Servilon';

  @override
  String get embyConnect => 'Emby Konekti';

  @override
  String get removeServer => 'Forigi Servilon';

  @override
  String removeServerConfirmation(String serverName) {
    return 'Ĉu forigi \"$serverName\" de viaj serviloj?';
  }

  @override
  String get cancel => 'Nuligi';

  @override
  String get remove => 'Forigi';

  @override
  String get connectToServer => 'Konekti al Servilo';

  @override
  String get serverAddress => 'Servilo Adreso';

  @override
  String get serverAddressHint => 'https://your-server.example.com';

  @override
  String get connect => 'Konekti';

  @override
  String get secureStorageUnavailable => 'Sekura Stokado Ne Disponebla';

  @override
  String get secureStorageUnavailableMessage =>
      'Moonfin ne povis aliri vian sisteman ŝlosilringon. Ensaluto povas daŭri, sed sekura ĵetono-stokado eble estos nedisponebla ĝis la ŝlosilringo estas malŝlosita.';

  @override
  String get ok => 'Bone';

  @override
  String get settingsAppearanceTheme => 'Aplika Temo';

  @override
  String get detailScreenStyle => 'Stilo de detala ekrano';

  @override
  String get detailScreenStyleSubtitle =>
      'Klasika estas la origina centrigita aranĝo de Moonfin. Moderna estas respondema kinema aranĝo.';

  @override
  String detailScreenStyleTreeDescription(String themeName) {
    return 'Uzata por muziko, libroj kaj ludlistoj dum la aranĝo de $themeName estas aktiva';
  }

  @override
  String get detailScreenStyleMoonfin => 'Klasika';

  @override
  String get detailScreenStyleModern => 'Moderna';

  @override
  String get detailScreenStyleSpotlight => 'Fokuslumo';

  @override
  String get spotlightMoreActions => 'Pliaj agoj';

  @override
  String get spotlightCastCrewStudios => 'Rolantaro, teamo kaj studioj';

  @override
  String get spotlightChaptersExtras => 'Ĉapitroj kaj aldonaĵoj';

  @override
  String get spotlightFileDetails => 'Dosierdetaloj';

  @override
  String get spotlightSimilarRecommendations => 'Similaj kaj rekomendoj';

  @override
  String get spotlightSeasonsEpisodes => 'Sezonoj kaj epizodoj';

  @override
  String get spotlightMoreEpisodes => 'Pliaj epizodoj';

  @override
  String get spotlightFilmography => 'Filmografio';

  @override
  String get spotlightCollectionsCard => 'Kolektoj';

  @override
  String get spotlightPlaylistOrder => 'Ordo de ludlisto';

  @override
  String get spotlightMoviesAndShows => 'Filmoj kaj serioj';

  @override
  String get spotlightSimilarSeerr => 'Similaj (Seerr)';

  @override
  String get spotlightRecommendationsSeerr => 'Rekomendoj (Seerr)';

  @override
  String spotlightPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count homoj',
      one: '1 homo',
    );
    return '$_temp0';
  }

  @override
  String spotlightFactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count faktoj',
      one: '1 fakto',
    );
    return '$_temp0';
  }

  @override
  String spotlightTagsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count etikedoj',
      one: '1 etikedo',
    );
    return '$_temp0';
  }

  @override
  String spotlightStudiosCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count studioj',
      one: '1 studio',
    );
    return '$_temp0';
  }

  @override
  String spotlightChaptersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ĉapitroj',
      one: '1 ĉapitro',
    );
    return '$_temp0';
  }

  @override
  String spotlightExtrasCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kromaĵoj',
      one: '1 kromaĵo',
    );
    return '$_temp0';
  }

  @override
  String spotlightSeasonsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sezonoj',
      one: '1 sezono',
    );
    return '$_temp0';
  }

  @override
  String spotlightEpisodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count epizodoj',
      one: '1 epizodo',
    );
    return '$_temp0';
  }

  @override
  String spotlightMoviesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filmoj',
      one: '1 filmo',
    );
    return '$_temp0';
  }

  @override
  String spotlightShowsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count serioj',
      one: '1 serio',
    );
    return '$_temp0';
  }

  @override
  String spotlightTracksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trakoj',
      one: '1 trako',
    );
    return '$_temp0';
  }

  @override
  String spotlightItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count eroj',
      one: '1 ero',
    );
    return '$_temp0';
  }

  @override
  String spotlightAlbumsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count albumoj',
      one: '1 albumo',
    );
    return '$_temp0';
  }

  @override
  String spotlightCollectionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kolektoj',
      one: '1 kolekto',
    );
    return '$_temp0';
  }

  @override
  String spotlightTitlesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count titoloj',
      one: '1 titolo',
    );
    return '$_temp0';
  }

  @override
  String get detailScreenStyleNouveau => 'Nouveau';

  @override
  String get detailScreenStyleMinimalist => 'Minimalisma';

  @override
  String get detailScreenStyleStage => 'Scenejo';

  @override
  String get detailScreenStylePremiere => 'Premiero';

  @override
  String get detailScreenStyleQuickLook => 'Rapida rigardo';

  @override
  String get detailScreenStyleFrost => 'Frosto';

  @override
  String get detailScreenStyleMarquee => 'Markezo';

  @override
  String get quickLookOpenFullPage => 'Malfermu plenan paĝon';

  @override
  String get quickLookBackToClose => 'Reen por fermi';

  @override
  String quickLookSeasonPlayed(int played, int total) {
    return '$played el $total';
  }

  @override
  String get expandedTabs => 'Etenditaj langetoj';

  @override
  String get expandedTabsSubtitle =>
      'Aŭtomate montri la enhavon de la langetoj dum vi trarigardas ilin. Malŝaltu por malfermi kaj fermi ĉiun langeton permane.';

  @override
  String get showTechnicalDetails => 'Ĉu montri teknikajn detalojn?';

  @override
  String get showTechnicalDetailsSubtitle =>
      'Montri informojn pri kodeko, distingivo kaj fluo en la resumo de la banero';

  @override
  String get detailShowFullDate => 'Montru plenan daton';

  @override
  String get detailShowFullDateSubtitle =>
      'Montru la plenan eldon- aŭ elsendodaton anstataŭ nur la jaron en detalpaĝoj';

  @override
  String get recommendationSystem => 'Rekomenda sistemo';

  @override
  String get recommendationSystemSubtitle =>
      'Uzi la lok-bibliotekan algoritmon de Moonfin Recommends aŭ la retajn similecajn metrikojn de TMDb. Noto: retaj rekomendoj bezonas Seerr-integriĝon.';

  @override
  String get recommendationSystemMoonfin => 'Moonfin Recommends';

  @override
  String get recommendationSystemJellyfin => 'Rekomendoj de la servilo';

  @override
  String get recommendationSystemTmdb => 'TMDb-simileco';

  @override
  String get recommendationSystemHybrid => 'Hibrida';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'Ĉu apliki limon de aĝoklasifiko?';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'Limigi la sugestojn de Moonfin Recommends laŭ la aĝoklasifiko de la celata aŭdvidaĵo';

  @override
  String get interfaceStyle => 'Interfaca stilo';

  @override
  String get interfaceStyleSubtitle =>
      'Aŭtomata adaptiĝas al via aparato. Elektu Apple aŭ Material por devigi aspekton.';

  @override
  String get appIcon => 'Aplikaĵa piktogramo';

  @override
  String get appIconClassic => 'Klasika';

  @override
  String get appIconDeepSea => 'Profunda maro';

  @override
  String get appIconPearl => 'Perlo';

  @override
  String get appIconAurora => 'Aŭroro';

  @override
  String get appIconDusk => 'Krepusko';

  @override
  String get appIconEmber => 'Braĝo';

  @override
  String get appIconLagoon => 'Laguno';

  @override
  String get appIconGilded => 'Orumita';

  @override
  String get appIconNeon => 'Neono';

  @override
  String get appIconGraphite => 'Grafito';

  @override
  String get appIconBlossom => 'Floro';

  @override
  String get appIconStarlight => 'Stellumo';

  @override
  String get appIconAndroidCloses =>
      'Moonfin fermiĝos por ŝanĝi sian piktogramon. Malfermu ĝin denove per la nova piktogramo.';

  @override
  String get interfaceStyleAutomatic => 'Aŭtomata';

  @override
  String get interfaceStyleApple => 'Apple';

  @override
  String get interfaceStyleMaterial => 'Material';

  @override
  String get interfaceLayout => 'Interfaca aranĝo';

  @override
  String get interfaceLayoutSubtitle =>
      'Anstataŭigu la detektitan aranĝon se ĉi tiu aparato estas malĝuste rekonita. Rekomencu Moonfin por ke la ŝanĝoj efiku.';

  @override
  String get interfaceLayoutAutomatic => 'Aŭtomata';

  @override
  String get interfaceLayoutTv => 'televido';

  @override
  String get interfaceLayoutDesktop => 'Labortablo';

  @override
  String get interfaceLayoutPhone => 'Telefono';

  @override
  String get glassQuality => 'Kvalito de vitro';

  @override
  String get oledMode => 'OLED-reĝimo';

  @override
  String get oledModeSubtitle =>
      'Pliprofundigu nigrojn kaj riĉigu bildojn. Plej bone sur OLED-ekranoj.';

  @override
  String get oledModeSubtle => 'Subtila';

  @override
  String get oledModeVivid => 'Vigla';

  @override
  String get glassQualitySubtitle =>
      'Aŭtomata elektas la plej bonan vitran efekton por ĉi tiu aparato. Plena devigas veran malfokusigon; Reduktita uzas malpezan vitron, kiu ŝparas GPU-energion.';

  @override
  String get glassQualityAuto => 'Aŭtomata';

  @override
  String get glassQualityFull => 'Plena';

  @override
  String get glassQualityReduced => 'Reduktita';

  @override
  String get performanceMode => 'Rendimento';

  @override
  String get performanceModeSubtitle =>
      'Aŭtomata taksas ĉi tiun aparaton kaj ŝparas rimedojn en tiuj kun malmulta memoro, konservante malpli da bildoj en memoro kaj lasante antaŭfilmojn kiel senmovajn bildojn. Plene efikas je la sekva lanĉo.';

  @override
  String get performanceModeAuto => 'Aŭtomata';

  @override
  String get performanceModeStandard => 'Norma';

  @override
  String get performanceModeReduced => 'Reduktita';

  @override
  String get rendererMode => 'Bildigilo';

  @override
  String get rendererModeSubtitle =>
      'Aŭtomata uzas Impeller en aparatoj, kies grafiko funkciigas ĝin glate, kaj Skia ĉie alie. Elektu Skia se animacioj aŭ video aspektas malĝuste. Efikas je la sekva lanĉo.';

  @override
  String get rendererModeAuto => 'Aŭtomata';

  @override
  String get rendererModeSkia => 'Skia';

  @override
  String get trailerPreviewHeldBack =>
      'Malŝaltita ĉar Rendimento estas agordita al Reduktita por ĉi tiu aparato';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'Ŝanĝu inter Moonfin kaj Neon Pulse sen rekomenci la apon';

  @override
  String get customThemeTitle => 'Propra temo';

  @override
  String get customThemeSubtitle =>
      'Propraj temoj ŝanĝas vidajn elementojn tra Moonfin. Elektu unu el ĉi tiuj ebloj laŭ via stilo.';

  @override
  String get keyboardStyle => 'Klavara stilo';

  @override
  String get keyboardStyleDescription =>
      'Sistema uzas la propran klavaron de via televidilo. Klasika estas la originala klavaro de Moonfin. Vitra estas matita panelo kun pli grandaj klavoj. Alkroĉita plenigas la malsupron de la ekrano kaj montras tion, kion vi tajpas, super la klavoj.';

  @override
  String get keyboardStyleNative => 'Sistema';

  @override
  String get keyboardStyleClassic => 'Klasika';

  @override
  String get keyboardStyleGlass => 'Vitro';

  @override
  String get keyboardStyleDocked => 'Fiksita';

  @override
  String get keyboardSpace => 'spaco';

  @override
  String get keyboardHoldForAccents => 'teni por supersignoj';

  @override
  String get keyboardClose => 'fermi';

  @override
  String get controller => 'Ludregilo';

  @override
  String get gamepadNavigation => 'Navigado per ludregilo';

  @override
  String get gamepadNavigationDescription =>
      'Permesu al konektita ludregilo movi la fokuson kaj elekti erojn';

  @override
  String get themeMoonfin => 'Moonfin';

  @override
  String get themeMoonfinSubtitle =>
      'Nuna aspekto de Moonfin, kiun vi ĉiuj amis';

  @override
  String get themeNeonPulse => 'Neona Pulso';

  @override
  String get themeNeonPulseSubtitle =>
      'Synthwave-stilado kun magenta brilo, cejana teksto kaj pli forta kroma kontrasto';

  @override
  String get themeGlass => 'Vitro';

  @override
  String get themeGlassSubtitle =>
      'Likva-vitra stilo kun drivanta gradienta fono, prujnaj surfacoj kaj Apple-blua akcento';

  @override
  String get theme8BitHero => '8-bita Heroo';

  @override
  String get theme8BitHeroSubtitle =>
      'Retro piksel-arta stilo kun dika paletro, blokecaj borderoj, akraj falombroj kaj piksela tiparo';

  @override
  String get embyConnectSignInSubtitle => 'Ensalutu per via Emby Connect-konto';

  @override
  String get emailOrUsername => 'Retpoŝto aŭ Uzantnomo';

  @override
  String get selectAServer => 'Elektu Servilon';

  @override
  String get tryAgain => 'Provu Denove';

  @override
  String get noLinkedServers =>
      'Neniuj serviloj ligitaj al ĉi tiu Emby Connect-konto';

  @override
  String get invalidEmbyConnectCredentials =>
      'Nevalidaj akreditaĵoj de Emby Connect';

  @override
  String get invalidEmbyConnectLogin =>
      'Nevalida uzantnomo aŭ pasvorto de Emby Connect';

  @override
  String get embyConnectExchangeNotSupported =>
      'Servilo ne subtenas Emby Connect-interŝanĝon';

  @override
  String get embyConnectNetworkError =>
      'Reta eraro dum kontakto kun Emby Connect aŭ la elektita servilo';

  @override
  String get signInWithPlex => 'Ensalutu per Plex';

  @override
  String get plexLinkInstructions =>
      'Iru al plex.tv/link per iu ajn aparato kaj enigu ĉi tiun kodon';

  @override
  String get plexOpenLink => 'Malfermu plex.tv/link';

  @override
  String get plexWaitingForApproval => 'Atendante, ke vi aprobu la kodon...';

  @override
  String get plexSignInWithPassword => 'Ensalutu per pasvorto';

  @override
  String get plexVerificationCode => 'Konfirma kodo';

  @override
  String get plexNoServers => 'Neniuj Plex-serviloj trovitaj en ĉi tiu konto';

  @override
  String get loadingLinkedServers => 'Ŝargante ligitajn servilojn...';

  @override
  String get connectingToServerEllipsis => 'Konektante al servilo...';

  @override
  String get noReachableAddress => 'Neniu atingebla adreso provizita';

  @override
  String get invalidServerExchangeResponse =>
      'Nevalida respondo de servila interŝanĝo finpunkto';

  @override
  String unableToConnectTo(String target) {
    return 'Ne eblas konekti al $target';
  }

  @override
  String get exitApp => 'Eliri Moonfin?';

  @override
  String get exitAppConfirmation => 'Ĉu vi certas, ke vi volas eliri?';

  @override
  String get exit => 'Eliro';

  @override
  String get gameMenu => 'Menuo';

  @override
  String get gamePaused => 'Paŭzita';

  @override
  String get gameSaveState => 'Konservi staton';

  @override
  String get games => 'Ludoj';

  @override
  String get gameLoadState => 'Ŝargi staton';

  @override
  String get gameFastForward => 'Rapide antaŭen';

  @override
  String get gameOrientation => 'Orientiĝo dum ludo';

  @override
  String get gameOrientationSubtitle => 'Ekrana orientiĝo dum ludado';

  @override
  String get landscape => 'Horizontala';

  @override
  String get portrait => 'Vertikala';

  @override
  String get gameEmulatorSettings => 'Agordoj de emulilo';

  @override
  String get gameNoCoreOptions =>
      'Ĉi tiu kerno havas neniujn agordeblajn opciojn.';

  @override
  String get gameHoldToOpenMenu => 'Tenu por malfermi la menuon';

  @override
  String get gameKeepPlaying => 'Daŭrigu ludadon';

  @override
  String get gameSaveAndExit => 'Konservu kaj eliru';

  @override
  String get gameExitGame => 'Forlasu la ludon';

  @override
  String get gameSavingBeforeExit => 'Konservante…';

  @override
  String get gameSaveFailedStillPlaying =>
      'Ne eblis konservi la staton. Ludado daŭras.';

  @override
  String get gamePlaybackUnsupported =>
      'Ludado ankoraŭ ne estas subtenata sur ĉi tiu aparato.';

  @override
  String get noHomeRowsLoaded => 'Neniuj hejmaj vicoj povus esti ŝarĝitaj';

  @override
  String get noHomeRowsHint =>
      'Provu refreŝigi aŭ redukti aktivajn hejmajn sekciojn.';

  @override
  String get retryHomeRows => 'Reprovi Hejmajn Vicojn';

  @override
  String get guide => 'Gvidilo';

  @override
  String get recordings => 'Registraĵoj';

  @override
  String get schedule => 'Horaro';

  @override
  String get series => 'Serioj';

  @override
  String get noItemsFound => 'Neniuj eroj trovitaj';

  @override
  String get home => 'Hejmo';

  @override
  String get browseAll => 'Foliumi Ĉiujn';

  @override
  String get genres => 'Ĝenroj';

  @override
  String get collectionPlaceholder => 'Kolektaĵoj aperos ĉi tie';

  @override
  String get browseByLetter => 'Foliumi per Litero';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'Alfabeta foliumado aperos ĉi tie';

  @override
  String get suggestions => 'Sugestoj';

  @override
  String get suggestionsPlaceholder => 'Proponitaj eroj aperos ĉi tie';

  @override
  String get failedToLoadLibraries => 'Malsukcesis ŝargi bibliotekojn';

  @override
  String get noLibrariesFound => 'Neniuj bibliotekoj trovitaj';

  @override
  String get library => 'Biblioteko';

  @override
  String get displaySettings => 'Montraj Agordoj';

  @override
  String get allGenres => 'Ĉiuj Ĝenroj';

  @override
  String get noGenresFound => 'Neniuj ĝenroj trovitaj';

  @override
  String failedToLoadFolderError(String error) {
    return 'Malsukcesis ŝargi dosierujon: $error';
  }

  @override
  String get thisFolderIsEmpty => 'Ĉi tiu dosierujo estas malplena';

  @override
  String itemCountLabel(int count) {
    return '$count eroj';
  }

  @override
  String get failedToLoadFavorites => 'Malsukcesis ŝargi favoratojn';

  @override
  String get retry => 'Reprovi';

  @override
  String get noFavoritesYet => 'Ankoraŭ neniuj ŝatatoj';

  @override
  String get favorites => 'Plej ŝatataj';

  @override
  String totalCountItems(int count) {
    return '$count Eroj';
  }

  @override
  String get continuing => 'Daŭrigante';

  @override
  String get ended => 'Finiĝis';

  @override
  String get seriesStatusUnreleased => 'Neeldonita';

  @override
  String get sortAndFilter => 'Ordigi & Filtrilo';

  @override
  String get type => 'Tajpu';

  @override
  String get sortBy => 'Ordigi Laŭ';

  @override
  String get display => 'Montru';

  @override
  String get imageType => 'Bilda Tipo';

  @override
  String get posterSize => 'Afiŝo Grandeco';

  @override
  String get small => 'Malgranda';

  @override
  String get medium => 'Meza';

  @override
  String get large => 'Granda';

  @override
  String get extraLarge => 'Ekstra Granda';

  @override
  String get uiScaleGrandparents => 'Geavoj';

  @override
  String get uiScaleGreatGrandparents => 'Prageavoj';

  @override
  String get scrollDirection => 'Rulumdirekto';

  @override
  String get scrollDirectionVertical => 'Vertikala';

  @override
  String get scrollDirectionHorizontal => 'Horizontala';

  @override
  String libraryGenresTitle(String name) {
    return '$name — Ĝenroj';
  }

  @override
  String get views => 'Vidoj';

  @override
  String get albums => 'Albumoj';

  @override
  String get albumArtists => 'Albumaj Artistoj';

  @override
  String get artists => 'Artistoj';

  @override
  String get bookmarks => 'Legosignoj';

  @override
  String get noSavedBookmarks =>
      'Ankoraŭ neniuj konservitaj legosignoj por ĉi tiu titolo.';

  @override
  String get openBook => 'Malferma Libro';

  @override
  String get chapter => 'Ĉapitro';

  @override
  String get page => 'Paĝo';

  @override
  String get bookmark => 'Legomarko';

  @override
  String get justNow => 'Ĝuste nun';

  @override
  String minutesAgo(int count) {
    return 'antaŭ ${count}m';
  }

  @override
  String hoursAgo(int count) {
    return 'antaŭ ${count}h';
  }

  @override
  String daysAgo(int count) {
    return '${count}d antaŭ';
  }

  @override
  String get discoverySubjects => 'Malkovraj Temoj';

  @override
  String get apply => 'Apliki';

  @override
  String get openLink => 'Malfermu Ligon';

  @override
  String get scanWithYourPhone => 'Skanu per via telefono';

  @override
  String get audiobookGenres => 'Aŭdlibroj Ĝenroj';

  @override
  String get scrollLeft => 'Rulumu maldekstren';

  @override
  String get scrollRight => 'Rulumu dekstren';

  @override
  String get scrollToTop => 'Rulumu al la supro';

  @override
  String get couldNotLoadGenre => 'Ne eblis ŝargi ĉi tiun ĝenron nun.';

  @override
  String get continueReading => 'Daŭre Legado';

  @override
  String get savedHighlights => 'Konservitaj Kulminaĵoj';

  @override
  String get continueListening => 'Daŭre Aŭskulti';

  @override
  String get listen => 'Aŭskultu';

  @override
  String get resume => 'Daŭrigi';

  @override
  String get failedToLoadLibrary => 'Malsukcesis ŝargi bibliotekon';

  @override
  String get popularNow => 'Populara Nun';

  @override
  String get savedForLater => 'Konservite por Poste';

  @override
  String get topListens => 'Supraj Aŭskultoj';

  @override
  String get unreadDiscoveries => 'Nelegitaj Malkovroj';

  @override
  String get pickUpAgain => 'Elektu Denove';

  @override
  String get bookHighlightsDescription =>
      'Viaj libroj kun elstaraj, plej ŝatataj aŭ legado-progreso.';

  @override
  String get handPickedFromLibrary => 'Manele elektitaj el via biblioteko.';

  @override
  String get handPickedFromListeningQueue =>
      'Manele elektitaj el via aŭskulta vico.';

  @override
  String get booksWithHighlights =>
      'Libroj kun kulminaĵoj, ŝatatoj aŭ legado-progreso.';

  @override
  String get jumpBackNarration => 'Resaltu en rakonton sen ĉasi vian lokon.';

  @override
  String get unreadBooksReady =>
      'Nelegitaj libroj pretaj por la sekva trankvila horo.';

  @override
  String get quickAccessFavorites =>
      'Rapida aliro al la libroj, al kiuj vi daŭre revenas.';

  @override
  String get searchAudiobooks => 'Serĉu aŭdlibrojn';

  @override
  String get searchYourLibrary => 'Serĉu vian bibliotekon';

  @override
  String get pickUpStory => 'Reprenu la rakonton kie vi ĉesis';

  @override
  String get savedPlacesChapters =>
      'Viaj konservitaj lokoj kaj nefinitaj ĉapitroj';

  @override
  String authorsCount(int count) {
    return '$count aŭtoroj';
  }

  @override
  String genresCount(int count) {
    return '$count ĝenroj';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent% kompletigita';
  }

  @override
  String get readyWhenYouAre => 'Preta kiam vi estos';

  @override
  String get details => 'Detaloj';

  @override
  String get listeningRoom => 'Aŭskultejo';

  @override
  String get bookmarksAndProgress => 'Legosignoj & Progreso';

  @override
  String titlesArrangedForBrowsing(int count) {
    return '$count titoloj aranĝitaj por legi unue foliumi.';
  }

  @override
  String get titles => 'Titoloj';

  @override
  String get allTitles => 'Ĉiuj Titoloj';

  @override
  String get authors => 'Aŭtoroj';

  @override
  String get browseByAuthor => 'Foliumi Laŭ Aŭtoro';

  @override
  String get browseByGenre => 'Foliumi Laŭ Ĝenro';

  @override
  String get discover => 'Malkovru';

  @override
  String get noBookmarkedItems => 'Ankoraŭ neniuj legosignitaj eroj';

  @override
  String get nothingMatchesSection =>
      'Nenio ankoraŭ kongruas kun ĉi tiu sekcio. Provu alian langeton aŭ revenu post kiam la biblioteksinkroniĝo finiĝos.';

  @override
  String get audiobooks => 'Aŭdlibroj';

  @override
  String noLabelFound(String label) {
    return 'Neniu $label trovita';
  }

  @override
  String get folder => 'Dosierujo';

  @override
  String get filters => 'Filtriloj';

  @override
  String get readingStatus => 'Statuso de Legado';

  @override
  String get playedStatus => 'Ludita Statuso';

  @override
  String get readStatus => 'Legu';

  @override
  String get watched => 'Spektitaj';

  @override
  String get unread => 'Nelegita';

  @override
  String get unwatched => 'Nespektitaj';

  @override
  String get seriesStatus => 'Serio Statuso';

  @override
  String get allLibraries => 'Ĉiuj Bibliotekoj';

  @override
  String get books => 'Libroj';

  @override
  String get latestBooks => 'Plej novaj libroj';

  @override
  String get latestAudiobooks => 'Plej novaj aŭdlibroj';

  @override
  String get latestComics => 'Plej novaj komiksoj';

  @override
  String get comics => 'Bildstrioj';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count libroj',
      one: '1 libro',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'Libro';

  @override
  String get bookFormatAudiobook => 'Aŭdlibro';

  @override
  String get bookFormatComic => 'Bildstrio';

  @override
  String get noBooksFound => 'Neniuj libroj trovitaj por ĉi tiu aŭtoro.';

  @override
  String get noBooksFoundDescription =>
      'Ĉi tiu biblioteko ankoraŭ ne enhavas librojn, aŭdlibrojn aŭ bildstriojn.';

  @override
  String bookPercentRead(int percent) {
    return '$percent% legita';
  }

  @override
  String bookTimeLeft(String time) {
    return '$time restas';
  }

  @override
  String get bookHeroRead => 'Legi';

  @override
  String get bookHeroListen => 'Aŭskulti';

  @override
  String get author => 'Aŭtoro';

  @override
  String get unknownAuthor => 'Nekonata Aŭtoro';

  @override
  String get uncategorized => 'Nekategoriita';

  @override
  String get overview => 'Superrigardo';

  @override
  String get noLibrivoxDescription =>
      'Ankoraŭ neniu priskribo disponigita de LibriVox por ĉi tiu titolo.';

  @override
  String get readers => 'Legantoj';

  @override
  String get openLinks => 'Malfermu Ligilojn';

  @override
  String get librivoxPage => 'LibriVox Paĝo';

  @override
  String get internetArchive => 'Interreta Arkivo';

  @override
  String get rssFeed => 'RSS Fluo';

  @override
  String get downloadZip => 'Elŝutu Zip';

  @override
  String sectionCountLabel(int count) {
    return '$count sekcioj';
  }

  @override
  String firstPublished(int year) {
    return 'Unue eldonita $year';
  }

  @override
  String get noOpenLibraryOverview =>
      'Ankoraŭ neniu superrigardo havebla de Open Library por ĉi tiu titolo.';

  @override
  String get subjects => 'Temoj';

  @override
  String get all => 'Ĉiuj';

  @override
  String booksCount(int count) {
    return '$count libroj';
  }

  @override
  String get couldNotLoadSubject => 'Ne eblis ŝargi ĉi tiun temon nun.';

  @override
  String get audiobookDetails => 'Detaloj de Aŭdlibro';

  @override
  String authorsCountTitle(int count) {
    return '$count Aŭtoroj';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aŭdlibroj',
      one: '1 aŭdlibro',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'Trako Listo';

  @override
  String get itemListPlaceholder => 'Listo de eroj aperos ĉi tie';

  @override
  String get failedToLoad => 'Malsukcesis ŝargi';

  @override
  String get delete => 'Forigi';

  @override
  String get save => 'Konservi';

  @override
  String get moreLikeThis => 'Pli Kiel Ĉi tio';

  @override
  String get castAndCrew => 'Rolantaro & Skipo';

  @override
  String get collection => 'Kolekto';

  @override
  String get episodes => 'Epizodoj';

  @override
  String get nextUp => 'Sekva Supre';

  @override
  String get seasons => 'Sezonoj';

  @override
  String get chapters => 'Ĉapitroj';

  @override
  String get features => 'Karakterizaĵoj';

  @override
  String get movies => 'Filmoj';

  @override
  String get musicVideos => 'Muzikaj Videoj';

  @override
  String get other => 'Aliaj';

  @override
  String get discography => 'Diskografio';

  @override
  String get similarArtists => 'Similaj Artistoj';

  @override
  String get tableOfContents => 'Enhavo';

  @override
  String get tracklist => 'Traklisto';

  @override
  String discNumber(int number) {
    return 'Disko $number';
  }

  @override
  String get biography => 'Biografio';

  @override
  String get authorDetails => 'Detaloj de Aŭtoro';

  @override
  String get noOverviewAvailable =>
      'Ankoraŭ neniu superrigardo disponebla por ĉi tiu titolo.';

  @override
  String get noBiographyAvailable =>
      'Neniu biografio disponebla por ĉi tiu aŭtoro.';

  @override
  String get unableToLoadAuthorDetails =>
      'Ne eblas ŝargi detalojn pri aŭtoro nun.';

  @override
  String published(int year) {
    return 'Publikigite $year';
  }

  @override
  String get publicationDateUnknown => 'Dato de publikigo nekonata';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Sezonoj',
      one: '1 Sezono',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return 'Finiĝas ĉe $time';
  }

  @override
  String get items => 'Eroj';

  @override
  String get extras => 'Ekstraĵoj';

  @override
  String get additionalParts => 'Pliaj partoj';

  @override
  String get behindTheScenes => 'Malantaŭ la scenejo';

  @override
  String get deletedScenes => 'Forigitaj scenoj';

  @override
  String get featurettes => 'Dokumentetoj';

  @override
  String get interviews => 'Intervjuoj';

  @override
  String get scenes => 'Scenoj';

  @override
  String get shorts => 'Mallongaj filmoj';

  @override
  String get trailers => 'Antaŭfilmoj';

  @override
  String timeRemaining(String time) {
    return '$time restas';
  }

  @override
  String endsIn(String time) {
    return 'Finiĝas post $time';
  }

  @override
  String get view => 'Vido';

  @override
  String get resumeReading => 'Rekomencu Legado';

  @override
  String get read => 'Legu';

  @override
  String resumeFrom(String position) {
    return 'Rekomencu de $position';
  }

  @override
  String get play => 'Ludi';

  @override
  String get startOver => 'Rekomencu';

  @override
  String get restart => 'Rekomencu';

  @override
  String get readOffline => 'Legu Senrete';

  @override
  String get playOffline => 'Ludu eksterrete';

  @override
  String get audio => 'Aŭdio';

  @override
  String get subtitles => 'Subtekstoj';

  @override
  String get version => 'Versio';

  @override
  String get cast => 'Elsendi';

  @override
  String get castMembers => 'Elsendi';

  @override
  String get trailer => 'Antaŭfilmo';

  @override
  String get finished => 'Finita';

  @override
  String get favorited => 'Favoritita';

  @override
  String get favorite => 'Plej ŝatata';

  @override
  String get playlist => 'Ludlisto';

  @override
  String get downloaded => 'Elŝutite';

  @override
  String get finalizingDownload => 'Finpretigante…';

  @override
  String get queuedDownload => 'Envicigita';

  @override
  String queuedMoreCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pliaj en vico',
      one: '1 plia en vico',
    );
    return '$_temp0';
  }

  @override
  String get downloadAll => 'Elŝutu Ĉion';

  @override
  String get download => 'Elŝutu';

  @override
  String get deleteDownloaded => 'Forigi Elŝutitan';

  @override
  String get goToSeries => 'Iru al Serio';

  @override
  String get goToAlbum => 'Iru al Albumo';

  @override
  String get goToArtist => 'Iru al Artisto';

  @override
  String get goToAlbumOrArtist => 'Iru al albumo aŭ artisto';

  @override
  String get editMetadata => 'Redaktu metadatumojn';

  @override
  String get less => 'Malpli';

  @override
  String get more => 'Pli';

  @override
  String get deleteItem => 'Forigi Eron';

  @override
  String get deletePlaylist => 'Forigi Ludliston';

  @override
  String get deletePlaylistMessage =>
      'Ĉu forigi ĉi tiun ludliston de la servilo?';

  @override
  String get deleteItemMessage => 'Ĉu forigi ĉi tiun eron de la servilo?';

  @override
  String get failedToDeletePlaylist => 'Malsukcesis forigi ludliston';

  @override
  String get failedToDeleteItem => 'Malsukcesis forigi eron';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'Forigo malsukcesis pro la jena eraro: $error';
  }

  @override
  String get renamePlaylist => 'Alinomi Ludliston';

  @override
  String get playlistName => 'Nomo de ludlisto';

  @override
  String get deleteDownloadedAlbum => 'Forigi Elŝutitan Albumon';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return 'Ĉu forigi elŝutitajn spurojn por \"$title\"?';
  }

  @override
  String get downloadedTracksDeleted => 'Elŝutitaj trakoj forigitaj';

  @override
  String get downloadedTracksDeleteFailed =>
      'Kelkaj elŝutitaj trakoj ne povis esti forigitaj';

  @override
  String get noTracksLoaded => 'Neniuj trakoj ŝarĝitaj';

  @override
  String noItemsLoaded(String itemLabel) {
    return 'Ne $itemLabel ŝarĝita';
  }

  @override
  String downloadingTitle(String title, int count) {
    return 'Elŝutante $title ($count erojn)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'Ĉu vi certas, ke vi volas forigi \"$name\" de la servilo? Ĉi tiu ago ne povas esti malfarita.';
  }

  @override
  String get itemDeleted => 'Ero forigita';

  @override
  String get noPlayableTrailerFound => 'Neniu ludebla antaŭfilmo trovita.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'Nesubtenata libroformato: .$extension';
  }

  @override
  String get audioTrack => 'Sontrako';

  @override
  String get noOtherAudioTracks => 'Neniuj aliaj aŭdiaj trakoj';

  @override
  String get subtitleTrack => 'Subtitola Trako';

  @override
  String get none => 'Neniu';

  @override
  String get downloadSubtitlesLabel => 'Elŝutu subtekstojn...';

  @override
  String get searchOpenSubtitlesPlugin => 'Serĉu per la OpenSubtitles kromaĵo';

  @override
  String get downloadSubtitles => 'Elŝutu Subtekstojn';

  @override
  String get searchingSubtitles => 'Serĉante subtitolojn…';

  @override
  String get fetchingSubtitles => 'Akirante subtitolojn';

  @override
  String get downloadingSubtitle => 'Elŝutante subtitolon…';

  @override
  String get selectedSubtitleInvalid =>
      'La elektita subteksto estas malvalida.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'Subtitolo elŝutita kaj elektita: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'Subtitolo elŝutita. Povas preni momenton por aperi dum Jellyfin refreŝigas la objekton.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return 'Neniuj foraj subtekstoj trovitaj por $language.';
  }

  @override
  String get selectVersion => 'Elektu Version';

  @override
  String versionNumber(int number) {
    return 'Versio $number';
  }

  @override
  String get downloadAllQuality => 'Elŝutu Ĉion - Kvalito';

  @override
  String get downloadQuality => 'Elŝutu Kvaliton';

  @override
  String get downloadQualityHigh => 'Alta';

  @override
  String get downloadQualityMedium => 'Meza';

  @override
  String get downloadQualityLow => 'Malalta';

  @override
  String get downloadQualityMobile => 'Poŝtelefono';

  @override
  String get originalFileNoReencoding => 'Originala dosiero, sen rekodigo';

  @override
  String get originalFilesNoReencoding => 'Originalaj dosieroj, sen rekodigo';

  @override
  String get noEpisodesLoaded => 'Neniuj epizodoj ŝarĝitaj';

  @override
  String get downloadScopeTitle => 'Kion elŝuti';

  @override
  String get downloadAllEpisodes => 'Ĉiuj epizodoj';

  @override
  String get downloadUnwatchedEpisodes => 'Ĉiuj nerigarditaj epizodoj';

  @override
  String get downloadAllMovies => 'Ĉiuj filmoj';

  @override
  String get downloadUnwatchedMovies => 'Ĉiuj nerigarditaj filmoj';

  @override
  String get downloadAllItems => 'Ĉiuj eroj';

  @override
  String get downloadUnwatchedItems => 'Ĉiuj nerigarditaj eroj';

  @override
  String get downloadScopeLoading => 'Ŝargante erojn...';

  @override
  String get downloadScopeLoadFailed => 'Ne eblis ŝargi erojn por elŝuti';

  @override
  String downloadEstimateTotal(String size) {
    return '~$size entute';
  }

  @override
  String downloadBytesOfTotal(String received, String total) {
    return '$received el $total';
  }

  @override
  String downloadSpeed(String speed) {
    return '$speed/s';
  }

  @override
  String downloadSizeTotal(String size) {
    return '$size entute';
  }

  @override
  String downloadEstimateUnknownCount(int count) {
    return '$count nekonataj';
  }

  @override
  String downloadingItem(String name, String quality) {
    return 'Elŝutante $name ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'Forigu elŝutitajn dosierojn';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return 'Ĉu forigi lokajn dosierojn por $typeLabel?\n\nĈi tio liberigos stokan spacon. Vi povas re-elŝuti poste.';
  }

  @override
  String get downloadedFilesDeleted => 'Elŝutitaj dosieroj forigitaj';

  @override
  String get failedToDeleteFiles => 'Malsukcesis forigi dosierojn';

  @override
  String get deleteFiles => 'Forigi dosierojn';

  @override
  String get director => 'DIRECTORO';

  @override
  String get starring => 'ĈEFROLANTOJ';

  @override
  String get directors => 'REĜISOROJ';

  @override
  String get writer => 'VERKISTO';

  @override
  String get writers => 'SCENARISTOJ';

  @override
  String get episodeDirector => 'Epizoda reĝisoro';

  @override
  String episodeDirectorWithRole(String role) {
    return '$role (epizoda reĝisoro)';
  }

  @override
  String get episodeWriter => 'Epizoda scenaristo';

  @override
  String episodeWriterWithRole(String role) {
    return '$role (epizoda scenaristo)';
  }

  @override
  String get guestStar => 'Gaststelulo';

  @override
  String guestStarWithRole(String role) {
    return '$role (gaststelulo)';
  }

  @override
  String get studio => 'STUDIO';

  @override
  String studioMoreCount(int count) {
    return '+$count pli';
  }

  @override
  String totalEpisodes(int count) {
    return '$count Epizodoj';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return 'Epizodo $number';
  }

  @override
  String chapterNumber(int number) {
    return 'Ĉapitro $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trakoj',
      one: '1 trako',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ĉapitroj',
      one: '1 ĉapitro',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'Naskita $date';
  }

  @override
  String died(String date) {
    return 'Mortis $date';
  }

  @override
  String age(int age) {
    return 'Aĝo $age';
  }

  @override
  String get showLess => 'Montru Malpli';

  @override
  String get readMore => 'Legu Pli';

  @override
  String get shuffle => 'Miksi';

  @override
  String get shuffleAll => 'Miksu ĉiujn';

  @override
  String get shuffleAllMusic => 'Miksi la tutan muzikon';

  @override
  String get carSignInPrompt => 'Ensalutu al Moonfin per via telefono';

  @override
  String get carServerUnreachable => 'Ne eblas atingi vian servilon';

  @override
  String get carListenNow => 'Aŭskultu nun';

  @override
  String get carRecentlyPlayed => 'Lastatempe luditaj';

  @override
  String get carInstantMix => 'Tuja miksaĵo';

  @override
  String downloadsCount(int count) {
    return '$count elŝutas';
  }

  @override
  String get perfectMatch => 'Perfekta matĉo';

  @override
  String get aiTranslated => 'Tradukita per AI';

  @override
  String get machineTranslated => 'Maŝintradukita';

  @override
  String get hearingImpaired => 'SDH';

  @override
  String framerateFps(String rate) {
    return '$rate fps';
  }

  @override
  String get mono => 'Monofonia';

  @override
  String get stereo => 'Stereofonia';

  @override
  String remoteSubtitlePermissionError(String action) {
    return 'Fora subtitolo $action postulas la Jellyfin subtitolan permeson por ĉi tiu uzanto.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'Ĉi tiu ero ne troveblas en la servilo por fora subtitolo $action.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'Fora subtitolo $action malsukcesis: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'Fora subtitolo $action malsukcesis (HTTP $status).';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'Malsukcesis $action foraj subtekstoj.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return 'ĉiuj elŝutitaj epizodoj por \"$name\"';
  }

  @override
  String get deleteSeasonFiles => 'ĉiuj elŝutitaj epizodoj en ĉi tiu sezono';

  @override
  String get stillWatching => 'Ankoraŭ Rigardas?';

  @override
  String get unableToLoadTrailerStream => 'Ne eblas ŝargi antaŭfilman fluon.';

  @override
  String get trailerTimedOut => 'Antaŭfilmo elĉerpita dum ŝarĝo.';

  @override
  String get playbackFailedForTrailer =>
      'Reproduktado malsukcesis por ĉi tiu antaŭfilmo.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'Casting estas neatingebla dum eksterreta reproduktado.';

  @override
  String castActionFailed(String label, String error) {
    return '$label ago malsukcesis: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'Malsukcesis agordi la volumon: $error';
  }

  @override
  String castControlsTitle(String label) {
    return '$label Kontroloj';
  }

  @override
  String get deviceVolume => 'Aparato Volumo';

  @override
  String get unavailable => 'Nedisponebla';

  @override
  String get pause => 'Paŭzo';

  @override
  String get syncPosition => 'Sinkronigi Pozicion';

  @override
  String stopCast(String label) {
    return 'Ĉesu $label';
  }

  @override
  String get playerQueue => 'Ludvico';

  @override
  String get playerPreviousQueueItem => 'Antaŭa ero en la ludvico';

  @override
  String get playerNextQueueItem => 'Sekva ero en la ludvico';

  @override
  String get queueIsEmpty => 'Vico estas malplena';

  @override
  String trackNumber(int number) {
    return 'Spuri $number';
  }

  @override
  String get remotePlayback => 'Fora Reproduktado';

  @override
  String get castingToGoogleCast => 'Elsendo al Google Cast';

  @override
  String get castingViaAirPlay => 'Casting per AirPlay';

  @override
  String get castingViaDlna => 'Elĵeto per DLNA';

  @override
  String secondsCount(int seconds) {
    return '$seconds sekundoj';
  }

  @override
  String get longPressToUnlock => 'Longe premu por malŝlosi';

  @override
  String get off => 'Malŝaltita';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'Aŭtomate';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps Mbps';
  }

  @override
  String bitrateValueKbps(int kbps) {
    return '$kbps kbps';
  }

  @override
  String get audioDelay => 'Audio Prokrasto';

  @override
  String delayMinusMs(int value) {
    return '-${value}ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+${value}ms';
  }

  @override
  String get subtitleDelay => 'Subtitolo Prokrasto';

  @override
  String get reset => 'Restarigi';

  @override
  String get unknown => 'Nekonata';

  @override
  String get unknownSize => 'Nekonata grando';

  @override
  String get unknownCodec => 'Nekonata kodeko';

  @override
  String get playbackInformation => 'Informoj pri Ludado';

  @override
  String get showMpvStats => 'Montru statistikon de mpv (Shift+I)';

  @override
  String get hideMpvStats => 'Kaŝu statistikon de mpv (Shift+I)';

  @override
  String get showPlaybackStats => 'Montru ludstatistikojn';

  @override
  String get hidePlaybackStats => 'Kaŝu ludstatistikojn';

  @override
  String get playbackStatsNetworkActivity => 'Reta aktiveco';

  @override
  String get playbackStatsBufferHealth => 'Bufrostato';

  @override
  String get playbackStatsBufferMemory => 'Bufra memoro';

  @override
  String get playbackStatsRebuffers => 'Rebufriĝoj';

  @override
  String get keyboardShortcutsTitle => 'Fulmklavoj';

  @override
  String get keyboardShortcutsSubtitle =>
      'Klavoj por la aplikaĵo, videoludilo kaj legilo';

  @override
  String get keyboardShortcutsPlayerHint =>
      'Premu ? aŭ F1 dum video ludiĝas por vidi ĉi tiun liston sen forlasi la ludilon.';

  @override
  String get keyboardShortcutsSectionApp => 'Ĉie';

  @override
  String get keyboardShortcutsSectionAppScope => 'En ajna ekrano';

  @override
  String get keyboardShortcutsSectionPlayer => 'Videoludilo';

  @override
  String get keyboardShortcutsSectionPlayerScope =>
      'Dum video estas malfermita, ludata aŭ paŭzita';

  @override
  String get keyboardShortcutsSectionReader =>
      'Legilo por libroj kaj bildstrioj';

  @override
  String get keyboardShortcutsSectionReaderScope =>
      'Dum legado de libro aŭ bildstrio';

  @override
  String get keyNameArrowKeys => 'Sagoklavoj';

  @override
  String get keyNameSpace => 'Spaceto';

  @override
  String get keyNameEnter => 'Enen';

  @override
  String get keyNameEsc => 'Esc';

  @override
  String get keyNameBackspace => 'Retropaŝo';

  @override
  String get keyNameDelete => 'Forigi';

  @override
  String get keyNamePageUp => 'Paĝo supren';

  @override
  String get keyNamePageDown => 'Paĝo malsupren';

  @override
  String get keyNameHome => 'Hejmo';

  @override
  String get keyNameEnd => 'Fino';

  @override
  String get keyNameShift => 'Shift';

  @override
  String get keyNameCtrl => 'Ctrl';

  @override
  String get keyNameAlt => 'Alt';

  @override
  String get keyNameScrollWheel => 'Rulumrado';

  @override
  String get shortcutMoveFocus => 'Moviĝi inter eroj';

  @override
  String get shortcutActivate => 'Malfermi la elektitan eron';

  @override
  String get shortcutGoBack => 'Reiri';

  @override
  String get shortcutToggleFullscreen => 'Enŝalti aŭ malŝalti plenekranon';

  @override
  String get shortcutQuit => 'Eliri el Moonfin';

  @override
  String get shortcutPlayPause => 'Ludi aŭ paŭzigi';

  @override
  String get shortcutShowControlsOrPlayPause =>
      'Montri regilojn, aŭ ludi/paŭzigi se montrataj';

  @override
  String get shortcutSeekBack =>
      'Salti malantaŭen (tenu por pli grandaj saltoj)';

  @override
  String get shortcutSeekForward =>
      'Salti antaŭen (tenu por pli grandaj saltoj)';

  @override
  String get shortcutVolumeUp => 'Pliigi laŭtecon';

  @override
  String get shortcutVolumeDown => 'Malpliigi laŭtecon';

  @override
  String get shortcutMute => 'Silentigi aŭ malsilentigi';

  @override
  String get shortcutToggleSubtitles => 'Enŝalti aŭ malŝalti subtitolojn';

  @override
  String get shortcutSlower => 'Malrapidigi';

  @override
  String get shortcutFaster => 'Plirapidigi';

  @override
  String get shortcutPlaybackInfo => 'Montri ludinformojn';

  @override
  String get shortcutMpvStats => 'Enŝalti aŭ malŝalti statistikon de mpv';

  @override
  String get shortcutRecropBlackBars => 'Repritondi nigrajn striojn';

  @override
  String get shortcutLeaveFullscreenOrStop =>
      'Eliri el plenekrano, aŭ haltigi se ne plenekrane';

  @override
  String get shortcutHideControls => 'Kaŝi regilojn';

  @override
  String get shortcutStopPlayback => 'Haltigi ludadon';

  @override
  String get shortcutNextItem => 'Sekva ero';

  @override
  String get shortcutPreviousItem => 'Antaŭa ero';

  @override
  String get shortcutSkipSegment =>
      'Preterpasi enkondukon aŭ fintitolojn kiam ofertite';

  @override
  String get shortcutShowShortcuts => 'Montri ĉi tiun liston';

  @override
  String get shortcutNextPage => 'Sekva paĝo';

  @override
  String get shortcutPreviousPage => 'Antaŭa paĝo';

  @override
  String get shortcutScrollPage => 'Rulumi la paĝon (bitlibroj)';

  @override
  String get shortcutFirstPage => 'Unua paĝo, aŭ komenco de ĉapitro';

  @override
  String get shortcutLastPage => 'Lasta paĝo, aŭ fino de ĉapitro';

  @override
  String get shortcutZoom => 'Pligrandigi aŭ malpligrandigi (bildstrioj)';

  @override
  String get shortcutResetZoom => 'Restarigi pligrandigon (bildstrioj)';

  @override
  String get playback => 'Reproduktado';

  @override
  String get playMethod => 'Ludu Metodon';

  @override
  String get directPlay => 'Rekta Ludado';

  @override
  String get directStream => 'Rekta Rojo';

  @override
  String get transcoding => 'Transkodigo';

  @override
  String get transcodeReasons => 'Transkodi Kialoj';

  @override
  String get player => 'Medialudilo';

  @override
  String get container => 'Ujo';

  @override
  String get bitrate => 'Bitrapido';

  @override
  String get video => 'Video';

  @override
  String get resolution => 'Rezolucio';

  @override
  String get hdr => 'HDR';

  @override
  String get videoRenderer => 'Videobildigilo';

  @override
  String get videoRendererDescription =>
      'Denaska fenestro donas la plej glatan movadon kaj sendas HDR al la ekrano netuŝite. Provu alian opcion se la video misfunkcias.';

  @override
  String get videoRendererNativeWindow => 'Denaska fenestro (rekomendata)';

  @override
  String get videoRendererNativeHdrOnly => 'Denaska fenestro nur por HDR';

  @override
  String get videoRendererInApp => 'Enapa (malnova)';

  @override
  String get track => 'Trako';

  @override
  String get channels => 'Kanaloj';

  @override
  String get format => 'Formato';

  @override
  String get external => 'Ekstera';

  @override
  String get embedded => 'Enigita';

  @override
  String castSessionError(String protocol) {
    return '$protocol seanca eraro';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'Malsukcesis ŝargi librodetalojn: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'EPUB-bildado en-apo ankoraŭ ne haveblas sur ĉi tiu platformo.';

  @override
  String get bookReadingUnavailableTitle => 'Libroj ne legeblas sur Apple TV';

  @override
  String get bookReadingUnavailableMessage =>
      'Malfermu ĝin en Moonfin sur telefono, tabulkomputilo aŭ komputilo por legi ĝin. Aŭdlibroj tamen ludeblas ĉi tie.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'Ĉi tiu formato (.$extension) ankoraŭ ne povas esti prezentita en la aplikaĵo.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'Enigita dokumentoprezento ne haveblas sur ĉi tiu platformo.';

  @override
  String get couldNotOpenExternalViewer =>
      'Ne eblis malfermi eksteran rigardilon.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'Malsukcesis malfermi en-apan legilon: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'Legomarko jam konservita ĉe $label.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'Legomarko aldonita: $label';
  }

  @override
  String get noBookmarksYet =>
      'Ankoraŭ neniuj legosignoj.\nFrapu la legosignikon dum legado por konservi vian pozicion.';

  @override
  String get noTableOfContentsAvailable => 'Neniu enhavtabelo havebla';

  @override
  String pageLabel(int number) {
    return 'Paĝo $number';
  }

  @override
  String get position => 'Pozicio';

  @override
  String get bookReader => 'Libroleganto';

  @override
  String formatExtension(String extension) {
    return 'Formato: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent% legis';
  }

  @override
  String get updating => 'Ĝisdatigante...';

  @override
  String get markUnread => 'Marki Nelegita';

  @override
  String get markAsRead => 'Marku kiel Legita';

  @override
  String get reloadReader => 'Reŝargi Leganton';

  @override
  String get noPagesFound => 'Neniuj paĝoj trovitaj.';

  @override
  String get failedToDecodePageImage => 'Malsukcesis malkodi paĝan bildon.';

  @override
  String resetZoom(String zoom) {
    return 'Restarigi Zoom (${zoom}x)';
  }

  @override
  String get singlePage => 'Ununura Paĝo';

  @override
  String get twoPageSpread => 'Du-Paĝa Disvastigo';

  @override
  String get addBookmark => 'Aldonu legosignon';

  @override
  String get bookmarksEllipsis => 'Legosignoj...';

  @override
  String get markedAsRead => 'Markite kiel legita';

  @override
  String get markedAsUnread => 'Markite kiel nelegita';

  @override
  String failedToUpdateReadState(String error) {
    return 'Malsukcesis ĝisdatigi legan staton: $error';
  }

  @override
  String get themeSystem => 'Temo: Sistemo';

  @override
  String get themeLight => 'Temo: Lumo';

  @override
  String get themeDark => 'Temo: Mallumo';

  @override
  String get themeSepia => 'Temo: Sepio';

  @override
  String get invertColorsFixedLayout => 'Inversigi Kolorojn (fiksita aranĝo)';

  @override
  String get invertColorsPdf => 'Inversu Kolorojn (PDF)';

  @override
  String get preparingInAppReader => 'Preparante en-apan legilon...';

  @override
  String get pdfDataNotAvailable => 'PDF-datumoj ne haveblaj.';

  @override
  String get readerFallbackModeActive => 'Aktiva reĝimo de falo de leganto';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'Ĉi tiu platformo ne povas gastigi la enigitan dokumentmotoron por $extension dosieroj.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'Uzu Reload Reader post ŝanĝado al subtenata platforma celo (Android, iOS, macOS).';

  @override
  String get openExternally => 'Malfermu Ekstere';

  @override
  String get noEpubChaptersFound => 'Neniuj EPUB-ĉapitroj trovitaj.';

  @override
  String get readerNotReady => 'Leganto ne preta.';

  @override
  String get seriesRecordings => 'Serioregistradoj';

  @override
  String get now => 'Nun';

  @override
  String get sports => 'Sportoj';

  @override
  String get news => 'Novaĵoj';

  @override
  String get kids => 'Infanoj';

  @override
  String get premiere => 'Premiero';

  @override
  String get guideRepeatBadge => 'Ripeti';

  @override
  String get guideTimeline => 'Gvida Kronologio';

  @override
  String failedToLoadGuide(String error) {
    return 'Malsukcesis ŝargi gvidilon: $error';
  }

  @override
  String get noChannelsFound => 'Neniuj kanaloj trovitaj';

  @override
  String get noProgramData => 'Neniuj programdatumoj';

  @override
  String get liveBadge => 'VIVU';

  @override
  String get liveTvJumpToLive => 'Saltu al rekta elsendo';

  @override
  String guideNextProgram(String time, String title) {
    return 'Sekva: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return '${minutes}min restas';
  }

  @override
  String guideHoursLeft(int hours) {
    return '${hours}h restas';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return '${hours}h ${minutes}min restas';
  }

  @override
  String get movie => 'Filmo';

  @override
  String get removedFromFavoriteChannels => 'Forigita de plej ŝatataj kanaloj';

  @override
  String get addedToFavoriteChannels => 'Aldonita al plej ŝatataj kanaloj';

  @override
  String get failedToUpdateFavoriteChannel =>
      'Malsukcesis ĝisdatigi preferatan kanalon';

  @override
  String get unfavoriteChannel => 'Malfavorata Kanalo';

  @override
  String get favoriteChannel => 'Ŝatata Kanalo';

  @override
  String get record => 'Registri';

  @override
  String nextSeriesRecording(String dateTime) {
    return 'Sekva seria registrado: $dateTime';
  }

  @override
  String get noUpcomingSeriesRecording =>
      'Registrado de la serio estas planita, sed la programgvidilo ne havas venontajn epizodojn';

  @override
  String get seriesRecordingSkipsShowing =>
      'La serioregistrado preterpasos ĉi tiun elsendon';

  @override
  String get seriesRecordingEpisodesQuestion =>
      'Kiuj epizodoj estu registritaj?';

  @override
  String get seriesRecordingAllEpisodes => 'Ĉiuj epizodoj';

  @override
  String get seriesRecordingAllEpisodesDescription =>
      'Ĉiu elsendo, inkluzive de ripetoj';

  @override
  String get seriesRecordingNotRecordedEpisodes =>
      'Epizodoj ankoraŭ ne registritaj';

  @override
  String get seriesRecordingNotRecordedEpisodesDescription =>
      'Preterpasas epizodojn jam en via biblioteko kaj registras ĉiun epizodon unufoje';

  @override
  String get seriesRecordingNewEpisodesOnly => 'Nur novaj epizodoj';

  @override
  String get seriesRecordingNewEpisodesOnlyDescription =>
      'Nur unuaj elsendoj, sen ripetoj';

  @override
  String get seriesRecordingSettings => 'Agordoj de serio';

  @override
  String get seriesRecordingUpdated => 'Registrado de serio ĝisdatigita';

  @override
  String get failedToUpdateSeriesRecording =>
      'Ne eblis ĝisdatigi serioregistradon';

  @override
  String get recordCurrentEpisode => 'Registru ĉi tiun epizodon';

  @override
  String get recordCurrentProgram => 'Registru ĉi tiun programon';

  @override
  String get cancelCurrentRecording => 'Nuligu ĉi tiun registradon';

  @override
  String get cancelRecordingAction => 'Nuligi Registradon';

  @override
  String get programSetToRecord => 'Programo agordita por registri';

  @override
  String get recordingCancelled => 'Registrado nuligita';

  @override
  String get unableToCreateRecording => 'Ne eblas krei registradon';

  @override
  String get recordSeries => 'Registru serion';

  @override
  String get seriesSetToRecord => 'Serio agordita por registrado';

  @override
  String get seriesRecordingCancelled => 'Registrado de serio nuligita';

  @override
  String get unableToCreateSeriesRecording => 'Ne eblis krei serioregistradon';

  @override
  String get watch => 'Spekti';

  @override
  String get watchChannelLive => 'Rigardu kanalon rekte';

  @override
  String get liveTvWatchFromStart => 'Rigardu de la komenco';

  @override
  String get liveTvRecordingFromStartPrompt =>
      'Ĉi tiu programo estas registrata, do vi povas rigardi ĝin de la komenco.';

  @override
  String get close => 'Fermi';

  @override
  String failedToPlayChannel(String name) {
    return 'Malsukcesis ludi $name';
  }

  @override
  String get playbackStreamLost => 'Ludado haltis kaj ne povis restariĝi.';

  @override
  String get playbackVideoUnsupported =>
      'Ĉi tiu aparato ne povas ludi la formaton de ĉi tiu video. Provu eksteran ludilon.';

  @override
  String liveReconnecting(int attempt, int total) {
    return 'Rekonektante… ($attempt el $total)';
  }

  @override
  String playerMatchingDisplayRate(String fps) {
    return 'Adaptante ekranon al $fps fps…';
  }

  @override
  String get playerLoadingStream => 'Ŝargante la fluon...';

  @override
  String get playerStoppingPrevious => 'Haltigante antaŭan ludadon...';

  @override
  String get playerRestoringPosition => 'Restarigante pozicion...';

  @override
  String get failedToLoadRecordings => 'Malsukcesis ŝargi registradojn';

  @override
  String get scheduledInNext24Hours => 'Planita en Venontaj 24 Horoj';

  @override
  String get recentRecordings => 'Lastatempaj Registradoj';

  @override
  String get tvSeries => 'Televidserio';

  @override
  String get failedToLoadSchedule => 'Malsukcesis ŝargi horaron';

  @override
  String get noScheduledRecordings => 'Neniuj planitaj registradoj';

  @override
  String get cancelRecording => 'Ĉu nuligi registradon?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return 'Ĉu nuligi planitan registradon de \"$name\"?';
  }

  @override
  String get no => 'Ne';

  @override
  String get yesCancel => 'Jes, Nuligi';

  @override
  String get failedToCancelRecording => 'Malsukcesis nuligi registradon';

  @override
  String get failedToLoadSeriesRecordings =>
      'Malsukcesis ŝargi serioregistraĵojn';

  @override
  String get noSeriesRecordings => 'Neniuj serioregistraĵoj';

  @override
  String get cancelSeriesRecording => 'Nuligi Serioregistradon';

  @override
  String get cancelSeriesRecordingQuestion => 'Ĉu nuligi serioregistradon?';

  @override
  String stopRecordingName(String name) {
    return 'Ĉu ĉesi registri \"$name\"?';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'Malsukcesis nuligi serioregistradon';

  @override
  String get searchThisLibrary => 'Serĉu ĉi tiun bibliotekon...';

  @override
  String get searchEllipsis => 'Serĉu...';

  @override
  String noResultsForQuery(String query) {
    return 'Neniuj rezultoj por \"$query\"';
  }

  @override
  String searchFailedError(String error) {
    return 'Serĉo malsukcesis: $error';
  }

  @override
  String searchStillSearching(String sources) {
    return 'Ankoraŭ serĉante en $sources';
  }

  @override
  String get seerr => 'Seerr';

  @override
  String get seerrAccountType => 'Seerr-Konto-Tipo';

  @override
  String get jellyfinAccount => 'Jellyfin';

  @override
  String get localAccount => 'Loka';

  @override
  String get savedMedia => 'Savita Amaskomunikilaro';

  @override
  String get tvShows => 'Televidprogramoj';

  @override
  String get music => 'Muziko';

  @override
  String get musicAlbums => 'Muzikaj Albumoj';

  @override
  String get noMediaInFilter => 'Neniu amaskomunikilaro en ĉi tiu filtrilo';

  @override
  String get noDownloadedMediaYet => 'Ankoraŭ neniu elŝutita amaskomunikilaro';

  @override
  String get browseLibrary => 'Foliumi Bibliotekon';

  @override
  String get deleteDownload => 'Forigi Elŝuton';

  @override
  String removeItemAndFiles(String name) {
    return 'Ĉu forigi \"$name\" kaj ĝiajn dosierojn?';
  }

  @override
  String tracksCount(int count) {
    return '$count spuroj';
  }

  @override
  String get album => 'Albumo';

  @override
  String get playAlbum => 'Ludu Albumon';

  @override
  String failedToLoadAlbum(String error) {
    return 'Malsukcesis ŝargi albumon: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return 'Neniuj elŝutitaj trakoj trovitaj por $name.';
  }

  @override
  String get season => 'Sezono';

  @override
  String get errorLoadingEpisodes => 'Eraro dum ŝarĝo de epizodoj';

  @override
  String get noDownloadedEpisodes => 'Neniuj elŝutitaj epizodoj';

  @override
  String get deleteEpisode => 'Forigi Epizodon';

  @override
  String removeName(String name) {
    return 'Ĉu forigi \"$name\"?';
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
    return 'Epizodo $number';
  }

  @override
  String episodeRangeLabel(int first, int last) {
    return 'Epizodo $first-$last';
  }

  @override
  String get seriesNotFound => 'Serio ne trovita';

  @override
  String get errorLoadingSeries => 'Eraro dum ŝarĝo de serio';

  @override
  String get downloadedEpisodes => 'Elŝutitaj Epizodoj';

  @override
  String seasonNumber(int number) {
    return 'Sezono $number';
  }

  @override
  String seasonChip(int number) {
    return 'S$number';
  }

  @override
  String get specials => 'Specialaĵoj';

  @override
  String get deleteSeason => 'Forigi Sezonon';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return 'Ĉu forigi ĉiujn elŝutitajn epizodojn en $season?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count epizodoj',
      one: '1 epizodo',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'Stokado-Administrado';

  @override
  String get storageBreakdown => 'Stokado Panas';

  @override
  String get downloadedItems => 'Elŝutitaj Eroj';

  @override
  String get activeDownloads => 'Aktivaj elŝutoj';

  @override
  String savedMediaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count eroj',
      one: '1 ero',
    );
    return '$_temp0';
  }

  @override
  String savedMediaOfLimit(String used, String limit) {
    return '$used el $limit';
  }

  @override
  String get savedMediaSelectItems => 'Elektu erojn';

  @override
  String get savedMediaNoDownloads => 'Ankoraŭ nenio konservita';

  @override
  String get savedMediaNoDownloadsDetail =>
      'Elŝutoj, kiujn vi komencas, aperas ĉi tie kaj ludeblas sen konekto.';

  @override
  String get savedMediaNoActiveDownloads => 'Nenio elŝutiĝas nun';

  @override
  String get savedMediaNoResults => 'Neniu elŝuto kongruas kun tiu serĉo';

  @override
  String get savedMediaPlayFromStart => 'Ludu de la komenco';

  @override
  String get savedMediaGoToDetails => 'Iru al detaloj';

  @override
  String get savedMediaDeleteDownload => 'Forigu elŝuton';

  @override
  String savedMediaDeleteSeason(String season) {
    return 'Forigu $season';
  }

  @override
  String savedMediaDeleteEpisodes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Forigu $count epizodojn',
      one: 'Forigu 1 epizodon',
    );
    return '$_temp0';
  }

  @override
  String get savedMediaOpenShow => 'Malfermu serion';

  @override
  String get savedMediaPlayNextUnwatched => 'Ludu sekvan nerigarditan';

  @override
  String get savedMediaRead => 'Legu';

  @override
  String get savedMediaCancelDownload => 'Nuligu elŝuton';

  @override
  String get sortBySize => 'Grando';

  @override
  String get sortByName => 'Nomo';

  @override
  String get sortByDateAdded => 'Dato de aldono';

  @override
  String get storageLimit => 'Limo de Stokado';

  @override
  String get noLimit => 'Neniu limo';

  @override
  String get deleteAllDownloads => 'Forigi Ĉiuj Elŝutoj';

  @override
  String get deleteAllDownloadsWarning =>
      'Ĉi tio forigos ĉiujn elŝutitajn amaskomunikilajn dosierojn kaj ne povas esti malfarita.';

  @override
  String get deleteAll => 'Forigi Ĉion';

  @override
  String get deleteSelected => 'Forigi Elektitajn';

  @override
  String deleteSelectedCount(int count) {
    return 'Ĉu forigi $count elŝutitajn erojn?';
  }

  @override
  String get musicAndAudiobooks => 'Muziko kaj Aŭdlibroj';

  @override
  String get images => 'Bildoj';

  @override
  String get database => 'Datumbazo';

  @override
  String ofStorageLimit(String limit) {
    return 'de $limit limo';
  }

  @override
  String get settings => 'Agordoj';

  @override
  String get settingsSearchHint => 'Serĉu agordojn';

  @override
  String get authentication => 'Aŭtentikigo';

  @override
  String get autoLoginServerManagement =>
      'Aŭtomata ensaluto, servila administrado';

  @override
  String get pinCode => 'PIN Kodo';

  @override
  String get setUpPinCodeProtection => 'Agordu PIN-kodan protekton';

  @override
  String get parentalControls => 'Gepatraj Kontroloj';

  @override
  String get contentRatingRestrictions => 'Limigoj pri enhavo-taksado';

  @override
  String get bitRateResolutionBehavior => 'Bitrate, rezolucio, konduto';

  @override
  String get languageSizeAppearance => 'Lingvo, grandeco, aspekto';

  @override
  String get qualityStorage => 'Kvalito, stokado';

  @override
  String get mediaRequestIntegration => 'Amaskomunikilaro petas integriĝon';

  @override
  String get switchServer => 'Ŝanĝi Servilon';

  @override
  String get signOut => 'Elsaluti';

  @override
  String get versionLicenses => 'Versio, permesiloj';

  @override
  String get account => 'Konto';

  @override
  String get signInAndSecurity => 'Ensalutu kaj sekureco';

  @override
  String get administration => 'Administrado';

  @override
  String get serverSettingsUsersLibraries =>
      'Servilaj agordoj, uzantoj, bibliotekoj';

  @override
  String get customization => 'Personigo';

  @override
  String get themeAndLayout => 'Temo kaj aranĝo';

  @override
  String get videoAndSubtitles => 'Video kaj subtekstoj';

  @override
  String get pluginAndRequests => 'Kromaĵo kaj petoj';

  @override
  String get customizeAccountPlaybackInterface =>
      'Agordu konton, reproduktadon kaj interfacan konduton';

  @override
  String optionsCount(int count) {
    return '$count opcioj';
  }

  @override
  String get themeAndAppearance => 'Temo & Apero';

  @override
  String get focusBorderColor => 'Fokuso Bordo Koloro';

  @override
  String get focusColorThemeDefault => 'Etosa defaŭlto';

  @override
  String get watchedIndicators => 'Rigardis Indikilojn';

  @override
  String get showPosterLabels => 'Etikedoj sur afiŝoj';

  @override
  String get showPosterLabelsSubtitle =>
      'Montru la etikedojn sur afiŝoj, kiel 4K aŭ HDR.';

  @override
  String get always => 'Ĉiam';

  @override
  String get mixedRowsOnly => 'Nur miksitaj vicoj';

  @override
  String get hideUnwatched => 'Kaŝi Nerigardita';

  @override
  String get episodesOnly => 'Nur Epizodoj';

  @override
  String get never => 'Neniam';

  @override
  String get focusExpansionAnimation => 'Fokusa Vastiga Animacio';

  @override
  String get desktopUiScale => 'Labortabla UI-Skalo';

  @override
  String get scaleFocusedCards =>
      'Skalu fokusitajn aŭ ŝvebitajn kartojn kaj kahelojn';

  @override
  String get seriesThumbnails => 'Seriobildetoj';

  @override
  String get seriesThumbnailsDescription =>
      'Nur epizodoj: uzu serio-artaĵojn, kiuj kongruas kun ĉiu vica bildspeco';

  @override
  String get homeRowInfoOverlay => 'Hejma Vico Info Overlay';

  @override
  String get showTitleMetadataOnHomeRows =>
      'Montru titolon kaj metadatumojn dum foliumado de hejmaj vicoj';

  @override
  String get clockDisplay => 'Horloĝo Display';

  @override
  String get inMenus => 'En Menuoj';

  @override
  String get inVideo => 'En Video';

  @override
  String get seasonalEffects => 'Sezonaj Efektoj';

  @override
  String get seasonalEffectsDescription =>
      'Vidaj efikoj kaj laŭsezonaj dekoracioj';

  @override
  String get loadingAnimation => 'Ŝarga animacio';

  @override
  String get loadingAnimationDescription =>
      'Agordu la ŝargajn animaciojn uzatajn tra Moonfin';

  @override
  String get loadingAnimationConfiguration => 'Agordoj de ŝarga animacio';

  @override
  String get loadingAnimationImage => 'Bildo';

  @override
  String get loadingAnimationImageMoonfinLogo => 'Emblemo de Moonfin';

  @override
  String get loadingAnimationImageSpinner => 'Turnilo';

  @override
  String get loadingAnimationImageRunner => 'Kuranto';

  @override
  String get loadingAnimationImageMoonPhases => 'Lunfazoj';

  @override
  String get loadingAnimationImageMoonfinPhases => 'Moonfin-fazoj';

  @override
  String get loadingAnimationImageNeonfinPhases => 'Neonfin-fazoj';

  @override
  String get loadingAnimationSize => 'Grandeco de animacio';

  @override
  String get loadingAnimationSizeThumbnail => 'Bildeto';

  @override
  String get loadingAnimationSizeSmall => 'Malgranda';

  @override
  String get loadingAnimationSizeMedium => 'Meza';

  @override
  String get loadingAnimationSizeLarge => 'Granda';

  @override
  String get loadingAnimationPosition => 'Pozicio de animacio';

  @override
  String get loadingAnimationPositionTopLeft => 'Supre maldekstre';

  @override
  String get loadingAnimationPositionTopCenter => 'Supre centre';

  @override
  String get loadingAnimationPositionTopRight => 'Supre dekstre';

  @override
  String get loadingAnimationPositionMiddleLeft => 'Mez-maldekstre';

  @override
  String get loadingAnimationPositionMiddle => 'Meze';

  @override
  String get loadingAnimationPositionMiddleRight => 'Mez-dekstre';

  @override
  String get loadingAnimationPositionBottomLeft => 'Malsupre maldekstre';

  @override
  String get loadingAnimationPositionBottomCenter => 'Malsupre centre';

  @override
  String get loadingAnimationPositionBottomRight => 'Malsupre dekstre';

  @override
  String get loadingAnimationPositionBouncing => 'Resaltanta';

  @override
  String get loadingAnimationSpeed => 'Rapido de animacio';

  @override
  String get loadingAnimationSpeedSlow => 'Malrapida';

  @override
  String get loadingAnimationSpeedModerate => 'Modera';

  @override
  String get loadingAnimationSpeedFast => 'Rapida';

  @override
  String get loadingAnimationSpeedUltra => 'Ultrarapida';

  @override
  String get showLoadingAnimationText => 'Montru tekston';

  @override
  String get loadingAnimationPreview => 'Antaŭrigardo';

  @override
  String get snow => 'Neĝo';

  @override
  String get fireworks => 'Artfajraĵo';

  @override
  String get confetti => 'Konfetoj';

  @override
  String get fallingLeaves => 'Falantaj Folioj';

  @override
  String get seasonalChristmas => 'Kristnasko';

  @override
  String get seasonalPetals => 'Printempaj petaloj';

  @override
  String get seasonalFireflies => 'Lampiroj';

  @override
  String get seasonalHalloween => 'Haloveno';

  @override
  String get seasonalDensity => 'Denseco';

  @override
  String get seasonalDensityLight => 'Maldensa';

  @override
  String get seasonalDensityNormal => 'Normala';

  @override
  String get seasonalDensityHeavy => 'Densa';

  @override
  String get seasonalFollower => 'Fokusa sekvanto';

  @override
  String get seasonalFollowerDescription =>
      'Festa figuro, kiel la planŝeto de Haloveno, sekvas tion, kion vi elektas en Hejmo';

  @override
  String get seasonalFollowerPointerDescription =>
      'Festa ornamaĵo, kiel la planĉeto de Haloveno, anstataŭigas la musmontrilon sur Hejmo';

  @override
  String get seasonalRow => 'Jarsezona vico';

  @override
  String get seasonalRowDescription =>
      'Montru vicon da feriaj filmoj el via biblioteko, kun sugestoj de Seerr, kiam ili disponeblas.';

  @override
  String get seasonalRowSubtitle => 'Jarsezona';

  @override
  String get seasonalRowCountry => 'Lando';

  @override
  String get seasonalRowCountryAuto => 'Aŭtomata';

  @override
  String get countryUnitedStates => 'Usono';

  @override
  String get countryCanada => 'Kanado';

  @override
  String get seasonalRowCountryOther => 'Aliaj';

  @override
  String get seasonalRowHolidays => 'Festotagoj';

  @override
  String get seasonalRowHolidaysHint =>
      'Malmarku festotagon por kaŝi ĝian vicon.';

  @override
  String get seasonalRowAllYear => 'Montri tutjare';

  @override
  String get seasonalRowAllYearDescription =>
      'Montru festotagan vicon ankaŭ ekster la festotagaj datoj, kun alia markita festotago ĉiutage.';

  @override
  String get holidayNewYear => 'Novjaro';

  @override
  String get holidayValentines => 'Sankt-Valentena tago';

  @override
  String get holidayEaster => 'Pasko';

  @override
  String get holidayPride => 'Fiero';

  @override
  String get holidayHalloween => 'Haloveno';

  @override
  String get holidayThanksgiving => 'Dankotago';

  @override
  String get holidayChristmas => 'Kristnaskaj filmoj';

  @override
  String get holidayLunarNewYear => 'Luna Novjaro';

  @override
  String get holidayDiwali => 'Divalo';

  @override
  String get themeMusic => 'Temo Muziko';

  @override
  String get playThemeMusicOnDetailPages => 'Ludu temomuzikon sur detalpaĝoj';

  @override
  String get themeMusicVolume => 'Temo Muzika Volumo';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'Temo Muziko sur Hejmaj Vicoj';

  @override
  String get playWhenBrowsingHomeScreen => 'Ludu dum foliumas hejman ekranon';

  @override
  String get loopThemeMusic => 'Ripetigi teman muzikon';

  @override
  String get loopThemeMusicSubtitle =>
      'Ripeti la trakon anstataŭ ludi ĝin unufoje';

  @override
  String get detailsBackgroundBlur => 'Detaloj Fona Blur';

  @override
  String get detailsBackgroundOpacity => 'Opakeco de fono';

  @override
  String pixelValue(int value) {
    return '${value}px';
  }

  @override
  String get browsingBackgroundBlur => 'Foliumanta Fona Blur';

  @override
  String get maxStreamingBitrate => 'Maksimuma Streaming Bitrate';

  @override
  String get maxResolution => 'Maksimuma Rezolucio';

  @override
  String get playerZoomMode => 'Ludanta Zoom-Reĝimo';

  @override
  String get settingsScrollWheelAction => 'Musa rulumrado';

  @override
  String get settingsScrollWheelActionDescription =>
      'Elektu kion faras rulumado de la musrado super la video dum ludado.';

  @override
  String get scrollWheelActionOff => 'Malŝaltita';

  @override
  String get scrollWheelActionSeek => 'Serĉi (antaŭen / malantaŭen)';

  @override
  String get scrollWheelActionVolume => 'Laŭteco';

  @override
  String get playerTooltipVolume => 'Laŭteco';

  @override
  String get fit => 'Fit';

  @override
  String get autoCrop => 'Aŭtomata Tondado';

  @override
  String get cropBlackBars => 'Pritondu nigrajn striojn';

  @override
  String get settingsCropBlackBarsDescription =>
      'Detektu enkodigitajn nigrajn striojn post komenco de ludado, pritondu ilin, kaj poste plenigu la ekranon. Repritondu per la pligrandiga butono de la ludilo.';

  @override
  String get cropBlackBarsRecropInterval => 'Intervalo de repritondo';

  @override
  String get cropBlackBarsOnce => 'Unufoje komence';

  @override
  String get cropBlackBarsEverySecond => 'Ĉiun sekundon';

  @override
  String get settingsCropBlackBarsIntervalDescription =>
      'Sekvu ŝanĝojn de bildformato dum ludado.';

  @override
  String get playerRecroppingBlackBars => 'Repritondante nigrajn striojn';

  @override
  String get playerBlackBarsCropped => 'Nigraj strioj pritonditaj';

  @override
  String get playerNoBlackBarsFound => 'Neniuj nigraj strioj trovitaj';

  @override
  String get playerBlackBarsNotDetected =>
      'Ne eblis detekti nigrajn striojn. Provu denove en pli hela sceno';

  @override
  String get stretch => 'Streĉi';

  @override
  String get refreshRateSwitching => 'Refreŝiga Indice Ŝanĝado';

  @override
  String get disabled => 'Malebligita';

  @override
  String get manual => 'Mana';

  @override
  String get autoDetect => 'Aŭtomata detekto';

  @override
  String get scaleOnTv => 'Skalo en televido';

  @override
  String get scaleOnDevice => 'Skali sur Aparato';

  @override
  String get trickPlay => 'Truka Ludo';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'Montru antaŭrigardajn bildetojn dum serĉado';

  @override
  String get trickplayDisplayStyleSingle => 'Unuopa bildeto';

  @override
  String get trickplayDisplayStyleStrip => 'Filmstrio';

  @override
  String get trickplayModeFull => 'Plena ekrano';

  @override
  String get trickplaySettingsPreviewHint =>
      'Trenu la ŝovilon por antaŭrigardi la ŝovadon';

  @override
  String get trickplayPreviewScale => 'Grandeco de antaŭrigardo';

  @override
  String get trickplayVerticalOffset => 'Distanco de la tempostrio';

  @override
  String get trickplayFollowScrubPosition => 'Sekvu ŝovpozicion';

  @override
  String get trickplayFollowScrubPositionSubtitle =>
      'La antaŭrigardo glitas laŭ la tempostrio dum vi ŝovas, anstataŭ resti centrita';

  @override
  String get trickplayPauseWhileScrubbing => 'Paŭzo dum poziciigo';

  @override
  String get trickplayPauseWhileScrubbingSubtitle =>
      'La ludado paŭzas, dum vi movas la pozicion, kaj rekomenciĝas, kiam vi premas Ludu. Malŝaltu ĉi tion por plu ludi kaj salti rekte al la nova loko';

  @override
  String get showDescriptionOnPause => 'Montri Priskribon ĉe Paŭzo';

  @override
  String get dimVideoShowOverview =>
      'Malklarigu videon kaj montru superrigardan tekston dum paŭzo';

  @override
  String get showChapterMarkers => 'Ĉapitraj markoj';

  @override
  String get showChapterMarkersDescription =>
      'Marku, kie ĉiu ĉapitro komenciĝas sur la tempostango';

  @override
  String get osdLockButton => 'OSD Ŝlosa Butono';

  @override
  String get osdLockButtonDescription =>
      'Montru ŝlosilbutonon, kiu blokas tuŝan enigon ĝis longe premata';

  @override
  String get playerSwipeGestures => 'Glitgestoj por laŭteco kaj brileco';

  @override
  String get playerSwipeGesturesDescription =>
      'Glitu supren aŭ malsupren sur la ludilo por ŝanĝi brilecon maldekstre kaj laŭtecon dekstre';

  @override
  String get playerSwipeSeek => 'Glitu por salti';

  @override
  String get playerSwipeSeekDescription =>
      'Glitu maldekstren aŭ dekstren sur la ludilo por salti malantaŭen aŭ antaŭen dum la regiloj estas kaŝitaj';

  @override
  String get invertGestureIndicators => 'Inversigu gestindikilojn';

  @override
  String get invertGestureIndicatorsDescription =>
      'Metu la vidajn indikilojn de brileco kaj laŭteco sur la saman aŭ malan flankon de la ekrano rilate al la glito';

  @override
  String get gestureIndicatorSame => 'Sama';

  @override
  String get gestureIndicatorInverted => 'Inversigita';

  @override
  String get osdButtons => 'Butonoj de la ludilo';

  @override
  String get osdButtonsDescription =>
      'Elektu, kiujn butonojn montras la ludilo';

  @override
  String get osdButtonsSectionDescription =>
      'Ludregiloj ĉiam montriĝas. Ĉio sube dependas de vi, kaj ĉiu speco de aparato konservas propran liston.';

  @override
  String get detailButtons => 'Agobutonoj';

  @override
  String get detailButtonsDescription =>
      'Elektu, kiujn butonojn montras la detala ekrano';

  @override
  String get detailButtonsSectionDescription =>
      'Ludu ĉiam estas la unua kaj la ŝlositaj butonoj ĉiam montriĝas. Ĉio alia dependas de vi, kaj ĉiu speco de aparato konservas propran liston.';

  @override
  String get actionButtonsOnScreen => 'Agobutonoj sur la ekrano';

  @override
  String get actionButtonsOnScreenDescription =>
      'Agordu, kiom da agobutonoj aperas antaŭ ol ili grupiĝas en la menuon «Pliaj agoj».';

  @override
  String get actionButtonsOnScreenCappedDescription =>
      'Stage montras maksimume 5 butonojn, Quick Look 6, kaj Frost 5 aŭ 6 depende de la ekrano. La ceteraj estas sub Pli.';

  @override
  String get actionButtonsOnScreenAuto => 'Aŭtomata (defaŭlto de etoso)';

  @override
  String get actionButtonsOnScreenPlayOnly => '1 (nur Ludu)';

  @override
  String get actionButtonsOnScreenAll => 'Ĉiuj (horizontala rulumado)';

  @override
  String get detailMetadata => 'Metadatuma vico';

  @override
  String get detailMetadataDescription =>
      'Elektu kaj reordigu, kiajn metadatumojn montras la detala ekrano';

  @override
  String get detailMetadataSectionDescription =>
      'Enŝaltu aŭ malŝaltu metadatumajn erojn, kaj aranĝu la ordon, en kiu ili aperas sur la detala ekrano. Ĉiu speco de aparato konservas propran liston.';

  @override
  String get detailMetadataYear => 'Aperjaro';

  @override
  String get detailMetadataParentalRating => 'Aĝklasifiko';

  @override
  String get detailMetadataRuntimeAndSeasons => 'Daŭro kaj sezonoj';

  @override
  String get detailMetadataStatus => 'Serio Statuso';

  @override
  String get detailMetadataStatusSubtitle =>
      'Montras ĉu la serio daŭras, finiĝis aŭ revenos';

  @override
  String get detailMetadataGenres => 'Ĝenroj';

  @override
  String get detailMetadataSeerrAvailability => 'Disponeblo ĉe Seerr';

  @override
  String get detailMetadataSeerrAvailabilitySubtitle =>
      'Montras la staton de peto kaj disponebleco de enhavo el Seerr';

  @override
  String get detailMetadataUpcomingEpisodeDate => 'Venontaj epizodoj';

  @override
  String get detailMetadataUpcomingEpisodeDateSubtitle =>
      'Uzas Sonarr kaj TMDB por montri venontajn eldondatojn';

  @override
  String get detailSections => 'Sekcioj';

  @override
  String get detailSectionsDescription =>
      'Elektu, kiujn partojn de la detala ekrano montri';

  @override
  String get detailSectionsScreenDescription =>
      'Nur la sekcioj, kiujn la nuna stilo de la detalpaĝo povas montri, estas listigitaj. Kaŝi iun kaŝas ĝin en ĉiu stilo, kiu havas ĝin.';

  @override
  String get detailSectionGroupHeader => 'Kapsekcio';

  @override
  String get detailSectionGroupSections => 'Sekcioj';

  @override
  String get detailSectionGroupPerson => 'Personpaĝoj';

  @override
  String get detailSectionGroupCollection => 'Paĝoj de kolekto';

  @override
  String get detailSectionGroupOther => 'Aliaj';

  @override
  String get detailSectionLogo => 'Emblemo';

  @override
  String get detailSectionLogoSubtitle =>
      'Montras la titolon kiel tekston, kiam malŝaltite';

  @override
  String get detailSectionTagline => 'Slogano';

  @override
  String get detailSectionPoster => 'Afiŝo';

  @override
  String get detailSectionVersionBadge => 'Versia insigno';

  @override
  String get detailSectionUpNext => 'Sekva Supre';

  @override
  String get detailSectionLyrics => 'Kantoteksto';

  @override
  String get detailSectionCast => 'Elsendi';

  @override
  String get detailSectionCastSubtitle => 'Ankaŭ en paĝoj de kolektoj';

  @override
  String get detailSectionCrew => 'Reĝisoroj kaj scenaristoj';

  @override
  String get detailSectionStudios => 'Studioj';

  @override
  String get detailSectionChapters => 'Ĉapitroj';

  @override
  String get detailSectionExtras => 'Ekstraĵoj';

  @override
  String get detailSectionCollections => 'Kolektoj';

  @override
  String get detailSectionMoreLikeThis => 'Pli Kiel Ĉi tio';

  @override
  String get detailSectionMoreLikeThisSubtitle =>
      'Ankaŭ similaj albumoj kaj artistoj';

  @override
  String get detailSectionMoreEpisodes => 'Pliaj epizodoj';

  @override
  String get detailSectionMoreEpisodesSubtitle => 'En epizodpaĝoj';

  @override
  String get detailSectionMediaInfo => 'Enhavinformoj';

  @override
  String get detailSectionMediaInfoSubtitle =>
      'Dosiero, fluoj kaj kontrolo de rekta ludado';

  @override
  String get detailSectionSeerrGenresTags => 'Ĝenroj kaj etikedoj';

  @override
  String get detailSectionSeerrStats => 'Statistiko';

  @override
  String get detailSectionSeerrStreaming => 'Elsendfluaj servoj';

  @override
  String get seerrStreamingOn => 'Rigardebla ĉe';

  @override
  String get detailSectionSeerrRecommendations => 'Rekomendoj';

  @override
  String get detailSectionSeerrSimilar => 'Similaj titoloj';

  @override
  String get detailSectionSeerrCollection => 'Rubando de kolekto';

  @override
  String get detailSectionSeerrPersonAppearances => 'Aperoj';

  @override
  String get detailSectionSeerrPersonCrew => 'Teamaj kontribuoj';

  @override
  String get detailSectionPersonPagesSubtitle => 'En personpaĝoj';

  @override
  String get detailSectionBiography => 'Biografio';

  @override
  String get detailSectionBirthplace => 'Naskiĝloko';

  @override
  String get detailSectionPersonLinks => 'Ligiloj';

  @override
  String get detailSectionPersonLinksSubtitle => 'IMDb, TMDB kaj sociaj retoj';

  @override
  String get detailSectionMinimalistFallbackSubtitle =>
      'Montrata sur paĝoj, kiujn Minimalist transdonas al Spotlight';

  @override
  String get detailSectionGuestAppearances => 'Gastaj aperoj';

  @override
  String get detailSectionMusicVideos => 'Muzikvideoj';

  @override
  String get detailSectionPlaylistOrder => 'Ordo de ludlisto';

  @override
  String get detailSectionBookGenres => 'Libroĝenroj';

  @override
  String get detailSectionPhotoExif => 'Fotodetaloj';

  @override
  String upcomingEpisodeNext(String date, int season, int episode) {
    return 'Sekve: $date (S$season:E$episode)';
  }

  @override
  String get upcomingEpisodeToday => 'Hodiaŭ';

  @override
  String get upcomingEpisodeTomorrow => 'Morgaŭ';

  @override
  String get radarrCalendarRow => 'Venontaj filmoj (Radarr)';

  @override
  String get sonarrCalendarRow => 'Venontaj serioj (Sonarr)';

  @override
  String get mergedCalendarRow => 'Venontaj eldonoj';

  @override
  String get arrCalendarsRowSubtitle => 'Kalendaroj de Radarr kaj Sonarr';

  @override
  String get radarrCalendarRowSubtitle => 'Kalendaro de Radarr';

  @override
  String get sonarrCalendarRowSubtitle => 'Kalendaro de Sonarr';

  @override
  String calendarReleaseIn(int days, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Post $days tagoj',
      one: 'Morgaŭ',
      zero: 'Hodiaŭ',
    );
    return '$_temp0 ($date)';
  }

  @override
  String get calendarReleaseCinema => 'Kinejo';

  @override
  String get calendarReleaseDigital => 'Cifereca';

  @override
  String get calendarReleasePhysical => 'Fizika';

  @override
  String get upcomingCalendars => 'Venontaj kalendaroj';

  @override
  String get upcomingCalendarsDescription =>
      'Elektu, kion montras la vicoj de Radarr kaj Sonarr.';

  @override
  String get radarrCalendarShowCinema => 'Montru venontajn kinejajn aperojn';

  @override
  String get radarrCalendarShowDigital =>
      'Montru venontajn ciferecajn eldonojn';

  @override
  String get radarrCalendarShowPhysical => 'Montru venontajn fizikajn eldonojn';

  @override
  String get calendarShowReleaseDate => 'Montru eldondaton sur Hejmo';

  @override
  String get radarrCalendarHideDownloaded => 'Kaŝu filmojn jam en la servilo';

  @override
  String get sonarrCalendarShowEpisodeInfo => 'Montru epizodajn informojn';

  @override
  String get sonarrCalendarHideDownloaded => 'Kaŝu epizodojn jam en la servilo';

  @override
  String get mergeRadarrSonarrCalendars =>
      'Kunfandu kalendarojn de Sonarr kaj Radarr';

  @override
  String get moveUp => 'Movu Supren';

  @override
  String get moveDown => 'Movu Malsupren';

  @override
  String get buttonOrderHint =>
      'Uzu la sagojn por ŝanĝi la ordon. Per teleregilo, maldekstra kaj dekstra movas la emfazitan butonon. Malŝalti butonon movas ĝin sub la ceterajn.';

  @override
  String get buttonShownInSyncPlayGroup =>
      'Montriĝas nur dum vi partoprenas en komuna rigardado';

  @override
  String get orientationLock => 'Ŝloso de orientiĝo';

  @override
  String get fullscreen => 'Plenekrano';

  @override
  String get audioBehavior => 'Aŭdio-Konduto';

  @override
  String get downmixToStereo => 'Downmix al Stereo';

  @override
  String get defaultAudioLanguage => 'Defaŭlta Audio Lingvo';

  @override
  String get fallbackAudioLanguage => 'Rezerva aŭdia lingvo';

  @override
  String get preferDefaultAudioTrack => 'Preferi defaŭltan aŭdian trakon';

  @override
  String get preferFileDefaultAudioTrackDescription =>
      'Elektu la trakon, kiun la dosiero markas kiel defaŭltan, antaŭ ol kongruigi lingvojn.';

  @override
  String get preferAudioDescription => 'Preferi aŭdpriskribajn trakojn';

  @override
  String get preferAudioDescriptionDescription =>
      'Preferi aŭdpriskribajn trakojn anstataŭ normalajn trakojn.';

  @override
  String get autoServerDefault => 'Aŭtomata (Servilo defaŭlta)';

  @override
  String get english => 'la angla';

  @override
  String get spanish => 'hispana';

  @override
  String get french => 'franca';

  @override
  String get german => 'germana';

  @override
  String get italian => 'itala';

  @override
  String get portuguese => 'portugala';

  @override
  String get japanese => 'Japanoj';

  @override
  String get korean => 'korea';

  @override
  String get chinese => 'ĉinoj';

  @override
  String get russian => 'rusa';

  @override
  String get arabic => 'araba';

  @override
  String get hindi => 'Hindia';

  @override
  String get dutch => 'nederlanda';

  @override
  String get swedish => 'sveda';

  @override
  String get norwegian => 'norvega';

  @override
  String get danish => 'dana';

  @override
  String get finnish => 'finna';

  @override
  String get polish => 'pola';

  @override
  String get ac3Passthrough => 'AC3 Trapaso';

  @override
  String get dtsPassthrough => 'DTS Trapaso';

  @override
  String get trueHdSupport => 'Subteno TrueHD';

  @override
  String get enableDtsPassthrough =>
      'Bitstream DTS audio nur al AVR; postulas ricevan subtenon kaj DTS-fontan trakon';

  @override
  String get settingsAudioFallbackCodec => 'Rezerva aŭdia kodeko';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'Elektu la celan formaton por transkodi plurkanalan aŭdion kiam la fontfluo ne povas esti rekte ludata aŭ trapasata.';

  @override
  String get transcodeAudioCodecs => 'Aŭdiaj kodekoj por transkodigo';

  @override
  String get transcodeAudioCodecsDescription =>
      'La servilo konvertas aŭdion en ĉi tiuj formatoj anstataŭ sendi ĝin senŝanĝe.';

  @override
  String get settingsAudioFallbackCodecAuto =>
      'Aŭtomata detekto\n(Rekomendita)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(Defaŭlta)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(Nur stereofonia)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(Efika)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(Senperda)';

  @override
  String get settingsMaxAudioChannels => 'Maksimumaj aŭdiaj kanaloj';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'Agordu la maksimumajn kanalojn de via aŭdia aranĝo. Plurkanalaj fluoj superantaj ĉi tiun limon estos downmiksitaj aŭ transkoditaj.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'Aŭtomata detekto\n(Aparatara defaŭlto)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 Monofonia';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 Stereofonia';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 Ĉirkaŭsono';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 Kvarfonia';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 Ĉirkaŭsono';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 Ĉirkaŭsono';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 Ĉirkaŭsono';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 Ĉirkaŭsono';

  @override
  String get settingsAudioPassthroughAdvanced => 'Trapaso (Altnivela)';

  @override
  String get settingsAudioCodecPassthrough => 'Kodeka trapaso';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'Ebligu nur formatojn, kiujn via AVR aŭ HDMI-lavujo subtenas.';

  @override
  String get settingsAudioEac3Passthrough => 'EAC3 Trapaso';

  @override
  String get settingsAudioDtsCorePassthrough => 'DTS Core trapaso';

  @override
  String get settingsAudioDtsHdPassthrough => 'DTS-HD MA trapaso';

  @override
  String get settingsAudioPassthroughMode => 'Trapaso';

  @override
  String get settingsAudioPassthroughModeDescription =>
      'Kiel kunpremita ĉirkaŭsono atingas vian televidilon aŭ ricevilon.';

  @override
  String get settingsAudioDelayDecoded => 'Aŭdia prokrasto (malkodita)';

  @override
  String get settingsAudioDelayDecodedDescription =>
      'Aplikata al ĉiu video kiam ĉi tiu aparato malkodas la aŭdion. Negativa valoro ludas la sonon pli frue.';

  @override
  String get settingsAudioDelayPassthrough => 'Aŭdia prokrasto (trapasigo)';

  @override
  String get settingsAudioDelayPassthroughDescription =>
      'Aplikata al ĉiu video kiam la aŭdio estas trapasigata al via televidilo aŭ ricevilo. Negativa valoro ludas la sonon pli frue.';

  @override
  String get settingsAudioPassthroughModeDisabled =>
      'Malŝaltita (ĉiam malkodi en ĉi tiu aparato)';

  @override
  String get settingsAudioPassthroughModeAuto =>
      'Aŭtomata (laŭ detektita subteno de la aparato)';

  @override
  String get settingsAudioPassthroughModeManual =>
      'Mana (elektu formatojn sube)';

  @override
  String get settingsAudioPassthroughSystemNote =>
      'Via aparato de Apple mem decidas, kiu aŭdio atingas vian ricevilon netuŝite. DTS kaj TrueHD ĉiam estas malkodataj sur la aparato unue.';

  @override
  String get settingsAudioPassthroughOutput => 'Trapasiga eligo';

  @override
  String get settingsAudioPassthroughOutputDescription =>
      'Kio pakas bitfluojn por la HDMI-konekto. Provu la pakilon de la apo, se trapasigo silentas aŭ misfunkcias en ĉi tiu aparato.';

  @override
  String get settingsAudioPassthroughOutputPlatform =>
      'Aŭtomata, sistema pakilo (AudioTrack RAW)';

  @override
  String get settingsAudioPassthroughOutputIec =>
      'Pakilo de la apo (AudioTrack IEC)';

  @override
  String get settingsAudioPassthroughOutputIecLabel => 'Apo (IEC)';

  @override
  String get settingsAudioPassthroughOutputIecTrueHd =>
      'Pakilo de la apo nur por TrueHD';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdLabel => 'Apo (nur TrueHD)';

  @override
  String get settingsAudioPassthroughOutputPlatformHint =>
      'Funkcias kun plej multaj televidiloj kaj riceviloj. Komencu ĉi tie.';

  @override
  String get settingsAudioPassthroughOutputIecHint =>
      'Provu ĉi tion, se trapasigo silentas aŭ misfunkcias kun Aŭtomata.';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdHint =>
      'Provu ĉi tion, se TrueHD ludiĝas sen Atmos kun Aŭtomata, sed aliaj formatoj ne komenciĝas per la pakilo de la apo.';

  @override
  String get settingsAudioPassthroughFallback => 'Malkodu silentan trapasigon';

  @override
  String get settingsAudioPassthroughFallbackDescription =>
      'Se la eligo ne povas ludi trapasigan trakon kaj restas silenta, malkodu ĝin en ĉi tiu aparato anstataŭe.';

  @override
  String get settingsDownmixToStereoDescription =>
      'Kunmiksu la tutan malkoditan aŭdion al du kanaloj.';

  @override
  String get settingsAudioEac3IncludesAtmos =>
      'Trapasigu bitfluon de E-AC-3, inkluzive de Dolby Atmos (JOC).';

  @override
  String get settingsAudioDtsHdIncludesDtsX =>
      'Trapasigu bitfluon de DTS-HD, inkluzive de DTS:X.';

  @override
  String get settingsAudioTrueHdIncludesAtmos =>
      'Trapasigu bitfluon de TrueHD, inkluzive de Dolby Atmos.';

  @override
  String get settingsAudioTrueHdPassthrough => 'TrueHD trapaso';

  @override
  String get settingsDetectedAudioCapabilities => 'Detektitaj Aŭdaj Kapabloj';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'Ankoraŭ neniu rultempa kapablo momentfoto havebla.';

  @override
  String get settingsAudioRouteLabel => 'Itinero';

  @override
  String get settingsAudioDecodeLabel => 'Malkodi';

  @override
  String get settingsAudioPassthroughLabel => 'Trapaso';

  @override
  String get settingsAudioHdRoute => 'HD audio itinero';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'Parolanto';

  @override
  String get settingsAudioRouteHeadphones => 'Kapaŭskultiloj';

  @override
  String settingsAudioPcmChannels(int count) {
    return '$count kanaloj PCM';
  }

  @override
  String get nightMode => 'Nokta Reĝimo';

  @override
  String get compressDynamicRange => 'Kunpremi dinamikan gamon';

  @override
  String get advancedMpv => 'Altnivela mpv';

  @override
  String get enableCustomMpvConf => 'Ebligu Propra mpv.conf';

  @override
  String get applyMpvConfBeforePlayback =>
      'Apliki mpv.conf specifitan de uzanto antaŭ ol la reproduktado komenciĝas';

  @override
  String get unsafeAdvancedMpvOptions => 'Nesekuraj Altnivelaj mpv-Ebloj';

  @override
  String get unsafeMpvOptionsDescription =>
      'Permesu pli larĝan aron de mpv-opcioj. Povas rompi reproduktan konduton.';

  @override
  String get hardwareDecoding => 'Malkodado de aparataro';

  @override
  String get hardwareDecodingSubtitle =>
      'Povas plibonigi rendimenton sed povas kaŭzi problemojn pri reprodukto ĉe iuj aparatoj.';

  @override
  String get nextUpAndQueuing => 'Sekva Supre & Vico';

  @override
  String get nextUpDisplay => 'Sekva Supre Montru';

  @override
  String get extended => 'Etendita';

  @override
  String get minimal => 'Minimuma';

  @override
  String get nextUpTimeout => 'Sekva Up Timeout';

  @override
  String secondsValue(int value) {
    return '${value}s';
  }

  @override
  String get mediaQueuing => 'Vicigo de aŭdvidaĵoj';

  @override
  String get autoQueueNextEpisodes => 'Aŭtovigu sekvajn epizodojn';

  @override
  String get stillWatchingPrompt => 'Ankoraŭ Rigardas Prompton';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return 'Post $episodes epizodoj / ${hours}h';
  }

  @override
  String get resumeAndSkip => 'Rekomenci & Salti';

  @override
  String get resumeRewind => 'Rekomencu Rebobenadon';

  @override
  String get unpauseRewind => 'Malŝaltu Rebobenadon';

  @override
  String get fiveSeconds => '5 sekundoj';

  @override
  String get tenSeconds => '10 sekundoj';

  @override
  String get fifteenSeconds => '15 sekundoj';

  @override
  String get thirtySeconds => '30 sekundoj';

  @override
  String get skipBackLength => 'Saltu Malantaŭen Longon';

  @override
  String get skipForwardLength => 'Saltu Antaŭen Longon';

  @override
  String get customMpvConfPath => 'Propra mpv.conf Vojo';

  @override
  String get notSetMpvConf =>
      'Ne fiksita. Moonfin provos defaŭltan mpv.conf en dosierujoj de aplikaĵoj/datumoj.';

  @override
  String get selectMpvConf => 'Elektu mpv.conf';

  @override
  String get pathToMpvConf => '/vojo/al/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'Stilaj agordoj (grandeco, koloro, ofseto) validas por tekst-bazitaj subtekstoj (SRT, VTT, TTML). ASS/SSA-subtekstoj uzas sian propran enigitan stilon krom se \"ASS/SSA Direct Play\" estas malŝaltita. Bitmapaj subtekstoj (PGS, DVB, VobSub) ne povas esti restiligitaj.';

  @override
  String get defaultSubtitleLanguage => 'Defaŭlta Subtitola Lingvo';

  @override
  String get subtitleDownloadLanguages => 'Lingvoj por elŝuto de subtitoloj';

  @override
  String get subtitleDownloadLanguagesDescription =>
      'Lingvoj serĉotaj dum elŝuto de subtitoloj, ĝis 5. «Aŭtomata» serĉas unu lingvon elektitan el via defaŭlta subtitola lingvo aŭ el la video.';

  @override
  String get preferredSecondarySubtitleLanguage =>
      'Preferata duaranga subtitola lingvo';

  @override
  String get secondarySubtitlesEnabledSubtitle =>
      'Montru duan subtitolan trakon samtempe. La subtitola menuo tiam unue demandas pri la ĉefa aŭ dua trako';

  @override
  String get defaultToNoSubtitles => 'Defaŭlte al Neniuj Subtekstoj';

  @override
  String get turnOffSubtitlesByDefault => 'Malŝaltu subtekstojn defaŭlte';

  @override
  String get subtitleSize => 'Subtitolo Grandeco';

  @override
  String get primarySubtitleSlot => 'Ĉefa trako';

  @override
  String get secondarySubtitleSlot => 'Duaranga trako';

  @override
  String get secondarySubtitleTrack => 'Duaj subtitoloj';

  @override
  String get secondaryDelayAdjustment => 'Ĝustigo de duaranga prokrasto';

  @override
  String decreaseValue(String setting) {
    return 'Malpliigu la valoron de $setting';
  }

  @override
  String increaseValue(String setting) {
    return 'Pliigu la valoron de $setting';
  }

  @override
  String get textFillColor => 'Teksto Plenigkoloro';

  @override
  String get backgroundColor => 'Fona Koloro';

  @override
  String get textStrokeColor => 'Teksta Stroke Koloro';

  @override
  String get subtitleCustomization => 'Subtitolo Personigo';

  @override
  String get subtitleCustomizationDescription => 'Agordu subtitolan aspekton';

  @override
  String get subtitleMode => 'Subteksta reĝimo';

  @override
  String get subtitleModeFlagged => 'Markita';

  @override
  String get subtitleModeAlways => 'Ĉiam';

  @override
  String get subtitleModeForeign => 'Fremda';

  @override
  String get subtitleModeForced => 'Devigita';

  @override
  String get subtitleModeFlaggedDescription =>
      'Ludas trakojn interne markitajn en la metadatumoj de la dosiero kiel \"default\" aŭ \"forced\".';

  @override
  String get subtitleModeAlwaysDescription =>
      'Aŭtomate ŝargas kaj montras subtekstojn ĉiufoje kiam video komenciĝas.';

  @override
  String get subtitleModeForeignDescription =>
      'Aŭtomate ŝaltas subtekstojn se la defaŭlta aŭdia trako estas en fremda lingvo.';

  @override
  String get subtitleModeForcedDescription =>
      'Ŝargas nur subtekstojn eksplicite markitajn per la marko \"forced\".';

  @override
  String get subtitleModeNoneDescription =>
      'Tute malŝaltas aŭtomatan ŝargon de subtekstoj.';

  @override
  String get fallbackSubtitleLanguage => 'Rezerva subteksta lingvo';

  @override
  String get subtitleStream => 'Subteksta fluo';

  @override
  String get subtitlePreviewText =>
      'La rapida bruna vulpo saltas super la maldiligentan hundon';

  @override
  String get verticalOffset => 'Vertikala Ofseto';

  @override
  String get pgsDirectPlay => 'PGS Rekta Ludado';

  @override
  String get directPlayPgsSubtitles => 'Rekta ludado PGS-subtekstoj';

  @override
  String get assSsaDirectPlay => 'ASS/SSA Rekta Ludado';

  @override
  String get directPlayAssSsaSubtitles => 'Rekta ludado ASS/SSA-subtekstoj';

  @override
  String get white => 'Blanka';

  @override
  String get black => 'Nigra';

  @override
  String get yellow => 'Flava';

  @override
  String get green => 'Verda';

  @override
  String get cyan => 'Cejana';

  @override
  String get red => 'Ruĝa';

  @override
  String get transparent => 'Travidebla';

  @override
  String get semiTransparentBlack => 'Duontravidebla Nigra';

  @override
  String get semiTransparentWhite => 'Duontravidebla blanka';

  @override
  String get lightGray => 'Helgriza';

  @override
  String get darkGray => 'Malhelgriza';

  @override
  String get blue => 'Blua';

  @override
  String get magenta => 'Maĝenta';

  @override
  String get global => 'Tutmonda';

  @override
  String get desktop => 'Labortablo';

  @override
  String get mobile => 'Poŝtelefono';

  @override
  String get tv => 'televido';

  @override
  String loadedProfileSettings(String profile) {
    return 'Ŝargitaj $profile profilaj agordoj.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return 'Malsukcesis ŝargi $profile profilagordojn.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'Sinkronigitaj lokaj agordoj al $profile profilo.';
  }

  @override
  String get syncing => 'Sinkronigante...';

  @override
  String resetProfileTitle(String profile) {
    return 'Ĉu reagordi la profilon $profile?';
  }

  @override
  String resetProfileDescription(String profile) {
    return 'Ĉi tio forigas la profilon $profile el la servilo kaj reagordas ĉiun sinkronigitan agordon en ĉi tiu aparato al ĝia defaŭlto.';
  }

  @override
  String get resetGlobalProfileDescription =>
      'Ĉi tio forigas ĉiun savitan profilon el la servilo kaj reagordas ĉiun sinkronigitan agordon en ĉi tiu aparato al ĝia defaŭlto.';

  @override
  String profileReset(String profile) {
    return 'La profilo $profile estis reagordita al defaŭltoj.';
  }

  @override
  String get resetRatingsTitle => 'Ĉu reagordi taksojn?';

  @override
  String get resetRatingsDescription =>
      'Ĉi tio reagordas ĉiun agordon de taksoj al ĝia defaŭlto, inkluzive de kiuj fontoj montriĝas kaj en kia ordo ili aperas.';

  @override
  String get ratingsReset =>
      'La agordoj de taksoj estis reagorditaj al defaŭltoj.';

  @override
  String failedToResetProfile(String profile) {
    return 'Malsukcesis reagordi la profilon $profile.';
  }

  @override
  String get profileSyncHidden => 'Profila Sinkronigo Kaŝita';

  @override
  String get enablePluginSyncDescription =>
      'Ebligu Servil-Aldonaĵan Sinkronigon en Aldonaĵagordoj por montri profilkontrolojn ĉi tie.';

  @override
  String get quality => 'Kvalito';

  @override
  String get defaultDownloadQuality => 'Defaŭlta Elŝuta Kvalito';

  @override
  String get network => 'Reto';

  @override
  String get wifiOnlyDownloads => 'Nur WiFi-Elŝutoj';

  @override
  String get tvOfflineDownloads => 'Ebligu eksterretajn elŝutojn';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Montru elŝutajn agojn en paĝoj de eroj';

  @override
  String get reportDownloadsActivity => 'Montri elŝutojn sur la servilo';

  @override
  String get reportDownloadsActivitySubtitle =>
      'Permesi al la servila administranto vidi viajn transkoditajn elŝutojn en la panelo';

  @override
  String get onlyDownloadOnWifi => 'Elŝutu nur kiam konektite al WiFi';

  @override
  String get storage => 'Stokado';

  @override
  String get storageUsed => 'Stokado Uzita';

  @override
  String get manage => 'Administri';

  @override
  String get calculating => 'Kalkulante...';

  @override
  String get downloadLocation => 'Elŝutu Loko';

  @override
  String get defaultLabel => 'Defaŭlte';

  @override
  String get sdCard => 'SD-karto';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android permesas al Moonfin skribi nur en la dosierujojn, kiujn ĝi posedas, kaj ĉi tiu aparato ne havas forpreneblan konservejon. Ŝaltu «Konservu en la dosierujon Elŝutoj» supre por konservi elŝutojn ie, kie aliaj apoj povas atingi ilin.';

  @override
  String get saveToDownloadsFolder => 'Konservu al dosierujo de Elŝutoj';

  @override
  String get downloadsVisibleToOtherApps =>
      'Elŝutoj/Moonfin - videbla por aliaj programoj';

  @override
  String get dangerZone => 'Danĝera Zono';

  @override
  String get clearAllDownloads => 'Forigi Ĉiuj Elŝutoj';

  @override
  String get original => 'Originala';

  @override
  String get changeDownloadLocation => 'Ŝanĝi Elŝutan Lokon';

  @override
  String get changeDownloadLocationDescription =>
      'Novaj elŝutoj estos konservitaj en la elektita dosierujo. Ekzistantaj elŝutoj restos en sia nuna loko kaj povas esti administritaj de Stokado-agordoj.';

  @override
  String get confirm => 'Konfirmu';

  @override
  String get cannotWriteToFolder =>
      'Ne povas skribi al elektita dosierujo. Bonvolu elekti alian lokon aŭ doni konservajn permesojn.';

  @override
  String get saveToDownloadsFolderQuestion =>
      'Ĉu konservi en dosierujo de Elŝutoj?';

  @override
  String get saveToDownloadsFolderDescription =>
      'Elŝutitaj amaskomunikiloj estos konservitaj al Elŝutoj/Moonfin en via aparato. Ĉi tiuj dosieroj estos videblaj por aliaj programoj kiel via galerio aŭ muzikludanto.\n\nEkzistantaj elŝutoj restos en sia nuna loko.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Transkodigo: restanta tempo nedisponebla';

  @override
  String get enable => 'Ebligu';

  @override
  String get clearAllDownloadsWarning =>
      'Ĉi tio forigos ĉiujn elŝutitajn komunikilojn kaj ne povas esti malfarita.';

  @override
  String get clearAll => 'Forigi Ĉion';

  @override
  String get navigationStyle => 'Stilo de Navigado';

  @override
  String get topBar => 'Supra Trinkejo';

  @override
  String get leftSidebar => 'Maldekstra Flankmenuo';

  @override
  String get showShuffleButton => 'Montri Shuffle Butonon';

  @override
  String get showGenresButton => 'Montri Ĝenrojn Butonon';

  @override
  String get showFavoritesButton => 'Montri Preferatajn Butonon';

  @override
  String get showLiveTvButton => 'Montru butonon de rekta televido';

  @override
  String get showDownloadsButton => 'Montru la butonon Elŝutoj';

  @override
  String get showLibrariesInButton => 'Montru Bibliotekojn en Ilobreto';

  @override
  String get showLibrariesIndividually => 'Montru bibliotekojn aparte';

  @override
  String get showLibrariesIndividuallySubtitle =>
      'Montru ĉiun bibliotekon kiel propran butonon en la navigbreto anstataŭ en la menuo Bibliotekoj';

  @override
  String get navbarAlwaysExpanded => 'Ĉiam etendi etikedojn de la navigbreto';

  @override
  String get showSeerrButton => 'Montri butonon de Seerr';

  @override
  String get navbarOpacity => 'Navbar Opakeco';

  @override
  String get navbarColor => 'Navbar Koloro';

  @override
  String get mediaBarOverlayColor => 'Supermeta koloro';

  @override
  String get mediaBarOverlayOpacity => 'Supermeta opakeco';

  @override
  String get gray => 'Griza';

  @override
  String get darkBlue => 'Malhela Bluo';

  @override
  String get purple => 'Purpuro';

  @override
  String get teal => 'Kreko';

  @override
  String get navy => 'Mararmeo';

  @override
  String get charcoal => 'Lignokarbo';

  @override
  String get brown => 'Bruna';

  @override
  String get darkRed => 'Malhela Ruĝa';

  @override
  String get darkGreen => 'Malhela Verdo';

  @override
  String get slate => 'Ardezo';

  @override
  String get indigo => 'Indigo';

  @override
  String get libraryDisplay => 'Biblioteko Display';

  @override
  String get posterLabel => 'Afiŝo';

  @override
  String get thumbnailLabel => 'Bildeto';

  @override
  String get bannerLabel => 'Standardo';

  @override
  String get overridePerLibrarySettings =>
      'Anstataŭigi per-bibliotekaj agordoj';

  @override
  String get applyImageTypeToAllLibraries =>
      'Apliki bildspecon al ĉiuj bibliotekoj';

  @override
  String get multiServerLibraries => 'Plurservilaj Bibliotekoj';

  @override
  String get showLibrariesFromAllServers =>
      'Montru bibliotekojn de ĉiuj konektitaj serviloj';

  @override
  String get mergeLibrariesByType =>
      'Kunfandu bibliotekojn de filmoj kaj serioj';

  @override
  String get mergeLibrariesByTypeDescription =>
      'Kiam plurservilaj bibliotekoj estas ŝaltitaj, montru unu bibliotekon «Filmoj» kaj unu bibliotekon «Serioj» por ĉiuj serviloj. Titolo troviĝanta en pluraj serviloj listiĝas nur unufoje.';

  @override
  String mergedServerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'En $count serviloj',
    );
    return '$_temp0';
  }

  @override
  String mergedCopiesNotChanged(String servers) {
    return 'Ne ŝanĝita en $servers';
  }

  @override
  String get recentlyAddedAndReleased => 'Lastatempe aldonitaj kaj eldonitaj';

  @override
  String get hideWatchedInRecentRows => 'Kaŝu rigarditajn';

  @override
  String get hideWatchedInRecentRowsDescription =>
      'Kaŝu rigarditan enhavon el la hejmaj vicoj Lastatempe aldonitaj kaj Lastatempe eldonitaj.';

  @override
  String get mergeRecentRowsByType => 'Kunfandu lastatempajn vicojn laŭ tipo';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Kombinu apartajn bibliotekojn de la sama tipo por la hejmaj vicoj «Lastatempe aldonitaj» kaj «Lastatempe eldonitaj».';

  @override
  String get libraryView => 'Biblioteka vido';

  @override
  String get libraryStyle => 'Stilo de videobiblioteko';

  @override
  String get libraryStyleDescription =>
      'Klasika estas la originala kapo kun piktogramaj butonoj. Moderna metas serĉon kaj etikeditajn butonojn por ordigo, grupigo kaj filtrilo en unu breton. Fiksita movas la regilojn kaj la literojn en flankan panelon.';

  @override
  String get libraryStyleDescriptionPhone =>
      'Klasika estas la originala kapo kun piktogramaj butonoj. Moderna aldonas etikeditajn ŝildetojn por ordigo, grupigo kaj filtrilo sub la serĉo. Fiksita tenas la regilojn en breto ĉe la malsupro de la ekrano.';

  @override
  String get libraryStyleClassic => 'Klasika';

  @override
  String get libraryStyleModern => 'Moderna';

  @override
  String get libraryStyleDocked => 'Fiksita';

  @override
  String get bookLibraryStyle => 'Stilo de librobiblioteko';

  @override
  String get bookLibraryStyleDescription =>
      'Klasika estas la originalaj bretaroj sub elstarigita titolo. Legejo unualoke montras tion, kion vi legas, sur grandaj kartoj. Librovendejo foliumas la tutan bibliotekon en krado.';

  @override
  String get bookLibraryStyleClassic => 'Klasika';

  @override
  String get bookLibraryStyleReadingRoom => 'Legejo';

  @override
  String get bookLibraryStyleBookstore => 'Librovendejo';

  @override
  String get musicLibraryStyle => 'Stilo de muzikbiblioteko';

  @override
  String get musicLibraryStyleDescription =>
      'Klasika estas la originalaj vicoj sub karto «Revenu». Rapida aliro komenciĝas per krado de viaj lastatempaj albumoj kaj ludlistoj. Enmerga malfermiĝas per la albumo, kiun vi aŭskultas.';

  @override
  String get musicLibraryStyleClassic => 'Klasika';

  @override
  String get musicLibraryStyleQuickAccess => 'Rapida aliro';

  @override
  String get musicLibraryStyleImmersive => 'Merga';

  @override
  String get jumpBackIn => 'Daŭrigi aŭskultadon';

  @override
  String get yourPlaylists => 'Viaj ludlistoj';

  @override
  String get fromThisAlbum => 'El ĉi tiu albumo';

  @override
  String get searchMusic => 'Serĉu muzikon';

  @override
  String bookSeriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count serioj',
      one: '1 serio',
    );
    return '$_temp0';
  }

  @override
  String bookInProgressCount(int count) {
    return '$count en progreso';
  }

  @override
  String bookBrowseAllTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Foliumu ĉiujn $count titolojn',
      one: 'Foliumu 1 titolon',
    );
    return '$_temp0';
  }

  @override
  String get searchBooks => 'Serĉu librojn';

  @override
  String get libraryShowLabel => 'Montru';

  @override
  String get libraryAToZ => 'A ĝis Z';

  @override
  String get libraryJumpToLetter => 'Saltu al litero';

  @override
  String get groupItemsIntoCollections => 'Grupigi erojn en kolektojn';

  @override
  String get hideCollectionAssociatedItems =>
      'Kaŝi bibliotekajn erojn asociitajn kun kolektoj dum foliumado de bibliotekoj';

  @override
  String get groupItemsIntoCollectionsDialogTitle =>
      'Avizo pri bibliotekgrupigo';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'Por uzi ĉi tiun agordon, bonvolu certigi ke la bibliotekaj agordoj \"Grupigi filmojn en kolektojn\" kaj/aŭ \"Grupigi seriojn en kolektojn\" estas ebligitaj sub la Montroagordoj de via biblioteko en via Jellyfin- aŭ Emby-servilo.';

  @override
  String get libraryVisibility => 'Biblioteko Videbleco';

  @override
  String get libraryVisibilityDescription =>
      'Ŝaltu hejmpaĝan videblecon per biblioteko. Rekomencu Moonfin por ke ŝanĝoj efektiviĝu.';

  @override
  String get showInNavigation => 'Montru en navigado';

  @override
  String get showInLatestMedia => 'Montru en plej novaj amaskomunikiloj';

  @override
  String get libraryOrder => 'Ordigo de bibliotekoj';

  @override
  String get libraryOrderSubtitle => 'Elektu la ordon de viaj bibliotekoj';

  @override
  String get libraryOrderDescription =>
      'Viaj bibliotekoj aperas en ĉi tiu ordo en Miaj medioj, en la vicoj de ĵus aldonitaj kaj en la navigbreto. La ordo estas konservita en via servila konto, do ankaŭ aliaj aplikaĵoj, en kiuj vi ensalutas, uzas ĝin.';

  @override
  String get libraryOrderTvHint =>
      'Premu maldekstren aŭ dekstren por movi la emfazitan bibliotekon.';

  @override
  String get libraryOrderSaveFailed =>
      'Ne eblis konservi la ordon de bibliotekoj';

  @override
  String get sourceLibraries => 'Fontaj Bibliotekoj';

  @override
  String get sourceCollections => 'Fontaj Kolektoj';

  @override
  String get excludedGenres => 'Ekskluditaj Ĝenroj';

  @override
  String get selectAll => 'Elektu Ĉiujn';

  @override
  String itemsSelected(int count) {
    return '$count elektita';
  }

  @override
  String get mediaBar => 'Media Trinkejo';

  @override
  String get mediaSources => 'Media Fontoj';

  @override
  String get behavior => 'Konduto';

  @override
  String get seconds => 'sekundoj';

  @override
  String get mediaBarMode => 'Media Bar Stilo';

  @override
  String get mediaBarModeDescription =>
      'Elektu inter diversaj stiloj de amaskomunikila breto, aŭ malŝaltu la amaskomunikilan breton';

  @override
  String get peekHomeRows => 'Antaŭrigardo de hejmvicoj';

  @override
  String get peekHomeRowsDescription =>
      'Montru la supran duonon de la unua vico ĉe la malsupro de la mediobreto';

  @override
  String get mediaBarModeMoonfin => 'Moonfin';

  @override
  String get mediaBarModeMakd => 'MakD';

  @override
  String get mediaBarModeOff => 'Malŝaltita';

  @override
  String get mediaBarModeBookshelf => 'Librobretaro';

  @override
  String get mediaBarModeGallery => 'Galerio';

  @override
  String get mediaBarModeBanner => 'Standardo';

  @override
  String get mediaBarModeAya => 'Aya';

  @override
  String get enableMediaBar => 'Ebligu Media Bar';

  @override
  String get showFeaturedContentSlideshow =>
      'Montru elstaran enhavo-bildaron hejme';

  @override
  String get contentType => 'Enhavo Tipo';

  @override
  String get mediaBarSourceType => 'Fonto';

  @override
  String get mediaBarSourceRandom => 'Hazarda';

  @override
  String get mediaBarSortOrder => 'Ordigo';

  @override
  String get mediaBarSortOrderDescription =>
      'Ordo, laŭ kiu la elektitaj lumbildoj de la mediobreto estas montrataj';

  @override
  String get mediaBarSortDefault => 'Fonta defaŭlto';

  @override
  String get mediaBarSortRandom => 'Hazarda';

  @override
  String get mediaBarSortDateAddedNewest => 'Aldondato (plej novaj unue)';

  @override
  String get mediaBarSortDateAddedOldest => 'Aldondato (plej malnovaj unue)';

  @override
  String get mediaBarSortReleaseDateNewest => 'Eldondato (plej novaj unue)';

  @override
  String get mediaBarSortReleaseDateOldest => 'Eldondato (plej malnovaj unue)';

  @override
  String get mediaBarNewReleaseBanner => 'Rubando pri novaj eldonoj';

  @override
  String get mediaBarNewReleaseDaysDescription =>
      'Kiom longe post elsendo de epizodo ĝi ankoraŭ kalkuliĝas kiel nova.';

  @override
  String get mediaBarNewSeries => 'Nova serio';

  @override
  String get mediaBarNewSeason => 'Nova sezono';

  @override
  String get mediaBarNewEpisode => 'Nova epizodo';

  @override
  String get mediaBarNewEpisodes => 'Novaj epizodoj';

  @override
  String get mediaBarNewMovie => 'Nova filmo';

  @override
  String get mediaBarNewReleasesSection => 'Novaj eldonoj';

  @override
  String get mediaBarSourceNewReleasesAll => 'Novaj eldonoj';

  @override
  String get mediaBarNewReleaseBannerAllDescription =>
      'Marku novajn seriojn, sezonojn, epizodojn kaj filmojn.';

  @override
  String get mediaBarNewReleaseKinds => 'Etikedoj';

  @override
  String get mediaBarNewEpisodeDays => 'Periodo por nova epizodo';

  @override
  String get mediaBarNewMovieDays => 'Periodo por nova filmo';

  @override
  String get mediaBarNewMovieDaysDescription =>
      'Kiom longe filmo restas nova post sia eldono. Kinejaj filmoj ofte atingas servilojn iom post la eldono, do agordu pli longan periodon ol por epizodoj.';

  @override
  String get mediaBarNewMovieDetail => 'Montru sloganon';

  @override
  String get mediaBarNewMovieDetailDescription =>
      'Sub «Nova filmo», montru la sloganon de la filmo. Se mankas slogano, la etikedo restas sola.';

  @override
  String get mediaBarFollowedFirst => 'Sekvataj serioj unue';

  @override
  String get mediaBarFollowedFirstDescription =>
      'Serioj, kiujn vi komencis aŭ markis kiel ŝatatajn, aperas unue.';

  @override
  String get moviesAndTvShows => 'Filmoj kaj Televidprogramoj';

  @override
  String get moviesOnly => 'Nur Filmoj';

  @override
  String get tvShowsOnly => 'Nur Televidprogramoj';

  @override
  String get itemCount => 'Item Nombro';

  @override
  String get noneSelected => 'Neniu elektita';

  @override
  String get noneExcluded => 'Neniu ekskludita';

  @override
  String get autoAdvance => 'Aŭtomata Antaŭeniĝo';

  @override
  String get autoAdvanceSlides => 'Aŭtomate antaŭeniru al la sekva glitado';

  @override
  String get autoAdvanceInterval => 'Aŭtomata Antaŭa Intervalo';

  @override
  String get trailerPreview => 'Antaŭrigardo';

  @override
  String get autoPlayTrailers =>
      'Aŭtomate ludu antaŭfilmojn en la amaskomunikila trinkejo post 3 sekundoj';

  @override
  String get trailerAudio => 'Aŭdio de antaŭfilmoj';

  @override
  String get enableTrailerAudio =>
      'Ebligi aŭdion por antaŭfilmoj en la aŭdvida breto';

  @override
  String get trailerVolume => 'Laŭteco de antaŭfilmoj';

  @override
  String get trailerVolumeDescription =>
      'Kiom laŭte ludiĝas antaŭfilmoj en la enhavbreto';

  @override
  String get trailerCaptions => 'Subtitoloj de antaŭfilmoj';

  @override
  String get trailerCaptionsDescription =>
      'Montru subtitolojn en antaŭfilmoj de YouTube';

  @override
  String get episodePreview => 'Epizoda Antaŭrigardo';

  @override
  String get mediaPreview => 'Amaskomunikilaro Antaŭrigardo';

  @override
  String get episodePreviewDescription =>
      'Ludu 30-sekundan enlinian antaŭrigardon sur fokusitaj, ŝvebitaj aŭ longe premitaj kartoj';

  @override
  String get mediaPreviewDescription =>
      'Ludu 30-sekundan enlinian antaŭrigardon sur fokusitaj, ŝvebitaj aŭ longe premitaj kartoj';

  @override
  String get previewAudio => 'Antaŭrigardu Aŭdio';

  @override
  String get enablePreviewAudio =>
      'Ebligu aŭdion por antaŭprezentoj de antaŭfilmoj kaj epizodoj';

  @override
  String get previewVolume => 'Laŭteco de antaŭrigardo';

  @override
  String get previewVolumeDescription =>
      'Kiom laŭte ludiĝas antaŭrigardoj sur kartoj';

  @override
  String get latestMedia => 'Plej novaj Amaskomunikiloj';

  @override
  String get recentlyReleased => 'Lastatempe Liberigita';

  @override
  String get recentlyReleasedSeriesType =>
      'Ordigo de lastatempe aperintaj serioj';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Ordigu la hejmajn vicojn de lastatempe aperintaj serioj laŭ elsendodato de la serio, plej nova sezono aŭ plej nova epizodo';

  @override
  String get myMedia => 'Mia Amaskomunikilaro';

  @override
  String get myMediaSmall => 'Mia Amaskomunikilaro (Malgranda)';

  @override
  String get continueWatching => 'Daŭre Rigardi';

  @override
  String get resumeAudio => 'Rekomencu Aŭdion';

  @override
  String get resumeBooks => 'Resume Libroj';

  @override
  String get activeRecordings => 'Aktivaj Registradoj';

  @override
  String get playlists => 'Ludlistoj';

  @override
  String get liveTV => 'Viva televido';

  @override
  String get favoriteChannels => 'Plej ŝatataj kanaloj';

  @override
  String get resetToDefaults => 'Restarigi al defaŭltoj';

  @override
  String get homeRowPosterSize => 'Hejma Vico Afiŝo Grandeco';

  @override
  String get configureImageTypeForEachRow =>
      'Agordu bildspecon por ĉiu ebligita hejma vico';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'Kunfandi Daŭrigu Rigardadon kaj Sekvantan';

  @override
  String get combineBothRows =>
      'Kombinu ambaŭ vicojn en ununuran hejman sekcion';

  @override
  String get continueWatchingDefaultAction => 'Defaŭlta ago';

  @override
  String get continueWatchingDefaultActionDescription =>
      'Kion faras elekto de ero el Daŭrigi rigardadon aŭ Sekve';

  @override
  String get goToDetailsScreen => 'Iru al detaloj';

  @override
  String get playImmediately => 'Ludu tuj';

  @override
  String get nextUpMaxDays => 'Maksimumaj tagoj en Sekve';

  @override
  String get nextUpMaxDaysDescription =>
      'Kiom longe serio restas en Sekve post kiam vi laste rigardis ĝin';

  @override
  String daysValue(int days) {
    return '$days tagoj';
  }

  @override
  String get fullScreenRows => 'Etenditaj hejmaj vicoj';

  @override
  String get fullScreenRowsDescription =>
      'Limigi hejmajn vicojn al 1 vico po ekrano';

  @override
  String get homeRowsPadding => 'Spaco de vicoj';

  @override
  String get homeRowsPaddingDescription =>
      'Agordu la spacon inter hejmaj vicoj';

  @override
  String get homeRowsPaddingClassic => 'Spaco de klasikaj vicoj';

  @override
  String get homeRowsPaddingModern => 'Spaco de modernaj vicoj';

  @override
  String get homeRowsGenresAndStudios => 'Ĝenroj kaj studioj';

  @override
  String get homeRowsExternalLists => 'Eksteraj listoj';

  @override
  String get homeRowsStreamingServices => 'Elsendfluaj servoj';

  @override
  String get perRowSettings => 'Agordoj por vico';

  @override
  String get autoLogin => 'Aŭtomata Ensaluto';

  @override
  String get lastUser => 'Lasta Uzanto';

  @override
  String get currentUser => 'Nuna uzanto';

  @override
  String get alwaysAuthenticate => 'Ĉiam Aŭtentikigi';

  @override
  String get requirePasswordWithToken =>
      'Postulu pasvorton eĉ kun stokita ĵetono';

  @override
  String get confirmExit => 'Konfirmu Eliron';

  @override
  String get showConfirmationBeforeExiting => 'Montru konfirmon antaŭ ol eliri';

  @override
  String get blockContentWithRatings => 'Bloki enhavon kun la sekvaj taksoj:';

  @override
  String get noContentRatingsFound =>
      'Neniuj enhavtaksoj ankoraŭ estis trovitaj sur ĉi tiu servilo.';

  @override
  String get couldNotLoadServerRatings =>
      'Ne eblis ŝargi servilojn. Montrante nur konservitajn taksojn.';

  @override
  String get couldNotRefreshRatings =>
      'Ne eblis refreŝigi taksojn de servilo. Montrante konservitajn taksojn.';

  @override
  String get enablePinCode => 'Ebligu PIN-kodon';

  @override
  String get pinSynced => 'PIN sinkronigita';

  @override
  String get pinResetFailed =>
      'Ne eblis forigi la PIN-kodon en la servilo. Se ĝi ankoraŭ estas agordita, petu administranton de la servilo forigi ĝin.';

  @override
  String get requirePinToAccess => 'Postuli PIN por aliri vian konton';

  @override
  String get changePin => 'Ŝanĝu PIN';

  @override
  String get setNewPinCode => 'Agordu novan PIN-kodon';

  @override
  String get removePin => 'Forigi PIN';

  @override
  String get removePinProtection => 'Forigu PIN-kodan protekton';

  @override
  String get screensaver => 'Ekranŝirmilo';

  @override
  String get inAppScreensaver => 'En-apa Ekranŝirmilo';

  @override
  String get enableBuiltInScreensaver =>
      'Ebligu la enkonstruitan ekranŝirmilon';

  @override
  String get mode => 'Reĝimo';

  @override
  String get libraryArt => 'Biblioteko Arto';

  @override
  String get logo => 'Emblemo';

  @override
  String get clock => 'Horloĝo';

  @override
  String get timeout => 'Tempolimo';

  @override
  String minutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get dimmingLevel => 'Malfortiga Nivelo';

  @override
  String get screensaverDuringAudio => 'Montri dum muziko kaj aŭdlibroj';

  @override
  String get screensaverDuringAudioDescription =>
      'Permesi, ke la ekrankurteno ekfunkciu dum aŭdio ludas, por ke la kovrilbildo ne restu ekrane dum horoj.';

  @override
  String get sleepAfterIdle => 'Lasi la televidilon endormiĝi post';

  @override
  String get sleepAfterIdleDescriptionAndroid =>
      'Fermi Moonfin post tiom da tempo sen butonpremo, por ke la propraj ekrankurteno kaj dormtempilo de via televidilo transprenu. Ĉio paŭzita estas unue haltigita, por ke ĝi konservu sian daŭrigpunkton.';

  @override
  String get sleepAfterIdleDescriptionAppleTv =>
      'Post tiom da tempo sen butonpremo, redonu la ekranon al la propra ekrankurteno kaj dormreĝimo de via Apple TV. Moonfin restas malfermita, do vi daŭrigas ĝuste tie, kie vi haltis.';

  @override
  String get maxAgeRating => 'Maksimuma Aĝa Taksado';

  @override
  String get any => 'Ajna';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'Postula Aĝa Taksado';

  @override
  String get onlyShowRatedContent => 'Montru nur taksitan enhavon';

  @override
  String get displayClockDuringScreensaver => 'Montru horloĝon dum ekranŝparo';

  @override
  String get clockModeStatic => 'Statika';

  @override
  String get clockModeBouncing => 'Resaltanta';

  @override
  String get screensaverGeneralSettings => 'Ĝeneralaj Agordoj';

  @override
  String get screensaverVisualComponents => 'Vidaj komponantoj';

  @override
  String get screensaverLibraryContent => 'Enhavo de biblioteko';

  @override
  String get screensaverBackdrop => 'Fono';

  @override
  String get screensaverBackdropBlack => 'Nigra';

  @override
  String get screensaverBackdropMoonfin => 'Moonfin';

  @override
  String get screensaverBackdropCalm => 'Trankvila';

  @override
  String get screensaverBackdropNeonPulse => 'Neona Pulso';

  @override
  String get screensaverBackdropAurora => 'Aŭroro';

  @override
  String get screensaverAdditionalComponent => 'Aldona komponanto';

  @override
  String get screensaverComponentMoonfinLogo => 'Emblemo de Moonfin';

  @override
  String get screensaverComponentRunner => 'Kuranto';

  @override
  String get screensaverComponentMovement => 'Movado de komponanto';

  @override
  String get screensaverComponentPosition => 'Pozicio de komponanto';

  @override
  String get screensaverComponentSize => 'Grandeco de komponanto';

  @override
  String get screensaverSourceLibrariesDefault => 'Ĉiuj (defaŭlto)';

  @override
  String get rottenTomatoesCritics => 'Putraj Tomatoj (kritikistoj)';

  @override
  String get rottenTomatoesAudience => 'Putraj Tomatoj (spektantaro)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'Metakrita';

  @override
  String get metacriticUser => 'Metakrita (uzanto)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'Leterkestod';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'AniList';

  @override
  String get communityRating => 'Komunuma Takso';

  @override
  String get ratings => 'Taksoj';

  @override
  String get additionalRatings => 'Pliaj Taksoj';

  @override
  String get mdblistWatchingNow => 'Rigardataj ĉe MDBList';

  @override
  String watchingNowWatchersCount(int count) {
    return '$count rigardas';
  }

  @override
  String watchingNowLiveSummary(String users, String movies, String shows) {
    return '$users rigardas nun · $movies filmoj · $shows serioj';
  }

  @override
  String watchingNowLiveSummaryToday(
    String users,
    String movies,
    String shows,
  ) {
    return '$users rigardis hodiaŭ · $movies filmoj · $shows serioj';
  }

  @override
  String get showMdbListAndTmdbRatings => 'Montru MDBList kaj TMDB-taksojn';

  @override
  String get ratingLabels => 'Taksaj Etikedoj';

  @override
  String get showLabelsNextToIcons => 'Montru etikedojn apud taksaj ikonoj';

  @override
  String get ratingBadges => 'Taksaj Insignoj';

  @override
  String get showDecorativeBadges =>
      'Montru dekoraciajn insignojn malantaŭ taksoj';

  @override
  String get episodeRatings => 'Epizodaj Taksoj';

  @override
  String get showRatingsOnEpisodes => 'Montru taksojn pri individuaj epizodoj';

  @override
  String get ratingSources => 'Taksaj Fontoj';

  @override
  String get ratingSourcesDescription =>
      'Ebligu kaj reordigu la taksofontojn montritajn tra la aplikaĵo';

  @override
  String get pluginDetected => 'Kromaĵo Detektita';

  @override
  String get pluginNotDetected => 'Kromaĵo Ne Detektita';

  @override
  String get pluginNotDetectedDescription =>
      'Servila kromaĵo ne estas nuntempe detektita. Lokaj agordoj ankoraŭ uzas siajn konservitajn valorojn aŭ enkonstruitajn defaŭltojn.';

  @override
  String get moonbaseAddress => 'Adreso de Moonbase';

  @override
  String get pluginConnected => 'Konektita';

  @override
  String pluginConnectedVersion(String version) {
    return 'Konektita, versio $version';
  }

  @override
  String get pluginSyncOn => 'Sinkronigo ŝaltita';

  @override
  String get pluginSyncOff => 'Sinkronigo malŝaltita';

  @override
  String get syncProfileDescription =>
      'Ĉi tiu aparato sinkroniĝas kun la profilo, kiun vi elektas, ĝis vi elektas alian.';

  @override
  String get profileAppliesEverywhere => 'Aplikiĝas ĉie';

  @override
  String get profileOverridesGlobal => 'Superregas ĝeneralajn agordojn';

  @override
  String get profileThisDevice => 'Ĉi tiu aparato';

  @override
  String get profileLoad => 'Ŝargu';

  @override
  String get profileLoadSubtitle => 'De servilo al ĉi tiu aparato';

  @override
  String get profileSaveSubtitle => 'Ĉi tiu aparato al servilo';

  @override
  String resetNamedProfile(String profile) {
    return 'Restarigu profilon $profile';
  }

  @override
  String get recentRequests => 'Lastatempaj Petoj';

  @override
  String get recentlyAdded => 'Lastatempe Aldonita';

  @override
  String get trending => 'Tendenco';

  @override
  String get popularMovies => 'Popularaj Filmoj';

  @override
  String get movieGenres => 'Filmaj Ĝenroj';

  @override
  String get upcomingMovies => 'Venontaj Filmoj';

  @override
  String get studios => 'Studioj';

  @override
  String get popularSeries => 'Populara Serio';

  @override
  String get seriesGenres => 'Serio Ĝenroj';

  @override
  String get upcomingSeries => 'Venonta Serio';

  @override
  String get networks => 'Retoj';

  @override
  String get tags => 'Etikedoj';

  @override
  String get genresAndTags => 'Ĝenroj kaj etikedoj';

  @override
  String get seerrDiscoveryRows => 'Malkovraj vicoj de Seerr';

  @override
  String get seerrDiscoverSliders => 'Glitvicoj de malkovro en Seerr';

  @override
  String get yourWatchlist => 'Via rigardlisto';

  @override
  String get resetRowsToDefaults => 'Restarigu vicojn al defaŭltoj';

  @override
  String get enableSeerr => 'Ebligu Seerr';

  @override
  String get showSeerrInNavigation =>
      'Montru Seerr en navigado (postulas servilan kromprogramon)';

  @override
  String get seerrUnavailable =>
      'Nehavebla ĉar servila kromaĵo Seerr-subteno estas malŝaltita.';

  @override
  String get nsfwFilter => 'NSFW Filtrilo';

  @override
  String get hideAdultContent => 'Kaŝi plenkreskan enhavon en rezultoj';

  @override
  String get showMissingCollectionItems => 'Montru mankantajn erojn de kolekto';

  @override
  String get showMissingCollectionItemsDesc =>
      'Inkluzivi mankantajn erojn en paĝoj de kolektoj';

  @override
  String get showSeerrAvailabilityBadges =>
      'Montru insignojn de disponebleco en Seerr';

  @override
  String get showSeerrAvailabilityBadgesDescription =>
      'Montru la staton de Seerr sur afiŝoj kaj sezonoj tra la aplikaĵo';

  @override
  String get seerrBadgeStyle => 'Stilo de insigno';

  @override
  String get seerrBadgeStyleDescription =>
      'Insigno metas la punkton de Seerr en angulon. Rubando montras la staton trans la supro de la afiŝo.';

  @override
  String get seerrBadgeStyleBadge => 'Insigno';

  @override
  String get seerrNotificationsSection => 'Sciigoj';

  @override
  String get seerrNotifyNewRequestsTitle => 'Sciigoj pri novaj petoj';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'Averti min kiam iu sendas peton';

  @override
  String get seerrNotifyLibraryAddedTitle => 'Ĝisdatigoj pri petoj';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'Aprobita, malaprobita kaj aldonita al via biblioteko';

  @override
  String get seerrNotifyIssuesTitle => 'Ĝisdatigoj pri problemoj';

  @override
  String get seerrNotifyIssuesSubtitle =>
      'Novaj problemoj, respondoj kaj solvoj';

  @override
  String get seerrNotifyNewMediaTitle => 'Nova enhavo aldonita';

  @override
  String get seerrNotifyNewMediaSubtitle =>
      'Ĉio nova aldonita al la servila biblioteko';

  @override
  String get seerrTestNotification => 'Sendu testan sciigon';

  @override
  String get seerrTestNotificationDesc =>
      'Kontrolu la liveradon de enapaj kaj fonaj puŝsciigoj';

  @override
  String seerrTestNotificationSentBody(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString aparatoj',
      one: '1 aparato',
    );
    return 'Sendita al $_temp0.';
  }

  @override
  String get seerrTestNotificationPushDisabled =>
      'Enapa sciigo sendita. Puŝsciigoj de la servilo ne estas ebligitaj.';

  @override
  String get seerrTestNotificationFailed => 'Malsukcesis sendi testan sciigon';

  @override
  String get seerrPushServerStatus => 'Servilaj puŝsciigoj';

  @override
  String get seerrPushDeviceStatus => 'Aparataj puŝsciigoj';

  @override
  String get seerrPushDeviceRegistered => 'Registrita';

  @override
  String get seerrPushDeviceNotRegistered => 'Ne registrita';

  @override
  String get notificationsTitle => 'Sciigoj';

  @override
  String get notificationsSettingsSubtitle =>
      'Sciigoj de via servilo, silentaj horoj kaj historio';

  @override
  String get notificationsSeerrLink =>
      'Elektu, kiujn sciigojn pri petoj, problemoj kaj biblioteko vi ricevas';

  @override
  String get notificationsLibrarySection => 'Biblioteko';

  @override
  String get notificationsNewEpisodes => 'Novaj epizodoj';

  @override
  String get notificationsNewEpisodesDescription =>
      'Filmoj ĉiam sciigas. Serioj, kiujn vi rigardas, estas tiuj, kiujn vi markis kiel ŝatatajn aŭ komencis.';

  @override
  String get notificationsNewEpisodesAll => 'Ĉiuj serioj';

  @override
  String get notificationsNewEpisodesWatching =>
      'Nur serioj, kiujn mi rigardas';

  @override
  String get notificationsRecordings => 'Registraĵoj';

  @override
  String get notificationsRecordingsSubtitle =>
      'Kiam planita registrado finiĝas aŭ malsukcesas';

  @override
  String get notificationsOtherSection => 'Aliaj';

  @override
  String get quietHours => 'Silentaj horoj';

  @override
  String get quietHoursSubtitle =>
      'Retenu telefonajn sciigojn kaj sendu unu resumon, kiam ili finiĝas';

  @override
  String get quietHoursStart => 'Komenciĝas';

  @override
  String get quietHoursEnd => 'Finiĝas';

  @override
  String get notificationHistory => 'Historio de sciigoj';

  @override
  String notificationHistoryUnread(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString nelegitaj',
      one: '1 nelegita',
      zero: 'Nenio nelegita',
    );
    return '$_temp0';
  }

  @override
  String get notificationHistoryEmpty => 'Ankoraŭ neniuj sciigoj';

  @override
  String testNotificationSent(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString aparatoj',
      one: '1 aparato',
    );
    return 'Sendita al $_temp0.';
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
          '$countString aparatoj ne plu estas registritaj kaj estis forigitaj.',
      one: '1 aparato ne plu estas registrita kaj estis forigita.',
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
      other: '$countString aparatoj ne estis atingeblaj.',
      one: '1 aparato ne estis atingebla.',
    );
    return '$_temp0';
  }

  @override
  String get testNotificationNoDevices =>
      'Enapa sciigo sendita. Neniuj aparatoj estas registritaj por puŝsciigoj.';

  @override
  String get notificationChannelGeneral => 'Ĝenerala';

  @override
  String get notificationChannelRequests => 'Novaj petoj';

  @override
  String get notificationChannelRequestUpdates => 'Ĝisdatigoj de petoj';

  @override
  String get notificationChannelIssues => 'Problemoj';

  @override
  String get notificationChannelNewMedia => 'Nova enhavo';

  @override
  String get notificationChannelReminders => 'Memorigiloj';

  @override
  String get notificationChannelMessages => 'Mesaĝoj de servilo';

  @override
  String get notificationChannelWatchParty => 'Komunaj rigardadoj';

  @override
  String get notificationChannelRecordings => 'Registraĵoj';

  @override
  String loggedInAs(String username) {
    return 'Ensalutinta kiel: $username';
  }

  @override
  String get discoverRows => 'Malkovra paĝo de Seerr';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Ebligu vicojn por vidi sur la ĉefpaĝo de Seerr. Trenu por reordigi. Propra ordo sinkroniĝas kun Moonbase.';

  @override
  String get discoverRowsDescription =>
      'Ebligu vicojn por vidi sur la ĉefpaĝo de Seerr. Trenu por reordigi. Propra ordo sinkroniĝas kun Moonbase.';

  @override
  String get enabled => 'Ebligita';

  @override
  String get hidden => 'Kaŝita';

  @override
  String get aboutTitle => 'Pri';

  @override
  String versionValue(String version) {
    return 'Versio $version';
  }

  @override
  String get openSourceLicenses => 'Malfermfontaj Licencoj';

  @override
  String get sourceCode => 'Fontkodo';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'Kontrolu ĝisdatigojn Nun';

  @override
  String get checksLatestDesktopRelease =>
      'Kontrolas la plej novan labortablan eldonon por ĉi tiu platformo';

  @override
  String get youAreUpToDate => 'Vi estas ĝisdatigita.';

  @override
  String get couldNotCheckForUpdates => 'Ne eblis kontroli ĝisdatigojn nun.';

  @override
  String get noCompatibleUpdate =>
      'Neniu kongrua ĝisdatiga pako trovita por ĉi tiu platformo.';

  @override
  String get updateChecksNotSupported =>
      'Ĝisdatigkontroloj ne estas subtenataj sur ĉi tiu platformo.';

  @override
  String get updateNotificationsDisabled =>
      'Ĝisdatigaj sciigoj estas malŝaltitaj.';

  @override
  String get pleaseWaitBeforeChecking =>
      'Bonvolu atendi antaŭ kontroli denove.';

  @override
  String get latestUpdateAlreadyShown =>
      'La lasta ĝisdatigo jam estis montrita.';

  @override
  String get updateAvailable => 'Ĝisdatigo disponebla.';

  @override
  String updateAvailableVersion(String version) {
    return 'Disponebla ĝisdatigo: v$version';
  }

  @override
  String get updateNotifications => 'Ĝisdatigi Sciigojn';

  @override
  String get showWhenUpdatesAvailable => 'Montru kiam ĝisdatigoj disponeblas';

  @override
  String updateAvailableTitle(String version) {
    return 'v$version Disponebla';
  }

  @override
  String get readReleaseNotes => 'Legu Eldonajn Notojn';

  @override
  String get downloadingUpdate => 'Elŝutante ĝisdatigon...';

  @override
  String get updateDownloadFailed =>
      'Elŝuto de ĝisdatigo malsukcesis. Bonvolu provi denove.';

  @override
  String get openReleasesPage => 'Malfermu Paĝon pri Eldonaĵoj';

  @override
  String get navigation => 'Navigado';

  @override
  String get watchedIndicatorsBackdrops => 'Rigardataj indikiloj, fonoj';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'Fokusokoloro, rigardataj indikiloj, fonoj';

  @override
  String get navbarStyleToolbarAppearance =>
      'Navbar stilo, ilobreto butonoj, aspekto';

  @override
  String get featuredContentAppearance => 'Elstara enhavo, aspekto';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'Limo de bildkaŝmemoro';

  @override
  String get clearImageCache => 'Vakigi bildkaŝmemoron';

  @override
  String get imageCacheCleared => 'Bildkaŝmemoro vakigita';

  @override
  String get clear => 'Vakigi';

  @override
  String get browse => 'Foliumi';

  @override
  String get noResults => 'Neniuj rezultoj';

  @override
  String get seerrAvailableStatus => 'Disponebla';

  @override
  String get seerrRequestedStatus => 'Petita';

  @override
  String get seerrDownloading => 'Elŝutante';

  @override
  String seerrDownloadingSize(String done, String total) {
    return 'Elŝutante · $done / $total';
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
    return 'Elŝutante · $percent%';
  }

  @override
  String get seerrImportingStatus => 'Importante';

  @override
  String get seerrWaitingForImport => 'Elŝutita, atendante importon';

  @override
  String get seerrDownloadStalled => 'Stagnanta';

  @override
  String get seerrDownloadFailed => 'Elŝuto malsukcesis';

  @override
  String get seerrImportBlocked => 'Importo blokita';

  @override
  String get seerrNotFoundYet => 'Ankoraŭ ne trovita';

  @override
  String get seerrSearchingIndexers => 'Serĉante indeksilojn';

  @override
  String seerrNotFoundYetSearched(String when) {
    return 'Ankoraŭ ne trovita · serĉita $when';
  }

  @override
  String get seerrNotAvailableYet => 'Ankoraŭ ne disponebla';

  @override
  String seerrAvailableOn(String date) {
    return 'Disponebla: $date';
  }

  @override
  String seerrNextEpisodeOn(String date) {
    return 'Sekva epizodo: $date';
  }

  @override
  String get seerrGetDifferentRelease => 'Akiru alian eldonon';

  @override
  String seerrGetDifferentReleaseConfirm(String service, String release) {
    return '$service forigos la eldonon $release el la elŝutkliento, blokos ĝin, por ke ĝi ne estu denove prenita, kaj serĉos alian eldonon.';
  }

  @override
  String seerrGetDifferentReleaseDone(String service) {
    return 'Forigita. $service serĉas alian eldonon.';
  }

  @override
  String get seerrGetDifferentReleaseFailed => 'Ne eblis forigi la elŝuton';

  @override
  String itemsCount(int count) {
    return '$count Eroj';
  }

  @override
  String get seerrSettings => 'Seerr Agordoj';

  @override
  String get requestMore => 'Petu Pli';

  @override
  String get requestMore4k => 'Petu pli en 4K';

  @override
  String get request => 'Peto';

  @override
  String get request4k => 'Petu 4K';

  @override
  String get requested4k => '4K petita';

  @override
  String get cancelRequest => 'Nuligi Peton';

  @override
  String get cancelRequest4k => 'Nuligu peton pri 4K';

  @override
  String get playInMoonfin => 'Ludu en Moonfin';

  @override
  String get requestedByLabel => 'Petita de';

  @override
  String requestedByName(String name) {
    return 'Petite de $name';
  }

  @override
  String get manageRequests => 'Administru petojn';

  @override
  String get watchlist => 'Rigardlisto';

  @override
  String get onWatchlist => 'En rigardlisto';

  @override
  String get approve => 'Aprobi';

  @override
  String get declineAction => 'Malkresko';

  @override
  String get similar => 'Simile';

  @override
  String get recommendations => 'Rekomendoj';

  @override
  String cancelRequestForTitle(String title) {
    return 'Ĉu nuligi peton por \"$title\"?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return 'Ĉu nuligi $count petojn por \"$title\"?';
  }

  @override
  String get keep => 'Konservu';

  @override
  String get removeRequest => 'Forigu peton';

  @override
  String removeFailedRequestForTitle(String title) {
    return 'Via malsukcesa peto por \"$title\" estos forigita. Vi povas peti ĝin denove poste.';
  }

  @override
  String get removeFailedRequestRefused =>
      'La peto ne estis forigita. Ĝi estis reprovita, aŭ parto de ĝi alvenis.';

  @override
  String removeOthersFailedRequestForTitle(String title, String name) {
    return 'La malsukcesa peto de $name por \"$title\" estos forigita. Tiu povas peti ĝin denove poste.';
  }

  @override
  String get removeFailedRequestError =>
      'Ne eblis forigi la peton. Provu denove.';

  @override
  String get itemNotFoundInLibrary =>
      'Ero ne trovita en via Moonfin-biblioteko';

  @override
  String get errorSearchingLibrary => 'Eraro serĉante bibliotekon';

  @override
  String budgetAmount(String amount) {
    return 'Buĝeto: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'Enspezo: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return 'Petu $type';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Petu en 4K: $type';
  }

  @override
  String get submitRequest => 'Sendu Peton';

  @override
  String get allSeasons => 'Ĉiuj Sezonoj';

  @override
  String get seerrSeriesContinuing =>
      'Serio daŭras · Estontaj sezonoj peteblas';

  @override
  String get seerrSeriesMatchDescription =>
      'Ni ne povis aŭtomate kongruigi ĉi tiun serion. Elektu la ĝustan sube.';

  @override
  String get seerrSeriesNoMatch =>
      'Ni ne trovis kongruaĵon por ĉi tiu serio, do ne eblas peti ĝin.';

  @override
  String get seerrSeriesMatchFailed =>
      'Sonarr ne trovis kongruaĵon por ĉi tiu serio, aŭ ne estis atingebla. Provu denove, aŭ kontrolu la serion en Seerr.';

  @override
  String get advancedOptions => 'Altnivelaj Opcioj';

  @override
  String get noServiceServersConfigured => 'Neniuj servoserviloj agordis';

  @override
  String get server => 'Servilo';

  @override
  String get qualityProfile => 'Kvalita Profilo';

  @override
  String get rootFolder => 'Radika Dosierujo';

  @override
  String get showMore => 'Montri Pli';

  @override
  String get appearances => 'Aperoj';

  @override
  String get crewSection => 'Ŝipano';

  @override
  String get noRequests => 'Neniuj petoj';

  @override
  String get pendingStatus => 'Pritraktata';

  @override
  String get declinedStatus => 'Malakceptis';

  @override
  String get partiallyAvailable => 'Parte Havebla';

  @override
  String get downloadingStatus => 'Elŝutante';

  @override
  String get approvedStatus => 'Aprobita';

  @override
  String get notRequestedStatus => 'Ne Petita';

  @override
  String get blocklistedStatus => 'Bloklistigita';

  @override
  String get deletedStatus => 'Forigita';

  @override
  String get failedStatus => 'Malsukcesis';

  @override
  String get processingStatus => 'Traktante';

  @override
  String modifiedByName(String name) {
    return 'Modifita de $name';
  }

  @override
  String get completedStatus => 'Finita';

  @override
  String get requestErrorDuplicate => 'Ĉi tiu titolo jam estis petita';

  @override
  String get requestErrorQuota => 'Limo de petoj atingita';

  @override
  String get requestErrorBlocklisted => 'Ĉi tiu titolo estas en la bloklisto';

  @override
  String get requestErrorNoSeasons => 'Neniuj sezonoj restas por peti';

  @override
  String get requestErrorPermission =>
      'Vi ne havas permeson fari ĉi tiun peton';

  @override
  String get seerrRequestsTitle => 'Petoj';

  @override
  String get seerrIssuesTitle => 'Problemoj';

  @override
  String get sortNewest => 'Plej novaj';

  @override
  String get sortLastModified => 'Laste modifita';

  @override
  String get noIssues => 'Neniuj problemoj';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return '$remaining el $limit filmpetoj restas';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return '$remaining el $limit sezonpetoj restas';
  }

  @override
  String partOfCollectionName(String name) {
    return 'Parto de $name';
  }

  @override
  String get viewCollection => 'Vidi kolekton';

  @override
  String get requestCollection => 'Peti kolekton';

  @override
  String requestMoviesCount(int count) {
    return 'Peti $count filmojn';
  }

  @override
  String requestingProgress(int current, int total) {
    return 'Petante $current el $total...';
  }

  @override
  String requestedMoviesCount(int count) {
    return 'Petis $count filmojn';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return 'Petis $ok el $total filmoj';
  }

  @override
  String get reportIssue => 'Raporti problemon';

  @override
  String get issueTypeVideo => 'Video';

  @override
  String get issueTypeAudio => 'Aŭdio';

  @override
  String get issueTypeMetadata => 'Detaloj aŭ artaĵoj';

  @override
  String get issueTypeVersion => 'Malĝusta versio aŭ eldono';

  @override
  String get issueDetailsOptional => 'Detaloj (nedevige)';

  @override
  String get issueDetailsRequiredHint =>
      'Priskribu la problemon por raporti ĝin sub Alia.';

  @override
  String issueDetailsTooLong(int max) {
    return 'Uzu $max signojn aŭ malpli.';
  }

  @override
  String get issueReportPrivate =>
      'Nur vi kaj la administrantoj povas vidi vian raporton.';

  @override
  String get issueReportSharedWithTracker =>
      'Nur vi kaj la administrantoj povas vidi vian raporton en Silo. Ĝi ankaŭ estas sendata, kun via nomo, al la problemospurilo uzata de la administrantoj.';

  @override
  String get issueReported => 'Problemo raportita';

  @override
  String get issueStatusDismissed => 'Malakceptita';

  @override
  String issueReportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count raportoj',
      one: '1 raporto',
    );
    return '$_temp0';
  }

  @override
  String reportedByNameAndOthers(String name, int count) {
    return 'Raportita de $name kaj ankoraŭ $count';
  }

  @override
  String get issueCommentSharedWithTracker =>
      'Komentoj ankaŭ estas sendataj al la problemospurilo uzata de la administrantoj de via servilo.';

  @override
  String get withdrawIssueAction => 'Retiru problemon';

  @override
  String get withdrawIssueConfirm =>
      'Ĉu retiri ĉi tiun problemon? Via raporto kaj komentoj estos forigitaj.';

  @override
  String get deleteSiloIssueConfirm =>
      'Ĉu forigi ĉi tiun problemon? Ĝiaj raportoj kaj templinio estos forigitaj. Ĉiu kopio en la problemspurilo restos.';

  @override
  String get issueReportDisabled =>
      'Problemraportado estas malŝaltita en ĉi tiu servilo.';

  @override
  String get issueReportUnavailable =>
      'Ĉi tiu titolo ne plu estas disponebla por vi.';

  @override
  String get issueReportQuota =>
      'Vi havas tro da malfermitaj problemoj. Vi povos raporti pliajn, kiam kelkaj estos solvitaj.';

  @override
  String get issueReportLater =>
      'Vi ne povas raporti pliajn problemojn nun. Provu denove poste.';

  @override
  String get issueReportFailed =>
      'Ne eblis raporti ĉi tiun problemon. Provu denove.';

  @override
  String get issueActionFailed =>
      'Ne eblis ĝisdatigi ĉi tiun problemon. Provu denove.';

  @override
  String get whatsWrong => 'Kio malas?';

  @override
  String get allEpisodes => 'Ĉiuj epizodoj';

  @override
  String get episode => 'Epizodo';

  @override
  String get openStatus => 'Malfermita';

  @override
  String get resolvedStatus => 'Solvita';

  @override
  String get resolveAction => 'Solvi';

  @override
  String get reopenAction => 'Remalfermi';

  @override
  String reportedByName(String name) {
    return 'Raportita de $name';
  }

  @override
  String commentsCount(int count) {
    return '$count komentoj';
  }

  @override
  String get addComment => 'Aldoni komenton';

  @override
  String get deleteIssueConfirm => 'Ĉu forigi ĉi tiun problemon?';

  @override
  String get submitReport => 'Sendi raporton';

  @override
  String get tmdbScore => 'TMDB-Poentaro';

  @override
  String get releaseDateLabel => 'Eldondato';

  @override
  String get firstAirDateLabel => 'Unua Aera Dato';

  @override
  String get revenueLabel => 'Enspezo';

  @override
  String get runtimeLabel => 'Daŭro';

  @override
  String get budgetLabel => 'Buĝeto';

  @override
  String get originalLanguageLabel => 'Originala Lingvo';

  @override
  String get seasonsLabel => 'Sezonoj';

  @override
  String get episodesLabel => 'Epizodoj';

  @override
  String get access => 'Aliro';

  @override
  String get add => 'Aldoni';

  @override
  String get address => 'Adreso';

  @override
  String get analytics => 'Analitiko';

  @override
  String get catalog => 'Katalogo';

  @override
  String get content => 'Enhavo';

  @override
  String get copy => 'Kopiu';

  @override
  String get create => 'Krei';

  @override
  String get disable => 'Malebligu';

  @override
  String get done => 'Farita';

  @override
  String get edit => 'Redakti';

  @override
  String get encoding => 'Kodigado';

  @override
  String get error => 'Eraro';

  @override
  String get forward => 'Antaŭen';

  @override
  String get general => 'Ĝenerala';

  @override
  String get go => 'Iru';

  @override
  String get install => 'Instali';

  @override
  String get installed => 'Instalita';

  @override
  String get interval => 'Intervalo';

  @override
  String get name => 'Nomo';

  @override
  String get networking => 'Retoj';

  @override
  String get next => 'Sekva';

  @override
  String get path => 'Vojo';

  @override
  String get paused => 'Paŭzita';

  @override
  String get permissions => 'Permesoj';

  @override
  String get processing => 'Prilaborado';

  @override
  String get profile => 'Profilo';

  @override
  String get provider => 'Provizanto';

  @override
  String get refresh => 'Refreŝigi';

  @override
  String get remote => 'Teleregilo';

  @override
  String get rename => 'Alinomi';

  @override
  String get revoke => 'Revoki';

  @override
  String get role => 'Rolo';

  @override
  String get root => 'Radiko';

  @override
  String get run => 'Kuru';

  @override
  String get search => 'Serĉi';

  @override
  String get select => 'Elektu';

  @override
  String get send => 'Sendu';

  @override
  String get sessions => 'Sesioj';

  @override
  String get set => 'Agordu';

  @override
  String get status => 'Statuso';

  @override
  String get stop => 'Haltigi';

  @override
  String get streaming => 'Elsendfluado';

  @override
  String get time => 'Tempo';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'Malinstali';

  @override
  String get up => 'Supren';

  @override
  String get update => 'Ĝisdatigo';

  @override
  String get upload => 'Alŝutu';

  @override
  String get unmute => 'Malŝaltu';

  @override
  String get mute => 'Silentigi';

  @override
  String get branding => 'Markado';

  @override
  String get adminDrawerDashboard => 'Panelo';

  @override
  String get adminDrawerAnalytics => 'Analitiko';

  @override
  String get adminDrawerSettings => 'Agordoj';

  @override
  String get adminDrawerBranding => 'Markado';

  @override
  String get adminDrawerUsers => 'Uzantoj';

  @override
  String get adminDrawerLibraries => 'Bibliotekoj';

  @override
  String get adminDrawerDisplay => 'Montro';

  @override
  String get adminDrawerMetadata => 'Metadatumoj';

  @override
  String get adminDrawerNfo => 'NFO-agordoj';

  @override
  String get adminDrawerTranscoding => 'Transkodigo';

  @override
  String get adminDrawerResume => 'Daŭrigi';

  @override
  String get adminDrawerStreaming => 'Elsendfluado';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'Aparatoj';

  @override
  String get adminDrawerActivity => 'Aktiveco';

  @override
  String get adminDrawerNetworking => 'Retoj';

  @override
  String get adminDrawerApiKeys => 'API-Ŝlosiloj';

  @override
  String get adminDrawerBackups => 'Rezervoj';

  @override
  String get adminDrawerLogs => 'Ŝtipoj';

  @override
  String get adminDrawerScheduledTasks => 'Planitaj Taskoj';

  @override
  String get adminDrawerPlugins => 'Kromaĵoj';

  @override
  String get adminDrawerRepositories => 'Deponejoj';

  @override
  String get adminDrawerLiveTv => 'Viva televido';

  @override
  String get adminExitTooltip => 'Eliru Admin';

  @override
  String get adminPremiereNoteLiveTv =>
      'Rekta televido bezonas Emby Premiere. Sen ĝi la servilo nek importas kanalojn, nek registras ion ajn.';

  @override
  String get adminPremiereNoteBackups =>
      'Backup & Restore bezonas Emby Premiere post la fino de sia prova periodo.';

  @override
  String get adminGeneralRunAtStartup => 'Rulu la servilon ĉe starto';

  @override
  String get adminGeneralLaunchWebApp =>
      'Malfermu la retapon en retumilo, kiam la servilo startas';

  @override
  String get adminGeneralBannerText =>
      'Teksto de la rubando en la hejma ekrano';

  @override
  String get adminGeneralBannerTextHelp =>
      'Montrata al ĉiu uzanto en ties hejma ekrano';

  @override
  String get adminGeneralSectionMaintenance => 'Bontena reĝimo';

  @override
  String get adminGeneralMaintenanceMode =>
      'Metu la servilon en bontenan reĝimon';

  @override
  String get adminGeneralMaintenanceModeHelp =>
      'Uzantoj vidas nur la bontenan mesaĝon.';

  @override
  String get adminGeneralMaintenanceMessage => 'Bontena mesaĝo';

  @override
  String get adminGeneralMaintenanceMessageHelp =>
      'Lasu ĝin malplena por ĝenerala mesaĝo en la lingvo de ĉiu uzanto.';

  @override
  String get adminGeneralSectionUpdates => 'Aŭtomataj ĝisdatigoj';

  @override
  String get adminGeneralAutoUpdate => 'Ĝisdatigu la servilon aŭtomate';

  @override
  String get adminGeneralAutoRestart =>
      'Rekomencu aŭtomate por apliki ĝisdatigojn';

  @override
  String get adminGeneralAutoRestartHelp =>
      'La servilo rekomenciĝas nur dum neniu uzanto estas aktiva.';

  @override
  String adminTaskTriggerSystemEvent(String event) {
    return 'Post sistema evento ($event)';
  }

  @override
  String get adminPluginNeedsPremiere =>
      'Bezonas Emby Premiere post 14-taga senpaga prova periodo';

  @override
  String get adminEmbyBackupsHelp =>
      'Emby faras sekurkopiojn per sia kromaĵo Backup & Restore.';

  @override
  String get adminEmbyBackupsNoPlugin =>
      'La kromaĵo Backup & Restore ne estas instalita. Instalu ĝin el la katalogo de kromaĵoj por sekurkopii ĉi tiun servilon.';

  @override
  String get adminEmbyBackupNow => 'Sekurkopiu nun';

  @override
  String get adminEmbyFullBackup => 'Plena sekurkopio';

  @override
  String get adminEmbyLightBackups => 'Datumbazaj sekurkopioj';

  @override
  String adminEmbyBackupServerVersion(String version) {
    return 'Emby $version';
  }

  @override
  String adminEmbyRestoreConfirm(String name) {
    return 'Ĉu restarigi la sekurkopion $name? Tio anstataŭigas la bibliotekojn, agordojn, uzantojn kaj pasvortojn de ĉi tiu servilo, kaj la servilo malŝaltiĝas post la fino. Eble vi devos mem startigi ĝin denove.';
  }

  @override
  String get adminEmbyRestoreServerId =>
      'Restarigu la identigilon de la servilo';

  @override
  String get adminEmbyRestoreServerIdHelp =>
      'Malŝaltu ĉi tion, kiam vi restarigas la saman sekurkopion en pli ol unu servilon.';

  @override
  String get adminEmbyRestoreShuttingDown =>
      'La restarigo finiĝis kaj la servilo malŝaltiĝas. Startigu ĝin denove, se ĝi ne rekomenciĝas mem.';

  @override
  String get adminHiddenRemotely => 'Kaŝu el ensalutaj ekranoj ĉe fora konekto';

  @override
  String get adminHiddenFromUnusedDevices =>
      'Kaŝu el ensalutaj ekranoj en aparatoj, kie tiu neniam ensalutis';

  @override
  String get adminSimultaneousStreamLimitHelp =>
      'Limigas, kiom da videoj ĉi tiu uzanto povas ludi samtempe.';

  @override
  String get adminUnlimited => 'Senlima';

  @override
  String get adminAutoRemoteQuality => 'Aŭtomata fora kvalito (Mbps)';

  @override
  String get adminAutoRemoteQualityHelp =>
      'Uzata fore, kiam la ludilo estas agordita al aŭtomata kvalito. Lasu malplena por detekti ĝin.';

  @override
  String get adminAllowCameraUpload => 'Permesu fotilan alŝuton';

  @override
  String get adminAllowSubtitleDownloading => 'Permesu elŝutadon de subtitoloj';

  @override
  String get adminAllowMediaConversion => 'Permesu konvertadon de plurmedio';

  @override
  String get adminAllowSyncTranscoding =>
      'Permesu elŝutojn, kiuj postulas transkodigon';

  @override
  String get adminAllowSharingPersonalItems =>
      'Permesu kunhavigi ludlistojn kun aliaj uzantoj';

  @override
  String get adminAllowPreferenceAccess =>
      'Permesu ŝanĝi propran pasvorton kaj profilbildon';

  @override
  String get adminTagMode => 'Etikeda reĝimo';

  @override
  String get adminEmbyConnect => 'Emby Konekti';

  @override
  String get adminEmbyConnectUser => 'Uzantnomo aŭ retpoŝto de Emby Connect';

  @override
  String get adminEmbyConnectHelp =>
      'Ebligas al ĉi tiu uzanto ensaluti el ajna apo de Emby sen scii la adreson de la servilo.';

  @override
  String get adminEmbyConnectLink => 'Ligu';

  @override
  String get adminEmbyConnectUnlink => 'Malligu';

  @override
  String get adminEmbyConnectLinked => 'Ligita al Emby Connect';

  @override
  String get adminEmbyConnectPending =>
      'Invito sendita. La ligo kreiĝos, kiam ĝi estos akceptita.';

  @override
  String get adminEmbyConnectUnlinked => 'Ligo al Emby Connect forigita';

  @override
  String get adminEmbyConnectNotFound =>
      'Neniu konto de Emby Connect havas tiun uzantnomon aŭ retpoŝton.';

  @override
  String get adminLibImportPlaylists => 'Importu ludlistajn dosierojn';

  @override
  String get adminLibExcludeFromSearch => 'Ekskludu el ĝenerala serĉo';

  @override
  String get adminLibForcedSubtitlesOnly => 'Elŝutu nur devigajn subtitolojn';

  @override
  String get adminLibImportCollections =>
      'Importu kolektojn el elŝutiloj de metadatumoj';

  @override
  String get adminLibThumbnailInterval => 'Intervalo de antaŭrigardaj bildetoj';

  @override
  String adminLibThumbnailEverySeconds(int count) {
    return 'Ĉiujn $count sekundojn';
  }

  @override
  String get adminLibThumbnailAtChapters => 'Ĉe ĉapitraj markiloj';

  @override
  String get adminLibSaveThumbnailsWithMedia =>
      'Konservu antaŭrigardajn bildetojn en plurmediajn dosierujojn';

  @override
  String get adminLibrarySectionMarkers => 'Markiloj de enkondukoj';

  @override
  String get adminLibIntroDetection => 'Detektu enkondukojn';

  @override
  String get adminLibIntroDetectionDuringScan =>
      'Detektu enkondukojn dum la biblioteka skanado';

  @override
  String get adminProviderEmbyGuide => 'Programgvidilaj datumoj de Emby';

  @override
  String get adminLiveTvEmbyGuideSelectLineup =>
      'Elektu kanalliston. Se neniu estas listigita, kontrolu la poŝtkodon. Kanallistoj postulas Emby Premiere.';

  @override
  String get adminLiveTvWakeServer => 'Veku la servilon por registrado';

  @override
  String get adminDrawerLiveTvChannels => 'Kanaloj de rekta televido';

  @override
  String get adminPageDescLiveTvChannels =>
      'Ŝaltu kaj malŝaltu kanalojn kaj agordu ilian ordon';

  @override
  String get adminLiveTvChannelsEmpty =>
      'Ankoraŭ neniuj kanaloj. Ili aperos ĉi tie, kiam televida ricevilo estos agordita kaj la servilo importos ĝiajn kanalojn.';

  @override
  String get adminTranscodingHwaAdvanced => 'Altnivela';

  @override
  String get adminTranscodingHwaHelp =>
      'Altnivele vi povas elekti kaj ordigi la aparatajn kodekojn.';

  @override
  String get adminTranscodingHwDecoders => 'Preferataj aparataj malkodiloj';

  @override
  String get adminTranscodingHwEncoders => 'Preferataj aparataj kodiloj';

  @override
  String get adminTranscodingTempPathHelp =>
      'Kie la transkodilo konservas siajn labordosierojn. Lasu ĝin malplena por uzi la datuman dosierujon de la servilo.';

  @override
  String get adminTranscodingThrottleHelp =>
      'Malrapidigas transkodigon, kiam sufiĉo estas bufrita, por malaltigi la uzadon de CPU.';

  @override
  String get adminTranscodingDownmixHelp =>
      'Altigas la laŭtecon, kiam aŭdio estas miksita al malpli da kanaloj. 1 konservas la originalan laŭtecon.';

  @override
  String get adminTranscodingFontExtraction =>
      'Permesu eltiron de tiparoj en reala tempo';

  @override
  String get adminTranscodingMaxResolution =>
      'Maksimuma transkodiga distingivo';

  @override
  String get adminTranscodingMaxResolutionHelp =>
      'Limo por ĉiu transkodigo, sendepende de la kvalito petita de la apo.';

  @override
  String get adminTranscodingToneMapSoftware =>
      'Tona mapado en programaraj transkodigoj';

  @override
  String get adminTranscodingToneMapHardware =>
      'Tona mapado en aparataj transkodigoj';

  @override
  String get adminTranscodingToneMapHelp =>
      'Malhelpas, ke video en HDR aspektu malhela kaj pala dum transkodigo.';

  @override
  String get adminNetworkingLocalAddress => 'Loka IP-adreso';

  @override
  String get adminNetworkingLocalAddressHelp =>
      'La loka adreso, kiun la servilo donas al apoj. Lasu ĝin malplena por aŭtomate detekti ĝin.';

  @override
  String get adminNetworkingBehindProxy =>
      'HTTPS estas traktata de inversa prokurservilo';

  @override
  String get adminNetworkingExternalDomain => 'Ekstera domajno';

  @override
  String get adminNetworkingExternalDomainHelp =>
      'Domajno aŭ dinamika DNS-nomo por foraj konektoj, sen la protokolo aŭ pordo. Propra atestilo bezonas ĝin.';

  @override
  String get adminNetworkingUpnp => 'Ŝaltu aŭtomatan mapadon de pordoj';

  @override
  String get adminNetworkingUpnpHelp =>
      'Provas mapi la publikan pordon al la loka pordo per UPnP. Iuj enkursigiloj ne subtenas ĝin.';

  @override
  String get adminNetworkingProxyHeaders =>
      'Legu prokurservilajn kapliniojn por klientaj adresoj';

  @override
  String get adminNetworkingProxyHeadersHelp =>
      'Uzas kapliniojn kiel X-Forwarded-For por trovi la adreson de ĉiu kliento. Ŝaltu ĉi tion nur malantaŭ inversa prokurservilo.';

  @override
  String get adminNetworkingProxyHeadersRemote =>
      'Nur kiam ili enhavas forajn adresojn';

  @override
  String get adminNetworkingIpv4Only => 'Uzu IPv4 por elirantaj petoj';

  @override
  String get adminNetworkingIpv4OnlyHelp =>
      'Por kiam provizantoj de metadatumoj kaj aliaj servoj ne estas atingeblaj per IPv6.';

  @override
  String get adminOnePerLine => 'Unu po linio';

  @override
  String get adminStreamingStreamLimit => 'Maksimumaj samtempaj videofluoj';

  @override
  String get adminStreamingStreamLimitHelp =>
      'Kiom da videoj povas esti ludataj samtempe tra la servilo. 0 signifas neniun limon.';

  @override
  String get adminSyncJobsConversions => 'Konvertaj taskoj';

  @override
  String get adminSyncJobsDownloads => 'Elŝutaj taskoj';

  @override
  String get adminSyncJobsEmpty => 'Neniuj taskoj';

  @override
  String get adminSyncJobCancel => 'Nuligu taskon';

  @override
  String adminSyncJobCancelConfirm(String name) {
    return 'Ĉu nuligi la taskon $name kaj forigi ĝin el la listo?';
  }

  @override
  String get adminSyncJobConverting => 'Konvertante';

  @override
  String get adminSyncJobReady => 'Preta por transigo';

  @override
  String get adminSyncJobTransferring => 'Transigante';

  @override
  String get adminSyncJobCompletedWithError => 'Finita kun eraroj';

  @override
  String adminSyncJobItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count eroj',
      one: '1 ero',
    );
    return '$_temp0';
  }

  @override
  String get adminDrawerDatabase => 'Datumbazo';

  @override
  String get adminPageDescDatabase => 'Grando kaj prizorgado de kaŝmemoro';

  @override
  String get adminDatabaseWarning =>
      'Ĉi tiuj estas altnivelaj opcioj. Lasu ilin ĉe la defaŭltaj valoroj, krom se vi havas kialon ŝanĝi ilin.';

  @override
  String get adminDatabaseCacheSize => 'Grando de datumbaza kaŝmemoro (MB)';

  @override
  String get adminDatabaseCacheSizeHelp =>
      'Kiom el ĉiu datumbaza dosiero la servilo tenas en memoro. Pli da memoro povas rapidigi la servilon. Ekvalidas post restartigo.';

  @override
  String get adminDatabaseOptimize =>
      'Optimumigu la datumbazon, kiam la servilo malŝaltiĝas';

  @override
  String get adminDatabaseOptimizeHelp =>
      'Kutime ĉi tio faras nenion, sed foje ĝi rulas analizon, kiu helpas al la informpetoj de la servilo. Malŝaltoj povas daŭri pli longe.';

  @override
  String get adminDatabaseAnalysisLimit => 'Limo de vicoj por analizo';

  @override
  String get adminDatabaseAnalysisLimitHelp =>
      'Proksimume kiom da vicoj de ĉiu indekso la optimumiga paŝo legas. Pli da vicoj funkcias pli bone, sed povas malrapidigi malŝaltojn.';

  @override
  String get adminDatabaseVacuum =>
      'Kompaktigu la datumbazon ĉe la sekva lanĉo';

  @override
  String get adminDatabaseVacuumHelp =>
      'Rekonstruas la datumbazan dosieron, por ke ĝi okupu malplej da spaco, kio povas plibonigi rendimenton. La servilo ne estas uzebla dum ĝi ruliĝas kaj ne montras progreson, do ne perforte fermu ĝin. Ĝi mem malŝaltiĝas post tiu lanĉo.';

  @override
  String get adminDrawerCinemaIntros => 'Kinaj enkondukoj';

  @override
  String get adminPageDescCinemaIntros =>
      'Antaŭfilmoj kaj enkondukoj antaŭ ludado';

  @override
  String get adminCinemaIntrosPlayBefore => 'Ludu enkondukojn antaŭ';

  @override
  String get adminCinemaIntrosUpcoming =>
      'Inkluzivu antaŭfilmojn de novaj kaj venontaj filmoj';

  @override
  String get adminCinemaIntrosOlder =>
      'Inkluzivu antaŭfilmojn de pli malnovaj filmoj';

  @override
  String get adminCinemaIntrosLibrary =>
      'Inkluzivu antaŭfilmojn de filmoj en miaj bibliotekoj';

  @override
  String get adminCinemaIntrosLibraryHelp =>
      'Postulas agorditajn lokajn antaŭfilmojn.';

  @override
  String get adminCinemaIntrosCount => 'Nombro de ludotaj antaŭfilmoj';

  @override
  String get adminCinemaIntrosParental => 'Inteligenta gepatra kontrolo';

  @override
  String get adminCinemaIntrosParentalHelp =>
      'Elektas nur antaŭfilmojn kun sama aŭ pli malalta aĝklasifiko ol tio, kio estas rigardata.';

  @override
  String get adminCinemaIntrosUnwatchedOnly =>
      'Ludu enkondukojn nur antaŭ nerigardita enhavo';

  @override
  String get adminCinemaIntrosSimilarOnly =>
      'Ludu nur antaŭfilmojn similajn al tio, kio estas rigardata';

  @override
  String get adminCinemaIntrosSimilarOnlyHelp =>
      'Surbaze de komunaj ĝenroj, etikedoj, studioj kaj simile.';

  @override
  String get adminCinemaIntrosCustom => 'Propraj enkondukoj';

  @override
  String get adminCinemaIntrosCustomPath => 'Dosierujo de propraj enkondukoj';

  @override
  String get adminCinemaIntrosCustomPathHelp =>
      'Dosierujo de videoj. Unu estas hazarde elektata kaj ludata post la antaŭfilmoj.';

  @override
  String get adminCinemaIntrosCodecPath => 'Dosierujo de kodekaj enkondukoj';

  @override
  String get adminCinemaIntrosCodecPathHelp =>
      'Dosierujo de videoj. Unu, kies dosiernomo kongruas kun la videa kodeko, aŭdia kodeko, aŭdia profilo aŭ etikedo, estas ludata antaŭ la ĉefa filmo.';

  @override
  String get adminDrawerDlna => 'DLNA';

  @override
  String get adminPageDescDlna => '“Ludu al” kaj la DLNA-servilo';

  @override
  String get adminDlnaPlayTo => 'Ŝaltu “Ludu al” per DLNA';

  @override
  String get adminDlnaPlayToHelp =>
      'Emby povas trovi aparatojn en via reto kaj teleregi ilin.';

  @override
  String get adminDlnaServer => 'Ŝaltu la DLNA-servilon';

  @override
  String get adminDlnaServerHelp =>
      'Ebligas al la servilo fluigi plurmedion al DLNA-aparatoj.';

  @override
  String get adminDlnaDefaultUser => 'Defaŭlta uzanto';

  @override
  String get adminDlnaDefaultUserHelp =>
      'Kies bibliotekojn konektitaj aparatoj vidas. Aparata profilo povas anstataŭigi ĝin.';

  @override
  String get adminDlnaDebugLog => 'Ŝaltu sencimigan protokoladon de DLNA';

  @override
  String get adminDlnaDebugLogHelp =>
      'Kreas grandajn protokoldosierojn. Ŝaltu ĝin nur dum problemsolvado.';

  @override
  String get adminDrawerCameraUpload => 'Fotila alŝuto';

  @override
  String get adminPageDescCameraUpload =>
      'Kie fotoj de telefonoj estas konservataj';

  @override
  String get adminCameraUploadPath => 'Dosierujo de fotila alŝuto';

  @override
  String get adminCameraUploadPathHelp =>
      'Lasu ĝin malplena por uzi la defaŭltan dosierujon. Propra dosierujo ankaŭ devas esti aldonita kiel biblioteko.';

  @override
  String get adminCameraUploadSubfolders =>
      'Kreu subdosierujon por ĉiu aparato';

  @override
  String get adminDrawerConversions => 'Konvertoj';

  @override
  String get adminPageDescConversions => 'Konvertita plurmedio kaj elŝutoj';

  @override
  String get adminConversionsTempPath => 'Dosierujo de provizoraj dosieroj';

  @override
  String get adminConversionsTempPathHelp =>
      'Kie plurmedio estas tenata, dum ĝi estas konvertata.';

  @override
  String get adminConversionsFullSpeed => 'Konvertu je plena rapido';

  @override
  String get adminConversionsFullSpeedHelp =>
      'Konvertoj defaŭlte ruliĝas malrapide por malaltigi la ŝarĝon.';

  @override
  String get adminDrawerPremiere => 'Emby Premiere';

  @override
  String get adminPageDescPremiere => 'Licenca stato kaj ŝlosilo';

  @override
  String get adminPremiereActive => 'Premiere estas aktiva en ĉi tiu servilo.';

  @override
  String get adminPremiereInactive =>
      'Ĉi tiu servilo ne havas ŝlosilon de Premiere.';

  @override
  String get adminPremiereKeyInvalid =>
      'Ŝlosilo estas agordita, sed ne estas aktiva. Ĝi eble estas mistajpita aŭ eksvalidiĝinta.';

  @override
  String get adminPremiereCurrentKey => 'Nuna ŝlosilo';

  @override
  String get adminPremiereNewKey => 'Nova ŝlosilo';

  @override
  String get adminPremiereNewKeyHint =>
      'Algluu la ŝlosilon el via retmesaĝo de Emby Premiere.';

  @override
  String get adminPremiereSaveKey => 'Konservu ŝlosilon';

  @override
  String get adminPremiereRemoveKey => 'Forigu ŝlosilon';

  @override
  String get adminPremiereKeyRejected =>
      'Emby konservis la ŝlosilon, sed ne akceptis ĝin.';

  @override
  String get adminPremiereLoadFailed => 'Ne eblis ŝargi la staton de Premiere';

  @override
  String get embyPremiereRequiredTitle => 'Emby Premiere necesas';

  @override
  String get embyPremiereRequiredBody =>
      'Ĉi tio postulas aktivan abonon de Emby Premiere en la servilo.';

  @override
  String get embyPremiereRequiredSaveBody =>
      'Ĉi tio postulas aktivan abonon de Emby Premiere. Emby konservas la agordon, sed ne uzos ĝin ĝis Premiere estos aktiva.';

  @override
  String get embyPremiereLearnMore => 'Lernu pli';

  @override
  String get embyPremiereSaveAnyway => 'Konservu ĉiaokaze';

  @override
  String get embyPremiereEnterKey => 'Enigu ŝlosilon';

  @override
  String get adminPremiereNote =>
      'Postulas Emby Premiere. La servilo konservas ĉi tiun agordon, sed ne uzos ĝin ĝis Premiere estos aktiva.';

  @override
  String adminExternalIdLabel(String name) {
    return 'Identigilo de $name';
  }

  @override
  String get adminExternalIdTypePerson => 'Persono';

  @override
  String get adminExternalIdTypeArtist => 'Artisto';

  @override
  String get adminExternalIdTypeAlbumArtist => 'Albuma artisto';

  @override
  String get adminExternalIdTypeOtherArtist => 'Alia artisto';

  @override
  String get adminExternalIdTypeReleaseGroup => 'Eldongrupo';

  @override
  String get adminExternalIdTypeBook => 'Libro';

  @override
  String get adminPlaybackHwAccelWarning =>
      'Aparatara akcelado povas esti malstabila en iuj sistemoj. Tenu la operaciumon kaj videopelilojn ĝisdatigitaj, kaj remetu ĉi tion al Neniu, se la video ĉesas ludi.';

  @override
  String get adminLibMetadataChangeHelp =>
      'Ŝanĝoj al la agordoj de metadatumoj aplikiĝas al nova enhavo. Por ĝisdatigi ekzistantan enhavon, refreŝigu ĝin el ĝia detalpaĝo aŭ refreŝigu la bibliotekon.';

  @override
  String get adminLibFetcherSettings => 'Agordoj de akirilo';

  @override
  String adminLibImageOptionsTitle(String type) {
    return 'Bildopcioj por $type';
  }

  @override
  String get adminLibFetchImages => 'Akiru bildojn';

  @override
  String get adminLibMaxBackdrops => 'Maksimuma nombro da fonbildoj por ero';

  @override
  String get adminLibMinBackdropWidth =>
      'Minimuma larĝo por elŝuto de fonbildo';

  @override
  String get adminImageTypeArt => 'Clearart';

  @override
  String get adminImageTypeBox => 'Skatolo';

  @override
  String get adminImageTypeBoxRear => 'Skatolo (malantaŭo)';

  @override
  String get adminImageTypeDisc => 'Disko';

  @override
  String get adminImageTypeMenu => 'Menuo';

  @override
  String get adminActivityMediaDetails => 'Mediaj detaloj';

  @override
  String get adminNetworkingOtherPublishedUriHint =>
      'ekz. 192.168.1.0/24=http://192.168.1.5:8096';

  @override
  String get adminMetadataFieldOriginalLanguage => 'Origina lingvo';

  @override
  String get adminMetadataFieldDateAdded => 'Dato de aldono';

  @override
  String get adminMetadataFieldArtists => 'Artistoj';

  @override
  String get adminMetadataFieldAlbumArtists => 'Albumaj artistoj';

  @override
  String get adminMetadataFieldAlbum => 'Albumo';

  @override
  String get adminMetadataFieldSeriesName => 'Nomo de la serio';

  @override
  String get adminMetadataFieldEpisodeNumber => 'Numero de epizodo';

  @override
  String get adminMetadataFieldSeasonNumber => 'Numero de sezono';

  @override
  String get adminMetadataFieldTrackNumber => 'Numero de trako';

  @override
  String get adminMetadataFieldDiscNumber => 'Numero de disko';

  @override
  String get adminMetadataFieldAirTime => 'Elsendtempo';

  @override
  String get adminMetadataFieldRuntime => 'Daŭro en minutoj';

  @override
  String get adminMetadataFieldPlaceOfBirth => 'Naskiĝloko';

  @override
  String get adminMetadataFieldBirthDate => 'Naskiĝdato';

  @override
  String get adminMetadataFieldBirthYear => 'Naskiĝjaro';

  @override
  String get adminMetadataFieldDeathDate => 'Mortodato';

  @override
  String get adminMetadataFieldAspectRatio => 'Origina bildproporcio';

  @override
  String get adminMetadataFieldAirsBeforeSeason => 'Elsendiĝas antaŭ sezono';

  @override
  String get adminMetadataFieldAirsAfterSeason => 'Elsendiĝas post sezono';

  @override
  String get adminMetadataFieldAirsBeforeEpisode => 'Elsendiĝas antaŭ epizodo';

  @override
  String get adminMetadataNamesHelp =>
      'Apartigu plurajn nomojn per punktokomo.';

  @override
  String get adminMetadataSectionRatings => 'Taksoj';

  @override
  String get adminMetadataItemLocked =>
      'La metadatumoj de ĉi tiu ero estas ŝlositaj. Malŝlosu ilin antaŭ ol identigi ĝin.';

  @override
  String get adminMetadataNameOrIdRequired =>
      'Enigu nomon aŭ eksteran identigilon.';

  @override
  String get adminLibMetadataReaders => 'Legiloj de metadatumoj';

  @override
  String adminLibSimilarProvidersFor(String type) {
    return 'Provizantoj de similaj eroj: $type';
  }

  @override
  String get adminLibMediaSegmentProviders => 'Provizantoj de mediaj segmentoj';

  @override
  String get adminLibEnableLibrary => 'Ebligu la bibliotekon';

  @override
  String get adminLibEnableLibraryHelp =>
      'Malebligo de la biblioteko kaŝas ĝin en ĉiuj uzantvidoj.';

  @override
  String get adminLibSaveLyricsWithMedia =>
      'Konservu kantotekstojn en mediajn dosierujojn';

  @override
  String get adminLibUseCustomTagDelimiters =>
      'Uzu propran apartigilon de etikedoj';

  @override
  String get adminLibCustomTagDelimiters => 'Propra apartigilo de etikedoj';

  @override
  String get adminLibCustomTagDelimitersHelp =>
      'Signoj traktataj kiel apartigiloj, kiuj disigas etikedojn.';

  @override
  String get adminLibDelimiterWhitelist => 'Permeslisto de apartigiloj';

  @override
  String get adminLibDelimiterWhitelistHelp =>
      'Eroj lasotaj ekster la etikeddivido, po unu en linio.';

  @override
  String get adminLibDownloadLanguages => 'Lingvoj por elŝuto';

  @override
  String get adminLibraryFolderRequired =>
      'Aldonu almenaŭ unu dosierujon al ĉi tiu biblioteko.';

  @override
  String get adminRenameLibraryWarning =>
      'Alinomado de biblioteko kaŭzas perdon de ĉiuj ĝiaj metadatumoj. Daŭrigu singarde.';

  @override
  String adminDeleteLibraryConfirm(String name) {
    return 'Ĉu forigi la bibliotekon \"$name\"? Dosieroj sur la disko ne estos forigitaj.';
  }

  @override
  String get adminDeleteLibraryLocations =>
      'Ĉi tiuj mediaj lokoj estos forigitaj el la biblioteko:';

  @override
  String get adminRefreshMode => 'Refreŝiga reĝimo';

  @override
  String get adminRefreshModeScan =>
      'Skanu por trovi novajn kaj ĝisdatigitajn dosierojn';

  @override
  String get adminRefreshModeMissing => 'Serĉu mankantajn metadatumojn';

  @override
  String get adminReplaceTrickplayImages =>
      'Anstataŭigu ekzistantajn bildojn de trickplay';

  @override
  String get adminRefreshDialogHelp =>
      'Metadatumoj estas refreŝigataj laŭ la agordoj kaj retservoj ebligitaj en la kontrolpanelo.';

  @override
  String adminActivityCount(String shown, String total) {
    return '$shown el $total';
  }

  @override
  String get adminLiveTvTabSources => 'Riceviloj kaj programgvidilo';

  @override
  String get adminLiveTvTabRecordings => 'Registraĵoj';

  @override
  String get adminLiveTvAddTuner => 'Aldonu ricevilan aparaton';

  @override
  String get adminLiveTvEditTuner => 'Redaktu ricevilan aparaton';

  @override
  String get adminLiveTvTunerType => 'Tipo de ricevilo';

  @override
  String get adminLiveTvDetectDevices => 'Detektu miajn aparatojn';

  @override
  String get adminLiveTvNoNewDevices => 'Neniuj novaj aparatoj trovitaj';

  @override
  String get adminLiveTvDrmNote => 'Kanaloj kun DRM ne estos importitaj.';

  @override
  String get adminLiveTvTunerSaved => 'Ricevilo konservita';

  @override
  String get adminLiveTvDeleteTuner => 'Forigu ricevilan aparaton';

  @override
  String get adminLiveTvDeleteTunerConfirm =>
      'Ĉu vi certas, ke vi volas forigi ĉi tiun ricevilan aparaton?';

  @override
  String get adminLiveTvDeleteProvider =>
      'Forigu provizanton de programgvidilo';

  @override
  String get adminLiveTvDeleteProviderConfirm =>
      'Ĉu vi certas, ke vi volas forigi ĉi tiun provizanton de programgvidilo?';

  @override
  String get adminLiveTvProviderSaved =>
      'Provizanto de programgvidilo konservita';

  @override
  String get adminLiveTvAddProvider => 'Aldonu provizanton';

  @override
  String get adminLiveTvRefreshGuide => 'Refreŝigu datumojn de programgvidilo';

  @override
  String get adminLiveTvMapChannels => 'Asignu kanalojn';

  @override
  String get adminLiveTvNoTunerChannels =>
      'Neniuj kanaloj de ricevilo trovitaj';

  @override
  String get adminLiveTvXmltvPathHelp =>
      'Vojo aŭ URL al dosiero XMLTV. La servilo legas ĝin kaj kontrolas ĝisdatigojn. Vi respondecas pri kreado kaj ĝisdatigo de la dosiero.';

  @override
  String adminLiveTvSdCreateAccount(String url) {
    return 'Kreu konton ĉe $url';
  }

  @override
  String get adminLiveTvSdSignIn => 'Ensalutu';

  @override
  String get adminLiveTvSdLineup => 'Kanalaro';

  @override
  String get adminLiveTvSdSelectLineup =>
      'Elektu kanalaron. Se neniu estas listigita, kontrolu vian uzantnomon, pasvorton kaj poŝtkodon.';

  @override
  String get adminLiveTvGuideDays =>
      'Nombro da tagoj por elŝuti datumojn de programgvidilo';

  @override
  String get adminLiveTvGuideDaysHelp =>
      'Pli da tagoj ebligas plani pli antaŭen kaj vidi pli da programeroj, sed la elŝuto daŭras pli longe. Aŭtomata elektas valoron laŭ la nombro da kanaloj.';

  @override
  String get adminLiveTvRecordingPath => 'Defaŭlta vojo por registraĵoj';

  @override
  String get adminLiveTvRecordingPathHelp =>
      'Kie registraĵoj estas konservataj. Se ĝi estas malplena, uziĝas la dosierujo de programdatumoj de la servilo.';

  @override
  String get adminLiveTvStartWhenPossible => 'Komencu kiam eble';

  @override
  String get adminLiveTvStopWhenPossible => 'Haltu kiam eble';

  @override
  String get adminLiveTvMinutesBefore => 'minutoj antaŭe';

  @override
  String get adminLiveTvMinutesAfter => 'minutoj poste';

  @override
  String get adminLiveTvSectionGuide => 'Datumoj de programgvidilo';

  @override
  String get adminLiveTvSectionDefaultRecording =>
      'Defaŭltaj agordoj de registrado';

  @override
  String get adminLiveTvSectionMetadata => 'Metadatumoj de registraĵoj';

  @override
  String adminUserLastActivity(String time) {
    return 'Lasta aktiveco $time';
  }

  @override
  String get adminCurrentPassword => 'Nuna pasvorto';

  @override
  String get adminChannelAccess => 'Aliro al kanaloj';

  @override
  String get adminDeviceAccess => 'Aliro al aparatoj';

  @override
  String get adminDeleteFromAllLibraries => 'Ĉiuj bibliotekoj';

  @override
  String get adminUserDisabledBanner =>
      'Ĉi tiu uzanto estas malebligita. Malŝaltu Malebligita sub Permesoj por permesi al la uzanto denove ensaluti.';

  @override
  String get adminNewPasswordEmpty => 'Nova pasvorto ne povas esti malplena';

  @override
  String get adminScheduleStartBeforeEnd =>
      'La komenca tempo devas esti antaŭ la fina tempo';

  @override
  String get adminDashboardAlerts => 'Atentigoj';

  @override
  String get adminSessionGoHome => 'Iru al la hejmekrano';

  @override
  String get adminPlayMethodRemux => 'Remuksante';

  @override
  String get adminPlayMethodDirectStream => 'Rekte fluigante';

  @override
  String get adminPlayMethodDirectPlay => 'Rekte ludante';

  @override
  String get adminLogLevelTrace => 'Spuro';

  @override
  String get adminLogLevelDebug => 'Sencimigo';

  @override
  String get adminLogLevelInformation => 'Informo';

  @override
  String get adminLogLevelWarning => 'Averto';

  @override
  String get adminLogLevelError => 'Eraro';

  @override
  String get adminLogLevelCritical => 'Krita';

  @override
  String get adminLogLevelNone => 'Neniu';

  @override
  String get adminActivityAllUsers => 'Ĉiuj uzantoj';

  @override
  String adminTaskLastRan(String time, String duration) {
    return 'Laste ruliĝis $time kaj daŭris $duration.';
  }

  @override
  String get adminTaskResultFailed => 'Malsukcesis';

  @override
  String get adminTaskResultCancelled => 'Nuligita';

  @override
  String get adminTaskResultAborted => 'Ĉesigita pro halto de la servilo';

  @override
  String adminDurationSecondsShort(String seconds) {
    return '${seconds}s';
  }

  @override
  String get adminDeleteTaskTrigger => 'Forigu taskan ekigilon';

  @override
  String get adminDeleteTaskTriggerConfirm =>
      'Ĉu vi certas, ke vi volas forigi ĉi tiun taskan ekigilon?';

  @override
  String adminTaskTriggerEveryMinutes(String minutes) {
    return 'Ĉiujn $minutes minutojn';
  }

  @override
  String adminTaskTriggerEveryHours(String hours) {
    return 'Ĉiujn $hours horojn';
  }

  @override
  String adminTaskMinutesValue(String minutes) {
    return '$minutes minutoj';
  }

  @override
  String adminTaskHoursValue(String hours) {
    return '$hours horoj';
  }

  @override
  String get adminTimeLimitHours => 'Tempolimo (horoj)';

  @override
  String get adminTranscodingDecodingFor => 'Ebligu aparatan malkodadon por';

  @override
  String get adminTranscodingThreadCountHelp =>
      'La maksimuma nombro de fadenoj uzeblaj de transkodigo. Malpli da fadenoj malaltigas la CPU-uzon, sed la transkodigo povas esti tro malrapida por glata ludado.';

  @override
  String get adminTranscodingThreadMax => 'Maksimumo';

  @override
  String get adminTranscodingFfmpegPath => 'Vojo al FFmpeg';

  @override
  String get adminTranscodingFfmpegPathHelp =>
      'La FFmpeg uzata de la servilo. Ĝi estas agordita en la servilo, ne ĉi tie.';

  @override
  String get adminTranscodingAudioSeek => 'Strategio por aŭdia poziciigo';

  @override
  String get adminTranscodingAudioSeekHelp =>
      'Kiel la servilo pritraktas aŭdion, kiam vi saltas al alia momento en HLS-fluo.';

  @override
  String get adminTranscodingTrimCopiedAudio => 'Tondu kopiitan aŭdion';

  @override
  String get adminTranscodingTranscodeAudio => 'Transkodu aŭdion';

  @override
  String get adminResumeMinAudiobookMinutes =>
      'Minimumo por daŭrigo de aŭdlibroj (minutoj)';

  @override
  String get adminResumeMinAudiobookHelp =>
      'Aŭdlibroj haltigitaj antaŭ ĉi tiu tempo kalkuliĝas kiel neluditaj.';

  @override
  String get adminResumeAudiobookRemaining =>
      'Restantaj minutoj por daŭrigi aŭdlibron';

  @override
  String get adminResumeAudiobookRemainingHelp =>
      'Aŭdlibroj haltigitaj kun malpli ol tiom da restantaj minutoj kalkuliĝas kiel luditaj.';

  @override
  String get adminBrandingSplashSection => 'Lanĉekrano';

  @override
  String get adminBrandingSectionWebClient => 'Retkliento';

  @override
  String get adminBrandingSplashSizeHint =>
      'Propraj bildoj havu bildproporcion 16x9 kaj minimuman grandon de 1920x1080.';

  @override
  String get adminNetworkingSectionServerAddress =>
      'Agordoj pri servila adreso';

  @override
  String get adminNetworkingSectionHttps => 'HTTPS-agordoj';

  @override
  String get adminNetworkingSectionRemoteAccess => 'Agordoj pri fora aliro';

  @override
  String get adminNetworkingSectionIpProtocols => 'IP-protokoloj';

  @override
  String get adminNetworkingSectionDiscovery => 'Reta malkovro';

  @override
  String get adminNetworkingSectionFirewall =>
      'Agordoj pri fajromuro kaj prokurilo';

  @override
  String get adminNetworkingLocalHttpPort => 'Loka HTTP-porda numero';

  @override
  String get adminNetworkingLocalHttpPortHelp =>
      'La TCP-porda numero por la HTTP-servilo.';

  @override
  String get adminNetworkingEnableHttpsHelp =>
      'Aŭskultu ĉe la HTTPS-pordo. Valida atestilo ankaŭ devas esti agordita, por ke tio efiku.';

  @override
  String get adminNetworkingLocalHttpsPort => 'Loka HTTPS-porda numero';

  @override
  String get adminNetworkingLocalHttpsPortHelp =>
      'La TCP-porda numero por la HTTPS-servilo.';

  @override
  String get adminNetworkingBaseUrlHelp =>
      'Aldonas subdosierujon al la URL de la servilo, ekzemple https://example.com/jellyfin.';

  @override
  String get adminNetworkingBindAddress => 'Ligu al loka retadreso';

  @override
  String get adminNetworkingBindAddressHelp =>
      'Anstataŭigas la lokan IP-adreson de la HTTP-servilo. Lasu ĝin malplena por ligi al ĉiuj adresoj. Ŝanĝo postulas restartigon.';

  @override
  String get adminNetworkingLanNetworksHelp =>
      'IP-adresoj aŭ IP/retmaskaj eroj de retoj traktataj kiel lokaj por limigoj de bendlarĝo kaj fora aliro. Lasu ĝin malplena por trakti ĉiujn RFC1918-adresojn kiel lokajn.';

  @override
  String get adminNetworkingKnownProxiesHelp =>
      'IP-adresoj aŭ gastignomoj de la prokuriloj antaŭ ĉi tiu servilo. Necesaj por legi ĉapojn X-Forwarded-For. Ŝanĝo postulas restartigon.';

  @override
  String get adminNetworkingCustomCertPath => 'Vojo al propra SSL-atestilo';

  @override
  String get adminNetworkingCertPathHelp =>
      'Vojo al PKCS #12-dosiero kun atestilo kaj privata ŝlosilo, por TLS ĉe propra domajno.';

  @override
  String get adminNetworkingCertPasswordHelp =>
      'Enigu la pasvorton, se via atestilo bezonas ĝin.';

  @override
  String get adminNetworkingAllowRemote =>
      'Permesu forajn konektojn al ĉi tiu servilo';

  @override
  String get adminNetworkingAllowRemoteHelp =>
      'Kiam malŝaltite, ĉiuj foraj konektoj estas blokitaj.';

  @override
  String get adminNetworkingRemoteIpFilterHelp =>
      'IP-adresoj aŭ IP/retmaskaj eroj de foraj retoj. Lasu ĝin malplena por permesi ĉiun foran adreson.';

  @override
  String get adminNetworkingRemoteIpFilterMode =>
      'Reĝimo de filtrilo por foraj IP-adresoj';

  @override
  String get adminNetworkingPublicHttpPortHelp =>
      'La publika pordo mapita al la loka HTTP-pordo.';

  @override
  String get adminNetworkingPublicHttpsPortHelp =>
      'La publika pordo mapita al la loka HTTPS-pordo.';

  @override
  String get adminNetworkingAutoDiscoveryLabel => 'Ebligu aŭtomatan malkovron';

  @override
  String get adminNetworkingAutoDiscoveryHelp =>
      'Permesas al aplikaĵoj trovi ĉi tiun servilon ĉe UDP-pordo 7359.';

  @override
  String get adminNetworkingSamePublishedUri =>
      'Uzu la saman publikigitan servilan URI por interna kaj ekstera aliro';

  @override
  String get adminNetworkingPublishedUri => 'Publikigita servila URI';

  @override
  String get adminNetworkingPublishedUriHelp =>
      'Anstataŭigas la URI, kiun la servilo provizas, laŭ la interfaco aŭ la IP-adreso de la kliento.';

  @override
  String get adminNetworkingInternalUri => 'Interna URI';

  @override
  String get adminNetworkingInternalUriHelp =>
      'Publikigita servila URI por interna aliro.';

  @override
  String get adminNetworkingExternalUri => 'Ekstera URI';

  @override
  String get adminNetworkingExternalUriHelp =>
      'Publikigita servila URI por ekstera aliro.';

  @override
  String get adminNetworkingOtherPublishedUris => 'Aliaj publikigitaj URI-oj';

  @override
  String get adminNetworkingOtherPublishedUrisHelp =>
      'URI-oj por unu subreto aŭ interfaco, skribitaj kiel subreto=URI.';

  @override
  String get adminBackupsHelp =>
      'Kreu kaj restaŭru momentkopiojn de via servilo. Ili povas inkluzivi la datumbazon, metadatumojn, subtitolojn kaj poziciigajn antaŭrigardajn bildojn.';

  @override
  String get adminBackupDisclaimer =>
      'Depende de la grando de via biblioteko, la sekurkopio povas daŭri iom da tempo.';

  @override
  String get adminBackupTasksWarningTitle => 'Planitaj taskoj ruliĝas';

  @override
  String get adminBackupTasksWarning =>
      'Haltigu ĉi tiujn taskojn aŭ atendu, ĝis ili finiĝos, antaŭ ol krei sekurkopion.';

  @override
  String get adminBackupArchiveNotFound =>
      'La servilo ne trovis ĉi tiun sekurkopian arkivon.';

  @override
  String get adminRestoreInProgress => 'Restaŭrado progresas';

  @override
  String get adminRestoreWaitingForServer => 'Atendante revenon de la servilo.';

  @override
  String get adminRestoreSucceeded => 'Restaŭrado finita';

  @override
  String get adminLogWatch => 'Spekti';

  @override
  String get adminLogStopWatching => 'Ĉesu rigardi';

  @override
  String get adminPluginInstallConfirmTitle =>
      'Konfirmu instaladon de kromprogramo';

  @override
  String get adminPluginInstallDisclaimer =>
      'Instali kromprogramon de tria partio alportas riskojn. Ĝi povas enhavi malstabilan aŭ malican kodon, kaj ĝi povas ŝanĝiĝi iam ajn. Instalu nur kromprogramojn de aŭtoroj, al kiuj vi fidas, kaj sciu, kion ili povas fari, ekzemple konsulti eksterajn servojn, malrapidigi bibliotekan skanadon aŭ aldoni fonajn taskojn.';

  @override
  String get adminGroupOverview => 'Superrigardo';

  @override
  String get adminGroupLibrary => 'Biblioteko';

  @override
  String get adminGroupPlayback => 'Reproduktado';

  @override
  String get adminGroupPeople => 'Homoj';

  @override
  String get adminGroupSystem => 'Sistemo';

  @override
  String get adminAreasLabel => 'Administraj sekcioj';

  @override
  String get adminPagesLabel => 'Paĝoj';

  @override
  String get adminPageDescDashboard =>
      'Stato de la servilo, seancoj kaj lastatempa aktiveco';

  @override
  String get adminPageDescAnalytics =>
      'Grandoj de bibliotekoj, kodekoj kaj formatoj';

  @override
  String get adminPageDescActivity => 'Ĉio, kio okazis en la servilo';

  @override
  String get adminPageDescTasks => 'Skanadoj, purigoj kaj iliaj ekigiloj';

  @override
  String get adminPageDescLibraries =>
      'Dosierujoj, skaniloj kaj preniloj de metadatumoj';

  @override
  String get adminPageDescDisplay => 'Kiel bibliotekoj aperas al uzantoj';

  @override
  String get adminPageDescMetadata => 'Defaŭlta lingvo, lando kaj bildoj';

  @override
  String get adminPageDescNfo => 'Legado kaj konservado de Kodi NFO';

  @override
  String get adminPageDescLiveTv =>
      'Kanalriceviloj, datumoj de programgvidilo kaj registraĵoj';

  @override
  String get adminPageDescTranscoding =>
      'Aparata akcelado, kodiloj, tona mapado';

  @override
  String get adminPageDescResume =>
      'Kiam eroj kalkuliĝas kiel komencitaj aŭ luditaj';

  @override
  String get adminPageDescStreaming => 'Limigo de fora bitrapido';

  @override
  String get adminPageDescTrickplay => 'Poziciigaj antaŭrigardaj bildetoj';

  @override
  String get adminPageDescUsers => 'Kontoj, aliro kaj gepatra kontrolo';

  @override
  String get adminPageDescDevices => 'Ensalutintaj aparatoj kaj iliaj nomoj';

  @override
  String get adminPageDescApiKeys => 'Ŝlosiloj por aplikaĵoj kaj skriptoj';

  @override
  String get adminPageDescSettings => 'Servilnomo, lingvo, vojoj, rendimento';

  @override
  String get adminPageDescBranding => 'Ensaluta mesaĝo, propra CSS, lanĉekrano';

  @override
  String get adminPageDescNetworking => 'Pordoj, HTTPS, LAN kaj fora aliro';

  @override
  String get adminPageDescPlugins => 'Instalitaj kromprogramoj kaj la katalogo';

  @override
  String get adminPageDescRepositories => 'De kie venas kromprogramoj';

  @override
  String get adminPageDescBackups => 'Kreu kaj restaŭru servilajn sekurkopiojn';

  @override
  String get adminPageDescLogs => 'Protokoldosieroj de la servilo';

  @override
  String adminSearchSettingsHint(int count) {
    return 'Serĉu inter $count agordoj';
  }

  @override
  String get adminSearchNoResults => 'Neniu agordo kongruas';

  @override
  String get adminSearchClear => 'Malplenigu serĉon';

  @override
  String get adminUnsavedChanges => 'Nekonservitaj ŝanĝoj';

  @override
  String get adminDiscard => 'Forĵetu';

  @override
  String get adminLeaveTitle => 'Ĉu forĵeti nekonservitajn ŝanĝojn?';

  @override
  String get adminLeaveMessage =>
      'La ŝanĝoj en ĉi tiu paĝo ankoraŭ ne estas konservitaj.';

  @override
  String get adminKeepEditing => 'Daŭrigu redaktadon';

  @override
  String get adminDashboardLoadFailed => 'Malsukcesis ŝarĝi panelon';

  @override
  String get adminMediaOverview => 'Media Superrigardo';

  @override
  String get adminMediaTotalsError =>
      'Ne eblis ŝargi servilajn amaskomunikilajn totalojn.';

  @override
  String get adminMediaOverviewSubtitle =>
      'Rapida legado pri kiom da enhavo estas sur ĉi tiu servilo.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'Aldonaĵĝisdatigoj haveblaj: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'Kromaĵoj postulantaj rekomencon: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'Malsukcesaj planitaj taskoj: $count';
  }

  @override
  String get analyticsMediaDistribution => 'Media Distribuo';

  @override
  String get analyticsVideoCodecs => 'Videokodekoj';

  @override
  String get analyticsAudioCodecs => 'Aŭdiokodekoj';

  @override
  String get analyticsContainers => 'Ujoj';

  @override
  String get analyticsTopGenres => 'Ĉefaj Ĝenroj';

  @override
  String get analyticsReleaseYears => 'Eldonjaroj';

  @override
  String get analyticsContentRatings => 'Enhavaj Taksoj';

  @override
  String get analyticsRuntimeBuckets => 'Runtime Siteloj';

  @override
  String get analyticsFileFormats => 'Dosieraj Formatoj';

  @override
  String get analyticsNoData => 'Neniuj Datumoj Disponeblaj.';

  @override
  String get adminServerInfo => 'Servilo Informoj';

  @override
  String get adminRestartPending => 'Rekomenco Atendante';

  @override
  String get adminServerPaths => 'Servilaj Vojetoj';

  @override
  String get adminServerActions => 'Servilaj Agoj';

  @override
  String get adminRestartServer => 'Rekomencu Servilon';

  @override
  String get adminShutdownServer => 'Malŝaltu Servilon';

  @override
  String get adminLibraryScanStarted => 'Biblioteko-skanado komenciĝis';

  @override
  String errorGeneric(String error) {
    return 'Eraro: $error';
  }

  @override
  String get adminServerRebootInProgress => 'Servilo rekomencas en progreso';

  @override
  String get adminServerRebootMessage =>
      'Servilo rekomencas, bonvolu rekomenci Moonfin';

  @override
  String get adminActiveSessions => 'Aktivaj Sesioj';

  @override
  String get adminSessionsLoadFailed => 'Malsukcesis ŝargi kunsidojn';

  @override
  String get adminNoActiveSessions => 'Neniuj aktivaj sesioj';

  @override
  String get adminRecentActivity => 'Lastatempa Agado';

  @override
  String get adminNoRecentActivity => 'Neniu lastatempa agado';

  @override
  String adminCommandFailed(String error) {
    return 'Komando malsukcesis: $error';
  }

  @override
  String get adminSendMessage => 'Sendu Mesaĝon';

  @override
  String get adminMessageTextHint => 'Mesaĝa teksto';

  @override
  String get adminSetVolume => 'Agordu Volumon';

  @override
  String get sessionPrev => 'Antaŭa';

  @override
  String get sessionRewind => 'Rebobenu';

  @override
  String get sessionForward => 'Antaŭen';

  @override
  String get sessionNext => 'Sekva';

  @override
  String get sessionVolumeDown => 'Vol -';

  @override
  String get sessionVolumeUp => 'Laŭt. +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'Nun Ludante';

  @override
  String get volume => 'Laŭteco';

  @override
  String get actions => 'Agoj';

  @override
  String get videoCodec => 'Videa kodeko';

  @override
  String get audioCodec => 'Aŭdiokodeko';

  @override
  String get hwAccel => 'Aparatara akcelo';

  @override
  String get completion => 'Kompletigo';

  @override
  String get adminClearDates => 'Klaraj datoj';

  @override
  String get adminActivitySeverityAll => 'Ĉiuj gravecoj';

  @override
  String get adminActivityDateRange => 'Datintervalo';

  @override
  String adminActivityLoadFailed(String error) {
    return 'Malsukcesis ŝargi agadprotokolo: $error';
  }

  @override
  String get adminNoActivityEntries => 'Neniuj aktivaj enskriboj';

  @override
  String get adminEditDeviceName => 'Redaktu Apalan Nomon';

  @override
  String get adminCustomName => 'Propra Nomo';

  @override
  String get adminDeviceNameUpdated => 'Aparatonomo ĝisdatigita';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'Malsukcesis ĝisdatigi aparaton: $error';
  }

  @override
  String get adminDeleteDevice => 'Forigi aparaton';

  @override
  String get adminDeviceDeleted => 'Aparato forigita';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'Malsukcesis forigi aparaton: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'Ĉu forigi aparaton \"$name\"? La uzanto devos denove ensaluti sur ĉi tiu aparato.';
  }

  @override
  String get adminDeleteAllDevices => 'Forigi ĉiujn aparatojn';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return 'Ĉu forigi $count aparatojn? La koncernaj uzantoj devos denove ensaluti. Via nuna aparato ne estas tuŝita.';
  }

  @override
  String get adminDevicesDeletedAll => 'Aparatoj forigitaj';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'Forigis kelkajn aparatojn; $count ne povis esti forigitaj.';
  }

  @override
  String get adminDevicesLoadFailed => 'Malsukcesis ŝargi aparatojn';

  @override
  String get adminSearchDevices => 'Serĉu aparatojn';

  @override
  String get adminThisDevice => 'Ĉi tiu Aparato';

  @override
  String get adminEditName => 'Redakti Nomon';

  @override
  String get adminLibrariesLoadFailed => 'Malsukcesis ŝargi bibliotekojn';

  @override
  String get adminNoLibraries => 'Neniuj bibliotekoj agordis';

  @override
  String get adminScanAllLibraries => 'Skanu Ĉiujn Bibliotekojn';

  @override
  String get adminAddLibrary => 'Aldonu Bibliotekon';

  @override
  String adminScanFailed(String error) {
    return 'Malsukcesis komenci skanadon: $error';
  }

  @override
  String get adminRenameLibrary => 'Alinomi Biblioteko';

  @override
  String get adminNewName => 'Nova nomo';

  @override
  String adminLibraryRenamed(String name) {
    return 'Biblioteko renomita al \"$name\"';
  }

  @override
  String adminRenameFailed(String error) {
    return 'Malsukcesis renomi: $error';
  }

  @override
  String get adminDeleteLibrary => 'Forigi Bibliotekon';

  @override
  String adminLibraryDeleted(String name) {
    return 'Biblioteko \"$name\" forigita';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'Malsukcesis forigi bibliotekon: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'Malsukcesis aldoni vojon: $error';
  }

  @override
  String get adminRemovePath => 'Forigi Vojon';

  @override
  String adminRemovePathConfirm(String path) {
    return 'Ĉu forigi \"$path\" de ĉi tiu biblioteko?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'Malsukcesis forigi vojon: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'Malsukcesis ŝargi bibliotekon';

  @override
  String get adminNoMediaPaths => 'Neniuj amaskomunikilaj vojoj agordis';

  @override
  String get adminAddPath => 'Aldonu Vojon';

  @override
  String get adminBrowseFilesystem => 'Foliumi servilan dosiersistemon:';

  @override
  String get adminPreferredMetadataLanguage => 'Preferata metadatuma lingvo';

  @override
  String get adminMetadataLanguageHint => 'ekz. en, de, fr';

  @override
  String get adminMetadataCountryCode => 'Landkodo de metadatumoj';

  @override
  String get adminMetadataCountryHint => 'ekz. Usono, DE, FR';

  @override
  String get adminLibraryTabPaths => 'Vojoj';

  @override
  String get adminLibraryTabOptions => 'Opcioj';

  @override
  String get adminLibraryTabDownloaders => 'Elŝutiloj';

  @override
  String get adminLibMetadataSavers => 'Konservantoj de metadatumoj';

  @override
  String get adminLibSubtitleDownloaders => 'Elŝutiloj de subtekstoj';

  @override
  String get adminLibLyricDownloaders => 'Elŝutiloj de kantotekstoj';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'Elŝutiloj de metadatumoj: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'Alportiloj de bildoj: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'Ĉi tiu servilo prezentas neniujn elŝutilojn por ĉi tiu bibliotektipo.';

  @override
  String get adminLibrarySectionGeneral => 'Ĝenerala';

  @override
  String get adminLibrarySectionMetadata => 'Metadatumoj';

  @override
  String get adminLibrarySectionEmbedded => 'Enigita informo';

  @override
  String get adminLibrarySectionSubtitles => 'Subtekstoj';

  @override
  String get adminLibrarySectionImages => 'Bildoj';

  @override
  String get adminLibrarySectionSeries => 'Serioj';

  @override
  String get adminLibrarySectionMusic => 'Muziko';

  @override
  String get adminLibrarySectionMovies => 'Filmoj';

  @override
  String get adminLibRealtimeMonitor => 'Ebligi realtempan monitoradon';

  @override
  String get adminLibRealtimeMonitorHint =>
      'Detekti dosierŝanĝojn kaj trakti ilin aŭtomate.';

  @override
  String get adminLibEnablePhotos => 'Montri fotojn';

  @override
  String get adminLibSaveLocalMetadata =>
      'Konservi bildojn en aŭdvidajn dosierujojn';

  @override
  String get adminLibRefreshInterval => 'Aŭtomata refreŝigo de metadatumoj';

  @override
  String get adminLibRefreshNever => 'Neniam';

  @override
  String get adminLibDefault => 'Defaŭlta';

  @override
  String get adminLibDisplayTitle => 'Montro';

  @override
  String get adminLibDisplaySection => 'Bibliotekmontro';

  @override
  String get adminLibFolderView =>
      'Montri dosierujan vidon por prezenti simplajn aŭdvidajn dosierujojn';

  @override
  String get adminLibSpecialsInSeasons =>
      'Montri specialaĵojn ene de la sezonoj en kiuj ili elsendiĝis';

  @override
  String get adminLibGroupMovies => 'Grupigi filmojn en kolektojn';

  @override
  String get adminLibGroupShows => 'Grupigi seriojn en kolektojn';

  @override
  String get adminLibExternalSuggestions =>
      'Montri eksteran enhavon en sugestoj';

  @override
  String get adminLibDateAddedSection => 'Konduto de aldondato';

  @override
  String get adminLibDateAddedLabel => 'Uzi aldondaton el';

  @override
  String get adminLibDateAddedImport => 'Dato skanita en la bibliotekon';

  @override
  String get adminLibDateAddedFile => 'Dato kiam la dosiero estis kreita';

  @override
  String get adminLibMetadataTitle => 'Metadatumoj kaj bildoj';

  @override
  String get adminLibMetadataLangSection => 'Preferata lingvo de metadatumoj';

  @override
  String get adminLibChaptersSection => 'Ĉapitroj';

  @override
  String get adminLibDummyChapterDuration =>
      'Daŭro de fikcia ĉapitro (sekundoj)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'Longeco de ĉapitroj generitaj por aŭdvidaĵoj kiuj havas neniujn. Agordu al 0 por malŝalti.';

  @override
  String get adminLibChapterImageResolution => 'Distingivo de ĉapitraj bildoj';

  @override
  String get adminLibNfoTitle => 'NFO-agordoj';

  @override
  String get adminLibNfoHelp =>
      'NFO-metadatumoj kongruas kun Kodi kaj similaj klientoj. La agordoj validas por ĉiuj bibliotekoj kiuj konservas NFO-metadatumojn.';

  @override
  String get adminLibKodiUser =>
      'Uzanto por kiu konservi spektadan datumon en NFO-dosieroj';

  @override
  String get adminLibSaveImagePaths =>
      'Konservi bildvojojn ene de NFO-dosieroj';

  @override
  String get adminLibPathSubstitution =>
      'Ebligi vojanstataŭigon por NFO-bildvojoj';

  @override
  String get adminLibExtraThumbs =>
      'Kopii extrafanart-bildojn en extrathumbs-dosierujon';

  @override
  String get adminLibNone => 'Neniu';

  @override
  String adminLibRefreshDays(int days) {
    return '$days tagoj';
  }

  @override
  String get adminLibEmbeddedTitles => 'Uzi enigitajn titolojn';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'Uzi enigitajn titolojn por ekstraĵoj';

  @override
  String get adminLibEmbeddedEpisodeInfos => 'Uzi enigitajn epizodinformojn';

  @override
  String get adminLibAllowEmbeddedSubtitles => 'Permesi enigitajn subtekstojn';

  @override
  String get adminLibEmbeddedAllowAll => 'Permesi ĉiujn';

  @override
  String get adminLibEmbeddedAllowText => 'Nur teksto';

  @override
  String get adminLibEmbeddedAllowImage => 'Nur bildo';

  @override
  String get adminLibEmbeddedAllowNone => 'Neniu';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'Preterlasi elŝuton se enigitaj subtekstoj ĉeestas';

  @override
  String get adminLibSkipIfAudioMatches =>
      'Preterlasi elŝuton se la aŭdia trako kongruas kun la elŝutlingvo';

  @override
  String get adminLibRequirePerfectMatch =>
      'Postuli perfektan subtekstan kongruon';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'Konservi subtekstojn en aŭdvidajn dosierujojn';

  @override
  String get adminLibChapterImageExtraction => 'Ekstrakti ĉapitrajn bildojn';

  @override
  String get adminLibChapterImagesDuringScan =>
      'Ekstrakti ĉapitrajn bildojn dum la bibliotekskano';

  @override
  String get adminLibTrickplayExtraction =>
      'Ebligi ekstraktadon de Trickplay-bildoj';

  @override
  String get adminLibTrickplayDuringScan =>
      'Ekstrakti Trickplay-bildojn dum la bibliotekskano';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'Konservi Trickplay-bildojn en aŭdvidajn dosierujojn';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'Aŭtomate kunfandi seriojn disigitajn tra pluraj dosierujoj';

  @override
  String get adminLibSeasonZeroName => 'Montronomo de sezono nul';

  @override
  String get adminLibLufsScan => 'Ebligi LUFS-skanon por aŭdia normaligo';

  @override
  String get adminLibPreferNonstandardArtist =>
      'Preferi nenorman artistetikedon';

  @override
  String get adminLibAutoAddToCollection =>
      'Aŭtomate aldoni filmojn al kolektoj';

  @override
  String get adminLibraryNameRequired => 'Biblioteko nomo estas postulata';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'Malsukcesis krei bibliotekon: $error';
  }

  @override
  String get adminLibraryName => 'Biblioteko Nomo';

  @override
  String get adminSelectedPaths => 'Elektitaj Vojetoj:';

  @override
  String get adminCreateLibrary => 'Krei Bibliotekon';

  @override
  String get paths => 'Vojetoj:';

  @override
  String get adminDisableUser => 'Malebligu Uzanton';

  @override
  String get adminEnableUser => 'Ebligu Uzanton';

  @override
  String adminDisableUserConfirm(String name) {
    return 'Malŝalti $name? Ili ne povos ensaluti.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return 'Ebligi $name? Ili denove povos ensaluti.';
  }

  @override
  String adminUserDisabled(String name) {
    return 'Uzanto \"$name\" malŝaltita';
  }

  @override
  String adminUserEnabled(String name) {
    return 'Uzanto \"$name\" ebligita';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'Malsukcesis ĝisdatigi uzantpolitikon: $error';
  }

  @override
  String get adminUsersLoadFailed => 'Malsukcesis ŝargi uzantojn';

  @override
  String get adminSearchUsers => 'Serĉu uzantojn';

  @override
  String get adminEditUser => 'Redaktu Uzanton';

  @override
  String get adminAddUser => 'Aldoni Uzanton';

  @override
  String adminUserCreateFailed(String error) {
    return 'Malsukcesis krei uzanton: $error';
  }

  @override
  String get adminCreateUser => 'Krei Uzanton';

  @override
  String get adminPasswordOptional => 'Pasvorto (laŭvola)';

  @override
  String get adminUsernameRequired => 'Uzantnomo ne povas esti malplena';

  @override
  String adminSaveFailed(String error) {
    return 'Malsukcesis konservi: $error';
  }

  @override
  String get adminPasswordsMismatch => 'Pasvortoj ne kongruas';

  @override
  String adminFailed(String error) {
    return 'Malsukcesis: $error';
  }

  @override
  String get adminUserLoadFailed => 'Malsukcesis ŝargi uzanton';

  @override
  String get adminDeleteUser => 'Forigi Uzanton';

  @override
  String get admin => 'Administranto';

  @override
  String get adminFullAccessWarning =>
      'Administrantoj havas kompletan aliron al la servilo. Donu kun singardemo.';

  @override
  String get administrator => 'Administranto';

  @override
  String get adminHiddenUser => 'Kaŝita uzanto';

  @override
  String get adminAllowMediaPlayback =>
      'Permesu reproduktadon de amaskomunikiloj';

  @override
  String get adminAllowAudioTranscoding => 'Permesu son-transkodigon';

  @override
  String get adminAllowVideoTranscoding => 'Permesu video-transkodigon';

  @override
  String get adminAllowRemuxing => 'Permesu remiksadon';

  @override
  String get adminForceRemoteTranscoding => 'Devigi foran fontan transkodigon';

  @override
  String get adminAllowContentDownloading => 'Permesu elŝuton de enhavo';

  @override
  String get adminAllowPublicSharing => 'Permesu publikan kundividon';

  @override
  String get adminAllowRemoteControl =>
      'Permesu malproksiman kontrolon de aliaj uzantoj';

  @override
  String get adminAllowSharedDeviceControl =>
      'Permesu komunan aparaton kontrolon';

  @override
  String get adminAllowRemoteAccess => 'Permesu malproksiman aliron';

  @override
  String get adminLeaveEmptyNoLimit => 'Lasu malplena sen limo';

  @override
  String get adminMaxActiveSessions => 'Maksimumaj aktivaj sesioj';

  @override
  String get adminAllowLiveTvAccess => 'Permesu Live TV-aliron';

  @override
  String get adminAllowLiveTvManagement => 'Permesu Live TV-administradon';

  @override
  String get adminAllowCollectionManagement => 'Permesu kolekto-administradon';

  @override
  String get adminAllowSubtitleManagement =>
      'Permesu administradon de subtitoloj';

  @override
  String get adminAllowLyricManagement => 'Permesu lirikan administradon';

  @override
  String get adminEnableAllLibraryAccess => 'Ebligu aliron al ĉiuj bibliotekoj';

  @override
  String get adminChangePassword => 'Ŝanĝi Pasvorton';

  @override
  String get adminNewPassword => 'Nova Pasvorto';

  @override
  String get adminConfirmPassword => 'Konfirmu Pasvorton';

  @override
  String get adminSetPassword => 'Agordu Pasvorton';

  @override
  String get adminResetPassword => 'Restarigi Pasvorton';

  @override
  String get adminPasswordReset => 'Pasvorto rekomencigita';

  @override
  String get adminPasswordUpdated => 'Pasvorto ĝisdatigita';

  @override
  String get adminUserSettings => 'Uzanto-Agordoj';

  @override
  String get adminLibraryAccess => 'Biblioteko Aliro';

  @override
  String get adminEnableAllDevices => 'Ebligu aliron al ĉiuj aparatoj';

  @override
  String get adminEnableAllChannels => 'Ebligu aliron al ĉiuj kanaloj';

  @override
  String get adminParentalControl => 'Gepatra kontrolo';

  @override
  String get adminMaxParentalRating => 'Maksimuma permesita aĝoklasifiko';

  @override
  String get adminMaxParentalRatingHint =>
      'Enhavo kun pli alta klasifiko estos kaŝita de ĉi tiu uzanto.';

  @override
  String get adminParentalRatingNone => 'Neniu';

  @override
  String get adminBlockUnratedItems =>
      'Bloki erojn kun neniu aŭ nerekonata klasifika informo';

  @override
  String get adminUnratedBook => 'Libroj';

  @override
  String get adminUnratedChannelContent => 'Kanaloj';

  @override
  String get adminUnratedLiveTvChannel => 'Viva televido';

  @override
  String get adminUnratedMovie => 'Filmoj';

  @override
  String get adminUnratedMusic => 'Muziko';

  @override
  String get adminUnratedTrailer => 'Antaŭfilmoj';

  @override
  String get adminUnratedSeries => 'Serioj';

  @override
  String get adminAccessSchedules => 'Alirhoraroj';

  @override
  String get adminAccessSchedulesHint =>
      'Permesi aliron nur dum la suba horaro. Aliro estas permesita la tutan tagon kiam neniu horaro estas agordita.';

  @override
  String get adminAddSchedule => 'Aldoni horaron';

  @override
  String get adminScheduleDay => 'Tago';

  @override
  String get adminScheduleStart => 'Komenco';

  @override
  String get adminScheduleEnd => 'Fino';

  @override
  String get adminDayEveryday => 'Ĉiutage';

  @override
  String get adminDayWeekday => 'Labortago';

  @override
  String get adminDayWeekend => 'Semajnfino';

  @override
  String get adminDaySunday => 'Dimanĉo';

  @override
  String get adminDayMonday => 'Lundo';

  @override
  String get adminDayTuesday => 'Mardo';

  @override
  String get adminDayWednesday => 'Merkredo';

  @override
  String get adminDayThursday => 'Ĵaŭdo';

  @override
  String get adminDayFriday => 'Vendredo';

  @override
  String get adminDaySaturday => 'Sabato';

  @override
  String get adminAllowedTags => 'Permesitaj etikedoj';

  @override
  String get adminAllowedTagsHint =>
      'Nur enhavo kun ĉi tiuj etikedoj estas montrata. Lasu malplena por permesi ĉiujn.';

  @override
  String get adminBlockedTags => 'Blokitaj etikedoj';

  @override
  String get adminBlockedTagsHint =>
      'Enhavo kun ĉi tiuj etikedoj estas kaŝita de ĉi tiu uzanto.';

  @override
  String get adminAddTag => 'Aldoni etikedon';

  @override
  String get adminAuthProvider => 'Aŭtentiga provizanto';

  @override
  String get adminPasswordResetProvider => 'Provizanto de pasvortrestarigo';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'Maksimumaj malsukcesaj ensalutprovoj antaŭ ŝloso';

  @override
  String get adminLoginAttemptsHint =>
      'Agordu al 0 por la defaŭlto, aŭ al -1 por malŝalti ŝloson.';

  @override
  String get adminSyncPlayAccess => 'SyncPlay-aliro';

  @override
  String get adminSyncPlayCreateAndJoin => 'Permesi krei kaj aliĝi al grupoj';

  @override
  String get adminSyncPlayJoin => 'Permesi aliĝi al grupoj';

  @override
  String get adminSyncPlayNone => 'Neniu aliro';

  @override
  String get adminContentDeletionFolders => 'Permesi forigon de enhavo el';

  @override
  String get adminResetPasswordWarning =>
      'Ĉi tio forigos la pasvorton. La uzanto povos ensaluti sen pasvorto.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'Servilo resendis HTTP $status';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'Ĉu vi certas, ke vi volas forigi $name?';
  }

  @override
  String adminUserDeleted(String name) {
    return 'Uzanto \"$name\" forigita';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'Malsukcesis forigi uzanton: $error';
  }

  @override
  String get adminCreateApiKey => 'Kreu API-Ŝlosilon';

  @override
  String get adminAppName => 'Nomo de la aplikaĵo';

  @override
  String get adminApiKeyCreated => 'API Ŝlosilo Kreita';

  @override
  String get adminApiKeyCreatedNoToken =>
      'Ŝlosilo kreita sukcese. La servilo ne resendis la ĵetonon. Kontrolu servilajn API-ŝlosilojn.';

  @override
  String get adminKeyCopied => 'Ŝlosilo kopiita al tondujo';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'Malsukcesis krei ŝlosilon: $error';
  }

  @override
  String get adminKeyTokenMissing => 'Ŝlosilĵetono mankas de servila respondo';

  @override
  String get adminRevokeApiKey => 'Revoki API-Ŝlosilon';

  @override
  String adminRevokeKeyConfirm(String name) {
    return 'Ĉu revoki ŝlosilon por $name?';
  }

  @override
  String get adminApiKeyRevoked => 'API-ŝlosilo revokita';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'Malsukcesis revoki ŝlosilon: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'Malsukcesis ŝargi API-ŝlosilojn';

  @override
  String get adminApiKeysTitle => 'API-Ŝlosiloj';

  @override
  String get adminCreateKey => 'Krei Ŝlosilon';

  @override
  String get adminNoApiKeys => 'Neniuj API-ŝlosiloj trovitaj';

  @override
  String get adminUnknownApp => 'Nekonata Apo';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'Ĵetono: $token\\nKreita: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'Krei sekurkopion';

  @override
  String get adminBackupDatabase => 'Datumbazo';

  @override
  String get adminBackupDatabaseAlways => 'Ĉiam inkluzivita';

  @override
  String get adminBackupMetadata => 'Metadatumoj';

  @override
  String get adminBackupSubtitles => 'Subtekstoj';

  @override
  String get adminBackupTrickplay => 'Trickplay-bildoj';

  @override
  String get adminCreatingBackup => 'Kreante sekurkopion...';

  @override
  String get adminBackupCreated => 'Rezervo kreita sukcese';

  @override
  String adminBackupCreateFailed(String error) {
    return 'Malsukcesis krei sekurkopion: $error';
  }

  @override
  String get adminBackupPathMissing =>
      'Rezerva vojo mankas en servila respondo';

  @override
  String adminBackupManifest(String name) {
    return 'Manifesto: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'Malsukcesis ŝargi manifeston: $error';
  }

  @override
  String get adminConfirmRestore => 'Konfirmu Restarigon';

  @override
  String get adminRestoringBackup => 'Restarigante sekurkopion...';

  @override
  String adminRestoreFailed(String error) {
    return 'Malsukcesis restarigi sekurkopion: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'Malsukcesis ŝargi sekurkopiojn';

  @override
  String get adminCreateBackup => 'Krei Rezervon';

  @override
  String get adminNoBackups => 'Neniuj sekurkopioj trovitaj';

  @override
  String get adminViewDetails => 'Rigardu Detalojn';

  @override
  String get restore => 'Restarigi';

  @override
  String get adminLogsLoadFailed => 'Malsukcesis ŝargi servilaj protokoloj';

  @override
  String get adminNoLogFiles => 'Neniuj protokoldosieroj trovitaj';

  @override
  String get adminLogCopied => 'Registro kopiita al tondujo';

  @override
  String get adminSaveLogFile => 'Konservu protokoldosieron';

  @override
  String adminSavedTo(String path) {
    return 'Konservite al $path';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'Malsukcesis konservi dosieron: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return 'Malsukcesis ŝargi $fileName';
  }

  @override
  String get adminSearchInLog => 'Serĉu en protokolo';

  @override
  String get adminNoMatchingLines => 'Neniuj kongruaj linioj';

  @override
  String adminTasksLoadFailed(String error) {
    return 'Malsukcesis ŝargi taskojn: $error';
  }

  @override
  String get adminNoScheduledTasks => 'Neniuj planitaj taskoj trovitaj';

  @override
  String get adminNoTasksMatchFilter =>
      'Neniuj taskoj kongruas kun la nuna filtrilo';

  @override
  String adminTaskStartFailed(String error) {
    return 'Malsukcesis komenci taskon: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'Malsukcesis ĉesigi taskon: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'Malsukcesis ŝargi taskon: $error';
  }

  @override
  String get adminRunNow => 'Kuru Nun';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'Malsukcesis forigi ellasilon: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'Malsukcesis aldoni ellasilon: $error';
  }

  @override
  String get adminLastExecution => 'Lasta Ekzekuto';

  @override
  String get adminTriggers => 'Ellasiloj';

  @override
  String get adminAddTrigger => 'Aldonu ellasilon';

  @override
  String get adminNoTriggers => 'Neniu ellasilo agordita';

  @override
  String get adminTriggerType => 'Trigger Tipo';

  @override
  String get adminNoLimit => 'Neniu limo';

  @override
  String adminHours(String hours) {
    return '$hours horo(j)';
  }

  @override
  String get adminDayOfWeek => 'Tago de semajno';

  @override
  String get adminSearchPlugins => 'Serĉu kromaĵojn...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'Malsukcesis ŝanĝi kromprogramon: $error';
  }

  @override
  String get adminUninstallPlugin => 'Malinstali kromprogramon';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'Ĉu vi certas, ke vi volas malinstali \"$name\"?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'Malsukcesis malinstali kromprogramon: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'Malsukcesis instali pakon: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'Malsukcesis instali ĝisdatigon: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'Malsukcesis ŝargi kromaĵojn: $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'Neniuj kromprogramoj kongruas kun via serĉo';

  @override
  String get adminNoPluginsInstalled => 'Neniuj kromprogramoj instalitaj';

  @override
  String adminInstallUpdate(String version) {
    return 'Instali ĝisdatigon (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'Malsukcesis ŝargi katalogon: $error';
  }

  @override
  String get adminNoPackagesMatchSearch =>
      'Neniuj pakoj kongruas kun via serĉo';

  @override
  String get adminNoPackagesAvailable => 'Neniuj pakoj haveblaj';

  @override
  String get adminExperimentalIntegration => 'Eksperimenta Integriĝo';

  @override
  String get adminExperimentalWarning =>
      'La integriĝo de kromprogramoj ankoraŭ estas eksperimenta. Iuj agordaj paĝoj eble ne bildigas ĝuste.';

  @override
  String get continueAction => 'Daŭrigu';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return '\"$name\" estos forigita post rekomenco de servilo';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'Malsukcesis malinstali: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return 'Ĝisdatigante \"$name\" al v$version...';
  }

  @override
  String adminPluginLoadFailed(String error) {
    return 'Malsukcesis ŝargi kromprogramon: $error';
  }

  @override
  String get adminPluginNotFound => 'Kromaĵo ne trovita';

  @override
  String adminPluginVersion(String version) {
    return 'Versio $version';
  }

  @override
  String get adminEnablePlugin => 'Ebligu Kromprogramon';

  @override
  String get adminPluginSettingsPage => 'Paĝo de agordoj de kromprogramoj';

  @override
  String get adminRevisionHistory => 'Historio de Revizio';

  @override
  String get adminNoChangelog => 'Neniu ŝanĝprotokolo havebla.';

  @override
  String get adminRemoveRepository => 'Forigi Deponejon';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'Ĉu vi certas, ke vi volas forigi \"$name\"?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'Malsukcesis konservi deponejojn: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'Malsukcesis ŝargi deponejojn: $error';
  }

  @override
  String get adminRepositoryNameHint => 'ekz. Jellyfin Stalo';

  @override
  String get adminRepositoryUrl => 'Deponejo URL';

  @override
  String get adminAddEntry => 'Aldonu eniron';

  @override
  String get adminInvalidUrl => 'Nevalida URL';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'Ne eblas ŝargi kromprogramojn: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return 'Ne eblis malfermi $uri';
  }

  @override
  String get adminOpenInBrowser => 'Malfermu en Retumilo';

  @override
  String get adminOpenExternally => 'Malfermu ekstere';

  @override
  String get adminGeneralSettings => 'Ĝeneralaj Agordoj';

  @override
  String get adminServerName => 'Servilonomo';

  @override
  String get adminPreferredMetadataCountry => 'Preferata metadatuma lando';

  @override
  String get adminCachePath => 'Cache vojo';

  @override
  String get adminMetadataPath => 'Metadatuma vojo';

  @override
  String get adminLibraryScanConcurrency => 'Biblioteko skanado samtempeco';

  @override
  String get adminParallelImageEncodingLimit => 'Paralela bildo-koda limo';

  @override
  String get adminSlowResponseThreshold => 'Malrapida responda sojlo (ms)';

  @override
  String get adminBrandingLoadFailed => 'Malsukcesis ŝargi markajn agordojn';

  @override
  String get adminLoginDisclaimer => 'Ensalutu malgarantio';

  @override
  String get adminLoginDisclaimerHint =>
      'HTML montrata sub la ensaluta formularo';

  @override
  String get adminCustomCss => 'Propra CSS';

  @override
  String get adminCustomCssHint => 'Propra CSS aplikita al la retinterfaco';

  @override
  String get adminEnableSplashScreen => 'Ebligu plaŭdan ekranon';

  @override
  String get adminStreamingLoadFailed => 'Malsukcesis ŝargi streaming-agordojn';

  @override
  String get adminStreamingDescription =>
      'Agordu tutmondajn fluajn bitrapidajn limojn por foraj konektoj.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'Malproksima klienta bitrapida limo (Mbps)';

  @override
  String get adminLeaveEmptyForUnlimited => 'Lasu malplena aŭ 0 por senlima';

  @override
  String get adminPlaybackLoadFailed =>
      'Malsukcesis ŝargi reproduktajn agordojn';

  @override
  String get adminHardwareAcceleration => 'Akcelado de aparataro';

  @override
  String get adminVaapiDevice => 'VA-API-aparato';

  @override
  String get adminEnableHardwareEncoding => 'Ebligu aparatan kodigon';

  @override
  String get adminEnableHardwareDecoding => 'Ebligu aparatan malkodigon por:';

  @override
  String get adminEncodingThreads => 'Kodi fadenojn';

  @override
  String get adminAutomatic => '0 = aŭtomata';

  @override
  String get adminTranscodingTempPath => 'Transkodiga tempvojo';

  @override
  String get adminEnableFallbackFont => 'Ebligu rezervan tiparon';

  @override
  String get adminFallbackFontPath => 'Retipara vojo';

  @override
  String get adminAllowSegmentDeletion => 'Permesu forigon de segmento';

  @override
  String get adminSegmentKeepSeconds => 'Segmento konservi (sekundoj)';

  @override
  String get adminThrottleBuffering => 'Akcelila bufro';

  @override
  String get adminTrickplayLoadFailed => 'Malsukcesis ŝargi Trickplay-agordojn';

  @override
  String get adminEnableHardwareAcceleration => 'Ebligu aparatan akcelon';

  @override
  String get adminEnableKeyFrameExtraction =>
      'Ebligu eltiron de nur ŝlosila kadro';

  @override
  String get adminKeyFrameSubtitle => 'Pli rapida sed pli malalta precizeco';

  @override
  String get adminScanBehavior => 'Skanado konduto';

  @override
  String get adminProcessPriority => 'Proceza prioritato';

  @override
  String get adminImageSettings => 'Bildaj Agordoj';

  @override
  String get adminIntervalMs => 'Intervalo (ms)';

  @override
  String get adminCaptureFrameSubtitle => 'Kiom ofte kapti kadrojn';

  @override
  String get adminWidthResolutions => 'Larĝrezolucioj';

  @override
  String get adminTileWidth => 'Kahelo larĝa';

  @override
  String get adminTileHeight => 'Kahela alteco';

  @override
  String get adminQualitySubtitle =>
      'Pli malaltaj valoroj = pli bona kvalito, pli grandaj dosieroj';

  @override
  String get adminProcessThreads => 'Procezi fadenojn';

  @override
  String get adminResumeLoadFailed => 'Malsukcesis ŝargi rekomencajn agordojn';

  @override
  String get adminResumeDescription =>
      'Agordu kiam enhavo devus esti markita kiel parte ludita aŭ plene ludita.';

  @override
  String get adminMinResumePercentage => 'Minimuma resumprocento';

  @override
  String get adminMinResumeSubtitle =>
      'Enhavo devas esti ludita preter ĉi tiu procento por konservi progreson';

  @override
  String get adminMaxResumePercentage => 'Maksimuma resuma procento';

  @override
  String get adminMaxResumeSubtitle =>
      'Enhavo estas konsiderata plene ludita post ĉi tiu procento';

  @override
  String get adminMinResumeDuration => 'Minimuma vivdaŭro (sekundoj)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'Eroj pli mallongaj ol ĉi tio ne estas rekomenceblaj';

  @override
  String get adminMinAudiobookResume => 'Minimuma aŭdlibro-rekomenca procento';

  @override
  String get adminMaxAudiobookResume => 'Maksimuma aŭdlibro-rekomencprocento';

  @override
  String get adminNetworkingLoadFailed =>
      'Malsukcesis ŝargi interretajn agordojn';

  @override
  String get adminNetworkingWarning =>
      'Ŝanĝoj al interkonektaj agordoj eble postulas rekomencon de servilo.';

  @override
  String get adminEnableRemoteAccess => 'Ebligu foran aliron';

  @override
  String get ports => 'Havenoj';

  @override
  String get adminHttpPort => 'HTTP-haveno';

  @override
  String get adminHttpsPort => 'HTTPS-haveno';

  @override
  String get adminPublicHttpsPort => 'Publika HTTPS-haveno';

  @override
  String get adminBaseUrl => 'Baza URL';

  @override
  String get adminBaseUrlHint => 'ekz. /jellyfin';

  @override
  String get https => 'HW Accel';

  @override
  String get adminEnableHttps => 'Ebligu HTTPS';

  @override
  String get adminLocalNetwork => 'Loka Reto';

  @override
  String get adminLocalNetworkAddresses => 'Lokaj retaj adresoj';

  @override
  String get adminKnownProxies => 'Konataj prokuriloj';

  @override
  String get adminRemoteIpFilter => 'Fora IP-Filtrilo';

  @override
  String get adminRemoteIpFilterEntries => 'Fora IP-filtrilo';

  @override
  String get adminCertificatePath => 'Vojo de atestilo';

  @override
  String get whitelist => 'Blanka listo';

  @override
  String get blacklist => 'Nigra listo';

  @override
  String get notSet => 'Ne fiksita';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'Malsukcesis ŝargi metadatenojn: $error';
  }

  @override
  String get adminRefreshMetadata => 'Refreŝigi Metadatumojn';

  @override
  String get recursive => 'Rekursiva';

  @override
  String get adminReplaceAllMetadata => 'Anstataŭigi ĉiujn metadatumojn';

  @override
  String get adminMetadataRefreshRequested => 'Refreŝigo de metadatumoj petis';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'Malsukcesis refreŝigi metadatenojn: $error';
  }

  @override
  String get adminNoRemoteMatches => 'Neniuj foraj kongruoj trovitaj';

  @override
  String get adminRemoteResults => 'Foraj Rezultoj';

  @override
  String get adminRemoteMetadataApplied => 'Foraj metadatenoj aplikitaj';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'Fora serĉo malsukcesis: $error';
  }

  @override
  String get adminUpdateContentType => 'Ĝisdatigu Enhavan Tipon';

  @override
  String get adminContentType => 'Enhavo tipo';

  @override
  String get adminContentTypeUpdated => 'Enhavo-tipo ĝisdatigita';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'Malsukcesis ĝisdatigi enhavtipon: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'Malsukcesis ŝargi metadatuman redaktilon';

  @override
  String get adminNoPeopleEntries => 'Neniuj enskriboj de homoj';

  @override
  String get adminNoExternalIds => 'Neniuj eksteraj identigiloj haveblaj';

  @override
  String adminImageUpdated(String imageType) {
    return '$imageType bildo ĝisdatigita';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'Malsukcesis elŝuti bildon: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'Nesubtenata bildformato';

  @override
  String get adminImageReadFailed => 'Malsukcesis legi elektitan bildon';

  @override
  String adminImageUploaded(String imageType) {
    return '$imageType bildo alŝutita';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'Malsukcesis alŝuti bildon: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return 'Forigu $imageType bildon';
  }

  @override
  String adminImageDeleted(String imageType) {
    return '$imageType bildo forigita';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'Malsukcesis forigi bildon: $error';
  }

  @override
  String get adminAllProviders => 'Ĉiuj provizantoj';

  @override
  String get adminNoRemoteImages => 'Neniuj malproksimaj bildoj trovitaj';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'Malkovro de agordiloj malsukcesis: $error';
  }

  @override
  String get adminTunerTypeM3u => 'M3U-agordilo';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'Dosiero aŭ URL';

  @override
  String get adminTunerIpAddress => 'IP-adreso de la agordilo';

  @override
  String get adminTunerFriendlyName => 'Amika nomo';

  @override
  String get adminTunerUserAgent => 'User agent';

  @override
  String get adminTunerCount => 'Limo de samtempaj konektoj';

  @override
  String get adminTunerCountHelp =>
      'La maksimuma nombro da fluoj kiujn la agordilo permesas samtempe. Agordu al 0 por senlima.';

  @override
  String get adminTunerFallbackBitrate => 'Rezerva maksimuma elsenda bitrapido';

  @override
  String get adminTunerImportFavoritesOnly => 'Importi nur ŝatatajn kanalojn';

  @override
  String get adminTunerAllowHwTranscoding => 'Permesi aparataran transkodadon';

  @override
  String get adminTunerAllowFmp4 => 'Permesi fMP4-transkodan ujon';

  @override
  String get adminTunerAllowStreamSharing => 'Permesi fludividon';

  @override
  String get adminTunerEnableStreamLooping => 'Ebligi fluripetadon';

  @override
  String get adminTunerIgnoreDts => 'Ignori DTS';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'Legi enigon je la denaska kadrofrekvenco';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'Dosiero aŭ URL';

  @override
  String get adminXmltvMoviePrefix => 'Filmoprefikso';

  @override
  String get adminXmltvMovieCategories => 'Filmkategorioj';

  @override
  String get adminXmltvCategoriesHelp =>
      'Apartigu plurajn kategoriojn per vertikala streko.';

  @override
  String get adminXmltvKidsCategories => 'Infankategorioj';

  @override
  String get adminXmltvNewsCategories => 'Novaĵkategorioj';

  @override
  String get adminXmltvSportsCategories => 'Sportkategorioj';

  @override
  String get adminSdUsername => 'Uzantnomo';

  @override
  String get adminSdPassword => 'Pasvorto';

  @override
  String get adminSdCountry => 'Lando';

  @override
  String get adminSdCountrySelect => 'Elektu landon';

  @override
  String get adminSdPostalCode => 'Poŝtkodo';

  @override
  String get adminEnableAllTuners => 'Ebligi ĉiujn agordilojn';

  @override
  String adminTunerRemoveFailed(String error) {
    return 'Malsukcesis forigi agordilon: $error';
  }

  @override
  String adminProviderRemoveFailed(String error) {
    return 'Malsukcesis forigi provizanton: $error';
  }

  @override
  String get adminSeriesRecordingPath => 'Seria registra vojo';

  @override
  String get adminMovieRecordingPath => 'Vojo de filmregistrado';

  @override
  String get adminGuideDaysAuto => 'Aŭtomata';

  @override
  String get adminRecordingPostProcessor => 'Vojo de posttrakta aplikaĵo';

  @override
  String get adminRecordingPostProcessorArgs => 'Argumentoj de posttraktilo';

  @override
  String get adminSaveRecordingNfo => 'Konservi NFO-metadatumojn de registrado';

  @override
  String get adminSaveRecordingImages => 'Konservi bildojn de registrado';

  @override
  String get adminLiveTvSectionPaths => 'Registradvojoj';

  @override
  String get adminLiveTvSectionPostProcessing => 'Posttraktado';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'Malsukcesis konservi agordojn: $error';
  }

  @override
  String get adminLiveTvLoadFailed =>
      'Malsukcesis ŝargi administradon de Live TV';

  @override
  String get adminTunerDevices => 'Agordaj aparatoj';

  @override
  String get adminNoTunerHosts => 'Neniuj agordaj gastigantoj agordis';

  @override
  String get adminGuideProviders => 'Gvidprovizantoj';

  @override
  String get adminGuideRefreshStarted =>
      'Refreŝigo de programdatumoj komenciĝis';

  @override
  String get adminGuideRefreshUnavailable =>
      'Tasko de programrefreŝigo ne estas disponebla sur ĉi tiu servilo.';

  @override
  String get adminNoListingProviders => 'Neniuj listigitaj provizantoj agordis';

  @override
  String get adminSettingsSaved => 'Agordoj konservitaj';

  @override
  String get adminBackupsNotAvailable =>
      'Sekurkopioj ne estas disponeblaj en ĉi tiu servila konstruo.';

  @override
  String get adminRestoreWarning1 =>
      'Restarigo anstataŭigos ĈIUJN nunajn servildatumojn per la rezervaj datumoj.';

  @override
  String get adminRestoreWarning2 =>
      'Nunaj servilaj agordoj, uzantoj kaj bibliotekaj datumoj estos anstataŭitaj.';

  @override
  String get adminRestoreWarning3 => 'La servilo rekomencos post restarigo.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'Ĉu restarigi sekurkopion $name nun?';
  }

  @override
  String get adminBackupsTitle => 'Rezervoj';

  @override
  String get adminUnknownDate => 'Nekonata dato';

  @override
  String get adminUnnamedBackup => 'Nenomita Rezervo';

  @override
  String get adminApply => 'Apliki';

  @override
  String get adminLogsTitle => 'Servilaj Registroj';

  @override
  String get adminLogsNewestFirst => 'Plej Nova Unue';

  @override
  String get adminLogsOldestFirst => 'Plej malnova Unue';

  @override
  String get adminLogsJustNow => 'Ĝuste nun';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return 'antaŭ ${minutes}m';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return 'antaŭ ${hours}h';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return '${days}d antaŭ';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return 'Malsukcesis ŝargi $fileName';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count kongruas';
  }

  @override
  String get adminLogViewerNoMatches => 'Neniuj kongruaj linioj';

  @override
  String get adminMetadataEditorTitle => 'Redaktilo de metadatumoj';

  @override
  String get adminMetadataIdentify => 'Identigi';

  @override
  String get adminMetadataType => 'Tajpu';

  @override
  String get adminMetadataDetails => 'Detaloj';

  @override
  String get adminMetadataExternalIds => 'Eksteraj identigiloj';

  @override
  String get adminMetadataImages => 'Bildoj';

  @override
  String get adminMetadataFieldTitle => 'Titolo';

  @override
  String get adminMetadataFieldSortTitle => 'Ordigi titolon';

  @override
  String get adminMetadataFieldOriginalTitle => 'Originala titolo';

  @override
  String get adminMetadataFieldPremiereDate => 'Premiera dato (JJAA-MM-JJ)';

  @override
  String get adminMetadataFieldEndDate => 'Findato (JJAA-MM-JJ)';

  @override
  String get adminMetadataFieldProductionYear => 'Jaro de produktado';

  @override
  String get adminMetadataFieldOfficialRating => 'Oficiala takso';

  @override
  String get adminMetadataFieldCommunityRating => 'Komunuma takso';

  @override
  String get adminMetadataFieldCriticRating => 'Kritika takso';

  @override
  String get adminMetadataFieldCustomRating => 'Propra aĝklasifiko';

  @override
  String get adminMetadataFieldTagline => 'Slogano';

  @override
  String get adminMetadataFieldOverview => 'Superrigardo';

  @override
  String get adminMetadataFieldDisplayOrder => 'Montra ordigo';

  @override
  String get adminMetadataDisplayOrderAired => 'Elsenda';

  @override
  String get adminMetadataDisplayOrderOriginalAirDate => 'Origina elsenddato';

  @override
  String get adminMetadataDisplayOrderAbsolute => 'Absoluta';

  @override
  String get adminMetadataDisplayOrderDvd => 'DVD';

  @override
  String get adminMetadataDisplayOrderDigital => 'Cifereca';

  @override
  String get adminMetadataDisplayOrderStoryArc => 'Rakonta arko';

  @override
  String get adminMetadataDisplayOrderProduction => 'Produktado';

  @override
  String get adminMetadataDisplayOrderTv => 'televido';

  @override
  String get adminMetadataDisplayOrderAlternate => 'Alternativa';

  @override
  String get adminMetadataDisplayOrderRegional => 'Regiona';

  @override
  String get adminMetadataDisplayOrderAlternateDvd => 'Alternativa DVD';

  @override
  String get adminMetadataDisplayOrderDateModified => 'Modifdato';

  @override
  String get adminMetadataDisplayOrderSortName => 'Ordiga nomo';

  @override
  String get adminMetadataDisplayOrderReleaseDate => 'Eldondato';

  @override
  String get adminMetadataSettings => 'Metadatumaj agordoj';

  @override
  String get adminMetadataDownloadLanguage => 'Preferata lingvo por elŝuto';

  @override
  String get adminMetadataCountryRegion => 'Lando/regiono';

  @override
  String get adminMetadataInheritHelp =>
      'Lasu ĉi tion je Defaŭlto por heredi la agordon de supera ero aŭ de la servila defaŭlto.';

  @override
  String get adminMetadataField3DFormat => '3D-formato';

  @override
  String get adminMetadataPersonKindActor => 'Aktoro';

  @override
  String get adminMetadataPersonKindDirector => 'Reĝisoro';

  @override
  String get adminMetadataPersonKindComposer => 'Komponisto';

  @override
  String get adminMetadataPersonKindWriter => 'Scenaristo';

  @override
  String get adminMetadataPersonKindGuestStar => 'Gasta stelulo';

  @override
  String get adminMetadataPersonKindProducer => 'Produktoro';

  @override
  String get adminMetadataPersonKindConductor => 'Dirigento';

  @override
  String get adminMetadataPersonKindLyricist => 'Tekstverkisto';

  @override
  String get adminMetadataPersonKindArranger => 'Aranĝisto';

  @override
  String get adminMetadataPersonKindEngineer => 'Inĝeniero';

  @override
  String get adminMetadataPersonKindMixer => 'Miksisto';

  @override
  String get adminMetadataPersonKindRemixer => 'Remiksisto';

  @override
  String get adminMetadataPersonKindCreator => 'Kreinto';

  @override
  String get adminMetadataPersonKindArtist => 'Artisto';

  @override
  String get adminMetadataPersonKindAlbumArtist => 'Albuma artisto';

  @override
  String get adminMetadataPersonKindAuthor => 'Aŭtoro';

  @override
  String get adminMetadataPersonKindIllustrator => 'Ilustristo';

  @override
  String get adminMetadataPersonKindPenciller => 'Krajonisto';

  @override
  String get adminMetadataPersonKindInker => 'Inkisto';

  @override
  String get adminMetadataPersonKindColorist => 'Kolorigisto';

  @override
  String get adminMetadataPersonKindLetterer => 'Literdesegnisto';

  @override
  String get adminMetadataPersonKindCoverArtist => 'Kovrila artisto';

  @override
  String get adminMetadataPersonKindEditor => 'Redaktisto';

  @override
  String get adminMetadataPersonKindTranslator => 'Tradukisto';

  @override
  String get adminMetadataPersonKindNarrator => 'Rakontisto';

  @override
  String get adminMetadataAirDays => 'Elsendotagoj';

  @override
  String get adminMetadataLockItem =>
      'Ŝlosu ĉi tiun eron por malhelpi estontajn ŝanĝojn de metadatumoj';

  @override
  String get adminMetadataEnabledFields => 'Ebligitaj kampoj';

  @override
  String get adminMetadataEnabledFieldsHelp =>
      'Malmarku kampon por ŝlosi ĝin kaj malhelpi ŝanĝon de ĝiaj datumoj.';

  @override
  String get adminMetadataLockFieldName => 'Nomo';

  @override
  String get adminMetadataLockFieldOverview => 'Superrigardo';

  @override
  String get adminMetadataLockFieldGenres => 'Ĝenroj';

  @override
  String get adminMetadataLockFieldOfficialRating => 'Aĝklasifiko';

  @override
  String get adminMetadataLockFieldCast => 'Homoj';

  @override
  String get adminMetadataLockFieldProductionLocations => 'Produktadlokoj';

  @override
  String get adminMetadataLockFieldBirthLocation => 'Naskiĝloko';

  @override
  String get adminMetadataLockFieldRuntime => 'Daŭro';

  @override
  String get adminMetadataLockFieldStudios => 'Studioj';

  @override
  String get adminMetadataLockFieldTags => 'Etikedoj';

  @override
  String get adminMetadataGenres => 'Ĝenroj';

  @override
  String get adminMetadataTags => 'Etikedoj';

  @override
  String get adminMetadataStudios => 'Studioj';

  @override
  String get adminMetadataPeople => 'Homoj';

  @override
  String get adminMetadataAddGenre => 'Aldonu ĝenron';

  @override
  String get adminMetadataAddTag => 'Aldonu etikedon';

  @override
  String get adminMetadataAddStudio => 'Aldonu studion';

  @override
  String get adminMetadataAddPerson => 'Aldoni Personon';

  @override
  String get adminMetadataEditPerson => 'Redakti Person';

  @override
  String get adminMetadataRole => 'Rolo';

  @override
  String get adminMetadataImagePrimary => 'Primara';

  @override
  String get adminMetadataImageBackdrop => 'Fono';

  @override
  String get adminMetadataImageLogo => 'Emblemo';

  @override
  String get adminMetadataImageBanner => 'Standardo';

  @override
  String get adminMetadataImageThumb => 'Dikfingro';

  @override
  String get adminMetadataProvider => 'Provizanto';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return '$imageType bildo ĝisdatigita';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return '$imageType bildo alŝutita';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return '$imageType bildo forigita';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'Malsukcesis elŝuti bildon: $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'Malsukcesis legi elektitan bildon';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'Malsukcesis alŝuti bildon: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return 'Forigu $imageType bildon';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'Ĉi tio forigas la nunan bildon de la ero.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'Malsukcesis forigi bildon: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return 'Elektu $imageType bildon';
  }

  @override
  String get adminMetadataUpload => 'Alŝutu';

  @override
  String get adminMetadataUpdate => 'Ĝisdatigo';

  @override
  String get adminMetadataRemoteImage => 'Fora bildo';

  @override
  String get adminPluginsInstalled => 'Instalita';

  @override
  String get adminPluginsCatalog => 'Katalogo';

  @override
  String get adminPluginsActive => 'Aktiva';

  @override
  String get adminPluginsRestart => 'Rekomencu';

  @override
  String get adminPluginsRestartRequired => 'Restarto necesa';

  @override
  String get adminPluginsNoSearchResults =>
      'Neniuj kromprogramoj kongruas kun via serĉo';

  @override
  String get adminPluginsNoneInstalled => 'Neniuj kromprogramoj instalitaj';

  @override
  String get adminPluginsNoneActive => 'Neniuj aktivaj kromaĵoj';

  @override
  String get adminPluginsNoneRequireRestart =>
      'Neniuj kromaĵoj postulas restartigon de la servilo';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'Disponebla ĝisdatigo: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'Ĝisdatigo disponebla';

  @override
  String get adminPluginsPendingRemoval => 'Atendante forigon post rekomenco';

  @override
  String get adminPluginsChangesPending => 'Ŝanĝoj atendante rekomencon';

  @override
  String get adminPluginsEnable => 'Ebligu';

  @override
  String get adminPluginsDisable => 'Malebligu';

  @override
  String get adminPluginsInstallUpdate => 'Instalu ĝisdatigon';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'Instali ĝisdatigon (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'Neniuj pakoj kongruas kun via serĉo';

  @override
  String get adminPluginsCatalogEmpty => 'Neniuj pakoj haveblaj';

  @override
  String adminPluginsInstalling(String name) {
    return '\"$name\" estas instalita...';
  }

  @override
  String get adminPluginDetailExperimental => 'Eksperimenta Integriĝo';

  @override
  String get adminPluginDetailExperimentalContent =>
      'La integriĝo de kromprogramoj ankoraŭ estas eksperimenta. Iuj kampoj aŭ aranĝoj eble ankoraŭ ne korekte bildigas.';

  @override
  String get adminPluginDetailToggle404 =>
      'Malsukcesis ŝanĝi aldonaĵon. La servilo ne povis trovi ĉi tiun kromprogramon. Provu refreŝigi kromaĵojn, poste reprovu.';

  @override
  String get adminPluginDetailToggleDioError =>
      'Malsukcesis ŝanĝi aldonaĵon. Bonvolu kontroli servilojn por detaloj.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return '$name Agordoj';
  }

  @override
  String get adminPluginDetailDetails => 'Detaloj';

  @override
  String get adminPluginDetailDeveloper => 'Ellaboranto';

  @override
  String get adminPluginDetailRepository => 'Deponejo';

  @override
  String get adminPluginDetailBundled => 'Pakigita';

  @override
  String get adminPluginDetailEnablePlugin => 'Ebligu Kromprogramon';

  @override
  String get adminPluginDetailRestartRequired =>
      'Rekomenco de servilo estas necesa por ke ŝanĝoj efektiviĝu.';

  @override
  String get adminPluginDetailRemovalPending =>
      'Ĉi tiu kromaĵo estos forigita post rekomenco de la servilo.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'Ĉi tiu kromaĵo misfunkciis kaj eble ne funkcias ĝuste.';

  @override
  String get adminPluginDetailNotSupported =>
      'Ĉi tiu kromaĵo ne estas subtenata de la nuna servila versio.';

  @override
  String get adminPluginDetailSuperseded =>
      'Ĉi tiu kromaĵo estis anstataŭita de pli nova versio.';

  @override
  String adminReposLoadFailed(String error) {
    return 'Malsukcesis ŝargi deponejojn: $error';
  }

  @override
  String get adminReposRemoveTitle => 'Forigi Deponejon';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'Ĉu vi certas, ke vi volas forigi \"$name\"?';
  }

  @override
  String get adminReposRemove => 'Forigi';

  @override
  String adminReposSaveFailed(String error) {
    return 'Malsukcesis konservi deponejojn: $error';
  }

  @override
  String get adminReposEmpty => 'Neniuj deponejoj agordis';

  @override
  String get adminReposEmptySubtitle =>
      'Aldonu deponejon por foliumi disponeblajn kromaĵojn';

  @override
  String get adminReposUnnamed => '(nenomita)';

  @override
  String get adminReposEditTitle => 'Redakti Deponejon';

  @override
  String get adminReposAddTitle => 'Aldonu Deponejon';

  @override
  String get adminReposUrl => 'Deponejo URL';

  @override
  String get adminReposNameHint => 'ekz. Jellyfin Stalo';

  @override
  String get adminPluginSettingsInvalidUrl => 'Nevalida URL';

  @override
  String get adminGeneralSettingsTitle => 'Ĝeneralaj Agordoj';

  @override
  String get adminGeneralMetadataLanguage => 'Preferata metadatuma lingvo';

  @override
  String get adminGeneralMetadataLanguageHint => 'ekz. en, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'Preferata metadatuma lando';

  @override
  String get adminGeneralMetadataCountryHint => 'ekz. Usono, DE, FR';

  @override
  String get adminGeneralLibraryScanConcurrency =>
      'Biblioteko skanado samtempeco';

  @override
  String get adminGeneralImageEncodingLimit => 'Paralela bildo-koda limo';

  @override
  String get adminUnknownError => 'Nekonata eraro';

  @override
  String get adminBrowse => 'Foliumi';

  @override
  String get adminCloseBrowser => 'Fermu retumilon';

  @override
  String get adminNetworkingTitle => 'Retoj';

  @override
  String get adminNetworkingRestartWarning =>
      'Ŝanĝoj al interkonektaj agordoj eble postulas rekomencon de servilo.';

  @override
  String get adminNetworkingEnableHttps => 'Ebligu HTTPS';

  @override
  String get adminNetworkingAddressHint => 'ekz. 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'Konataj prokuriloj';

  @override
  String get adminNetworkingProxyHint => 'ekz. 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'Blanka listo';

  @override
  String get adminNetworkingBlacklist => 'Nigra listo';

  @override
  String get adminNetworkingAddEntry => 'Aldonu eniron';

  @override
  String get adminBrandingTitle => 'Markado';

  @override
  String get adminBrandingLoginDisclaimer => 'Ensalutu malgarantio';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'HTML montrata sub la ensaluta formularo';

  @override
  String get adminBrandingCustomCss => 'Propra CSS';

  @override
  String get adminBrandingCustomCssHint =>
      'Propra CSS aplikita al la retinterfaco';

  @override
  String get adminBrandingEnableSplash => 'Ebligu plaŭdan ekranon';

  @override
  String get adminBrandingSplashUpload => 'Alŝuti bildon';

  @override
  String get adminBrandingSplashUploaded => 'Ekranŝprucaĵo ĝisdatigita';

  @override
  String get adminBrandingSplashUploadFailed =>
      'Malsukcesis alŝuti ekranŝprucaĵon';

  @override
  String get adminBrandingSplashDeleted => 'Ekranŝprucaĵo forigita';

  @override
  String get adminBrandingNoSplash => 'Neniu propra ekranŝprucaĵo';

  @override
  String get adminPlaybackHwAccel => 'Aparataro Akcelo';

  @override
  String get adminPlaybackHwAccelLabel => 'Akcelado de aparataro';

  @override
  String get adminPlaybackEnableHwEncoding => 'Ebligu aparatan kodigon';

  @override
  String get adminPlaybackQsvDevice => 'QSV-aparato';

  @override
  String get adminPlaybackEnhancedNvdec =>
      'Ebligi plibonigitan NVDEC-dekodilon';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'Preferi la denaskan aparataran dekodilon de la sistemo';

  @override
  String get adminPlaybackColorDepth10Hevc => '10-bita HEVC-dekodado';

  @override
  String get adminPlaybackColorDepth10Vp9 => '10-bita VP9-dekodado';

  @override
  String get adminPlaybackColorDepth10HevcRext =>
      'HEVC RExt 8/10-bita dekodado';

  @override
  String get adminPlaybackColorDepth12HevcRext => 'HEVC RExt 12-bita dekodado';

  @override
  String get adminPlaybackHwEncodingSection => 'Aparatara kodado';

  @override
  String get adminPlaybackAllowHevcEncoding => 'Permesi HEVC-kodadon';

  @override
  String get adminPlaybackAllowAv1Encoding => 'Permesi AV1-kodadon';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Ebligi Intel malaltenergian H.264-kodilon';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Ebligi Intel malaltenergian HEVC-kodilon';

  @override
  String get adminPlaybackToneMapping => 'Tonmapado';

  @override
  String get adminPlaybackEnableTonemapping => 'Ebligi tonmapadon';

  @override
  String get adminPlaybackEnableVppTonemapping => 'Ebligi VPP-tonmapadon';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'Ebligi VideoToolbox-tonmapadon';

  @override
  String get adminPlaybackTonemappingAlgorithm => 'Algoritmo de tonmapado';

  @override
  String get adminPlaybackTonemappingMode => 'Reĝimo de tonmapado';

  @override
  String get adminPlaybackTonemappingRange => 'Amplekso de tonmapado';

  @override
  String get adminPlaybackTonemappingDesat => 'Malsaturigo de tonmapado';

  @override
  String get adminPlaybackTonemappingPeak => 'Pinto de tonmapado';

  @override
  String get adminPlaybackTonemappingParam => 'Parametro de tonmapado';

  @override
  String get adminPlaybackVppTonemappingBrightness => 'Heleco de VPP-tonmapado';

  @override
  String get adminPlaybackVppTonemappingContrast =>
      'Kontrasto de VPP-tonmapado';

  @override
  String get adminPlaybackEncoderPreset => 'Antaŭagordo de kodilo';

  @override
  String get adminPlaybackH264Crf => 'H.264-koda CRF';

  @override
  String get adminPlaybackH265Crf => 'H.265 (HEVC)-koda CRF';

  @override
  String get adminPlaybackDeinterlaceMethod => 'Metodo de malenteksado';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'Duobligi la kadrofrekvencon dum malenteksado';

  @override
  String get adminPlaybackAudioSection => 'Aŭdio';

  @override
  String get adminPlaybackEnableAudioVbr => 'Ebligi aŭdian VBR-kodadon';

  @override
  String get adminPlaybackDownmixBoost => 'Plifortigo de aŭdia downmix';

  @override
  String get adminPlaybackDownmixAlgorithm =>
      'Algoritmo de stereofonia downmix';

  @override
  String get adminPlaybackMaxMuxingQueue => 'Maksimuma grandeco de miksvico';

  @override
  String get adminPlaybackAutoOption => 'Aŭtomata';

  @override
  String get adminPlaybackEncoding => 'Kodigado';

  @override
  String get adminPlaybackEncodingThreads => 'Kodi fadenojn';

  @override
  String get adminPlaybackFallbackFont => 'Ebligu rezervan tiparon';

  @override
  String get adminPlaybackFallbackFontPath => 'Retipara vojo';

  @override
  String get adminPlaybackStreaming => 'Elsendfluado';

  @override
  String get adminResumeVideo => 'Video';

  @override
  String get adminResumeAudiobooks => 'Aŭdlibroj';

  @override
  String get adminStreamingBitrateLimit =>
      'Malproksima klienta bitrapida limo (Mbps)';

  @override
  String get adminStreamingBitrateLimitHint => 'Lasu malplena aŭ 0 por senlima';

  @override
  String get adminTrickplayHwAccel => 'Ebligu aparatan akcelon';

  @override
  String get adminTrickplayHwEncoding => 'Ebligu aparatan kodigon';

  @override
  String get adminTrickplayKeyFrameOnly =>
      'Ebligu eltiron de nur ŝlosila kadro';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle =>
      'Pli rapida sed pli malalta precizeco';

  @override
  String get adminTrickplayNonBlocking => 'Ne-Blokado';

  @override
  String get adminTrickplayBlocking => 'Blokado';

  @override
  String get adminTrickplayPriorityHigh => 'Alta';

  @override
  String get adminTrickplayPriorityAboveNormal => 'Super Normala';

  @override
  String get adminTrickplayPriorityNormal => 'Normala';

  @override
  String get adminTrickplayPriorityBelowNormal => 'Sub Normala';

  @override
  String get adminTrickplayPriorityIdle => 'Senlabore';

  @override
  String get adminTrickplayImageSettings => 'Bildaj Agordoj';

  @override
  String get adminTrickplayInterval => 'Intervalo (ms)';

  @override
  String get adminTrickplayIntervalSubtitle => 'Kiom ofte kapti kadrojn';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'Komo-separataj pikselaj larĝoj (ekz. 320)';

  @override
  String get adminTrickplayQuality => 'Kvalito';

  @override
  String get adminTrickplayQScale => 'Kvalita skalo';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'Pli malaltaj valoroj = pli bona kvalito, pli grandaj dosieroj';

  @override
  String get adminTrickplayJpegQuality => 'JPEG-kvalito';

  @override
  String get adminTrickplayProcessing => 'Prilaborado';

  @override
  String get adminTasksEmpty => 'Neniuj planitaj taskoj trovitaj';

  @override
  String get adminTasksNoFilterMatch =>
      'Neniuj taskoj kongruas kun la nuna filtrilo';

  @override
  String get adminTaskCancelling => 'Nuligo...';

  @override
  String get adminTaskRunning => 'Kurante...';

  @override
  String get adminTaskNeverRun => 'Neniam kuru';

  @override
  String get adminTaskStop => 'Haltigi';

  @override
  String get adminRunningTasks => 'Aktivaj taskoj';

  @override
  String get adminTaskRun => 'Kuru';

  @override
  String get adminTaskDetailLastExecution => 'Lasta Ekzekuto';

  @override
  String get adminTaskDetailStarted => 'Komencis';

  @override
  String get adminTaskDetailEnded => 'Finiĝis';

  @override
  String get adminTaskDetailDuration => 'Daŭro';

  @override
  String get adminTaskDetailErrorLabel => 'Eraro:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'Ĉiutage ĉe $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'Ĉiu $day ĉe $time';
  }

  @override
  String get adminTaskTriggerStartup => 'Dum aplikaĵo ekfunkciigas';

  @override
  String get adminTaskTriggerTypeDaily => 'Ĉiutage';

  @override
  String get adminTaskTriggerTypeWeekly => 'Ĉiusemajne';

  @override
  String get adminTaskTriggerTypeInterval => 'Je intervalo';

  @override
  String get adminTaskTriggerIntervalLabel => 'Intervalo';

  @override
  String get adminTaskTriggerEveryHour => 'Ĉiuhore';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count horoj',
      one: '1 horo',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'Tempo';

  @override
  String get adminActivityJustNow => 'Ĝuste nun';

  @override
  String get adminActivityLastHour => 'Lasta horo';

  @override
  String get adminActivityToday => 'Hodiaŭ';

  @override
  String get adminActivityYesterday => 'Hieraŭ';

  @override
  String get adminActivityOlder => 'Pli maljuna';

  @override
  String adminActivityDaysAgo(int days) {
    return '${days}d antaŭ';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return 'antaŭ ${hours}h';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return 'antaŭ ${minutes}m';
  }

  @override
  String get adminActivityNow => 'nun';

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
    return '${days}t';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$month/$day';
  }

  @override
  String get adminTrickplayDescription =>
      'Agordu trickplay bildgeneracion por serĉi antaŭrigardajn bildetojn.';

  @override
  String get adminNetworkingPublicHttpsPort => 'Publika HTTPS-haveno';

  @override
  String get adminNetworkingBaseUrl => 'Baza URL';

  @override
  String get adminNetworkingBaseUrlHint => 'ekz. /jellyfin';

  @override
  String get adminNetworkingPublicHttpPort => 'Publika HTTP-pordo';

  @override
  String get adminNetworkingRequireHttps => 'Postuli HTTPS';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'Alidirekti ĉiujn forajn petojn al HTTPS. Havas neniun efikon se la servilo ne havas validan atestilon.';

  @override
  String get adminNetworkingCertPassword => 'Pasvorto de atestilo';

  @override
  String get adminNetworkingEnableIpv4 => 'Ebligi IPv4';

  @override
  String get adminNetworkingEnableIpv6 => 'Ebligi IPv6';

  @override
  String get adminNetworkingLocalSubnets => 'LAN-retoj';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'Fora IP-filtrilo';

  @override
  String get adminPlaybackVaapiDevice => 'VA-API-aparato';

  @override
  String get adminPlaybackAutomatic => '0 = aŭtomata';

  @override
  String get adminPlaybackTranscodeTempPath => 'Transkodiga tempvojo';

  @override
  String get adminPlaybackSegmentDeletion => 'Permesu forigon de segmento';

  @override
  String get adminPlaybackSegmentKeep => 'Segmento konservi (sekundoj)';

  @override
  String get adminPlaybackThrottleBuffering => 'Akcelila bufro';

  @override
  String get adminPlaybackThrottleDelay => 'Bremsa prokrasto (sekundoj)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'Permesi ekstraktadon de subtekstoj dum ludado';

  @override
  String get adminResumeMinPct => 'Minimuma resumprocento';

  @override
  String get adminResumeMinPctSubtitle =>
      'Enhavo devas esti ludita preter ĉi tiu procento por konservi progreson';

  @override
  String get adminResumeMaxPct => 'Maksimuma resuma procento';

  @override
  String get adminResumeMaxPctSubtitle =>
      'Enhavo estas konsiderata plene ludita post ĉi tiu procento';

  @override
  String get adminResumeMinDuration => 'Minimuma vivdaŭro (sekundoj)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'Eroj pli mallongaj ol ĉi tio ne estas rekomenceblaj';

  @override
  String get adminTrickplayScanBehavior => 'Skanado konduto';

  @override
  String get adminTrickplayProcessPriority => 'Proceza prioritato';

  @override
  String get adminTrickplayTileWidth => 'Kahelo larĝa';

  @override
  String get adminTrickplayTileHeight => 'Kahela alteco';

  @override
  String get adminTrickplayProcessThreads => 'Procezi fadenojn';

  @override
  String get adminTrickplayWidthResolutions => 'Larĝrezolucioj';

  @override
  String get adminMetadataDefault => 'Defaŭlte';

  @override
  String get adminMetadataContentTypeUpdated => 'Enhavo-tipo ĝisdatigita';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'Malsukcesis ĝisdatigi enhavtipon: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold =>
      'Malrapida responda sojlo (ms)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'Ebligi avertojn pri malrapida respondo';

  @override
  String get adminGeneralQuickConnect => 'Ebligi Quick Connect';

  @override
  String get adminGeneralSectionServer => 'Servilo';

  @override
  String get adminGeneralSectionMetadata => 'Metadatumoj';

  @override
  String get adminGeneralSectionPaths => 'Vojoj';

  @override
  String get adminGeneralSectionPerformance => 'Rendimento';

  @override
  String get adminGeneralCachePath => 'Cache vojo';

  @override
  String get adminGeneralMetadataPath => 'Metadatuma vojo';

  @override
  String get adminGeneralServerName => 'Servilonomo';

  @override
  String get adminGeneralDisplayLanguage => 'Preferata montrolingvo';

  @override
  String get adminSettingsLoadFailed => 'Malsukcesis ŝargi agordojn';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'Malsukcesis ĝisdatigi mapadojn: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'Tempolimo: $duration';
  }

  @override
  String get folders => 'Dosierujoj';

  @override
  String get libraries => 'Bibliotekoj';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay malŝaltita';

  @override
  String get syncPlayDisabledMessage =>
      'Ebligu SyncPlay en Agordoj por uzi sinkronigitan reproduktadon.';

  @override
  String get syncPlayServerUnsupportedTitle => 'Servilo nesubtenata';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'SyncPlay postulas Jellyfin-servilon. La nuna servilo ne subtenas ĝin.';

  @override
  String get syncPlayGroupFallbackName => 'SyncPlay Grupo';

  @override
  String get syncPlayGroupTooltip => 'SyncPlay grupo';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# partoprenantoj',
      one: '# partoprenanto',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'Ignoru atendu';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'Ne teni la grupon dum ĉi tiu aparato bufras';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'Daŭrigu loke sen atendi malrapidajn membrojn';

  @override
  String get syncPlayRepeat => 'Ripeti';

  @override
  String get syncPlayRepeatSubtitle => 'Ripetu unu eron aŭ la tutan ludvicon';

  @override
  String get syncPlayRepeatOne => 'Unu';

  @override
  String get syncPlayShuffleSubtitle => 'Ludu la ludvicon laŭorde aŭ miksite';

  @override
  String get syncPlayShuffleModeShuffled => 'Miksita';

  @override
  String get syncPlayShuffleModeSorted => 'Ordigita';

  @override
  String get syncPlayParticipantYou => 'Vi';

  @override
  String syncPlayGroupSubtitle(String participants, String detail) {
    return '$participants · $detail';
  }

  @override
  String get syncPlayNothingQueued => 'ankoraŭ nenio envicigita';

  @override
  String get syncPlayOthersCanJoinHint =>
      'Aliaj povas aliĝi el sia SyncPlay-ekrano dum ĉi tiu grupo ekzistas.';

  @override
  String get syncPlaySyncCurrentQueue => 'Sinkronigi nunan reproduktan vicon';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'Anstataŭigu la grupvicon kun tio, kio ludas loke';

  @override
  String get syncPlayLeaveGroup => 'Forlasu grupon';

  @override
  String get syncPlayGroupQueue => 'Grupo vico';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'Ero $index';
  }

  @override
  String get syncPlayPlayNow => 'Ludu nun';

  @override
  String get syncPlayCreateNewGroup => 'Kreu novan grupon';

  @override
  String get syncPlayCreateGroupSubtitle => 'Rigardu kune kun ĉiu, kiu aliĝas';

  @override
  String get syncPlayGroupName => 'Grupnomo';

  @override
  String get syncPlayDefaultGroupName => 'Mia SyncPlay Grupo';

  @override
  String get syncPlayCreateGroup => 'Krei grupon';

  @override
  String get syncPlayAvailableGroups => 'Disponeblaj grupoj';

  @override
  String syncPlayAvailableGroupsCount(int count) {
    return 'Disponeblaj grupoj · $count';
  }

  @override
  String get syncPlayNoGroupsAvailable => 'Neniuj grupoj disponeblaj';

  @override
  String get syncPlayNoGroupsAvailableHint =>
      'Grupoj kreitaj de aliaj homoj en ĉi tiu servilo aperos ĉi tie.';

  @override
  String get syncPlayJoinGroupQuestion => 'Ĉu aliĝi al SyncPlay-grupo?';

  @override
  String get syncPlayJoinGroupWarning =>
      'Aliĝi al SyncPlay-grupo povas anstataŭigi vian nunan reproduktan vicon. Ĉu daŭrigi?';

  @override
  String get syncPlayJoinReplacesQueueNote =>
      'Aliĝo al grupo povas anstataŭigi vian nunan ludvicon.';

  @override
  String get syncPlayJoin => 'Aliĝu';

  @override
  String get syncPlayStateIdle => 'Senlabore';

  @override
  String get syncPlayStateWaiting => 'Atendante';

  @override
  String get syncPlayStatePaused => 'Paŭzita';

  @override
  String get syncPlayStatePlaying => 'Ludante';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName aliĝis al SyncPlay grupo';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName forlasis SyncPlay grupon';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'SyncPlay-aliro malakceptita';

  @override
  String get syncPlayAccessDeniedMessage =>
      'Vi ne havas aliron al unu aŭ pluraj eroj en ĉi tiu SyncPlay-grupo. Petu al la grupposedanto kontroli bibliotekajn permesojn aŭ elekti alian vicon.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'Sinkronigante reproduktadon al $groupName';
  }

  @override
  String get voiceSearchUnavailable => 'Voĉa serĉo ne disponeblas.';

  @override
  String get dolbyVisionDirectPlayFailedTitle =>
      'Dolby Vision Rekta Ludado Malsukcesis';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'Rekta ludado ne ekis por ĉi tiu fluo de Dolby Vision. Ĉu reprovi uzi servilan transkodon?';

  @override
  String get retryWithTranscode => 'Reprovu per transkodo';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Vision Ne Subtenata';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'Ĉi tiu aparato ne povas senpere malkodi enhavon de Dolby Vision. Uzu HDR10-riparon aŭ petu servilan transkodigon.';

  @override
  String get rememberMyChoice => 'Memoru mian elekton';

  @override
  String get playHdr10Fallback => 'Ludu HDR10-riparon';

  @override
  String get requestTranscode => 'Petu transkodon';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# vicoj malkovritaj',
      one: '# vico malkovrita',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Vidu Ĉion';

  @override
  String get noItems => 'Neniuj eroj';

  @override
  String get switchUser => 'Ŝanĝi Uzanton';

  @override
  String get remoteControl => 'Teleregilo';

  @override
  String get mediaBarLoading => 'Ŝarĝante amaskomunikila trinkejo...';

  @override
  String get mediaBarError => 'Media trinkejo malsukcesis ŝargi';

  @override
  String get offlineServerUnavailable =>
      'Konektita al la interreto, sed la nuna servilo ne disponeblas.';

  @override
  String get offlineNoInternet =>
      'Vi estas eksterrete. Nur elŝutita enhavo disponeblas.';

  @override
  String get offlineFileNotAvailable => 'Dosiero ne havebla';

  @override
  String get offlineSwitchServer => 'Ŝanĝi Servilon';

  @override
  String get offlineSavedMedia => 'Savita Amaskomunikilaro';

  @override
  String get offlineBannerTitle => 'Vi estas eksterrete';

  @override
  String get offlineBannerSubtitle => 'Montrante viajn elŝutojn';

  @override
  String get serverUnreachableBannerTitle => 'Ne eblas atingi vian servilon';

  @override
  String get serverUnreachableBannerSubtitle =>
      'Ludante el elŝutoj ĝis ĝi revenos';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'Fora Reproduktado';

  @override
  String castControlFailed(String error) {
    return 'Giskontrolo malsukcesis: $error';
  }

  @override
  String castKindControls(String kind) {
    return '$kind Kontroloj';
  }

  @override
  String get castDeviceVolume => 'Aparato Volumo';

  @override
  String get castVolumeUnavailable => 'Nedisponebla';

  @override
  String castStopKind(String kind) {
    return 'Ĉesu $kind';
  }

  @override
  String get audioLabel => 'Aŭdio';

  @override
  String get subtitlesLabel => 'Subtekstoj';

  @override
  String get pinConfirmTitle => 'Konfirmu PIN';

  @override
  String get pinSetTitle => 'Agordu PIN';

  @override
  String get pinEnterTitle => 'Enigu PIN';

  @override
  String get pinReenterToConfirm => 'Reenigu vian PIN por konfirmi';

  @override
  String pinEnterNDigit(int length) {
    return 'Enigu $length-ciferan PIN';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'Enigu vian $length-ciferan PIN';
  }

  @override
  String get kidsMode => 'Porinfana reĝimo';

  @override
  String get kidsModeSubtitle =>
      'Simpligu la aplikaĵon kaj ŝlosu la eliron per PIN';

  @override
  String get kidsModeExit => 'Eliru el infana reĝimo';

  @override
  String get kidsModeExitSubtitle =>
      'Enigu vian PIN-kodon por restarigi la plenan aplikaĵon';

  @override
  String get kidsModeNoPin =>
      'Ne estas PIN por infana reĝimo en ĉi tiu aparato, do infana reĝimo restas ŝaltita. Viŝi la datumojn de la aplikaĵo malŝaltas ĝin.';

  @override
  String get kidsShowsTitle => 'Miaj serioj';

  @override
  String get kidsShowsSayIt => 'Diru ĝin';

  @override
  String get kidsShowsSpellIt => 'Literumu ĝin';

  @override
  String get kidsShowsEmpty => 'Ankoraŭ neniuj serioj ĉi tie';

  @override
  String get kidsSpellPickLetter => 'Elektu literon';

  @override
  String kidsSpellNoMatch(String letters) {
    return 'Nenio nomiĝas “$letters”';
  }

  @override
  String get kidsSpellTryAnother =>
      'Provu alian literon, aŭ elektu unu el ĉi tiuj';

  @override
  String get kidsMoviesTitle => 'Miaj filmoj';

  @override
  String get kidsMoviesEmpty => 'Ankoraŭ neniuj filmoj ĉi tie';

  @override
  String get kidsGamesTitle => 'Miaj ludoj';

  @override
  String get kidsGamesEmpty => 'Ankoraŭ neniuj ludoj ĉi tie';

  @override
  String kidsHomeGreeting(String name) {
    return 'Saluton, $name!';
  }

  @override
  String kidsModeAsk(String names) {
    return 'Petu al $names';
  }

  @override
  String get kidsModeAskSubtitle =>
      'Sendas al ili mesaĝon por malŝalti infanan reĝimon';

  @override
  String kidsModeAskOr(String first, String last) {
    return '$first aŭ $last';
  }

  @override
  String kidsModeAskWaiting(String names) {
    return 'Atendante respondon de $names';
  }

  @override
  String kidsModeAskYes(String title) {
    return '$title diris jes';
  }

  @override
  String kidsModeAskNo(String title) {
    return '$title diris ne nun';
  }

  @override
  String get kidsModeAskEnded => 'Neniu respondis. Vi povas peti denove poste.';

  @override
  String get kidsModeAskFailed => 'La mesaĝo ne alvenis. Provu denove.';

  @override
  String kidsAskTitle(String name) {
    return '$name volas forlasi la infanan reĝimon';
  }

  @override
  String kidsAskBody(String name) {
    return 'Aprobo malŝaltas la infanan reĝimon en la aparato, kiun $name uzas.';
  }

  @override
  String kidsAskApproved(String name) {
    return 'Infana reĝimo malŝaltiĝas por $name';
  }

  @override
  String kidsAskDenied(String name) {
    return 'Infana reĝimo restas ŝaltita por $name';
  }

  @override
  String kidsAskAlreadyAnswered(String title) {
    return '$title jam respondis';
  }

  @override
  String get kidsAskGone => 'Ĉi tiu peto finiĝis';

  @override
  String get kidsAskInKidsMode =>
      'Ĉi tiu aparato estas en infana reĝimo, do plenkreskulo devas respondi per sia propra aparato.';

  @override
  String kidsModePinToSwitchUser(String name) {
    return 'Enigu la PIN-kodon de infana reĝimo por ŝanĝi al $name';
  }

  @override
  String get kidsPlayerWords => 'Vortoj sur la ekrano';

  @override
  String get kidsPlayerAlmostDone => 'Preskaŭ finite!';

  @override
  String get pinIncorrect => 'Malĝusta PIN';

  @override
  String pinTryAgainIn(String wait) {
    return 'Tro da provoj. Provu denove post $wait.';
  }

  @override
  String get pinMismatch => 'PIN-oj ne kongruas';

  @override
  String get pinForgot => 'Ĉu vi forgesis PIN?';

  @override
  String get pinClear => 'Vakigi';

  @override
  String get pinBackspace => 'Retropaŝo';

  @override
  String get quickConnectAuthorized => 'Peto de Quick Connect rajtigita.';

  @override
  String get quickConnectInvalidOrExpired =>
      'Kodo de Quick Connect estas nevalida aŭ eksvalidiĝinta.';

  @override
  String get quickConnectNotSupported =>
      'Quick Connect ne estas subtenata sur ĉi tiu servilo.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Malsukcesis rajtigi Quick Connect-kodon.';

  @override
  String get quickConnectDisabled =>
      'Quick Connect estas malŝaltita sur ĉi tiu servilo.';

  @override
  String get quickConnectForbidden =>
      'Via konto ne povas rajtigi ĉi tiun peton de Quick Connect.';

  @override
  String get quickConnectNotFound =>
      'Kodo de Quick Connect ne estis trovita. Provu novan kodon.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Quick Connect malsukcesis: $message';
  }

  @override
  String get quickConnectEnterCode => 'Enigu kodon';

  @override
  String get quickConnectAuthorize => 'Rajtigi';

  @override
  String remoteCommandFailed(String error) {
    return 'Komando malsukcesis: $error';
  }

  @override
  String get remoteControlTitle => 'Teleregilo';

  @override
  String get remoteFailedToLoadSessions => 'Malsukcesis ŝargi kunsidojn';

  @override
  String get remoteNoSessions => 'Neniuj kontroleblaj kunsidoj';

  @override
  String get remoteStartPlayback => 'Komencu reproduktadon sur alia aparato';

  @override
  String get unknownUser => 'Nekonata';

  @override
  String get unknownItem => 'Nekonata';

  @override
  String get remoteNothingPlaying => 'Nenio ludas en ĉi tiu sesio';

  @override
  String get castingStarted => 'Ĵetado komenciĝis sur elektita aparato';

  @override
  String castingFailed(String error) {
    return 'Malsukcesis komenci gisi: $error';
  }

  @override
  String get noRemoteDevices => 'Neniuj foraj reproduktaj aparatoj haveblaj.';

  @override
  String get noRemoteDevicesIos =>
      'Neniuj foraj reproduktaj aparatoj haveblaj.\n\nEn iOS, AirPlay-celoj povas esti neatingeblaj en la simulilo.';

  @override
  String get trackActionPlayNext => 'Ludu Poste';

  @override
  String get trackActionViewDetails => 'Rigardu Detalojn';

  @override
  String get trackActionAddToQueue => 'Aldoni al Vico';

  @override
  String get trackActionAddToPlaylist => 'Aldoni al Ludlisto';

  @override
  String get trackActionCancelDownload => 'Nuligi Elŝuton';

  @override
  String get trackActionDeleteFromPlaylist => 'Forigi el Ludlisto';

  @override
  String get trackActionMoveUp => 'Movu Supren';

  @override
  String get trackActionMoveDown => 'Movu Malsupren';

  @override
  String get trackActionRemoveFromFavorites => 'Forigi el Favoritoj';

  @override
  String get trackActionAddToFavorites => 'Aldoni al Favoritoj';

  @override
  String get trackActionGoToAlbum => 'Iru al Albumo';

  @override
  String get trackActionGoToArtist => 'Iru al Artisto';

  @override
  String trackActionDownloading(String name) {
    return 'Elŝutante $name...';
  }

  @override
  String get trackActionDeletedFile => 'Forigita elŝutita dosiero';

  @override
  String get trackActionDeleteFileFailed =>
      'Ne eblis forigi elŝutitan dosieron';

  @override
  String get shuffleBy => 'Miksi Per';

  @override
  String get shuffleLibrary => 'Biblioteko';

  @override
  String get shuffleGenre => 'Ĝenro';

  @override
  String get posterDisplayTitle => 'Montru';

  @override
  String get posterImageType => 'Bilda Tipo';

  @override
  String get imageTypePoster => 'Afiŝo';

  @override
  String get imageTypeThumbnail => 'Bildeto';

  @override
  String get imageTypeBanner => 'Standardo';

  @override
  String get playlistAddFailed => 'Malsukcesis aldoni al ludlisto';

  @override
  String get playlistCreateFailed => 'Malsukcesis krei ludliston';

  @override
  String get playlistNew => 'Nova Ludlisto';

  @override
  String get playlistCreate => 'Krei';

  @override
  String get playlistCreateNew => 'Krei Novan Ludliston';

  @override
  String get playlistNoneFound => 'Neniuj ludlistoj trovitaj';

  @override
  String get addToPlaylist => 'Aldoni al Ludlisto';

  @override
  String get removeFromPlaylist => 'Forigu el ludlisto';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return 'Ĉu forigi la eron $item el $playlist?';
  }

  @override
  String get removeFromPlaylistFailed => 'Malsukcesis forigi el ludlisto';

  @override
  String get lyricsNotAvailable => 'Neniu kantoteksto haveblaj';

  @override
  String get upNext => 'Sekva';

  @override
  String get playNext => 'Ludu Poste';

  @override
  String get stillWatchingContent =>
      'La reprodukto estas paŭzita. Ĉu vi ankoraŭ rigardas?';

  @override
  String get stillWatchingStop => 'Haltigi';

  @override
  String get stillWatchingContinue => 'Daŭrigu';

  @override
  String skipSegment(String segment) {
    return 'Preterpasi $segment';
  }

  @override
  String get liveTv => 'Viva televido';

  @override
  String get continueWatchingAndNextUp => 'Daŭrigu Rigardi kaj Poste';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'Elŝutante $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return 'Elŝutante $fileName';
  }

  @override
  String get nextEpisode => 'Sekva Epizodo';

  @override
  String get moreFromThisSeason => 'Pli De Ĉi tiu Sezono';

  @override
  String get playerTooltipPlaybackSpeed => 'Rapido de reprodukto';

  @override
  String get playerTooltipCastControls => 'Rolitaj kontroloj';

  @override
  String get playerTooltipPlaybackQuality => 'Bitrapido';

  @override
  String get playerTooltipEnterFullscreen => 'Enigu plenan ekranon';

  @override
  String get playerTooltipExitFullscreen => 'Eliru plenekranan';

  @override
  String get playerTooltipFloatOnTop => 'Flosu supre';

  @override
  String get playerTooltipExitFloatOnTop => 'Malebligu flosilon supre';

  @override
  String get playerTooltipPictureInPicture => 'Bildo en bildo';

  @override
  String get playerTooltipExitPictureInPicture => 'Eliru el bildo en bildo';

  @override
  String get playerPlayingInPictureInPicture => 'Ludata en bildo en bildo';

  @override
  String get playerTooltipLockLandscape => 'Ŝlosu pejzaĝon';

  @override
  String get playerTooltipUnlockOrientation => 'Permesu rotacion';

  @override
  String get playerTooltipPrevious => 'Antaŭa';

  @override
  String get playerTooltipSeekBack => 'Serĉu reen';

  @override
  String get playerTooltipSeekForward => 'Serĉu antaŭen';

  @override
  String get playerTooltipMinimize => 'Minimumigu ludilon';

  @override
  String get miniPlayerOpenPlayer => 'Malfermu ludilon';

  @override
  String get contextMenuMarkWatched => 'Marki kiel Rigardita';

  @override
  String get contextMenuMarkUnwatched => 'Marki kiel Nerigardita';

  @override
  String get contextMenuAddToFavorites => 'Aldoni al Favoritoj';

  @override
  String get contextMenuRemoveFromFavorites => 'Forigi el Favoritoj';

  @override
  String get contextMenuGoToSeason => 'Iru al la sezono';

  @override
  String get contextMenuGoToSeries => 'Iru al Serio';

  @override
  String get contextMenuHideFromContinueWatching => 'Kaŝi el Daŭre Rigardi';

  @override
  String get contextMenuHideFromNextUp => 'Kaŝi el Sekva';

  @override
  String get contextMenuAddToCollection => 'Aldoni al kolekto';

  @override
  String get contextMenuRemoveFromCollection => 'Forigu el kolekto';

  @override
  String removeFromCollectionConfirm(String item, String collection) {
    return 'Ĉu forigi $item el $collection? La ero restas en via biblioteko.';
  }

  @override
  String get removeFromCollectionFailed => 'Malsukcesis forigi el kolekto';

  @override
  String get settingsAdministrationSubtitle =>
      'Aliru la servilan administradan panelon';

  @override
  String get settingsDynamicContent => 'Dinamika Enhavo';

  @override
  String get settingsDynamicContentSubtitle =>
      'Media Trinkejo kaj vidaj supermetaĵoj';

  @override
  String get settingsAboutSubtitle => 'App-versio, juraj informoj kaj kreditoj';

  @override
  String get settingsSortServersBy => 'Ordigi Servilojn Laŭ';

  @override
  String get settingsLastUsed => 'Laste Uzita';

  @override
  String get settingsAlphabetical => 'Alfabeta';

  @override
  String get settingsAllowSelfSignedCerts =>
      'Permesi memsubskribitajn atestilojn';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'Fidi servilojn uzantajn memsubskribitajn aŭ privat-CA TLS-atestilojn. Ebligu nur por serviloj kiujn vi regas. Ĉi tio malŝaltas atestilvalidigon por ĉiuj konektoj.';

  @override
  String get untrustedServerCertificate =>
      'La atestilo de ĉi tiu servilo ne estas fidinda. Se ĝi estas via propra servilo kaj uzas memsubskribitan aŭ privatan atestilon, vi povas permesi ĝin ĉi tie.';

  @override
  String get clientCertTitle => 'Klienta atestilo';

  @override
  String clientCertHost(String host) {
    return 'Atestilo por $host';
  }

  @override
  String get clientCertChooseFile => 'Elektu dosieron';

  @override
  String get clientCertPassword => 'Pasvorto de atestilo';

  @override
  String get clientCertStartUpload => 'Sendu el telefono';

  @override
  String get clientCertUploadHint =>
      'Skanu ĉi tiun kodon per via telefono, aŭ malfermu la adreson en ĝia retumilo, poste elektu la dosieron kaj enigu ĝian pasvorton.';

  @override
  String get clientCertStopUpload => 'Ĉesu atendi';

  @override
  String get clientCertNoFileData => 'Ne eblis legi la dosieron. Provu denove.';

  @override
  String get clientCertPickFailed => 'Ne eblis malfermi la dosierelektilon.';

  @override
  String get clientCertUploadFailed =>
      'Ne eblis lanĉi la alŝutan paĝon. Provu denove.';

  @override
  String get clientCertNoSecureStorage =>
      'Ĉi tiu aparato ne havas sekuran konservejon, do ne eblas konservi la atestilon. En Linux, instalu libsecret kaj provu denove.';

  @override
  String get clientCertDecodeFailed =>
      'Ne eblis legi tiun dosieron kiel atestilon. Certigu, ke ĝi estas dosiero .p12 aŭ .pfx.';

  @override
  String get clientCertWrongPassword =>
      'Tiu pasvorto ne malŝlosas ĉi tiun atestilon.';

  @override
  String get clientCertRequired =>
      'Ĉi tiu servilo bezonas klientan atestilon (mTLS). Aldonu atestilon por ĉi tiu gastiganto por daŭrigi.';

  @override
  String clientCertExpired(String date) {
    return 'La atestilo por ĉi tiu servilo eksvalidiĝis je $date. Anstataŭigu ĝin por daŭrigi.';
  }

  @override
  String get clientCertAddButton => 'Aldonu klientan atestilon';

  @override
  String get settingsClientCertificates => 'Klientaj atestiloj';

  @override
  String get settingsClientCertificatesSubtitle =>
      'Atestiloj, kiujn ĉi tiu aplikaĵo prezentas al serviloj postulantaj tion (mTLS)';

  @override
  String get clientCertSubject => 'Subjekto';

  @override
  String clientCertExpires(String date) {
    return 'Eksvalidiĝas je $date';
  }

  @override
  String get clientCertReplace => 'Anstataŭigu';

  @override
  String get clientCertAdd => 'Aldonu atestilon';

  @override
  String get clientCertAddHostPrompt =>
      'Kiu servila gastiganto bezonas atestilon?';

  @override
  String get itemBlockedByParentalControls => 'Ĉi tio ne disponeblas';

  @override
  String get blockedRatingsCeilingHint =>
      'Blokado de aĝklasifiko ankaŭ blokas ĉion pli altan.';

  @override
  String get blockedRatingsUnrankedSection => 'Blokas nur sin mem';

  @override
  String get settingsHomePage => 'Hejmpaĝo';

  @override
  String get settingsTwentyFourHourClock => '24-Hora Horloĝo';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Uzu 24-horan formatadon kie ajn la horloĝo montriĝas';

  @override
  String get settingsDateFormat => 'Datoformato';

  @override
  String get settingsDateFormatDescription =>
      'Elektu inter monato-tago, tago-monato aŭ lokaĵara defaŭlto por kalendaraj kaj eldondatoj';

  @override
  String get dateFormatSystem => 'Lokaĵara defaŭlto';

  @override
  String get dateFormatMonthDay => 'Monato / tago (nov. 10)';

  @override
  String get dateFormatDayMonth => 'Tago / monato (10 nov.)';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'Montru la miksbutonon en la navigadbreto';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'Montru la ĝenrojn-butonon en la navigadbreto';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'Montru la plej ŝatatajn butonon en la navigadbreto';

  @override
  String get settingsShowLiveTvButtonInNavigation =>
      'Montru la butonon de rekta televido en la navigbreto kiam la servilo havas bibliotekon de rekta televido';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'Montru la butonon de bibliotekoj en la navigadbreto';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'Montri la butonon de Seerr en la navigbreto';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'Ĉiam montri tekstajn etikedojn en la supra navigbreto';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'Ŝaltu hejmpaĝan videblecon per biblioteko. Rekomencu Moonfin por ke ŝanĝoj efektiviĝu.';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'Media Trinkejo & Lokaj Antaŭrigardoj';

  @override
  String get settingsVisualOverlays => 'Vidaj Supermetaĵoj';

  @override
  String get settingsSeasonalSurprise => 'Sezona Surprizo';

  @override
  String get useNativeEmulator => 'Nativa emulado';

  @override
  String get useNativeEmulatorSubtitle =>
      'Ludu ludojn per nativaj kernoj anstataŭ per la retludilo EmulatorJS';

  @override
  String get emulatorCores => 'Emulilaj kernoj';

  @override
  String get emulatorCoresSubtitle => 'Elŝutu sistemojn por ludi ludojn native';

  @override
  String get emulatorCoresDescription =>
      'Elektu, kiujn sistemojn instali. Kernojn provizas la projekto libretro, kaj ili permesas al ludoj ruliĝi native anstataŭ en retumila vido.';

  @override
  String get emulatorCoreDownloading => 'Elŝutante';

  @override
  String get emulatorCoreUnavailable => 'Nedisponebla por ĉi tiu aparato';

  @override
  String get emulatorCoreDownloadFailed =>
      'Ne eblis elŝuti la kernon. Kontrolu vian konekton kaj provu denove.';

  @override
  String emulatorCoreResetSettings(String system) {
    return 'Restarigu la agordojn de $system al defaŭltoj';
  }

  @override
  String get emulatorCoreSettingsReset => 'Agordoj restarigitaj al defaŭltoj.';

  @override
  String get emulatorCoreResetSettingsFailed =>
      'Ne eblis restarigi la agordojn. Kontrolu vian konekton kaj provu denove.';

  @override
  String get downloadedGames => 'Elŝutitaj ludoj';

  @override
  String get downloadedGamesSubtitle => 'Liberigu spacon uzatan de luddosieroj';

  @override
  String get downloadedGamesDescription =>
      'Ludoj estas kopiataj al ĉi tiu aparato antaŭ ludado. Forigu tiujn, kiujn vi finis, por liberigi spacon. Konservaĵoj restas en la servilo kaj ne estas forigataj.';

  @override
  String get downloadedGamesEmpty =>
      'Ankoraŭ neniuj ludoj estis elŝutitaj al ĉi tiu aparato.';

  @override
  String downloadedGamesTotal(int count, String size) {
    return '$count ludoj, $size';
  }

  @override
  String get removeAllDownloadedGames => 'Forigu ĉiujn';

  @override
  String removeDownloadedGameConfirm(String title) {
    return 'Ĉu forigi la ludon $title el ĉi tiu aparato? Ĝi denove elŝutiĝos la venontan fojon, kiam vi ludos ĝin.';
  }

  @override
  String get removeAllDownloadedGamesConfirm =>
      'Ĉu forigi ĉiujn elŝutitajn ludojn el ĉi tiu aparato? Ili denove elŝutiĝos la venontan fojon, kiam vi ludos ilin.';

  @override
  String get settingsHigh => 'Alta';

  @override
  String get settingsLow => 'Malalta';

  @override
  String get settingsCustomPath => 'Propra Vojo';

  @override
  String get settingsEnterDownloadFolderPath =>
      'Enigu la vojon de elŝuta dosierujo';

  @override
  String get settingsConcurrentDownloads => 'Samtempaj Elŝutoj';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'Maksimuma nombro da eroj por elŝuti samtempe.';

  @override
  String get settingsAppInfo => 'INFORMOJ DE APLIKAĴO';

  @override
  String get settingsReportAnIssue => 'Raportu Problemon';

  @override
  String get settingsReportAnIssueSubtitle =>
      'Malfermu la temo-spurilon en GitHub';

  @override
  String get settingsJoinDiscord => 'Aliĝu al Discord';

  @override
  String get settingsJoinDiscordSubtitle => 'Babilu kun la komunumo';

  @override
  String get settingsJoinTheDiscord => 'Aliĝu al la Discord';

  @override
  String get settingsSupportMoonfin => 'Subtenu Moonfin';

  @override
  String get settingsSupportMoonfinSubtitle => 'Donacu kafon al la programisto';

  @override
  String get settingsLegal => 'LEGALE';

  @override
  String get settingsLicenses => 'Licencoj';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'Malfermfontaj licencaj avizoj';

  @override
  String get settingsPrivacyPolicy => 'Privateca Politiko';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Kiel Moonfin pritraktas viajn datumojn';

  @override
  String get settingsCheckForUpdates => 'Kontrolu ĝisdatigojn';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'Kontrolu la plej novan eldonon de Moonfin';

  @override
  String get settingsBoth => 'Ambaŭ';

  @override
  String get settingsShuffleContentTypeFilter =>
      'Miksi Enhavan Tipon Filtrilon';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'Sondaj spuroj, prilaborado kaj trapasaj elektoj';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'Aŭtomatigita reproduktado kaj sinsekvo';

  @override
  String get settingsSyncplaySubtitle =>
      'Sinkroniga logiko por grupaj kunsidoj';

  @override
  String get settingsSkipIntrosAndOutros =>
      'Ĉu preterpasi enkondukojn kaj aliajn?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return 'Segmentoj de $segment';
  }

  @override
  String get settingsMediaSegmentCountdown =>
      'Antaŭnombrado de aŭdvida segmento';

  @override
  String get settingsProgressBar => 'Progresbreto';

  @override
  String get settingsTimer => 'Tempigilo';

  @override
  String get settingsNone => 'Neniu';

  @override
  String get settingsSkipButtonAutoHide => 'Aŭtomate kaŝi preterpasan butonon';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Aŭtomate kaŝi la butonon por preterpasi enkondukon kaj fintitolojn post kelkaj sekundoj.';

  @override
  String get settingsPromptUser => 'Prompta Uzanto';

  @override
  String get settingsSkip => 'Saltu';

  @override
  String get settingsDoNothing => 'Faru Nenion';

  @override
  String get settingsMaxBitrateDescription =>
      'Limitu la fluan bitrapidecon. Enhavo super ĉi tiu sojlo estos transkodita por konveni.';

  @override
  String get settingsMaxResolutionDescription =>
      'Limigu la maksimuman rezolucion, kiun la ludanto petos. Pli alta rezolucia enhavo estos transkodita malsupren.';

  @override
  String get settingsPlayerZoomDescription =>
      'Kiel video devus esti skalita por konveni la ekranon.';

  @override
  String get settingsPlaybackEngineAndroidTv => 'Ludmotoro (Androida televido)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Elektu la defaŭltan reproduktan motoron ĉe Android TV-aparatoj. Ŝanĝoj validas por la sekva reprodukta sesio.';

  @override
  String get settingsPlaybackEngineMedia3Recommended => 'Media3 (rekomendita)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (heredaĵo)';

  @override
  String get settingsRedetectDisplay => 'Redetektu ekranon';

  @override
  String get settingsRedetectDisplayDescription =>
      'Demandu la televidilon denove, kiujn HDR-formatojn ĝi subtenas. Uzu tion, se titoloj en Dolby Vision aŭ HDR10 estas transkodigataj post kiam la televidilo aŭ ricevilo estis malfrue ŝaltita.';

  @override
  String get settingsDisplayIsSdr => 'Mia televidilo ne subtenas HDR';

  @override
  String get settingsDisplayIsSdrDescription =>
      'Ĉesu anonci subtenon de HDR por ĉi tiu ekrano. Uzu tion nur se la detektado daŭre raportas HDR, kiun via televidilo fakte ne povas montri.';

  @override
  String settingsDisplayRedetected(String formats) {
    return 'Ekrano redetektita: $formats';
  }

  @override
  String get settingsDisplayNoHdrDetected => 'Neniuj HDR-formatoj detektitaj';

  @override
  String get settingsDisplayMarkedSdr => 'Ekrano konservita kiel SDR';

  @override
  String get settingsDolbyVisionFallback => 'Dolby Vision Refalo';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Konduto por Dolby Vision-titoloj sur aparatoj sen Dolby Vision-malkodado.';

  @override
  String get settingsAskEachTime => 'Demandu ĉiufoje';

  @override
  String get settingsPreferHdr10Fallback => 'Preferu HDR10-riparon';

  @override
  String get settingsPreferServerTranscode => 'Preferas servilon transkodi';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision Profile 7 Rekta Ludado';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Kontrolas ĉu Dolby Vision-profilo 7 plibonig-tavolaj fluoj devus direkti ludadon.';

  @override
  String get settingsAutoAftkrtEnabled => 'Aŭtomata';

  @override
  String get settingsEnabledOnThisDevice => 'Ebligita';

  @override
  String get settingsDisabledPreferTranscode => 'Malŝaltita';

  @override
  String get settingsResumeRewindDescription =>
      'Kiam oni rekomencas la reproduktadon (de Daŭrigi Rigardadon aŭ paĝon pri amaskomunikilaro), kiom da sekundoj estu rebobenitaj?';

  @override
  String get settingsUnpauseRewindDescription =>
      'Kiam oni rekomencas la reproduktadon post premado de la paŭzobutono, kiom da sekundoj estu rebobenitaj?';

  @override
  String get settingsSkipBackLengthDescription =>
      'Kiom da sekundoj por salti reen post premado de la rebobenbutono.';

  @override
  String get settingsOneSecond => '1 sekundo';

  @override
  String get settingsThreeSeconds => '3 sekundoj';

  @override
  String get settingsFortyFiveSeconds => '45 sekundoj';

  @override
  String get settingsSixtySeconds => '60 sekundoj';

  @override
  String get settingsSkipForwardLengthDescription =>
      'Kiom da sekundoj salti antaŭen post premado de la rapida antaŭen-butono.';

  @override
  String get settingsHideControlsAfter => 'Kaŝi regilojn post';

  @override
  String get settingsHideControlsAfterDescription =>
      'Kiom longe la regiloj de la ludilo restas sur la ekrano post via lasta butonpremo, tuŝo aŭ musmovo.';

  @override
  String get settingsHdrControlsDimming => 'Malheligi regilojn en HDR';

  @override
  String get settingsHdrControlsDimmingDescription =>
      'Blanko ŝajnas multe pli hela apud HDR-video, do la ludregiloj malheliĝas je tiom dum ludado.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'Bitstream AC3 al ekstera malĉifrilo';

  @override
  String get settingsCinemaMode => 'Kina Reĝimo';

  @override
  String get settingsCinemaModeSubtitle =>
      'Ludu antaŭfilmojn/antaŭrulojn antaŭ ĉefa funkcio';

  @override
  String get settingsCinemaModeEpisodes => 'Kineja reĝimo por epizodoj';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Ankaŭ ludi antaŭfilmetojn antaŭ televidaj epizodoj';

  @override
  String get settingsNextUpDisplayDescription =>
      'Plilongigita montras plenan karton kun epizoda arto kaj priskribo. Minimumo montras kompaktan retronombradon. Malŝaltita tute kaŝas la promptilon.';

  @override
  String get settingsShort => 'Mallonga';

  @override
  String get settingsLong => 'Longe';

  @override
  String get settingsVeryLong => 'Tre Longa';

  @override
  String get settingsVideoStartDelay => 'Video Komenco Prokrasto';

  @override
  String settingsMillisecondsValue(int value) {
    return '$value ms';
  }

  @override
  String get settingsLiveTvDirect => 'Viva Televido Rekta';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'Ebligu rektan ludadon por Live TV';

  @override
  String get settingsOpenGroups => 'Malfermu Grupojn';

  @override
  String get settingsOpenGroupsSubtitle =>
      'Kreu, aliĝu aŭ administru grupojn de SyncPlay';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay Ebligita';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'Ebligu funkciojn por gruprigardado';

  @override
  String get settingsSyncplayButton => 'SyncPlay Butono';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'Montru la butonon SyncPlay sur la navigadbreto';

  @override
  String get settingsSyncplayAdvancedCorrection => 'Altnivela Korekto';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'Ebligu fajnan sinkronigan logikon';

  @override
  String get settingsSyncplaySyncCorrection => 'Sinkronigi Korekton';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'Aŭtomate ĝustigu reproduktadon por resti sinkronigita';

  @override
  String get settingsSyncplaySpeedToSync => 'Rapido por Sinkronigi';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'Uzu reproduktadrapidecon por sinkronigi';

  @override
  String get settingsSyncplaySkipToSync => 'Saltu al Sinkronigi';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'Uzu serĉadon por sinkronigi';

  @override
  String get settingsSyncplayMinimumSpeedDelay => 'Minimuma Rapida Prokrasto';

  @override
  String get settingsSyncplayMaximumSpeedDelay => 'Maksimuma Rapida Prokrasto';

  @override
  String get settingsSyncplaySpeedDuration => 'Rapida Daŭro';

  @override
  String get settingsSyncplayMinimumSkipDelay => 'Minimuma Skip Prokrasto';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay Ekstra Offset';

  @override
  String get onNow => 'Sur Nun';

  @override
  String get collections => 'Kolektoj';

  @override
  String get lastPlayed => 'Laste Ludita';

  @override
  String libraryNameWithServer(String libraryName, String serverName) {
    return '$libraryName ($serverName)';
  }

  @override
  String latestLibraryName(String libraryName) {
    return 'Plej nova $libraryName';
  }

  @override
  String recentlyReleasedLibraryName(String libraryName) {
    return 'Lastatempe eldonita $libraryName';
  }

  @override
  String get autoplayNextEpisode => 'Aŭtomate Ludo Sekva Epizodo';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'Aŭtomate ludu la sekvan epizodon kiam disponebla.';

  @override
  String get skipSilenceTitle => 'Saltu silenton';

  @override
  String get skipSilenceSubtitle =>
      'Aŭtomate preterlasu silentajn aŭdsegmentojn kiam subtenata de la fluo.';

  @override
  String get allowExternalAudioEffectsTitle => 'Permesu eksterajn sonefikojn';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'Permesu al aplikaĵoj de ekvalizilo kaj efektoj (ekz. Wavelet) alligi al Media3 reproduktaj sesioj.';

  @override
  String get disableTunnelingTitle => 'Malebligu tuneladon';

  @override
  String get disableTunnelingSubtitle =>
      'Devigi ne-tunelitan reproduktadon. Utila sur aparatoj kun tunelaj audio/video malkontinuecoj.';

  @override
  String get enableTunnelingTitle => 'Ebligi tunuladon';

  @override
  String get enableTunnelingSubtitle =>
      'Altnivela. Direktas aŭdion kaj videon tra kunligita aparatara vojo. Malŝaltita defaŭlte ĉar ĝi kaŭzas aŭdiajn/videajn interrompojn sur kelkaj aparatoj.';

  @override
  String get mapDolbyVisionP7Title => 'Mapu Dolby Vision profilon 7 al HEVC';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'Ludu Dolby Vision profilon 7 fluojn kiel HDR10-kongrua HEVC sur ne-DV-aparatoj.';

  @override
  String get stripDolbyVisionHdr10PlusTitle =>
      'Ludu Dolby Vision kun HDR10+ kiel HDR10+';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'Forigu la tavolon de Dolby Vision el videoj, kiuj ankaŭ havas HDR10+. Ŝaltu tion, se tiuj videoj ludiĝas kun sono, sed kun nigra ekrano.';

  @override
  String get subtitlesUseEmbeddedStyles => 'Uzu enigitajn subtitolojn';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'Apliki kolorojn, tiparojn kaj poziciigon enigitan en la subtitolon. Malebligu uzi viajn subtitolajn stilpreferojn anstataŭe.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'Uzu enkorpigitajn subtitolaj tiparoj';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'Apliku tipargrandajn sugestojn enkonstruitajn en la subtitola trako. Malebligu uzi la subtitolon de viaj stilaj preferoj.';

  @override
  String get showMediaDetailsOnLibraryPage => 'Montri aŭdvidajn detalojn';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'Montri detalojn de la elektita ero ĉe la supro de bibliotekaj paĝoj.';

  @override
  String get libraryCardTitles => 'Titoloj sub afiŝoj';

  @override
  String get libraryCardTitlesDescription =>
      'Montru la titolon kaj detalojn de ĉiu ero sub ĝia bildo en bibliotekaj kradoj.';

  @override
  String get useDetailedSubHeadings => 'Uzu Detalaj Sub-Titoloj';

  @override
  String get useDetailedSubHeadingsDescription =>
      'Montru detalan aŭ minimuman subvicon sur Bibliotekaj paĝoj.';

  @override
  String get savedThemesDeleteDialogTitle => 'Ĉu forigi konservitan temon?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'Ĉu forigi \"$themeName\" el ĉi tiu aparatkaŝmemoro?';
  }

  @override
  String get themeStore => 'Temvendejo';

  @override
  String get themeStoreSubtitle => 'Foliumi kaj konservi komunumajn temojn';

  @override
  String get themeStoreDescription =>
      'Konservu temon por uzi ĝin kiel viajn aliajn konservitajn temojn.';

  @override
  String get themeStoreEmpty => 'Neniuj temoj estas disponeblaj nun.';

  @override
  String get themeStoreLoadFailed =>
      'Ne eblis ŝargi la Temvendejon. Kontrolu vian konekton kaj reprovu.';

  @override
  String get themeStoreSave => 'Konservi';

  @override
  String get themeStoreSaveAndApply => 'Konservi kaj apliki';

  @override
  String get themeStoreSaved => 'Konservita';

  @override
  String get themeStoreInvalidMessage => 'Ĉi tiu temo ne povis esti ŝargita.';

  @override
  String get themeStoreNetworkErrorMessage =>
      'Ne eblis elŝuti ĉi tiun etoson. Kontrolu vian konekton kaj provu denove.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return 'Konservis \"$themeName\".';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return 'Forigita \"$themeName\" de ĉi tiu aparato.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return 'Ne eblis forigi \"$themeName\".';
  }

  @override
  String get savedThemesTitle => 'Konservitaj temoj';

  @override
  String get savedThemesEmpty =>
      'Neniuj konservitaj temoj estis trovitaj por ĉi tiu servilo.';

  @override
  String get savedThemesListDescription =>
      'Etosoj el via servilo kaj tiuj, kiujn vi konservis el la Etosvendejo. Nur etosoj el la Etosvendejo povas esti forigitaj ĉi tie.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • Nuntempe aktiva';
  }

  @override
  String get savedThemesDeleteTooltip => 'Forigu konservitan temon';

  @override
  String get savedThemesManageSubtitle =>
      'Administru elŝutitajn kromtemojn sur ĉi tiu aparato';

  @override
  String get themePreview => 'Antaŭrigardo';

  @override
  String get themePreviewKeep => 'Konservu';

  @override
  String get themePreviewRevert => 'Restarigu';

  @override
  String themeLayoutPromptTitle(String themeName) {
    return '$themeName havas propran aranĝon';
  }

  @override
  String themeLayoutPromptMessage(String settings) {
    return 'Ĉu uzi ĝian aranĝon ankaŭ en ĉi tiu aparato? Ĝi ŝanĝas: $settings.';
  }

  @override
  String get themeLayoutUse => 'Uzu ĝian aranĝon';

  @override
  String get themeLayoutKeepMine => 'Konservu la miajn';

  @override
  String get themeLayoutRestore => 'Restarigu mian antaŭan aranĝon';

  @override
  String get themeLayoutScreens => 'Aranĝo de la detalpaĝo';

  @override
  String get themeLayoutMediaBar => 'Aranĝo de la mediobreto';

  @override
  String get themeScreenLayouts => 'Uzi la aranĝon de la etoso';

  @override
  String themeMediaBarLayoutSubtitle(String themeName) {
    return '$themeName aranĝas la enhavbreton laŭ sia propra maniero, anstataŭ uzi la supran reĝimon';
  }

  @override
  String themeScreenLayoutsSubtitle(String themeName) {
    return '$themeName aranĝas ĉi tiun paĝon laŭ sia propra maniero, anstataŭ uzi la supran stilon';
  }

  @override
  String get themeEditor => 'Temo-Redaktilo';

  @override
  String get themeEditorSubtitle =>
      'Malfermu la Moonfin Temo-Redaktilon en via retumilo';

  @override
  String get homeScreen => 'Hejma Ekrano';

  @override
  String get bottomBar => 'Malsupra Trinkejo';

  @override
  String get homeRowsStyleClassic => 'Klasika';

  @override
  String get homeRowsStyleModern => 'Moderna';

  @override
  String get homeRowsStyleCarousel => 'Karuselo';

  @override
  String get homeRowsSection => 'Hejmaj Vicoj';

  @override
  String get rowsType => 'Vicoj Tipo';

  @override
  String get rowsTypeDescription =>
      'Klasika konservas po-vican bildspecon kaj informan tegmenton. Modernaj uzoj portret-al-fono vicoj.';

  @override
  String get modernCardsOnMyMediaRow =>
      'Modernaj kartoj en la vico Miaj amaskomunikiloj';

  @override
  String get modernCardsOnMyMediaRowDescription =>
      'Montru personigeblajn afiŝojn, kiuj pligrandiĝas ĉe fokuso. Malŝaltu por ĉiam montri horizontalan bildeton.';

  @override
  String get homeRowsAllRows => 'Ĉiuj vicoj';

  @override
  String get homeRowsAllRowsTypeDescription =>
      'Vicoj agorditaj al “Laŭ ĉiuj vicoj” uzas ĉi tion';

  @override
  String get homeRowsAllRowsImageTypeDescription =>
      'Kartbildo por vicoj agorditaj al “Laŭ ĉiuj vicoj”';

  @override
  String get homeRowTypeCarouselDescription => 'Detalpanelo sub la vico';

  @override
  String get homeRowTypeModernDescription =>
      'Mallonga informlinio sub la karto';

  @override
  String get homeRowTypeClassicDescription =>
      'Elektu bildtipon, detaloj supre de Hejmo';

  @override
  String get homeRowTypeClassicPlainDescription =>
      'Kartoj konservas sian formon, sen detaloj';

  @override
  String get homeRowFollowAllRows => 'Laŭ ĉiuj vicoj';

  @override
  String homeRowFollowAllRowsNow(String type) {
    return '$type nun';
  }

  @override
  String homeRowFollowAllRowsLine(String type) {
    return 'Laŭ ĉiuj vicoj ($type)';
  }

  @override
  String get homeRowDetailsOn => 'Detaloj ŝaltitaj';

  @override
  String get homeRowDetailsOff => 'Detaloj malŝaltitaj';

  @override
  String get homeRowDetailsCarouselDescription =>
      'Montru detalojn de la fokusita ero en la panelo sub la vico';

  @override
  String get homeRowDetailsModernDescription =>
      'Montru taksojn kaj resumon de la fokusita ero sub ĝia karto';

  @override
  String get homeRowDetailsClassicDescription =>
      'Montru detalojn de la fokusita ero supre de Hejmo';

  @override
  String get homeRowImageTypeDescription => 'Kartbildo por ĉi tiu vico';

  @override
  String get homeRowOptions => 'Opcioj';

  @override
  String get homeRowShowOnHome => 'Montru en Hejmo';

  @override
  String get homeRowMusicNote =>
      'Muzikaj vicoj konservas kvadratajn kovrilojn kaj neniam montras detalojn, do Karuselo, Bildtipo kaj Detaloj ne estas ofertataj ĉi tie.';

  @override
  String get homeRowMyMediaNote =>
      'Mia enhavo konservas siajn bibliotekajn kahelojn kaj neniam montras detalojn, do Karuselo, Bildtipo kaj Detaloj ne estas ofertataj ĉi tie.';

  @override
  String get homeRowMergedNextUpNote =>
      'Kunfandita kun Daŭrigi rigardadon, kiu difinas la aspekton de ĉi tiu vico.';

  @override
  String get sortOrder => 'Ordigo';

  @override
  String get ascending => 'Kreska';

  @override
  String get descending => 'Malkreskanta';

  @override
  String get displayFavoritesRows => 'Montru Favoritajn Vicojn';

  @override
  String get displayFavoritesRowsSubtitle =>
      'Montru Ŝatatajn Filmojn, Seriojn kaj aliajn ŝatatajn vicojn en Hejmaj Sekcioj.';

  @override
  String get favoritesRowSorting => 'Ŝtata Ordigo de Vico';

  @override
  String get favoritesRowSortingDescription =>
      'Ordigu la Vicojn de Ŝtatatoj laŭ dato de aldonita, eldondato, alfabete kaj pli.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Ordigu vicojn de plej ŝatataj kreske aŭ malkreske.';

  @override
  String get displayCollectionsRows => 'Vidigu Kolektoj Vicoj';

  @override
  String get displayCollectionsRowsSubtitle =>
      'Montru vicojn de Kolektoj en Hejmaj Sekcioj.';

  @override
  String get collectionsRowSorting => 'Kolektoj Vico Ordigo';

  @override
  String get collectionsRowSortingDescription =>
      'Ordigi la vicojn de Kolektoj laŭ dato de aldonita, eldondato, alfabete kaj pli.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Ordigu vicojn de kolektoj kreske aŭ malkreske.';

  @override
  String get collectionsRowShowEpisodes => 'Montru unuopajn epizodojn';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Etendu televidseriojn por montri ĉiun epizodon aparte.';

  @override
  String get displayGenresRows => 'Montru Ĝenrojn Vicoj';

  @override
  String get displayGenresRowsSubtitle =>
      'Montru Ĝenrajn vicojn en Hejmaj Sekcioj.';

  @override
  String get genresRowSorting => 'Ĝenroj Vico Ordigo';

  @override
  String get genresRowSortingDescription =>
      'Ordigu Ĝenrajn vicojn laŭ dato de aldonita, eldondato, alfabete kaj pli.';

  @override
  String get genresRowSortOrderDescription =>
      'Ordigu vicojn de ĝenroj kreske aŭ malkreske.';

  @override
  String get genresRowItems => 'Ĝenroj Vico Eroj';

  @override
  String get genresRowItemsDescription =>
      'Montru Filmojn, Seriojn aŭ ambaŭ en Ĝenraj vicoj.';

  @override
  String get displayStudiosRows => 'Montru vicon de studioj';

  @override
  String get displayStudiosRowsSubtitle =>
      'Montru vicon de studioj en sekcioj de Hejmo.';

  @override
  String get sinceYouWatched => 'Ĉar vi rigardis';

  @override
  String get sinceYouWatchedRowTitle => 'Ĉar vi rigardis';

  @override
  String sinceYouWatchedItemRowTitle(String title) {
    return 'Ĉar vi rigardis \"$title\"';
  }

  @override
  String sinceYouWatchedRowNumber(int number) {
    return 'Vico \"Ĉar vi rigardis\" $number';
  }

  @override
  String get displaySinceYouWatchedRows => 'Montru vicojn \"Ĉar vi rigardis\"';

  @override
  String get displaySinceYouWatchedRowsSubtitle =>
      'Montru kaj agordu vicojn \"Ĉar vi rigardis\" en la sekcioj de Hejmo.';

  @override
  String get sinceYouWatchedSource => 'Fonto de rekomendoj';

  @override
  String get sinceYouWatchedSourceDescription =>
      'Elektu rekomendfonton (propra loka algoritmo de Moonfin, rekomendoj de via mediaservilo, aŭ similecaj metrikoj de TMDb. Noto: retaj rekomendoj postulas integriĝon kun Seerr).';

  @override
  String get sinceYouWatchedSourceLocal => 'Moonfin Recommends';

  @override
  String get sinceYouWatchedSourceServer => 'Rekomendoj de la servilo';

  @override
  String get sinceYouWatchedSourceOnline => 'TMDb-simileco';

  @override
  String get sinceYouWatchedSourceType => 'Fonta tipo';

  @override
  String get sinceYouWatchedSourceTypeDescription =>
      'Elektu specon de eroj por rekomendi';

  @override
  String get sinceYouWatchedSourceItem => 'Fonta ero';

  @override
  String get sinceYouWatchedSourceItemDescription =>
      'Elektu, sur kiu fonta ero bazi rekomendojn';

  @override
  String get sinceYouWatchedRecentlyWatched => 'Lastatempe rigarditaj';

  @override
  String get sinceYouWatchedNumRows => 'Nombro da aldonotaj vicoj';

  @override
  String get sinceYouWatchedNumRowsDescription =>
      'Elektu, kiom da vicoj \"Ĉar vi rigardis\" montri (1-5)';

  @override
  String get sinceYouWatchedIncludeWatched => 'Inkluzivi antaŭe rigarditajn';

  @override
  String get sinceYouWatchedIncludeWatchedSubtitle =>
      'Inkluzivi rigarditajn erojn en rekomendoj';

  @override
  String get studiosRowSorting => 'Ordigo de studia vico';

  @override
  String get studiosRowSortingDescription =>
      'Vico de studioj laŭ nomo, lastatempe aldonitaj, kaj pli.';

  @override
  String get studiosRowSortOrderDescription =>
      'Elektu kreskantan aŭ malkreskantan ordigon.';

  @override
  String get selectStudiosToInclude => 'Elektu inkluzivotajn studiojn';

  @override
  String get selectStudiosToIncludeDescription =>
      'Elektu, kiuj studioj estu inkluzivitaj en la hejma vico.';

  @override
  String get selectAllStudios => 'Elektu Ĉiujn';

  @override
  String get deselectAllStudios => 'Malelektu ĉiujn';

  @override
  String get tvStudiosFilter => 'Televidaj studioj';

  @override
  String get movieStudiosFilter => 'Filmstudioj';

  @override
  String get selectedStudiosFilter => 'Elektitaj studioj';

  @override
  String get unselectedStudiosFilter => 'Neelektitaj studioj';

  @override
  String get filtersHeader => 'Filtriloj';

  @override
  String get showHeader => 'Montru';

  @override
  String get displayPlaylistsRows => 'Montri vicojn de ludlistoj';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'Montri vicojn de ludlistoj en Hejmaj Sekcioj.';

  @override
  String get playlistsRowSorting => 'Ordigo de vicoj de ludlistoj';

  @override
  String get playlistsRowSortingDescription =>
      'Ordigi vicojn de ludlistoj laŭ aldondato, eldondato, alfabete kaj pli.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Ordigu vicojn de ludlistoj kreske aŭ malkreske.';

  @override
  String get playlistsRowShowEpisodes => 'Montru unuopajn epizodojn';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Etendu televidseriojn por montri ĉiun epizodon aparte.';

  @override
  String get displayAudioRows => 'Montri aŭdiajn vicojn';

  @override
  String get displayAudioRowsSubtitle =>
      'Montri aŭdiajn vicojn en Hejmaj Sekcioj.';

  @override
  String get audioRowsSorting => 'Ordigo de aŭdiaj vicoj';

  @override
  String get audioRowsSortingDescription =>
      'Ordigi aŭdiajn vicojn laŭ aldondato, eldondato, alfabete kaj pli.';

  @override
  String get audioRowsSortOrderDescription =>
      'Ordigu aŭdiajn vicojn kreske aŭ malkreske.';

  @override
  String get sorting => 'Ordigo';

  @override
  String get imdbRowsSorting => 'Ordigo de IMDb-vicoj';

  @override
  String get imdbRowsSortingDescription =>
      'Ordigu IMDb-vicojn laŭ nomo, eldondato, takso kaj pli.';

  @override
  String get imdbRowsSortOrderDescription =>
      'Ordigu IMDb-vicojn en kreska aŭ malkreska ordo.';

  @override
  String get tmdbRowsSorting => 'Ordigo de vicoj de TMDB';

  @override
  String get tmdbRowsSortingDescription =>
      'Ordigu vicojn de TMDB laŭ nomo, eldondato, takso kaj pli.';

  @override
  String get tmdbRowsSortOrderDescription =>
      'Ordigu vicojn de TMDB laŭ kreskanta aŭ malkreskanta ordo.';

  @override
  String get seerrRowsSorting => 'Ordigo de Seerr-vicoj';

  @override
  String get seerrRowsSortingDescription =>
      'Ordigu Seerr-vicojn laŭ nomo, eldondato, takso kaj pli.';

  @override
  String get seerrRowsSortOrderDescription =>
      'Ordigu Seerr-vicojn en kreska aŭ malkreska ordo.';

  @override
  String get externalRowSortDefault => 'Defaŭlto (listordo)';

  @override
  String get externalRowSortName => 'Nomo';

  @override
  String get externalRowSortReleaseDate => 'Eldondato';

  @override
  String get externalRowSortRating => 'Takso';

  @override
  String get externalRowSortPopularity => 'Populareco';

  @override
  String get externalRowSortShuffle => 'Miksi';

  @override
  String get audioPlaylists => 'Aŭdiaj ludlistoj';

  @override
  String get appearance => 'Aspekto';

  @override
  String get layout => 'Aranĝo';

  @override
  String get theme => 'Temo';

  @override
  String get keyboard => 'Klavaro';

  @override
  String get navButtons => 'Butonoj';

  @override
  String get rendering => 'Bildigado';

  @override
  String get mpvConfiguration => 'MPV-agordo';

  @override
  String get cardSize => 'Karto Grandeco';

  @override
  String get externalPlayerApp => 'Ekstera ludanta aplikaĵo';

  @override
  String get externalPlayerAppDescription =>
      'Agordu eksteran ludilon por ebligi la eblon ludi per longa premo';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'Montru aplikan elektilon kiam reproduktado komenciĝas.';

  @override
  String get loadingInstalledPlayers => 'Ŝargante instalitajn ludantojn...';

  @override
  String get connection => 'Konekto';

  @override
  String get locallyDecodedCodecs => 'Loke malkoditaj kodekoj';

  @override
  String get transcodeTargetCodecs => 'Celkodekoj por transkodigo';

  @override
  String get passthrough => 'Trapaso';

  @override
  String get supportedOnThisDevice => 'Subtenata sur ĉi tiu aparato';

  @override
  String get notSupportedOnThisDevice => 'Ne Subtenata sur ĉi tiu aparato';

  @override
  String get mediaPlayerBehavior => 'Media Player Konduto';

  @override
  String get playbackEnhancements => 'Plibonigoj de Ludado';

  @override
  String get alwaysOn => 'Ĉiam ŝaltita.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'Anstataŭigi Skip Outro per Next Up Display';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'Montru la kovraĵon Sekva Supre anstataŭ la butonon Saltu Outro.';

  @override
  String get playerRouting => 'Ludanta Vokado';

  @override
  String get preferSoftwareDecoders => 'Preferas programajn malĉifrilojn';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'Uzu FFmpeg (audio) kaj libgav1 (AV1) antaŭ aparataj malĉifriloj. Malebligu se HDMI-aŭdio-transpaso rompas.';

  @override
  String get hevcSoftwareDirectPlay =>
      'Rekta ludado de HEVC (programara malkodado)';

  @override
  String get hevcSoftwareDirectPlaySubtitle =>
      'Ludu HEVC ĝis 1080p el la originala dosiero anstataŭ peti la servilon transkodi ĝin. Ĉi tiu Apple TV malkodas ĝin programare, do pezaj 10-bitaj dosieroj aŭ dosieroj kun alta bitrapido povas ludi malglate.';

  @override
  String get av1SoftwareUhdDirectPlay =>
      'Rekta ludado de 4K AV1 (programara malkodado)';

  @override
  String get av1SoftwareUhdDirectPlaySubtitle =>
      'Ludu AV1 super 1080p, inkluzive de HDR10, el la originala dosiero anstataŭ peti la servilon transkodi ĝin. Ĉi tiu aparato malkodas AV1 programare, do pezaj dosieroj en 4K aŭ kun alta bitrapido povas ludi malglate.';

  @override
  String get cadenceSlowdown => 'Glata 24 fps sur televidilo de 60 Hz';

  @override
  String get cadenceSlowdownSubtitle =>
      'Kiam kongruigo de bildrapido estas malŝaltita, ludu videon de 24 fps je 0,1% pli malrapide, por ke ĝi kongruu kun la televidilo sen perditaj kadroj. Ne uzata, kiam aŭdio estas trapasigata al ricevilo.';

  @override
  String get upscaleLowResolutionVideo => 'Pliskaligu videon sub 1080p';

  @override
  String get upscaleLowResolutionVideoSubtitle =>
      'Pliakrigas videojn en SD kaj 720p por adaptiĝi al via ekrano. Postulas iOS, tvOS aŭ macOS 26 kaj uzas pli da energio. HDR kaj Dolby Vision ludas kiel kutime.';

  @override
  String get upscaleFullHdVideo => 'Pliskaligu videon de 1080p';

  @override
  String get upscaleFullHdVideoSubtitle =>
      'Pliakrigas videon en 1080p sur ekranoj super 1080p, kiel 4K-televidilo. Postulas iOS, tvOS aŭ macOS 26 kaj uzas pli da energio. En Apple TV, Dolby Atmos en Dolby Digital Plus ludas kiel ordinara ĉirkaŭsono.';

  @override
  String get upscaleAnimationLineArt =>
      'Pliskaligu animeon per liniarta skalilo';

  @override
  String get upscaleAnimationLineArtSubtitle =>
      'Uzas skalilon kreitan por desegnita animacio ĉe animaciaj serioj kaj ĉio en la ĝenro Anime, ĝis 1080p. Postulas iOS, tvOS aŭ macOS 26 kaj uzas pli da energio.';

  @override
  String get hdrToneMapping => 'Tonmapado de HDR';

  @override
  String get hdrToneMappingDescription =>
      'Agordu ĉi tion al la pinta heleco de via ekrano, kaj titoloj en HDR10 mastritaj pli hele tonmapiĝas al ĝi en Moonfin anstataŭ fare de la ekrano. Postulas tvOS aŭ macOS 26. Dolby Vision kaj HDR10+ ludas kiel kutime. En Apple TV, Dolby Atmos en Dolby Digital Plus ludas kiel ordinara ĉirkaŭsono.';

  @override
  String get binauralHeadphones => 'Binaŭra aŭdio por kapaŭskultiloj';

  @override
  String get binauralHeadphonesSubtitle =>
      'Ludas aŭdion 5.1 kaj 7.1 kiel 3D-stereon, por ke ĉirkaŭsono venu de ĉirkaŭ vi. Uzata nur dum kapaŭskultiloj estas konektitaj.';

  @override
  String get atmosSpeakerLayout => 'Aranĝo de laŭtparoliloj por Atmos';

  @override
  String get atmosSpeakerLayoutDescription =>
      'Konservas Dolby Atmos en videoj, kiujn la Apple TV mem malkodas, kiel ekzemple AV1. Elektu la aranĝon de laŭtparoliloj de via ricevilo aŭ sonbreto, aŭ lasu ĝin malŝaltita, se ĝi ne subtenas Atmos.';

  @override
  String get loudnessTarget => 'Cela laŭteco';

  @override
  String get loudnessTargetDescription =>
      'Plilaŭtigas mallaŭte miksitajn filmojn kaj seriojn al egala laŭteco. Ĝi neniam malaltigas la sonon. Dum ĝi estas ŝaltita, Atmos ludas kiel ordinara ĉirkaŭsono kaj trapasigo estas malŝaltita.';

  @override
  String get loudnessTargetStandard => 'Norma (-24 LUFS)';

  @override
  String get loudnessTargetLoud => 'Laŭta (-16 LUFS)';

  @override
  String get bufferAhead => 'Antaŭbufrado';

  @override
  String get bufferAheadDescription =>
      'Kiom antaŭen video ŝargiĝas dum ludado. Pli helpas ĉe malforta konekto, sed uzas pli da spaco. Rekta televido kaj transkoditaj videoj ne estas trafitaj.';

  @override
  String get bufferAheadWholeVideo => 'Tuta video';

  @override
  String get cadenceTipTitle => 'Ŝaltu kongruigon de bildrapido';

  @override
  String get cadenceTipMessage =>
      'Ĉi tiu video ne povas ludi glate ĉe la nuna refreŝiga rapido de via televidilo. En via Apple TV, malfermu Agordoj > Video kaj aŭdio > Kongruigo de enhavo kaj ŝaltu \"Kongruigo de bildrapido\".';

  @override
  String get cadenceTipSlowdownHint =>
      'Aŭ ŝaltu \"Glata 24 fps sur televidilo de 60 Hz\" en Moonfin sub Ludado > Kvalito kaj malkodado.';

  @override
  String get useExternalPlayer => 'Uzu eksteran ludilon';

  @override
  String get useExternalPlayerSubtitle =>
      'Malfermu videoludadon en via elektita ekstera programo en Android TV.';

  @override
  String get externalPlayerLiveTvOnly => 'Nur rekta televido';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'Uzu la eksteran ludilon por rekta televido kaj tenu ĉion alian en la enkonstruita ludilo.';

  @override
  String get automaticQueuing => 'Aŭtomata Vidovico';

  @override
  String get preferSdhSubtitles => 'Preferu SDH-subtekstojn';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Priorigu SDH/CC-subtitolojn dum aŭtomata elekto.';

  @override
  String get preferTextSubtitles => 'Preferu tekstajn subtitolojn';

  @override
  String get preferTextSubtitlesSubtitle =>
      'Prioritatigu tekstbazitajn subtitolojn (SRT, VTT) super bildbazitaj formatoj (PGS, VobSub).';

  @override
  String get preferExternalSubtitles => 'Preferu eksterajn subtitolojn';

  @override
  String get preferExternalSubtitlesSubtitle =>
      'Prioritatigu eksterajn subtitoldosierojn super enkonstruitaj trakoj.';

  @override
  String get rewindSubtitles => 'Subtitoloj post mallonga retroiro';

  @override
  String get rewindSubtitlesDescription =>
      'Kiam subtitoloj estas malŝaltitaj, retroiro de 30 sekundoj aŭ malpli montras ilin ĝis la ludado atingas la antaŭan punkton.';

  @override
  String get quickSubtitleToggle => 'Rapida baskulo de subtitoloj';

  @override
  String get quickSubtitleToggleDescriptionTv =>
      'Premu Supren dum la regiloj estas kaŝitaj aŭ mallonge premu la butonon CC sur la teleregilo por ŝalti aŭ malŝalti subtitolojn. Longe premu CC por elekti trakon.';

  @override
  String get quickSubtitleToggleDescriptionMobile =>
      'Frapetu la subtitolan butonon por ŝalti aŭ malŝalti subtitolojn. Longe premu ĝin por elekti trakon.';

  @override
  String get quickSubtitleToggleDescriptionDesktop =>
      'Premu C aŭ alklaku la subtitolan butonon por ŝalti aŭ malŝalti subtitolojn. Longe premu la butonon por elekti trakon.';

  @override
  String get quickSubtitleToggleToast => 'Sciigo pri subtitola baskulo';

  @override
  String get quickSubtitleToggleToastDescription =>
      'Montru mallongan sciigon dum rapida baskuligo de subtitoloj.';

  @override
  String get playerSubtitlesOff => 'Subtitoloj: Malŝaltitaj';

  @override
  String playerSubtitlesOn(String track) {
    return 'Subtitoloj: $track';
  }

  @override
  String get playerNoSubtitlesAvailable => 'Neniuj subtitoloj disponeblaj';

  @override
  String get webDiagnostics => 'Reta diagnozo';

  @override
  String get webDiagnosticsTitle => 'Moonfin Reteja Diagnozo';

  @override
  String get webDiagnosticsIntro =>
      'Uzu ĉi tiun paĝon por diagnozi problemojn pri retumila konektebleco (CORS, miksita enhavo kaj malkovraj agordoj).';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'Detektita Miksenhava Fiasko';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'Detektita CORS/Preflight Fiasko';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Moonfin detektis HTTPS-paĝon provantan voki HTTP-servilan URL. Retumiloj blokas ĉi tiun peton antaŭ ol ĝi atingas vian servilon.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Moonfin detektis fiaskon de peto-nivela foliumilo, kiu estas kutime kaŭzita de mankantaj CORS aŭ antaŭflugaj kaplinioj sur la amaskomunikila servilo.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'Cela URL: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'Detalo: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext => 'Nuna Rultempa Kunteksto';

  @override
  String get webDiagnosticsOrigin => 'Origino';

  @override
  String get webDiagnosticsScheme => 'Skemo';

  @override
  String get webDiagnosticsPluginMode => 'Kromprogramo-Reĝimo';

  @override
  String get webDiagnosticsWebRtcScan => 'WebRTC-Skanado';

  @override
  String get webDiagnosticsForcedServerUrl => 'Devigita Servilo URL';

  @override
  String get webDiagnosticsDefaultServerUrl => 'Defaŭlta Servila URL';

  @override
  String get webDiagnosticsDiscoveryProxyUrl => 'Malkovra Prokura URL';

  @override
  String get notConfigured => 'ne agordita';

  @override
  String get webDiagnosticsMixedContent => 'Miksita Enhavo';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'Ĉi tiu paĝo estas ŝarĝita per HTTPS, sed unu aŭ pluraj agorditaj URL-oj estas HTTP. Retumiloj blokas HTTPS-paĝojn de voki HTTP-APIojn.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'Ripari: servu vian amaskomunikilaron aŭ prokuran finpunkton per HTTPS, aŭ ŝarĝu Moonfin per HTTP nur en fidindaj lokaj retoj.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'Neniu evidenta miksenhava agordo detektita de nunaj rultempaj agordoj.';

  @override
  String get webDiagnosticsCorsChecklist => 'Kontrollisto de CORS';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Permesu la retumilon originon en Aliro-Kontrolo-Allow-Origino.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Inkluzivi Rajtigon, X-Emby-Ratorigo, kaj X-Emby-Token en Access-Control-Allow-Headers.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• Ekspozi Enhavo-Gamoj kaj Akceptu-Gamoj por streaming kaj serĉi konduton.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• Resendu 204 al OPCIOJ antaŭflugpetoj.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'Ekzempla Kapa Fragmento (nginx-stila)';

  @override
  String get note => 'Notu';

  @override
  String get webDiagnosticsNonWebNote =>
      'Ĉi tiu diagnoza vojo estas destinita por TTT-konstruaĵoj. Se vi vidas ĉi tion sur alia platformo, ĉi tiuj ĉekoj eble ne aplikiĝas.';

  @override
  String get backToServerSelect => 'Reen Al Servilo Elektu';

  @override
  String get signOutAllUsers => 'Elsaluti Ĉiuj Uzantoj';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'Mikrofonpermeso estas konstante malakceptita. Ebligu ĝin en sistemaj agordoj.';

  @override
  String get voiceSearchPermissionRequired =>
      'Mikrofona permeso estas bezonata por voĉa serĉo.';

  @override
  String get voiceSearchNoMatch => 'Ne kaptis tion. Provu denove.';

  @override
  String get voiceSearchNoSpeechDetected => 'Neniu parolado detektita.';

  @override
  String get voiceSearchMicrophoneError => 'Mikrofono eraro.';

  @override
  String get voiceSearchNeedsInternet => 'Voĉa serĉo bezonas interreton.';

  @override
  String get voiceSearchServiceBusy =>
      'Voĉa servo estas okupata. Provu denove.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'Mikrofonpermeso estas konstante malakceptita.';

  @override
  String get microphonePermissionDenied =>
      'Mikrofonpermeso estas malakceptita.';

  @override
  String get speechRecognitionUnavailable =>
      'Parola rekono ne disponeblas en ĉi tiu aparato.';

  @override
  String get openIosRoutePicker => 'Malfermu iOS-itineran elektilon';

  @override
  String get airPlayRoutePickerUnavailable =>
      'AirPlay itinero-elektilo ne estas disponebla en ĉi tiu aparato.';

  @override
  String get videos => 'Videoj';

  @override
  String get programs => 'Programoj';

  @override
  String get songs => 'Kantoj';

  @override
  String get photoAlbums => 'Fotoalbumoj';

  @override
  String get photos => 'Fotoj';

  @override
  String get people => 'Homoj';

  @override
  String get recentlyReleasedEpisodes => 'Lastatempe Eldonitaj Epizodoj';

  @override
  String get watchAgain => 'Spektu Denove';

  @override
  String get guestAppearances => 'Gastaj Aperoj';

  @override
  String get appearancesSeerr => 'Aperoj (Seerr)';

  @override
  String get crewContributionsSeerr => 'Kontribuoj de teamo (Seerr)';

  @override
  String get personWebsite => 'Oficiala retejo';

  @override
  String get watchWithGroup => 'Rigardu kun grupo';

  @override
  String get watchPartyGroupSubtitles => 'Subtitoloj por ĉiuj';

  @override
  String get watchPartyOwnSubtitles => 'Elekto de ĉiu';

  @override
  String get watchPartyLobby => 'En la atendejo';

  @override
  String get watchPartyUpNextLabel => 'Sekve';

  @override
  String get watchPartyRoomSettings => 'Agordoj de la ĉambro';

  @override
  String get watchPartyCodeOrLink => 'Ĉambrokodo aŭ invitligilo';

  @override
  String get watchPartyCopyInvite => 'Kopiu invitligilon';

  @override
  String get watchPartyInviteCopied => 'Invitligilo kopiita';

  @override
  String get watchPartyLetEveryoneVote => 'Permesu al ĉiuj voĉdoni pri filmoj';

  @override
  String get watchPartyVoteHelp =>
      'Aldonu filmojn, pri kiuj ĉiuj povos voĉdoni, poste ludu tiun, kiun vi volas. Vi daŭre elektas televidajn epizodojn.';

  @override
  String get watchPartyGuestVoteHelp =>
      'Voĉdonu pri tio, kion vi volas rigardi. La gastiganto ludos unu.';

  @override
  String get watchPartySearchMovies => 'Serĉu filmojn';

  @override
  String get watchPartyNoSuggestions => 'Ankoraŭ neniuj filmoj por voĉdonado.';

  @override
  String get watchPartySuggested => 'Aldonita al la voĉdono de la rigardfesto';

  @override
  String watchPartyVoteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count voĉoj',
      one: '$count voĉo',
    );
    return '$_temp0';
  }

  @override
  String get watchParty => 'Rigardfesto';

  @override
  String get watchPartyUnavailable => 'Ĉi tiu servilo ne ofertas rigardfeston.';

  @override
  String get watchPartyRoomCode => 'Ĉambrokodo';

  @override
  String get watchPartyStart => 'Komencu rigardfeston';

  @override
  String get watchPartyPickTitle =>
      'Malfermu titolon kaj elektu Rigardu kun grupo por decidi, kion ĉiuj rigardos.';

  @override
  String get watchPartyWaitingForHost =>
      'Atendante, ke la gastiganto elektu ion.';

  @override
  String get watchPartyShareCode =>
      'Aliaj aliĝas per ĉi tiu kodo el sia ekrano Rigardfesto.';

  @override
  String get watchPartyReconnecting => 'Rekonektante...';

  @override
  String get watchPartyOffline => 'eksterreta';

  @override
  String get watchPartyStartForEveryone => 'Komencu por ĉiuj';

  @override
  String watchPartyResumeAt(String time) {
    return 'Daŭrigu ĉe $time';
  }

  @override
  String get watchPartyStartFromBeginning => 'Komencu de la komenco';

  @override
  String watchPartyResumeWhere(String name) {
    return 'Kie $name haltis, la plej frua punkto atingita de iu ĉi tie.';
  }

  @override
  String get watchPartyResumeEarliest =>
      'La plej frua momento, kiun iu ĉi tie atingis.';

  @override
  String get watchPartyResumeYours =>
      'Tie, kie vi ĉesis. Ĉiuj komencas de tie.';

  @override
  String watchPartyResumeNotStarted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count homoj ankoraŭ ne komencis ĝin.',
      one: '1 homo ankoraŭ ne komencis ĝin.',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyBackToLobby => 'Reen al la atendejo';

  @override
  String get watchPartyGuestsCanPause => 'Gastoj povas ludi kaj paŭzigi';

  @override
  String get watchPartyEnd => 'Finu por ĉiuj';

  @override
  String get watchPartyEnded => 'La rigardfesto finiĝis.';

  @override
  String get watchPartyStaged => 'Elektita por la rigardfesto';

  @override
  String watchPartyUpNext(String title) {
    return 'Sekve: $title';
  }

  @override
  String get watchParties => 'SyncPlay Ebligita';

  @override
  String get watchPartyStartWith => 'Komencu rigardfestojn per';

  @override
  String get watchPartyServiceMoonbaseHint =>
      'Babilado, reagoj kaj voĉdonado. Funkcias per Moonbase.';

  @override
  String get watchPartyServiceSyncPlayHint =>
      'La propra de Jellyfin. Amikoj en aliaj apoj de Jellyfin povas aliĝi.';

  @override
  String get watchPartyServiceNote =>
      'Vi povas aliĝi al ĉambroj de ambaŭ tipoj. Ĉi tio nur elektas, kion vi komencas.';

  @override
  String get watchPartyDuringParty => 'Dum rigardfesto';

  @override
  String get watchPartyChatOverlay => 'Montru babilejon super la video';

  @override
  String get watchPartyChatOverlaySubtitle =>
      'Novaj mesaĝoj aperas dum kelkaj sekundoj';

  @override
  String get watchPartyAlerts => 'Avizoj pri rigardfestoj';

  @override
  String get watchPartyAlertsSubtitle =>
      'Sciigu min, kiam iu en ĉi tiu servilo komencas rigardfeston';

  @override
  String get watchPartyJoinWithCode => 'Aliĝu per kodo';

  @override
  String get watchPartyOnThisServer => 'En ĉi tiu servilo';

  @override
  String watchPartyCountOnServer(int count) {
    return '$count en ĉi tiu servilo';
  }

  @override
  String get watchPartyRoomsHint =>
      'Vi bezonas aliron al la ero por aliĝi. Ĉambro fermiĝas, kiam ĝia lasta persono foriras.';

  @override
  String get watchPartyRoomsEmpty =>
      'Disponeblaj rigardfestoj aperas ĉi tie. Ĉu vi havas kodon de iu? Elektu Aliĝu per kodo.';

  @override
  String get watchPartyPasteHint =>
      'Alglui invitligilon ĉi tie ankaŭ funkcias. En telefono, la ligilo malfermas Moonfin rekte en la rigardfeston.';

  @override
  String watchPartyWatchingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rigardas',
      one: '$count rigardas',
    );
    return '$_temp0';
  }

  @override
  String watchPartyHostsParty(String name) {
    return 'Rigardfesto de $name';
  }

  @override
  String get watchPartyEveryoneControlsShort => 'Ĉiuj regas';

  @override
  String get watchPartyVotingNow => 'Voĉdonado pri tio, kion rigardi';

  @override
  String get watchPartyNeedsMoonbase =>
      'Rigardfestoj bezonas Moonbase en ĉi tiu servilo';

  @override
  String get watchPartyNeedsMoonbaseHint =>
      'Petu la administranton de la servilo instali la kromaĵon Moonbase. En Jellyfin, SyncPlay tamen funkcias sen ĝi.';

  @override
  String get watchPartyWrongPin => 'Tiu PIN ne funkciis. Provu denove.';

  @override
  String get watchPartyTooManyTries => 'Tro da provoj. Atendu minuton.';

  @override
  String get watchPartyFull => 'Ĉi tiu rigardfesto estas plena.';

  @override
  String get watchPartyNoSuchCode => 'Neniu ĉambro havas tiun kodon.';

  @override
  String get watchPartyNoAccess =>
      'Vi ne havas aliron al tio, kion ili rigardas.';

  @override
  String get watchPartyRemoved =>
      'La gastiganto forigis vin el la rigardfesto.';

  @override
  String get watchPartyYours => 'Via rigardfesto';

  @override
  String get watchPartyInviteHint =>
      'Algluu ĝin en ajna babilejo. Ĝi malfermas paĝon en ĉi tiu servilo kun butono \"Malfermu en Moonfin\".';

  @override
  String get watchPartySendInvite => 'Sendu la inviton';

  @override
  String get watchPartyScanInvite =>
      'Skanu per via telefono por akiri la invitligilon, kaj sendu ĝin de tie. Aŭ simple kunhavigu la kodon.';

  @override
  String get watchPartyStartsTogether =>
      'Ludu atendas ĉies ludilon, maksimume 10 sekundojn, kaj poste retronombras 3, 2, 1.';

  @override
  String get watchPartyStatusInSync => 'Sinkrona';

  @override
  String get watchPartyStatusCatchingUp => 'Ĝisatingante';

  @override
  String get watchPartyStatusBuffering => 'Bufrante';

  @override
  String get watchPartyStatusNotWatching => 'Ne rigardas';

  @override
  String get watchPartyStatusReady => 'Preta';

  @override
  String get watchPartyStatusJoining => 'Aliĝante';

  @override
  String get watchPartyHost => 'Gastiganto';

  @override
  String watchPartyWaitingFor(String name) {
    return 'Atendante la ludilon de $name';
  }

  @override
  String watchPartyWaitingForCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Atendas $count ludprogramojn',
      one: 'Atendas $count ludprogramon',
    );
    return '$_temp0';
  }

  @override
  String watchPartyStartingAnyway(int seconds) {
    return 'Komenciĝos ĉiuokaze post $seconds s';
  }

  @override
  String get watchPartyStartingTogether => 'Komencante kune';

  @override
  String watchPartyToastPaused(String name) {
    return '$name paŭzis';
  }

  @override
  String watchPartyToastResumed(String name) {
    return '$name daŭrigis';
  }

  @override
  String watchPartyToastSkipped(String name, String time) {
    return '$name saltis al $time';
  }

  @override
  String watchPartyToastJoined(String name) {
    return '$name aliĝis';
  }

  @override
  String watchPartyToastLeft(String name) {
    return '$name foriris';
  }

  @override
  String watchPartyToastSwitched(String name, String title) {
    return '$name ŝanĝis al $title';
  }

  @override
  String get watchPartyToastYouAreHost => 'Vi nun estas la gastiganto';

  @override
  String watchPartyToastNewHost(String name) {
    return '$name nun estas la gastiganto';
  }

  @override
  String get watchPartyToastEveryoneControls =>
      'Ĉiuj nun povas regi la ludadon';

  @override
  String get watchPartyToastHostControls =>
      'Nur la gastiganto nun regas ludadon';

  @override
  String get watchPartyOnlyHostControls =>
      'Nur la gastiganto povas regi ludadon.';

  @override
  String get watchPartyToastReconnecting => 'Rekonektante al la kunrigardo...';

  @override
  String get watchPartyToastReconnected => 'Ree en la grupo';

  @override
  String watchPartyToastEnded(String name) {
    return '$name finis la rigardfeston';
  }

  @override
  String get watchPartyChat => 'Babilejo';

  @override
  String get watchPartySendToParty => 'Sendu al la kunrigardo';

  @override
  String get watchPartyBackToClose => 'Reen por fermi';

  @override
  String get watchPartyType => 'Tajpu';

  @override
  String get watchPartyReplyHaha => 'Haha';

  @override
  String get watchPartyReplyNoWay => 'Ne eblas';

  @override
  String get watchPartyReplyPausePlease => 'Paŭzu, mi petas';

  @override
  String get watchPartyReplyBrb => 'Tuj revenos';

  @override
  String get watchPartyReplyAgain => 'Denove!';

  @override
  String get watchPartyReactionLove => 'Amo';

  @override
  String get watchPartyReactionHaha => 'Haha';

  @override
  String get watchPartyReactionWow => 'Ŭaŭ';

  @override
  String get watchPartyReactionSad => 'Malĝoja';

  @override
  String get watchPartyReactionFire => 'Fajro';

  @override
  String get watchPartyReactionPopcorn => 'Krevmaizo';

  @override
  String get watchPartyMakeHost => 'Nomumu kiel gastiganton';

  @override
  String get watchPartyEveryoneControls => 'Ĉiuj povas regi la ludadon';

  @override
  String get watchPartyEveryoneControlsHint =>
      'Ĉiu povas ludi, paŭzigi kaj preterpasi';

  @override
  String get watchPartyRoomPin => 'Ĉambra PIN';

  @override
  String get watchPartyRoomPinHint => 'Petu PIN-kodon antaŭ ol iu aliĝas';

  @override
  String get watchPartyPinDigits => '4 ĝis 8 ciferoj';

  @override
  String get watchPartyLeave => 'Forlasu';

  @override
  String watchPartyLeaveHandsOver(String name) {
    return 'Forlasu · $name gastigas';
  }

  @override
  String watchPartyStartedBy(String name) {
    return '$name komencis rigardfeston';
  }

  @override
  String watchPartyInLobbyCount(String title, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$title · $count en la atendejo',
      one: '$title · $count en la atendejo',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyFirstOnHome =>
      'Ĝi estas la unua en Kunrigardoj ĉe Hejmo';

  @override
  String watchPartyAddServerQuestion(String address) {
    return 'Ĉi tiu invito estas por servilo, kiun vi ankoraŭ ne aldonis, $address. Aldonu ĝin kaj ensalutu por aliĝi.';
  }

  @override
  String get disk => 'Disko';

  @override
  String get openInBrowser => 'Malfermu en Retumilo';

  @override
  String get achievementBadges => 'Atingaj insignoj';

  @override
  String get achievementBadgesSubtitle =>
      'Insignoj, rangoj kaj misioj gajnitaj per tio, kion vi rigardas';

  @override
  String get achievementsBadges => 'Insignoj';

  @override
  String achievementsBadgeCount(int unlocked, int total) {
    return '$unlocked el $total insignoj';
  }

  @override
  String get achievementsUnlockToasts => 'Sciigoj pri malŝloso';

  @override
  String get achievementsUnlockToastsSubtitle =>
      'Montru sciigon, kiam vi malŝlosas insignon';

  @override
  String get achievementsUnlockedNotification => 'Atingo malŝlosita';

  @override
  String achievementsUnlockedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count atingoj malŝlositaj',
      one: '$count atingo malŝlosita',
    );
    return '$_temp0';
  }

  @override
  String achievementsUnlockedMore(int count) {
    return '+$count pli';
  }

  @override
  String get achievementsQuests => 'Misioj';

  @override
  String achievementsQuestCount(int count) {
    return '$count kompletigitaj';
  }

  @override
  String get achievementsLeaderboard => 'Ranglisto';

  @override
  String get achievementsLeaderboardSubtitle =>
      'Kiel vi kompariĝas kun aliaj uzantoj en ĉi tiu servilo';

  @override
  String get achievementsRecap => 'Rekapitulo';

  @override
  String get achievementsRecapSubtitle => 'Kion vi rigardis lastatempe';

  @override
  String get achievementsLibraryCompletion => 'Kompletiĝo de biblioteko';

  @override
  String achievementsLibraryCount(int count) {
    return '$count bibliotekoj';
  }

  @override
  String achievementsScore(int score) {
    return '$score poentoj';
  }

  @override
  String get achievementsScoreLabel => 'Poentaro';

  @override
  String get achievementsTopRank => 'Plej alta rango atingita';

  @override
  String achievementsPointsToNextRank(int points, String tier) {
    return '$points poentoj ĝis $tier';
  }

  @override
  String achievementsCurrentStreak(int days) {
    return '$days-taga sinsekvo';
  }

  @override
  String achievementsBestStreak(int days) {
    return 'Plej bona: $days tagoj';
  }

  @override
  String get achievementsShowcase => 'Montrofenestro';

  @override
  String get achievementsUnlocked => 'Malŝlositaj';

  @override
  String get achievementsLocked => 'Ŝlositaj';

  @override
  String get achievementsNothingHere => 'Ankoraŭ nenio ĉi tie.';

  @override
  String get achievementsHiddenBadge => 'Kaŝita atingaĵo';

  @override
  String achievementsUnlockedOn(String date) {
    return 'Malŝlosita je $date';
  }

  @override
  String achievementsPoints(int points) {
    return '$points pt';
  }

  @override
  String get achievementsDailyQuests => 'Ĉiutage';

  @override
  String get achievementsWeeklyQuests => 'Ĉiusemajne';

  @override
  String achievementsQuestReward(int points) {
    return '+$points';
  }

  @override
  String get achievementsRerollDaily => 'Relotu ĉiutagajn misiojn';

  @override
  String get achievementsRerollWeekly => 'Relotu semajnajn misiojn';

  @override
  String get achievementsRerollOffer => 'Interŝanĝu ĉi tiun aron kontraŭ alia';

  @override
  String get achievementsRerollSpentDaily =>
      'Uzita hodiaŭ, revenos noktomeze laŭ UTC';

  @override
  String get achievementsRerollSpentWeekly =>
      'Uzita ĉi-semajne, revenos lunde laŭ UTC';

  @override
  String get achievementsRerollConfirm => 'Ĉu reloti ĉi tiujn misiojn?';

  @override
  String get achievementsRerollConfirmBody =>
      'Vi ricevas unu ĉiutagan kaj unu ĉiusemajnan renovigon, kaj ĉi tio elspezos ĝin.';

  @override
  String get achievementsRerollFailed => 'Ne eblis renovigi tiujn misiojn.';

  @override
  String get achievementsSuggested => 'Proponitaj eroj por rigardi';

  @override
  String get achievementsNoSuggestions =>
      'Nenio rekomendebla por ĉi tiu insigno.';

  @override
  String get achievementsProgressLabel => 'Progreso';

  @override
  String get achievementsLoadout => 'Ekipaĵo';

  @override
  String get achievementsLoadoutSubtitle =>
      'Elspezeblaj poentoj kaj viaj plifortigoj';

  @override
  String get achievementsAppearance => 'Aspekto';

  @override
  String get achievementsAppearanceSubtitle =>
      'La avataro kaj titolo en via profilo';

  @override
  String get achievementsAvatars => 'Avataroj';

  @override
  String get achievementsTitles => 'Titoloj';

  @override
  String get achievementsEquipped => 'Ekipita';

  @override
  String get achievementsOwned => 'Posedata';

  @override
  String achievementsEarnedAt(int score) {
    return 'Gajnebla ĉe entuta poentaro de $score';
  }

  @override
  String get achievementsAppearanceEmpty =>
      'Ĉi tiu servilo ne havas avatarojn aŭ titolojn por porti.';

  @override
  String get achievementsAppearanceFailed =>
      'Ne eblis ŝanĝi la aspekton de la profilo.';

  @override
  String get achievementsPowerUps => 'Fortigiloj';

  @override
  String get achievementsStats => 'Statistiko';

  @override
  String get achievementsStatsSubtitle =>
      'Viaj rekordoj kaj la stato de la servilo';

  @override
  String get achievementsStatsWatched => 'Spektitaj';

  @override
  String get achievementsStatsBests => 'Rekordoj';

  @override
  String get achievementsStatsHabits => 'Kutimoj';

  @override
  String get achievementsStatsVariety => 'Diverseco';

  @override
  String get achievementsStatsServer => 'Ĉi tiu servilo';

  @override
  String get achievementsStatsClock => 'Kiam vi rigardas';

  @override
  String get achievementsStatItems => 'Rigarditaj eroj';

  @override
  String get achievementsStatMovies => 'Rigarditaj filmoj';

  @override
  String get achievementsStatSeries => 'Finitaj serioj';

  @override
  String get achievementsStatHours => 'Rigarditaj horoj';

  @override
  String get achievementsStatDays => 'Rigardotagoj';

  @override
  String get achievementsStatRewatches => 'Rerigardoj';

  @override
  String get achievementsStatBestWatchStreak => 'Plej bona rigarda sinsekvo';

  @override
  String get achievementsStatBestLoginStreak => 'Plej bona ensaluta sinsekvo';

  @override
  String get achievementsStatMostEpisodes => 'Plej multaj epizodoj en unu tago';

  @override
  String get achievementsStatMostMovies => 'Plej multaj filmoj en unu tago';

  @override
  String get achievementsStatLongestItem => 'Plej longa unuopa ero';

  @override
  String get achievementsStatBestCombo => 'Plej bona kombino';

  @override
  String get achievementsStatLateNight => 'Malfrunoktaj seancoj';

  @override
  String get achievementsStatEarlyMorning => 'Frumatenaj sesioj';

  @override
  String get achievementsStatWeekend => 'Semajnfinaj sesioj';

  @override
  String get achievementsStatDaysSignedIn => 'Tagoj ensalutinte';

  @override
  String get achievementsStatLibraries => 'Vizititaj bibliotekoj';

  @override
  String get achievementsStatGenres => 'Rigarditaj ĝenroj';

  @override
  String get achievementsStatDecades => 'Rigarditaj jardekoj';

  @override
  String get achievementsStatCountries => 'Rigarditaj landoj';

  @override
  String get achievementsStatLanguages => 'Rigarditaj lingvoj';

  @override
  String get achievementsStatUsers => 'Uzantoj';

  @override
  String get achievementsStatBadgesUnlocked => 'Malŝlositaj insignoj';

  @override
  String get achievementsStatScoreEarned => 'Gajnita poentaro';

  @override
  String get achievementsStatCommonBadge => 'Plej ofta insigno';

  @override
  String get achievementsActivity => 'Aktiveco';

  @override
  String get achievementsActivitySubtitle =>
      'Kion la servilo malŝlosis lastatempe';

  @override
  String achievementsActivityUnlocked(String user, String badge) {
    return '$user malŝlosis la insignon $badge';
  }

  @override
  String get achievementsShop => 'Butiko';

  @override
  String get achievementsShopSubtitle =>
      'Elspezu poentojn por pli da plifortigiloj';

  @override
  String achievementsShopPack(String name, int count) {
    return '$name ×$count';
  }

  @override
  String get achievementsShopEmpty => 'Nenio aĉetebla nun.';

  @override
  String get achievementsBuyConfirm => 'Ĉu aĉeti ĉi tion?';

  @override
  String get achievementsBuyConfirmBody =>
      'Ĝi estas deprenata rekte el via poentobanko.';

  @override
  String get achievementsBuyFailed => 'Ne eblis aĉeti tion.';

  @override
  String get achievementsScoreBank => 'Poentobanko';

  @override
  String get achievementsBoost => 'XP-akcelo';

  @override
  String get achievementsBoostBody =>
      'Duobligas la poentaron dum unu horo. Reuzo rekomencas la horon.';

  @override
  String get achievementsDoubleCredit => 'Duobla kalkulo';

  @override
  String get achievementsDoubleCreditBody =>
      'La sekva afero, kiun vi finos, kalkuliĝas duoble por insignoj.';

  @override
  String get achievementsStreakFreeze => 'Frostigo de sinsekvo';

  @override
  String get achievementsStreakFreezeBody =>
      'Kovras unu maltrafitan tagon. Nur unu konserveblas.';

  @override
  String achievementsPowerUpHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count posedataj',
      one: '1 posedata',
      zero: 'Neniu posedata',
    );
    return '$_temp0';
  }

  @override
  String get achievementsPowerUpActive => 'Aktiva nun';

  @override
  String get achievementsUsePowerUp => 'Ĉu uzi ĉi tiun plifortigilon?';

  @override
  String get achievementsUsePowerUpBody =>
      'Ĝi elspeziĝas tuj kiam vi konfirmas.';

  @override
  String get achievementsPowerUpFailed => 'Ne eblis uzi tiun plifortigilon.';

  @override
  String get achievementsHours => 'Horoj';

  @override
  String get achievementsStreak => 'Sinsekvo';

  @override
  String get achievementsPeriodWeek => 'Semajno';

  @override
  String get achievementsPeriodMonth => 'Monato';

  @override
  String get achievementsPeriodYear => 'Jaro';

  @override
  String achievementsDaysWatched(int count) {
    return '$count rigardotagoj';
  }

  @override
  String achievementsBadgesEarned(int count) {
    return '$count insignoj akiritaj';
  }

  @override
  String get achievementsTopDirectors => 'Plej rigarditaj reĝisoroj';

  @override
  String get achievementsTopActors => 'Plej rigarditaj aktoroj';

  @override
  String get achievementsLoadFailed => 'Ne eblis ŝargi viajn atingojn.';

  @override
  String get friends => 'Amikoj';

  @override
  String get friendsSubtitle =>
      'Vidu, kiu estas konektita, kaj babilu kun homoj en ĉi tiu servilo';

  @override
  String get friendsShowButton => 'Montru butonon Amikoj';

  @override
  String get friendsShowButtonSubtitle =>
      'Amikoj kaj babilado el la kromprogramo Achievement Badges';

  @override
  String get friendsMessages => 'Mesaĝoj';

  @override
  String friendsUnreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nelegitaj mesaĝoj',
      one: '1 nelegita mesaĝo',
      zero: 'Neniu nelegita mesaĝo',
    );
    return '$_temp0';
  }

  @override
  String get friendsRequests => 'Amikecpetoj';

  @override
  String friendsRequestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count atendas vin',
      one: '1 atendas vin',
      zero: 'Nenio atendas',
    );
    return '$_temp0';
  }

  @override
  String get friendsAdd => 'Aldonu amikojn';

  @override
  String get friendsAddSubtitle => 'Trovu homojn en ĉi tiu servilo';

  @override
  String get friendsPrivacy => 'Privateco';

  @override
  String get friendsPrivacySubtitle => 'Kion viaj amikoj povas vidi';

  @override
  String get friendsOnline => 'Enrete';

  @override
  String get friendsOffline => 'Eksterrete';

  @override
  String get friendsNone =>
      'Ankoraŭ neniuj amikoj. Aldonu homojn el ĉi tiu servilo por vidi ilin ĉi tie.';

  @override
  String friendsWatching(String title) {
    return 'Rigardas: $title';
  }

  @override
  String friendsLastWatched(String title) {
    return 'Laste rigardis $title';
  }

  @override
  String friendsLastSeen(String time) {
    return 'Laste vidita $time';
  }

  @override
  String get friendsLoadFailed =>
      'Ne eblis ŝargi ĉi tion. Kontrolu vian konekton kaj provu denove.';

  @override
  String get friendsActionFailed =>
      'Tio ne funkciis. Provu denove post momento.';

  @override
  String get friendsIncoming => 'Atendas vin';

  @override
  String get friendsOutgoing => 'Senditaj de vi';

  @override
  String get friendsNoRequests => 'Neniuj amikpetoj.';

  @override
  String get friendsAccept => 'Akceptu';

  @override
  String get friendsDecline => 'Malkresko';

  @override
  String get friendsCancelRequest => 'Nuligu peton';

  @override
  String friendsRequestFrom(String name) {
    return '$name volas amikiĝi';
  }

  @override
  String friendsCancelRequestBody(String name) {
    return 'Ĉu repreni la peton, kiun vi sendis al $name?';
  }

  @override
  String get friendsSearchHint => 'Serĉu homojn';

  @override
  String get friendsNoMatches => 'Neniu kongruas kun tiu nomo.';

  @override
  String friendsRequestSent(String name) {
    return 'Peto sendita al $name';
  }

  @override
  String get friendsSendRequest => 'Aldonu kiel amikon';

  @override
  String get friendsSendMessage => 'Sendu mesaĝon';

  @override
  String friendsOpenItem(String title) {
    return 'Malfermu $title';
  }

  @override
  String get friendsRemove => 'Forigu amikon';

  @override
  String friendsRemoveBody(String name) {
    return 'Ĉu forigi $name el viaj amikoj? Vi povas aldoni denove poste.';
  }

  @override
  String get friendsBlock => 'Bloku';

  @override
  String get friendsUnblock => 'Malbloku';

  @override
  String friendsBlockBody(String name) {
    return 'Ĉu bloki la uzanton $name? Neniu el vi povos sendi rektajn mesaĝojn al la alia. Komunaj grupkonversacioj restos malfermitaj.';
  }

  @override
  String friendsUnblockBody(String name) {
    return 'Ĉu malbloki la uzanton $name?';
  }

  @override
  String get friendsBlocked => 'Blokitaj uzantoj';

  @override
  String friendsProfileHidden(String name) {
    return '$name tenas sian profilon privata.';
  }

  @override
  String get friendsAppearOffline => 'Aperu eksterreta';

  @override
  String get friendsAppearOfflineSubtitle => 'Amikoj ĉiam vidas vin eksterrete';

  @override
  String get friendsHideNowPlaying => 'Kaŝu, kion mi rigardas';

  @override
  String get friendsHideNowPlayingSubtitle =>
      'Amikoj plu vidas vin enrete, sed ne, kio estas ludata';

  @override
  String get friendsHideLastWatched => 'Kaŝu mian laste rigarditan';

  @override
  String get friendsHideLastWatchedSubtitle =>
      'Amikoj ne vidos, kion vi laste rigardis, dum vi estas eksterrete';

  @override
  String get friendsMessageNotifications => 'Sciigoj pri mesaĝoj';

  @override
  String get friendsMessageNotificationsSubtitle =>
      'Montru rubandon, kiam amiko mesaĝas al vi';

  @override
  String get friendsMuteDuringPlayback => 'Silentigu dum ludado';

  @override
  String get friendsMuteDuringPlaybackSubtitle =>
      'Neniuj mesaĝrubandoj dum video aŭ ludo ruliĝas';

  @override
  String get friendsSaveFailed => 'Ne eblis konservi viajn agordojn.';

  @override
  String get chatNew => 'Nova mesaĝo';

  @override
  String get chatNewSubtitle => 'Komencu babiladon kun amiko';

  @override
  String get chatNewGroup => 'Nova grupo';

  @override
  String get chatNewGroupSubtitle => 'Babilu kun pluraj amikoj samtempe';

  @override
  String get chatNone => 'Ankoraŭ neniuj mesaĝoj.';

  @override
  String get chatYou => 'Vi';

  @override
  String chatYouSaid(String text) {
    return 'Vi: $text';
  }

  @override
  String get chatPhoto => 'Foto';

  @override
  String get chatEmoji => 'Emoĝio';

  @override
  String get chatEmojiSearch => 'Serĉu emoĝiojn';

  @override
  String get chatNoRecentEmoji => 'Neniuj lastatempaj emoĝioj';

  @override
  String get chatViewPhoto => 'Vidu foton';

  @override
  String get chatHint => 'Skribu mesaĝon';

  @override
  String get chatAttach => 'Sendu foton';

  @override
  String get chatEdited => 'redaktita';

  @override
  String get chatSeen => 'Legita';

  @override
  String get chatSent => 'Sendita';

  @override
  String get chatEditing => 'Redaktante mesaĝon';

  @override
  String get chatMessageOptions => 'Opcioj de mesaĝo';

  @override
  String get chatDeleteBody => 'Ĉu forigi ĉi tiun mesaĝon por ĉiuj?';

  @override
  String get chatClear => 'Malplenigu konversacion';

  @override
  String get chatClearBody =>
      'Ĉu forigi ĉiujn mesaĝojn en ĉi tiu babilejo por ĉiuj partoprenantoj?';

  @override
  String get chatGroupInfo => 'Grupinformoj';

  @override
  String get chatGroupName => 'Grupnomo';

  @override
  String chatMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count membroj',
      one: '1 membro',
    );
    return '$_temp0';
  }

  @override
  String get chatOwner => 'Posedanto';

  @override
  String get chatAdmin => 'Administranto';

  @override
  String get chatMakeAdmin => 'Nomumu kiel administranton';

  @override
  String get chatRemoveAdmin => 'Forprenu administran rajton';

  @override
  String get chatRemoveMember => 'Forigu el grupo';

  @override
  String get chatAddMember => 'Aldonu homojn';

  @override
  String get chatNobodyToAdd => 'Neniu restas por aldoni.';

  @override
  String get chatLeave => 'Forlasu grupon';

  @override
  String get chatLeaveBody =>
      'Ĉu forlasi ĉi tiun grupon? Iu devos realdoni vin por realiĝi.';

  @override
  String get chatCreate => 'Krei grupon';

  @override
  String get chatPickMembers => 'Elektu almenaŭ du amikojn';

  @override
  String chatNewMessageFrom(String name) {
    return 'Nova mesaĝo de $name';
  }

  @override
  String get chatImageTooLarge => 'Tiu bildo superas 8 MB.';

  @override
  String get chatImageUnsupported =>
      'Nur bildoj en PNG, JPEG, GIF kaj WebP povas esti senditaj.';

  @override
  String get embeddedBrowserNotAvailable =>
      'Enigita retumilo ne haveblas sur ĉi tiu platformo.';

  @override
  String get adminRestartServerConfirmation =>
      'Ĉu vi certas, ke vi volas rekomenci la servilon?';

  @override
  String get adminShutdownServerConfirmation =>
      'Ĉu vi certas, ke vi volas malŝalti la servilon? Vi devos rekomenci ĝin permane.';

  @override
  String get internal => 'Interna';

  @override
  String get idle => 'Senlabore';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'Neniuj uzantoj trovitaj';

  @override
  String get adminNoUsersMatchSearch => 'Neniuj uzantoj kongruas kun via serĉo';

  @override
  String get adminNoDevicesFound => 'Neniuj aparatoj trovitaj';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'Neniuj aparatoj kongruas kun la nunaj filtriloj';

  @override
  String get remoteAccess => 'Fora Aliro';

  @override
  String get localOnly => 'Loka Nur';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'Malsukcesis ŝargi amaskomunikilaran analizon';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'Kombinita analizo tra ĉiuj amaskomunikilaj bibliotekoj.';

  @override
  String get analyticsTopArtists => 'Plej bonaj Artistoj';

  @override
  String get analyticsTopAuthors => 'Ĉefaj Aŭtoroj';

  @override
  String get analyticsTopContributors => 'Ĉefaj Kontribuantoj';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Bibliotekoj',
      one: '1 Biblioteko',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'Neniuj indeksitaj amaskomunikiloj ankoraŭ disponeblas por ĉi tiu elekto.';

  @override
  String get analyticsLibraryDetails => 'Biblioteko Detaloj';

  @override
  String get analyticsLibraryBreakdown => 'Bibliotekrompo';

  @override
  String get analyticsNoLibrariesAvailable =>
      'Neniuj bibliotekoj estas haveblaj.';

  @override
  String get analyticsLibraryShare => 'Parto de eroj laŭ biblioteko';

  @override
  String get analyticsTopRating => 'Plej ofta takso';

  @override
  String get analyticsTypicalRuntime => 'Tipa daŭro';

  @override
  String analyticsShareOfItems(String percent) {
    return '$percent% de la eroj';
  }

  @override
  String get adminServerAdministrationTitle => 'Servila Administrado';

  @override
  String get adminServerPathData => 'Datumoj';

  @override
  String get adminServerPathImageCache => 'Bilda kaŝmemoro';

  @override
  String get adminServerPathCache => 'Deponejo';

  @override
  String get adminServerPathLogs => 'Ŝtipoj';

  @override
  String get adminServerPathMetadata => 'Metadatenoj';

  @override
  String get adminServerPathTranscode => 'Transkodigo';

  @override
  String get adminServerPathWeb => 'Retejo';

  @override
  String get adminNoServerPathsReturned =>
      'Neniuj servilaj vojoj revenis de ĉi tiu servilo.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% uzata';
  }

  @override
  String get userActivity => 'Uzanto-Agado';

  @override
  String get systemEvents => 'Sistema Eventoj';

  @override
  String get needsAttention => 'Bezonas Atenton';

  @override
  String get homeVideos => 'Hejmaj Videoj';

  @override
  String get mixedContent => 'Miksita Enhavo';

  @override
  String get homeVideosAndPhotos => 'Hejmaj Videoj kaj Fotoj';

  @override
  String get mixedMoviesAndShows => 'Miksitaj Filmoj kaj Spektakloj';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'Neniuj registradoj trovitaj';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return 'Neniuj bildaj paĝoj trovitaj ene de .$extension-arkivo.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'Enigita bildilo malsukcesis ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'EPUB-bildilo malsukcesis ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'Mankas loka dosiero por leganto: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return 'HTTP $status dum malfermado de librodatenoj de $uri';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'Neniu legebla librofinpunkto havebla';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'Nesubtenata komika arkivformato: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'CBR-eltira kromaĵo ne haveblas sur ĉi tiu platformo.';

  @override
  String get failedToExtractCbrArchive => 'Malsukcesis ĉerpi .cbr-arkivon.';

  @override
  String get cb7ExtractionUnavailable =>
      'CB7-ekstraktado ne haveblas sur ĉi tiu platformo.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'CB7-eltira kromaĵo ne haveblas sur ĉi tiu platformo.';

  @override
  String get autoHdrSwitching => 'Aŭtomata HDR Ŝanĝo';

  @override
  String get autoHdrSwitchingDescription =>
      'Aŭtomate ebligu HDR por HDR-video-reproduktado kaj restarigu ekranreĝimon ĉe eliro.';

  @override
  String get whenFullscreen => 'Kiam plenekrana';

  @override
  String get changeArtwork => 'Ŝanĝi bildaĵon';

  @override
  String get missing => 'Mankanta';

  @override
  String get clearAllArtworkButton => 'Ĉu vakigi ĉiujn bildaĵojn?';

  @override
  String get clearAllArtworkWarning =>
      'Ĉu vi certas ke vi volas vakigi ĉiujn elŝutitajn bildaĵojn?';

  @override
  String get confirmClear => 'Konfirmi vakigon';

  @override
  String confirmClearMessage(String itemType) {
    return 'Ĉu vi certas ke vi volas vakigi ĉi tiun $itemType?';
  }

  @override
  String get uploadButton => 'Ĉu alŝuti?';

  @override
  String get resolutionLabel => 'Distingivo: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'Montri bildaĵojn nur en la interfaca lingvo';

  @override
  String get confirmClearAll => 'Konfirmi vakigon de ĉiuj';

  @override
  String get imageUploadSuccess => 'Bildo alŝutita sukcese!';

  @override
  String imageUploadFailed(String error) {
    return 'Malsukcesis alŝuti bildon: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'Malsukcesis agordi bildon: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'Malsukcesis forigi bildon: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'Malsukcesis vakigi ĉiujn bildaĵojn: $error';
  }

  @override
  String get yes => 'Jes';

  @override
  String get posterCategory => 'Afiŝo';

  @override
  String get backdropsCategory => 'Fonbildoj';

  @override
  String get bannerCategory => 'Standardo';

  @override
  String get logoCategory => 'Emblemo';

  @override
  String get thumbnailCategory => 'Bildeto';

  @override
  String get artCategory => 'Arto';

  @override
  String get discArtCategory => 'Diskarto';

  @override
  String get screenshotCategory => 'Ekrankopio';

  @override
  String get boxCoverCategory => 'Skatolkovrilo';

  @override
  String get boxRearCoverCategory => 'Malantaŭa skatolkovrilo';

  @override
  String get menuArtCategory => 'Menuarto';

  @override
  String get confirmItemPoster => 'afiŝon';

  @override
  String get confirmItemBackdrop => 'fonbildon';

  @override
  String get confirmItemBanner => 'standardon';

  @override
  String get confirmItemLogo => 'emblemon';

  @override
  String get confirmItemThumbnail => 'bildeton';

  @override
  String get confirmItemArt => 'arton';

  @override
  String get confirmItemDiscArt => 'diskarton';

  @override
  String get confirmItemScreenshot => 'ekrankopion';

  @override
  String get confirmItemBoxCover => 'skatolkovrilon';

  @override
  String get confirmItemBoxRearCover => 'malantaŭan skatolkovrilon';

  @override
  String get confirmItemMenuArt => 'menuarton';

  @override
  String get resolutionAll => 'Ĉiuj';

  @override
  String get resolutionHigh => 'Alta (1080p+)';

  @override
  String get resolutionMedium => 'Meza (720p)';

  @override
  String get resolutionLow => 'Malalta (<720p)';

  @override
  String get sources => 'Fontoj';

  @override
  String get audiobookChapters => 'Ĉapitroj';

  @override
  String get audiobookBookmarks => 'Legosignoj';

  @override
  String get audiobookNotes => 'Notoj';

  @override
  String get audiobookQueue => 'Vico';

  @override
  String get audiobookTimeline => 'Templinio';

  @override
  String get audiobookTimelineEmpty => 'Templinio estas malplena';

  @override
  String get audiobookFocusedTimeline => 'Fokusita templinio';

  @override
  String get audiobookFullTimeline => 'Plena templinio';

  @override
  String get audiobookExportBookmarks => 'Eksporti legosignojn';

  @override
  String get audiobookExportNotes => 'Eksporti notojn';

  @override
  String get audiobookExportAll => 'Eksporti ĉion';

  @override
  String audiobookExportSuccess(String path) {
    return 'Eksportita al $path';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'Eksporto malsukcesis: $error';
  }

  @override
  String get audiobookLyrics => 'Kantoteksto';

  @override
  String get audiobookAddBookmark => 'Aldoni legosignon';

  @override
  String get audiobookAddNote => 'Aldoni noton';

  @override
  String get audiobookEditNote => 'Redakti noton';

  @override
  String get audiobookNoteHint => 'Skribu noton por ĉi tiu momento';

  @override
  String get audiobookSleepTimer => 'Dormtempigilo';

  @override
  String get audiobookSleepOff => 'Malŝaltita';

  @override
  String get audiobookSleepEndOfChapter => 'Fino de ĉapitro';

  @override
  String get audiobookSleepCustom => 'Propra';

  @override
  String audiobookSleepRemaining(String remaining) {
    return '$remaining restas';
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
  String get audiobookPlaybackSpeed => 'Ludrapido';

  @override
  String get audiobookRemainingTime => 'Restanta';

  @override
  String get audiobookElapsedTime => 'Pasinta';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return 'Reen ${seconds}s';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return 'Antaŭen ${seconds}s';
  }

  @override
  String get audiobookPreviousChapter => 'Antaŭa ĉapitro';

  @override
  String get audiobookNextChapter => 'Sekva ĉapitro';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'Ĉapitro $current el $total';
  }

  @override
  String get audiobookNoChapters => 'Neniuj ĉapitroj';

  @override
  String get audiobookNoBookmarks => 'Ankoraŭ neniuj legosignoj';

  @override
  String get audiobookNoNotes => 'Ankoraŭ neniuj notoj';

  @override
  String audiobookBookmarkAdded(String position) {
    return 'Legosigno aldonita ĉe $position';
  }

  @override
  String get audiobookSpeedReset => 'Restarigi al 1.0x';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'Konservi';

  @override
  String get audiobookCancel => 'Nuligi';

  @override
  String get audiobookDelete => 'Forigi';

  @override
  String get subtitlePreferencesDescription =>
      'Ŝanĝi subtekstajn reĝimojn, defaŭltajn lingvojn, aspekton kaj bildigajn opciojn.';

  @override
  String get subtitleRendering => 'Bildigado de subtekstoj';

  @override
  String get displayOptions => 'Montroopcioj';

  @override
  String get releaseDateAscending => 'Eldondato (kreskanta)';

  @override
  String get releaseDateDescending => 'Eldondato (malkreskanta)';

  @override
  String get groupContributions => 'Grupigi kontribuojn';

  @override
  String get groupMultipleRoles => 'Grupigi plurajn rolojn';

  @override
  String get libraryWriteAccessWarningTitle =>
      'Averto pri skribaliro al biblioteko';

  @override
  String get libraryWriteAccessHowToFix => 'Kiel ripari ĉi tion:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. Donu skribpermesojn al la Jellyfin-serva uzanto (ekz. jellyfin aŭ Docker PUID/PGID) por viaj aŭdvidaj bibliotekaj dosierujoj sur la servilo.\n\n2. Aŭ, iru al via Jellyfin-panelo -> Bibliotekoj, redaktu ĉi tiun bibliotekon, kaj malŝaltu \'Konservi bildojn en aŭdvidajn dosierujojn\' por konservi bildaĵojn en la interna datumbazo de Jellyfin.';

  @override
  String get dismiss => 'Forĵeti';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'Via biblioteko \"$libraryName\" estas agordita por konservi bildaĵojn rekte en la aŭdvidajn dosierujojn (\'Konservi bildojn en aŭdvidajn dosierujojn\' estas ebligita). Tamen Jellyfin testis skribaliron kaj ne havas permeson skribi dosierojn en ĉi tiun dosierujon:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Ŝajnas ke Jellyfin malsukcesis ĝisdatigi la bildaĵon. Via biblioteko estas agordita por konservi bildaĵojn rekte en la aŭdvidajn dosierujojn (\'Konservi bildojn en aŭdvidajn dosierujojn\' estas ebligita). Ĉi tiu eraro tipe okazas kiam la Jellyfin-servila procezo ne havas permeson skribi dosierojn en viajn aŭdvidajn dosierujojn.';

  @override
  String get replay => 'Reludi';

  @override
  String get fileInformation => 'Dosierinformo';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'Grandeco: $size  •  Formato: $format';
  }

  @override
  String dateCreatedFormat(Object date) {
    return 'Aldondato: $date';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'Montri ĉiujn ($count) aŭdiajn trakojn';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'Montri ĉiujn ($count) subtekstajn trakojn';
  }

  @override
  String get checkingDirectPlay => 'Kontrolante la kapablon de Rekta Ludado...';

  @override
  String get directPlayCapabilityLabel => 'Kapablo de Rekta Ludado: ';

  @override
  String get forced => 'Devigita';

  @override
  String get transcodeContainerNotSupported =>
      'La ujformato ne estas subtenata de la ludilo.';

  @override
  String get transcodeVideoCodecNotSupported =>
      'La videa kodeko ne estas subtenata.';

  @override
  String get transcodeAudioCodecNotSupported =>
      'La aŭdia kodeko ne estas subtenata.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'La subteksta formato ne estas subtenata (postulas enbruligon).';

  @override
  String get transcodeAudioProfileNotSupported =>
      'La aŭdia profilo ne estas subtenata.';

  @override
  String get transcodeVideoProfileNotSupported =>
      'La videa profilo ne estas subtenata.';

  @override
  String get transcodeVideoLevelNotSupported =>
      'La videa nivelo ne estas subtenata.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'La videa distingivo ne estas subtenata de ĉi tiu aparato.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'La videa bitprofundo ne estas subtenata.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'La videa kadrofrekvenco ne estas subtenata.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'La dosiera bitrapido superas la elsendan limon de la ludilo.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'La videa bitrapido superas la elsendan limon.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'La aŭdia bitrapido superas la elsendan limon.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'La nombro da aŭdiaj kanaloj ne estas subtenata.';

  @override
  String transcodeAudioCodecWithCodec(String codec) {
    return 'La aŭdia kodeko ($codec) ne estas rekte subtenata.';
  }

  @override
  String transcodeAudioCodecHintPassthrough(String codec) {
    return 'Konsilo: se via aŭdioricevilo aŭ sonbreto subtenas $codec, ŝaltu aŭdian trapasigon en la agordoj de Aŭdio.';
  }

  @override
  String transcodeAudioChannelsExceeded(int channels) {
    return 'La nombro de aŭdiaj kanaloj (${channels}ch) superas la limon de la ludilo.';
  }

  @override
  String get transcodeAudioChannelsHint =>
      'Konsilo: alĝustigu \'Maksimumaj aŭdiaj kanaloj\' aŭ plurkanalan kunmiksadon en la agordoj de Aŭdio.';

  @override
  String get transcodeSubtitleBurnInAssDisabled =>
      'Subtitoloj ASS/SSA postulas transkodigon, ĉar rekta ludado estas malŝaltita.';

  @override
  String get transcodeSubtitleBurnInAssHint =>
      'Konsilo: ŝaltu \'Rekta ludado de ASS/SSA\' en la agordoj de Ludado por ludi rekte sen transkodigo.';

  @override
  String get transcodeSubtitleBurnInPgsDisabled =>
      'PGS-subtitoloj postulas transkodigon, ĉar rekta ludado estas malŝaltita.';

  @override
  String get transcodeSubtitleBurnInPgsHint =>
      'Konsilo: ŝaltu \'Rekta ludado de PGS\' en la agordoj de Ludado por ludi rekte sen transkodigo.';

  @override
  String transcodeSubtitleNotSupportedWithCodec(String codec) {
    return 'La subtitola formato ($codec) ne estas subtenata rekte kaj devas esti enbruligita.';
  }

  @override
  String transcodeBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'Dosiera bitrapido ($fileBitrate) superas la agorditan fluolimon ($maxBitrate).';
  }

  @override
  String transcodeServerBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'La bitrapido de la dosiero ($fileBitrate) superas la elsendan limon agorditan en la servilo ($maxBitrate).';
  }

  @override
  String get transcodeBitrateHint =>
      'Konsilo: pliigu \'Maksimuma elsenda bitrapido\' en la agordoj de Ludado por permesi rektan elsendadon.';

  @override
  String get transcodeResolutionHint =>
      'Konsilo: pliigu \'Maksimuma distingivo\' en la agordoj de Ludado por permesi rektan elsendadon.';

  @override
  String get transcodeVideoRangeNotSupported =>
      'La dinamika gamo de la video (ekz. Dolby Vision / HDR) ne estas subtenata de ĉi tiu ekrano.';

  @override
  String get transcodeDolbyVisionProfile7ElDisabled =>
      'Rekta ludado de la pliboniga tavolo de Dolby Vision Profile 7 estas malŝaltita.';

  @override
  String get transcodeDolbyVisionProfile7ElHint =>
      'Konsilo: ŝaltu \'Rekta ludado de Dolby Vision Profile 7\' en la agordoj de Ludado, se via ekrano subtenas ĝin.';

  @override
  String get transcodeDolbyVisionFallbackPreferenceTranscode =>
      'Transkodigo estas preferata por rezerva reĝimo de Dolby Vision laŭ la agordoj de la uzanto.';

  @override
  String get transcodeDolbyVisionFallbackHint =>
      'Konsilo: agordu \'Rezerva reĝimo de Dolby Vision\' al \'Ludu kiel HDR10\' en la agordoj de Ludado por eviti transkodigon.';

  @override
  String get transcodeDisplayReportsNoHdr =>
      'La konektita ekrano ne raportas subtenon por HDR aŭ Dolby Vision.';

  @override
  String get transcodeDisplayLacksHdr10ForFallback =>
      'Al la konektita ekrano mankas subteno de HDR10, necesa por rezerva reĝimo de Dolby Vision.';

  @override
  String get transcodeAudioSampleRateNotSupported =>
      'Aŭdia specimenrapido ne estas subtenata.';

  @override
  String get transcodeAudioBitDepthNotSupported =>
      'Aŭdia bitprofundo ne estas subtenata.';

  @override
  String get transcodeRefFramesNotSupported =>
      'La referenckadroj de la video superas la limojn de la ludilo.';

  @override
  String get transcodeAnamorphicVideoNotSupported =>
      'Anamorfa video ne estas subtenata.';

  @override
  String get transcodeInterlacedVideoNotSupported =>
      'Interplektita video ne estas subtenata.';

  @override
  String get transcodeSecondaryAudioNotSupported =>
      'La dua aŭdia fluo postulas transkodigon.';

  @override
  String get transcodeDirectPlayError =>
      'Rekta ludado ne estas subtenata por ĉi tiu aŭdvida formato.';

  @override
  String get sortServerOrder => 'Servila ordo';

  @override
  String get sortAlphabetical => 'Alfabete';

  @override
  String get sortReleaseAscending => 'Eldonordo (kreskanta)';

  @override
  String get sortReleaseDescending => 'Eldonordo (malkreskanta)';

  @override
  String get sortCustomDragDrop => 'Propra (treni kaj demeti)';

  @override
  String sortCurrent(String option) {
    return 'Ordigo: $option';
  }

  @override
  String get playlistSortOptions => 'Ordigopcioj de ludlisto';

  @override
  String playlistSortPill(String sort) {
    return 'Ordigo: $sort';
  }

  @override
  String playlistFilterPill(String filter) {
    return 'Filtrilo: $filter';
  }

  @override
  String get resetSort => 'Restarigi ordigon';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'Rerigardi S$season:E$episode';
  }

  @override
  String get rewatchPlaylist => 'Rerigardi ludliston';

  @override
  String get noSubtitlesFound => 'Neniuj subtekstoj trovitaj.';

  @override
  String get adminControls => 'Administraj regiloj';

  @override
  String get impellerRendering => 'Bildiga maŝino (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller estas la moderna GPU-bildigilo de Flutter por pli glataj animacioj kaj malpli da ŝutriĝo. Sur kelkaj TV-skatoloj kaj pli malnovaj GPU-oj ĝi povas kaŭzi difektojn aŭ nigran videon; malŝaltu ĝin se vi vidas tiajn. Aŭtomata elektas la plej bonan defaŭlton por via aparato. Restartigu Moonfin por apliki.';

  @override
  String get impellerAuto => 'Aŭtomata';

  @override
  String get impellerOn => 'Ŝaltita';

  @override
  String get impellerOff => 'Malŝaltita';

  @override
  String get impellerRestartTitle => 'Restarto necesa';

  @override
  String get impellerRestartMessage =>
      'Moonfin devas restarti por ŝanĝi la bildigan maŝinon. Fermu la aplikaĵon nun, poste remalfermu ĝin por apliki.';

  @override
  String get impellerCloseNow => 'Fermi la aplikaĵon nun';

  @override
  String get adminRefreshLibrary => 'Refreŝigi bibliotekon';

  @override
  String get adminRefreshAllLibraries => 'Refreŝigi ĉiujn bibliotekojn';

  @override
  String get adminRepoSortDateOldest => 'Aldondato (plej malnovaj unue)';

  @override
  String get adminRepoSortDateNewest => 'Aldondato (plej novaj unue)';

  @override
  String get adminRepoSortNameAsc => 'Alfabete (A al Z)';

  @override
  String get adminRepoSortNameDesc => 'Alfabete (Z al A)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'Ŝargante servilan analitikon... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'Kongrui kun fonto';

  @override
  String get imdbTop250Movies => 'IMDb Plej Bonaj 250 Filmoj';

  @override
  String get imdbTop250TvShows => 'IMDb Plej Bonaj 250 TV-Serioj';

  @override
  String get imdbMostPopularMovies => 'IMDb Plej Popularaj Filmoj';

  @override
  String get imdbMostPopularTvShows => 'IMDb Plej Popularaj TV-Serioj';

  @override
  String get imdbLowestRatedMovies => 'IMDb Plej Malalte Taksitaj Filmoj';

  @override
  String get imdbTopEnglishMovies => 'IMDb Plej Bone Taksitaj Anglaj Filmoj';

  @override
  String get addToWatchlist => 'Aldonu al rigardlisto';

  @override
  String get removeFromWatchlist => 'Forigu el rigardlisto';

  @override
  String get watchlistUpdateFailed => 'Ne eblis ĝisdatigi la rigardliston';

  @override
  String get adminSearchParameters => 'Serĉaj parametroj';

  @override
  String get adminCurrentMetadata => 'Nunaj metadatumoj';

  @override
  String get adminLabelYear => 'Jaro';

  @override
  String get adminReplaceImages => 'Anstataŭigu ekzistantajn bildojn';

  @override
  String get adminBackToSearch => 'Reen al serĉkriterioj';

  @override
  String get grouping => 'Grupigo';

  @override
  String get groupByType => 'Grupigi laŭ tipo';

  @override
  String get playlistTypes => 'Tipoj de ludlistoj';

  @override
  String get playlistTypeVideo => 'Video';

  @override
  String get playlistTypeMusicVideo => 'Muzikvideo';

  @override
  String get playlistTypeAudio => 'Aŭdio (muziko)';

  @override
  String get playlistTypeAudiobook => 'Aŭdlibro';

  @override
  String get playlistTypeBook => 'Libro';

  @override
  String get playlistTypePhoto => 'Foto';

  @override
  String get playlistTypeMixed => 'Miksita';

  @override
  String get videoPlaylistsSection => 'Videaj ludlistoj';

  @override
  String get musicVideoPlaylistsSection => 'Muzikvideaj ludlistoj';

  @override
  String get audioPlaylistsSection => 'Aŭdiaj ludlistoj';

  @override
  String get audiobookPlaylistsSection => 'Ludlistoj de aŭdlibroj';

  @override
  String get bookPlaylistsSection => 'Libraj ludlistoj';

  @override
  String get photoPlaylistsSection => 'Fotaj ludlistoj';

  @override
  String get mixedPlaylistsSection => 'Miksitaj ludlistoj';

  @override
  String get currentTime => 'Nuna horo';

  @override
  String get playbackTimeDisplay => 'Tempo ĉe la progresbreto';

  @override
  String get settingsPlaybackTimeDisplayDescription =>
      'Elektu, kiuj tempindikoj aperas ĉirkaŭ la luda progresbreto.';

  @override
  String get playbackTimeTotal => 'Tuta daŭro';

  @override
  String get playbackTimeRemaining => 'Restanta tempo';

  @override
  String get playbackTimeEndsAt => 'Finiĝas je';

  @override
  String get playbackTimeElapsed => 'Pasinta tempo';

  @override
  String get playbackTimeVideoSection => 'Videoludilo';

  @override
  String get playbackTimeMusicSection => 'Muzikludilo';

  @override
  String get playbackTimeSlotDescription =>
      'Elektu, kio aperas ĉi tie, aŭ kaŝu ĝin.';

  @override
  String get playbackTimeAboveBarLeft => 'Super la stango, maldekstre';

  @override
  String get playbackTimeAboveBarCenter => 'Super la stango, centre';

  @override
  String get playbackTimeAboveBarRight => 'Super la stango, dekstre';

  @override
  String get playbackTimeBelowBarLeft => 'Sub la stango, maldekstre';

  @override
  String get playbackTimeBelowBarCenter => 'Sub la stango, centre';

  @override
  String get playbackTimeBelowBarRight => 'Sub la stango, dekstre';

  @override
  String get settingsMusicPlaybackTimeDescription =>
      'Elektu, kio aperas dekstre de la muzika progresbreto.';

  @override
  String get groupByTitle => 'Grupigo laŭ';

  @override
  String get groupByDecade => 'Jardeko (jaro)';

  @override
  String get groupByParentalRating => 'Aĝklasifiko';

  @override
  String get groupByStudio => 'Studio';

  @override
  String get showAlphabeticalFilters => 'Montru alfabeton';

  @override
  String get libraryFolderView => 'Dosieruja vido';

  @override
  String get personalRatingStyle => 'Stilo de persona takso';

  @override
  String get personalRatingThumbs => 'Ŝato / malŝato';

  @override
  String get personalRatingStars => '5 steloj';

  @override
  String get personalRatingNumeric => 'Numera takso el 10';

  @override
  String get personalRatingIntervals => 'Intervaloj de takso';

  @override
  String get personalRatingIntervalWhole => 'Entjera (1)';

  @override
  String get personalRatingIntervalHalf => 'Duona (0,5)';

  @override
  String get personalRatingIntervalQuarter => 'Kvarona (0,25)';

  @override
  String get rate => 'Taksu';

  @override
  String get like => 'Ŝatu';

  @override
  String get dislike => 'Malŝatu';

  @override
  String get personalRatingClear => 'Forigu takson';

  @override
  String get personalRatingRated => 'Taksita';

  @override
  String get personalRatingMine => 'Mia takso';

  @override
  String get personalRatingSaveFailed => 'Ne eblis konservi la takson';

  @override
  String get increase => 'Pliigu';

  @override
  String get decrease => 'Malpliigu';

  @override
  String personalRatingOutOfTen(String rating) {
    return '$rating / 10';
  }

  @override
  String personalRatingOutOfFive(String rating) {
    return '$rating / 5';
  }

  @override
  String get filterInProgress => 'Komencita';

  @override
  String get filterUnreleased => 'Neeldonita';

  @override
  String get filterTrailers => 'Antaŭfilmoj';

  @override
  String get filterExtras => 'Ekstraĵoj';

  @override
  String get filterThemeSongs => 'Temkantoj';

  @override
  String get filterThemeVideos => 'Temvideoj';

  @override
  String get source => 'Fonto';

  @override
  String get years => 'Jaroj';

  @override
  String get audioLanguage => 'Aŭdia lingvo';

  @override
  String get subtitleLanguage => 'Subtitola lingvo';

  @override
  String get clearFilters => 'Forigu filtrilojn';

  @override
  String get seerrShortcutsRow => 'Foliumado de Seerr';

  @override
  String get seerrReleased => 'Aperinta';

  @override
  String get seerrMinRating => 'Minimuma takso';

  @override
  String get seerrMinVotes => 'Minimumaj voĉoj';

  @override
  String get seerrOriginalLanguage => 'Originala Lingvo';

  @override
  String get seerrRuntime => 'Daŭro';

  @override
  String get seerrStatusReturning => 'Revenanta';

  @override
  String get seerrStatusPlanned => 'Planita';

  @override
  String get seerrStatusInProduction => 'En produktado';

  @override
  String get seerrStatusCanceled => 'Nuligita';

  @override
  String get seerrStatusPilot => 'Pilota epizodo';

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
  String get subtitleHdrSeparate => 'Aparta HDR-stilo';

  @override
  String get subtitleHdrSeparateSubtitle =>
      'Blanko estas multe pli hela en HDR ol en SDR, do malpli hela stilo ĉi tie evitas blindigan brilon';

  @override
  String get subtitleBold => 'Grasa teksto';

  @override
  String get subtitleStrokeWidth => 'Konturdiko de teksto';

  @override
  String get subtitleFont => 'Tiparo';

  @override
  String get subtitleFontDescription =>
      'Tiparoj elŝutiĝas el Google Fonts, kiam vi unue elektas ilin';

  @override
  String subtitleFontDownloadFailed(String font) {
    return 'Ne eblis elŝuti la tiparon $font';
  }

  @override
  String get subtitleShadow => 'Teksta ombro';

  @override
  String get subtitleShadowIntensity => 'Intenseco de ombro';

  @override
  String get subtitleShadowOffset => 'Deŝovo de ombro';

  @override
  String get subtitleShadowBlur => 'Malakreco de ombro';

  @override
  String get scrollSensitivity => 'Ruluma sentemo';

  @override
  String get scrollSensitivitySubtitle =>
      'Kiom rulumas unu ŝtupo de la musrado';

  @override
  String get mediaDetailsAndSpoilers => 'Mediaj detaloj kaj intrigmalkaŝoj';

  @override
  String get openTrailersExternally =>
      'Malfermu antaŭfilmojn en ekstera aplikaĵo';

  @override
  String get openTrailersExternallySubtitle =>
      'Antaŭfilmoj malfermiĝas en la aplikaĵo YouTube aŭ retumilo anstataŭ en la enkonstruita ludilo';

  @override
  String get hideDetailsMediaDescription => 'Kaŝu enhavpriskribon';

  @override
  String get hideDetailsMediaDescriptionSubtitle =>
      'Kaŝi la priskriban tekston de la filmo aŭ epizodo.';

  @override
  String get toggleMediaDescriptionVisibility =>
      'Ŝaltu videblecon de enhavpriskriboj';

  @override
  String get toggleMediaDescriptionVisibilityDescription =>
      'Kaŝu enhavpriskribojn en diversaj detalpaĝoj.';

  @override
  String get mediaDescriptionVisibilityTitle => 'Videbleco de enhavpriskriboj';

  @override
  String get hideMediaDescriptionMovie => 'Filmpaĝoj';

  @override
  String get hideMediaDescriptionMovieSubtitle =>
      'Kaŝu priskribojn en detalpaĝoj de filmoj';

  @override
  String get hideMediaDescriptionShow => 'Paĝoj de serioj';

  @override
  String get hideMediaDescriptionShowSubtitle =>
      'Kaŝu priskribojn en detalpaĝoj de televidserioj';

  @override
  String get hideMediaDescriptionSeason => 'Paĝoj de sezonoj';

  @override
  String get hideMediaDescriptionSeasonSubtitle =>
      'Kaŝu priskribojn en detalpaĝoj de sezonoj';

  @override
  String get hideMediaDescriptionEpisode => 'Paĝoj de epizodoj';

  @override
  String get hideMediaDescriptionEpisodeSubtitle =>
      'Kaŝu priskribojn en detalpaĝoj de epizodoj, epizodlistoj de sezonoj kaj en la ludila panelo';

  @override
  String get hideMediaDescriptionBoxSet => 'Paĝoj de kolektoj';

  @override
  String get hideMediaDescriptionBoxSetSubtitle =>
      'Kaŝu priskribojn en paĝoj de kolektoj kaj kestkompletoj';

  @override
  String get detailUseSeriesThumbnails => 'Uzi bildetojn de serio';

  @override
  String get detailUseSeriesThumbnailsSubtitle =>
      'Anstataŭigu ĉiujn bildetojn en la klasika detalpaĝo per la bildeto de la serio';

  @override
  String get minimalistEpisodeDetails => 'Epizodaj detaloj en Minimalisma';

  @override
  String get minimalistEpisodeDetailsSubtitle =>
      'Montru la priskribon, daŭron kaj progreson de ĉiu epizodo sur la epizodkartoj de Minimalisma.';

  @override
  String get hideHomeMediaDescription => 'Kaŝu enhavpriskribon';

  @override
  String get hideHomeMediaDescriptionSubtitle =>
      'Kaŝi la priskriban tekston de la filmo aŭ epizodo.';

  @override
  String get hideHomeWatchProgress => 'Kaŝi rigardprogreson';

  @override
  String get hideHomeWatchProgressSubtitle =>
      'Kaŝi la progresstangon sur afiŝoj, kiujn vi komencis rigardi.';

  @override
  String get hideHomeUnwatchedCount => 'Kaŝi nombron de nerigarditaj';

  @override
  String get hideHomeUnwatchedCountSubtitle =>
      'Kaŝi la insignon, kiu montras, kiom da epizodoj restas por rigardi.';

  @override
  String get continueWatchingAndNextUpHeader => 'Daŭrigi rigardadon kaj Sekve';

  @override
  String get setupSkip => 'Preterpasu agordadon';

  @override
  String get setupNavbarQuestion => 'Kie estu la navigado?';

  @override
  String get setupMediaBarQuestion =>
      'Kiel aspektu la supro de via hejmekrano?';

  @override
  String get setupHomeRowsQuestion => 'Kiel aspektu viaj vicoj?';

  @override
  String get setupDetailQuestion =>
      'Kiel aspektu filmo aŭ serio, kiam vi malfermas ĝin?';

  @override
  String get setupTourQuestion =>
      'Ĉio estas preta. Jen kio alia troviĝas ĉi tie.';

  @override
  String get setupPlaybackLanguages => 'Lingvoj de ludado';

  @override
  String get setupOptional => 'Laŭvola';

  @override
  String get setupStyleClassic => 'Klasika';

  @override
  String get setupStyleModern => 'Moderna';

  @override
  String get setupRowsClassicHint =>
      'Kompakta. Pli da vicoj samtempe sur la ekrano.';

  @override
  String get setupRowsModernHint => 'Pli grandaj kartoj kun titoloj sube.';

  @override
  String get setupRowsCarouselHint => 'Afiŝoj kun granda detala panelo sube.';

  @override
  String get setupDetailClassicHint => 'Ĉio centrita en unu stako.';

  @override
  String get setupDetailModernHint =>
      'Kineca, kun langetoj por rolantaro kaj aldonaĵoj.';

  @override
  String get setupStyleSpotlight => 'Fokuslumo';

  @override
  String get setupDetailSpotlightHint =>
      'Ĉefbildo unue, kun ŝpruckartoj por rolantaro kaj ekstraĵoj.';

  @override
  String get setupStyleNouveau => 'Nouveau';

  @override
  String get setupDetailNouveauHint =>
      'Plenekrane, kun sekcioj unu sub la alia anstataŭ langetoj.';

  @override
  String get setupStyleMinimalist => 'Minimalisma';

  @override
  String get setupDetailMinimalistHint =>
      'Artaĵo, unu ludbutono kaj la epizodoj.';

  @override
  String get setupStyleStage => 'Scenejo';

  @override
  String get setupDetailStageHint =>
      'La afiŝo antaŭe, kun ludbutono sube kaj la detaloj apude.';

  @override
  String get setupStylePremiere => 'Premiero';

  @override
  String get setupDetailPremiereHint =>
      'La titolo centrigita super plenekrana fonbildo, kun ĉio alia malsupre en la paĝo.';

  @override
  String get setupStyleQuickLook => 'Rapida rigardo';

  @override
  String get setupDetailQuickLookHint =>
      'Ŝovpanelo super la nuna ekrano, kun la ludbutono kaj la bazaĵoj, kaj la plena paĝo je unu premo.';

  @override
  String get setupStyleFrost => 'Frosto';

  @override
  String get setupDetailFrostHint =>
      'La titolo en vitra fenestro super sia malklarigita bildo, kun langetoj sub la butonoj.';

  @override
  String get setupStyleMarquee => 'Markezo';

  @override
  String get setupDetailMarqueeHint =>
      'Lumigitaj langetoj super la titolo, bileto por ludi kaj ĉiu parto de la paĝo en sia propra langeto.';

  @override
  String get marqueeNowShowing => 'Nun montrata';

  @override
  String get marqueeDirectorsWriters => 'Reĝisoroj kaj scenaristoj';

  @override
  String get marqueePartOf => 'Parto de';

  @override
  String marqueeEpisodeNumber(int episode) {
    return 'E$episode';
  }

  @override
  String marqueeEpisodeRange(int first, int last) {
    return 'E$first-$last';
  }

  @override
  String get marqueeDirectPlayYes => 'Rekta ludado en ĉi tiu aparato';

  @override
  String get marqueeEpisodeDetails => 'Detaloj de epizodo';

  @override
  String get marqueeOpenSeason => 'Malfermu sezonon';

  @override
  String get marqueeNowReading => 'Nun legata';

  @override
  String marqueeSeriesBook(String series, int number) {
    return '$series, libro $number';
  }

  @override
  String marqueeChapterOf(int number, int count) {
    return 'Ĉapitro $number el $count';
  }

  @override
  String get marqueePerson => 'Persono';

  @override
  String marqueeInTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'En $count titoloj',
      one: 'En 1 titolo',
    );
    return '$_temp0';
  }

  @override
  String get marqueeComingSoon => 'Baldaŭ aperos';

  @override
  String get marqueeNotInLibrary => 'Ne en via biblioteko';

  @override
  String marqueeRequestedOn(String date) {
    return 'Petita je $date';
  }

  @override
  String get marqueeArtist => 'Artisto';

  @override
  String marqueeItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count eroj',
      one: '1 ero',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filmoj',
      one: '1 filmo',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmOf(int position, int count) {
    return '$position el $count';
  }

  @override
  String marqueeInLibrary(int count) {
    return '$count en via biblioteko';
  }

  @override
  String get marqueeDirectPlayNo => 'Transkodiĝas en ĉi tiu aparato';

  @override
  String get setupNavbarStyleQuestion => 'Kiel aspektu la malsupra breto?';

  @override
  String get setupTopNavbarStyleQuestion => 'Kiel aspektu la supra breto?';

  @override
  String get setupSidebarStyleQuestion => 'Kiel aspektu la flankpanelo?';

  @override
  String get setupNavbarStyleDockHint =>
      'Ŝvebanta pilolo kun etiketoj sub ĉiu langeto.';

  @override
  String get setupNavbarStyleSplitHint =>
      'Serĉo havas propran butonon, kaj la breto malgrandiĝas dum vi rulumas.';

  @override
  String get setupNavbarStyleStripHint =>
      'Plenlarĝa breto laŭ la malsupra rando.';

  @override
  String get setupPickALook => 'Elektu aspekton';

  @override
  String get setupTourMoreHeader => 'Pliaĵoj atendas en Agordoj';

  @override
  String get setupTourBulletRequests => 'Petoj en Seerr';

  @override
  String get setupTourBulletThemes => 'Propraj etosoj';

  @override
  String get setupTourBulletDownloads => 'Senretaj elŝutoj';

  @override
  String get setupTourBulletMore => 'Kaj multe pli';

  @override
  String setupStepOf(int current, int total) {
    return 'Paŝo $current el $total';
  }

  @override
  String get setupCurrent => 'Nuna';

  @override
  String get setupMoonbaseTitle => 'Aldonu Moonbase al via servilo';

  @override
  String get setupMoonbaseHint =>
      'Senpaga servila kromprogramo, kiu malŝlosas pli da funkcioj de Moonfin';

  @override
  String get setupMoonbaseIntro =>
      'Moonbase estas senpaga kaj ruliĝas en via servilo. Per ĝi, Moonfin ricevas:';

  @override
  String get setupMoonbaseAskAdmin =>
      'Nur servila administranto povas instali ĝin. Sendu ĉi tiun ligilon al la administranto.';

  @override
  String get setupMoonbaseManualSteps =>
      'La instalado postulas kelkajn paŝojn en via servilo. Ĉiuj troviĝas ĉe ĉi tiu ligilo.';

  @override
  String get setupMoonbaseInstalling => 'Instalante Moonbase...';

  @override
  String get setupMoonbaseInstalled =>
      'Moonbase estas instalita. Ĝi aktiviĝos kiam la servilo rekomenciĝos, kio haltigos ĉion nun ludatan.';

  @override
  String get setupMoonbaseRestarting =>
      'La servilo restartiĝas. Moonbase ŝaltiĝos, kiam ĝi denove funkcios.';

  @override
  String get moonbaseFeatureSync => 'Agordoj sinkronigitaj inter viaj aparatoj';

  @override
  String get moonbaseFeatureRatings => 'Kromaj taksoj kaj recenzoj de TMDB';

  @override
  String get moonbaseFeatureRows => 'Propraj vicoj el viaj plej ŝatataj listoj';

  @override
  String get moonbaseFeatureGames => 'Retroludoj kun sinkronigitaj konservaĵoj';

  @override
  String get moonbaseFeatureCalendar => 'Kalendaro de venontaĵoj';

  @override
  String get moonbaseFeatureCollections => 'Via propra ordigo por ĉiu kolekto';

  @override
  String get moonbaseFeatureMessages => 'Mesaĝoj de via servila administranto';

  @override
  String setupMoonbaseInstallFailed(String error) {
    return 'Ne eblis instali Moonbase. $error';
  }

  @override
  String get setupTvHint =>
      'Supren kaj malsupren por antaŭrigardi · OK por elekti · Reen dufoje por preterpasi';

  @override
  String get setupNavbarTopHint => 'Langetoj trans la supro de la ekrano.';

  @override
  String get setupNavbarLeftHint =>
      'Maldika strio de piktogramoj laŭ la maldekstra flanko.';

  @override
  String get setupNavbarBottomHint =>
      'Langetoj laŭ la malsupra rando, facile atingeblaj per via dikfingro.';

  @override
  String get setupMediaBarMoonfinHint =>
      'Granda artaĵo kun la titolo, detaloj kaj resumo surmetitaj.';

  @override
  String get setupMediaBarMakdHint =>
      'Granda artaĵo kun elstara titola logotipo.';

  @override
  String get setupMediaBarBookshelfHint =>
      'Titoloj vicigitaj kiel librospinoj, kun la elstarigita turnita antaŭen.';

  @override
  String get setupMediaBarGalleryHint =>
      'La elstarigita titolo malfermita, kun kelkaj sekvaj vicigitaj apud ĝi.';

  @override
  String get setupMediaBarBannerHint =>
      'Pli malalta rubando super viaj vicoj, por ke pli da ili havu lokon sur la ekrano.';

  @override
  String get setupMediaBarAyaHint =>
      'Artaĵo unue en kadrita panelo, kun viaj vicoj tuj sube.';

  @override
  String get setupMediaBarOffHint =>
      'Neniu elstara areo. Hejmo malfermiĝas rekte al viaj vicoj.';

  @override
  String get runSetupAgain => 'Rulu la agordadon denove';

  @override
  String get serverMessages => 'Mesaĝoj';

  @override
  String get serverMessagesEmpty => 'Ankoraŭ neniuj mesaĝoj de via servilo';

  @override
  String get serverMessagesMarkAllRead => 'Marku ĉiujn kiel legitajn';

  @override
  String get serverMessagesShowButton => 'Montru butonon Mesaĝoj';

  @override
  String get serverMessagesShowButtonSubtitle =>
      'Aldonas butonon al la menuo por mesaĝoj senditaj de la administranto de via servilo';

  @override
  String get showBookDiscoverTab => 'Montru malkovron en librobiblioteko';

  @override
  String get showBookDiscoverTabDescription =>
      'Foliumu titolojn el Open Library kaj LibriVox en viaj bibliotekoj de libroj kaj aŭdlibroj';

  @override
  String get bookFoldersAsSeries => 'Traktu librodosierujojn kiel seriojn';

  @override
  String get bookFoldersAsSeriesDescription =>
      'Trakti dosierujojn kun libroj kiel seriojn anstataŭ fidi la metadatumojn de unuopaj libroj';

  @override
  String get autoDownloadNewEpisodes => 'Aŭtomate elŝutu novajn epizodojn';

  @override
  String get autoDownloadStop => 'Ĉesigu aŭtomatan elŝutadon';

  @override
  String autoDownloadKeepUnwatchedSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Elŝutas novajn epizodojn, ĝis $count nerigarditaj samtempe',
      one: 'Elŝutas novajn epizodojn, ĝis 1 nerigardita samtempe',
      zero: 'Elŝutas ĉiun novan epizodon',
    );
    return '$_temp0';
  }

  @override
  String autoDownloadStopSubtitle(String quality) {
    return 'Ŝaltita • $quality';
  }

  @override
  String get autoDownloadTranscodedForegroundNote =>
      'Transkoditaj kvalitoj elŝutiĝas nur dum Moonfin estas malfermita. Origina kvalito elŝutiĝas ankaŭ en la fono.';

  @override
  String get autoDownloadTranscodedRunningNote =>
      'Transkoditaj elŝutoj ne povas esti daŭrigataj post interrompo kaj rekomenciĝas de la komenco. Origina kvalito povas esti daŭrigata.';

  @override
  String get autoDownloadForegroundOnly =>
      'Elŝutiĝas nur dum Moonfin estas malfermita';

  @override
  String get autoDownloadQualityTitle => 'Kvalito de aŭtomata elŝutado';

  @override
  String autoDownloadEnabledFor(String title) {
    return 'Aŭtomata elŝutado ŝaltita por $title';
  }

  @override
  String autoDownloadStoppedFor(String title) {
    return 'Aŭtomata elŝutado ĉesigita por $title';
  }

  @override
  String get smartDownloadsSection => 'Inteligentaj elŝutoj';

  @override
  String get smartDownloadsEnable => 'Elŝutu sekvajn epizodojn';

  @override
  String get smartDownloadsEnableDescription =>
      'Kiam vi finas epizodon en ajna aparato, Moonfin elŝutas la sekvajn. La epizodoj, kiujn ĝi elŝutas, estas forigataj post rigardado.';

  @override
  String get smartDownloadsKeepReady => 'Konservendaj elŝutitaj epizodoj';

  @override
  String smartDownloadsKeepReadySubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Konservas la sekvajn $count epizodojn elŝutitaj',
      one: 'Konservas la sekvan epizodon elŝutita',
    );
    return '$_temp0';
  }

  @override
  String get smartDownloadsKeepReadyLowered =>
      'Jam elŝutitaj epizodoj restas en via aparato. La nova nombro aplikiĝas al estontaj elŝutoj.';

  @override
  String get autoDownloadSection => 'Aŭtomataj elŝutoj';

  @override
  String get autoDownloadEnable => 'Ŝaltu aŭtomatajn elŝutojn';

  @override
  String get autoDownloadEnableSubtitle =>
      'Elŝutas novajn epizodojn de la serioj, kiujn vi sekvas. Ekzistantajn epizodojn vi ankoraŭ povas elŝuti permane.';

  @override
  String get autoDownloadKeepUnwatched => 'Konservu nerigarditajn epizodojn';

  @override
  String get autoDownloadKeepAll => 'Ĉiuj';

  @override
  String get autoDownloadDelete => 'Forigo de elŝutitaj epizodoj';

  @override
  String get autoDownloadDeleteFollowedSubtitle =>
      'Kiam forigi epizodojn elŝutitajn por serioj, kiujn vi sekvas, post kiam vi rigardis ilin';

  @override
  String get removeWatchedDownloads => 'Forigo de rigarditaj elŝutoj';

  @override
  String get removeWatchedDownloadsSubtitle =>
      'Kiam forigi epizodojn kaj filmojn, kiujn vi mem elŝutis. Nur tiuj, kiujn vi rigardas post ŝalto de ĉi tio, estas forigataj';

  @override
  String get removeWatchedAsk => 'Demandu min';

  @override
  String get deleteFinishedDownloadTitle => 'Ĉu forigi ĉi tiun elŝuton?';

  @override
  String deleteFinishedDownloadMessage(String title) {
    return 'Vi finis la rigardadon de $title. Forigu ĝian elŝuton por liberigi spacon, aŭ konservu ĝin kaj ĉesu demandi.';
  }

  @override
  String get notNow => 'Ne nun';

  @override
  String get keepDownloaded => 'Konservu elŝutite';

  @override
  String get keepDownloadedSubtitle =>
      'Neniam aŭtomate forigu ĉi tion post rigardado';

  @override
  String get autoDownloadDeleteNever => 'Neniam';

  @override
  String get autoDownloadDeleteImmediately => 'Tuj post rigardado';

  @override
  String get autoDownloadDeleteAfterDay => '1 tagon post rigardado';

  @override
  String get autoDownloadDeleteAfterWeek => '1 semajnon post rigardado';

  @override
  String get autoDownloadBackgroundRefresh => 'Kontrolu en la fono';

  @override
  String get autoDownloadBackgroundRefreshSubtitle =>
      'Permesu al la sistemo periode kontroli, ĉu estas novaj epizodoj, dum Moonfin estas fermita';

  @override
  String get autoDownloadBackgroundRefreshDenied =>
      'Fona refreŝigo de aplikaĵoj estas malŝaltita por Moonfin. Ŝaltu ĝin en Agordoj de iOS.';

  @override
  String get autoDownloadBackgroundRestrictedAndroid =>
      'Fona uzado estas limigita por Moonfin en Agordoj de Android.';

  @override
  String get autoDownloadCheckNow => 'Kontrolu nun';

  @override
  String get autoDownloadChecking => 'Kontrolante...';

  @override
  String get autoDownloadNeverChecked => 'Ankoraŭ ne kontrolita';

  @override
  String autoDownloadLastCheck(String when, int queued) {
    String _temp0 = intl.Intl.pluralLogic(
      queued,
      locale: localeName,
      other: '$queued epizodoj envicigitaj',
      one: '1 epizodo envicigita',
      zero: 'nenio nova',
    );
    return 'Lasta kontrolo $when: $_temp0';
  }

  @override
  String autoDownloadLastCheckFailed(String when, String error) {
    return 'Lasta kontrolo ($when) malsukcesis: $error';
  }

  @override
  String get autoDownloadFollowedSeries => 'Sekvataj serioj';

  @override
  String get autoDownloadNoSubscriptions =>
      'Malfermu serion kaj elektu \"Aŭtomate elŝutu novajn epizodojn\" en ĝia elŝuta menuo';

  @override
  String get autoDownloadRemove => 'Ĉesu sekvi';

  @override
  String get autoDownloadStorageFull => 'Nesufiĉa spaco';

  @override
  String get autoDownloadWaitingForWifi => 'Atendante konekton per WiFi';

  @override
  String get downloadNotificationRunning => 'Elŝutante';

  @override
  String downloadNotificationRunningBatch(int done, int total) {
    return 'Elŝutante ($done/$total)';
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
      other: 'Elŝutoj finiĝis',
      one: 'Elŝuto finiĝis',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSaved(String name) {
    return '$name konservita por senreta uzo';
  }

  @override
  String downloadNotificationSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count eroj konservitaj por eksterreta uzo',
      one: '1 ero konservita por eksterreta uzo',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSeriesEpisodes(String series, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count epizodoj',
      one: '1 epizodo',
    );
    return '$series: $_temp0';
  }

  @override
  String get downloadNotificationFailedTitle => 'Elŝuto malsukcesis';

  @override
  String downloadNotificationFailedBody(String name, String error) {
    return '$name: $error';
  }

  @override
  String get serverMessagesNotificationTitle => 'Fora mesaĝo';

  @override
  String get serverMessagesNotificationReceived => 'Mesaĝo ricevita';

  @override
  String get downloadStorageLimitReached =>
      'Spaclimo atingita. Liberigu spacon aŭ pligrandigu la limon.';

  @override
  String downloadNotEnoughStorage(String needed, String free) {
    return 'Nesufiĉa spaco: necesas $needed, disponeblas $free';
  }

  @override
  String get autoDownloadStorageFullTitle =>
      'Nesufiĉa spaco por novaj epizodoj';

  @override
  String autoDownloadStorageFullBody(int count, String name, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count epizodoj atendas spacon.',
      one: '$name bezonas $size.',
    );
    return '$_temp0 Liberigu spacon aŭ altigu la elŝutan limon.';
  }

  @override
  String get pageTransitions => 'Paĝaj transiroj';

  @override
  String get pageTransitionsSubtitle =>
      'Alĝustigas la daŭron de forvelko dum navigado inter paĝoj';

  @override
  String get navigationSpeed => 'Navigrapido';

  @override
  String get navigationSpeedSubtitle =>
      'Alĝustigas, kiom rapide la fokusindikilo moviĝas inter eroj kaj vicoj';

  @override
  String get modernCardsTransitionSpeed => 'Transira rapido de modernaj kartoj';

  @override
  String get modernCardsTransitionSpeedSubtitle =>
      'Ĝustigas la animacian rapidon, kiam fokusitaj modernaj kartoj pligrandiĝas';

  @override
  String get animationSpeedExtraSlow => 'Ekstreme malrapida';

  @override
  String get animationSpeedSlow => 'Malrapida';

  @override
  String get animationSpeedMedium => 'Meza';

  @override
  String get animationSpeedFast => 'Rapida';

  @override
  String get animationSpeedOff => 'Malŝaltita';

  @override
  String get pageTransitionFadeNone => 'Sen forvelko';

  @override
  String get pageTransitionFadeShort => 'Mallonga forvelko';

  @override
  String get pageTransitionFadeMedium => 'Meza forvelko';

  @override
  String get pageTransitionFadeLong => 'Longa forvelko';

  @override
  String get siriRemoteSwipeSensitivity => 'Ŝovsentemo de tuŝplato';

  @override
  String get siriRemoteSwipeSensitivityDescription =>
      'Kiom malproksimen moviĝas la fokuso por ĉiu ŝovo sur la tuŝplato de Siri Remote';

  @override
  String get appleTvHomeScreen => 'Hejmekrano de Apple TV';

  @override
  String get topShelf => 'Top Shelf';

  @override
  String get topShelfDescription =>
      'Kion montras la hejmekrano de Apple TV super la ikono de Moonfin, kiam ĝi estas elektita. Ĉi tiu agordo restas en ĉi tiu aparato.';

  @override
  String get topShelfLatestMedia => 'Plej nova enhavo';

  @override
  String get topShelfAppBanner => 'Rubando de Moonfin';

  @override
  String get keepVideoClearOfDynamicIsland =>
      'Tenu videon for de Dynamic Island';

  @override
  String get keepVideoClearOfDynamicIslandDescription =>
      'En pejzaĝa orientiĝo la fotilujo kovras unu randon de la ekrano. Ĉi tio tenas la bildon for de ĝi, kio influas nur videojn sufiĉe larĝajn por atingi tiom.';

  @override
  String get bottomNavbarStyle => 'Stilo de malsupra breto';

  @override
  String get bottomNavbarStyleDock => 'Doko';

  @override
  String get bottomNavbarStyleSplit => 'Dividita';

  @override
  String get bottomNavbarStyleStrip => 'Strio';

  @override
  String get bottomNavbarTabs => 'Langetoj de malsupra breto';

  @override
  String get bottomNavbarTabsDescription =>
      'Alpinglu ĝis 3 langetojn inter Hejmo kaj Vi. Ĉio cetera troviĝas en la centro de la malsupra navigbreto.';

  @override
  String get bottomNavbarTabsAutomatic => 'Aŭtomata';

  @override
  String get bottomNavbarTabsPinned => 'Alpinglitaj';

  @override
  String get bottomNavbarTabsAvailable => 'Disponebla';

  @override
  String get bottomNavbarTabsReset => 'Restarigu al aŭtomata';

  @override
  String get bottomNavbarTabsLimit =>
      'Vi povas alpingli ĝis 3 langetojn. Forigu unu por alpingli alian.';

  @override
  String get bottomNavbarTabTurnedOff => 'Malŝaltita sub Butonoj';

  @override
  String get bottomNavbarSplitSearchNote =>
      'En la stilo Dividita, Serĉo ĉiam havas propran butonon.';

  @override
  String get bottomNavbarButtonsNote =>
      'Ĉi tiuj determinas, kio aperas en la centro de la malsupra navigbreto kaj kiujn langetojn vi povas alpingli al la malsupra breto. Langetoj jam en la breto ne estas listigitaj ĉi tie.';

  @override
  String get navYou => 'Vi';

  @override
  String get cinemaSkipPrerolls => 'Preterpasa butono de kineja reĝimo';

  @override
  String get cinemaSkipPrerollsDescription =>
      'Montru butonon \"Preterpasu\" dum antaŭfilmoj, reklamoj kaj aliaj antaŭludoj de Kineja reĝimo.';

  @override
  String get detailsPage => 'Detala paĝo';

  @override
  String get storageAndDownloads => 'Konservejo kaj elŝutoj';

  @override
  String get integrations => 'Integriĝoj';

  @override
  String get settingsSync => 'Sinkronigo de agordoj';

  @override
  String get settingsSyncSubtitle =>
      'Sinkronigo de la kromaĵo Moonbase kaj personigaj profiloj';

  @override
  String get navigationBar => 'Navigbreto';

  @override
  String get homeRows => 'Vicoj';

  @override
  String get arrangeRows => 'Aranĝu vicojn';

  @override
  String get arrangeRowsSubtitle =>
      'Ŝaltu aŭ malŝaltu vicojn kaj movu ilin per Maldekstren kaj Dekstren';

  @override
  String get homeRowsSubtitle =>
      'Ŝaltu aŭ malŝaltu vicojn kaj ŝanĝu ilian ordon';

  @override
  String get rowOptions => 'Opcioj de vicoj';

  @override
  String get rowOptionsSubtitle => 'Ordigo kaj enhavo por ĉiu vico';

  @override
  String get imageTypePerRow => 'Bildtipo por ĉiu vico';

  @override
  String get externalSources => 'Eksteraj fontoj';

  @override
  String get qualityAndDecoding => 'Kvalito kaj malkodado';

  @override
  String get qualityAndDecodingSubtitle =>
      'Bitrapido, distingivo, malkodado, HDR kaj Dolby Vision';

  @override
  String get skippingAndAutoplay => 'Preterpasado kaj aŭtoludado';

  @override
  String get advancedPlayback => 'Altnivela ludado';

  @override
  String get advancedPlaybackSubtitle =>
      'Ludila direktado, eksteraj ludiloj kaj mpv';

  @override
  String get advancedPlaybackOpenInExternalPlayer =>
      'Malfermu en ekstera ludilo';

  @override
  String get advancedPlaybackTranscodeHigh =>
      'Transkodu fluon: alta kvalito (1080p)';

  @override
  String get advancedPlaybackTranscodeMedium =>
      'Transkodu fluon: meza kvalito (720p)';

  @override
  String get advancedPlaybackTranscodeLow =>
      'Transkodu fluon: malalta kvalito (480p)';

  @override
  String get settingsAccountSubtitle =>
      'Ensaluto, PIN-kodo, porinfana reĝimo, gepatra kontrolo kaj sinkronigo de agordoj';

  @override
  String get settingsGeneralSubtitle => 'Lingvo, horloĝo, enigo kaj rendimento';

  @override
  String get settingsAppearanceSubtitle =>
      'Navigado, hejmekrano, bibliotekoj, detalpaĝo kaj etosoj';

  @override
  String get settingsHomeScreenSubtitle =>
      'Vicoj, enhavbreto, aspekto kaj eksteraj fontoj';

  @override
  String get settingsLibrariesEntrySubtitle =>
      'Videbleco, ordigo kaj paĝoj de bibliotekoj';

  @override
  String get settingsDetailsPageSubtitle =>
      'Aranĝo, butonoj, sekcioj, taksoj kaj temmuziko';

  @override
  String get settingsPlaybackSubtitle =>
      'Ludilo, kvalito, aŭdio, subtitoloj, preterpaso kaj komunaj rigardadoj';

  @override
  String get settingsStorageSubtitle =>
      'Elŝutoj, konserveja loko kaj bilda kaŝmemoro';

  @override
  String get settingsServicesSubtitle => 'Seerr kaj atinginsignoj';

  @override
  String get settingsSignInSection => 'Ensaluto';

  @override
  String get settingsFamilySection => 'Familio';

  @override
  String get settingsServersSection => 'Serviloj';

  @override
  String get settingsLanguageSection => 'Lingvo';

  @override
  String get settingsInputSection => 'Enigo';

  @override
  String get settingsMotionSection => 'Movado';

  @override
  String get settingsContentsSection => 'Enhavo';

  @override
  String get settingsLooksSection => 'Aspekto';

  @override
  String get settingsAudioAndSubtitlesSection => 'Aŭdio kaj subtitoloj';

  @override
  String get settingsSkippingAndQueueSection => 'Preterpasado kaj ludvico';

  @override
  String get settingsWatchTogetherSection => 'SyncPlay Ebligita';

  @override
  String get settingsAdvancedSection => 'Altnivela';

  @override
  String get settingsDecodingAndRenderingSection => 'Malkodado kaj bildigo';

  @override
  String get settingsAudioStreamSection => 'Aŭdia fluo';

  @override
  String get settingsAudioOutputSection => 'Aŭdia eligo';

  @override
  String get settingsPassthroughSettingsSection => 'Agordoj de trapasigo';

  @override
  String get settingsSeerrHomePageRowsSection => 'Hejmpaĝaj vicoj de Seerr';

  @override
  String get settingsSavedCustomHomeRowsSection =>
      'Savitaj propraj hejmaj vicoj';

  @override
  String get settingsRewatchSection => 'Rerigardo';

  @override
  String get favoritesSwitchViewSection => 'Ŝanĝu vidon';

  @override
  String get playerSettingsSubtitle =>
      'Regiloj, poziciŝanĝo, ludilaj butonoj kaj bildeta antaŭrigardo';

  @override
  String get siloPasswordChangeTitle => 'Elektu novan pasvorton';

  @override
  String get siloPasswordChangeMessage =>
      'Ĉi tiu konto havas provizoran pasvorton. Elektu novan por fini la ensaluton.';

  @override
  String get siloPasswordChangeNew => 'Nova pasvorto';

  @override
  String get siloPasswordChangeConfirm => 'Konfirmu novan pasvorton';

  @override
  String get siloPasswordChangeSubmit => 'Ŝanĝu pasvorton';

  @override
  String siloPasswordChangeTooShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Uzu almenaŭ $count signojn',
      one: 'Uzu almenaŭ 1 signon',
    );
    return '$_temp0';
  }

  @override
  String get siloPasswordChangeTooLong => 'Tiu pasvorto estas tro longa';

  @override
  String get siloPasswordChangeMismatch => 'La pasvortoj ne kongruas';

  @override
  String get siloPasswordChangeSameAsTemporary =>
      'Elektu pasvorton malsaman al la provizora';

  @override
  String get siloPasswordChangeFailed =>
      'Ne eblis ŝanĝi la pasvorton. Provu denove.';

  @override
  String get siloPasswordChangeUnavailable =>
      'Ĉi tiu konto havas provizoran pasvorton, kaj ĉi tiu servilo ne permesas ŝanĝi ĝin ĉi tie. Ŝanĝu ĝin en la retaplikaĵo de Silo, kaj poste ensalutu denove.';

  @override
  String get siloPasswordChangedSignInAgain =>
      'Via pasvorto estis ŝanĝita. Ensalutu per la nova pasvorto.';

  @override
  String get siloServerRowSubtitle => 'De via servilo';

  @override
  String get playlistSortReleaseDate => 'Eldondato';

  @override
  String get playlistSortCriticRating => 'Takso de kritikistoj';

  @override
  String get playlistSortRuntime => 'Daŭro';

  @override
  String get playlistSortLastPlayed => 'Laste Ludita';

  @override
  String get playlistSortPlayCount => 'Ludnombro';

  @override
  String get playlistSortRandom => 'Hazarda';

  @override
  String playlistFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aktivaj',
      one: '1 aktiva',
    );
    return '$_temp0';
  }

  @override
  String get playlistNoMatchingTracks =>
      'Neniu trako kongruas kun la aktivaj filtriloj';

  @override
  String get librarySortPlaylistOrder => 'Ordo de ludlisto';

  @override
  String get librarySortDateAdded => 'Aldondato';

  @override
  String get librarySortDateEpisodeAdded => 'Aldondato de epizodo';

  @override
  String get librarySortParentalRating => 'Aĝklasifiko';

  @override
  String get librarySortMyRating => 'Mia takso';

  @override
  String get librarySortAlbumArtist => 'Albuma artisto';

  @override
  String get librarySortAlbum => 'Albumo';

  @override
  String get librarySortArtist => 'Artisto';

  @override
  String get librarySortTrackNumber => 'Traknumero';

  @override
  String get librarySortGenre => 'Ĝenro';

  @override
  String get librarySortFoldersFirst => 'Dosierujoj unue';

  @override
  String get librarySortLength => 'Daŭro';

  @override
  String get homeScreenBackdrop => 'Fonbildo de la hejmekrano';

  @override
  String get homeScreenBackdropFullScreen => 'Plena ekrano';

  @override
  String get homeScreenBackdropCorner => 'Angulo';

  @override
  String get homeScreenBackdropTop => 'Supro';

  @override
  String get detailsScreenBackdrop => 'Fonbildo de detala ekrano';

  @override
  String get shuffleBackdrops => 'Miksu fonbildojn';

  @override
  String get shuffleBackdropsDescription =>
      'Montru fonbildojn laŭ servila aŭ hazarda ordo';

  @override
  String get backdropDuration => 'Daŭro de fonbildo';

  @override
  String get detailsBackdropSize => 'Grando de fonbildo';

  @override
  String get detailsBackdropFullScreen => 'Plena ekrano';

  @override
  String get detailsBackdropFit => 'Fit';

  @override
  String get libraryBackdrops => 'Fonbildoj de bibliotekoj';

  @override
  String get playbackInfoChannel => 'Kanalo';

  @override
  String get playbackInfoProgram => 'Programo';

  @override
  String get playbackInfoWhy => 'Kial';

  @override
  String get playbackInfoServerCompatibilityCheck =>
      'Kongrueckontrolo de servilo';

  @override
  String get playbackInfoBitrateUnavailable => 'Bitrapido nedisponebla';

  @override
  String get playbackInfoQualityLimit => 'Kvalitlimo';

  @override
  String get playbackInfoFrameRate => 'Kadrorapido';

  @override
  String get playbackInfoDelivery => 'Liverado';

  @override
  String get playbackInfoFile => 'Dosiero';

  @override
  String get playbackInfoTechnical => 'Teknikaĵoj';

  @override
  String get playbackInfoDevice => 'Aparato';

  @override
  String get playbackInfoAudioRoute => 'Aŭdia vojo';

  @override
  String get playbackInfoSurround51 => '5.1 ĉirkaŭsono';

  @override
  String get playbackInfoSurround71 => '7.1 ĉirkaŭsono';

  @override
  String playbackInfoChannelCount(int count) {
    return '$count kanaloj';
  }

  @override
  String get playbackInfoBurnedIn => 'Enbruligita de la servilo';

  @override
  String playbackInfoOriginal(String value, String original) {
    return '$value (originale $original)';
  }

  @override
  String playbackInfoConvertedFrom(String value, String source) {
    return '$value (konvertita el $source)';
  }

  @override
  String playbackInfoResolutionConverted(
    String name,
    String size,
    String source,
  ) {
    return '$name ($size, konvertita el $source)';
  }

  @override
  String get playbackInfoNoteDirectPlay =>
      'Ludante la originalan dosieron senŝanĝe.';

  @override
  String get playbackInfoNoteDirectStream =>
      'La servilo repakas la dosieron sen konverti ĝin.';

  @override
  String get playbackInfoNoteLiveRelay =>
      'La servilo plusendas la kanalon sen konverti ĝin.';

  @override
  String playbackInfoFrameRateFrom(String rate, String source) {
    return '$rate fps ($source)';
  }

  @override
  String get playbackInfoRateSourceHeader => 'flua kaplinio';

  @override
  String get playbackInfoRateSourceMeasured => 'mezurita';

  @override
  String get playbackInfoRateSourceServer => 'servilo';

  @override
  String get playbackInfoServerFrameRate => 'Servila kadrorapido';

  @override
  String get playbackInfoScan => 'Skanado';

  @override
  String get playbackInfoProgressive => 'Progresiva';

  @override
  String get playbackInfoInterlaced => 'Interplektita';

  @override
  String get playbackInfoRepeatedFields => 'Telecinigita (ripetitaj kampoj)';

  @override
  String get playbackInfoHdmiOutput => 'HDMI-eligo';

  @override
  String playbackInfoDisplayMode(String width, String height, String rate) {
    return '$width×$height @ $rate Hz';
  }

  @override
  String get playbackInfoRateCorrections => 'Rapidkorektoj';

  @override
  String get playbackInfoAudioOutput => 'Eligo';

  @override
  String playbackInfoPassthroughOf(String codec) {
    return 'Trapasigo ($codec)';
  }

  @override
  String playbackInfoDecodedTo(String channels) {
    return 'Malkodita ($channels)';
  }

  @override
  String get playbackInfoNoteTranscodeVideo =>
      'La servilo konvertas la videon, por ke ĉi tiu aparato povu ludi ĝin.';

  @override
  String get playbackInfoNoteTranscodeAudio =>
      'La servilo konvertas la aŭdion, por ke ĉi tiu aparato povu ludi ĝin.';

  @override
  String get playbackInfoNoteTranscodeBoth =>
      'La servilo konvertas la videon kaj aŭdion, por ke ĉi tiu aparato povu ludi ĝin.';

  @override
  String get playbackInfoNoteTranscodeUnknown =>
      'La servilo konvertas ĉi tiun dosieron, por ke ĉi tiu aparato povu ludi ĝin.';

  @override
  String get playbackInfoNoteTranscodeVideoBitrate =>
      'La servilo konvertas la videon por resti sub la elsenda limo.';

  @override
  String get playbackInfoNoteTranscodeAudioBitrate =>
      'La servilo konvertas la aŭdion por resti sub la elsenda limo.';

  @override
  String get playbackInfoNoteTranscodeBothBitrate =>
      'La servilo konvertas la videon kaj la aŭdion por resti sub la elsenda limo.';

  @override
  String get playbackInfoNoteTranscodeUnknownBitrate =>
      'La servilo konvertas ĉi tiun dosieron por resti sub la elsenda limo.';

  @override
  String get playbackInfoNoteOffline => 'Elŝutita kopio estas ludata.';

  @override
  String get playbackInfoWhyForced =>
      'Transkodigo estas devigita en la agordoj';

  @override
  String get playbackInfoWhyBitrate => 'La bitrapido superas la elsendlimon';

  @override
  String get playbackInfoWhyContainer =>
      'Ĉi tiu aparato ne povas ludi ĉi tiun dosiertipon';

  @override
  String get playbackInfoWhyVideo =>
      'Ĉi tiu aparato ne povas ludi ĉi tiun videan formaton';

  @override
  String get playbackInfoWhyHdr =>
      'Ĉi tiu aparato ne povas montri ĉi tiun formaton de HDR';

  @override
  String get playbackInfoWhyAudio =>
      'Ĉi tiu aparato ne povas ludi ĉi tiun aŭdian formaton';

  @override
  String get playbackInfoWhySubtitles =>
      'Subtitoloj estas enkodigataj en la videon';

  @override
  String get playbackInfoWhyOther => 'Ne eblis ludi la dosieron rekte';

  @override
  String playbackInfoWhyBitrateLimit(String bitrate, String limit) {
    return '$bitrate superas la fluigan limon de $limit';
  }

  @override
  String playbackInfoWhyContainerName(String container) {
    return 'Ĉi tiu aparato ne povas malfermi dosierojn en formato $container';
  }

  @override
  String playbackInfoWhyVideoCodec(String codec) {
    return 'Ĉi tiu aparato ne povas ludi videon $codec';
  }

  @override
  String playbackInfoWhyVideoProfileUnknown(String codec) {
    return 'La servilo ne povis kontroli la profilon $codec de ĉi tiu fluo.';
  }

  @override
  String playbackInfoWhyVideoProfile(String codec, String profile) {
    return 'Ĉi tiu aparato ne povas ludi videon $codec $profile';
  }

  @override
  String playbackInfoWhyVideoLevel(String codec, String level) {
    return 'Ĉi tiu aparato ne povas ludi videon $codec de nivelo $level';
  }

  @override
  String playbackInfoWhyVideoBitDepth(int bits) {
    return 'Ĉi tiu aparato ne povas ludi $bits-bitan videon';
  }

  @override
  String playbackInfoWhyVideoResolution(String resolution) {
    return 'Ĉi tiu aparato ne povas ludi videon $resolution';
  }

  @override
  String playbackInfoWhyVideoFrameRate(String fps) {
    return 'Ĉi tiu aparato ne povas ludi videon je $fps fps';
  }

  @override
  String get playbackInfoWhyInterlaced =>
      'Ĉi tiu aparato ne povas ludi interplektitan videon';

  @override
  String get playbackInfoWhyAnamorphic =>
      'Ĉi tiu aparato ne povas ludi anamorfan videon';

  @override
  String playbackInfoWhyHdrName(String range) {
    return 'Ĉi tiu aparato ne povas montri $range';
  }

  @override
  String playbackInfoWhyAudioCodec(String format) {
    return 'Ĉi tiu aparato ne povas ludi aŭdion $format';
  }

  @override
  String playbackInfoWhyAudioProfile(String fullFormat) {
    return 'Ĉi tiu aparato ne povas ludi $fullFormat';
  }

  @override
  String playbackInfoWhyAudioChannels(String channels) {
    return 'Ĉi tiu aparato ne povas ludi aŭdion $channels';
  }

  @override
  String playbackInfoWhyAudioSampleRate(String rate) {
    return 'Ĉi tiu aparato ne povas ludi aŭdion je $rate kHz';
  }

  @override
  String playbackInfoWhyAudioBitDepth(int bits) {
    return 'Ĉi tiu aparato ne povas ludi $bits-bitan aŭdion';
  }

  @override
  String get playbackInfoWhyAudioExternal =>
      'La aŭdia trako estas en aparta dosiero';

  @override
  String get playbackInfoWhySecondaryAudio =>
      'Ĉi tiu aparato povas ludi nur la unuan aŭdian trakon';

  @override
  String playbackInfoWhySubtitleFormat(String format) {
    return 'Subtitoloj de formato $format estas enbruligataj en la videon';
  }

  @override
  String get playbackInfoDroppedFrames => 'Preterlasitaj kadroj';

  @override
  String get playFromServer => 'Ludu de la servilo';

  @override
  String get settingsApplePlayerUi => 'Videoludilo';

  @override
  String get settingsApplePlayerUiStandard => 'Norma';

  @override
  String get settingsApplePlayerUiNative => 'Denaska Apple-stilo';

  @override
  String get playerTransportPosition => 'Ludbutonoj';

  @override
  String get playerTransportPositionDescription =>
      'Montru butonojn por ludi, preterpasi kaj salti meze de la video aŭ fiksitajn en la malsupra breto';

  @override
  String get playerTransportOnScreen => 'Sur ekrano';

  @override
  String get playerTransportDocked => 'Fiksita';

  @override
  String get incompleteRecording => 'Nekompleta';

  @override
  String incompleteRecordingMinutes(int recorded, int expected) {
    return '$recorded el $expected min';
  }

  @override
  String completeShowingScheduled(String dateTime) {
    return 'Kompleta elsendo planita je $dateTime';
  }

  @override
  String completeCopyRecorded(String dateTime) {
    return 'Kompleta kopio registrita je $dateTime';
  }

  @override
  String get noCompleteShowingFound => 'Neniu kompleta elsendo trovita';

  @override
  String get keepAsComplete => 'Konservu kiel kompletan';

  @override
  String get keptAsComplete => 'Markita kiel kompleta';

  @override
  String get unableToKeepAsComplete => 'Ne eblas marki kiel kompletan';

  @override
  String recordPromptTitle(String name) {
    return 'Registru: $name';
  }

  @override
  String recordPromptStarted(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          'Ĉi tiu elsendo komenciĝis antaŭ $minutes minutoj, do la registraĵo maltrafos la komencon.',
      one: 'Ĉi tiu elsendo komenciĝis antaŭ 1 minuto, do la registraĵo maltrafos la komencon.',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptAlsoRecordLater =>
      'Ĉu registri ankaŭ la estontan elsendon por kompleta registraĵo?';

  @override
  String get recordPromptSearchLater =>
      'Ĉu ankaŭ aŭtomate registri venontan elsendon, tuj kiam ĝi troviĝos, por havi kompletan registraĵon?';

  @override
  String get recordPromptNow => 'Nun';

  @override
  String get recordPromptLater => 'Estonta elsendo';

  @override
  String recordPromptAired(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min jam elsenditaj',
      one: '1 min jam elsendita',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptUncertainMatch =>
      'Kongruigita nur laŭ titolo kaj priskribo. Kontrolu, ĉu temas pri la sama programo.';

  @override
  String get recordPromptDescriptionsDiffer =>
      'La priskriboj malsamas, do ĉi tio eble estas alia programo.';

  @override
  String recordPromptSameEpisode(int season, int episode) {
    return 'Sama epizodo (S$season:E$episode)';
  }

  @override
  String get recordPromptAlreadyScheduled => 'Jam programita por registrado';

  @override
  String get recordPromptTomorrow => 'Morgaŭ';

  @override
  String get recordNowOnly => 'Registru nur nun';

  @override
  String recordNowAnd(String when) {
    return 'Registru nun kaj $when';
  }

  @override
  String get recordNowAndLater => 'Registru nun kaj estontan elsendon';

  @override
  String recordOnlyLater(String when) {
    return 'Registru nur $when';
  }

  @override
  String get recordLaterShowingOnly => 'Registru nur estontan elsendon';

  @override
  String get laterShowingOnlyRequested =>
      'La estonta elsendo estos registrita.';

  @override
  String get unableToRequestLaterShowingOnly =>
      'Ne eblis peti la estontan elsendon, do nenio estos registrita.';

  @override
  String get laterShowingRequested =>
      'Registrado komenciĝis. Ankaŭ estonta elsendo estos registrita.';

  @override
  String get unableToRequestLaterShowing =>
      'Registrado komenciĝis, sed ne eblis peti estontan elsendon.';

  @override
  String get siloCodeSignIn => 'Ensalutu per kodo';

  @override
  String siloCodeSignInInstruction(String address) {
    return 'Skanu la QR-kodon per via telefono, aŭ iru al $address sur iu ajn ensalutinta aparato kaj enigu ĉi tiun kodon:';
  }

  @override
  String get siloCodeSignInInstructionNoLink =>
      'Enigu ĉi tiun kodon en Silo sur aparato, kie vi estas ensalutinta:';

  @override
  String get siloCodeSignInOpened =>
      'Kodo trovita. Aprobu la ensaluton sur via alia aparato.';

  @override
  String get siloCodeSignInDenied => 'Ĉi tiu ensaluto estis rifuzita.';

  @override
  String get siloCodeSignInNewCode => 'Akiru novan kodon';

  @override
  String get siloCodeSignInOff =>
      'Ensaluto per kodo estas malŝaltita sur ĉi tiu servilo.';

  @override
  String get siloCodeSignInPasswordChangeRequired =>
      'Ĉi tiu konto havas provizoran pasvorton. Ensalutu unufoje per la pasvorto por anstataŭigi ĝin.';

  @override
  String get siloApproveSignIn => 'Aprobu ensaluton';

  @override
  String get siloApproveSignInHint => 'Kodo montrata sur la alia aparato';

  @override
  String get siloApproveSignInApprove => 'Aprobi';

  @override
  String get siloApproveSignInDone => 'Aprobita. La alia aparato ensalutas.';

  @override
  String get siloApproveSignInNoRequest =>
      'Neniu ensaluto atendas kun tiu kodo. Kontrolu ĝin, aŭ akiru novan kodon sur la alia aparato.';

  @override
  String get siloNativeOfferTitle => 'Ĉu konektiĝi rekte al Silo?';

  @override
  String siloNativeOfferMessage(String serverName, String address) {
    return 'Ĉi tiu adreso estas la Jellyfin-kongrua servo de $serverName. Moonfin povas konektiĝi rekte al Silo ĉe $address, kun la propraj funkcioj de Silo.';
  }

  @override
  String get siloNativeOfferUse => 'Uzu Silo';

  @override
  String get siloNativeOfferKeep => 'Konservu Jellyfin';

  @override
  String get siloAppUpdateRequired =>
      'Ĉi tiu servilo de Silo bezonas pli novan version de Moonfin. Ĝisdatigu Moonfin por uzi ĝin.';

  @override
  String get siloServerUpdateRequired =>
      'Ĉi tiu servilo de Silo estas tro malnova por ĉi tiu versio de Moonfin. Ĝisdatigu Silo por uzi ĝin.';

  @override
  String get siloTooManyAttempts => 'Tro multaj provoj. Provu denove poste.';

  @override
  String siloTooManyAttemptsWait(String wait) {
    return 'Tro da provoj. Provu denove post $wait.';
  }

  @override
  String get siloServerBusy =>
      'La servilo estas okupita aŭ ankoraŭ startas. Provu denove poste.';

  @override
  String siloServerBusyWait(String wait) {
    return 'La servilo estas okupita aŭ ankoraŭ startas. Provu denove post $wait.';
  }

  @override
  String siloWaitSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sekundoj',
      one: '1 sekundo',
    );
    return '$_temp0';
  }

  @override
  String siloWaitMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutoj',
      one: '1 minuto',
    );
    return '$_temp0';
  }

  @override
  String get siloPlaybackUnavailable =>
      'Ludado ne disponeblas en ĉi tiu servilo de Silo.';

  @override
  String get siloPlaybackUpdateRequired =>
      'Ĉi tiu servilo de Silo bezonas pli novan version de Moonfin por ludi.';

  @override
  String get siloPlaybackEndedOnServer =>
      'La ludado estis finita en la servilo de Silo.';

  @override
  String get siloPlaybackStoppedOnServer =>
      'La ludado estis haltigita en la servilo Silo.';

  @override
  String siloPinTitle(String name) {
    return 'PIN por $name';
  }

  @override
  String get siloPinHint => 'PIN';

  @override
  String get siloPinUnlock => 'Malŝlosu';

  @override
  String get siloPinRemember => 'Memori PIN en ĉi tiu aparato';

  @override
  String get siloPinWrong => 'Tiu PIN ne estas ĝusta.';

  @override
  String get siloPinLocked =>
      'Tro multaj malĝustaj PIN-kodoj. Provu denove poste.';

  @override
  String siloPinLockedWait(String wait) {
    return 'Tro multaj malĝustaj PIN-kodoj. Provu denove post $wait.';
  }

  @override
  String get siloPinFailed => 'Ne eblis kontroli la PIN-kodon. Provu denove.';

  @override
  String trailerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count antaŭfilmoj',
      one: '1 antaŭfilmo',
    );
    return '$_temp0';
  }

  @override
  String trailerNumber(int number) {
    return 'Antaŭfilmo $number';
  }

  @override
  String get subtitled => 'Subtitolita';

  @override
  String get rommAccount => 'RomM-konto';

  @override
  String get rommAccountIntro =>
      'Ligu vian RomM-konton por ludi el via propra RomM-biblioteko kaj gardi viajn konservaĵojn en RomM.';

  @override
  String get rommLinkAccount => 'Ligu RomM-konton';

  @override
  String get rommLinkInstructions =>
      'Ensalutu en RomM kaj enigu ĉi tiun kodon por ligi vian konton.';

  @override
  String rommLinkScanOrVisit(String url) {
    return 'Skanu la QR-kodon per via telefono, aŭ iru al $url';
  }

  @override
  String get rommOpen => 'Malfermu RomM';

  @override
  String get rommWaitingForApproval =>
      'Atendante, ke vi aprobu la kodon en RomM...';

  @override
  String rommLinkedAs(String username) {
    return 'Ligita kiel $username';
  }

  @override
  String get rommLinked => 'Via RomM-konto estas ligita.';

  @override
  String get rommUnlinkNote =>
      'Post malligo, Moonfin ne plu uzos vian RomM-ŝlosilon. La ŝlosilo restas en RomM ĝis vi forigos ĝin el viaj API-ĵetonoj tie.';

  @override
  String get rommUnlink => 'Malligu';

  @override
  String get rommLinkExpired =>
      'La kodo eksvalidiĝis antaŭ ol ĝi estis aprobita. Ligu denove por akiri novan.';

  @override
  String get rommLinkDenied => 'La ligo estis rifuzita en RomM.';

  @override
  String get rommUnreachable =>
      'Moonfin ne povis atingi RomM. Provu denove post momento.';

  @override
  String get rommNotAvailable => 'Ĉi tiu servilo ne havas RomM-bibliotekon.';

  @override
  String get rommAccountLoadFailed => 'Ne eblis ŝargi vian RomM-konton.';

  @override
  String get reviews => 'Recenzoj';

  @override
  String get detailSectionReviews => 'Recenzoj';

  @override
  String spotlightReviewsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count recenzoj',
      one: '1 recenzo',
    );
    return '$_temp0';
  }

  @override
  String get readOnTmdb => 'Legu ĉe TMDB';

  @override
  String get addServerButtonSubtitle =>
      'Per adreso, aŭ per konto de Plex aŭ Emby Connect';

  @override
  String get addServerChooseHow => 'Elektu, kiel vi ŝatus konektiĝi.';

  @override
  String get addServerAddressChoice =>
      'Jellyfin, Emby aŭ Silo en via reto aŭ rete';

  @override
  String get addServerPlexChoice =>
      'Uzu vian konton de Plex por trovi ĝiajn servilojn';

  @override
  String get addServerAddressHelp =>
      'La sama adreso, kiun vi malfermus en retumilo, inkluzive de la pordo.';

  @override
  String get addServerDetectNote =>
      'Funkcias kun Jellyfin, Emby kaj Silo. Adreso de Plex malfermas la ensaluton de Plex.';

  @override
  String addServerChecking(String address) {
    return 'Kontrolante $address';
  }

  @override
  String get addServerUnreachableDetail =>
      'Kontrolu la adreson kaj pordon, kaj certigu, ke la servilo funkcias.';

  @override
  String get addServerFound => 'Servilo trovita';

  @override
  String get addServerFoundNote => 'Daŭrigu por elekti, kiu ensalutas.';

  @override
  String get addServerUseDifferentAddress => 'Uzu alian adreson';

  @override
  String musicArtistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count artistoj',
      one: '1 artisto',
    );
    return '$_temp0';
  }

  @override
  String musicSongCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kantoj',
      one: '1 kanto',
    );
    return '$_temp0';
  }

  @override
  String musicPlaylistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ludlistoj',
      one: '1 ludlisto',
    );
    return '$_temp0';
  }

  @override
  String musicPlayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ludadoj',
      one: '1 ludado',
    );
    return '$_temp0';
  }

  @override
  String get allArtists => 'Ĉiuj artistoj';

  @override
  String get libraryZToA => 'Z ĝis A';

  @override
  String get musicSortYear => 'Jaro';

  @override
  String get musicFilter => 'Filtru';

  @override
  String get musicGenreFilterTitle => 'Filtru laŭ ĝenro';

  @override
  String get openAlbum => 'Malfermu albumon';

  @override
  String get openPlaylist => 'Malfermu ludliston';

  @override
  String get allSongsAToZ => 'Ĉiuj kantoj A ĝis Z';

  @override
  String get musicMix => 'Mikso';

  @override
  String get musicMixEverything => 'Ĉio';

  @override
  String get musicMixEverythingSubtitle => '300 hazardaj kantoj';

  @override
  String get mostPlayed => 'Plej ludataj';

  @override
  String get musicMixMostPlayedSubtitle => 'Viaj plej bonaj 100';

  @override
  String get musicMixFreshArrivals => 'Freŝaj alvenoj';

  @override
  String get musicMixFreshArrivalsSubtitle => 'La 100 plej novaj kantoj';

  @override
  String get musicMixRediscover => 'Remalkovru';

  @override
  String get musicMixRediscoverSubtitle =>
      'Plej ŝatataj, kiujn vi lastatempe ne ludis';

  @override
  String get musicSortMostAlbums => 'Plej multaj albumoj';

  @override
  String bookSeriesPosition(int index, int total) {
    return 'Libro $index el $total';
  }

  @override
  String bookFavoriteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ŝatataj',
      one: '1 ŝatata',
    );
    return '$_temp0';
  }

  @override
  String get bookSortZToA => 'Z ĝis A';

  @override
  String get bookSortMostTitles => 'Plej multaj titoloj';

  @override
  String get bookSurpriseMe => 'Surprizu min';

  @override
  String get bookShuffleAudiobooks => 'Miksu aŭdlibrojn';

  @override
  String get bookStartReading => 'Komencu legi';

  @override
  String get bookOtherBooks => 'Aliaj libroj';

  @override
  String get bookDiscoverSearchBooks => 'Serĉu en Open Library';

  @override
  String get bookDiscoverSearchAudiobooks => 'Serĉu en LibriVox';

  @override
  String get bookDiscoverFeatured => 'Elstarigita';

  @override
  String get bookReaderControlsAutoHide => 'Regiloj kaŝiĝas aŭtomate';

  @override
  String get bookReaderControlsStayVisible => 'Regiloj restas videblaj';

  @override
  String get settingsLivePreview => 'Rekta antaŭrigardo';

  @override
  String get settingsHide => 'Hide settings';

  @override
  String get settingsShow => 'Show settings';

  @override
  String settingsPreviewShowsOn(String screen) {
    return 'Videblas en la antaŭrigardo de $screen';
  }

  @override
  String get settingsPreviewNotShown => 'Ne montrata en la antaŭrigardo';

  @override
  String settingsPreviewAudioRowsOffInHomeRows(String group, String disabled) {
    return 'Albumoj, Artistoj kaj Aŭdiaj ludlistoj estas ĉiuj malŝaltitaj. Por montri unu, iru al Vicoj, malfermu $group sub $disabled, kaj ŝaltu ĝin.';
  }

  @override
  String settingsPreviewAudioRowsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'Por vidi Albumojn, Artistojn aŭ Aŭdiajn ludlistojn en Hejmo, unue ŝaltu $setting. Poste iru al Vicoj, malfermu $group sub $disabled, kaj ŝaltu unu.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRows(
    String group,
    String disabled,
  ) {
    return 'La vico Kolektoj estas malŝaltita. Por montri ĝin, iru al Vicoj, malfermu $group sub $disabled kaj ŝaltu ĝin.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'Por vidi la vicon Kolektoj en Hejmo, unue ŝaltu $setting. Poste iru al Vicoj, malfermu $group sub $disabled kaj ŝaltu ĝin.';
  }

  @override
  String get settingsPreviewRowsOffInKidsMode =>
      'Infana reĝimo tenas ĉi tiujn vicojn ekster Hejmo, do ĉi tiuj agordoj ne ŝanĝas ĝin.';

  @override
  String settingsPreviewNeedsRowInRows(String disabled) {
    return 'Ŝaltu vicon en Vicoj, sub $disabled';
  }

  @override
  String settingsPreviewNeedsSwitchAndRow(String setting) {
    return 'Ŝaltu la agordon $setting, poste ŝaltu vicon en Vicoj';
  }

  @override
  String get settingsPreviewKeptOffByKidsMode =>
      'Infana reĝimo tenas ĉi tion ekster Hejmo';

  @override
  String get settingsPreviewAudioRowsEmpty =>
      'Ne estas muziko por montri, do Hejmo preterlasas ĉi tiujn vicojn.';

  @override
  String get settingsPreviewRowsEmpty =>
      'Estas nenio montrenda en ĉi tiuj vicoj, do Hejmo preterlasas ilin.';

  @override
  String get settingsPreviewCollectionsEmpty =>
      'Ne estas kolektoj por montri, do Hejmo preterlasas ĉi tiun vicon.';

  @override
  String get settingsPreviewShowEpisodesNote =>
      'Ĉi tio ŝanĝas nur vicojn por unuopa kolekto aldonita en Vicoj. La vico Kolektoj aspektas same.';

  @override
  String get settingsPreviewSaved => 'Konservita';

  @override
  String get smartSearch => 'Inteligenta serĉo';

  @override
  String smartSearchOnSeerr(String seerr) {
    return 'Inteligenta serĉo ĉe $seerr';
  }

  @override
  String get calendar => 'Kalendaro';

  @override
  String get showCalendarButton => 'Montru kalendaran butonon';

  @override
  String get showCalendarButtonSubtitle =>
      'Montru la kalendaron de venontaj epizodoj kaj filmoj en la naviga breto';

  @override
  String get calendarFullCalendar => 'Plena kalendaro';

  @override
  String get calendarUpcoming => 'Venontaj';

  @override
  String get calendarRecentlyAired => 'Lastatempe elsenditaj';

  @override
  String get calendarRemindMe => 'Memorigu min';

  @override
  String get calendarReminderSet => 'Memorigo agordita';

  @override
  String get calendarReminderFailed => 'Ne eblis konservi la memorigon';

  @override
  String get calendarReadyToWatch => 'Pretaj por rigardi';

  @override
  String get calendarComingUpThisWeek => 'Venonte ĉi-semajne';

  @override
  String get calendarNothingUpcoming => 'Nenio venonta';

  @override
  String get calendarNothingRecent => 'Nenio elsendiĝis lastatempe';

  @override
  String get calendarEmptyDay => 'Nenio en ĉi tiu tago';

  @override
  String get calendarStartsIn => 'Komenciĝas post';

  @override
  String get calendarUnitDays => 'tagoj';

  @override
  String get calendarUnitHours => 'h';

  @override
  String get calendarUnitMinutes => 'min';

  @override
  String calendarDayAtTime(String day, String time) {
    return '$day je $time';
  }

  @override
  String get calendarAllDay => 'Tuttage';

  @override
  String get calendarBadgeSeriesPremiere => 'Seria premiero';

  @override
  String get calendarBadgeSeasonPremiere => 'Nova sezono';

  @override
  String get calendarBadgeSeasonFinale => 'Finalo';

  @override
  String get calendarBadgeMidseasonFinale => 'Mezsezona finalo';

  @override
  String get calendarBadgeSeriesFinale => 'Seria finalo';

  @override
  String get calendarBadgeNew => 'NOVA';

  @override
  String get calendarStatusInLibrary => 'En biblioteko';

  @override
  String get calendarNotMonitored => 'Ne monitorata';

  @override
  String get calendarMovieDetails => 'Detaloj de filmo';

  @override
  String get calendarProblemAdminsOnly =>
      'La kalendaro estas limigita al administrantoj en ĉi tiu servilo.';

  @override
  String get calendarProblemNeedsSeerr =>
      'Administranto devas ensaluti en Seerr ene de Moonfin antaŭ ol la kalendaro povos ŝargiĝi.';

  @override
  String get calendarProblemNotConfigured =>
      'Ankoraŭ neniu servilo Sonarr aŭ Radarr estas ligita.';

  @override
  String get calendarProblemFailed => 'Ne eblis ŝargi la kalendaron.';

  @override
  String get calendarSettingsSubtitle =>
      'Stilo, filtriloj kaj agoj por la kalendaro';

  @override
  String get calendarSettingsView => 'Vido';

  @override
  String get calendarSettingsStyle => 'Stilo de kalendaro';

  @override
  String get calendarSettingsStyleDescription =>
      'Kion malfermas la butono Kalendaro. La plena monato atingeblas per unu butono en ambaŭ.';

  @override
  String get calendarSettingsStyleAgenda => 'Agendo';

  @override
  String get calendarSettingsStyleCountdown => 'Retronombrado';

  @override
  String get calendarSettingsWeekStart => 'Semajno komenciĝas je';

  @override
  String get calendarSettingsWhatShows => 'Kio montriĝas';

  @override
  String get calendarSettingsScope => 'Montru';

  @override
  String get calendarSettingsScopeDescription =>
      'Miaj serioj konservas la seriojn, kiujn vi markis kiel ŝatatajn aŭ komencis rigardi';

  @override
  String get calendarSettingsScopeEverything => 'Ĉio';

  @override
  String get calendarSettingsScopeMyShows => 'Miaj serioj';

  @override
  String get calendarSettingsUnmonitored => 'Inkluzivu nekontrolatajn';

  @override
  String get calendarSettingsUnmonitoredSubtitle =>
      'Listigu ankaŭ epizodojn kaj filmojn, kiujn Sonarr kaj Radarr ne estas agorditaj por elŝuti';

  @override
  String get calendarSettingsSpecials => 'Specialaĵoj';

  @override
  String get calendarSettingsSpecialsSubtitle =>
      'Epizodoj de sezono 0, kiel ekstraĵoj kaj feriaj specialaĵoj';

  @override
  String get calendarSettingsBadges => 'Etikedoj de premieroj kaj finaloj';

  @override
  String get calendarSettingsBadgesSubtitle =>
      'Marku premierojn, finalojn kaj novajn sezonojn';

  @override
  String get calendarSettingsColorBy => 'Kolorigo laŭ';

  @override
  String get calendarSettingsColorByDescription =>
      'Tipo distingas epizodojn de filmoj. Stato montras, kio estas en via biblioteko, venonta aŭ mankanta.';

  @override
  String get calendarSettingsColorByType => 'Tajpu';

  @override
  String get calendarSettingsImageType => 'Bildo de karto';

  @override
  String get calendarSettingsImageTypeDescription =>
      'La bildoj en la retronombraj vicoj';

  @override
  String get calendarSettingsSpoilerSafe => 'Sen intrigmalkaŝoj';

  @override
  String get calendarSettingsSpoilerSafeSubtitle =>
      'Kaŝu epizodtitolojn kaj scenbildojn por serioj, en kiuj vi postrestas';

  @override
  String get calendarSettingsActions => 'Agoj';

  @override
  String get calendarSettingsSelectAction => 'Elekto de ero';

  @override
  String get calendarSettingsSelectActionDescription =>
      'Kion faras OK aŭ tuŝeto sur io, kio jam estas en via biblioteko';

  @override
  String get calendarSettingsSelectDetails => 'Malfermu detalojn';

  @override
  String get calendarSettingsSelectPlay => 'Ludu kiam en biblioteko';

  @override
  String get calendarSettingsRequestButton => 'Petbutono';

  @override
  String get calendarSettingsRequestButtonSubtitle =>
      'Montru la petbutonon de Seerr ĉe mankantaj filmoj kaj sezonoj';

  @override
  String get calendarSettingsReminders => 'Memorigiloj';

  @override
  String get calendarSettingsRemindersSubtitle =>
      'Montru la opcion Memorigu min, kiu sendas sciigon, kiam titolo alvenas en vian bibliotekon';

  @override
  String get calendarRowSeeAll => 'Karto \"Vidu ĉiujn\"';

  @override
  String get calendarRowSeeAllSubtitle =>
      'Finu la venontajn vicojn per karto, kiu malfermas la kalendaron';

  @override
  String get showNextAirDate => 'Sekva elsendodato ĉe la fino';

  @override
  String get showNextAirDateSubtitle =>
      'Kiam la sekva epizodo ankoraŭ ne estas en via biblioteko, la karto ĉe la fino de la epizodo indikas, kiam ĝi elsendiĝos';

  @override
  String get afterHoursTitle => 'After Hours';

  @override
  String get afterHoursUnlocked => 'After Hours malŝlosita';

  @override
  String afterHoursPressesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pliaj premoj',
      one: '1 plia premo',
    );
    return '$_temp0';
  }

  @override
  String afterHoursTapsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pliaj frapetoj',
      one: '1 plia frapeto',
    );
    return '$_temp0';
  }

  @override
  String get afterHoursPlay => 'Ludi';

  @override
  String get afterHoursLeaderboards => 'Rangolistoj';

  @override
  String get afterHoursTop3 => 'Plej bonaj 3';

  @override
  String afterHoursScoresFrom(String server) {
    return 'Poentoj el $server';
  }

  @override
  String get afterHoursScoresOnDevice => 'Poentoj en ĉi tiu aparato';

  @override
  String get afterHoursGameOver => 'Ludo finiĝis';

  @override
  String afterHoursNewRank(int rank) {
    return 'Nova #$rank en la listo';
  }

  @override
  String get afterHoursPlayAgain => 'Ludu denove';

  @override
  String get afterHoursBackToArcade => 'Reen al la ludhalo';

  @override
  String get afterHoursArcade => 'Arkado';

  @override
  String get afterHoursLandscapeNote => 'Turniĝas horizontale dum vi ludas';

  @override
  String get afterHoursTouch => 'Tuŝo';

  @override
  String get afterHoursNewTag => 'NOVA';

  @override
  String get afterHoursNoScores => 'Ankoraŭ neniuj poentoj';

  @override
  String get afterHoursPerfect => 'PERFEKTE';

  @override
  String get afterHoursBoxSet => 'KOLEKTSKATOLO';

  @override
  String get afterHoursBufferRun => 'Bufrokuro';

  @override
  String get afterHoursBufferRunGenre => 'Senfina kurado kun gravita inversigo';

  @override
  String get afterHoursBufferRunPitch =>
      'La kuranto de la ŝarga ekrano finfine havas kien iri. Duoble saltu, kaj la gravito renversos ĝin sur la plafonon.';

  @override
  String get afterHoursBufferRunRemote =>
      'OK saltas (denove: aliflanken). Malsupren glitas. Plafone Supren/Malsupren interŝanĝiĝas.';

  @override
  String get afterHoursBufferRunTouch =>
      'Frapetu por salti, kaj denove en la aero por renversiĝi. Ŝovu al via kurflanko por gliti.';

  @override
  String get afterHoursFastForward => 'Rapide antaŭen';

  @override
  String get afterHoursFastForwardGenre => 'Trivoja kurludo';

  @override
  String get afterHoursFastForwardPitch =>
      'Sprinto tra tri koridoroj de vestiblo. Transsaltu malaltaĵojn, kaj memoru, ke la krevmaizaj ĉaroj ne cedas al iu ajn.';

  @override
  String get afterHoursFastForwardRemote =>
      'Supren kaj Malsupren ŝanĝas vojon. OK saltas.';

  @override
  String get afterHoursFastForwardTouch =>
      'Ŝovu supren aŭ malsupren por ŝanĝi koridoron. Frapetu por salti.';

  @override
  String get afterHoursCableCrawl => 'Kablorampo';

  @override
  String get afterHoursCableCrawlGenre => 'Krada rampoludo';

  @override
  String get afterHoursCableCrawlPitch =>
      'Direktu HDMI-kablon malantaŭ la televidila ŝranko kaj enŝtopu ĝin en signalon. Ĉiu signalstango plilongigas ĝin.';

  @override
  String get afterHoursCableCrawlRemote =>
      'Sagoj turnas. La kablo neniam haltas.';

  @override
  String get afterHoursCableCrawlTouch => 'Ŝovu por turniĝi.';

  @override
  String get afterHoursCaseStack => 'Diskujstako';

  @override
  String get afterHoursCaseStackGenre => 'Unubutona stakludo';

  @override
  String get afterHoursCaseStackPitch =>
      'Konstruu bretaltan turon el Blu-ray-ujoj, ĉiu titolo el via propra biblioteko. Ĉio, kio elstaras trans la rando, estas detranĉata, do faligu ilin tute precize.';

  @override
  String get afterHoursCaseStackRemote => 'OK faligas la ujon.';

  @override
  String get afterHoursCaseStackTouch => 'Frapetu ie ajn por faligi.';

  @override
  String get afterHoursPixelPurge => 'Pikselpurigo';

  @override
  String get afterHoursPixelPurgeGenre => 'Batila brikrompilo';

  @override
  String get afterHoursPixelPurgePitch =>
      'Malbona kodigo lasis la bildon plenan de blokaj artefaktoj, kaj ili rampas iomete malsupren ĉiun sekundon. Resaltigu la ludbutonon de la pozicibreto por forigi ilin, antaŭ ol ili atingos ĝin.';

  @override
  String get afterHoursPixelPurgeRemote =>
      'Maldekstra kaj Dekstra glitigas la pozicibreton. La pilko ekiras mem.';

  @override
  String get afterHoursPixelPurgeTouch => 'Trenu por glitigi la pozicibreton.';

  @override
  String get afterHoursHowToPlay => 'Kiel ludi';

  @override
  String get afterHoursStart => 'Komenco';

  @override
  String get afterHoursBackToGame => 'Reen al la ludo';

  @override
  String get afterHoursEnemies => 'Malamikoj';

  @override
  String get afterHoursObstacles => 'Obstakloj';

  @override
  String get afterHoursPowerups => 'Plifortigiloj';

  @override
  String get afterHoursCastShieldLine => 'Ŝildo, kiu sorbas unu baton.';

  @override
  String get afterHoursCastPointsLine => 'Po 25 poentoj.';

  @override
  String get afterHoursCastLagBat => 'Prokrastvesperto';

  @override
  String get afterHoursCastLagBatLine => 'Alflugas kapalte. Glitu sub ĝi.';

  @override
  String get afterHoursCastGremlin => 'Statika gremlino';

  @override
  String get afterHoursCastGremlinLine =>
      'Saltetas laŭ planko aŭ plafono al vi. Transsaltu ĝin.';

  @override
  String get afterHoursCastCable => 'Kablorulaĵo';

  @override
  String get afterHoursCastCableLine =>
      'Malalte sur planko aŭ plafono. Transsaltu ĝin.';

  @override
  String get afterHoursCastBanner => 'Bufrada rubando';

  @override
  String get afterHoursCastBannerLine =>
      'Glitu sub la ŝildon. Ĝia stango estas muro aliflanke.';

  @override
  String get afterHoursCastSkipIntro => 'Preterpasu enkondukon';

  @override
  String get afterHoursCastSkipIntroLine =>
      'Tri sekundoj da spurto, kiu frakasas ĉion.';

  @override
  String get afterHoursCastPopcorn => 'Krevmaizo';

  @override
  String get afterHoursCastRollingReel => 'Libera bobeno';

  @override
  String get afterHoursCastRollingReelLine =>
      'Ruliĝas en via trako pli rapide ol vi. Transsaltu ĝin.';

  @override
  String get afterHoursCastUsher => 'Placigisto';

  @override
  String get afterHoursCastUsherLine =>
      'Paŝas al vi kaj unufoje ŝanĝas trakon.';

  @override
  String get afterHoursCastVelvetRope => 'Velura ŝnuro';

  @override
  String get afterHoursCastVelvetRopeLine =>
      'Malalta. Transsaltu ĝin aŭ ŝanĝu trakon.';

  @override
  String get afterHoursCastPopcornCart => 'Krevmaiza ĉaro';

  @override
  String get afterHoursCastPopcornCartLine =>
      'Tro alta por transsalti. Ŝanĝu trakon.';

  @override
  String get afterHoursCastFrontRowPass => 'Unuavica permesilo';

  @override
  String get afterHoursCastMagnet => 'Magneto';

  @override
  String get afterHoursCastMagnetLine =>
      'Altiras biletojn el ĉiuj trakoj dum ok sekundoj.';

  @override
  String get afterHoursCastTicket => 'Bileto';

  @override
  String get afterHoursCastBug => 'Interfera cimo';

  @override
  String get afterHoursCastBugLine => 'Vagas hazarde.';

  @override
  String get afterHoursCastTangle => 'Implikaĵo';

  @override
  String get afterHoursCastTangleLine => 'Malrapide postkuras vian ŝtopilon.';

  @override
  String get afterHoursCastStatic => 'Statika';

  @override
  String get afterHoursCastStaticLine =>
      'Morta ĉelo. Unu aperas je ĉiu tria signalo.';

  @override
  String get afterHoursCastBrick => 'Elektrobloko';

  @override
  String get afterHoursCastBrickLine => 'Bloko 2×2 je ĉiu kvina signalo.';

  @override
  String get afterHoursCastGhost => 'Fantomo';

  @override
  String get afterHoursCastGhostLine =>
      'Trapasas ĉion krom la randon dum kvin sekundoj.';

  @override
  String get afterHoursCastSnip => 'Tondo';

  @override
  String get afterHoursCastSnipLine => 'Duonigas la kablon por kromaj poentoj.';

  @override
  String get afterHoursCastSignal => 'Signalo';

  @override
  String get afterHoursCastSignalLine => 'Poentoj, kaj du pliaj segmentoj.';

  @override
  String get afterHoursCastShelfCat => 'Breta kato';

  @override
  String get afterHoursCastShelfCatLine =>
      'Frapetas alvenantan ujon, por ke ĝi glitu pli rapide.';

  @override
  String get afterHoursCastBluCase => 'Blu-ray-ujo';

  @override
  String get afterHoursCastBluCaseLine =>
      'Titolo el via biblioteko. La elstaraĵo fortranĉiĝas.';

  @override
  String get afterHoursCastSteelbook => 'Ŝtalujo';

  @override
  String get afterHoursCastSteelbookLine =>
      'Ĉiu deka ujo. Glitas multe pli rapide.';

  @override
  String get afterHoursCastPerfect => 'Perfekta faligo';

  @override
  String get afterHoursCastPerfectLine =>
      'Faligu ĝin tute ĝuste kaj la stako iom larĝiĝas.';

  @override
  String get afterHoursCastBoxSet => 'Kolektskatolo';

  @override
  String get afterHoursCastBoxSetLine =>
      'Tri perfektaj faligoj sinsekve multe larĝigas ĝin.';

  @override
  String get afterHoursCastDeadPixel => 'Morta bildero';

  @override
  String get afterHoursCastDeadPixelLine =>
      'Falas el blokoj. Kaptite, ĝi ŝrumpigas la tempostangon.';

  @override
  String get afterHoursCastMacroblock => 'Makrobloko';

  @override
  String get afterHoursCastMacroblockLine => 'Unu trafo forigas ĝin.';

  @override
  String get afterHoursCastKeyframe => 'Ŝlosilbildo';

  @override
  String get afterHoursCastKeyframeLine =>
      'Bezonas tri trafojn kaj faligas plifortigilon.';

  @override
  String get afterHoursCastHdrLine =>
      'Duoble larĝa tempostango dum ok sekundoj.';

  @override
  String get afterHoursCastBufferNet => 'Bufro';

  @override
  String get afterHoursCastBufferNetLine =>
      'Reto sub la tempostango, kiu savas unu maltrafon.';

  @override
  String get afterHoursBufferRunCardTouch =>
      'Frapetu por salti, denove aere por renversiĝi. Ŝovu al via flanko por gliti.';

  @override
  String get afterHoursPixelPurgeCardRemote =>
      'Maldekstren kaj dekstren ŝovas la tempostangon.';

  @override
  String get remoteMediaNotificationTitle => 'Sciigo pri fora ludado';

  @override
  String get remoteMediaNotificationSubtitle =>
      'Montru sistemajn aŭdvidajn regilojn dum rigardado sur alia aparato';

  @override
  String get remoteActivityWatching => 'Rigardante en Moonfin';

  @override
  String get remoteActivityListening => 'Aŭskultante en Moonfin';

  @override
  String get clickpadSeeking => 'Permesu saltadon per klakplato';

  @override
  String get clickpadSeekingDescription =>
      'Kiam Maldekstra, Dekstra kaj ŝovoj sur la tuŝplato povas salti. Alie la unua aperigas la regilojn.';

  @override
  String get clickpadSeekingControlsVisible => 'Kiam la regiloj videblas';

  @override
  String get clickpadSeekingPausedOnly => 'Nur dum paŭzo';

  @override
  String get topNavbarStyle => 'Stilo de supra breto';

  @override
  String get topNavbarStyleClassic => 'Klasika';

  @override
  String get topNavbarStyleTabline => 'Langetlinio';

  @override
  String get topNavbarStyleAtlas => 'Atlaso';

  @override
  String get topNavbarStyleClassicHint => 'La norma breto';

  @override
  String get topNavbarStyleTablineHint =>
      'Tekstaj langetoj kun substreko, sen kapsulo';

  @override
  String get topNavbarStyleAtlasHint =>
      'Langetoj malfermas panelon kun ŝparvojoj kaj bildaro';

  @override
  String get sidebarStyle => 'Stilo de flanka breto';

  @override
  String get sidebarStyleClassic => 'Klasika';

  @override
  String get sidebarStyleReel => 'Bobeno';

  @override
  String get sidebarStyleMosaic => 'Mozaiko';

  @override
  String get sidebarStyleClassicHint => 'La norma flanka breto';

  @override
  String get sidebarStyleReelHint => 'Rado, kiu turniĝas tra la cellokoj';

  @override
  String get sidebarStyleMosaicHint =>
      'Panelo da kaheloj kun biblioteka bildaro';

  @override
  String navContinueIn(String section) {
    return 'Daŭrigu en $section';
  }

  @override
  String navFeatured(String title) {
    return 'Elstarigita: $title';
  }

  @override
  String get navOpenMenu => 'Malfermu menuon';

  @override
  String get navReelSwipeHint => 'Ŝovu por turni ĝin, frapetu meze por iri';

  @override
  String siloSectionBecauseYouEnjoy(String genres) {
    return 'Ĉar plaĉas al vi $genres';
  }

  @override
  String get siloSectionBecauseYouWatched => 'Ĉar vi rigardis';

  @override
  String siloSectionBecauseYouWatchedTitle(String title) {
    return 'Ĉar vi rigardis $title';
  }

  @override
  String get siloSectionForYou => 'Por vi';

  @override
  String get siloSectionHiddenGems => 'Kaŝitaj perloj';

  @override
  String get siloSectionHighlyRatedInLibrary =>
      'Alte taksitaj en via biblioteko';

  @override
  String get siloSectionNextInYourSeries => 'Sekve en viaj serioj';

  @override
  String get siloSectionPickedFromYourHistory => 'Elektita el via historio';

  @override
  String get siloSectionPopularOnServer => 'Popularaj en ĉi tiu servilo';

  @override
  String get siloSectionProfilesLikeYouEnjoyed =>
      'Ŝatataj de profiloj similaj al vi';

  @override
  String get siloSectionRandomPicks => 'Hazardaj elektoj';

  @override
  String get siloSectionRecentlyAddedAudiobooks =>
      'Lastatempe aldonitaj aŭdlibroj';

  @override
  String get siloSectionRecentlyAddedEbooks => 'Lastatempe aldonitaj bitlibroj';

  @override
  String siloSectionRecentlyAddedIn(String library) {
    return 'Lastatempe aldonitaj en $library';
  }

  @override
  String get siloSectionRecentlyAddedManga => 'Lastatempe aldonitaj mangaoj';

  @override
  String get siloSectionRecentlyAddedMovies => 'Lastatempe aldonitaj filmoj';

  @override
  String get siloSectionRecentlyAddedTv => 'Lastatempe aldonitaj serioj';

  @override
  String get siloSectionRecentlyReleasedAudiobooks =>
      'Lastatempe aperintaj aŭdlibroj';

  @override
  String get siloSectionRecentlyReleasedEbooks =>
      'Lastatempe aperintaj bitlibroj';

  @override
  String siloSectionRecentlyReleasedEpisodesIn(String library) {
    return 'Lastatempe aperintaj epizodoj en $library';
  }

  @override
  String siloSectionRecentlyReleasedIn(String library) {
    return 'Lastatempe aperintaj en $library';
  }

  @override
  String get siloSectionRecentlyReleasedManga => 'Lastatempe aperintaj mangaoj';

  @override
  String get siloSectionRecentlyReleasedMovies => 'Lastatempe aperintaj filmoj';

  @override
  String get siloSectionRecommendedForYou => 'Rekomendataj por vi';

  @override
  String get siloSectionReturningShows => 'Revenantaj serioj';

  @override
  String get siloSectionSeasonalChristmasClassics => 'Kristnaskaj klasikaĵoj';

  @override
  String get siloSectionSeasonalChristmasComedies => 'Kristnaskaj komedioj';

  @override
  String get siloSectionSeasonalChristmasFamily => 'Familia Kristnasko';

  @override
  String get siloSectionSeasonalChristmasFavorites =>
      'Plej ŝatataj por Kristnasko';

  @override
  String get siloSectionSeasonalChristmasHallmark => 'Hallmark-Kristnasko';

  @override
  String get siloSectionSeasonalChristmasRomcoms =>
      'Kristnaskaj romantikaj komedioj';

  @override
  String get siloSectionSeasonalEasterFaith => 'Paskaj rakontoj';

  @override
  String get siloSectionSeasonalEasterFamily => 'Paskaj filmoj';

  @override
  String get siloSectionSeasonalFamilyMovieNightFavorites =>
      'Plej ŝatataj por la familio';

  @override
  String get siloSectionSeasonalFamilyMovieNight => 'Familia filmvespero';

  @override
  String get siloSectionSeasonalHalloweenAnimated => 'Animacia Haloveno';

  @override
  String get siloSectionSeasonalHalloweenFamily => 'Familia Haloveno';

  @override
  String get siloSectionSeasonalHalloweenFavorites => 'Halovenaj plej ŝatataj';

  @override
  String get siloSectionSeasonalHalloweenHorror => 'Halovenaj hororaĵoj';

  @override
  String get siloSectionSeasonalHalloweenTv => 'Halovena televido';

  @override
  String get siloSectionSeasonalNewYearFavorites => 'Novjaraj filmoj';

  @override
  String get siloSectionSeasonalSaturdayMorningCartoons =>
      'Sabataj matenaj desegnofilmoj';

  @override
  String get siloSectionSeasonalSaturdayMorningModern =>
      'Plej ŝatataj de sabata mateno';

  @override
  String get siloSectionSeasonalSaturdayMorningNineties =>
      'Sabatmatenoj de la 90-aj';

  @override
  String get siloSectionSeasonalStPatricksIrishFilm => 'Irlandaj filmoj';

  @override
  String get siloSectionSeasonalStPatricksIrishTv => 'Irlanda televido';

  @override
  String get siloSectionSeasonalSummerBlockbusters => 'Someraj furoraĵoj';

  @override
  String get siloSectionSeasonalSummerClassicSummer =>
      'Klasikaj someraj filmoj';

  @override
  String get siloSectionSeasonalSummerNostalgia => 'Somera nostalgio';

  @override
  String get siloSectionSeasonalThanksgivingFavorites => 'Dankotagaj filmoj';

  @override
  String get siloSectionSeasonalThanksgivingFeelGood =>
      'Bonhumorigaj plej ŝatataj';

  @override
  String get siloSectionSeasonalValentinesFavorites =>
      'Sankt-Valentenaj plej ŝatataj';

  @override
  String get siloSectionSeasonalValentinesLoveStories => 'Klasikaj amrakontoj';

  @override
  String get siloSectionSeasonalValentinesRomanticDramas => 'Romantikaj dramoj';

  @override
  String get siloSectionSeasonalValentinesRomcoms =>
      'Sankt-Valentenaj romantikaj komedioj';

  @override
  String get siloSectionSeasonalPicks => 'Jarsezonaj elektoj';

  @override
  String siloSectionTopGenre(String genre) {
    return 'Plej bonaj: $genre';
  }

  @override
  String get siloSectionTopPicksToday => 'Plej bonaj elektoj hodiaŭ';

  @override
  String get siloSectionTopRated => 'Plej bone taksitaj';

  @override
  String get siloSectionTopRatedMovies => 'Plej alte taksitaj filmoj';

  @override
  String get siloSectionTopRatedTv => 'Plej alte taksitaj serioj';

  @override
  String get siloSectionTrendingOnServer => 'Furoraj en la servilo';

  @override
  String get siloSectionTrendingThisWeek => 'Furoraj ĉi-semajne';

  @override
  String get recordingsScopeMine => 'Miaj';

  @override
  String get recordingsScopeEveryone => 'Ĉiuj';

  @override
  String get myRecordings => 'Miaj registraĵoj';

  @override
  String get myRecordingsEmpty =>
      'Registraĵoj, kiujn vi planas, aperos ĉi tie.';

  @override
  String get addToMyRecordings => 'Aldonu al miaj registraĵoj';

  @override
  String get addedToMyRecordings => 'Aldonita al miaj registraĵoj';

  @override
  String get addSeriesToMyRecordings => 'Aldonu serion al miaj registraĵoj';

  @override
  String ownerRecordingOne(String name) {
    return '$name registras ĉi tion';
  }

  @override
  String ownerRecordingTwo(String first, String second) {
    return '$first kaj $second registras ĉi tion';
  }

  @override
  String ownerRecordingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aliaj uzantoj registras ĉi tion',
    );
    return '$_temp0';
  }

  @override
  String ownerWaitingOne(String name) {
    return '$name ankaŭ atendas ĉi tion';
  }

  @override
  String ownerWaitingTwo(String first, String second) {
    return '$first kaj $second ankaŭ atendas ĉi tion';
  }

  @override
  String ownerWaitingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ankaŭ $count aliaj uzantoj atendas ĉi tion',
    );
    return '$_temp0';
  }

  @override
  String sharedCancelOne(String name) {
    return '$name ankaŭ havas ĉi tion en Miaj registraĵoj. Nuligo ĉesigas ĝin por ĉiuj.';
  }

  @override
  String sharedCancelTwo(String first, String second) {
    return '$first kaj $second ankaŭ havas ĉi tion en Miaj registraĵoj. Nuligo ĉesigas ĝin por ĉiuj.';
  }

  @override
  String sharedCancelMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Ankaŭ $count aliaj uzantoj havas ĉi tion en Miaj registraĵoj. Nuligo haltigas ĝin por ĉiuj.',
    );
    return '$_temp0';
  }

  @override
  String sharedDeleteOne(String name) {
    return '$name ankaŭ havas ĉi tion en Miaj registraĵoj. Forigo forprenas ĝin por ĉiuj.';
  }

  @override
  String sharedDeleteTwo(String first, String second) {
    return '$first kaj $second ankaŭ havas ĉi tion en Miaj registraĵoj. Forigo forprenas ĝin por ĉiuj.';
  }

  @override
  String sharedDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Ankaŭ $count aliaj uzantoj havas ĉi tion en Miaj registraĵoj. Forigo forprenas ĝin de ĉiuj.',
    );
    return '$_temp0';
  }

  @override
  String get sharedKeep => 'Konservu';

  @override
  String get sharedCancelForEveryone => 'Nuligu por ĉiuj';

  @override
  String get sharedDeleteForEveryone => 'Forigu por ĉiuj';

  @override
  String get sharedSeriesChange =>
      'Ankaŭ aliaj uzantoj registras ĉi tiun serion. Ŝanĝoj validas por ĉiuj.';

  @override
  String get sharedKeepAsIs => 'Lasu senŝanĝe';

  @override
  String get sharedChangeForEveryone => 'Ŝanĝu por ĉiuj';

  @override
  String get showOriginalTitle => 'Montru originalan titolon';

  @override
  String get showOriginalTitleDetailsDescription =>
      'Montru la originalan titolon en detalpaĝoj, kiam ĝi diferencas de la lokigita titolo';

  @override
  String get showOriginalTitleLibraryDescription =>
      'Montru la originalan titolon ĉe bibliotekaj eroj, kiam ĝi diferencas de la lokigita titolo';

  @override
  String get originalTitleModeOff => 'Malŝaltita';

  @override
  String get originalTitleModeReplace => 'Montru originalan titolon';

  @override
  String get originalTitleModeSubtitle => 'Montru kiel kromtitolon';

  @override
  String get originalTitleModeParentheses => 'Montru inter krampoj';

  @override
  String get readerLayoutSingle => 'Unupaĝa';

  @override
  String get readerLayoutTwoPage => 'Dupaĝa';

  @override
  String get readerLayoutVertical => 'Vertikala';

  @override
  String get readerRightToLeft => 'De dekstre al maldekstre (mangao)';

  @override
  String get readerLeftToRight => 'De maldekstre dekstren';

  @override
  String get readerThumbnails => 'Bildetoj';

  @override
  String get readerHighlight => 'Elstarigu';

  @override
  String get readerHighlightSaved => 'Elstarigo konservita';

  @override
  String get readerTextSelected => 'Teksto elektita';

  @override
  String get readerSearchInDocument => 'Serĉu en dokumento';

  @override
  String get readerContents => 'Enhavo';

  @override
  String get readerHighlights => 'Elstarigoj';

  @override
  String get readerNoHighlights => 'Ankoraŭ neniuj elstarigoj';

  @override
  String get readerSettings => 'Agordoj de legado';

  @override
  String get readerThemeOriginal => 'Originala';

  @override
  String get readerThemePaper => 'Papero';

  @override
  String get readerThemeQuiet => 'Kvieta';

  @override
  String get readerThemeCalm => 'Trankvila';

  @override
  String get readerThemeNight => 'Nokto';

  @override
  String get readerFontSystem => 'Sistemo';

  @override
  String get readerFontSerif => 'Serifa';

  @override
  String get readerFontSans => 'Senserifa';

  @override
  String get readerFontMono => 'Monofonia';

  @override
  String get readerJustify => 'Ĝisrandigu';

  @override
  String get readerBold => 'Grasa';

  @override
  String get readerScroll => 'Rulumado';

  @override
  String get readerInvertColors => 'Inversigu kolorojn';

  @override
  String get readerMarkRead => 'Marku kiel legitan';

  @override
  String get readerReload => 'Reŝargu';

  @override
  String get readerFontBook => 'Libro';

  @override
  String get readerLinkFailed => 'Ne eblis malfermi ĉi tiun ligilon';

  @override
  String get readerFitPage => 'Adaptu al paĝo';

  @override
  String get readerFitWidth => 'Adaptu al larĝo';

  @override
  String get readerFitHeight => 'Adaptu al alto';

  @override
  String get readerZoom => 'Zomu';

  @override
  String get readerReadNextIssue => 'Legu sekvan numeron';

  @override
  String get readerPdfWrongPassword =>
      'Tiu pasvorto ne malfermas ĉi tiun PDF-dosieron';

  @override
  String get shufflePickBadge => 'HELPU MIN ELEKTI';

  @override
  String shufflePickProgress(int current, int total) {
    return 'Demando $current el $total';
  }

  @override
  String shufflePickProgressShort(int current, int total) {
    return '$current el $total';
  }

  @override
  String get shufflePickYourAnswers => 'VIAJ RESPONDOJ';

  @override
  String get shufflePickChange => 'Ŝanĝu';

  @override
  String shufflePickQuestionCaption(int number) {
    return 'DEMANDO $number';
  }

  @override
  String get shufflePickTypeTitle => 'Ĉu filmo aŭ serio?';

  @override
  String get shufflePickTypeSub => 'Elektu unu, aŭ akceptu kiun ajn.';

  @override
  String get shufflePickMovie => 'Filmo';

  @override
  String get shufflePickShow => 'Serio';

  @override
  String get shufflePickEither => 'Kiu ajn';

  @override
  String get shufflePickAnythingGoes => 'Ĉio taŭgas';

  @override
  String get shufflePickMovieOrShow => 'Filmo aŭ serio';

  @override
  String shufflePickMovieCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString filmoj',
      one: '1 filmo',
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
      other: '$countString serioj',
      one: '1 serio',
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
      other: '$countString titoloj',
      one: '1 titolo',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickLibraryTitle => 'Kiu biblioteko?';

  @override
  String get shufflePickLibrarySubMovies =>
      'Nur bibliotekoj kun filmoj estas listigitaj.';

  @override
  String get shufflePickLibrarySubShows =>
      'Nur bibliotekoj kun serioj estas listigitaj.';

  @override
  String get shufflePickLibrarySubBoth =>
      'Nur bibliotekoj kun filmoj aŭ serioj estas listigitaj.';

  @override
  String get shufflePickAllLibraries => 'Ĉiuj bibliotekoj';

  @override
  String get shufflePickGenreTitle => 'Ĉu iu specifa ĝenro?';

  @override
  String get shufflePickGenreSub => 'Elektu unu, aŭ lasu ĝin malferma.';

  @override
  String get shufflePickAnyGenre => 'Ajna ĝenro';

  @override
  String get shufflePickTimeTitle => 'Kiom da tempo vi havas?';

  @override
  String get shufflePickTimeSub => 'Ni elektos nur filmojn, kiuj taŭgas.';

  @override
  String get shufflePickTimeShort => 'Malpli ol 90 minutoj';

  @override
  String get shufflePickTimeShortHint => 'Io rapida';

  @override
  String get shufflePickTimeNormal => 'Ĉirkaŭ 2 horoj';

  @override
  String get shufflePickTimeNormalHint => 'Ordinara filmvespero';

  @override
  String get shufflePickTimeLong => 'Eposo';

  @override
  String get shufflePickTimeLongHint => 'Longaj bonvenas';

  @override
  String get shufflePickDoesntMatter => 'Ne gravas';

  @override
  String get shufflePickAnyLength => 'Ajna daŭro';

  @override
  String get shufflePickSeenTitle => 'Ĉu vi jam rigardis ĝin?';

  @override
  String get shufflePickSeenSub =>
      'Restu ĉe novaj, aŭ revenu al malnova ŝataĵo.';

  @override
  String get shufflePickSomethingNew => 'Io nova';

  @override
  String get shufflePickSomethingNewHint => 'Ankoraŭ nerigardita';

  @override
  String get shufflePickRewatch => 'Rerigardo';

  @override
  String get shufflePickRewatchHint => 'Malnova ŝataĵo';

  @override
  String get shufflePickSeenOrNot => 'Rigardita aŭ ne';

  @override
  String get shufflePickProgressTitle => 'Ĉu io nova aŭ daŭrigi rigardadon?';

  @override
  String get shufflePickProgressSub =>
      'Komencu novan serion aŭ daŭrigu jam komencitan.';

  @override
  String get shufflePickStartNew => 'Komencu ion novan';

  @override
  String get shufflePickStartNewHint => 'Serioj, kiujn vi ne komencis';

  @override
  String get shufflePickKeepWatching => 'Daŭrigu rigardadon';

  @override
  String get shufflePickKeepWatchingHint => 'Daŭrigu tie, kie vi haltis';

  @override
  String get shufflePickNewOrStarted => 'Nova aŭ komencita';

  @override
  String get shufflePickSurprise => 'Surprizu min';

  @override
  String get shufflePickPicked => 'ELEKTITA POR VI';

  @override
  String get shufflePickClosest => 'PLEJ PROKSIMA KONGRUAĴO';

  @override
  String shufflePickRelaxed(int count, String answers) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Nenio kongruis kun ĉiuj respondoj, do ĉi tiu elekto ignoras viajn respondojn pri $answers.',
      one:
          'Nenio kongruis kun ĉiuj respondoj, do ĉi tiu elekto ignoras vian respondon pri $answers.',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickRelaxSeen => 'antaŭa rigardo';

  @override
  String get shufflePickRelaxProgress => 'nova aŭ komencita';

  @override
  String get shufflePickRelaxTime => 'tempo';

  @override
  String get shufflePickRelaxGenre => 'ĝenro';

  @override
  String get shufflePickRelaxLibrary => 'biblioteko';

  @override
  String shufflePickAnd(String first, String second) {
    return '$first kaj $second';
  }

  @override
  String get shufflePickMoreInfo => 'Pliaj informoj';

  @override
  String get shufflePickNotThisOne => 'Ne ĉi tiun';

  @override
  String get shufflePickShuffleAgain => 'Miksu denove';

  @override
  String get shufflePickStartOver => 'Rekomencu';

  @override
  String shufflePickCount(int current, int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'Elekto $current el $totalString kongruoj',
      one: 'Elekto $current el 1 kongruo',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickAlsoFits => 'ANKAŬ TAŬGAS';

  @override
  String get shufflePickInProgress => 'En progreso';

  @override
  String get shufflePickNothing => 'Nenio elektebla';

  @override
  String get shufflePickLoadFailed => 'Ne eblis ŝargi el la servilo.';

  @override
  String get subtitleSyncTitle => 'Sinkronigu al aŭdio';

  @override
  String get subtitleSyncAction => 'Sinkronigu';

  @override
  String get subtitleSyncReset => 'Restarigu tempigon';

  @override
  String get subtitleSyncOriginalTiming => 'Originala tempigo';

  @override
  String get subtitleSyncHint =>
      'La servilo aŭskultas la aŭdion kaj movas la subtitolojn por kongrui. Ĉe longa video tio povas daŭri kelkajn minutojn.';

  @override
  String get subtitleSyncQueued => 'Atendante la servilon';

  @override
  String get subtitleSyncAnalyzing => 'Aŭskultante la aŭdion';

  @override
  String get subtitleSyncMatching => 'Kongruigante la subtitolojn';

  @override
  String get subtitleSyncAlreadySynced =>
      'La subtitoloj jam kongruas kun la aŭdio.';

  @override
  String get subtitleSyncNoMatch =>
      'Ĉi tiuj subtitoloj ne kongruas kun la aŭdio. Ili verŝajne estas por alia eldono.';

  @override
  String get subtitleSyncNoAudio =>
      'La servilo ne povas legi la aŭdion de ĉi tiu video.';

  @override
  String get subtitleSyncUnavailable =>
      'La servilo ne povas sinkronigi subtitolojn nun. Provu denove poste.';

  @override
  String get subtitleSyncChanged =>
      'La subtitoloj ŝanĝiĝis dum ili estis sinkronigataj. Provu denove.';

  @override
  String get subtitleSyncFailed => 'La subtitoloj ne povis esti sinkronigitaj.';

  @override
  String get subtitleSyncResetDone => 'Originala tempigo restarigita.';

  @override
  String get subtitleSyncError =>
      'Ne eblis atingi la subtitolan sinkronigon de la servilo.';

  @override
  String get subtitleSyncForbidden =>
      'Ĉi tiu konto ne povas sinkronigi subtitolojn.';

  @override
  String subtitleSyncSynced(String offset) {
    return 'Sinkronigita ($offset)';
  }

  @override
  String get subtitleSyncStillRunning =>
      'La servilo ankoraŭ sinkronigas. La nova tempigo aperos, kiam la subtitoloj ŝargiĝos venontfoje.';

  @override
  String get favoriteMoviesRow => 'Plej ŝatataj filmoj';

  @override
  String get favoriteSeriesRow => 'Plej ŝatataj serioj';

  @override
  String get favoriteEpisodesRow => 'Plej ŝatataj epizodoj';

  @override
  String get favoritePeopleRow => 'Plej ŝatataj homoj';

  @override
  String get favoriteArtistsRow => 'Plej ŝatataj artistoj';

  @override
  String get favoriteMusicVideosRow => 'Plej ŝatataj muzikfilmetoj';

  @override
  String get favoriteAlbumsRow => 'Plej ŝatataj albumoj';

  @override
  String get favoriteSongsRow => 'Plej ŝatataj kantoj';

  @override
  String get imdbListsTitle => 'IMDb-listoj';

  @override
  String get imdbListsSubtitle => 'Ordigu la rangolistajn vicojn de IMDb.';

  @override
  String get tmdbListsTitle => 'TMDB-listoj';

  @override
  String get tmdbListsSubtitle => 'Ordigu la rangolistajn vicojn de TMDB.';

  @override
  String get tmdbListsNeedsKey =>
      'Por uzi ĉi tiun funkcion, agordu la API-ŝlosilon de TMDB en la agordoj de Moonbase.';

  @override
  String get seerrRowsTitle => 'Vicoj de Seerr';

  @override
  String get seerrRowsSubtitle => 'Agordu la malkovrajn vicojn de Seerr.';

  @override
  String get customRowsTitle => 'Propraj vicoj';

  @override
  String get customRowsSubtitle =>
      'POR SPERTULOJ: Agordu proprajn vicojn de Hejmo el diversaj fontoj.';

  @override
  String get mediaTypeBadgesTitle => 'Insignoj de enhavtipo';

  @override
  String get mediaTypeBadgesSubtitle =>
      'Montru etikedojn FILMO / SERIO sur eksteraj kartoj de la hejma vico';

  @override
  String get refreshCustomRowsTitle => 'Refreŝigu proprajn vicojn';

  @override
  String get refreshCustomRowsSubtitle =>
      'Trudu plenan ĝisdatigon de la kaŝmemoroj de propraj vicoj.';

  @override
  String get refreshCustomRowsProgressTitle => 'Refreŝigante proprajn vicojn';

  @override
  String get refreshCustomRowsProgressBody =>
      'Refreŝigante viajn proprajn vicojn kaj ĝisdatigante iliajn kaŝmemorojn...';

  @override
  String get refreshCustomRowsDone => 'Viaj propraj vicoj refreŝiĝis.';

  @override
  String refreshCustomRowsFailed(String detail) {
    return 'Ne eblis refreŝigi proprajn vicojn: $detail';
  }

  @override
  String get rewatchRowTitle => 'Rerigardo';

  @override
  String get displayRewatchRow => 'Montru rerigardan vicon';

  @override
  String get displayRewatchRowSubtitle =>
      'Montru vicon por rerigardo en sekcioj de Hejmo.';

  @override
  String get rewatchSortDescription => 'Elektu ordigmetodon por finitaj eroj';

  @override
  String get rewatchSortRecentlyWatched => 'Lastatempe rigarditaj';

  @override
  String get rewatchSortRandom => 'Hazarda';

  @override
  String get rewatchIncludeMovies => 'Inkluzivi filmojn';

  @override
  String get rewatchIncludeMoviesSubtitle =>
      'Montru rigarditajn filmojn en la vico por rerigardo';

  @override
  String get rewatchIncludeShows => 'Inkluzivi seriojn';

  @override
  String get rewatchIncludeShowsSubtitle =>
      'Montru rigarditajn seriojn en la vico por rerigardo';

  @override
  String get rewatchIncludeCollections => 'Inkluzivi kolektojn';

  @override
  String get rewatchIncludeCollectionsSubtitle =>
      'Montru rigarditajn kolektojn en la vico por rerigardo';

  @override
  String get homeRowKindCollections => 'Vico de kolektoj';

  @override
  String homeRowKindCollectionsFrom(String server) {
    return 'Vico de kolektoj de $server';
  }

  @override
  String get homeRowKindGenres => 'Vico de ĝenroj';

  @override
  String get homeRowKindPlaylists => 'Vico de ludlistoj';

  @override
  String get homeRowKindAudio => 'Aŭdia vico';

  @override
  String get stillWatchingPromptDescription =>
      'Demandas, ĉu daŭrigi rigardadon, post X sinsekvaj epizodoj.';

  @override
  String get audioRedetectTitle =>
      'Redetektu kaj apliku rekomenditajn agordojn';

  @override
  String get audioRedetectSubtitle =>
      'Relanĉu la detekton de aŭdio kaj restarigu la rekomenditajn agordojn.';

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
