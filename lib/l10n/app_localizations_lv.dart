// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Latvian (`lv`).
class AppLocalizationsLv extends AppLocalizations {
  AppLocalizationsLv([String locale = 'lv']) : super(locale);

  @override
  String get appTitle => 'Moonfin';

  @override
  String get animeMarkerFiller => 'Papildsērija';

  @override
  String get animeMarkerMixed => 'Jaukts';

  @override
  String get animeMarkerAnimeCanon => 'Anime kanons';

  @override
  String get animeMarkerMangaCanon => 'Mangas kanons';

  @override
  String get animeMarkerSubbed => 'Subtitrēts';

  @override
  String get animeMarkerDubbed => 'Dublēts';

  @override
  String get animeMarkerSubbedAndDubbed => 'Subtitrēts/Dublēts';

  @override
  String get animeMarkerSubbedShort => 'Sub';

  @override
  String get animeMarkerDubbedShort => 'Dub';

  @override
  String get animeMarkerSubbedAndDubbedShort => 'Sub/Dub';

  @override
  String get animeMarkerPending => 'Gaida';

  @override
  String get animeMarkerRecap => 'Kopsavilkums';

  @override
  String get interfaceLanguage => 'Saskarnes valoda';

  @override
  String get systemLanguageDefault => 'Sistēmas noklusējums';

  @override
  String get signIn => 'Pierakstīties';

  @override
  String get signingIn => 'Pierakstās...';

  @override
  String get empty => 'Tukšs';

  @override
  String connectingToServer(String serverName) {
    return 'Savienojuma izveide ar $serverName';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'Parole';

  @override
  String get username => 'Lietotājvārds';

  @override
  String get email => 'E-pasts';

  @override
  String get quickConnectInstruction =>
      'Ievadiet šo kodu sava servera tīmekļa informācijas panelī:';

  @override
  String get quickConnectScanHint =>
      'Vai skenējiet šo ar tālruni, kas ir pierakstījies jūsu serverī';

  @override
  String get quickConnectTapOrScanHint =>
      'Pieskarieties, lai apstiprinātu pārlūkā, vai noskenējiet ar citu ierīci';

  @override
  String get timesUpTitle => 'Laiks ir beidzies';

  @override
  String get timesUpMessage => 'Šis konts pašlaik nav pieejams.';

  @override
  String timesUpMessageNamed(String name) {
    return 'Lietotāja $name konts šobrīd nav pieejams.';
  }

  @override
  String timesUpBackIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Atkal pieejams pēc $minutes minūtēm',
      one: 'Atkal pieejams pēc $minutes minūtes',
      zero: 'Atkal pieejams pēc $minutes minūtēm',
    );
    return '$_temp0';
  }

  @override
  String timesUpResumesToday(String time) {
    return 'Atkal varēsiet to izmantot šodien plkst. $time.';
  }

  @override
  String timesUpResumesTomorrow(String time) {
    return 'Atkal varēsiet to izmantot rīt plkst. $time.';
  }

  @override
  String timesUpResumesOn(String day, String time) {
    return 'Atkal varēsiet to izmantot $day plkst. $time.';
  }

  @override
  String get waitingForAuthorization => 'Gaida autorizāciju...';

  @override
  String get back => 'Atpakaļ';

  @override
  String get serverUnavailable => 'Serveris nav pieejams';

  @override
  String get loginFailed => 'Pieteikšanās neizdevās';

  @override
  String get loginForbidden =>
      'Ar šo kontu šobrīd nevar pierakstīties. Iespējams, tas ir ārpus atļautā piekļuves laika, bloķēts vai atspējots. Mēģiniet vēlreiz vēlāk vai sazinieties ar administratoru.';

  @override
  String quickConnectUnavailable(String detail) {
    return 'QuickConnect nav pieejams: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'QuickConnect nav pieejams ($status): $detail';
  }

  @override
  String get whosWatching => 'Kurš skatās?';

  @override
  String get signedInOnThisDevice => 'Pierakstījies šajā ierīcē';

  @override
  String get pinRequired => 'Nepieciešams PIN';

  @override
  String get passwordRequired => 'Nepieciešama parole';

  @override
  String continueAsUser(String name) {
    return 'Turpināt kā $name';
  }

  @override
  String switchToUser(String name) {
    return 'Pārslēgties uz profilu $name';
  }

  @override
  String signedInAsOnServer(String user, String server) {
    return 'Pierakstījies kā $user serverī $server';
  }

  @override
  String get accountActive => 'Aktīvs';

  @override
  String get profilePictureChange => 'Mainīt attēlu';

  @override
  String get profilePictureRemove => 'Noņemt attēlu';

  @override
  String get profilePictureEditHint => 'Mainīt profila attēlu';

  @override
  String profilePictureUnsupported(String server) {
    return 'Šo attēlu nevar izmantot kā profila attēlu serverī $server';
  }

  @override
  String get profilePictureFailed => 'Neizdevās atjaunināt profila attēlu';

  @override
  String get avatarPickerTitle => 'Izvēlēties avatāru';

  @override
  String get avatarPickerSubtitle =>
      'Šis attēls kļūs par jūsu profila attēlu šajā serverī.';

  @override
  String get avatarPickerPeople => 'Cilvēki';

  @override
  String get avatarPickerAnimals => 'Dzīvnieki';

  @override
  String get avatarPickerUse => 'Izmantot šo avatāru';

  @override
  String get avatarPickerUpdated => 'Profila attēls atjaunināts';

  @override
  String get avatarPickerUploadPhoto => 'Augšupielādēt fotoattēlu';

  @override
  String get avatarPickerNow => 'Tagad';

  @override
  String get avatarPickerNew => 'Jauns';

  @override
  String get avatarPickerYourPicture => 'Jūsu pašreizējais attēls';

  @override
  String get avatarPickerKeepCurrent => 'Paturēt pašreizējo attēlu';

  @override
  String get addUser => 'Pievienot lietotāju';

  @override
  String get selectServer => 'Izvēlieties Serveris';

  @override
  String appVersionFooter(String version) {
    return 'Moonfin versija $version';
  }

  @override
  String get savedServers => 'Saglabātie serveri';

  @override
  String get discoveredServers => 'Atklātie serveri';

  @override
  String get noneFound => 'Nav atrasts neviens';

  @override
  String get unableToConnectToServer => 'Nevar izveidot savienojumu ar serveri';

  @override
  String get addServer => 'Pievienot serveri';

  @override
  String get embyConnect => 'Emby Savienot';

  @override
  String get removeServer => 'Noņemt serveri';

  @override
  String removeServerConfirmation(String serverName) {
    return 'Vai noņemt \"$serverName\" no saviem serveriem?';
  }

  @override
  String get cancel => 'Atcelt';

  @override
  String get remove => 'Noņemt';

  @override
  String get connectToServer => 'Izveidojiet savienojumu ar serveri';

  @override
  String get serverAddress => 'Servera adrese';

  @override
  String get serverAddressHint => 'https://your-server.example.com';

  @override
  String get connect => 'Savienot';

  @override
  String get secureStorageUnavailable => 'Droša krātuve nav pieejama';

  @override
  String get secureStorageUnavailableMessage =>
      'Moonfin nevarēja piekļūt jūsu sistēmas atslēgu piekariņam. Pieteikšanos var turpināt, taču droša marķiera krātuve var nebūt pieejama, kamēr atslēgu piekariņš nav atbloķēts.';

  @override
  String get ok => 'Labi';

  @override
  String get settingsAppearanceTheme => 'Lietotnes motīvs';

  @override
  String get detailScreenStyle => 'Detaļu ekrāna stils';

  @override
  String get detailScreenStyleSubtitle =>
      'Klasiskais ir oriģinālais centrētais Moonfin izkārtojums. Modernais ir adaptīvs kinematogrāfisks izkārtojums.';

  @override
  String detailScreenStyleTreeDescription(String themeName) {
    return 'Tiek izmantots mūzikai, grāmatām un atskaņošanas sarakstiem, kamēr ir ieslēgts motīva $themeName izkārtojums';
  }

  @override
  String get detailScreenStyleMoonfin => 'Klasiskais';

  @override
  String get detailScreenStyleModern => 'Modernais';

  @override
  String get detailScreenStyleSpotlight => 'Izcēlums';

  @override
  String get spotlightMoreActions => 'Vairāk darbību';

  @override
  String get spotlightCastCrewStudios =>
      'Aktieri, filmēšanas grupa un studijas';

  @override
  String get spotlightChaptersExtras => 'Nodaļas un papildmateriāli';

  @override
  String get spotlightFileDetails => 'Faila informācija';

  @override
  String get spotlightSimilarRecommendations => 'Līdzīgi un ieteikumi';

  @override
  String get spotlightSeasonsEpisodes => 'Sezonas un sērijas';

  @override
  String get spotlightMoreEpisodes => 'Vairāk sēriju';

  @override
  String get spotlightFilmography => 'Filmogrāfija';

  @override
  String get spotlightCollectionsCard => 'Kolekcijas';

  @override
  String get spotlightPlaylistOrder => 'Atskaņošanas saraksta secība';

  @override
  String get spotlightMoviesAndShows => 'Filmas un seriāli';

  @override
  String get spotlightSimilarSeerr => 'Līdzīgi (Seerr)';

  @override
  String get spotlightRecommendationsSeerr => 'Ieteikumi (Seerr)';

  @override
  String spotlightPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cilvēki',
      one: '$count cilvēks',
      zero: '$count cilvēku',
    );
    return '$_temp0';
  }

  @override
  String spotlightFactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fakti',
      one: '$count fakts',
      zero: '$count faktu',
    );
    return '$_temp0';
  }

  @override
  String spotlightTagsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count birkas',
      one: '$count birka',
      zero: '$count birku',
    );
    return '$_temp0';
  }

  @override
  String spotlightStudiosCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count studijas',
      one: '$count studija',
      zero: '$count studiju',
    );
    return '$_temp0';
  }

  @override
  String spotlightChaptersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nodaļas',
      one: '$count nodaļa',
      zero: '$count nodaļu',
    );
    return '$_temp0';
  }

  @override
  String spotlightExtrasCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count papildmateriāli',
      one: '$count papildmateriāls',
      zero: '$count papildmateriālu',
    );
    return '$_temp0';
  }

  @override
  String spotlightSeasonsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sezonas',
      one: '$count sezona',
      zero: '$count sezonu',
    );
    return '$_temp0';
  }

  @override
  String spotlightEpisodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sērijas',
      one: '$count sērija',
      zero: '$count sēriju',
    );
    return '$_temp0';
  }

  @override
  String spotlightMoviesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filmas',
      one: '$count filma',
      zero: '$count filmu',
    );
    return '$_temp0';
  }

  @override
  String spotlightShowsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count seriāli',
      one: '$count seriāls',
      zero: '$count seriālu',
    );
    return '$_temp0';
  }

  @override
  String spotlightTracksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count celiņi',
      one: '$count celiņš',
      zero: '$count celiņu',
    );
    return '$_temp0';
  }

  @override
  String spotlightItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vienumi',
      one: '$count vienums',
      zero: '$count vienumu',
    );
    return '$_temp0';
  }

  @override
  String spotlightAlbumsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count albumi',
      one: '$count albums',
      zero: '$count albumu',
    );
    return '$_temp0';
  }

  @override
  String spotlightCollectionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kolekcijas',
      one: '$count kolekcija',
      zero: '$count kolekciju',
    );
    return '$_temp0';
  }

  @override
  String spotlightTitlesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nosaukumi',
      one: '$count nosaukums',
      zero: '$count nosaukumu',
    );
    return '$_temp0';
  }

  @override
  String get detailScreenStyleNouveau => 'Nouveau';

  @override
  String get detailScreenStyleMinimalist => 'Minimālistisks';

  @override
  String get detailScreenStyleStage => 'Skatuve';

  @override
  String get detailScreenStylePremiere => 'Pirmizrāde';

  @override
  String get detailScreenStyleQuickLook => 'Ātrais skats';

  @override
  String get detailScreenStyleFrost => 'Sarma';

  @override
  String get detailScreenStyleMarquee => 'Marquee';

  @override
  String get quickLookOpenFullPage => 'Atvērt pilnu lapu';

  @override
  String get quickLookBackToClose => 'Atpakaļ, lai aizvērtu';

  @override
  String quickLookSeasonPlayed(int played, int total) {
    return '$played no $total';
  }

  @override
  String get expandedTabs => 'Izvērstas cilnes';

  @override
  String get expandedTabsSubtitle =>
      'Automātiski rādīt cilnes saturu, pārlūkojot cilnes. Izslēdziet, lai katru cilni atvērtu un aizvērtu manuāli.';

  @override
  String get showTechnicalDetails => 'Rādīt tehnisko informāciju?';

  @override
  String get showTechnicalDetailsSubtitle =>
      'Rādīt kodeka, izšķirtspējas un straumes informāciju bannera kopsavilkumā';

  @override
  String get detailShowFullDate => 'Rādīt pilnu datumu';

  @override
  String get detailShowFullDateSubtitle =>
      'Informācijas lapās rādīt pilnu iznākšanas vai ētera datumu, nevis tikai gadu';

  @override
  String get recommendationSystem => 'Ieteikumu sistēma';

  @override
  String get recommendationSystemSubtitle =>
      'Izmantojiet Moonfin Recommends vietējās bibliotēkas algoritmu vai tiešsaistes TMDB līdzības rādītājus. Piezīme: tiešsaistes ieteikumiem nepieciešama Seerr integrācija.';

  @override
  String get recommendationSystemMoonfin => 'Moonfin Recommends';

  @override
  String get recommendationSystemJellyfin => 'Servera ieteikumi';

  @override
  String get recommendationSystemTmdb => 'TMDb līdzība';

  @override
  String get recommendationSystemHybrid => 'Hibrīds';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'Piemērot vecuma ierobežojuma slieksni?';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'Ierobežot Moonfin Recommends ieteikumus atbilstoši izvēlētā satura vecuma ierobežojumam';

  @override
  String get interfaceStyle => 'Saskarnes stils';

  @override
  String get interfaceStyleSubtitle =>
      'Automātiskais pielāgojas jūsu ierīcei. Izvēlieties Apple vai Material, lai noteiktu konkrētu izskatu.';

  @override
  String get appIcon => 'Lietotnes ikona';

  @override
  String get appIconClassic => 'Klasiskais';

  @override
  String get appIconDeepSea => 'Dziļjūra';

  @override
  String get appIconPearl => 'Pērle';

  @override
  String get appIconAurora => 'Ziemeļblāzma';

  @override
  String get appIconDusk => 'Krēsla';

  @override
  String get appIconEmber => 'Kvēle';

  @override
  String get appIconLagoon => 'Lagūna';

  @override
  String get appIconGilded => 'Apzeltīts';

  @override
  String get appIconNeon => 'Neons';

  @override
  String get appIconGraphite => 'Grafīts';

  @override
  String get appIconBlossom => 'Zieds';

  @override
  String get appIconStarlight => 'Zvaigžņu gaisma';

  @override
  String get appIconAndroidCloses =>
      'Lai mainītu ikonu, lietotne Moonfin tiks aizvērta. Atveriet to vēlreiz ar jauno ikonu.';

  @override
  String get interfaceStyleAutomatic => 'Automātiskais';

  @override
  String get interfaceStyleApple => 'Apple';

  @override
  String get interfaceStyleMaterial => 'Material';

  @override
  String get interfaceLayout => 'Saskarnes izkārtojums';

  @override
  String get interfaceLayoutSubtitle =>
      'Nomainiet automātiski noteikto izkārtojumu, ja šī ierīce tiek atpazīta nepareizi. Lai izmaiņas stātos spēkā, restartējiet Moonfin.';

  @override
  String get interfaceLayoutAutomatic => 'Automātiskais';

  @override
  String get interfaceLayoutTv => 'TV';

  @override
  String get interfaceLayoutDesktop => 'Darbvirsma';

  @override
  String get interfaceLayoutPhone => 'Tālrunis';

  @override
  String get glassQuality => 'Stikla kvalitāte';

  @override
  String get oledMode => 'OLED režīms';

  @override
  String get oledModeSubtitle =>
      'Padziļina melnos toņus un bagātina attēlus. Vislabāk OLED ekrānos.';

  @override
  String get oledModeSubtle => 'Maigs';

  @override
  String get oledModeVivid => 'Košs';

  @override
  String get glassQualitySubtitle =>
      'Automātiskais izvēlas šai ierīcei piemērotāko stikla efektu. Pilnais ieslēdz īstu izplūdumu; Samazinātais izmanto vieglu stiklu, kas taupa GPU jaudu.';

  @override
  String get glassQualityAuto => 'Automātiski';

  @override
  String get glassQualityFull => 'Pilns';

  @override
  String get glassQualityReduced => 'Samazināts';

  @override
  String get performanceMode => 'Veiktspēja';

  @override
  String get performanceModeSubtitle =>
      'Automātiskais režīms novērtē šo ierīci un ierobežo slodzi ierīcēm ar mazāku atmiņu, saglabājot atmiņā mazāk attēlu un rādot treilerus kā nekustīgus attēlus. Pilnībā stājas spēkā nākamajā palaišanas reizē.';

  @override
  String get performanceModeAuto => 'Automātiski';

  @override
  String get performanceModeStandard => 'Standarta';

  @override
  String get performanceModeReduced => 'Samazināts';

  @override
  String get rendererMode => 'Renderētājs';

  @override
  String get rendererModeSubtitle =>
      'Automātiskais režīms izmanto Impeller ierīcēs, kuru grafika ar to darbojas plūstoši, un Skia visur citur. Izvēlieties Skia, ja animācijas vai video izskatās nepareizi. Stājas spēkā nākamajā palaišanas reizē.';

  @override
  String get rendererModeAuto => 'Automātiski';

  @override
  String get rendererModeSkia => 'Skia';

  @override
  String get trailerPreviewHeldBack =>
      'Izslēgts, jo šai ierīcei veiktspējas režīms ir iestatīts uz „Samazināts“';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'Pārslēdzieties starp Moonfin un Neon Pulse, nerestartējot lietotni';

  @override
  String get customThemeTitle => 'Pielāgota tēma';

  @override
  String get customThemeSubtitle =>
      'Pielāgotas tēmas maina vizuālos elementus visā Moonfin lietotnē. Izvēlieties vienu no šīm iespējām atbilstoši savam stilam.';

  @override
  String get keyboardStyle => 'Tastatūras stils';

  @override
  String get keyboardStyleDescription =>
      '„Sistēmas“ izmanto jūsu TV iebūvēto tastatūru. „Klasiskā“ ir oriģinālā Moonfin tastatūra. „Stikla“ ir matēts panelis ar lielākiem taustiņiem. „Piespraustā“ aizpilda ekrāna apakšdaļu un virs taustiņiem rāda rakstīto tekstu.';

  @override
  String get keyboardStyleNative => 'Sistēmas';

  @override
  String get keyboardStyleClassic => 'Klasiskais';

  @override
  String get keyboardStyleGlass => 'Stikls';

  @override
  String get keyboardStyleDocked => 'Piesaistīta';

  @override
  String get keyboardSpace => 'atstarpe';

  @override
  String get keyboardHoldForAccents => 'turiet papildu burtiem';

  @override
  String get keyboardClose => 'aizvērt';

  @override
  String get controller => 'Kontrolieris';

  @override
  String get gamepadNavigation => 'Navigācija ar kontrolieri';

  @override
  String get gamepadNavigationDescription =>
      'Atļaut pievienotam spēļu kontrolierim pārvietot fokusu un atlasīt vienumus';

  @override
  String get themeMoonfin => 'Moonfin';

  @override
  String get themeMoonfinSubtitle =>
      'Pašreizējais Moonfin izskats, ko jūs visi esat iemīlējuši';

  @override
  String get themeNeonPulse => 'Neona pulss';

  @override
  String get themeNeonPulseSubtitle =>
      'Synthwave stils ar fuksīna mirdzumu, ciāna tekstu un spēcīgāku hroma kontrastu';

  @override
  String get themeGlass => 'Stikls';

  @override
  String get themeGlassSubtitle =>
      'Šķidra stikla stils ar plūstošu gradienta fonu, matētām virsmām un Apple zilo akcentu';

  @override
  String get theme8BitHero => '8 bitu varonis';

  @override
  String get theme8BitHeroSubtitle =>
      'Retro pikseļu mākslas stils ar rupju paleti, kvadrātveida apmalēm, asām ēnām un pikseļu fontu';

  @override
  String get embyConnectSignInSubtitle =>
      'Pierakstieties ar savu Emby Connect kontu';

  @override
  String get emailOrUsername => 'E-pasts vai lietotājvārds';

  @override
  String get selectAServer => 'Izvēlieties serveri';

  @override
  String get tryAgain => 'Mēģiniet vēlreiz';

  @override
  String get noLinkedServers =>
      'Ar šo Emby Connect kontu nav saistīts neviens serveris';

  @override
  String get invalidEmbyConnectCredentials =>
      'Nederīgi Emby Connect akreditācijas dati';

  @override
  String get invalidEmbyConnectLogin =>
      'Nederīgs Emby Connect lietotājvārds vai parole';

  @override
  String get embyConnectExchangeNotSupported =>
      'Serveris neatbalsta Emby Connect apmaiņu';

  @override
  String get embyConnectNetworkError =>
      'Tīkla kļūda, sazinoties ar Emby Connect vai atlasīto serveri';

  @override
  String get signInWithPlex => 'Pierakstīties ar Plex';

  @override
  String get plexLinkInstructions =>
      'Atveriet plex.tv/link jebkurā ierīcē un ievadiet šo kodu';

  @override
  String get plexOpenLink => 'Atvērt plex.tv/link';

  @override
  String get plexWaitingForApproval => 'Gaida, līdz apstiprināsiet kodu...';

  @override
  String get plexSignInWithPassword => 'Pierakstīties ar paroli';

  @override
  String get plexVerificationCode => 'Verifikācijas kods';

  @override
  String get plexNoServers => 'Šajā kontā nav atrasts neviens Plex serveris';

  @override
  String get loadingLinkedServers => 'Notiek saistīto serveru ielāde...';

  @override
  String get connectingToServerEllipsis =>
      'Notiek savienojuma izveide ar serveri...';

  @override
  String get noReachableAddress => 'Nav norādīta sasniedzama adrese';

  @override
  String get invalidServerExchangeResponse =>
      'Nederīga atbilde no servera apmaiņas galapunkta';

  @override
  String unableToConnectTo(String target) {
    return 'Nevar izveidot savienojumu ar $target';
  }

  @override
  String get exitApp => 'Vai iziet no Moonfin?';

  @override
  String get exitAppConfirmation => 'Vai tiešām vēlaties iziet?';

  @override
  String get exit => 'Iziet';

  @override
  String get gameMenu => 'Izvēlne';

  @override
  String get gamePaused => 'Pauzēts';

  @override
  String get gameSaveState => 'Saglabāt stāvokli';

  @override
  String get games => 'Spēles';

  @override
  String get gameLoadState => 'Ielādēt stāvokli';

  @override
  String get gameFastForward => 'Paātrināt';

  @override
  String get gameOrientation => 'Spēles orientācija';

  @override
  String get gameOrientationSubtitle => 'Ekrāna orientācija spēļu laikā';

  @override
  String get landscape => 'Ainava';

  @override
  String get portrait => 'Portrets';

  @override
  String get gameEmulatorSettings => 'Emulatora iestatījumi';

  @override
  String get gameNoCoreOptions => 'Šim kodolam nav pielāgojamu opciju.';

  @override
  String get gameHoldToOpenMenu => 'Turiet, lai atvērtu izvēlni';

  @override
  String get gameKeepPlaying => 'Turpināt spēli';

  @override
  String get gameSaveAndExit => 'Saglabāt un iziet';

  @override
  String get gameExitGame => 'Iziet no spēles';

  @override
  String get gameSavingBeforeExit => 'Saglabā…';

  @override
  String get gameSaveFailedStillPlaying =>
      'Neizdevās saglabāt stāvokli. Spēle turpinās.';

  @override
  String get gamePlaybackUnsupported =>
      'Spēles šajā ierīcē pagaidām netiek atbalstītas.';

  @override
  String get noHomeRowsLoaded => 'Nevarēja ielādēt nevienu sākuma rindu';

  @override
  String get noHomeRowsHint =>
      'Mēģiniet atsvaidzināt vai samazināt aktīvās mājas sadaļas.';

  @override
  String get retryHomeRows => 'Mēģiniet vēlreiz sākuma rindas';

  @override
  String get guide => 'Ceļvedis';

  @override
  String get recordings => 'Ieraksti';

  @override
  String get schedule => 'Grafiks';

  @override
  String get series => 'Seriāli';

  @override
  String get noItemsFound => 'Nav atrasts neviens vienums';

  @override
  String get home => 'Sākums';

  @override
  String get browseAll => 'Pārlūkot visu';

  @override
  String get genres => 'Žanri';

  @override
  String get collectionPlaceholder => 'Šeit parādīsies kolekcijas vienumi';

  @override
  String get browseByLetter => 'Pārlūkot pēc burtiem';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'Šeit tiks parādīta alfabētiskā pārlūkošana';

  @override
  String get suggestions => 'Ieteikumi';

  @override
  String get suggestionsPlaceholder => 'Šeit tiks parādīti ieteiktie vienumi';

  @override
  String get failedToLoadLibraries => 'Neizdevās ielādēt bibliotēkas';

  @override
  String get noLibrariesFound => 'Nav atrasta neviena bibliotēka';

  @override
  String get library => 'Bibliotēka';

  @override
  String get displaySettings => 'Displeja iestatījumi';

  @override
  String get allGenres => 'Visi žanri';

  @override
  String get noGenresFound => 'Nav atrasts neviens žanrs';

  @override
  String failedToLoadFolderError(String error) {
    return 'Neizdevās ielādēt mapi: $error';
  }

  @override
  String get thisFolderIsEmpty => 'Šī mape ir tukša';

  @override
  String itemCountLabel(int count) {
    return '$count vienumus';
  }

  @override
  String get failedToLoadFavorites => 'Neizdevās ielādēt izlasi';

  @override
  String get retry => 'Mēģiniet vēlreiz';

  @override
  String get noFavoritesYet => 'Izlases vēl nav';

  @override
  String get favorites => 'Izlase';

  @override
  String totalCountItems(int count) {
    return '$count Vienumi';
  }

  @override
  String get continuing => 'Turpinot';

  @override
  String get ended => 'Beigās';

  @override
  String get seriesStatusUnreleased => 'Nav iznācis';

  @override
  String get sortAndFilter => 'Kārtot un filtrēt';

  @override
  String get type => 'Tips';

  @override
  String get sortBy => 'Kārtot pēc';

  @override
  String get display => 'Displejs';

  @override
  String get imageType => 'Attēla veids';

  @override
  String get posterSize => 'Plakāta izmērs';

  @override
  String get small => 'Mazs';

  @override
  String get medium => 'Vidēja';

  @override
  String get large => 'Liels';

  @override
  String get extraLarge => 'Īpaši liels';

  @override
  String get uiScaleGrandparents => 'Vecvecākiem';

  @override
  String get uiScaleGreatGrandparents => 'Vecvecvecāki';

  @override
  String get scrollDirection => 'Ritināšanas virziens';

  @override
  String get scrollDirectionVertical => 'Vertikāls';

  @override
  String get scrollDirectionHorizontal => 'Horizontāls';

  @override
  String libraryGenresTitle(String name) {
    return '$name — Žanri';
  }

  @override
  String get views => 'Skati';

  @override
  String get albums => 'Albumi';

  @override
  String get albumArtists => 'Albuma mākslinieki';

  @override
  String get artists => 'Izpildītāji';

  @override
  String get bookmarks => 'Grāmatzīmes';

  @override
  String get noSavedBookmarks =>
      'Šim nosaukumam vēl nav saglabātu grāmatzīmju.';

  @override
  String get openBook => 'Atvērt grāmatu';

  @override
  String get chapter => 'nodaļa';

  @override
  String get page => 'Lapa';

  @override
  String get bookmark => 'Grāmatzīme';

  @override
  String get justNow => 'Tikai tagad';

  @override
  String minutesAgo(int count) {
    return 'Pirms $count@min';
  }

  @override
  String hoursAgo(int count) {
    return 'Pirms $count@h';
  }

  @override
  String daysAgo(int count) {
    return '${count}d pirms';
  }

  @override
  String get discoverySubjects => 'Atklāšanas priekšmeti';

  @override
  String get apply => 'Lietot';

  @override
  String get openLink => 'Atveriet saiti';

  @override
  String get scanWithYourPhone => 'Skenējiet ar tālruni';

  @override
  String get audiobookGenres => 'Audiogrāmatu žanri';

  @override
  String get scrollLeft => 'Ritiniet pa kreisi';

  @override
  String get scrollRight => 'Ritiniet pa labi';

  @override
  String get scrollToTop => 'Ritināt uz augšu';

  @override
  String get couldNotLoadGenre => 'Pašlaik nevarēja ielādēt šo žanru.';

  @override
  String get continueReading => 'Turpināt lasīt';

  @override
  String get savedHighlights => 'Saglabātie svarīgākie punkti';

  @override
  String get continueListening => 'Turpināt Klausīties';

  @override
  String get listen => 'Klausies';

  @override
  String get resume => 'Turpināt';

  @override
  String get failedToLoadLibrary => 'Neizdevās ielādēt bibliotēku';

  @override
  String get popularNow => 'Šobrīd populārs';

  @override
  String get savedForLater => 'Saglabāts Vēlāk';

  @override
  String get topListens => 'Populārākie klausījumi';

  @override
  String get unreadDiscoveries => 'Nelasīti atklājumi';

  @override
  String get pickUpAgain => 'Paņemiet vēlreiz';

  @override
  String get bookHighlightsDescription =>
      'Jūsu grāmatas ar svarīgākajām vietām, izlasi vai lasīšanas progresu.';

  @override
  String get handPickedFromLibrary => 'Ar rokām izvēlēta no jūsu bibliotēkas.';

  @override
  String get handPickedFromListeningQueue =>
      'Ar rokām atlasīts no jūsu klausīšanās rindas.';

  @override
  String get booksWithHighlights =>
      'Grāmatas ar svarīgākajām vietām, izlasi vai lasīšanas progresu.';

  @override
  String get jumpBackNarration =>
      'Atgriezieties stāstījumā, nemeklējot savu vietu.';

  @override
  String get unreadBooksReady =>
      'Nelasītas grāmatas gatavas nākamajai klusajai stundai.';

  @override
  String get quickAccessFavorites =>
      'Ātra piekļuve grāmatām, pie kurām atgriežaties.';

  @override
  String get searchAudiobooks => 'Meklēt audiogrāmatas';

  @override
  String get searchYourLibrary => 'Meklējiet savā bibliotēkā';

  @override
  String get pickUpStory => 'Turpiniet stāstu no vietas, kur to pārtraucāt';

  @override
  String get savedPlacesChapters =>
      'Jūsu saglabātās vietas un nepabeigtās nodaļas';

  @override
  String authorsCount(int count) {
    return '$count autori';
  }

  @override
  String genresCount(int count) {
    return '$count žanri';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent% pabeigts';
  }

  @override
  String get readyWhenYouAre => 'Gatavs, kad esi';

  @override
  String get details => 'Sīkāka informācija';

  @override
  String get listeningRoom => 'Klausīšanās telpa';

  @override
  String get bookmarksAndProgress => 'Grāmatzīmes un norise';

  @override
  String titlesArrangedForBrowsing(int count) {
    return '$count virsraksti, kas sakārtoti lasīšanai vispirms.';
  }

  @override
  String get titles => 'Nosaukumi';

  @override
  String get allTitles => 'Visi nosaukumi';

  @override
  String get authors => 'Autori';

  @override
  String get browseByAuthor => 'Pārlūkot pēc autora';

  @override
  String get browseByGenre => 'Pārlūkot pēc žanra';

  @override
  String get discover => 'Atklājiet';

  @override
  String get noBookmarkedItems => 'Vēl nav grāmatzīmēs pievienotu vienumu';

  @override
  String get nothingMatchesSection =>
      'Šai sadaļai vēl nekas neatbilst. Izmēģiniet citu cilni vai atgriezieties pēc bibliotēkas sinhronizācijas pabeigšanas.';

  @override
  String get audiobooks => 'Audiogrāmatas';

  @override
  String noLabelFound(String label) {
    return 'Nav atrasts neviens $label';
  }

  @override
  String get folder => 'Mape';

  @override
  String get filters => 'Filtri';

  @override
  String get readingStatus => 'Lasīšanas statuss';

  @override
  String get playedStatus => 'Spēlēts statuss';

  @override
  String get readStatus => 'Lasīt';

  @override
  String get watched => 'Noskatīts';

  @override
  String get unread => 'Nelasīts';

  @override
  String get unwatched => 'Nenoskatīts';

  @override
  String get seriesStatus => 'Sērijas statuss';

  @override
  String get allLibraries => 'Visas bibliotēkas';

  @override
  String get books => 'Grāmatas';

  @override
  String get latestBooks => 'Jaunākās grāmatas';

  @override
  String get latestAudiobooks => 'Jaunākās audiogrāmatas';

  @override
  String get latestComics => 'Jaunākie komiksi';

  @override
  String get comics => 'Komiksi';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count grāmatas',
      one: '$count grāmata',
      zero: '$count grāmatu',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'Grāmata';

  @override
  String get bookFormatAudiobook => 'Audiogrāmata';

  @override
  String get bookFormatComic => 'Komikss';

  @override
  String get noBooksFound => 'Šim autoram nav atrasta neviena grāmata.';

  @override
  String get noBooksFoundDescription =>
      'Šajā bibliotēkā vēl nav grāmatu, audiogrāmatu vai komiksu.';

  @override
  String bookPercentRead(int percent) {
    return 'Izlasīts $percent%';
  }

  @override
  String bookTimeLeft(String time) {
    return 'Atlicis $time';
  }

  @override
  String get bookHeroRead => 'Lasīt';

  @override
  String get bookHeroListen => 'Klausīties';

  @override
  String get author => 'Autors';

  @override
  String get unknownAuthor => 'Nezināms autors';

  @override
  String get uncategorized => 'Bez kategorijas';

  @override
  String get overview => 'Pārskats';

  @override
  String get noLibrivoxDescription =>
      'LibriVox šim nosaukumam vēl nav sniedzis aprakstu.';

  @override
  String get readers => 'Lasītāji';

  @override
  String get openLinks => 'Atveriet saites';

  @override
  String get librivoxPage => 'LibriVox lapa';

  @override
  String get internetArchive => 'Interneta arhīvs';

  @override
  String get rssFeed => 'RSS plūsma';

  @override
  String get downloadZip => 'Lejupielādēt Zip';

  @override
  String sectionCountLabel(int count) {
    return '$count sadaļas';
  }

  @override
  String firstPublished(int year) {
    return 'Pirmo reizi publicēts $year';
  }

  @override
  String get noOpenLibraryOverview =>
      'Par šo nosaukumu vēl nav pieejams pārskats no Open Library.';

  @override
  String get subjects => 'Priekšmeti';

  @override
  String get all => 'Visi';

  @override
  String booksCount(int count) {
    return '$count grāmatas';
  }

  @override
  String get couldNotLoadSubject => 'Pašlaik nevarēja ielādēt šo tēmu.';

  @override
  String get audiobookDetails => 'Sīkāka informācija par audiogrāmatu';

  @override
  String authorsCountTitle(int count) {
    return '$count Autori';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count audiogrāmatas',
      one: '$count audiogrāmata',
      zero: '$count audiogrāmatu',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'Dziesmu saraksts';

  @override
  String get itemListPlaceholder => 'Šeit parādīsies preču saraksts';

  @override
  String get failedToLoad => 'Neizdevās ielādēt';

  @override
  String get delete => 'Dzēst';

  @override
  String get save => 'Saglabāt';

  @override
  String get moreLikeThis => 'Vairāk kā šis';

  @override
  String get castAndCrew => 'Aktieri un komanda';

  @override
  String get collection => 'Kolekcija';

  @override
  String get episodes => 'Epizodes';

  @override
  String get nextUp => 'Nākamais Uz augšu';

  @override
  String get seasons => 'Sezonas';

  @override
  String get chapters => 'Nodaļas';

  @override
  String get features => 'Funkcijas';

  @override
  String get movies => 'Filmas';

  @override
  String get musicVideos => 'Mūzikas video';

  @override
  String get other => 'Cits';

  @override
  String get discography => 'Diskogrāfija';

  @override
  String get similarArtists => 'Līdzīgi mākslinieki';

  @override
  String get tableOfContents => 'Satura rādītājs';

  @override
  String get tracklist => 'Dziesmu saraksts';

  @override
  String discNumber(int number) {
    return 'Disks $number';
  }

  @override
  String get biography => 'Biogrāfija';

  @override
  String get authorDetails => 'Sīkāka informācija par autoru';

  @override
  String get noOverviewAvailable =>
      'Par šo nosaukumu vēl nav pieejams pārskats.';

  @override
  String get noBiographyAvailable => 'Šim autoram nav pieejama biogrāfija.';

  @override
  String get unableToLoadAuthorDetails =>
      'Pašlaik nevar ielādēt autora informāciju.';

  @override
  String published(int year) {
    return 'Publicēts $year';
  }

  @override
  String get publicationDateUnknown => 'Publicēšanas datums nav zināms';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sezonas',
      one: '$count sezona',
      zero: '$count sezonu',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return 'Beidzas $time';
  }

  @override
  String get items => 'Vienumi';

  @override
  String get extras => 'Papildmateriāli';

  @override
  String get additionalParts => 'Papildu daļas';

  @override
  String get behindTheScenes => 'Aizkulises';

  @override
  String get deletedScenes => 'Izgrieztās ainas';

  @override
  String get featurettes => 'Sižeti par filmu';

  @override
  String get interviews => 'Intervijas';

  @override
  String get scenes => 'Ainas';

  @override
  String get shorts => 'Īsfilmas';

  @override
  String get trailers => 'Treileri';

  @override
  String timeRemaining(String time) {
    return 'Atlicis $time';
  }

  @override
  String endsIn(String time) {
    return 'Beigsies pēc $time';
  }

  @override
  String get view => 'Skatīt';

  @override
  String get resumeReading => 'Atsākt lasīšanu';

  @override
  String get read => 'Lasīt';

  @override
  String resumeFrom(String position) {
    return 'Atsākt no $position';
  }

  @override
  String get play => 'Atskaņot';

  @override
  String get startOver => 'Sāciet no jauna';

  @override
  String get restart => 'Restartēt';

  @override
  String get readOffline => 'Lasiet bezsaistē';

  @override
  String get playOffline => 'Spēlējiet bezsaistē';

  @override
  String get audio => 'Audio';

  @override
  String get subtitles => 'Subtitri';

  @override
  String get version => 'Versija';

  @override
  String get cast => 'Apraidīt';

  @override
  String get castMembers => 'Apraidīt';

  @override
  String get trailer => 'Treileris';

  @override
  String get finished => 'Pabeigts';

  @override
  String get favorited => 'Pievienots izlasei';

  @override
  String get favorite => 'Mīļākais';

  @override
  String get playlist => 'Atskaņošanas saraksts';

  @override
  String get downloaded => 'Lejupielādēts';

  @override
  String get finalizingDownload => 'Pabeidz…';

  @override
  String get queuedDownload => 'Rindā';

  @override
  String queuedMoreCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vēl $count rindā',
      one: 'Vēl $count rindā',
      zero: 'Vēl $count rindā',
    );
    return '$_temp0';
  }

  @override
  String get downloadAll => 'Lejupielādēt visu';

  @override
  String get download => 'Lejupielādēt';

  @override
  String get deleteDownloaded => 'Dzēst lejupielādēto';

  @override
  String get goToSeries => 'Dodieties uz sēriju';

  @override
  String get goToAlbum => 'Dodieties uz albumu';

  @override
  String get goToArtist => 'Dodieties uz Mākslinieks';

  @override
  String get goToAlbumOrArtist => 'Atvērt albumu vai izpildītāju';

  @override
  String get editMetadata => 'Rediģēt metadatus';

  @override
  String get less => 'Mazāk';

  @override
  String get more => 'Vairāk';

  @override
  String get deleteItem => 'Dzēst vienumu';

  @override
  String get deletePlaylist => 'Dzēst atskaņošanas sarakstu';

  @override
  String get deletePlaylistMessage =>
      'Vai dzēst šo atskaņošanas sarakstu no servera?';

  @override
  String get deleteItemMessage => 'Vai dzēst šo vienumu no servera?';

  @override
  String get failedToDeletePlaylist =>
      'Neizdevās izdzēst atskaņošanas sarakstu';

  @override
  String get failedToDeleteItem => 'Neizdevās izdzēst vienumu';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'Dzēšana neizdevās šādas kļūdas dēļ: $error';
  }

  @override
  String get renamePlaylist => 'Pārdēvēt atskaņošanas sarakstu';

  @override
  String get playlistName => 'Atskaņošanas saraksta nosaukums';

  @override
  String get deleteDownloadedAlbum => 'Dzēst lejupielādēto albumu';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return 'Vai dzēst \"$title\" lejupielādētos ierakstus?';
  }

  @override
  String get downloadedTracksDeleted => 'Lejupielādētie ieraksti ir izdzēsti';

  @override
  String get downloadedTracksDeleteFailed =>
      'Dažus lejupielādētos ierakstus nevarēja izdzēst';

  @override
  String get noTracksLoaded => 'Nav ielādēts neviens ieraksts';

  @override
  String noItemsLoaded(String itemLabel) {
    return 'Nav ielādēts neviens $itemLabel';
  }

  @override
  String downloadingTitle(String title, int count) {
    return 'Notiek $title ($count vienumu) lejupielāde...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'Vai tiešām vēlaties dzēst \"$name\" no servera? Šo darbību nevar atsaukt.';
  }

  @override
  String get itemDeleted => 'Vienums izdzēsts';

  @override
  String get noPlayableTrailerFound =>
      'Nav atrasts neviens atskaņojams reklāmkadri.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'Neatbalstīts grāmatas formāts: .$extension';
  }

  @override
  String get audioTrack => 'Audio celiņš';

  @override
  String get noOtherAudioTracks => 'Nav citu audio celiņu';

  @override
  String get subtitleTrack => 'Subtitru celiņš';

  @override
  String get none => 'Nav';

  @override
  String get downloadSubtitlesLabel => 'Lejupielādēt subtitrus...';

  @override
  String get searchOpenSubtitlesPlugin =>
      'Meklējiet, izmantojot spraudni OpenSubtitles';

  @override
  String get downloadSubtitles => 'Lejupielādēt subtitrus';

  @override
  String get searchingSubtitles => 'Meklē subtitrus…';

  @override
  String get fetchingSubtitles => 'Ielādē subtitrus';

  @override
  String get downloadingSubtitle => 'Lejupielādē subtitrus…';

  @override
  String get selectedSubtitleInvalid => 'Atlasītie subtitri nav derīgi.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'Subtitri lejupielādēti un atlasīti: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'Subtitri lejupielādēti. Var paiet kāds brīdis, līdz tas tiks parādīts, kamēr Jellyfin atsvaidzinās vienumu.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return 'Nav atrasti attālināti subtitri vaicājumam $language.';
  }

  @override
  String get selectVersion => 'Atlasiet Versija';

  @override
  String versionNumber(int number) {
    return 'Versija $number';
  }

  @override
  String get downloadAllQuality => 'Lejupielādēt visu — kvalitāte';

  @override
  String get downloadQuality => 'Lejupielādes kvalitāte';

  @override
  String get downloadQualityHigh => 'Augsts';

  @override
  String get downloadQualityMedium => 'Vidēja';

  @override
  String get downloadQualityLow => 'Zems';

  @override
  String get downloadQualityMobile => 'Mobilais';

  @override
  String get originalFileNoReencoding =>
      'Oriģinālais fails, bez atkārtotas kodēšanas';

  @override
  String get originalFilesNoReencoding =>
      'Oriģinālie faili, bez atkārtotas kodēšanas';

  @override
  String get noEpisodesLoaded => 'Nav ielādēta neviena sērija';

  @override
  String get downloadScopeTitle => 'Ko lejupielādēt';

  @override
  String get downloadAllEpisodes => 'Visas sērijas';

  @override
  String get downloadUnwatchedEpisodes => 'Visas neskatītās sērijas';

  @override
  String get downloadAllMovies => 'Visas filmas';

  @override
  String get downloadUnwatchedMovies => 'Visas neskatītās filmas';

  @override
  String get downloadAllItems => 'Visi vienumi';

  @override
  String get downloadUnwatchedItems => 'Visi neskatītie vienumi';

  @override
  String get downloadScopeLoading => 'Ielādē vienumus...';

  @override
  String get downloadScopeLoadFailed =>
      'Neizdevās ielādēt lejupielādējamos vienumus';

  @override
  String downloadEstimateTotal(String size) {
    return 'Kopā ~$size';
  }

  @override
  String downloadBytesOfTotal(String received, String total) {
    return '$received no $total';
  }

  @override
  String downloadSpeed(String speed) {
    return '$speed/s';
  }

  @override
  String downloadSizeTotal(String size) {
    return 'Kopā $size';
  }

  @override
  String downloadEstimateUnknownCount(int count) {
    return 'nezināmi: $count';
  }

  @override
  String downloadingItem(String name, String quality) {
    return 'Notiek lejupielāde $name ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'Dzēst lejupielādētos failus';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return 'Vai dzēst vietējos failus $typeLabel?\n\nTas atbrīvos vietu krātuvē. Vēlāk varat atkārtoti lejupielādēt.';
  }

  @override
  String get downloadedFilesDeleted => 'Lejupielādētie faili ir izdzēsti';

  @override
  String get failedToDeleteFiles => 'Neizdevās izdzēst failus';

  @override
  String get deleteFiles => 'Dzēst failus';

  @override
  String get director => 'DIREKTORS';

  @override
  String get starring => 'GALVENAJĀS LOMĀS';

  @override
  String get directors => 'REŽISORI';

  @override
  String get writer => 'SCENĀRISTS';

  @override
  String get writers => 'SCENĀRISTI';

  @override
  String get episodeDirector => 'Sērijas režisors';

  @override
  String episodeDirectorWithRole(String role) {
    return '$role (sērijas režisors)';
  }

  @override
  String get episodeWriter => 'Sērijas scenārists';

  @override
  String episodeWriterWithRole(String role) {
    return '$role (sērijas scenārists)';
  }

  @override
  String get guestStar => 'Vieszvaigzne';

  @override
  String guestStarWithRole(String role) {
    return '$role (vieszvaigzne)';
  }

  @override
  String get studio => 'STUDIJA';

  @override
  String studioMoreCount(int count) {
    return '+$count vairāk';
  }

  @override
  String totalEpisodes(int count) {
    return '$count Epizodes';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return 'Sērija $number';
  }

  @override
  String chapterNumber(int number) {
    return 'nodaļa $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count celiņi',
      one: '$count celiņš',
      zero: '$count celiņu',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nodaļas',
      one: '$count nodaļa',
      zero: '$count nodaļu',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'Dzimis $date';
  }

  @override
  String died(String date) {
    return 'Miris $date';
  }

  @override
  String age(int age) {
    return 'Vecums $age';
  }

  @override
  String get showLess => 'Rādīt mazāk';

  @override
  String get readMore => 'Lasīt vairāk';

  @override
  String get shuffle => 'Jaukt';

  @override
  String get shuffleAll => 'Sajaukt visu';

  @override
  String get shuffleAllMusic => 'Jaukt visu mūziku';

  @override
  String get carSignInPrompt => 'Pierakstieties Moonfin savā tālrunī';

  @override
  String get carServerUnreachable => 'Nevar sasniegt serveri';

  @override
  String get carListenNow => 'Klausīties tagad';

  @override
  String get carRecentlyPlayed => 'Nesen atskaņotais';

  @override
  String get carInstantMix => 'Tūlītējais mikss';

  @override
  String downloadsCount(int count) {
    return '$count lejupielādes';
  }

  @override
  String get perfectMatch => 'Perfekta sakritība';

  @override
  String get aiTranslated => 'MI tulkojums';

  @override
  String get machineTranslated => 'Mašīntulkojums';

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
    return 'Lai izmantotu attālo apakšvirsrakstu $action, šim lietotājam ir nepieciešama Jellyfin subtitru pārvaldības atļauja.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'Šo vienumu nevarēja atrast serverī attālajam apakšvirsrakstam $action.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'Tālvadības apakšvirsraksts $action neizdevās: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'Attālais apakšvirsraksts $action neizdevās (HTTP $status).';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'Neizdevās izveidot $action attālos subtitrus.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return 'visas lejupielādētās sērijas \"$name\"';
  }

  @override
  String get deleteSeasonFiles => 'visas šīs sezonas lejupielādētās sērijas';

  @override
  String get stillWatching => 'Vai joprojām skatāties?';

  @override
  String get unableToLoadTrailerStream => 'Nevar ielādēt reklāmkadru straumi.';

  @override
  String get trailerTimedOut => 'Iekraušanas laikā piekabei iestājās noildze.';

  @override
  String get playbackFailedForTrailer =>
      'Šī reklāmkadru atskaņošana neizdevās.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'Bezsaistes atskaņošanas laikā apraide nav pieejama.';

  @override
  String castActionFailed(String label, String error) {
    return '$label darbība neizdevās: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'Neizdevās iestatīt apraides skaļumu: $error';
  }

  @override
  String castControlsTitle(String label) {
    return '$label vadīklas';
  }

  @override
  String get deviceVolume => 'Ierīces skaļums';

  @override
  String get unavailable => 'Nav pieejams';

  @override
  String get pause => 'Pauze';

  @override
  String get syncPosition => 'Sinhronizācijas pozīcija';

  @override
  String stopCast(String label) {
    return 'Apturēt $label';
  }

  @override
  String get playerQueue => 'Atskaņošanas rinda';

  @override
  String get playerPreviousQueueItem => 'Iepriekšējais rindas vienums';

  @override
  String get playerNextQueueItem => 'Nākamais rindas vienums';

  @override
  String get queueIsEmpty => 'Rinda ir tukša';

  @override
  String trackNumber(int number) {
    return 'Izsekot $number';
  }

  @override
  String get remotePlayback => 'Attālā atskaņošana';

  @override
  String get castingToGoogleCast => 'Notiek apraide uz Google Cast';

  @override
  String get castingViaAirPlay => 'Apraide, izmantojot AirPlay';

  @override
  String get castingViaDlna => 'Apraide, izmantojot DLNA';

  @override
  String secondsCount(int seconds) {
    return '$seconds sekundes';
  }

  @override
  String get longPressToUnlock => 'Turiet nospiestu, lai atbloķētu';

  @override
  String get off => 'Izslēgts';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'Automātiski';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps Mb/s';
  }

  @override
  String bitrateValueKbps(int kbps) {
    return '$kbps kbps';
  }

  @override
  String get audioDelay => 'Audio aizkave';

  @override
  String delayMinusMs(int value) {
    return '-$value ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+$value ms';
  }

  @override
  String get subtitleDelay => 'Subtitru aizkave';

  @override
  String get reset => 'Atiestatīt';

  @override
  String get unknown => 'Nezināms';

  @override
  String get unknownSize => 'Nezināms izmērs';

  @override
  String get unknownCodec => 'Nezināms kodeks';

  @override
  String get playbackInformation => 'Atskaņošanas informācija';

  @override
  String get showMpvStats => 'Rādīt mpv statistiku (Shift+I)';

  @override
  String get hideMpvStats => 'Paslēpt mpv statistiku (Shift+I)';

  @override
  String get showPlaybackStats => 'Rādīt atskaņošanas statistiku';

  @override
  String get hidePlaybackStats => 'Slēpt atskaņošanas statistiku';

  @override
  String get playbackStatsNetworkActivity => 'Tīkla aktivitāte';

  @override
  String get playbackStatsBufferHealth => 'Bufera stāvoklis';

  @override
  String get playbackStatsBufferMemory => 'Bufera atmiņa';

  @override
  String get playbackStatsRebuffers => 'Atkārtotas buferizācijas';

  @override
  String get keyboardShortcutsTitle => 'Īsinājumtaustiņi';

  @override
  String get keyboardShortcutsSubtitle =>
      'Taustiņi lietotnei, video atskaņotājam un lasītājam';

  @override
  String get keyboardShortcutsPlayerHint =>
      'Nospiediet ? vai F1 video atskaņošanas laikā, lai skatītu šo sarakstu, neizejot no atskaņotāja.';

  @override
  String get keyboardShortcutsSectionApp => 'Visur';

  @override
  String get keyboardShortcutsSectionAppScope => 'Jebkurā ekrānā';

  @override
  String get keyboardShortcutsSectionPlayer => 'Video atskaņotājs';

  @override
  String get keyboardShortcutsSectionPlayerScope =>
      'Kamēr video ir atvērts, tiek atskaņots vai apturēts';

  @override
  String get keyboardShortcutsSectionReader => 'Grāmatu un komiksu lasītājs';

  @override
  String get keyboardShortcutsSectionReaderScope => 'Lasot grāmatu vai komiksu';

  @override
  String get keyNameArrowKeys => 'Bulttaustiņi';

  @override
  String get keyNameSpace => 'Atstarpe';

  @override
  String get keyNameEnter => 'Enter';

  @override
  String get keyNameEsc => 'Esc';

  @override
  String get keyNameBackspace => 'Atpakaļatkāpe';

  @override
  String get keyNameDelete => 'Dzēst';

  @override
  String get keyNamePageUp => 'Page Up';

  @override
  String get keyNamePageDown => 'Page Down';

  @override
  String get keyNameHome => 'Sākums';

  @override
  String get keyNameEnd => 'Beigas';

  @override
  String get keyNameShift => 'Shift';

  @override
  String get keyNameCtrl => 'Ctrl';

  @override
  String get keyNameAlt => 'Alt';

  @override
  String get keyNameScrollWheel => 'Peles ritenītis';

  @override
  String get shortcutMoveFocus => 'Pārvietoties starp vienumiem';

  @override
  String get shortcutActivate => 'Atvērt atlasīto vienumu';

  @override
  String get shortcutGoBack => 'Doties atpakaļ';

  @override
  String get shortcutToggleFullscreen =>
      'Ieslēgt vai izslēgt pilnekrāna režīmu';

  @override
  String get shortcutQuit => 'Iziet no Moonfin';

  @override
  String get shortcutPlayPause => 'Atskaņot vai apturēt';

  @override
  String get shortcutShowControlsOrPlayPause =>
      'Parādīt vadīklas vai atskaņot/apturēt, ja tās ir redzamas';

  @override
  String get shortcutSeekBack => 'Pārtīt atpakaļ (turiet lielākiem lēcieniem)';

  @override
  String get shortcutSeekForward =>
      'Pārtīt uz priekšu (turiet lielākiem lēcieniem)';

  @override
  String get shortcutVolumeUp => 'Palielināt skaļumu';

  @override
  String get shortcutVolumeDown => 'Samazināt skaļumu';

  @override
  String get shortcutMute => 'Izslēgt vai ieslēgt skaņu';

  @override
  String get shortcutToggleSubtitles => 'Ieslēgt vai izslēgt subtitrus';

  @override
  String get shortcutSlower => 'Palēnināt';

  @override
  String get shortcutFaster => 'Paātrināt';

  @override
  String get shortcutPlaybackInfo => 'Parādīt atskaņošanas informāciju';

  @override
  String get shortcutMpvStats => 'Ieslēgt vai izslēgt mpv statistiku';

  @override
  String get shortcutRecropBlackBars => 'Atkārtoti apgriezt melnās joslas';

  @override
  String get shortcutLeaveFullscreenOrStop =>
      'Iziet no pilnekrāna režīma vai apturēt, ja tas nav ieslēgts';

  @override
  String get shortcutHideControls => 'Paslēpt vadīklas';

  @override
  String get shortcutStopPlayback => 'Apturēt atskaņošanu';

  @override
  String get shortcutNextItem => 'Nākamais vienums';

  @override
  String get shortcutPreviousItem => 'Iepriekšējais vienums';

  @override
  String get shortcutSkipSegment =>
      'Izlaist ievadu vai titrus, kad tie tiek piedāvāti';

  @override
  String get shortcutShowShortcuts => 'Parādīt šo sarakstu';

  @override
  String get shortcutNextPage => 'Nākamā lappuse';

  @override
  String get shortcutPreviousPage => 'Iepriekšējā lappuse';

  @override
  String get shortcutScrollPage => 'Ritināt lappusi (e-grāmatas)';

  @override
  String get shortcutFirstPage => 'Pirmā lappuse vai nodaļas sākums';

  @override
  String get shortcutLastPage => 'Pēdējā lappuse vai nodaļas beigas';

  @override
  String get shortcutZoom => 'Tuvināt vai tālināt (komiksi)';

  @override
  String get shortcutResetZoom => 'Atiestatīt tālummaiņu (komiksi)';

  @override
  String get playback => 'Atskaņošana';

  @override
  String get playMethod => 'Spēlēšanas metode';

  @override
  String get directPlay => 'Tiešā atskaņošana';

  @override
  String get directStream => 'Tiešā straume';

  @override
  String get transcoding => 'Pārkodēšana';

  @override
  String get transcodeReasons => 'Pārkodēšanas iemesli';

  @override
  String get player => 'Atskaņotājs';

  @override
  String get container => 'Konteiners';

  @override
  String get bitrate => 'Bitu pārraides ātrums';

  @override
  String get video => 'Video';

  @override
  String get resolution => 'Izšķirtspēja';

  @override
  String get hdr => 'HDR';

  @override
  String get videoRenderer => 'Video atveidotājs';

  @override
  String get videoRendererDescription =>
      'Sistēmas logs nodrošina vienmērīgāko kustību un nosūta HDR uz ekrānu bez izmaiņām. Ja video nedarbojas pareizi, izmēģiniet citu opciju.';

  @override
  String get videoRendererNativeWindow => 'Sistēmas logs (ieteicams)';

  @override
  String get videoRendererNativeHdrOnly => 'Sistēmas logs tikai HDR saturam';

  @override
  String get videoRendererInApp => 'Lietotnē (novecojis)';

  @override
  String get track => 'Celiņš';

  @override
  String get channels => 'Kanāli';

  @override
  String get format => 'Formāts';

  @override
  String get external => 'Ārējais';

  @override
  String get embedded => 'Iegults';

  @override
  String castSessionError(String protocol) {
    return '$protocol sesijas kļūda';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'Neizdevās ielādēt grāmatas informāciju: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'EPUB renderēšana lietotnē vēl nav pieejama šajā platformā.';

  @override
  String get bookReadingUnavailableTitle => 'Apple TV nevar lasīt grāmatas';

  @override
  String get bookReadingUnavailableMessage =>
      'Lai lasītu, atveriet to lietotnē Moonfin tālrunī, planšetdatorā vai datorā. Audiogrāmatas šeit joprojām var atskaņot.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'Šo formātu (.$extension) vēl nevar renderēt lietotnē.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'Iegultā dokumentu renderēšana šajā platformā nav pieejama.';

  @override
  String get couldNotOpenExternalViewer => 'Nevarēja atvērt ārējo skatītāju.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'Neizdevās atvērt lietotnes lasītāju: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'Grāmatzīme jau ir saglabāta $label.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'Pievienota grāmatzīme: $label';
  }

  @override
  String get noBookmarksYet =>
      'Vēl nav nevienas grāmatzīmes.\nLasīšanas laikā pieskarieties grāmatzīmes ikonai, lai saglabātu savu pozīciju.';

  @override
  String get noTableOfContentsAvailable => 'Nav pieejams satura rādītājs';

  @override
  String pageLabel(int number) {
    return 'Lapa $number';
  }

  @override
  String get position => 'Pozīcija';

  @override
  String get bookReader => 'Grāmatu lasītājs';

  @override
  String formatExtension(String extension) {
    return 'Formāts: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent% lasīts';
  }

  @override
  String get updating => 'Notiek atjaunināšana...';

  @override
  String get markUnread => 'Atzīmēt kā nelasītu';

  @override
  String get markAsRead => 'Atzīmēt kā lasītu';

  @override
  String get reloadReader => 'Pārlādēt lasītāju';

  @override
  String get noPagesFound => 'Nav atrasta neviena lapa.';

  @override
  String get failedToDecodePageImage => 'Neizdevās atšifrēt lapas attēlu.';

  @override
  String resetZoom(String zoom) {
    return 'Atiestatīt tālummaiņu (${zoom}x)';
  }

  @override
  String get singlePage => 'Viena lapa';

  @override
  String get twoPageSpread => 'Divu lappušu izkliede';

  @override
  String get addBookmark => 'Pievienot grāmatzīmi';

  @override
  String get bookmarksEllipsis => 'Grāmatzīmes...';

  @override
  String get markedAsRead => 'Atzīmēts kā izlasīts';

  @override
  String get markedAsUnread => 'Atzīmēts kā nelasīts';

  @override
  String failedToUpdateReadState(String error) {
    return 'Neizdevās atjaunināt lasīšanas stāvokli: $error';
  }

  @override
  String get themeSystem => 'Tēma: Sistēma';

  @override
  String get themeLight => 'Tēma: Gaisma';

  @override
  String get themeDark => 'Tēma: Tumšs';

  @override
  String get themeSepia => 'Tēma: Sēpija';

  @override
  String get invertColorsFixedLayout => 'Invertēt krāsas (fiksēts izkārtojums)';

  @override
  String get invertColorsPdf => 'Invertēt krāsas (PDF)';

  @override
  String get preparingInAppReader =>
      'Notiek lietotnes lasītāja sagatavošana...';

  @override
  String get pdfDataNotAvailable => 'PDF dati nav pieejami.';

  @override
  String get readerFallbackModeActive => 'Aktīvs lasītāja atkāpšanās režīms';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'Šī platforma nevar mitināt iegulto dokumentu programmu $extension failiem.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'Izmantojiet Reload Reader pēc pārslēgšanās uz atbalstītu platformas mērķi (Android, iOS, macOS).';

  @override
  String get openExternally => 'Atvērt ārēji';

  @override
  String get noEpubChaptersFound => 'Nav atrasta neviena EPUB nodaļa.';

  @override
  String get readerNotReady => 'Lasītājs nav gatavs.';

  @override
  String get seriesRecordings => 'Sērijas ieraksti';

  @override
  String get now => 'Tagad';

  @override
  String get sports => 'Sports';

  @override
  String get news => 'Jaunumi';

  @override
  String get kids => 'Bērni';

  @override
  String get premiere => 'Pirmizrāde';

  @override
  String get guideRepeatBadge => 'Atkārtojiet';

  @override
  String get guideTimeline => 'Ceļvedis laika skala';

  @override
  String failedToLoadGuide(String error) {
    return 'Neizdevās ielādēt rokasgrāmatu: $error';
  }

  @override
  String get noChannelsFound => 'Nav atrasts neviens kanāls';

  @override
  String get noProgramData => 'Nav raidījumu datu';

  @override
  String get liveBadge => 'TIEŠRAIDĒ';

  @override
  String get liveTvJumpToLive => 'Pāriet uz tiešraidi';

  @override
  String guideNextProgram(String time, String title) {
    return 'Nākamā: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return 'Atlicis $minutes min';
  }

  @override
  String guideHoursLeft(int hours) {
    return 'Atlicis $hours h';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return 'Atlicis $hours h $minutes min';
  }

  @override
  String get movie => 'Filma';

  @override
  String get removedFromFavoriteChannels =>
      'Noņemts no iecienītākajiem kanāliem';

  @override
  String get addedToFavoriteChannels => 'Pievienots iecienītākajiem kanāliem';

  @override
  String get failedToUpdateFavoriteChannel =>
      'Neizdevās atjaunināt iecienītāko kanālu';

  @override
  String get unfavoriteChannel => 'Neiecienīts kanāls';

  @override
  String get favoriteChannel => 'Mīļākais kanāls';

  @override
  String get record => 'Ierakstīt';

  @override
  String nextSeriesRecording(String dateTime) {
    return 'Nākamais seriāla ieraksts: $dateTime';
  }

  @override
  String get noUpcomingSeriesRecording =>
      'Seriāla ieraksts ir ieplānots, taču TV ceļvedī nav gaidāmu sēriju';

  @override
  String get seriesRecordingSkipsShowing =>
      'Seriāla ierakstā šī pārraide tiks izlaista';

  @override
  String get seriesRecordingEpisodesQuestion => 'Kuras sērijas ierakstīt?';

  @override
  String get seriesRecordingAllEpisodes => 'Visas epizodes';

  @override
  String get seriesRecordingAllEpisodesDescription =>
      'Katra pārraide, ieskaitot atkārtojumus';

  @override
  String get seriesRecordingNotRecordedEpisodes =>
      'Sērijas, kas vēl nav ierakstītas';

  @override
  String get seriesRecordingNotRecordedEpisodesDescription =>
      'Izlaiž sērijas, kas jau ir jūsu bibliotēkā, un katru sēriju ieraksta vienreiz';

  @override
  String get seriesRecordingNewEpisodesOnly => 'Tikai jaunās sērijas';

  @override
  String get seriesRecordingNewEpisodesOnlyDescription =>
      'Tikai pirmās pārraides, bez atkārtojumiem';

  @override
  String get seriesRecordingSettings => 'Seriāla iestatījumi';

  @override
  String get seriesRecordingUpdated => 'Seriāla ieraksts atjaunināts';

  @override
  String get failedToUpdateSeriesRecording =>
      'Neizdevās atjaunināt seriāla ierakstu';

  @override
  String get recordCurrentEpisode => 'Ierakstīt šo sēriju';

  @override
  String get recordCurrentProgram => 'Ierakstīt šo pārraidi';

  @override
  String get cancelCurrentRecording => 'Atcelt šo ierakstu';

  @override
  String get cancelRecordingAction => 'Atcelt ierakstīšanu';

  @override
  String get programSetToRecord => 'Programma iestatīta ierakstīšanai';

  @override
  String get recordingCancelled => 'Ieraksts atcelts';

  @override
  String get unableToCreateRecording => 'Nevar izveidot ierakstu';

  @override
  String get recordSeries => 'Ierakstīt seriālu';

  @override
  String get seriesSetToRecord => 'Seriāla ieraksts ieplānots';

  @override
  String get seriesRecordingCancelled => 'Seriāla ieraksts atcelts';

  @override
  String get unableToCreateSeriesRecording =>
      'Neizdevās izveidot seriāla ierakstu';

  @override
  String get watch => 'Skatīties';

  @override
  String get watchChannelLive => 'Skatīties kanālu tiešraidē';

  @override
  String get liveTvWatchFromStart => 'Skatīties no sākuma';

  @override
  String get liveTvRecordingFromStartPrompt =>
      'Šis raidījums pašlaik tiek ierakstīts, tāpēc varat to skatīties no sākuma.';

  @override
  String get close => 'Aizvērt';

  @override
  String failedToPlayChannel(String name) {
    return 'Neizdevās atskaņot $name';
  }

  @override
  String get playbackStreamLost =>
      'Atskaņošana tika pārtraukta, un to neizdevās atjaunot.';

  @override
  String get playbackVideoUnsupported =>
      'Ierīce nevar atskaņot šī video formātu. Izmēģiniet ārējo atskaņotāju.';

  @override
  String liveReconnecting(int attempt, int total) {
    return 'Atjauno savienojumu… ($attempt no $total)';
  }

  @override
  String playerMatchingDisplayRate(String fps) {
    return 'Saskaņo ekrānu ar $fps fps…';
  }

  @override
  String get playerLoadingStream => 'Ielādē straumi...';

  @override
  String get playerStoppingPrevious => 'Aptur iepriekšējo atskaņošanu...';

  @override
  String get playerRestoringPosition => 'Atjauno pozīciju...';

  @override
  String get failedToLoadRecordings => 'Neizdevās ielādēt ierakstus';

  @override
  String get scheduledInNext24Hours => 'Plānots nākamo 24 stundu laikā';

  @override
  String get recentRecordings => 'Jaunākie ieraksti';

  @override
  String get tvSeries => 'TV seriāls';

  @override
  String get failedToLoadSchedule => 'Neizdevās ielādēt grafiku';

  @override
  String get noScheduledRecordings => 'Nav ieplānotu ierakstu';

  @override
  String get cancelRecording => 'Vai atcelt ierakstīšanu?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return 'Vai atcelt ieplānoto \"$name\" ierakstīšanu?';
  }

  @override
  String get no => 'Nē';

  @override
  String get yesCancel => 'Jā, Atcelt';

  @override
  String get failedToCancelRecording => 'Neizdevās atcelt ierakstīšanu';

  @override
  String get failedToLoadSeriesRecordings =>
      'Neizdevās ielādēt sērijas ierakstus';

  @override
  String get noSeriesRecordings => 'Nav sēriju ierakstu';

  @override
  String get cancelSeriesRecording => 'Atcelt sērijas ierakstīšanu';

  @override
  String get cancelSeriesRecordingQuestion =>
      'Vai atcelt sērijas ierakstīšanu?';

  @override
  String stopRecordingName(String name) {
    return 'Vai pārtraukt ierakstīšanu \"$name\"?';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'Neizdevās atcelt sērijas ierakstīšanu';

  @override
  String get searchThisLibrary => 'Meklēt šajā bibliotēkā...';

  @override
  String get searchEllipsis => 'Meklēt...';

  @override
  String noResultsForQuery(String query) {
    return 'Nav rezultātu vaicājumam \"$query\"';
  }

  @override
  String searchFailedError(String error) {
    return 'Meklēšana neizdevās: $error';
  }

  @override
  String searchStillSearching(String sources) {
    return 'Vēl meklē: $sources';
  }

  @override
  String get seerr => 'Seerr';

  @override
  String get seerrAccountType => 'Seerr konta veids';

  @override
  String get jellyfinAccount => 'Jellyfin';

  @override
  String get localAccount => 'Vietējais';

  @override
  String get savedMedia => 'Saglabātie multivides līdzekļi';

  @override
  String get tvShows => 'TV šovi';

  @override
  String get music => 'Mūzika';

  @override
  String get musicAlbums => 'Mūzikas albumi';

  @override
  String get noMediaInFilter => 'Šajā filtrā nav multivides';

  @override
  String get noDownloadedMediaYet => 'Vēl nav lejupielādēta multivide';

  @override
  String get browseLibrary => 'Pārlūkot bibliotēku';

  @override
  String get deleteDownload => 'Dzēst lejupielādi';

  @override
  String removeItemAndFiles(String name) {
    return 'Vai noņemt \"$name\" un tā failus?';
  }

  @override
  String tracksCount(int count) {
    return '$count dziesmas';
  }

  @override
  String get album => 'Albums';

  @override
  String get playAlbum => 'Atskaņot albumu';

  @override
  String failedToLoadAlbum(String error) {
    return 'Neizdevās ielādēt albumu: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return '$name nav atrasts neviens lejupielādēts ieraksts.';
  }

  @override
  String get season => 'Sezona';

  @override
  String get errorLoadingEpisodes => 'Ielādējot sērijas, radās kļūda';

  @override
  String get noDownloadedEpisodes => 'Nav lejupielādētu sēriju';

  @override
  String get deleteEpisode => 'Dzēst sēriju';

  @override
  String removeName(String name) {
    return 'Vai noņemt \"$name\"?';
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
    return 'Sērija $number';
  }

  @override
  String episodeRangeLabel(int first, int last) {
    return 'Sērijas $first-$last';
  }

  @override
  String get seriesNotFound => 'Sērija nav atrasta';

  @override
  String get errorLoadingSeries => 'Ielādējot sēriju, radās kļūda';

  @override
  String get downloadedEpisodes => 'Lejupielādētās sērijas';

  @override
  String seasonNumber(int number) {
    return 'Sezona $number';
  }

  @override
  String seasonChip(int number) {
    return 'S$number';
  }

  @override
  String get specials => 'Īpašie piedāvājumi';

  @override
  String get deleteSeason => 'Dzēst sezonu';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return 'Vai dzēst visas lejupielādētās sērijas $season?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count epizodes',
      one: '$count epizode',
      zero: '$count epizožu',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'Krātuves pārvaldība';

  @override
  String get storageBreakdown => 'Krātuves sadalījums';

  @override
  String get downloadedItems => 'Lejupielādētie vienumi';

  @override
  String get activeDownloads => 'Aktīvās lejupielādes';

  @override
  String savedMediaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vienumi',
      one: '$count vienums',
      zero: '$count vienumu',
    );
    return '$_temp0';
  }

  @override
  String savedMediaOfLimit(String used, String limit) {
    return '$used no $limit';
  }

  @override
  String get savedMediaSelectItems => 'Atlasīt vienumus';

  @override
  String get savedMediaNoDownloads => 'Vēl nekas nav saglabāts';

  @override
  String get savedMediaNoDownloadsDetail =>
      'Uzsāktās lejupielādes parādīsies šeit, un tās varēs atskaņot bez savienojuma.';

  @override
  String get savedMediaNoActiveDownloads =>
      'Pašlaik nekas netiek lejupielādēts';

  @override
  String get savedMediaNoResults => 'Meklēšanai neatbilst neviena lejupielāde';

  @override
  String get savedMediaPlayFromStart => 'Atskaņot no sākuma';

  @override
  String get savedMediaGoToDetails => 'Atvērt detaļas';

  @override
  String get savedMediaDeleteDownload => 'Dzēst lejupielādi';

  @override
  String savedMediaDeleteSeason(String season) {
    return 'Dzēst: $season';
  }

  @override
  String savedMediaDeleteEpisodes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dzēst $count sērijas',
      one: 'Dzēst $count sēriju',
      zero: 'Dzēst $count sērijas',
    );
    return '$_temp0';
  }

  @override
  String get savedMediaOpenShow => 'Atvērt seriālu';

  @override
  String get savedMediaPlayNextUnwatched => 'Atskaņot nākamo neskatīto';

  @override
  String get savedMediaRead => 'Lasīt';

  @override
  String get savedMediaCancelDownload => 'Atcelt lejupielādi';

  @override
  String get sortBySize => 'Izmērs';

  @override
  String get sortByName => 'Vārds';

  @override
  String get sortByDateAdded => 'Pievienošanas datums';

  @override
  String get storageLimit => 'Krātuves ierobežojums';

  @override
  String get noLimit => 'Nav ierobežojumu';

  @override
  String get deleteAllDownloads => 'Dzēst visas lejupielādes';

  @override
  String get deleteAllDownloadsWarning =>
      'Tādējādi tiks noņemti visi lejupielādētie multivides faili, un darbību nevarēs atsaukt.';

  @override
  String get deleteAll => 'Dzēst visu';

  @override
  String get deleteSelected => 'Dzēst atlasītos';

  @override
  String deleteSelectedCount(int count) {
    return 'Vai dzēst $count lejupielādētos vienumus?';
  }

  @override
  String get musicAndAudiobooks => 'Mūzika un audiogrāmatas';

  @override
  String get images => 'Attēli';

  @override
  String get database => 'Datu bāze';

  @override
  String ofStorageLimit(String limit) {
    return 'no $limit ierobežojuma';
  }

  @override
  String get settings => 'Iestatījumi';

  @override
  String get settingsSearchHint => 'Meklēt iestatījumos';

  @override
  String get authentication => 'Autentifikācija';

  @override
  String get autoLoginServerManagement =>
      'Automātiska pieteikšanās, servera pārvaldība';

  @override
  String get pinCode => 'PIN kods';

  @override
  String get setUpPinCodeProtection => 'Iestatiet PIN koda aizsardzību';

  @override
  String get parentalControls => 'Vecāku kontrole';

  @override
  String get contentRatingRestrictions => 'Satura vērtējuma ierobežojumi';

  @override
  String get bitRateResolutionBehavior =>
      'Bitu pārraides ātrums, izšķirtspēja, uzvedība';

  @override
  String get languageSizeAppearance => 'Valoda, izmērs, izskats';

  @override
  String get qualityStorage => 'Kvalitāte, uzglabāšana';

  @override
  String get mediaRequestIntegration => 'Multivides pieprasījumu integrācija';

  @override
  String get switchServer => 'Pārslēgt serveri';

  @override
  String get signOut => 'Izrakstīties';

  @override
  String get versionLicenses => 'Versija, licences';

  @override
  String get account => 'Konts';

  @override
  String get signInAndSecurity => 'Pierakstīšanās un drošība';

  @override
  String get administration => 'Administrācija';

  @override
  String get serverSettingsUsersLibraries =>
      'Servera iestatījumi, lietotāji, bibliotēkas';

  @override
  String get customization => 'Pielāgošana';

  @override
  String get themeAndLayout => 'Tēma un izkārtojums';

  @override
  String get videoAndSubtitles => 'Video un subtitri';

  @override
  String get pluginAndRequests => 'Spraudnis un pieprasījumi';

  @override
  String get customizeAccountPlaybackInterface =>
      'Pielāgojiet konta, atskaņošanas un saskarnes darbību';

  @override
  String optionsCount(int count) {
    return '$count opcijas';
  }

  @override
  String get themeAndAppearance => 'Tēma un izskats';

  @override
  String get focusBorderColor => 'Fokusa apmales krāsa';

  @override
  String get focusColorThemeDefault => 'Motīva noklusējums';

  @override
  String get watchedIndicators => 'Noskatītie rādītāji';

  @override
  String get showPosterLabels => 'Plakātu birkas';

  @override
  String get showPosterLabelsSubtitle =>
      'Rādīt atzīmes uz plakātiem, piemēram, 4K vai HDR.';

  @override
  String get always => 'Vienmēr';

  @override
  String get mixedRowsOnly => 'Tikai jauktajās rindās';

  @override
  String get hideUnwatched => 'Paslēpt neskatītos';

  @override
  String get episodesOnly => 'Tikai epizodes';

  @override
  String get never => 'Nekad';

  @override
  String get focusExpansionAnimation => 'Fokusa paplašināšanas animācija';

  @override
  String get desktopUiScale => 'Darbvirsmas lietotāja interfeisa mērogs';

  @override
  String get scaleFocusedCards =>
      'Mērogojiet fokusētas vai kursora kārtis un flīzes';

  @override
  String get seriesThumbnails => 'Sērijas sīktēli';

  @override
  String get seriesThumbnailsDescription =>
      'Tikai epizodes: izmantojiet sērijas mākslas darbus, kas atbilst katram rindu attēla veidam';

  @override
  String get homeRowInfoOverlay => 'Sākuma rindas informācijas pārklājums';

  @override
  String get showTitleMetadataOnHomeRows =>
      'Rādīt nosaukumu un metadatus, pārlūkojot sākuma rindas';

  @override
  String get clockDisplay => 'Pulksteņa displejs';

  @override
  String get inMenus => 'Izvēlnēs';

  @override
  String get inVideo => 'Videoklipā';

  @override
  String get seasonalEffects => 'Sezonas efekti';

  @override
  String get seasonalEffectsDescription =>
      'Vizuālie efekti un sezonas dekorācijas';

  @override
  String get loadingAnimation => 'Ielādes animācija';

  @override
  String get loadingAnimationDescription =>
      'Pielāgot visā Moonfin izmantotās ielādes animācijas';

  @override
  String get loadingAnimationConfiguration => 'Ielādes animācijas iestatījumi';

  @override
  String get loadingAnimationImage => 'Attēls';

  @override
  String get loadingAnimationImageMoonfinLogo => 'Moonfin logotips';

  @override
  String get loadingAnimationImageSpinner => 'Ielādes aplis';

  @override
  String get loadingAnimationImageRunner => 'Skrējējs';

  @override
  String get loadingAnimationImageMoonPhases => 'Mēness fāzes';

  @override
  String get loadingAnimationImageMoonfinPhases => 'Moonfin fāzes';

  @override
  String get loadingAnimationImageNeonfinPhases => 'Neonfin fāzes';

  @override
  String get loadingAnimationSize => 'Animācijas izmērs';

  @override
  String get loadingAnimationSizeThumbnail => 'Sīktēls';

  @override
  String get loadingAnimationSizeSmall => 'Mazs';

  @override
  String get loadingAnimationSizeMedium => 'Vidēja';

  @override
  String get loadingAnimationSizeLarge => 'Liels';

  @override
  String get loadingAnimationPosition => 'Animācijas novietojums';

  @override
  String get loadingAnimationPositionTopLeft => 'Augšā pa kreisi';

  @override
  String get loadingAnimationPositionTopCenter => 'Augšā centrā';

  @override
  String get loadingAnimationPositionTopRight => 'Augšā pa labi';

  @override
  String get loadingAnimationPositionMiddleLeft => 'Vidū pa kreisi';

  @override
  String get loadingAnimationPositionMiddle => 'Vidū';

  @override
  String get loadingAnimationPositionMiddleRight => 'Vidū pa labi';

  @override
  String get loadingAnimationPositionBottomLeft => 'Apakšā pa kreisi';

  @override
  String get loadingAnimationPositionBottomCenter => 'Apakšā centrā';

  @override
  String get loadingAnimationPositionBottomRight => 'Apakšā pa labi';

  @override
  String get loadingAnimationPositionBouncing => 'Lecošs';

  @override
  String get loadingAnimationSpeed => 'Animācijas ātrums';

  @override
  String get loadingAnimationSpeedSlow => 'Lēns';

  @override
  String get loadingAnimationSpeedModerate => 'Mērens';

  @override
  String get loadingAnimationSpeedFast => 'Ātrs';

  @override
  String get loadingAnimationSpeedUltra => 'Ultra';

  @override
  String get showLoadingAnimationText => 'Rādīt tekstu';

  @override
  String get loadingAnimationPreview => 'Priekšskatījums';

  @override
  String get snow => 'Sniegs';

  @override
  String get fireworks => 'Uguņošana';

  @override
  String get confetti => 'Konfeti';

  @override
  String get fallingLeaves => 'Krītošās lapas';

  @override
  String get seasonalChristmas => 'Ziemassvētki';

  @override
  String get seasonalPetals => 'Pavasara ziedlapiņas';

  @override
  String get seasonalFireflies => 'Jāņtārpiņi';

  @override
  String get seasonalHalloween => 'Helovīns';

  @override
  String get seasonalDensity => 'Blīvums';

  @override
  String get seasonalDensityLight => 'Viegls';

  @override
  String get seasonalDensityNormal => 'Normāls';

  @override
  String get seasonalDensityHeavy => 'Blīvs';

  @override
  String get seasonalFollower => 'Fokusa sekotājs';

  @override
  String get seasonalFollowerDescription =>
      'Svētku elements, piemēram, Helovīna rādītājs, seko jūsu izvēlei sākuma ekrānā';

  @override
  String get seasonalFollowerPointerDescription =>
      'Svētku elements, piemēram, Helovīna zīlēšanas planšete, aizstāj peles rādītāju sadaļā Sākums';

  @override
  String get seasonalRow => 'Sezonas rinda';

  @override
  String get seasonalRowDescription =>
      'Rādīt jūsu bibliotēkas svētku filmu rindu ar Seerr ieteikumiem, kad tie ir pieejami.';

  @override
  String get seasonalRowSubtitle => 'Sezonāls';

  @override
  String get seasonalRowCountry => 'Valsts';

  @override
  String get seasonalRowCountryAuto => 'Automātiskais';

  @override
  String get countryUnitedStates => 'Amerikas Savienotās Valstis';

  @override
  String get countryCanada => 'Kanāda';

  @override
  String get seasonalRowCountryOther => 'Cits';

  @override
  String get seasonalRowHolidays => 'Svētki';

  @override
  String get seasonalRowHolidaysHint =>
      'Noņemiet atzīmi svētkiem, lai paslēptu to rindu.';

  @override
  String get seasonalRowAllYear => 'Rādīt visu gadu';

  @override
  String get seasonalRowAllYearDescription =>
      'Rādīt svētku rindu arī ārpus svētku datumiem — katru dienu citus atzīmētos svētkus.';

  @override
  String get holidayNewYear => 'Jaunais gads';

  @override
  String get holidayValentines => 'Valentīndiena';

  @override
  String get holidayEaster => 'Lieldienas';

  @override
  String get holidayPride => 'Praids';

  @override
  String get holidayHalloween => 'Helovīns';

  @override
  String get holidayThanksgiving => 'Pateicības diena';

  @override
  String get holidayChristmas => 'Ziemassvētku filmas';

  @override
  String get holidayLunarNewYear => 'Mēness Jaungads';

  @override
  String get holidayDiwali => 'Divāli';

  @override
  String get themeMusic => 'Tēma Mūzika';

  @override
  String get playThemeMusicOnDetailPages =>
      'Atskaņojiet motīvu mūziku detalizētās informācijas lapās';

  @override
  String get themeMusicVolume => 'Tēma Mūzikas apjoms';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'Motīvā mūzika sākuma rindās';

  @override
  String get playWhenBrowsingHomeScreen => 'Atskaņot, pārlūkojot sākuma ekrānu';

  @override
  String get loopThemeMusic => 'Atkārtot tēmas mūziku';

  @override
  String get loopThemeMusicSubtitle =>
      'Atkārtot celiņu, nevis atskaņot to vienu reizi';

  @override
  String get detailsBackgroundBlur => 'Sīkāka informācija Fona aizmiglojums';

  @override
  String get detailsBackgroundOpacity => 'Fona necaurredzamība';

  @override
  String pixelValue(int value) {
    return '$value px';
  }

  @override
  String get browsingBackgroundBlur => 'Pārlūkošanas fona aizmiglojums';

  @override
  String get maxStreamingBitrate =>
      'Maksimālais straumēšanas bitu pārraides ātrums';

  @override
  String get maxResolution => 'Maksimālā izšķirtspēja';

  @override
  String get playerZoomMode => 'Spēlētāja tālummaiņas režīms';

  @override
  String get settingsScrollWheelAction => 'Peles ritenītis';

  @override
  String get settingsScrollWheelActionDescription =>
      'Izvēlieties, ko atskaņošanas laikā dara peles ritenīša ritināšana virs video.';

  @override
  String get scrollWheelActionOff => 'Izslēgts';

  @override
  String get scrollWheelActionSeek => 'Pārtīt (uz priekšu / atpakaļ)';

  @override
  String get scrollWheelActionVolume => 'Skaļums';

  @override
  String get playerTooltipVolume => 'Skaļums';

  @override
  String get fit => 'Fit';

  @override
  String get autoCrop => 'Automātiskā apgriešana';

  @override
  String get cropBlackBars => 'Apgriezt melnās joslas';

  @override
  String get settingsCropBlackBarsDescription =>
      'Pēc atskaņošanas sākuma noteikt iekodētās melnās joslas, apgriezt tās un aizpildīt ekrānu. Atkārtoti apgriezt var ar atskaņotāja tālummaiņas pogu.';

  @override
  String get cropBlackBarsRecropInterval => 'Atkārtotas apgriešanas intervāls';

  @override
  String get cropBlackBarsOnce => 'Vienreiz sākumā';

  @override
  String get cropBlackBarsEverySecond => 'Katru sekundi';

  @override
  String get settingsCropBlackBarsIntervalDescription =>
      'Sekot malu attiecības izmaiņām atskaņošanas laikā.';

  @override
  String get playerRecroppingBlackBars => 'Atkārtoti apgriež melnās joslas';

  @override
  String get playerBlackBarsCropped => 'Melnās joslas apgrieztas';

  @override
  String get playerNoBlackBarsFound => 'Melnās joslas nav atrastas';

  @override
  String get playerBlackBarsNotDetected =>
      'Neizdevās noteikt melnās joslas. Mēģiniet vēlreiz gaišākā ainā';

  @override
  String get stretch => 'Izstiepties';

  @override
  String get refreshRateSwitching => 'Atsvaidzes intensitātes pārslēgšana';

  @override
  String get disabled => 'Atspējots';

  @override
  String get manual => 'Manuāli';

  @override
  String get autoDetect => 'Automātiska noteikšana';

  @override
  String get scaleOnTv => 'Mērogs televizorā';

  @override
  String get scaleOnDevice => 'Mērogs ierīcē';

  @override
  String get trickPlay => 'Triku spēle';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'Rādīt priekšskatījuma sīktēlus, kad meklējat';

  @override
  String get trickplayDisplayStyleSingle => 'Viens sīktēls';

  @override
  String get trickplayDisplayStyleStrip => 'Kinolente';

  @override
  String get trickplayModeFull => 'Pilnekrāns';

  @override
  String get trickplaySettingsPreviewHint =>
      'Velciet slīdni, lai priekšskatītu pārtīšanu';

  @override
  String get trickplayPreviewScale => 'Priekšskatījuma izmērs';

  @override
  String get trickplayVerticalOffset => 'Attālums no pārtīšanas joslas';

  @override
  String get trickplayFollowScrubPosition => 'Sekot pārtīšanas pozīcijai';

  @override
  String get trickplayFollowScrubPositionSubtitle =>
      'Priekšskatījums slīd līdzi pa pārtīšanas joslu, nevis paliek centrā';

  @override
  String get trickplayPauseWhileScrubbing => 'Apturēt pārtīšanas laikā';

  @override
  String get trickplayPauseWhileScrubbingSubtitle =>
      'Pārtīšanas laikā atskaņošana tiek apturēta un atsākas, nospiežot atskaņošanas pogu. Izslēdziet šo iestatījumu, lai turpinātu atskaņošanu un uzreiz pārietu uz jauno vietu';

  @override
  String get showDescriptionOnPause => 'Rādīt aprakstu pauzē';

  @override
  String get dimVideoShowOverview =>
      'Aptumšot video un rādīt kopsavilkuma tekstu, kamēr tas ir apturēts';

  @override
  String get showChapterMarkers => 'Nodaļu atzīmes';

  @override
  String get showChapterMarkersDescription =>
      'Atzīmēt katras nodaļas sākumu laika joslā';

  @override
  String get osdLockButton => 'OSD bloķēšanas poga';

  @override
  String get osdLockButtonDescription =>
      'Rādīt bloķēšanas pogu, kas bloķē skāriena ievadi, līdz tiek ilgi nospiesta';

  @override
  String get playerSwipeGestures => 'Skaļuma un spilgtuma žesti';

  @override
  String get playerSwipeGesturesDescription =>
      'Velciet atskaņotājā uz augšu vai uz leju, lai mainītu spilgtumu kreisajā pusē un skaļumu labajā pusē';

  @override
  String get playerSwipeSeek => 'Pārtīšana ar vilkšanu';

  @override
  String get playerSwipeSeekDescription =>
      'Kad vadīklas ir paslēptas, velciet atskaņotājā pa kreisi vai pa labi, lai pārtītu atpakaļ vai uz priekšu';

  @override
  String get invertGestureIndicators => 'Apvērst žestu indikatorus';

  @override
  String get invertGestureIndicatorsDescription =>
      'Novietot spilgtuma un skaļuma indikatorus tajā pašā ekrāna pusē, kur veikts žests, vai pretējā pusē';

  @override
  String get gestureIndicatorSame => 'Tajā pašā pusē';

  @override
  String get gestureIndicatorInverted => 'Pretējā pusē';

  @override
  String get osdButtons => 'Atskaņotāja pogas';

  @override
  String get osdButtonsDescription =>
      'Izvēlieties, kuras pogas rādīt atskaņotājā';

  @override
  String get osdButtonsSectionDescription =>
      'Atskaņošanas vadīklas vienmēr ir redzamas. Viss zemāk esošais ir jūsu ziņā, un katram ierīces tipam ir savs saraksts.';

  @override
  String get detailButtons => 'Darbību pogas';

  @override
  String get detailButtonsDescription =>
      'Izvēlieties, kuras pogas rādīt informācijas ekrānā';

  @override
  String get detailButtonsSectionDescription =>
      'Poga „Atskaņot“ vienmēr ir pirmā, un bloķētās pogas vienmēr ir redzamas. Viss pārējais ir jūsu ziņā, un katram ierīces tipam ir savs saraksts.';

  @override
  String get actionButtonsOnScreen => 'Darbību pogas ekrānā';

  @override
  String get actionButtonsOnScreenDescription =>
      'Pielāgojiet, cik darbību pogu parādīt pirms to apkopošanas izvēlnē „Citas darbības“.';

  @override
  String get actionButtonsOnScreenCappedDescription =>
      'Režīmā „Stage“ tiek rādītas ne vairāk kā 5 pogas, „Quick Look“ — 6, bet „Frost“ — 5 vai 6 atkarībā no ekrāna. Pārējās ir sadaļā „Vairāk“.';

  @override
  String get actionButtonsOnScreenAuto => 'Automātiski (motīva noklusējums)';

  @override
  String get actionButtonsOnScreenPlayOnly => '1 (tikai „Atskaņot“)';

  @override
  String get actionButtonsOnScreenAll => 'Visas (horizontāla ritināšana)';

  @override
  String get detailMetadata => 'Metadatu rinda';

  @override
  String get detailMetadataDescription =>
      'Izvēlieties un pārkārtojiet informācijas ekrānā rādāmos metadatus';

  @override
  String get detailMetadataSectionDescription =>
      'Ieslēdziet vai izslēdziet metadatu vienumus un sakārtojiet to secību detaļu ekrānā. Katram ierīces tipam ir savs saraksts.';

  @override
  String get detailMetadataYear => 'Izlaišanas gads';

  @override
  String get detailMetadataParentalRating => 'Vecuma ierobežojums';

  @override
  String get detailMetadataRuntimeAndSeasons => 'Ilgums un sezonas';

  @override
  String get detailMetadataStatus => 'Sērijas statuss';

  @override
  String get detailMetadataStatusSubtitle =>
      'Parāda, vai seriāls turpinās, ir beidzies vai atgriezīsies';

  @override
  String get detailMetadataGenres => 'Žanri';

  @override
  String get detailMetadataSeerrAvailability => 'Seerr pieejamība';

  @override
  String get detailMetadataSeerrAvailabilitySubtitle =>
      'Rāda pieprasījuma un multivides pieejamības statusu no Seerr';

  @override
  String get detailMetadataUpcomingEpisodeDate => 'Gaidāmās sērijas';

  @override
  String get detailMetadataUpcomingEpisodeDateSubtitle =>
      'Izmanto Sonarr un TMDB, lai rādītu gaidāmo izlaidumu datumus';

  @override
  String get detailSections => 'Sadaļas';

  @override
  String get detailSectionsDescription =>
      'Izvēlieties, kuras informācijas ekrāna sadaļas rādīt';

  @override
  String get detailSectionsScreenDescription =>
      'Ir uzskaitītas tikai tās sadaļas, ko var rādīt pašreizējais informācijas ekrāna stils. Paslēpjot kādu sadaļu, tā tiks paslēpta visos stilos, kuros tā ir pieejama.';

  @override
  String get detailSectionGroupHeader => 'Galvene';

  @override
  String get detailSectionGroupSections => 'Sadaļas';

  @override
  String get detailSectionGroupPerson => 'Personu lapas';

  @override
  String get detailSectionGroupCollection => 'Kolekciju lapas';

  @override
  String get detailSectionGroupOther => 'Cits';

  @override
  String get detailSectionLogo => 'Logotips';

  @override
  String get detailSectionLogoSubtitle =>
      'Kad izslēgts, rāda nosaukumu kā tekstu';

  @override
  String get detailSectionTagline => 'Sauklis';

  @override
  String get detailSectionPoster => 'Plakāts';

  @override
  String get detailSectionVersionBadge => 'Versijas nozīmīte';

  @override
  String get detailSectionUpNext => 'Nākamais Uz augšu';

  @override
  String get detailSectionLyrics => 'Dziesmu teksti';

  @override
  String get detailSectionCast => 'Apraidīt';

  @override
  String get detailSectionCastSubtitle => 'Arī kolekciju lapās';

  @override
  String get detailSectionCrew => 'Režisori un scenāristi';

  @override
  String get detailSectionStudios => 'Studijas';

  @override
  String get detailSectionChapters => 'Nodaļas';

  @override
  String get detailSectionExtras => 'Papildmateriāli';

  @override
  String get detailSectionCollections => 'Kolekcijas';

  @override
  String get detailSectionMoreLikeThis => 'Vairāk kā šis';

  @override
  String get detailSectionMoreLikeThisSubtitle =>
      'Arī līdzīgi albumi un izpildītāji';

  @override
  String get detailSectionMoreEpisodes => 'Vairāk sēriju';

  @override
  String get detailSectionMoreEpisodesSubtitle => 'Sēriju lapās';

  @override
  String get detailSectionMediaInfo => 'Multivides informācija';

  @override
  String get detailSectionMediaInfoSubtitle =>
      'Fails, straumes un tiešās atskaņošanas pārbaude';

  @override
  String get detailSectionSeerrGenresTags => 'Žanri un birkas';

  @override
  String get detailSectionSeerrStats => 'Statistika';

  @override
  String get detailSectionSeerrStreaming => 'Straumēšanas pakalpojumi';

  @override
  String get seerrStreamingOn => 'Pieejams platformās';

  @override
  String get detailSectionSeerrRecommendations => 'Ieteikumi';

  @override
  String get detailSectionSeerrSimilar => 'Līdzīgs saturs';

  @override
  String get detailSectionSeerrCollection => 'Kolekcijas baneris';

  @override
  String get detailSectionSeerrPersonAppearances => 'Filmogrāfija';

  @override
  String get detailSectionSeerrPersonCrew => 'Darbs filmēšanas grupā';

  @override
  String get detailSectionPersonPagesSubtitle => 'Personu lapās';

  @override
  String get detailSectionBiography => 'Biogrāfija';

  @override
  String get detailSectionBirthplace => 'Dzimšanas vieta';

  @override
  String get detailSectionPersonLinks => 'Saites';

  @override
  String get detailSectionPersonLinksSubtitle => 'IMDb, TMDB un sociālie tīkli';

  @override
  String get detailSectionMinimalistFallbackSubtitle =>
      'Rādīts lapās, kuras stils „Minimalist“ nodod stilam „Spotlight“';

  @override
  String get detailSectionGuestAppearances => 'Viesuzstāšanās';

  @override
  String get detailSectionMusicVideos => 'Mūzikas video';

  @override
  String get detailSectionPlaylistOrder => 'Atskaņošanas saraksta secība';

  @override
  String get detailSectionBookGenres => 'Grāmatu žanri';

  @override
  String get detailSectionPhotoExif => 'Fotoattēla detaļas';

  @override
  String upcomingEpisodeNext(String date, int season, int episode) {
    return 'Nākamā: $date (S$season:E$episode)';
  }

  @override
  String get upcomingEpisodeToday => 'Šodien';

  @override
  String get upcomingEpisodeTomorrow => 'Rīt';

  @override
  String get radarrCalendarRow => 'Gaidāmās filmas (Radarr)';

  @override
  String get sonarrCalendarRow => 'Gaidāmie seriāli (Sonarr)';

  @override
  String get mergedCalendarRow => 'Gaidāmie izlaidumi';

  @override
  String get arrCalendarsRowSubtitle => 'Radarr un Sonarr kalendāri';

  @override
  String get radarrCalendarRowSubtitle => 'Radarr kalendārs';

  @override
  String get sonarrCalendarRowSubtitle => 'Sonarr kalendārs';

  @override
  String calendarReleaseIn(int days, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Pēc $days dienām',
      one: 'Pēc $days dienas',
      zero: 'Pēc $days dienām',
    );
    return '$_temp0 ($date)';
  }

  @override
  String get calendarReleaseCinema => 'Kino';

  @override
  String get calendarReleaseDigital => 'Digitāli';

  @override
  String get calendarReleasePhysical => 'Fiziskais izdevums';

  @override
  String get upcomingCalendars => 'Gaidāmo izlaidumu kalendāri';

  @override
  String get upcomingCalendarsDescription =>
      'Izvēlieties, ko rāda Radarr un Sonarr rindas.';

  @override
  String get radarrCalendarShowCinema => 'Rādīt gaidāmās kino pirmizrādes';

  @override
  String get radarrCalendarShowDigital => 'Rādīt gaidāmos digitālos izlaidumus';

  @override
  String get radarrCalendarShowPhysical => 'Rādīt gaidāmos fiziskos izlaidumus';

  @override
  String get calendarShowReleaseDate => 'Rādīt iznākšanas datumu sākuma ekrānā';

  @override
  String get radarrCalendarHideDownloaded => 'Slēpt filmas, kas jau ir serverī';

  @override
  String get sonarrCalendarShowEpisodeInfo => 'Rādīt sērijas informāciju';

  @override
  String get sonarrCalendarHideDownloaded =>
      'Slēpt sērijas, kas jau ir serverī';

  @override
  String get mergeRadarrSonarrCalendars =>
      'Apvienot Sonarr un Radarr kalendārus';

  @override
  String get moveUp => 'Pārvietot uz augšu';

  @override
  String get moveDown => 'Pārvietot uz leju';

  @override
  String get buttonOrderHint =>
      'Izmantojiet bultiņas, lai mainītu secību. Tālvadības pultī bultiņas pa kreisi un pa labi pārvieto iezīmēto pogu. Izslēdzot pogu, tā tiek pārvietota zem pārējām.';

  @override
  String get buttonShownInSyncPlayGroup => 'Redzams tikai kopskatīšanās laikā';

  @override
  String get orientationLock => 'Orientācijas bloķēšana';

  @override
  String get fullscreen => 'Pilnekrāna režīms';

  @override
  String get audioBehavior => 'Audio uzvedība';

  @override
  String get downmixToStereo => 'Samaisa uz stereo';

  @override
  String get defaultAudioLanguage => 'Noklusējuma audio valoda';

  @override
  String get fallbackAudioLanguage => 'Rezerves audio valoda';

  @override
  String get preferDefaultAudioTrack => 'Priekšroka noklusējuma audio celiņam';

  @override
  String get preferFileDefaultAudioTrackDescription =>
      'Pirms valodu saskaņošanas izvēlas celiņu, kas failā atzīmēts kā noklusējums.';

  @override
  String get preferAudioDescription => 'Priekšroka audioaprakstu celiņiem';

  @override
  String get preferAudioDescriptionDescription =>
      'Dot priekšroku audioaprakstu celiņiem, nevis parastajiem celiņiem.';

  @override
  String get autoServerDefault => 'Automātiski (servera noklusējums)';

  @override
  String get english => 'angļu valoda';

  @override
  String get spanish => 'spāņu valoda';

  @override
  String get french => 'franču valoda';

  @override
  String get german => 'vācu';

  @override
  String get italian => 'itāļu valoda';

  @override
  String get portuguese => 'portugāļu';

  @override
  String get japanese => 'japāņi';

  @override
  String get korean => 'korejiešu';

  @override
  String get chinese => 'ķīniešu';

  @override
  String get russian => 'krievu valoda';

  @override
  String get arabic => 'arābu';

  @override
  String get hindi => 'hindi';

  @override
  String get dutch => 'holandiešu valoda';

  @override
  String get swedish => 'zviedru';

  @override
  String get norwegian => 'norvēģu';

  @override
  String get danish => 'dāņu';

  @override
  String get finnish => 'somu';

  @override
  String get polish => 'poļu';

  @override
  String get ac3Passthrough => 'AC3 caurlaide';

  @override
  String get dtsPassthrough => 'DTS caurlaide';

  @override
  String get trueHdSupport => 'TrueHD atbalsts';

  @override
  String get enableDtsPassthrough =>
      'Bitu plūsmas DTS audio tikai AVR; nepieciešams uztvērēja atbalsts un DTS avota celiņš';

  @override
  String get settingsAudioFallbackCodec => 'Audio atkāpšanās kodeks';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'Izvēlieties formātu, uz kuru pārkodēt daudzkanālu audio, ja avota straumi nevar atskaņot tieši vai pārraidīt bez izmaiņām.';

  @override
  String get transcodeAudioCodecs => 'Pārkodējamie audio kodeki';

  @override
  String get transcodeAudioCodecsDescription =>
      'Serveris pārveido audio šajos formātos, nevis nosūta to bez izmaiņām.';

  @override
  String get settingsAudioFallbackCodecAuto =>
      'Automātiska noteikšana\n(ieteicams)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(noklusējums)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(tikai stereo)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(efektīvs)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(bez zudumiem)';

  @override
  String get settingsMaxAudioChannels => 'Maksimālais audio kanālu skaits';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'Norādiet savas audio sistēmas maksimālo kanālu skaitu. Daudzkanālu straumes, kas pārsniedz šo ierobežojumu, tiks samiksētas vai pārkodētas.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'Automātiska noteikšana\n(aparatūras noklusējums)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 Mono';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 Stereo';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 telpiskā skaņa';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 kvadrofoniskā';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 telpiskā skaņa';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 telpiskā skaņa';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 telpiskā skaņa';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 telpiskā skaņa';

  @override
  String get settingsAudioPassthroughAdvanced => 'Passthrough (papildu)';

  @override
  String get settingsAudioCodecPassthrough => 'Kodeku caurlaide';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'Iespējojiet tikai tos formātus, kurus atbalsta jūsu AVR vai HDMI izlietne.';

  @override
  String get settingsAudioEac3Passthrough => 'EAC3 caurlaide';

  @override
  String get settingsAudioDtsCorePassthrough => 'DTS Core caurlaide';

  @override
  String get settingsAudioDtsHdPassthrough => 'DTS-HD MA caurlaide';

  @override
  String get settingsAudioPassthroughMode => 'Caurlaide';

  @override
  String get settingsAudioPassthroughModeDescription =>
      'Kā saspiesta telpiskā skaņa nonāk jūsu televizorā vai resīverī.';

  @override
  String get settingsAudioDelayDecoded => 'Audio aizkave (dekodēšana)';

  @override
  String get settingsAudioDelayDecodedDescription =>
      'Tiek piemērota katram video, kad šī ierīce dekodē audio. Negatīva vērtība atskaņo skaņu agrāk.';

  @override
  String get settingsAudioDelayPassthrough => 'Audio aizkave (tiešā caurlaide)';

  @override
  String get settingsAudioDelayPassthroughDescription =>
      'Tiek piemērota katram video, kad audio ar tiešo caurlaidi tiek nosūtīts uz jūsu televizoru vai uztvērēju. Negatīva vērtība atskaņo skaņu agrāk.';

  @override
  String get settingsAudioPassthroughModeDisabled =>
      'Atspējots (vienmēr dekodēt šajā ierīcē)';

  @override
  String get settingsAudioPassthroughModeAuto =>
      'Automātiski (atbilstoši ierīces atbalstam)';

  @override
  String get settingsAudioPassthroughModeManual =>
      'Manuāli (izvēlieties formātus zemāk)';

  @override
  String get settingsAudioPassthroughSystemNote =>
      'Jūsu Apple ierīce pati izlemj, kurš audio sasniedz uztvērēju nemainīts. DTS un TrueHD ierīcē vienmēr vispirms tiek dekodēti.';

  @override
  String get settingsAudioPassthroughOutput => 'Tiešās caurlaides izvade';

  @override
  String get settingsAudioPassthroughOutputDescription =>
      'Kas iepako bitu plūsmas HDMI savienojumam. Ja tiešajai caurlaidei šajā ierīcē nav skaņas vai rodas traucējumi, izmēģiniet lietotnes pakotāju.';

  @override
  String get settingsAudioPassthroughOutputPlatform =>
      'Automātiski, sistēmas pakotājs (AudioTrack RAW)';

  @override
  String get settingsAudioPassthroughOutputIec =>
      'Lietotnes pakotājs (AudioTrack IEC)';

  @override
  String get settingsAudioPassthroughOutputIecLabel => 'Lietotne (IEC)';

  @override
  String get settingsAudioPassthroughOutputIecTrueHd =>
      'Lietotnes pakotājs tikai TrueHD';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdLabel =>
      'Lietotne (tikai TrueHD)';

  @override
  String get settingsAudioPassthroughOutputPlatformHint =>
      'Darbojas ar lielāko daļu televizoru un resīveru. Sāciet ar šo.';

  @override
  String get settingsAudioPassthroughOutputIecHint =>
      'Izmēģiniet šo, ja ar iestatījumu „Automātiski“ tiešajai caurlaidei nav skaņas vai rodas traucējumi.';

  @override
  String get settingsAudioPassthroughOutputIecTrueHdHint =>
      'Izmēģiniet šo, ja ar iestatījumu „Automātiski“ TrueHD tiek atskaņots bez Atmos, bet ar lietotnes pakotāju citi formāti nesāk atskaņošanu.';

  @override
  String get settingsAudioPassthroughFallback =>
      'Dekodēt tiešo caurlaidi bez skaņas';

  @override
  String get settingsAudioPassthroughFallbackDescription =>
      'Ja izvade nevar atskaņot tiešās caurlaides celiņu un nav skaņas, tas tā vietā tiks dekodēts šajā ierīcē.';

  @override
  String get settingsDownmixToStereoDescription =>
      'Apvienot visu atkodēto audio divos kanālos.';

  @override
  String get settingsAudioEac3IncludesAtmos =>
      'Pārraidīt E-AC-3 kā bitu plūsmu, tostarp Dolby Atmos (JOC).';

  @override
  String get settingsAudioDtsHdIncludesDtsX =>
      'Pārraidīt DTS-HD kā bitu plūsmu, tostarp DTS:X.';

  @override
  String get settingsAudioTrueHdIncludesAtmos =>
      'Pārraidīt TrueHD kā bitu plūsmu, tostarp Dolby Atmos.';

  @override
  String get settingsAudioTrueHdPassthrough => 'TrueHD caurlaide';

  @override
  String get settingsDetectedAudioCapabilities => 'Atklātas audio iespējas';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'Vēl nav pieejams izpildlaika iespēju momentuzņēmums.';

  @override
  String get settingsAudioRouteLabel => 'Maršruts';

  @override
  String get settingsAudioDecodeLabel => 'Atšifrēt';

  @override
  String get settingsAudioPassthroughLabel => 'Caurlaide';

  @override
  String get settingsAudioHdRoute => 'HD audio maršruts';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'Skaļrunis';

  @override
  String get settingsAudioRouteHeadphones => 'Austiņas';

  @override
  String settingsAudioPcmChannels(int count) {
    return '$count kan. PCM';
  }

  @override
  String get nightMode => 'Nakts režīms';

  @override
  String get compressDynamicRange => 'Saspiest dinamisko diapazonu';

  @override
  String get advancedMpv => 'Uzlabots mpv';

  @override
  String get enableCustomMpvConf => 'Iespējot pielāgoto mpv.conf';

  @override
  String get applyMpvConfBeforePlayback =>
      'Pirms atskaņošanas sākuma lietojiet lietotāja norādītu mpv.conf';

  @override
  String get unsafeAdvancedMpvOptions => 'Nedrošas papildu mpv opcijas';

  @override
  String get unsafeMpvOptionsDescription =>
      'Atļaut plašāku mpv opciju kopu. Var traucēt atskaņošanas darbību.';

  @override
  String get hardwareDecoding => 'Aparatūras dekodēšana';

  @override
  String get hardwareDecodingSubtitle =>
      'Var uzlabot veiktspēju, taču dažās ierīcēs var rasties atskaņošanas problēmas.';

  @override
  String get nextUpAndQueuing => 'Nākamais augšā un rindā';

  @override
  String get nextUpDisplay => 'Nākamais displejs';

  @override
  String get extended => 'Pagarināts';

  @override
  String get minimal => 'Minimāli';

  @override
  String get nextUpTimeout => 'Nākamais Up Timeout';

  @override
  String secondsValue(int value) {
    return '$value s';
  }

  @override
  String get mediaQueuing => 'Multivides rinda';

  @override
  String get autoQueueNextEpisodes => 'Automātiski iestatīt nākamās sērijas';

  @override
  String get stillWatchingPrompt => 'Joprojām skatos uzvedni';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return 'Pēc $episodes epizodēm / ${hours}h';
  }

  @override
  String get resumeAndSkip => 'Atsākt un izlaist';

  @override
  String get resumeRewind => 'Atsākt attīšanu';

  @override
  String get unpauseRewind => 'Attīt atpakaļ';

  @override
  String get fiveSeconds => '5 sekundes';

  @override
  String get tenSeconds => '10 sekundes';

  @override
  String get fifteenSeconds => '15 sekundes';

  @override
  String get thirtySeconds => '30 sekundes';

  @override
  String get skipBackLength => 'Izlaist atpakaļ garumu';

  @override
  String get skipForwardLength => 'Izlaist garumu uz priekšu';

  @override
  String get customMpvConfPath => 'Pielāgots mpv.conf ceļš';

  @override
  String get notSetMpvConf =>
      'Nav iestatīts. Moonfin izmēģinās noklusējuma mpv.conf lietotņu/datu mapēs.';

  @override
  String get selectMpvConf => 'Atlasiet mpv.conf';

  @override
  String get pathToMpvConf => '/path/to/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'Stila iestatījumi (izmērs, krāsa, nobīde) attiecas uz teksta subtitriem (SRT, VTT, TTML). ASS/SSA subtitriem tiek izmantots savs iegultais stils, ja vien nav izslēgta ASS/SSA tiešā atskaņošana. Bitkartes subtitrus (PGS, DVB, VobSub) nevar pārveidot.';

  @override
  String get defaultSubtitleLanguage => 'Noklusējuma subtitru valoda';

  @override
  String get subtitleDownloadLanguages => 'Subtitru lejupielādes valodas';

  @override
  String get subtitleDownloadLanguagesDescription =>
      'Valodas, ko meklēt, lejupielādējot subtitrus (līdz 5). „Automātiski“ meklē vienu valodu pēc jūsu noklusējuma subtitru valodas vai video.';

  @override
  String get preferredSecondarySubtitleLanguage =>
      'Vēlamā sekundāro subtitru valoda';

  @override
  String get secondarySubtitlesEnabledSubtitle =>
      'Vienlaikus rādīt otru subtitru celiņu. Pēc tam subtitru izvēlnē vispirms tiks prasīts primārais vai sekundārais celiņš';

  @override
  String get defaultToNoSubtitles => 'Pēc noklusējuma nav subtitru';

  @override
  String get turnOffSubtitlesByDefault =>
      'Pēc noklusējuma izslēdziet subtitrus';

  @override
  String get subtitleSize => 'Subtitru lielums';

  @override
  String get primarySubtitleSlot => 'Primārais celiņš';

  @override
  String get secondarySubtitleSlot => 'Sekundārais celiņš';

  @override
  String get secondarySubtitleTrack => 'Sekundārie subtitri';

  @override
  String get secondaryDelayAdjustment => 'Sekundārās aizkaves pielāgošana';

  @override
  String decreaseValue(String setting) {
    return 'Samazināt: $setting';
  }

  @override
  String increaseValue(String setting) {
    return 'Palielināt: $setting';
  }

  @override
  String get textFillColor => 'Teksta aizpildījuma krāsa';

  @override
  String get backgroundColor => 'Fona krāsa';

  @override
  String get textStrokeColor => 'Teksta gājiena krāsa';

  @override
  String get subtitleCustomization => 'Subtitru pielāgošana';

  @override
  String get subtitleCustomizationDescription => 'Pielāgojiet subtitru izskatu';

  @override
  String get subtitleMode => 'Subtitru režīms';

  @override
  String get subtitleModeFlagged => 'Atzīmētie';

  @override
  String get subtitleModeAlways => 'Vienmēr';

  @override
  String get subtitleModeForeign => 'Svešvaloda';

  @override
  String get subtitleModeForced => 'Piespiedu';

  @override
  String get subtitleModeFlaggedDescription =>
      'Atskaņo celiņus, kas multivides faila metadatos atzīmēti kā „default“ vai „forced“.';

  @override
  String get subtitleModeAlwaysDescription =>
      'Automātiski ielādē un rāda subtitrus katru reizi, kad sākas video.';

  @override
  String get subtitleModeForeignDescription =>
      'Automātiski ieslēdz subtitrus, ja noklusējuma audio celiņš ir svešvalodā.';

  @override
  String get subtitleModeForcedDescription =>
      'Ielādē tikai subtitrus, kas nepārprotami atzīmēti ar „forced“ metadatu karodziņu.';

  @override
  String get subtitleModeNoneDescription =>
      'Pilnībā atspējo automātisku subtitru ielādi.';

  @override
  String get fallbackSubtitleLanguage => 'Rezerves subtitru valoda';

  @override
  String get subtitleStream => 'Subtitru straume';

  @override
  String get subtitlePreviewText => 'Ātrā brūnā lapsa lec pāri slinkajam sunim';

  @override
  String get verticalOffset => 'Vertikālā nobīde';

  @override
  String get pgsDirectPlay => 'PGS tiešā spēle';

  @override
  String get directPlayPgsSubtitles => 'Tiešā atskaņošana PGS subtitriem';

  @override
  String get assSsaDirectPlay => 'ASS/SSA tiešā atskaņošana';

  @override
  String get directPlayAssSsaSubtitles =>
      'Tiešā atskaņošana ASS/SSA subtitriem';

  @override
  String get white => 'Balts';

  @override
  String get black => 'Melns';

  @override
  String get yellow => 'Dzeltens';

  @override
  String get green => 'Zaļš';

  @override
  String get cyan => 'Ciāna';

  @override
  String get red => 'Sarkans';

  @override
  String get transparent => 'Caurspīdīgs';

  @override
  String get semiTransparentBlack => 'Daļēji caurspīdīgs melns';

  @override
  String get semiTransparentWhite => 'Puscaurspīdīgi balts';

  @override
  String get lightGray => 'Gaiši pelēks';

  @override
  String get darkGray => 'Tumši pelēks';

  @override
  String get blue => 'Zils';

  @override
  String get magenta => 'Madženta';

  @override
  String get global => 'Globāli';

  @override
  String get desktop => 'Darbvirsma';

  @override
  String get mobile => 'Mobilais';

  @override
  String get tv => 'TV';

  @override
  String loadedProfileSettings(String profile) {
    return 'Ielādēti $profile profila iestatījumi.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return 'Neizdevās ielādēt $profile profila iestatījumus.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'Vietējie iestatījumi sinhronizēti ar $profile profilu.';
  }

  @override
  String get syncing => 'Sinhronizē...';

  @override
  String resetProfileTitle(String profile) {
    return 'Atiestatīt profilu $profile?';
  }

  @override
  String resetProfileDescription(String profile) {
    return 'Tas izdzēsīs profilu $profile no servera un atiestatīs visus sinhronizētos iestatījumus šajā ierīcē uz noklusējuma vērtībām.';
  }

  @override
  String get resetGlobalProfileDescription =>
      'Tas izdzēsīs visus saglabātos profilus no servera un atiestatīs visus sinhronizētos iestatījumus šajā ierīcē uz noklusējuma vērtībām.';

  @override
  String profileReset(String profile) {
    return 'Profils $profile atiestatīts uz noklusējuma vērtībām.';
  }

  @override
  String get resetRatingsTitle => 'Atiestatīt vērtējumus?';

  @override
  String get resetRatingsDescription =>
      'Tas atiestatīs visus vērtējumu iestatījumus uz noklusējuma vērtībām, tostarp to, kuri avoti tiek rādīti un kādā secībā.';

  @override
  String get ratingsReset => 'Vērtējumi atiestatīti uz noklusējuma vērtībām.';

  @override
  String failedToResetProfile(String profile) {
    return 'Neizdevās atiestatīt profilu $profile.';
  }

  @override
  String get profileSyncHidden => 'Profila sinhronizācija ir paslēpta';

  @override
  String get enablePluginSyncDescription =>
      'Iespējojiet servera spraudņa sinhronizāciju spraudņa iestatījumos, lai šeit rādītu profila vadīklas.';

  @override
  String get quality => 'Kvalitāte';

  @override
  String get defaultDownloadQuality => 'Noklusējuma lejupielādes kvalitāte';

  @override
  String get network => 'Tīkls';

  @override
  String get wifiOnlyDownloads => 'Tikai WiFi lejupielādes';

  @override
  String get tvOfflineDownloads => 'Iespējot bezsaistes lejupielādes';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Rādīt lejupielādes darbības vienumu lapās';

  @override
  String get reportDownloadsActivity => 'Rādīt lejupielādes serverī';

  @override
  String get reportDownloadsActivitySubtitle =>
      'Ļaut servera administratoram redzēt jūsu pārkodētās lejupielādes vadības panelī';

  @override
  String get onlyDownloadOnWifi =>
      'Lejupielādējiet tikai tad, kad ir izveidots savienojums ar WiFi';

  @override
  String get storage => 'Uzglabāšana';

  @override
  String get storageUsed => 'Uzglabāšana Lietota';

  @override
  String get manage => 'Pārvaldīt';

  @override
  String get calculating => 'Notiek aprēķināšana...';

  @override
  String get downloadLocation => 'Lejupielādes atrašanās vieta';

  @override
  String get defaultLabel => 'Noklusējums';

  @override
  String get sdCard => 'SD karte';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android ļauj lietotnei Moonfin rakstīt tikai tai piederošajās mapēs, un šai ierīcei nav noņemamās krātuves. Lai lejupielādes būtu pieejamas arī citām lietotnēm, ieslēdziet augstāk esošo iestatījumu „Saglabāt mapē Lejupielādes“.';

  @override
  String get saveToDownloadsFolder => 'Saglabāt mapē Lejupielādes';

  @override
  String get downloadsVisibleToOtherApps =>
      'Lejupielādes/Moonfin — redzams citām lietotnēm';

  @override
  String get dangerZone => 'Bīstamā zona';

  @override
  String get clearAllDownloads => 'Notīrīt visas lejupielādes';

  @override
  String get original => 'Oriģināls';

  @override
  String get changeDownloadLocation => 'Mainiet lejupielādes vietu';

  @override
  String get changeDownloadLocationDescription =>
      'Jaunās lejupielādes tiks saglabātas atlasītajā mapē. Esošās lejupielādes paliks to pašreizējā atrašanās vietā, un tās var pārvaldīt krātuves iestatījumos.';

  @override
  String get confirm => 'Apstiprināt';

  @override
  String get cannotWriteToFolder =>
      'Nevar rakstīt atlasītajā mapē. Lūdzu, izvēlieties citu atrašanās vietu vai piešķiriet krātuves atļaujas.';

  @override
  String get saveToDownloadsFolderQuestion => 'Vai saglabāt mapē Lejupielādes?';

  @override
  String get saveToDownloadsFolderDescription =>
      'Lejupielādētie multivide tiks saglabāti jūsu ierīces mapē Lejupielādes/Moonfin. Šie faili būs redzami citām lietotnēm, piemēram, jūsu galerijai vai mūzikas atskaņotājam.\n\nEsošās lejupielādes paliks to pašreizējā atrašanās vietā.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Pārkodēšana: atlikušais laiks nav pieejams';

  @override
  String get enable => 'Iespējot';

  @override
  String get clearAllDownloadsWarning =>
      'Tādējādi tiks dzēsti visi lejupielādētie multivides līdzekļi, un darbību nevarēs atsaukt.';

  @override
  String get clearAll => 'Notīrīt visu';

  @override
  String get navigationStyle => 'Navigācijas stils';

  @override
  String get topBar => 'Augšējā josla';

  @override
  String get leftSidebar => 'Kreisā sānjosla';

  @override
  String get showShuffleButton => 'Rādīt jaukšanas pogu';

  @override
  String get showGenresButton => 'Poga Rādīt žanrus';

  @override
  String get showFavoritesButton => 'Rādīt pogu Izlase';

  @override
  String get showLiveTvButton => 'Rādīt tiešraides TV pogu';

  @override
  String get showDownloadsButton => 'Rādīt lejupielāžu pogu';

  @override
  String get showLibrariesInButton => 'Rādīt bibliotēkas rīkjoslā';

  @override
  String get showLibrariesIndividually => 'Rādīt bibliotēkas atsevišķi';

  @override
  String get showLibrariesIndividuallySubtitle =>
      'Rādīt katru bibliotēku kā atsevišķu pogu navigācijas joslā, nevis bibliotēku izvēlnē';

  @override
  String get navbarAlwaysExpanded =>
      'Vienmēr rādīt navigācijas joslas nosaukumus';

  @override
  String get showSeerrButton => 'Rādīt Seerr pogu';

  @override
  String get navbarOpacity => 'Navigācijas joslas necaurredzamība';

  @override
  String get navbarColor => 'Navigbar Krāsa';

  @override
  String get mediaBarOverlayColor => 'Pārklājuma krāsa';

  @override
  String get mediaBarOverlayOpacity => 'Pārklājuma necaurspīdīgums';

  @override
  String get gray => 'Pelēks';

  @override
  String get darkBlue => 'Tumši zils';

  @override
  String get purple => 'Violeta';

  @override
  String get teal => 'Zilganzaļa';

  @override
  String get navy => 'Tumši zila';

  @override
  String get charcoal => 'Ogles';

  @override
  String get brown => 'Brūns';

  @override
  String get darkRed => 'Tumši Sarkans';

  @override
  String get darkGreen => 'Tumši zaļš';

  @override
  String get slate => 'Šīferis';

  @override
  String get indigo => 'Indigo';

  @override
  String get libraryDisplay => 'Bibliotēkas displejs';

  @override
  String get posterLabel => 'Plakāts';

  @override
  String get thumbnailLabel => 'Sīktēls';

  @override
  String get bannerLabel => 'Reklāmkarogs';

  @override
  String get overridePerLibrarySettings =>
      'Ignorēt katras bibliotēkas iestatījumus';

  @override
  String get applyImageTypeToAllLibraries =>
      'Lietojiet attēla veidu visām bibliotēkām';

  @override
  String get multiServerLibraries => 'Vairāku serveru bibliotēkas';

  @override
  String get showLibrariesFromAllServers =>
      'Rādīt bibliotēkas no visiem pievienotajiem serveriem';

  @override
  String get mergeLibrariesByType => 'Apvienot filmu un seriālu bibliotēkas';

  @override
  String get mergeLibrariesByTypeDescription =>
      'Ja ir ieslēgtas vairāku serveru bibliotēkas, visiem serveriem tiek rādīta viena bibliotēka „Filmas“ un viena bibliotēka „Seriāli“. Ja kāds vienums ir vairākos serveros, tas sarakstā tiek parādīts vienreiz.';

  @override
  String mergedServerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count serveros',
      one: '$count serverī',
      zero: '$count serveros',
    );
    return '$_temp0';
  }

  @override
  String mergedCopiesNotChanged(String servers) {
    return 'Nav mainīts serveros: $servers';
  }

  @override
  String get recentlyAddedAndReleased => 'Nesen pievienotie un izlaistie';

  @override
  String get hideWatchedInRecentRows => 'Slēpt skatītos';

  @override
  String get hideWatchedInRecentRowsDescription =>
      'Slēpt skatīto saturu sākuma ekrāna rindās „Nesen pievienotie“ un „Nesen izlaistie“.';

  @override
  String get mergeRecentRowsByType => 'Apvienot nesenās rindas pēc veida';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Apvienot viena veida atsevišķās bibliotēkas sākuma ekrāna rindās „Nesen pievienots“ un „Nesen izlaists“.';

  @override
  String get libraryView => 'Bibliotēkas skats';

  @override
  String get libraryStyle => 'Video bibliotēkas stils';

  @override
  String get libraryStyleDescription =>
      '„Klasiskais“ ir sākotnējā galvene ar ikonu pogām. „Modernais“ vienā joslā izvieto meklēšanu un kārtošanas, grupēšanas un filtrēšanas pogas ar nosaukumiem. „Piespraustais“ pārvieto vadīklas un burtus uz sānu paneli.';

  @override
  String get libraryStyleDescriptionPhone =>
      '„Klasiskais“ ir sākotnējā galvene ar ikonu pogām. „Modernais“ zem meklēšanas pievieno kārtošanas, grupēšanas un filtrēšanas birkas ar nosaukumiem. „Piespraustais“ izvieto vadīklas joslā ekrāna apakšā.';

  @override
  String get libraryStyleClassic => 'Klasiskais';

  @override
  String get libraryStyleModern => 'Modernais';

  @override
  String get libraryStyleDocked => 'Piesaistīta';

  @override
  String get bookLibraryStyle => 'Grāmatu bibliotēkas stils';

  @override
  String get bookLibraryStyleDescription =>
      'Klasiskais ir sākotnējie plaukti zem izceltā darba. Lasītava lielās kartītēs izvirza priekšplānā to, ko pašlaik lasāt. Grāmatnīca ļauj pārlūkot visu bibliotēku režģī.';

  @override
  String get bookLibraryStyleClassic => 'Klasiskais';

  @override
  String get bookLibraryStyleReadingRoom => 'Lasītava';

  @override
  String get bookLibraryStyleBookstore => 'Grāmatnīca';

  @override
  String get musicLibraryStyle => 'Mūzikas bibliotēkas stils';

  @override
  String get musicLibraryStyleDescription =>
      'Klasiskais ir sākotnējās rindas zem kartītes „Atgriezties“. Ātrā piekļuve sākas ar jūsu neseno albumu un atskaņošanas sarakstu režģi. Ieskaujošais izvirza priekšplānā albumu, kuru klausāties.';

  @override
  String get musicLibraryStyleClassic => 'Klasiskais';

  @override
  String get musicLibraryStyleQuickAccess => 'Ātrā piekļuve';

  @override
  String get musicLibraryStyleImmersive => 'Ieskaujošs';

  @override
  String get jumpBackIn => 'Turpināt klausīties';

  @override
  String get yourPlaylists => 'Jūsu atskaņošanas saraksti';

  @override
  String get fromThisAlbum => 'No šī albuma';

  @override
  String get searchMusic => 'Meklēt mūziku';

  @override
  String bookSeriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sērijas',
      one: '$count sērija',
      zero: '$count sēriju',
    );
    return '$_temp0';
  }

  @override
  String bookInProgressCount(int count) {
    return 'Procesā: $count';
  }

  @override
  String bookBrowseAllTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pārlūkot visus $count nosaukumus',
      one: 'Pārlūkot visus $count nosaukumu',
      zero: 'Pārlūkot visus $count nosaukumus',
    );
    return '$_temp0';
  }

  @override
  String get searchBooks => 'Meklēt grāmatas';

  @override
  String get libraryShowLabel => 'Rādīt';

  @override
  String get libraryAToZ => 'A–Z';

  @override
  String get libraryJumpToLetter => 'Pāriet uz burtu';

  @override
  String get groupItemsIntoCollections => 'Grupēt vienumus kolekcijās';

  @override
  String get hideCollectionAssociatedItems =>
      'Pārlūkojot bibliotēkas, slēpt ar kolekcijām saistītos bibliotēkas vienumus';

  @override
  String get groupItemsIntoCollectionsDialogTitle =>
      'Paziņojums par bibliotēkas grupēšanu';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'Lai izmantotu šo iestatījumu, savā Jellyfin vai Emby serverī bibliotēkas attēlošanas iestatījumos iespējojiet bibliotēkas opciju „Grupēt filmas kolekcijās“ un/vai „Grupēt seriālus kolekcijās“.';

  @override
  String get libraryVisibility => 'Bibliotēkas redzamība';

  @override
  String get libraryVisibilityDescription =>
      'Pārslēgt mājas lapas redzamību katrai bibliotēkai. Restartējiet Moonfin, lai izmaiņas stātos spēkā.';

  @override
  String get showInNavigation => 'Rādīt navigācijā';

  @override
  String get showInLatestMedia => 'Rādīt jaunākajos medijos';

  @override
  String get libraryOrder => 'Bibliotēku secība';

  @override
  String get libraryOrderSubtitle => 'Izvēlieties savu bibliotēku secību';

  @override
  String get libraryOrderDescription =>
      'Jūsu bibliotēkas šādā secībā tiek rādītas sadaļā „Mana multivide“, nesen pievienoto vienumu rindās un navigācijas joslā. Secība tiek saglabāta jūsu servera kontā, tāpēc to izmantos arī citas lietotnes, kurās pierakstīsieties.';

  @override
  String get libraryOrderTvHint =>
      'Nospiediet pa kreisi vai pa labi, lai pārvietotu iezīmēto bibliotēku.';

  @override
  String get libraryOrderSaveFailed => 'Neizdevās saglabāt bibliotēku secību';

  @override
  String get sourceLibraries => 'Avotu bibliotēkas';

  @override
  String get sourceCollections => 'Avotu kolekcijas';

  @override
  String get excludedGenres => 'Izslēgtie žanri';

  @override
  String get selectAll => 'Atlasiet visu';

  @override
  String itemsSelected(int count) {
    return '$count atlasīts';
  }

  @override
  String get mediaBar => 'Multivides josla';

  @override
  String get mediaSources => 'Multivides avoti';

  @override
  String get behavior => 'Uzvedība';

  @override
  String get seconds => 'sekundes';

  @override
  String get mediaBarMode => 'Multivides joslas stils';

  @override
  String get mediaBarModeDescription =>
      'Izvēlieties starp dažādiem multivides joslas stiliem vai izslēdziet multivides joslu';

  @override
  String get peekHomeRows => 'Daļēji rādīt sākuma rindas';

  @override
  String get peekHomeRowsDescription =>
      'Rādīt pirmās rindas augšējo pusi gar mediju joslas apakšmalu';

  @override
  String get mediaBarModeMoonfin => 'Moonfin';

  @override
  String get mediaBarModeMakd => 'MakD';

  @override
  String get mediaBarModeOff => 'Izslēgts';

  @override
  String get mediaBarModeBookshelf => 'Grāmatplaukts';

  @override
  String get mediaBarModeGallery => 'Galerija';

  @override
  String get mediaBarModeBanner => 'Reklāmkarogs';

  @override
  String get mediaBarModeAya => 'Aya';

  @override
  String get enableMediaBar => 'Iespējot multivides joslu';

  @override
  String get showFeaturedContentSlideshow =>
      'Rādīt piedāvātā satura slaidrādi sākumlapā';

  @override
  String get contentType => 'Satura veids';

  @override
  String get mediaBarSourceType => 'Avots';

  @override
  String get mediaBarSourceRandom => 'Nejauša izvēle';

  @override
  String get mediaBarSortOrder => 'Kārtošanas secība';

  @override
  String get mediaBarSortOrderDescription =>
      'Secība, kādā tiek rādīti izvēlētie multivides joslas slaidi';

  @override
  String get mediaBarSortDefault => 'Avota noklusējums';

  @override
  String get mediaBarSortRandom => 'Nejauša izvēle';

  @override
  String get mediaBarSortDateAddedNewest =>
      'Pievienošanas datums (jaunākie vispirms)';

  @override
  String get mediaBarSortDateAddedOldest =>
      'Pievienošanas datums (vecākie vispirms)';

  @override
  String get mediaBarSortReleaseDateNewest =>
      'Izdošanas datums (jaunākie sākumā)';

  @override
  String get mediaBarSortReleaseDateOldest =>
      'Izdošanas datums (vecākie sākumā)';

  @override
  String get mediaBarNewReleaseBanner => 'Jaunā satura baneris';

  @override
  String get mediaBarNewReleaseDaysDescription =>
      'Cik ilgi pēc sērijas iznākšanas tā vēl tiek uzskatīta par jaunu.';

  @override
  String get mediaBarNewSeries => 'Jauns seriāls';

  @override
  String get mediaBarNewSeason => 'Jauna sezona';

  @override
  String get mediaBarNewEpisode => 'Jauna sērija';

  @override
  String get mediaBarNewEpisodes => 'Jaunas sērijas';

  @override
  String get mediaBarNewMovie => 'Jauna filma';

  @override
  String get mediaBarNewReleasesSection => 'Jaunie izlaidumi';

  @override
  String get mediaBarSourceNewReleasesAll => 'Jaunie izlaidumi';

  @override
  String get mediaBarNewReleaseBannerAllDescription =>
      'Atzīmēt jaunus seriālus, sezonas, sērijas un filmas.';

  @override
  String get mediaBarNewReleaseKinds => 'Atzīmes';

  @override
  String get mediaBarNewEpisodeDays => 'Jaunas sērijas periods';

  @override
  String get mediaBarNewMovieDays => 'Jaunas filmas periods';

  @override
  String get mediaBarNewMovieDaysDescription =>
      'Cik ilgi filma pēc iznākšanas tiek uzskatīta par jaunu. Kinoteātru filmas serveros bieži nonāk kādu laiku pēc pirmizrādes, tāpēc iestatiet ilgāku periodu nekā sērijām.';

  @override
  String get mediaBarNewMovieDetail => 'Rādīt saukli';

  @override
  String get mediaBarNewMovieDetailDescription =>
      'Zem atzīmes „Jauna filma“ rādīt filmas saukli. Ja tāda nav, atzīme tiek rādīta viena.';

  @override
  String get mediaBarFollowedFirst => 'Vispirms seriāli, kuriem sekojat';

  @override
  String get mediaBarFollowedFirstDescription =>
      'Vispirms tiek rādīti seriāli, kurus esat sākuši skatīties vai pievienojuši izlasei.';

  @override
  String get moviesAndTvShows => 'Filmas un TV šovi';

  @override
  String get moviesOnly => 'Tikai filmas';

  @override
  String get tvShowsOnly => 'Tikai TV pārraides';

  @override
  String get itemCount => 'Preču skaits';

  @override
  String get noneSelected => 'Nav atlasīts neviens';

  @override
  String get noneExcluded => 'Neviens nav izslēgts';

  @override
  String get autoAdvance => 'Automātiskā pāreja';

  @override
  String get autoAdvanceSlides => 'Automātiski pāriet uz nākamo slaidu';

  @override
  String get autoAdvanceInterval => 'Automātiskās pārejas intervāls';

  @override
  String get trailerPreview => 'Reklāmkadru priekšskatījums';

  @override
  String get autoPlayTrailers =>
      'Automātiski atskaņojiet reklāmkadrus multivides joslā pēc 3 sekundēm';

  @override
  String get trailerAudio => 'Treilera audio';

  @override
  String get enableTrailerAudio => 'Iespējot treileru audio multivides joslā';

  @override
  String get trailerVolume => 'Treileru skaļums';

  @override
  String get trailerVolumeDescription =>
      'Cik skaļi tiek atskaņoti multivides joslas treileri';

  @override
  String get trailerCaptions => 'Treileru subtitri';

  @override
  String get trailerCaptionsDescription => 'Rādīt subtitrus YouTube treileros';

  @override
  String get episodePreview => 'Sērijas priekšskatījums';

  @override
  String get mediaPreview => 'Multivides priekšskatījums';

  @override
  String get episodePreviewDescription =>
      'Atskaņojiet 30 sekunžu iekļautu priekšskatījumu fokusētās, kursoru novietotās vai ilgi nospiestās kartēs';

  @override
  String get mediaPreviewDescription =>
      'Atskaņojiet 30 sekunžu iekļauto priekšskatījumu fokusētās, kursoru novietotās vai ilgi nospiestās kartēs';

  @override
  String get previewAudio => 'Audio priekšskatījums';

  @override
  String get enablePreviewAudio =>
      'Iespējot audio reklāmkadru un sēriju priekšskatījumiem';

  @override
  String get previewVolume => 'Priekšskatījuma skaļums';

  @override
  String get previewVolumeDescription =>
      'Cik skaļi tiek atskaņoti multivides priekšskatījumi kartītēs';

  @override
  String get latestMedia => 'Jaunākie mediji';

  @override
  String get recentlyReleased => 'Nesen Izlaists';

  @override
  String get recentlyReleasedSeriesType => 'Nesen iznākušo seriālu kārtošana';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Kārtot sākuma rindas „Nesen iznākušie seriāli“ pēc seriāla, jaunākās sezonas vai jaunākās sērijas pārraides datuma';

  @override
  String get myMedia => 'Mani mediji';

  @override
  String get myMediaSmall => 'Mani multivide (mazi)';

  @override
  String get continueWatching => 'Turpināt skatīties';

  @override
  String get resumeAudio => 'Atsākt audio';

  @override
  String get resumeBooks => 'Atsākt grāmatas';

  @override
  String get activeRecordings => 'Aktīvie ieraksti';

  @override
  String get playlists => 'Atskaņošanas saraksti';

  @override
  String get liveTV => 'TV tiešraide';

  @override
  String get favoriteChannels => 'Izlases kanāli';

  @override
  String get resetToDefaults => 'Atiestatīt uz noklusējuma iestatījumiem';

  @override
  String get homeRowPosterSize => 'Sākuma rindas plakāta izmērs';

  @override
  String get configureImageTypeForEachRow =>
      'Konfigurējiet attēla veidu katrai iespējotajai sākuma rindai';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'Apvienojiet Turpināt skatīšanos un Tālāk';

  @override
  String get combineBothRows => 'Apvienojiet abas rindas vienā sākuma sadaļā';

  @override
  String get continueWatchingDefaultAction => 'Noklusējuma darbība';

  @override
  String get continueWatchingDefaultActionDescription =>
      'Darbība, atlasot vienumu sadaļā „Turpināt skatīties“ vai „Nākamais“';

  @override
  String get goToDetailsScreen => 'Skatīt informāciju';

  @override
  String get playImmediately => 'Atskaņot uzreiz';

  @override
  String get nextUpMaxDays => 'Maks. dienu skaits rindā „Nākamais“';

  @override
  String get nextUpMaxDaysDescription =>
      'Cik ilgi seriāls paliek sadaļā „Nākamais“ pēc tam, kad to pēdējo reizi skatījāties';

  @override
  String daysValue(int days) {
    return '$days dienas';
  }

  @override
  String get fullScreenRows => 'Izvērstas sākuma ekrāna rindas';

  @override
  String get fullScreenRowsDescription =>
      'Rādīt tikai vienu sākuma ekrāna rindu';

  @override
  String get homeRowsPadding => 'Rindu atstarpes';

  @override
  String get homeRowsPaddingDescription =>
      'Pielāgot atstarpes starp sākuma ekrāna rindām';

  @override
  String get homeRowsPaddingClassic => 'Klasisko rindu atstarpes';

  @override
  String get homeRowsPaddingModern => 'Moderno rindu atstarpes';

  @override
  String get homeRowsGenresAndStudios => 'Žanri un studijas';

  @override
  String get homeRowsExternalLists => 'Ārējie saraksti';

  @override
  String get homeRowsStreamingServices => 'Straumēšanas pakalpojumi';

  @override
  String get perRowSettings => 'Iestatījumi katrā rindā';

  @override
  String get autoLogin => 'Automātiska pieteikšanās';

  @override
  String get lastUser => 'Pēdējais lietotājs';

  @override
  String get currentUser => 'Pašreizējais lietotājs';

  @override
  String get alwaysAuthenticate => 'Vienmēr autentificēt';

  @override
  String get requirePasswordWithToken =>
      'Pieprasīt paroli pat ar saglabātu marķieri';

  @override
  String get confirmExit => 'Apstipriniet izeju';

  @override
  String get showConfirmationBeforeExiting =>
      'Rādīt apstiprinājumu pirms iziešanas';

  @override
  String get blockContentWithRatings => 'Bloķēt saturu ar šādiem vērtējumiem:';

  @override
  String get noContentRatingsFound =>
      'Šajā serverī vēl nav atrasts neviens satura vērtējums.';

  @override
  String get couldNotLoadServerRatings =>
      'Nevarēja ielādēt servera vērtējumus. Tiek rādīti tikai saglabātie vērtējumi.';

  @override
  String get couldNotRefreshRatings =>
      'Nevarēja atsvaidzināt vērtējumus no servera. Tiek rādīti saglabātie vērtējumi.';

  @override
  String get enablePinCode => 'Iespējot PIN kodu';

  @override
  String get pinSynced => 'PIN sinhronizēts';

  @override
  String get pinResetFailed =>
      'Neizdevās notīrīt PIN kodu serverī. Ja tas joprojām ir iestatīts, lūdziet servera administratoram to noņemt.';

  @override
  String get requirePinToAccess => 'Pieprasīt PIN, lai piekļūtu savam kontam';

  @override
  String get changePin => 'Mainīt PIN';

  @override
  String get setNewPinCode => 'Iestatiet jaunu PIN kodu';

  @override
  String get removePin => 'Noņemiet PIN';

  @override
  String get removePinProtection => 'Noņemiet PIN koda aizsardzību';

  @override
  String get screensaver => 'Ekrānsaudzētājs';

  @override
  String get inAppScreensaver => 'Lietotnē iebūvēts ekrānsaudzētājs';

  @override
  String get enableBuiltInScreensaver => 'Iespējojiet iebūvēto ekrānsaudzētāju';

  @override
  String get mode => 'Režīms';

  @override
  String get libraryArt => 'Bibliotēka Art';

  @override
  String get logo => 'Logotips';

  @override
  String get clock => 'Pulkstenis';

  @override
  String get timeout => 'Taimauts';

  @override
  String minutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get dimmingLevel => 'Aptumšošanas līmenis';

  @override
  String get screensaverDuringAudio => 'Rādīt mūzikas un audiogrāmatu laikā';

  @override
  String get screensaverDuringAudioDescription =>
      'Ļauj ekrānsaudzētājam ieslēgties audio atskaņošanas laikā, lai vāka attēls stundām ilgi nestāvētu ekrānā.';

  @override
  String get sleepAfterIdle => 'Ļaut TV iemigt pēc';

  @override
  String get sleepAfterIdleDescriptionAndroid =>
      'Aizvērt Moonfin pēc šāda laika bez pogas nospiešanas, lai varētu ieslēgties TV ekrānsaudzētājs un miega taimeris. Viss nopauzētais vispirms tiek apturēts, saglabājot atsākšanas vietu.';

  @override
  String get sleepAfterIdleDescriptionAppleTv =>
      'Pēc šāda laika bez pogu nospiešanas ekrāns tiks nodots atpakaļ jūsu Apple TV ekrānsaudzētājam un miega režīmam. Moonfin paliks atvērts, tāpēc varēsiet turpināt tieši tur, kur pārtraucāt.';

  @override
  String get maxAgeRating => 'Maksimālais vecuma ierobežojums';

  @override
  String get any => 'Jebkurš';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'Nepieciešams vecuma ierobežojums';

  @override
  String get onlyShowRatedContent => 'Rādīt tikai novērtēto saturu';

  @override
  String get displayClockDuringScreensaver =>
      'Parādīt pulksteni ekrānsaudzētāja laikā';

  @override
  String get clockModeStatic => 'Statisks';

  @override
  String get clockModeBouncing => 'Lecošs';

  @override
  String get screensaverGeneralSettings => 'Vispārīgi iestatījumi';

  @override
  String get screensaverVisualComponents => 'Vizuālie komponenti';

  @override
  String get screensaverLibraryContent => 'Bibliotēkas saturs';

  @override
  String get screensaverBackdrop => 'Fons';

  @override
  String get screensaverBackdropBlack => 'Melns';

  @override
  String get screensaverBackdropMoonfin => 'Moonfin';

  @override
  String get screensaverBackdropCalm => 'Mierīgs';

  @override
  String get screensaverBackdropNeonPulse => 'Neona pulss';

  @override
  String get screensaverBackdropAurora => 'Ziemeļblāzma';

  @override
  String get screensaverAdditionalComponent => 'Papildu komponents';

  @override
  String get screensaverComponentMoonfinLogo => 'Moonfin logotips';

  @override
  String get screensaverComponentRunner => 'Skrējējs';

  @override
  String get screensaverComponentMovement => 'Komponenta kustība';

  @override
  String get screensaverComponentPosition => 'Komponenta pozīcija';

  @override
  String get screensaverComponentSize => 'Komponenta izmērs';

  @override
  String get screensaverSourceLibrariesDefault => 'Visas (noklusējums)';

  @override
  String get rottenTomatoesCritics => 'Sapuvuši tomāti (kritiķi)';

  @override
  String get rottenTomatoesAudience => 'Rotten Tomatoes (auditorija)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'Metakritisks';

  @override
  String get metacriticUser => 'Metacritic (lietotājs)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'Pastkastīte';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'AniList';

  @override
  String get communityRating => 'Kopienas vērtējums';

  @override
  String get ratings => 'Vērtējumi';

  @override
  String get additionalRatings => 'Papildu vērtējumi';

  @override
  String get mdblistWatchingNow => 'Skatās MDBList';

  @override
  String watchingNowWatchersCount(int count) {
    return '$count skatās';
  }

  @override
  String watchingNowLiveSummary(String users, String movies, String shows) {
    return '$users tagad skatās · $movies filmas · $shows seriāli';
  }

  @override
  String watchingNowLiveSummaryToday(
    String users,
    String movies,
    String shows,
  ) {
    return '$users šodien skatījās · $movies filmas · $shows seriāli';
  }

  @override
  String get showMdbListAndTmdbRatings => 'Rādīt MDBList un TMDB vērtējumus';

  @override
  String get ratingLabels => 'Vērtējuma etiķetes';

  @override
  String get showLabelsNextToIcons => 'Rādīt iezīmes blakus vērtējuma ikonām';

  @override
  String get ratingBadges => 'Vērtējuma nozīmītes';

  @override
  String get showDecorativeBadges =>
      'Parādiet dekoratīvas emblēmas aiz vērtējumiem';

  @override
  String get episodeRatings => 'Sēriju vērtējumi';

  @override
  String get showRatingsOnEpisodes => 'Rādīt vērtējumus atsevišķām sērijām';

  @override
  String get ratingSources => 'Vērtējumu avoti';

  @override
  String get ratingSourcesDescription =>
      'Iespējojiet un pārkārtojiet visā lietotnē rādītos vērtēšanas avotus';

  @override
  String get pluginDetected => 'Spraudnis konstatēts';

  @override
  String get pluginNotDetected => 'Spraudnis nav noteikts';

  @override
  String get pluginNotDetectedDescription =>
      'Servera spraudnis pašlaik nav atklāts. Vietējie iestatījumi joprojām izmanto to saglabātās vērtības vai iebūvētos noklusējuma iestatījumus.';

  @override
  String get moonbaseAddress => 'Moonbase adrese';

  @override
  String get pluginConnected => 'Savienots';

  @override
  String pluginConnectedVersion(String version) {
    return 'Savienots, versija $version';
  }

  @override
  String get pluginSyncOn => 'Sinhronizācija ieslēgta';

  @override
  String get pluginSyncOff => 'Sinhronizācija izslēgta';

  @override
  String get syncProfileDescription =>
      'Šī ierīce sinhronizējas ar izvēlēto profilu, līdz izvēlaties citu.';

  @override
  String get profileAppliesEverywhere => 'Spēkā visur';

  @override
  String get profileOverridesGlobal => 'Aizstāj globālos iestatījumus';

  @override
  String get profileThisDevice => 'Šī ierīce';

  @override
  String get profileLoad => 'Ielādēt';

  @override
  String get profileLoadSubtitle => 'No servera uz šo ierīci';

  @override
  String get profileSaveSubtitle => 'No šīs ierīces uz serveri';

  @override
  String resetNamedProfile(String profile) {
    return 'Atiestatīt profilu „$profile“';
  }

  @override
  String get recentRequests => 'Jaunākie pieprasījumi';

  @override
  String get recentlyAdded => 'Nesen pievienots';

  @override
  String get trending => 'Tendences';

  @override
  String get popularMovies => 'Populāras filmas';

  @override
  String get movieGenres => 'Filmu žanri';

  @override
  String get upcomingMovies => 'Gaidāmās filmas';

  @override
  String get studios => 'Studijas';

  @override
  String get popularSeries => 'Populārs seriāls';

  @override
  String get seriesGenres => 'Sērijas žanri';

  @override
  String get upcomingSeries => 'Gaidāmā sērija';

  @override
  String get networks => 'Tīkli';

  @override
  String get tags => 'Tagi';

  @override
  String get genresAndTags => 'Žanri un atzīmes';

  @override
  String get seerrDiscoveryRows => 'Seerr atklāšanas rindas';

  @override
  String get seerrDiscoverSliders => 'Seerr „Atklāt“ slīdņi';

  @override
  String get yourWatchlist => 'Jūsu skatīšanās saraksts';

  @override
  String get resetRowsToDefaults =>
      'Atiestatīt rindas uz noklusējuma iestatījumiem';

  @override
  String get enableSeerr => 'Iespējot Seerr';

  @override
  String get showSeerrInNavigation =>
      'Rādīt Seerr navigācijā (nepieciešams servera spraudnis)';

  @override
  String get seerrUnavailable =>
      'Nav pieejams, jo servera spraudņa Seerr atbalsts ir atspējots.';

  @override
  String get nsfwFilter => 'NSFW filtrs';

  @override
  String get hideAdultContent =>
      'Paslēpt rezultātos pieaugušajiem paredzētu saturu';

  @override
  String get showMissingCollectionItems =>
      'Rādīt trūkstošos kolekcijas vienumus';

  @override
  String get showMissingCollectionItemsDesc =>
      'Iekļaut trūkstošos vienumus kolekciju lapās';

  @override
  String get showSeerrAvailabilityBadges => 'Rādīt Seerr pieejamības nozīmītes';

  @override
  String get showSeerrAvailabilityBadgesDescription =>
      'Rādīt Seerr statusu uz plakātiem un sezonām visā lietotnē';

  @override
  String get seerrBadgeStyle => 'Nozīmītes stils';

  @override
  String get seerrBadgeStyleDescription =>
      'Nozīmīte izvieto Seerr punktu stūrī. Baneris attēlo statusu gar plakāta augšmalu.';

  @override
  String get seerrBadgeStyleBadge => 'Nozīmīte';

  @override
  String get seerrNotificationsSection => 'Paziņojumi';

  @override
  String get seerrNotifyNewRequestsTitle =>
      'Paziņojumi par jauniem pieprasījumiem';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'Paziņot, kad kāds iesniedz pieprasījumu';

  @override
  String get seerrNotifyLibraryAddedTitle => 'Pieprasījumu jaunumi';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'Apstiprināts, noraidīts un pievienots jūsu bibliotēkai';

  @override
  String get seerrNotifyIssuesTitle => 'Problēmu jaunumi';

  @override
  String get seerrNotifyIssuesSubtitle =>
      'Jaunas problēmas, atbildes un risinājumi';

  @override
  String get seerrNotifyNewMediaTitle => 'Pievienots jauns saturs';

  @override
  String get seerrNotifyNewMediaSubtitle =>
      'Jebkas jauns, kas pievienots servera bibliotēkai';

  @override
  String get seerrTestNotification => 'Nosūtīt testa paziņojumu';

  @override
  String get seerrTestNotificationDesc =>
      'Pārbaudīt paziņojumu piegādi lietotnē un fonā';

  @override
  String seerrTestNotificationSentBody(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ierīcēm',
      one: '$countString ierīci',
      zero: '$countString ierīcēm',
    );
    return 'Izsūtīts uz $_temp0.';
  }

  @override
  String get seerrTestNotificationPushDisabled =>
      'Lietotnes paziņojums nosūtīts. Servera pašpiegādes paziņojumi nav ieslēgti.';

  @override
  String get seerrTestNotificationFailed =>
      'Neizdevās nosūtīt testa paziņojumu';

  @override
  String get seerrPushServerStatus => 'Servera pašpiegāde';

  @override
  String get seerrPushDeviceStatus => 'Ierīces pašpiegāde';

  @override
  String get seerrPushDeviceRegistered => 'Reģistrēta';

  @override
  String get seerrPushDeviceNotRegistered => 'Nav reģistrēta';

  @override
  String get notificationsTitle => 'Paziņojumi';

  @override
  String get notificationsSettingsSubtitle =>
      'Brīdinājumi no jūsu servera, klusās stundas un vēsture';

  @override
  String get notificationsSeerrLink =>
      'Izvēlieties, kurus pieprasījumu, problēmu un bibliotēkas brīdinājumus saņemt';

  @override
  String get notificationsLibrarySection => 'Bibliotēka';

  @override
  String get notificationsNewEpisodes => 'Jaunas sērijas';

  @override
  String get notificationsNewEpisodesDescription =>
      'Par filmām paziņojumi tiek sūtīti vienmēr. Seriāli, ko skatāties, ir tie, kurus esat pievienojuši izlasei vai sākuši skatīties.';

  @override
  String get notificationsNewEpisodesAll => 'Visi seriāli';

  @override
  String get notificationsNewEpisodesWatching => 'Tikai seriāli, ko skatos';

  @override
  String get notificationsRecordings => 'Ieraksti';

  @override
  String get notificationsRecordingsSubtitle =>
      'Kad jūsu ieplānotais ieraksts ir pabeigts vai neizdodas';

  @override
  String get notificationsOtherSection => 'Cits';

  @override
  String get quietHours => 'Klusās stundas';

  @override
  String get quietHoursSubtitle =>
      'Aizturēt tālruņa paziņojumus un to beigās nosūtīt vienu kopsavilkumu';

  @override
  String get quietHoursStart => 'Sākas';

  @override
  String get quietHoursEnd => 'Beidzas';

  @override
  String get notificationHistory => 'Paziņojumu vēsture';

  @override
  String notificationHistoryUnread(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString nelasīti',
      one: '$countString nelasīts',
      zero: '$countString nelasītu',
    );
    return '$_temp0';
  }

  @override
  String get notificationHistoryEmpty => 'Paziņojumu vēl nav';

  @override
  String testNotificationSent(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ierīcēm',
      one: '$countString ierīci',
      zero: '$countString ierīcēm',
    );
    return 'Nosūtīts uz $_temp0.';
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
      other: '$countString ierīces vairs nav reģistrētas un tika noņemtas.',
      one: '$countString ierīce vairs nav reģistrēta un tika noņemta.',
      zero: '$countString ierīču vairs nav reģistrētas un tika noņemtas.',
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
      other: 'Neizdevās sasniegt $countString ierīces.',
      one: 'Neizdevās sasniegt $countString ierīci.',
      zero: 'Neizdevās sasniegt $countString ierīces.',
    );
    return '$_temp0';
  }

  @override
  String get testNotificationNoDevices =>
      'Lietotnes paziņojums nosūtīts. Pašpiegādes paziņojumiem nav reģistrēta neviena ierīce.';

  @override
  String get notificationChannelGeneral => 'Vispārīgi';

  @override
  String get notificationChannelRequests => 'Jauni pieprasījumi';

  @override
  String get notificationChannelRequestUpdates => 'Pieprasījumu atjauninājumi';

  @override
  String get notificationChannelIssues => 'Problēmas';

  @override
  String get notificationChannelNewMedia => 'Jauns saturs';

  @override
  String get notificationChannelReminders => 'Atgādinājumi';

  @override
  String get notificationChannelMessages => 'Servera ziņojumi';

  @override
  String get notificationChannelWatchParty => 'Kopskatīšanās seansi';

  @override
  String get notificationChannelRecordings => 'Ieraksti';

  @override
  String loggedInAs(String username) {
    return 'Pieteicies kā: $username';
  }

  @override
  String get discoverRows => 'Seerr atklāšanas lapa';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Iespējojiet rindas, ko rādīt Seerr galvenajā lapā. Velciet, lai pārkārtotu. Pielāgotā kārtība tiek sinhronizēta ar Moonbase.';

  @override
  String get discoverRowsDescription =>
      'Iespējojiet rindas, ko rādīt Seerr galvenajā lapā. Velciet, lai pārkārtotu. Pielāgotā kārtība tiek sinhronizēta ar Moonbase.';

  @override
  String get enabled => 'Iespējots';

  @override
  String get hidden => 'Slēpts';

  @override
  String get aboutTitle => 'Par';

  @override
  String versionValue(String version) {
    return 'Versija $version';
  }

  @override
  String get openSourceLicenses => 'Atvērtā pirmkoda licences';

  @override
  String get sourceCode => 'Avota kods';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'Pārbaudiet atjauninājumus tūlīt';

  @override
  String get checksLatestDesktopRelease =>
      'Pārbauda šīs platformas jaunāko darbvirsmas versiju';

  @override
  String get youAreUpToDate => 'Jūs esat lietas kursā.';

  @override
  String get couldNotCheckForUpdates =>
      'Pašlaik nevarēja pārbaudīt atjauninājumus.';

  @override
  String get noCompatibleUpdate =>
      'Šai platformai nav atrasta saderīga atjauninājumu pakotne.';

  @override
  String get updateChecksNotSupported =>
      'Atjauninājumu pārbaudes šajā platformā netiek atbalstītas.';

  @override
  String get updateNotificationsDisabled =>
      'Atjaunināšanas paziņojumi ir atspējoti.';

  @override
  String get pleaseWaitBeforeChecking =>
      'Lūdzu, uzgaidiet pirms atkārtotas pārbaudes.';

  @override
  String get latestUpdateAlreadyShown =>
      'Pēdējais atjauninājums jau tika parādīts.';

  @override
  String get updateAvailable => 'Pieejams atjauninājums.';

  @override
  String updateAvailableVersion(String version) {
    return 'Atjauninājums pieejams: v$version';
  }

  @override
  String get updateNotifications => 'Atjaunināt paziņojumus';

  @override
  String get showWhenUpdatesAvailable => 'Rādīt, kad ir pieejami atjauninājumi';

  @override
  String updateAvailableTitle(String version) {
    return 'v$version Pieejams';
  }

  @override
  String get readReleaseNotes => 'Izlasiet izlaiduma piezīmes';

  @override
  String get downloadingUpdate => 'Notiek atjauninājuma lejupielāde...';

  @override
  String get updateDownloadFailed =>
      'Atjaunināšanas lejupielāde neizdevās. Lūdzu, mēģiniet vēlreiz.';

  @override
  String get openReleasesPage => 'Atveriet laidienu lapu';

  @override
  String get navigation => 'Navigācija';

  @override
  String get watchedIndicatorsBackdrops => 'Noskatīti rādītāji, foni';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'Fokusa krāsa, skatītie indikatori, foni';

  @override
  String get navbarStyleToolbarAppearance =>
      'Navigācijas joslas stils, rīkjoslas pogas, izskats';

  @override
  String get featuredContentAppearance => 'Piedāvātais saturs, izskats';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'Attēlu kešatmiņas ierobežojums';

  @override
  String get clearImageCache => 'Notīrīt attēlu kešatmiņu';

  @override
  String get imageCacheCleared => 'Attēlu kešatmiņa notīrīta';

  @override
  String get clear => 'Notīrīt';

  @override
  String get browse => 'Pārlūkot';

  @override
  String get noResults => 'Nav rezultātu';

  @override
  String get seerrAvailableStatus => 'Pieejams';

  @override
  String get seerrRequestedStatus => 'Pieprasīts';

  @override
  String get seerrDownloading => 'Notiek lejupielāde';

  @override
  String seerrDownloadingSize(String done, String total) {
    return 'Lejupielādē · $done / $total';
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
    return 'Lejupielādē · $percent%';
  }

  @override
  String get seerrImportingStatus => 'Importē';

  @override
  String get seerrWaitingForImport => 'Lejupielādēts, gaida importēšanu';

  @override
  String get seerrDownloadStalled => 'Apstājies';

  @override
  String get seerrDownloadFailed => 'Lejupielāde neizdevās';

  @override
  String get seerrImportBlocked => 'Importēšana bloķēta';

  @override
  String get seerrNotFoundYet => 'Vēl nav atrasts';

  @override
  String get seerrSearchingIndexers => 'Meklē indeksētājos';

  @override
  String seerrNotFoundYetSearched(String when) {
    return 'Vēl nav atrasts · meklēts $when';
  }

  @override
  String get seerrNotAvailableYet => 'Vēl nav pieejams';

  @override
  String seerrAvailableOn(String date) {
    return 'Pieejams $date';
  }

  @override
  String seerrNextEpisodeOn(String date) {
    return 'Nākamā sērija $date';
  }

  @override
  String get seerrGetDifferentRelease => 'Iegūt citu laidienu';

  @override
  String seerrGetDifferentReleaseConfirm(String service, String release) {
    return '$service noņems $release no lejupielādes klienta, bloķēs to, lai tas netiktu atkārtoti atlasīts, un meklēs citu laidienu.';
  }

  @override
  String seerrGetDifferentReleaseDone(String service) {
    return 'Noņemts. $service meklē citu laidienu.';
  }

  @override
  String get seerrGetDifferentReleaseFailed => 'Neizdevās noņemt lejupielādi';

  @override
  String itemsCount(int count) {
    return '$count Vienumi';
  }

  @override
  String get seerrSettings => 'Seerr iestatījumi';

  @override
  String get requestMore => 'Pieprasīt vairāk';

  @override
  String get requestMore4k => 'Pieprasīt vēl 4K kvalitātē';

  @override
  String get request => 'Pieprasīt';

  @override
  String get request4k => 'Pieprasīt 4K';

  @override
  String get requested4k => 'Pieprasīts 4K';

  @override
  String get cancelRequest => 'Atcelt pieprasījumu';

  @override
  String get cancelRequest4k => 'Atcelt 4K pieprasījumu';

  @override
  String get playInMoonfin => 'Spēlē Moonfin';

  @override
  String get requestedByLabel => 'Pieprasīja';

  @override
  String requestedByName(String name) {
    return 'Pieprasīja $name';
  }

  @override
  String get manageRequests => 'Pārvaldīt pieprasījumus';

  @override
  String get watchlist => 'Skatīšanās saraksts';

  @override
  String get onWatchlist => 'Skatīšanās sarakstā';

  @override
  String get approve => 'Apstiprināt';

  @override
  String get declineAction => 'Noraidīt';

  @override
  String get similar => 'Līdzīgi';

  @override
  String get recommendations => 'Ieteikumi';

  @override
  String cancelRequestForTitle(String title) {
    return 'Vai atcelt pieprasījumu “$title”?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return 'Vai atcelt $count pieprasījumus par \"$title\"?';
  }

  @override
  String get keep => 'Saglabāt';

  @override
  String get removeRequest => 'Noņemt pieprasījumu';

  @override
  String removeFailedRequestForTitle(String title) {
    return 'Jūsu neveiksmīgais pieprasījums „$title“ tiks dzēsts. Vēlāk varēsiet to pieprasīt atkārtoti.';
  }

  @override
  String get removeFailedRequestRefused =>
      'Pieprasījums netika noņemts. Tas tika atkārtots vai daļa no tā jau ir saņemta.';

  @override
  String removeOthersFailedRequestForTitle(String title, String name) {
    return 'Neveiksmīgais pieprasījums „$title“, ko iesniedza $name, tiks dzēsts. Lietotājs vēlāk varēs to pieprasīt atkārtoti.';
  }

  @override
  String get removeFailedRequestError =>
      'Neizdevās noņemt pieprasījumu. Mēģiniet vēlreiz.';

  @override
  String get itemNotFoundInLibrary =>
      'Vienums nav atrasts jūsu Moonfin bibliotēkā';

  @override
  String get errorSearchingLibrary => 'Meklējot bibliotēku, radās kļūda';

  @override
  String budgetAmount(String amount) {
    return 'Budžets: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'Ieņēmumi: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return 'Pieprasīt $type';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Pieprasīt 4K: $type';
  }

  @override
  String get submitRequest => 'Iesniedziet pieprasījumu';

  @override
  String get allSeasons => 'Visas sezonas';

  @override
  String get seerrSeriesContinuing =>
      'Seriāls turpinās · Var pieprasīt nākamās sezonas';

  @override
  String get seerrSeriesMatchDescription =>
      'Neizdevās automātiski atrast atbilstību šim seriālam. Izvēlieties pareizo zemāk.';

  @override
  String get seerrSeriesNoMatch =>
      'Neizdevās atrast atbilstību šim seriālam, tāpēc to nevar pieprasīt.';

  @override
  String get seerrSeriesMatchFailed =>
      'Sonarr nevarēja atrast atbilstību šim seriālam vai nebija sasniedzams. Mēģiniet vēlreiz vai pārbaudiet seriālu pakalpojumā Seerr.';

  @override
  String get advancedOptions => 'Papildu opcijas';

  @override
  String get noServiceServersConfigured =>
      'Nav konfigurēts neviens pakalpojumu serveris';

  @override
  String get server => 'Serveris';

  @override
  String get qualityProfile => 'Kvalitātes profils';

  @override
  String get rootFolder => 'Saknes mape';

  @override
  String get showMore => 'Rādīt vairāk';

  @override
  String get appearances => 'Filmogrāfija';

  @override
  String get crewSection => 'Apkalpe';

  @override
  String get noRequests => 'Nav pieprasījumu';

  @override
  String get pendingStatus => 'Gaida';

  @override
  String get declinedStatus => 'Noraidīts';

  @override
  String get partiallyAvailable => 'Daļēji pieejams';

  @override
  String get downloadingStatus => 'Notiek lejupielāde';

  @override
  String get approvedStatus => 'Apstiprināts';

  @override
  String get notRequestedStatus => 'Nav pieprasīts';

  @override
  String get blocklistedStatus => 'Bloķēts sarakstā';

  @override
  String get deletedStatus => 'Izdzēsts';

  @override
  String get failedStatus => 'Neizdevās';

  @override
  String get processingStatus => 'Apstrādā';

  @override
  String modifiedByName(String name) {
    return 'Mainīja $name';
  }

  @override
  String get completedStatus => 'Pabeigts';

  @override
  String get requestErrorDuplicate => 'Šis nosaukums jau ir pieprasīts';

  @override
  String get requestErrorQuota => 'Sasniegts pieprasījumu ierobežojums';

  @override
  String get requestErrorBlocklisted => 'Šis nosaukums ir bloķēto sarakstā';

  @override
  String get requestErrorNoSeasons =>
      'Nav palikusi neviena sezona, ko pieprasīt';

  @override
  String get requestErrorPermission =>
      'Jums nav atļaujas veikt šo pieprasījumu';

  @override
  String get seerrRequestsTitle => 'Pieprasījumi';

  @override
  String get seerrIssuesTitle => 'Problēmas';

  @override
  String get sortNewest => 'Jaunākie';

  @override
  String get sortLastModified => 'Pēdējoreiz mainīts';

  @override
  String get noIssues => 'Nav problēmu';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return 'Atlikuši $remaining no $limit filmu pieprasījumiem';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return 'Atlikuši $remaining no $limit sezonu pieprasījumiem';
  }

  @override
  String partOfCollectionName(String name) {
    return 'Pieder kolekcijai $name';
  }

  @override
  String get viewCollection => 'Skatīt kolekciju';

  @override
  String get requestCollection => 'Pieprasīt kolekciju';

  @override
  String requestMoviesCount(int count) {
    return 'Pieprasīt filmas ($count)';
  }

  @override
  String requestingProgress(int current, int total) {
    return 'Pieprasa $current no $total...';
  }

  @override
  String requestedMoviesCount(int count) {
    return 'Pieprasītas filmas ($count)';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return 'Pieprasītas $ok no $total filmām';
  }

  @override
  String get reportIssue => 'Ziņot par problēmu';

  @override
  String get issueTypeVideo => 'Video';

  @override
  String get issueTypeAudio => 'Audio';

  @override
  String get issueTypeMetadata => 'Informācija vai noformējums';

  @override
  String get issueTypeVersion => 'Nepareiza versija vai izdevums';

  @override
  String get issueDetailsOptional => 'Apraksts (neobligāti)';

  @override
  String get issueDetailsRequiredHint =>
      'Aprakstiet problēmu, lai par to ziņotu kategorijā „Cits“.';

  @override
  String issueDetailsTooLong(int max) {
    return 'Rakstzīmju skaits nedrīkst pārsniegt $max.';
  }

  @override
  String get issueReportPrivate =>
      'Jūsu ziņojumu var redzēt tikai jūs un administratori.';

  @override
  String get issueReportSharedWithTracker =>
      'Silo jūsu ziņojumu var redzēt tikai jūs un administratori. Kopā ar jūsu vārdu tas tiek nosūtīts arī administratoru izmantotajai problēmu uzskaites sistēmai.';

  @override
  String get issueReported => 'Par problēmu ziņots';

  @override
  String get issueStatusDismissed => 'Noraidīts';

  @override
  String issueReportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ziņojumi',
      one: '$count ziņojums',
      zero: '$count ziņojumu',
    );
    return '$_temp0';
  }

  @override
  String reportedByNameAndOthers(String name, int count) {
    return 'Ziņoja $name un vēl $count';
  }

  @override
  String get issueCommentSharedWithTracker =>
      'Komentāri tiek nosūtīti arī uz jūsu servera administratoru izmantoto problēmu uzskaites sistēmu.';

  @override
  String get withdrawIssueAction => 'Atsaukt pieteikumu';

  @override
  String get withdrawIssueConfirm =>
      'Atsaukt šo pieteikumu? Jūsu ziņojums un komentāri tiks izdzēsti.';

  @override
  String get deleteSiloIssueConfirm =>
      'Dzēst šo pieteikumu? Tā ziņojumi un laika skala tiks izdzēsti. Kopija problēmu izsekotājā tiks saglabāta.';

  @override
  String get issueReportDisabled =>
      'Šajā serverī problēmu ziņošana ir izslēgta.';

  @override
  String get issueReportUnavailable => 'Šis saturs jums vairs nav pieejams.';

  @override
  String get issueReportQuota =>
      'Jums ir pārāk daudz neatrisinātu problēmu. Par jaunām varēsiet ziņot, kad daļa tiks atrisināta.';

  @override
  String get issueReportLater =>
      'Pašlaik nevarat ziņot par jaunām problēmām. Mēģiniet vēlreiz vēlāk.';

  @override
  String get issueReportFailed =>
      'Neizdevās nosūtīt ziņojumu par šo problēmu. Mēģiniet vēlreiz.';

  @override
  String get issueActionFailed =>
      'Neizdevās atjaunināt šo ziņojumu. Mēģiniet vēlreiz.';

  @override
  String get whatsWrong => 'Kas nav kārtībā?';

  @override
  String get allEpisodes => 'Visas epizodes';

  @override
  String get episode => 'Epizode';

  @override
  String get openStatus => 'Atvērta';

  @override
  String get resolvedStatus => 'Atrisināta';

  @override
  String get resolveAction => 'Atrisināt';

  @override
  String get reopenAction => 'Atvērt atkārtoti';

  @override
  String reportedByName(String name) {
    return 'Ziņoja $name';
  }

  @override
  String commentsCount(int count) {
    return 'Komentāri: $count';
  }

  @override
  String get addComment => 'Pievienot komentāru';

  @override
  String get deleteIssueConfirm => 'Dzēst šo problēmu?';

  @override
  String get submitReport => 'Iesniegt ziņojumu';

  @override
  String get tmdbScore => 'TMDB rezultāts';

  @override
  String get releaseDateLabel => 'Izdošanas datums';

  @override
  String get firstAirDateLabel => 'Pirmais ētera datums';

  @override
  String get revenueLabel => 'Ieņēmumi';

  @override
  String get runtimeLabel => 'Izpildes laiks';

  @override
  String get budgetLabel => 'Budžets';

  @override
  String get originalLanguageLabel => 'Oriģinālvaloda';

  @override
  String get seasonsLabel => 'Sezonas';

  @override
  String get episodesLabel => 'Epizodes';

  @override
  String get access => 'Piekļuve';

  @override
  String get add => 'Pievienot';

  @override
  String get address => 'Adrese';

  @override
  String get analytics => 'Analītika';

  @override
  String get catalog => 'Katalogs';

  @override
  String get content => 'Saturs';

  @override
  String get copy => 'Kopēt';

  @override
  String get create => 'Izveidot';

  @override
  String get disable => 'Atspējot';

  @override
  String get done => 'Gatavs';

  @override
  String get edit => 'Rediģēt';

  @override
  String get encoding => 'Kodēšana';

  @override
  String get error => 'Kļūda';

  @override
  String get forward => 'Uz priekšu';

  @override
  String get general => 'Vispārīgi';

  @override
  String get go => 'Aiziet';

  @override
  String get install => 'Instalējiet';

  @override
  String get installed => 'Uzstādīts';

  @override
  String get interval => 'Intervāls';

  @override
  String get name => 'Vārds';

  @override
  String get networking => 'Tīklošana';

  @override
  String get next => 'Tālāk';

  @override
  String get path => 'Ceļš';

  @override
  String get paused => 'Pauzēts';

  @override
  String get permissions => 'Atļaujas';

  @override
  String get processing => 'Apstrāde';

  @override
  String get profile => 'Profils';

  @override
  String get provider => 'Pakalpojumu sniedzējs';

  @override
  String get refresh => 'Atsvaidzināt';

  @override
  String get remote => 'Attālināts';

  @override
  String get rename => 'Pārdēvēt';

  @override
  String get revoke => 'Atsaukt';

  @override
  String get role => 'Loma';

  @override
  String get root => 'Sakne';

  @override
  String get run => 'Skrien';

  @override
  String get search => 'Meklēt';

  @override
  String get select => 'Izvēlieties';

  @override
  String get send => 'Sūtīt';

  @override
  String get sessions => 'Sesijas';

  @override
  String get set => 'Iestatīt';

  @override
  String get status => 'Statuss';

  @override
  String get stop => 'Apturēt';

  @override
  String get streaming => 'Straumēšana';

  @override
  String get time => 'Laiks';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'Atinstalēt';

  @override
  String get up => 'Uz augšu';

  @override
  String get update => 'Atjaunināt';

  @override
  String get upload => 'Augšupielādēt';

  @override
  String get unmute => 'Ieslēgt skaņu';

  @override
  String get mute => 'Izslēgt skaņu';

  @override
  String get branding => 'Brendings';

  @override
  String get adminDrawerDashboard => 'Informācijas panelis';

  @override
  String get adminDrawerAnalytics => 'Analītika';

  @override
  String get adminDrawerSettings => 'Iestatījumi';

  @override
  String get adminDrawerBranding => 'Brendings';

  @override
  String get adminDrawerUsers => 'Lietotāji';

  @override
  String get adminDrawerLibraries => 'Bibliotēkas';

  @override
  String get adminDrawerDisplay => 'Attēlošana';

  @override
  String get adminDrawerMetadata => 'Metadati';

  @override
  String get adminDrawerNfo => 'NFO iestatījumi';

  @override
  String get adminDrawerTranscoding => 'Pārkodēšana';

  @override
  String get adminDrawerResume => 'Turpināt';

  @override
  String get adminDrawerStreaming => 'Straumēšana';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'Ierīces';

  @override
  String get adminDrawerActivity => 'Aktivitāte';

  @override
  String get adminDrawerNetworking => 'Tīklošana';

  @override
  String get adminDrawerApiKeys => 'API atslēgas';

  @override
  String get adminDrawerBackups => 'Dublējumkopijas';

  @override
  String get adminDrawerLogs => 'Baļķi';

  @override
  String get adminDrawerScheduledTasks => 'Plānotie uzdevumi';

  @override
  String get adminDrawerPlugins => 'Spraudņi';

  @override
  String get adminDrawerRepositories => 'Krātuves';

  @override
  String get adminDrawerLiveTv => 'TV tiešraide';

  @override
  String get adminExitTooltip => 'Iziet no Admin';

  @override
  String get adminPremiereNoteLiveTv =>
      'Lai izmantotu Tiešraides TV, ir nepieciešams Emby Premiere. Bez tā serveris neimportē kanālus un neko neieraksta.';

  @override
  String get adminPremiereNoteBackups =>
      'Pēc izmēģinājuma perioda beigām funkcijai Backup & Restore ir nepieciešams Emby Premiere.';

  @override
  String get adminGeneralRunAtStartup => 'Palaist serveri startēšanas laikā';

  @override
  String get adminGeneralLaunchWebApp =>
      'Atvērt tīmekļa lietotni pārlūkprogrammā, kad serveris tiek palaists';

  @override
  String get adminGeneralBannerText => 'Sākuma ekrāna banera teksts';

  @override
  String get adminGeneralBannerTextHelp =>
      'Tiek rādīts visiem lietotājiem sākuma ekrānā';

  @override
  String get adminGeneralSectionMaintenance => 'Apkopes režīms';

  @override
  String get adminGeneralMaintenanceMode => 'Pārslēgt serveri apkopes režīmā';

  @override
  String get adminGeneralMaintenanceModeHelp =>
      'Lietotāji redz tikai apkopes ziņojumu.';

  @override
  String get adminGeneralMaintenanceMessage => 'Apkopes ziņojums';

  @override
  String get adminGeneralMaintenanceMessageHelp =>
      'Atstājiet tukšu, lai katram lietotājam tiktu rādīts vispārīgs ziņojums viņa valodā.';

  @override
  String get adminGeneralSectionUpdates => 'Automātiskie atjauninājumi';

  @override
  String get adminGeneralAutoUpdate => 'Atjaunināt serveri automātiski';

  @override
  String get adminGeneralAutoRestart =>
      'Automātiski restartēt, lai lietotu atjauninājumus';

  @override
  String get adminGeneralAutoRestartHelp =>
      'Serveris tiek restartēts tikai tad, kad nav aktīvu lietotāju.';

  @override
  String adminTaskTriggerSystemEvent(String event) {
    return 'Pēc sistēmas notikuma ($event)';
  }

  @override
  String get adminPluginNeedsPremiere =>
      'Pēc 14 dienu bezmaksas izmēģinājuma perioda ir nepieciešams Emby Premiere';

  @override
  String get adminEmbyBackupsHelp =>
      'Emby veido rezerves kopijas, izmantojot spraudni Backup & Restore.';

  @override
  String get adminEmbyBackupsNoPlugin =>
      'Spraudnis Backup & Restore nav instalēts. Lai izveidotu šī servera rezerves kopiju, instalējiet to no spraudņu kataloga.';

  @override
  String get adminEmbyBackupNow => 'Izveidot rezerves kopiju tagad';

  @override
  String get adminEmbyFullBackup => 'Pilna rezerves kopija';

  @override
  String get adminEmbyLightBackups => 'Datubāzes rezerves kopijas';

  @override
  String adminEmbyBackupServerVersion(String version) {
    return 'Emby $version';
  }

  @override
  String adminEmbyRestoreConfirm(String name) {
    return 'Atjaunot rezerves kopiju $name? Tas aizstās šī servera bibliotēkas, iestatījumus, lietotājus un paroles, un pēc pabeigšanas serveris tiks izslēgts. Iespējams, serveris būs jāpalaiž atkārtoti pašiem.';
  }

  @override
  String get adminEmbyRestoreServerId => 'Atjaunot servera ID';

  @override
  String get adminEmbyRestoreServerIdHelp =>
      'Izslēdziet šo iestatījumu, ja atjaunojat vienu un to pašu rezerves kopiju vairākos serveros.';

  @override
  String get adminEmbyRestoreShuttingDown =>
      'Atjaunošana ir pabeigta, un serveris tiek izslēgts. Palaidiet to atkārtoti, ja tas nerestartējas pats.';

  @override
  String get adminHiddenRemotely =>
      'Slēpt pieteikšanās ekrānos, pieslēdzoties attālināti';

  @override
  String get adminHiddenFromUnusedDevices =>
      'Slēpt pieteikšanās ekrānos ierīcēs, kurās lietotājs nekad nav pierakstījies';

  @override
  String get adminSimultaneousStreamLimitHelp =>
      'Ierobežo, cik video šis lietotājs var atskaņot vienlaikus.';

  @override
  String get adminUnlimited => 'Neierobežoti';

  @override
  String get adminAutoRemoteQuality => 'Automātiska attālā kvalitāte (Mbps)';

  @override
  String get adminAutoRemoteQualityHelp =>
      'Izmanto attālināti, kad atskaņotājā ir iestatīta automātiskā kvalitāte. Atstājiet tukšu, lai to noteiktu.';

  @override
  String get adminAllowCameraUpload => 'Atļaut augšupielādi no kameras';

  @override
  String get adminAllowSubtitleDownloading => 'Atļaut subtitru lejupielādi';

  @override
  String get adminAllowMediaConversion => 'Atļaut multivides konvertēšanu';

  @override
  String get adminAllowSyncTranscoding =>
      'Atļaut lejupielādes, kurām nepieciešama pārkodēšana';

  @override
  String get adminAllowSharingPersonalItems =>
      'Atļaut kopīgot atskaņošanas sarakstus ar citiem lietotājiem';

  @override
  String get adminAllowPreferenceAccess =>
      'Atļaut mainīt savu paroli un profila attēlu';

  @override
  String get adminTagMode => 'Birku režīms';

  @override
  String get adminEmbyConnect => 'Emby Savienot';

  @override
  String get adminEmbyConnectUser => 'Emby Connect lietotājvārds vai e-pasts';

  @override
  String get adminEmbyConnectHelp =>
      'Ļauj šim lietotājam pierakstīties no jebkuras Emby lietotnes, nezinot servera adresi.';

  @override
  String get adminEmbyConnectLink => 'Saistīt';

  @override
  String get adminEmbyConnectUnlink => 'Atvienot';

  @override
  String get adminEmbyConnectLinked => 'Saistīts ar Emby Connect';

  @override
  String get adminEmbyConnectPending =>
      'Uzaicinājums nosūtīts. Konti tiks saistīti, kad lietotājs to pieņems.';

  @override
  String get adminEmbyConnectUnlinked => 'Emby Connect sasaiste noņemta';

  @override
  String get adminEmbyConnectNotFound =>
      'Nevienam Emby Connect kontam nav šāda lietotājvārda vai e-pasta.';

  @override
  String get adminLibImportPlaylists => 'Importēt atskaņošanas sarakstu failus';

  @override
  String get adminLibExcludeFromSearch => 'Neiekļaut globālajā meklēšanā';

  @override
  String get adminLibForcedSubtitlesOnly =>
      'Lejupielādēt tikai obligātos subtitrus';

  @override
  String get adminLibImportCollections =>
      'Importēt kolekcijas no metadatu lejupielādētājiem';

  @override
  String get adminLibThumbnailInterval => 'Priekšskatījuma sīktēlu intervāls';

  @override
  String adminLibThumbnailEverySeconds(int count) {
    return 'Ik pēc $count sekundēm';
  }

  @override
  String get adminLibThumbnailAtChapters => 'Pie nodaļu marķieriem';

  @override
  String get adminLibSaveThumbnailsWithMedia =>
      'Saglabāt priekšskatījuma sīktēlus multivides mapēs';

  @override
  String get adminLibrarySectionMarkers => 'Ievada marķieri';

  @override
  String get adminLibIntroDetection => 'Noteikt ievadus';

  @override
  String get adminLibIntroDetectionDuringScan =>
      'Noteikt ievadus bibliotēkas skenēšanas laikā';

  @override
  String get adminProviderEmbyGuide => 'Emby TV ceļveža dati';

  @override
  String get adminLiveTvEmbyGuideSelectLineup =>
      'Izvēlieties kanālu sarakstu. Ja neviens nav norādīts, pārbaudiet pasta indeksu. Kanālu sarakstiem nepieciešams Emby Premiere.';

  @override
  String get adminLiveTvWakeServer => 'Pamodināt serveri ierakstiem';

  @override
  String get adminDrawerLiveTvChannels => 'Tiešraides TV kanāli';

  @override
  String get adminPageDescLiveTvChannels =>
      'Ieslēdziet vai izslēdziet kanālus un iestatiet to secību';

  @override
  String get adminLiveTvChannelsEmpty =>
      'Vēl nav neviena kanāla. Tie parādīsies šeit, tiklīdz būs iestatīts uztvērējs un serveris būs importējis tā kanālus.';

  @override
  String get adminTranscodingHwaAdvanced => 'Paplašināti';

  @override
  String get adminTranscodingHwaHelp =>
      'Paplašinātais režīms ļauj izvēlēties un sakārtot aparatūras kodekus.';

  @override
  String get adminTranscodingHwDecoders => 'Vēlamie aparatūras dekodētāji';

  @override
  String get adminTranscodingHwEncoders => 'Vēlamie aparatūras kodētāji';

  @override
  String get adminTranscodingTempPathHelp =>
      'Vieta, kur pārkodētājs glabā darba failus. Atstājiet tukšu, lai izmantotu servera datu mapi.';

  @override
  String get adminTranscodingThrottleHelp =>
      'Palēnina pārkodēšanu, kad ir uzkrāts pietiekams buferis, lai samazinātu CPU noslodzi.';

  @override
  String get adminTranscodingDownmixHelp =>
      'Palielina skaļumu, kad audio tiek apvienots mazākā kanālu skaitā. Vērtība 1 saglabā sākotnējo skaļumu.';

  @override
  String get adminTranscodingFontExtraction => 'Atļaut fontu izguvi reāllaikā';

  @override
  String get adminTranscodingMaxResolution =>
      'Maksimālā pārkodēšanas izšķirtspēja';

  @override
  String get adminTranscodingMaxResolutionHelp =>
      'Ierobežojums jebkurai pārkodēšanai neatkarīgi no lietotnes pieprasītās kvalitātes.';

  @override
  String get adminTranscodingToneMapSoftware =>
      'Toņu kartēšana programmatūras pārkodēšanā';

  @override
  String get adminTranscodingToneMapHardware =>
      'Toņu kartēšana aparatūras pārkodēšanā';

  @override
  String get adminTranscodingToneMapHelp =>
      'Neļauj HDR video izskatīties blāvam un izbalējušam pārkodēšanas laikā.';

  @override
  String get adminNetworkingLocalAddress => 'Lokālā IP adrese';

  @override
  String get adminNetworkingLocalAddressHelp =>
      'Lokālā adrese, ko serveris nodod lietotnēm. Atstājiet tukšu, lai to noteiktu automātiski.';

  @override
  String get adminNetworkingBehindProxy =>
      'HTTPS apstrādā reversais starpniekserveris';

  @override
  String get adminNetworkingExternalDomain => 'Ārējais domēns';

  @override
  String get adminNetworkingExternalDomainHelp =>
      'Domēns vai dinamiskais DNS nosaukums attālinātajiem savienojumiem bez protokola un porta. Tas ir nepieciešams pielāgotam sertifikātam.';

  @override
  String get adminNetworkingUpnp => 'Ieslēgt automātisko portu kartēšanu';

  @override
  String get adminNetworkingUpnpHelp =>
      'Mēģina kartēt publisko portu uz lokālo portu, izmantojot UPnP. Daži maršrutētāji to neatbalsta.';

  @override
  String get adminNetworkingProxyHeaders =>
      'Nolasīt starpniekservera galvenes klientu adresēm';

  @override
  String get adminNetworkingProxyHeadersHelp =>
      'Izmanto tādas galvenes kā X-Forwarded-For, lai noteiktu katra klienta adresi. Ieslēdziet to tikai aiz reversā starpniekservera.';

  @override
  String get adminNetworkingProxyHeadersRemote =>
      'Tikai tad, ja tajās ir attālinātās adreses';

  @override
  String get adminNetworkingIpv4Only =>
      'Izmantot IPv4 izejošajiem pieprasījumiem';

  @override
  String get adminNetworkingIpv4OnlyHelp =>
      'Gadījumiem, kad metadatu sniedzēji un citi pakalpojumi nav sasniedzami, izmantojot IPv6.';

  @override
  String get adminOnePerLine => 'Pa vienam katrā rindā';

  @override
  String get adminStreamingStreamLimit =>
      'Maksimālais vienlaicīgo video straumju skaits';

  @override
  String get adminStreamingStreamLimitHelp =>
      'Cik video var atskaņot vienlaikus visā serverī. Vērtība 0 nozīmē, ka ierobežojuma nav.';

  @override
  String get adminSyncJobsConversions => 'Konvertēšanas uzdevumi';

  @override
  String get adminSyncJobsDownloads => 'Lejupielādes uzdevumi';

  @override
  String get adminSyncJobsEmpty => 'Nav uzdevumu';

  @override
  String get adminSyncJobCancel => 'Atcelt uzdevumu';

  @override
  String adminSyncJobCancelConfirm(String name) {
    return 'Vai atcelt $name un noņemt to no saraksta?';
  }

  @override
  String get adminSyncJobConverting => 'Konvertē';

  @override
  String get adminSyncJobReady => 'Gatavs pārsūtīšanai';

  @override
  String get adminSyncJobTransferring => 'Pārsūta';

  @override
  String get adminSyncJobCompletedWithError => 'Pabeigts ar kļūdām';

  @override
  String adminSyncJobItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vienumi',
      one: '$count vienums',
      zero: '$count vienumu',
    );
    return '$_temp0';
  }

  @override
  String get adminDrawerDatabase => 'Datu bāze';

  @override
  String get adminPageDescDatabase => 'Kešatmiņas lielums un uzturēšana';

  @override
  String get adminDatabaseWarning =>
      'Šīs ir paplašinātās opcijas. Atstājiet noklusējuma vērtības, ja nav iemesla tās mainīt.';

  @override
  String get adminDatabaseCacheSize => 'Datubāzes kešatmiņas lielums (MB)';

  @override
  String get adminDatabaseCacheSizeHelp =>
      'Cik lielu katra datubāzes faila daļu serveris glabā atmiņā. Lielāka vērtība var paātrināt servera darbību. Stājas spēkā pēc restartēšanas.';

  @override
  String get adminDatabaseOptimize => 'Optimizēt datubāzi, izslēdzot serveri';

  @override
  String get adminDatabaseOptimizeHelp =>
      'Parasti tas neko nedara, bet laiku pa laikam veic analīzi, kas uzlabo servera vaicājumus. Izslēgšana var aizņemt vairāk laika.';

  @override
  String get adminDatabaseAnalysisLimit => 'Analīzes rindu ierobežojums';

  @override
  String get adminDatabaseAnalysisLimitHelp =>
      'Aptuvenais katra indeksa rindu skaits, ko nolasa optimizācijas solis. Vairāk rindu dod labāku rezultātu, bet var palēnināt izslēgšanu.';

  @override
  String get adminDatabaseVacuum =>
      'Saspiest datubāzi nākamajā palaišanas reizē';

  @override
  String get adminDatabaseVacuumHelp =>
      'Pārbūvē datubāzes failu, lai tas aizņemtu pēc iespējas mazāk vietas, kas var uzlabot veiktspēju. Šī procesa laikā serveri nevar izmantot un netiek rādīts progress, tāpēc neaizveriet to piespiedu kārtā. Pēc šīs palaišanas opcija automātiski izslēdzas.';

  @override
  String get adminDrawerCinemaIntros => 'Kino ievadi';

  @override
  String get adminPageDescCinemaIntros =>
      'Treileri un ievadi pirms atskaņošanas';

  @override
  String get adminCinemaIntrosPlayBefore => 'Atskaņot ievadus pirms';

  @override
  String get adminCinemaIntrosUpcoming =>
      'Iekļaut jauno un gaidāmo filmu treilerus';

  @override
  String get adminCinemaIntrosOlder => 'Iekļaut vecāku filmu treilerus';

  @override
  String get adminCinemaIntrosLibrary =>
      'Iekļaut treilerus no filmām manās bibliotēkās';

  @override
  String get adminCinemaIntrosLibraryHelp =>
      'Nepieciešami iestatīti lokālie treileri.';

  @override
  String get adminCinemaIntrosCount => 'Atskaņojamo treileru skaits';

  @override
  String get adminCinemaIntrosParental => 'Viedā vecāku kontrole';

  @override
  String get adminCinemaIntrosParentalHelp =>
      'Atlasa tikai treilerus, kuru vērtējums ir tāds pats kā skatāmajam saturam vai zemāks par to.';

  @override
  String get adminCinemaIntrosUnwatchedOnly =>
      'Atskaņot ievadus tikai pirms neskatīta satura';

  @override
  String get adminCinemaIntrosSimilarOnly =>
      'Atskaņot tikai skatāmajam saturam līdzīgus treilerus';

  @override
  String get adminCinemaIntrosSimilarOnlyHelp =>
      'Pamatojoties uz kopīgiem žanriem, birkām, studijām un citām pazīmēm.';

  @override
  String get adminCinemaIntrosCustom => 'Pielāgotie ievadi';

  @override
  String get adminCinemaIntrosCustomPath => 'Pielāgoto ievadu mape';

  @override
  String get adminCinemaIntrosCustomPathHelp =>
      'Video mape. Viens fails tiek izvēlēts nejauši un atskaņots pēc treileriem.';

  @override
  String get adminCinemaIntrosCodecPath => 'Kodeku ievadu mape';

  @override
  String get adminCinemaIntrosCodecPathHelp =>
      'Video mape. Pirms galvenā satura tiek atskaņots fails, kura nosaukums atbilst video kodekam, audio kodekam, audio profilam vai birkai.';

  @override
  String get adminDrawerDlna => 'DLNA';

  @override
  String get adminPageDescDlna => 'Play To un DLNA serveris';

  @override
  String get adminDlnaPlayTo => 'Ieslēgt DLNA Play To';

  @override
  String get adminDlnaPlayToHelp =>
      'Emby var atrast ierīces jūsu tīklā un vadīt tās attālināti.';

  @override
  String get adminDlnaServer => 'Ieslēgt DLNA serveri';

  @override
  String get adminDlnaServerHelp =>
      'Ļauj serverim straumēt multividi uz DLNA ierīcēm.';

  @override
  String get adminDlnaDefaultUser => 'Noklusējuma lietotājs';

  @override
  String get adminDlnaDefaultUserHelp =>
      'Kura lietotāja bibliotēkas redz pievienotās ierīces. Ierīces profils to var pārrakstīt.';

  @override
  String get adminDlnaDebugLog => 'Ieslēgt DLNA atkļūdošanas žurnalēšanu';

  @override
  String get adminDlnaDebugLogHelp =>
      'Veido lielus žurnālfailus. Ieslēdziet to tikai problēmu novēršanas laikā.';

  @override
  String get adminDrawerCameraUpload => 'Augšupielāde no kameras';

  @override
  String get adminPageDescCameraUpload =>
      'Vieta, kur tiek saglabāti fotoattēli no tālruņiem';

  @override
  String get adminCameraUploadPath => 'Mape augšupielādei no kameras';

  @override
  String get adminCameraUploadPathHelp =>
      'Atstājiet tukšu, lai izmantotu noklusējuma mapi. Pielāgota mape jāpievieno arī kā bibliotēka.';

  @override
  String get adminCameraUploadSubfolders => 'Izveidot apakšmapi katrai ierīcei';

  @override
  String get adminDrawerConversions => 'Konvertēšana';

  @override
  String get adminPageDescConversions => 'Konvertētā multivide un lejupielādes';

  @override
  String get adminConversionsTempPath => 'Pagaidu failu mape';

  @override
  String get adminConversionsTempPathHelp =>
      'Vieta, kur multivide tiek glabāta konvertēšanas laikā.';

  @override
  String get adminConversionsFullSpeed => 'Konvertēt ar pilnu ātrumu';

  @override
  String get adminConversionsFullSpeedHelp =>
      'Pēc noklusējuma konvertēšana notiek lēni, lai samazinātu noslodzi.';

  @override
  String get adminDrawerPremiere => 'Emby Premiere';

  @override
  String get adminPageDescPremiere => 'Licences statuss un atslēga';

  @override
  String get adminPremiereActive => 'Premiere šajā serverī ir aktīvs.';

  @override
  String get adminPremiereInactive => 'Šim serverim nav Premiere atslēgas.';

  @override
  String get adminPremiereKeyInvalid =>
      'Atslēga ir iestatīta, bet nav aktīva. Iespējams, tā ir nepareizi ievadīta vai ir beidzies tās derīguma termiņš.';

  @override
  String get adminPremiereCurrentKey => 'Pašreizējā atslēga';

  @override
  String get adminPremiereNewKey => 'Jaunā atslēga';

  @override
  String get adminPremiereNewKeyHint =>
      'Ielīmējiet atslēgu no Emby Premiere e-pasta.';

  @override
  String get adminPremiereSaveKey => 'Saglabāt atslēgu';

  @override
  String get adminPremiereRemoveKey => 'Noņemt atslēgu';

  @override
  String get adminPremiereKeyRejected =>
      'Emby saglabāja atslēgu, bet to nepieņēma.';

  @override
  String get adminPremiereLoadFailed => 'Neizdevās ielādēt Premiere statusu';

  @override
  String get embyPremiereRequiredTitle => 'Nepieciešams Emby Premiere';

  @override
  String get embyPremiereRequiredBody =>
      'Tam serverī ir nepieciešams aktīvs Emby Premiere abonements.';

  @override
  String get embyPremiereRequiredSaveBody =>
      'Tam ir nepieciešams aktīvs Emby Premiere abonements. Emby saglabā iestatījumu, bet to neizmantos, kamēr Premiere nebūs aktīvs.';

  @override
  String get embyPremiereLearnMore => 'Uzzināt vairāk';

  @override
  String get embyPremiereSaveAnyway => 'Tomēr saglabāt';

  @override
  String get embyPremiereEnterKey => 'Ievadīt atslēgu';

  @override
  String get adminPremiereNote =>
      'Nepieciešams Emby Premiere. Serveris saglabā šo iestatījumu, bet to neizmantos, kamēr Premiere nebūs aktīvs.';

  @override
  String adminExternalIdLabel(String name) {
    return '$name ID';
  }

  @override
  String get adminExternalIdTypePerson => 'Persona';

  @override
  String get adminExternalIdTypeArtist => 'Izpildītājs';

  @override
  String get adminExternalIdTypeAlbumArtist => 'Albuma izpildītājs';

  @override
  String get adminExternalIdTypeOtherArtist => 'Cits izpildītājs';

  @override
  String get adminExternalIdTypeReleaseGroup => 'Izlaiduma grupa';

  @override
  String get adminExternalIdTypeBook => 'Grāmata';

  @override
  String get adminPlaybackHwAccelWarning =>
      'Aparatūras paātrinājums dažās sistēmās var būt nestabils. Uzturiet operētājsistēmu un video draiverus atjauninātus un, ja video vairs netiek atskaņots, iestatiet šo vērtību atpakaļ uz „Nav“.';

  @override
  String get adminLibMetadataChangeHelp =>
      'Metadatu iestatījumu izmaiņas attiecas uz jauno saturu. Lai atjauninātu esošo saturu, atsvaidziniet to tā informācijas lapā vai atsvaidziniet bibliotēku.';

  @override
  String get adminLibFetcherSettings => 'Iegūšanas iestatījumi';

  @override
  String adminLibImageOptionsTitle(String type) {
    return 'Attēlu opcijas: $type';
  }

  @override
  String get adminLibFetchImages => 'Iegūt attēlus';

  @override
  String get adminLibMaxBackdrops => 'Maksimālais fona attēlu skaits vienībai';

  @override
  String get adminLibMinBackdropWidth =>
      'Minimālais fona attēla lejupielādes platums';

  @override
  String get adminImageTypeArt => 'Clearart';

  @override
  String get adminImageTypeBox => 'Vāciņš';

  @override
  String get adminImageTypeBoxRear => 'Vāciņš (aizmugure)';

  @override
  String get adminImageTypeDisc => 'Disks';

  @override
  String get adminImageTypeMenu => 'Izvēlne';

  @override
  String get adminActivityMediaDetails => 'Multivides informācija';

  @override
  String get adminNetworkingOtherPublishedUriHint =>
      'piem., 192.168.1.0/24=http://192.168.1.5:8096';

  @override
  String get adminMetadataFieldOriginalLanguage => 'Oriģinālvaloda';

  @override
  String get adminMetadataFieldDateAdded => 'Pievienošanas datums';

  @override
  String get adminMetadataFieldArtists => 'Izpildītāji';

  @override
  String get adminMetadataFieldAlbumArtists => 'Albuma izpildītāji';

  @override
  String get adminMetadataFieldAlbum => 'Albums';

  @override
  String get adminMetadataFieldSeriesName => 'Seriāla nosaukums';

  @override
  String get adminMetadataFieldEpisodeNumber => 'Sērijas numurs';

  @override
  String get adminMetadataFieldSeasonNumber => 'Sezonas numurs';

  @override
  String get adminMetadataFieldTrackNumber => 'Celiņa numurs';

  @override
  String get adminMetadataFieldDiscNumber => 'Diska numurs';

  @override
  String get adminMetadataFieldAirTime => 'Ētera laiks';

  @override
  String get adminMetadataFieldRuntime => 'Ilgums minūtēs';

  @override
  String get adminMetadataFieldPlaceOfBirth => 'Dzimšanas vieta';

  @override
  String get adminMetadataFieldBirthDate => 'Dzimšanas datums';

  @override
  String get adminMetadataFieldBirthYear => 'Dzimšanas gads';

  @override
  String get adminMetadataFieldDeathDate => 'Miršanas datums';

  @override
  String get adminMetadataFieldAspectRatio => 'Oriģinālā malu attiecība';

  @override
  String get adminMetadataFieldAirsBeforeSeason => 'Ēterā pirms sezonas';

  @override
  String get adminMetadataFieldAirsAfterSeason => 'Ēterā pēc sezonas';

  @override
  String get adminMetadataFieldAirsBeforeEpisode => 'Ēterā pirms sērijas';

  @override
  String get adminMetadataNamesHelp =>
      'Vairākus nosaukumus atdaliet ar semikolu.';

  @override
  String get adminMetadataSectionRatings => 'Vērtējumi';

  @override
  String get adminMetadataItemLocked =>
      'Šīs vienības metadati ir bloķēti. Atbloķējiet tos pirms identificēšanas.';

  @override
  String get adminMetadataNameOrIdRequired =>
      'Ievadiet nosaukumu vai ārējo ID.';

  @override
  String get adminLibMetadataReaders => 'Metadatu lasītāji';

  @override
  String adminLibSimilarProvidersFor(String type) {
    return 'Līdzīgu vienību sniedzēji: $type';
  }

  @override
  String get adminLibMediaSegmentProviders => 'Multivides segmentu sniedzēji';

  @override
  String get adminLibEnableLibrary => 'Iespējot bibliotēku';

  @override
  String get adminLibEnableLibraryHelp =>
      'Atspējojot bibliotēku, tā tiks paslēpta no visiem lietotāju skatiem.';

  @override
  String get adminLibSaveLyricsWithMedia =>
      'Saglabāt dziesmu tekstus multivides mapēs';

  @override
  String get adminLibUseCustomTagDelimiters =>
      'Izmantot pielāgotu birku atdalītāju';

  @override
  String get adminLibCustomTagDelimiters => 'Pielāgots birku atdalītājs';

  @override
  String get adminLibCustomTagDelimitersHelp =>
      'Rakstzīmes, kas tiek izmantotas kā birku atdalītāji.';

  @override
  String get adminLibDelimiterWhitelist => 'Atdalītāju baltais saraksts';

  @override
  String get adminLibDelimiterWhitelistHelp =>
      'Vienības, kuras izlaist birku sadalīšanā, pa vienai rindā.';

  @override
  String get adminLibDownloadLanguages => 'Lejupielādes valodas';

  @override
  String get adminLibraryFolderRequired =>
      'Pievienojiet šai bibliotēkai vismaz vienu mapi.';

  @override
  String get adminRenameLibraryWarning =>
      'Pārdēvējot bibliotēku, visi tās metadati tiks zaudēti. Rīkojieties piesardzīgi.';

  @override
  String adminDeleteLibraryConfirm(String name) {
    return 'Noņemt bibliotēku „$name“? Faili diskā netiks dzēsti.';
  }

  @override
  String get adminDeleteLibraryLocations =>
      'No bibliotēkas tiks noņemtas šādas multivides atrašanās vietas:';

  @override
  String get adminRefreshMode => 'Atsvaidzināšanas režīms';

  @override
  String get adminRefreshModeScan => 'Meklēt jaunus un atjauninātus failus';

  @override
  String get adminRefreshModeMissing => 'Meklēt trūkstošos metadatus';

  @override
  String get adminReplaceTrickplayImages =>
      'Aizstāt esošos pārtīšanas priekšskatījuma attēlus';

  @override
  String get adminRefreshDialogHelp =>
      'Metadati tiek atsvaidzināti atbilstoši vadības panelī iespējotajiem iestatījumiem un interneta pakalpojumiem.';

  @override
  String adminActivityCount(String shown, String total) {
    return '$shown no $total';
  }

  @override
  String get adminLiveTvTabSources => 'Uztvērēji un TV ceļvedis';

  @override
  String get adminLiveTvTabRecordings => 'Ieraksti';

  @override
  String get adminLiveTvAddTuner => 'Pievienot uztvērēja ierīci';

  @override
  String get adminLiveTvEditTuner => 'Rediģēt uztvērēja ierīci';

  @override
  String get adminLiveTvTunerType => 'Uztvērēja veids';

  @override
  String get adminLiveTvDetectDevices => 'Atrast manas ierīces';

  @override
  String get adminLiveTvNoNewDevices => 'Jaunas ierīces netika atrastas';

  @override
  String get adminLiveTvDrmNote => 'Kanāli ar DRM netiks importēti.';

  @override
  String get adminLiveTvTunerSaved => 'Uztvērējs saglabāts';

  @override
  String get adminLiveTvDeleteTuner => 'Dzēst uztvērēja ierīci';

  @override
  String get adminLiveTvDeleteTunerConfirm =>
      'Vai tiešām vēlaties dzēst šo uztvērēja ierīci?';

  @override
  String get adminLiveTvDeleteProvider => 'Dzēst TV ceļveža sniedzēju';

  @override
  String get adminLiveTvDeleteProviderConfirm =>
      'Vai tiešām vēlaties dzēst šo TV ceļveža sniedzēju?';

  @override
  String get adminLiveTvProviderSaved => 'TV ceļveža sniedzējs saglabāts';

  @override
  String get adminLiveTvAddProvider => 'Pievienot sniedzēju';

  @override
  String get adminLiveTvRefreshGuide => 'Atsvaidzināt TV ceļveža datus';

  @override
  String get adminLiveTvMapChannels => 'Sasaistīt kanālus';

  @override
  String get adminLiveTvNoTunerChannels => 'Uztvērēja kanāli netika atrasti';

  @override
  String get adminLiveTvXmltvPathHelp =>
      'XMLTV faila ceļš vai URL. Serveris to nolasa un pārbauda atjauninājumus. Jūs atbildat par faila izveidi un atjaunināšanu.';

  @override
  String adminLiveTvSdCreateAccount(String url) {
    return 'Izveidojiet kontu vietnē $url';
  }

  @override
  String get adminLiveTvSdSignIn => 'Pierakstīties';

  @override
  String get adminLiveTvSdLineup => 'Kanālu saraksts';

  @override
  String get adminLiveTvSdSelectLineup =>
      'Izvēlieties kanālu sarakstu. Ja neviens netiek rādīts, pārbaudiet lietotājvārdu, paroli un pasta indeksu.';

  @override
  String get adminLiveTvGuideDays => 'Lejupielādējamo TV ceļveža dienu skaits';

  @override
  String get adminLiveTvGuideDaysHelp =>
      'Vairāk dienu ļauj plānot tālāk uz priekšu un redzēt vairāk pārraižu, taču lejupielāde aizņem vairāk laika. Izvēloties „Automātiski“, vērtība tiek noteikta atbilstoši kanālu skaitam.';

  @override
  String get adminLiveTvRecordingPath => 'Noklusējuma ierakstu ceļš';

  @override
  String get adminLiveTvRecordingPathHelp =>
      'Vieta, kur tiek saglabāti ieraksti. Ja lauks ir tukšs, tiek izmantota servera programmas datu mape.';

  @override
  String get adminLiveTvStartWhenPossible => 'Sākt, kad iespējams';

  @override
  String get adminLiveTvStopWhenPossible => 'Beigt, kad iespējams';

  @override
  String get adminLiveTvMinutesBefore => 'minūtes pirms';

  @override
  String get adminLiveTvMinutesAfter => 'minūtes pēc';

  @override
  String get adminLiveTvSectionGuide => 'TV ceļveža dati';

  @override
  String get adminLiveTvSectionDefaultRecording =>
      'Noklusējuma ierakstu iestatījumi';

  @override
  String get adminLiveTvSectionMetadata => 'Ierakstu metadati';

  @override
  String adminUserLastActivity(String time) {
    return 'Pēdējā aktivitāte: $time';
  }

  @override
  String get adminCurrentPassword => 'Pašreizējā parole';

  @override
  String get adminChannelAccess => 'Piekļuve kanāliem';

  @override
  String get adminDeviceAccess => 'Piekļuve ierīcēm';

  @override
  String get adminDeleteFromAllLibraries => 'Visas bibliotēkas';

  @override
  String get adminUserDisabledBanner =>
      'Šis lietotājs ir atspējots. Sadaļā „Atļaujas“ izslēdziet opciju „Atspējots“, lai lietotājs atkal varētu pierakstīties.';

  @override
  String get adminNewPasswordEmpty => 'Jaunā parole nevar būt tukša';

  @override
  String get adminScheduleStartBeforeEnd =>
      'Sākuma laikam jābūt pirms beigu laika';

  @override
  String get adminDashboardAlerts => 'Brīdinājumi';

  @override
  String get adminSessionGoHome => 'Doties uz sākuma ekrānu';

  @override
  String get adminPlayMethodRemux => 'Pārpakošana';

  @override
  String get adminPlayMethodDirectStream => 'Tiešā straumēšana';

  @override
  String get adminPlayMethodDirectPlay => 'Tiešā atskaņošana';

  @override
  String get adminLogLevelTrace => 'Izsekošana';

  @override
  String get adminLogLevelDebug => 'Atkļūdošana';

  @override
  String get adminLogLevelInformation => 'Informācija';

  @override
  String get adminLogLevelWarning => 'Brīdinājums';

  @override
  String get adminLogLevelError => 'Kļūda';

  @override
  String get adminLogLevelCritical => 'Kritisks';

  @override
  String get adminLogLevelNone => 'Nav';

  @override
  String get adminActivityAllUsers => 'Visi lietotāji';

  @override
  String adminTaskLastRan(String time, String duration) {
    return 'Pēdējoreiz izpildīts $time, ilgums: $duration.';
  }

  @override
  String get adminTaskResultFailed => 'Neizdevās';

  @override
  String get adminTaskResultCancelled => 'Atcelts';

  @override
  String get adminTaskResultAborted => 'Pārtraukts servera izslēgšanas dēļ';

  @override
  String adminDurationSecondsShort(String seconds) {
    return '$seconds s';
  }

  @override
  String get adminDeleteTaskTrigger => 'Dzēst uzdevuma palaidēju';

  @override
  String get adminDeleteTaskTriggerConfirm =>
      'Vai tiešām vēlaties dzēst šo uzdevuma palaidēju?';

  @override
  String adminTaskTriggerEveryMinutes(String minutes) {
    return 'Ik pēc $minutes minūtēm';
  }

  @override
  String adminTaskTriggerEveryHours(String hours) {
    return 'Ik pēc $hours stundām';
  }

  @override
  String adminTaskMinutesValue(String minutes) {
    return '$minutes minūtes';
  }

  @override
  String adminTaskHoursValue(String hours) {
    return '$hours stundas';
  }

  @override
  String get adminTimeLimitHours => 'Laika ierobežojums (stundas)';

  @override
  String get adminTranscodingDecodingFor =>
      'Iespējot aparatūras dekodēšanu šiem formātiem';

  @override
  String get adminTranscodingThreadCountHelp =>
      'Maksimālais pavedienu skaits pārkodēšanai. Mazāk pavedienu samazina CPU noslodzi, taču tas var būt par lēnu vienmērīgai atskaņošanai.';

  @override
  String get adminTranscodingThreadMax => 'Maksimums';

  @override
  String get adminTranscodingFfmpegPath => 'FFmpeg ceļš';

  @override
  String get adminTranscodingFfmpegPathHelp =>
      'Serverī izmantotais FFmpeg. To iestata serverī, nevis šeit.';

  @override
  String get adminTranscodingAudioSeek => 'Audio pārtīšanas stratēģija';

  @override
  String get adminTranscodingAudioSeekHelp =>
      'Kā serveris apstrādā audio, pārtinot HLS straumi.';

  @override
  String get adminTranscodingTrimCopiedAudio => 'Apgriezt kopēto audio';

  @override
  String get adminTranscodingTranscodeAudio => 'Pārkodēt audio';

  @override
  String get adminResumeMinAudiobookMinutes =>
      'Minimālais audiogrāmatas turpināšanas laiks (minūtes)';

  @override
  String get adminResumeMinAudiobookHelp =>
      'Audiogrāmatas, kas apturētas pirms šī laika, tiek uzskatītas par neatskaņotām.';

  @override
  String get adminResumeAudiobookRemaining =>
      'Audiogrāmatas atlikušās minūtes turpināšanai';

  @override
  String get adminResumeAudiobookRemainingHelp =>
      'Ja apturot atlicis mazāk par šo minūšu skaitu, audiogrāmata tiek uzskatīta par atskaņotu.';

  @override
  String get adminBrandingSplashSection => 'Ielādes ekrāns';

  @override
  String get adminBrandingSectionWebClient => 'Tīmekļa klients';

  @override
  String get adminBrandingSplashSizeHint =>
      'Pielāgotajiem attēliem jābūt ar malu attiecību 16x9 un minimālo izmēru 1920x1080.';

  @override
  String get adminNetworkingSectionServerAddress =>
      'Servera adreses iestatījumi';

  @override
  String get adminNetworkingSectionHttps => 'HTTPS iestatījumi';

  @override
  String get adminNetworkingSectionRemoteAccess =>
      'Attālās piekļuves iestatījumi';

  @override
  String get adminNetworkingSectionIpProtocols => 'IP protokoli';

  @override
  String get adminNetworkingSectionDiscovery => 'Tīkla atklāšana';

  @override
  String get adminNetworkingSectionFirewall =>
      'Ugunsmūra un starpniekservera iestatījumi';

  @override
  String get adminNetworkingLocalHttpPort => 'Lokālā HTTP porta numurs';

  @override
  String get adminNetworkingLocalHttpPortHelp =>
      'HTTP servera TCP porta numurs.';

  @override
  String get adminNetworkingEnableHttpsHelp =>
      'Klausīties HTTPS portu. Lai tas darbotos, jābūt iestatītam derīgam sertifikātam.';

  @override
  String get adminNetworkingLocalHttpsPort => 'Lokālā HTTPS porta numurs';

  @override
  String get adminNetworkingLocalHttpsPortHelp =>
      'HTTPS servera TCP porta numurs.';

  @override
  String get adminNetworkingBaseUrlHelp =>
      'Pievieno servera URL apakšdirektoriju, piemēram, https://example.com/jellyfin.';

  @override
  String get adminNetworkingBindAddress => 'Piesaistīt lokālā tīkla adresei';

  @override
  String get adminNetworkingBindAddressHelp =>
      'Aizstāj HTTP servera lokālo IP adresi. Atstājiet tukšu, lai piesaistītu visām adresēm. Izmaiņām nepieciešama restartēšana.';

  @override
  String get adminNetworkingLanNetworksHelp =>
      'To tīklu IP adreses vai IP/tīkla maskas ieraksti, kas joslas platuma un attālās piekļuves ierobežojumiem tiek uzskatīti par lokāliem. Atstājiet tukšu, lai visas RFC1918 adreses uzskatītu par lokālām.';

  @override
  String get adminNetworkingKnownProxiesHelp =>
      'Šī servera priekšā esošo starpniekserveru IP adreses vai resursdatoru nosaukumi. Nepieciešams X-Forwarded-For galveņu nolasīšanai. Izmaiņām nepieciešama restartēšana.';

  @override
  String get adminNetworkingCustomCertPath => 'Pielāgotā SSL sertifikāta ceļš';

  @override
  String get adminNetworkingCertPathHelp =>
      'Ceļš uz PKCS #12 failu ar sertifikātu un privāto atslēgu TLS šifrēšanai pielāgotā domēnā.';

  @override
  String get adminNetworkingCertPasswordHelp =>
      'Ievadiet paroli, ja sertifikātam tā ir nepieciešama.';

  @override
  String get adminNetworkingAllowRemote =>
      'Atļaut attālos savienojumus ar šo serveri';

  @override
  String get adminNetworkingAllowRemoteHelp =>
      'Kad izslēgts, visi attālie savienojumi tiek bloķēti.';

  @override
  String get adminNetworkingRemoteIpFilterHelp =>
      'Attālo tīklu IP adreses vai IP/tīkla maskas ieraksti. Atstājiet tukšu, lai atļautu visas attālās adreses.';

  @override
  String get adminNetworkingRemoteIpFilterMode =>
      'Attālo IP adrešu filtra režīms';

  @override
  String get adminNetworkingPublicHttpPortHelp =>
      'Publiskais ports, kas piesaistīts lokālajam HTTP portam.';

  @override
  String get adminNetworkingPublicHttpsPortHelp =>
      'Publiskais ports, kas piesaistīts lokālajam HTTPS portam.';

  @override
  String get adminNetworkingAutoDiscoveryLabel =>
      'Iespējot automātisko atklāšanu';

  @override
  String get adminNetworkingAutoDiscoveryHelp =>
      'Ļauj lietotnēm atrast šo serveri UDP portā 7359.';

  @override
  String get adminNetworkingSamePublishedUri =>
      'Izmantot vienu publicēto servera URI iekšējai un ārējai piekļuvei';

  @override
  String get adminNetworkingPublishedUri => 'Publicētais servera URI';

  @override
  String get adminNetworkingPublishedUriHelp =>
      'Aizstāj servera norādīto URI atkarībā no saskarnes vai klienta IP adreses.';

  @override
  String get adminNetworkingInternalUri => 'Iekšējais URI';

  @override
  String get adminNetworkingInternalUriHelp =>
      'Publicētais servera URI iekšējai piekļuvei.';

  @override
  String get adminNetworkingExternalUri => 'Ārējais URI';

  @override
  String get adminNetworkingExternalUriHelp =>
      'Publicētais servera URI ārējai piekļuvei.';

  @override
  String get adminNetworkingOtherPublishedUris => 'Citi publicētie URI';

  @override
  String get adminNetworkingOtherPublishedUrisHelp =>
      'URI vienam apakštīklam vai saskarnei formātā subnet=URI.';

  @override
  String get adminBackupsHelp =>
      'Izveidojiet un atjaunojiet servera momentuzņēmumus. Tajos var iekļaut datubāzi, metadatus, subtitrus un pārtīšanas priekšskatījuma attēlus.';

  @override
  String get adminBackupDisclaimer =>
      'Atkarībā no bibliotēkas izmēra dublēšana var ilgt kādu brīdi.';

  @override
  String get adminBackupTasksWarningTitle => 'Darbojas ieplānotie uzdevumi';

  @override
  String get adminBackupTasksWarning =>
      'Pirms dublējuma izveides apturiet šos uzdevumus vai uzgaidiet, līdz tie tiks pabeigti.';

  @override
  String get adminBackupArchiveNotFound =>
      'Serveris nevarēja atrast šo dublējuma arhīvu.';

  @override
  String get adminRestoreInProgress => 'Notiek atjaunošana';

  @override
  String get adminRestoreWaitingForServer =>
      'Gaida, līdz serveris atkal būs pieejams.';

  @override
  String get adminRestoreSucceeded => 'Atjaunošana pabeigta';

  @override
  String get adminLogWatch => 'Skatīties';

  @override
  String get adminLogStopWatching => 'Pārtraukt uzraudzību';

  @override
  String get adminPluginInstallConfirmTitle =>
      'Apstiprināt spraudņa instalēšanu';

  @override
  String get adminPluginInstallDisclaimer =>
      'Trešās puses spraudņa instalēšana ir saistīta ar riskiem. Tas var saturēt nestabilu vai ļaunprātīgu kodu un jebkurā brīdī mainīties. Instalējiet spraudņus tikai no uzticamiem autoriem un pārliecinieties, ko tie var darīt, piemēram, sūtīt vaicājumus ārējiem pakalpojumiem, palēnināt bibliotēkas skenēšanu vai pievienot fona uzdevumus.';

  @override
  String get adminGroupOverview => 'Pārskats';

  @override
  String get adminGroupLibrary => 'Bibliotēka';

  @override
  String get adminGroupPlayback => 'Atskaņošana';

  @override
  String get adminGroupPeople => 'Cilvēki';

  @override
  String get adminGroupSystem => 'Sistēma';

  @override
  String get adminAreasLabel => 'Administratora sadaļas';

  @override
  String get adminPagesLabel => 'Lapas';

  @override
  String get adminPageDescDashboard =>
      'Servera stāvoklis, sesijas un nesenās darbības';

  @override
  String get adminPageDescAnalytics => 'Bibliotēku izmēri, kodeki un formāti';

  @override
  String get adminPageDescActivity => 'Viss, kas noticis serverī';

  @override
  String get adminPageDescTasks => 'Skenēšana, tīrīšana un to palaidēji';

  @override
  String get adminPageDescLibraries => 'Mapes, skeneri un metadatu ieguvēji';

  @override
  String get adminPageDescDisplay => 'Kā bibliotēkas tiek rādītas lietotājiem';

  @override
  String get adminPageDescMetadata => 'Noklusējuma valoda, valsts un attēli';

  @override
  String get adminPageDescNfo => 'Kodi NFO lasīšana un saglabāšana';

  @override
  String get adminPageDescLiveTv => 'Uztvērēji, TV ceļveža dati un ieraksti';

  @override
  String get adminPageDescTranscoding =>
      'Aparatūras paātrinājums, kodētāji, toņu kartēšana';

  @override
  String get adminPageDescResume =>
      'Kad vienumi tiek uzskatīti par sāktiem vai atskaņotiem';

  @override
  String get adminPageDescStreaming => 'Attālā bitu ātruma ierobežojums';

  @override
  String get adminPageDescTrickplay => 'Pārtīšanas priekšskatījuma sīktēli';

  @override
  String get adminPageDescUsers => 'Konti, piekļuve un vecāku kontrole';

  @override
  String get adminPageDescDevices => 'Pieslēgtās ierīces un to nosaukumi';

  @override
  String get adminPageDescApiKeys => 'Atslēgas lietotnēm un skriptiem';

  @override
  String get adminPageDescSettings =>
      'Servera nosaukums, valoda, ceļi, veiktspēja';

  @override
  String get adminPageDescBranding =>
      'Pieteikšanās ziņojums, pielāgots CSS, ielādes ekrāns';

  @override
  String get adminPageDescNetworking => 'Porti, HTTPS, LAN un attālā piekļuve';

  @override
  String get adminPageDescPlugins => 'Instalētie spraudņi un katalogs';

  @override
  String get adminPageDescRepositories => 'No kurienes tiek iegūti spraudņi';

  @override
  String get adminPageDescBackups => 'Izveidot un atjaunot servera dublējumus';

  @override
  String get adminPageDescLogs => 'Servera žurnālfaili';

  @override
  String adminSearchSettingsHint(int count) {
    return 'Meklēt $count iestatījumos';
  }

  @override
  String get adminSearchNoResults => 'Neviens iestatījums neatbilst';

  @override
  String get adminSearchClear => 'Notīrīt meklēšanu';

  @override
  String get adminUnsavedChanges => 'Nesaglabātas izmaiņas';

  @override
  String get adminDiscard => 'Atmest';

  @override
  String get adminLeaveTitle => 'Atmest nesaglabātās izmaiņas?';

  @override
  String get adminLeaveMessage => 'Izmaiņas šajā lapā vēl nav saglabātas.';

  @override
  String get adminKeepEditing => 'Turpināt rediģēšanu';

  @override
  String get adminDashboardLoadFailed =>
      'Neizdevās ielādēt informācijas paneli';

  @override
  String get adminMediaOverview => 'Plašsaziņas līdzekļu pārskats';

  @override
  String get adminMediaTotalsError =>
      'Nevarēja ielādēt servera multivides kopsummas.';

  @override
  String get adminMediaOverviewSubtitle =>
      'Īsa informācija par to, cik daudz satura ir šajā serverī.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'Pieejami spraudņa atjauninājumi: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'Spraudņi, kuriem nepieciešama restartēšana: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'Neizdevās ieplānotie uzdevumi: $count';
  }

  @override
  String get analyticsMediaDistribution => 'Mediju izplatīšana';

  @override
  String get analyticsVideoCodecs => 'Video kodeki';

  @override
  String get analyticsAudioCodecs => 'Audio kodeki';

  @override
  String get analyticsContainers => 'Konteineri';

  @override
  String get analyticsTopGenres => 'Populārākie žanri';

  @override
  String get analyticsReleaseYears => 'Izlaiduma gadi';

  @override
  String get analyticsContentRatings => 'Satura vērtējumi';

  @override
  String get analyticsRuntimeBuckets => 'Izpildes laika segmenti';

  @override
  String get analyticsFileFormats => 'Failu formāti';

  @override
  String get analyticsNoData => 'Dati nav pieejami.';

  @override
  String get adminServerInfo => 'Servera informācija';

  @override
  String get adminRestartPending => 'Restartēšana gaida';

  @override
  String get adminServerPaths => 'Servera ceļi';

  @override
  String get adminServerActions => 'Servera darbības';

  @override
  String get adminRestartServer => 'Restartējiet serveri';

  @override
  String get adminShutdownServer => 'Izslēgšanas serveris';

  @override
  String get adminLibraryScanStarted => 'Sākta bibliotēkas skenēšana';

  @override
  String errorGeneric(String error) {
    return 'Kļūda: $error';
  }

  @override
  String get adminServerRebootInProgress => 'Notiek servera atsāknēšana';

  @override
  String get adminServerRebootMessage =>
      'Notiek servera atsāknēšana, lūdzu, restartējiet Moonfin';

  @override
  String get adminActiveSessions => 'Aktīvās sesijas';

  @override
  String get adminSessionsLoadFailed => 'Neizdevās ielādēt sesijas';

  @override
  String get adminNoActiveSessions => 'Nav aktīvu sesiju';

  @override
  String get adminRecentActivity => 'Pēdējā darbība';

  @override
  String get adminNoRecentActivity => 'Nav pēdējo darbību';

  @override
  String adminCommandFailed(String error) {
    return 'Komanda neizdevās: $error';
  }

  @override
  String get adminSendMessage => 'Nosūtīt ziņu';

  @override
  String get adminMessageTextHint => 'Ziņas teksts';

  @override
  String get adminSetVolume => 'Iestatīt skaļumu';

  @override
  String get sessionPrev => 'Iepriekšējā';

  @override
  String get sessionRewind => 'Attīt atpakaļ';

  @override
  String get sessionForward => 'Patīt uz priekšu';

  @override
  String get sessionNext => 'Nākamais';

  @override
  String get sessionVolumeDown => 'Skaļ. –';

  @override
  String get sessionVolumeUp => 'Skaļ. +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'Tagad spēlē';

  @override
  String get volume => 'Skaļums';

  @override
  String get actions => 'Darbības';

  @override
  String get videoCodec => 'Video kodeks';

  @override
  String get audioCodec => 'Audio kodeks';

  @override
  String get hwAccel => 'Aparat. paātrin.';

  @override
  String get completion => 'Pabeigšana';

  @override
  String get adminClearDates => 'Skaidri datumi';

  @override
  String get adminActivitySeverityAll => 'Visi nopietnības līmeņi';

  @override
  String get adminActivityDateRange => 'Datumu diapazons';

  @override
  String adminActivityLoadFailed(String error) {
    return 'Neizdevās ielādēt darbību žurnālu: $error';
  }

  @override
  String get adminNoActivityEntries => 'Nav darbību ierakstu';

  @override
  String get adminEditDeviceName => 'Rediģēt ierīces nosaukumu';

  @override
  String get adminCustomName => 'Pielāgots nosaukums';

  @override
  String get adminDeviceNameUpdated => 'Ierīces nosaukums ir atjaunināts';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'Neizdevās atjaunināt ierīci: $error';
  }

  @override
  String get adminDeleteDevice => 'Dzēst ierīci';

  @override
  String get adminDeviceDeleted => 'Ierīce izdzēsta';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'Neizdevās izdzēst ierīci: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'Noņemt ierīci “$name”? Lietotājam būs atkārtoti jāpierakstās šajā ierīcē.';
  }

  @override
  String get adminDeleteAllDevices => 'Dzēst visas ierīces';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return 'Noņemt ierīces ($count)? Skartajiem lietotājiem būs atkārtoti jāpierakstās. Jūsu pašreizējā ierīce netiks skarta.';
  }

  @override
  String get adminDevicesDeletedAll => 'Ierīces noņemtas';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'Dažas ierīces noņemtas; $count nevarēja noņemt.';
  }

  @override
  String get adminDevicesLoadFailed => 'Neizdevās ielādēt ierīces';

  @override
  String get adminSearchDevices => 'Meklēt ierīces';

  @override
  String get adminThisDevice => 'Šī Ierīce';

  @override
  String get adminEditName => 'Rediģēt nosaukumu';

  @override
  String get adminLibrariesLoadFailed => 'Neizdevās ielādēt bibliotēkas';

  @override
  String get adminNoLibraries => 'Nav konfigurēta neviena bibliotēka';

  @override
  String get adminScanAllLibraries => 'Skenējiet visas bibliotēkas';

  @override
  String get adminAddLibrary => 'Pievienot bibliotēku';

  @override
  String adminScanFailed(String error) {
    return 'Neizdevās sākt skenēšanu: $error';
  }

  @override
  String get adminRenameLibrary => 'Pārdēvēt bibliotēku';

  @override
  String get adminNewName => 'Jauns nosaukums';

  @override
  String adminLibraryRenamed(String name) {
    return 'Bibliotēka pārdēvēta par $name';
  }

  @override
  String adminRenameFailed(String error) {
    return 'Neizdevās pārdēvēt: $error';
  }

  @override
  String get adminDeleteLibrary => 'Dzēst bibliotēku';

  @override
  String adminLibraryDeleted(String name) {
    return 'Bibliotēka \"$name\" ir izdzēsta';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'Neizdevās izdzēst bibliotēku: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'Neizdevās pievienot ceļu: $error';
  }

  @override
  String get adminRemovePath => 'Noņemt ceļu';

  @override
  String adminRemovePathConfirm(String path) {
    return 'Vai noņemt \"$path\" no šīs bibliotēkas?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'Neizdevās noņemt ceļu: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'Neizdevās ielādēt bibliotēku';

  @override
  String get adminNoMediaPaths => 'Nav konfigurēti multivides ceļi';

  @override
  String get adminAddPath => 'Pievienot ceļu';

  @override
  String get adminBrowseFilesystem => 'Pārlūkot servera failu sistēmu:';

  @override
  String get adminPreferredMetadataLanguage => 'Vēlamā metadatu valoda';

  @override
  String get adminMetadataLanguageHint => 'piem. lv, de, fr';

  @override
  String get adminMetadataCountryCode => 'Metadatu valsts kods';

  @override
  String get adminMetadataCountryHint => 'piem. ASV, DE, FR';

  @override
  String get adminLibraryTabPaths => 'Ceļi';

  @override
  String get adminLibraryTabOptions => 'Opcijas';

  @override
  String get adminLibraryTabDownloaders => 'Lejupielādes avoti';

  @override
  String get adminLibMetadataSavers => 'Metadatu saglabātāji';

  @override
  String get adminLibSubtitleDownloaders => 'Subtitru lejupielādes avoti';

  @override
  String get adminLibLyricDownloaders => 'Dziesmu tekstu lejupielādes avoti';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'Metadatu lejupielādes avoti: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'Attēlu avoti: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'Šis serveris nepiedāvā lejupielādes avotus šāda veida bibliotēkai.';

  @override
  String get adminLibrarySectionGeneral => 'Vispārīgi';

  @override
  String get adminLibrarySectionMetadata => 'Metadati';

  @override
  String get adminLibrarySectionEmbedded => 'Iegultā informācija';

  @override
  String get adminLibrarySectionSubtitles => 'Subtitri';

  @override
  String get adminLibrarySectionImages => 'Attēli';

  @override
  String get adminLibrarySectionSeries => 'Seriāli';

  @override
  String get adminLibrarySectionMusic => 'Mūzika';

  @override
  String get adminLibrarySectionMovies => 'Filmas';

  @override
  String get adminLibRealtimeMonitor => 'Iespējot uzraudzību reāllaikā';

  @override
  String get adminLibRealtimeMonitorHint =>
      'Noteikt failu izmaiņas un apstrādāt tās automātiski.';

  @override
  String get adminLibEnablePhotos => 'Rādīt fotoattēlus';

  @override
  String get adminLibSaveLocalMetadata =>
      'Saglabāt vāka attēlus multivides mapēs';

  @override
  String get adminLibRefreshInterval => 'Automātiska metadatu atsvaidzināšana';

  @override
  String get adminLibRefreshNever => 'Nekad';

  @override
  String get adminLibDefault => 'Noklusējums';

  @override
  String get adminLibDisplayTitle => 'Attēlošana';

  @override
  String get adminLibDisplaySection => 'Bibliotēkas attēlošana';

  @override
  String get adminLibFolderView =>
      'Rādīt mapju skatu ar vienkāršām multivides mapēm';

  @override
  String get adminLibSpecialsInSeasons =>
      'Rādīt speciālās epizodes tajās sezonās, kurās tās tika rādītas';

  @override
  String get adminLibGroupMovies => 'Grupēt filmas kolekcijās';

  @override
  String get adminLibGroupShows => 'Grupēt seriālus kolekcijās';

  @override
  String get adminLibExternalSuggestions => 'Rādīt ārējo saturu ieteikumos';

  @override
  String get adminLibDateAddedSection => 'Pievienošanas datuma darbība';

  @override
  String get adminLibDateAddedLabel => 'Pievienošanas datumu ņemt no';

  @override
  String get adminLibDateAddedImport => 'Bibliotēkā skenēšanas datums';

  @override
  String get adminLibDateAddedFile => 'Faila izveides datums';

  @override
  String get adminLibMetadataTitle => 'Metadati un attēli';

  @override
  String get adminLibMetadataLangSection => 'Vēlamā metadatu valoda';

  @override
  String get adminLibChaptersSection => 'Nodaļas';

  @override
  String get adminLibDummyChapterDuration => 'Fiktīvo nodaļu ilgums (sekundēs)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'To nodaļu ilgums, kas ģenerētas multividei bez nodaļām. Iestatiet 0, lai atspējotu.';

  @override
  String get adminLibChapterImageResolution => 'Nodaļu attēlu izšķirtspēja';

  @override
  String get adminLibNfoTitle => 'NFO iestatījumi';

  @override
  String get adminLibNfoHelp =>
      'NFO metadati ir saderīgi ar Kodi un līdzīgām lietotnēm. Iestatījumi attiecas uz visām bibliotēkām, kas saglabā NFO metadatus.';

  @override
  String get adminLibKodiUser =>
      'Lietotājs, kura skatīšanās dati tiks saglabāti NFO failos';

  @override
  String get adminLibSaveImagePaths => 'Saglabāt attēlu ceļus NFO failos';

  @override
  String get adminLibPathSubstitution =>
      'Iespējot ceļu aizstāšanu NFO attēlu ceļiem';

  @override
  String get adminLibExtraThumbs =>
      'Kopēt extrafanart attēlus mapē extrathumbs';

  @override
  String get adminLibNone => 'Nav';

  @override
  String adminLibRefreshDays(int days) {
    return '$days d.';
  }

  @override
  String get adminLibEmbeddedTitles => 'Izmantot iegultos nosaukumus';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'Izmantot iegultos papildmateriālu nosaukumus';

  @override
  String get adminLibEmbeddedEpisodeInfos =>
      'Izmantot iegulto epizožu informāciju';

  @override
  String get adminLibAllowEmbeddedSubtitles => 'Atļaut iegultos subtitrus';

  @override
  String get adminLibEmbeddedAllowAll => 'Atļaut visus';

  @override
  String get adminLibEmbeddedAllowText => 'Tikai tekstu';

  @override
  String get adminLibEmbeddedAllowImage => 'Tikai attēlus';

  @override
  String get adminLibEmbeddedAllowNone => 'Nav';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'Izlaist lejupielādi, ja ir iegultie subtitri';

  @override
  String get adminLibSkipIfAudioMatches =>
      'Izlaist lejupielādi, ja audio celiņa valoda sakrīt ar lejupielādes valodu';

  @override
  String get adminLibRequirePerfectMatch =>
      'Pieprasīt precīzu subtitru atbilstību';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'Saglabāt subtitrus multivides mapēs';

  @override
  String get adminLibChapterImageExtraction => 'Iegūt nodaļu attēlus';

  @override
  String get adminLibChapterImagesDuringScan =>
      'Iegūt nodaļu attēlus bibliotēkas skenēšanas laikā';

  @override
  String get adminLibTrickplayExtraction =>
      'Iespējot Trickplay attēlu iegūšanu';

  @override
  String get adminLibTrickplayDuringScan =>
      'Iegūt Trickplay attēlus bibliotēkas skenēšanas laikā';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'Saglabāt Trickplay attēlus multivides mapēs';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'Automātiski apvienot seriālus, kas izvietoti vairākās mapēs';

  @override
  String get adminLibSeasonZeroName => 'Nulltās sezonas attēlojamais nosaukums';

  @override
  String get adminLibLufsScan => 'Iespējot LUFS skenēšanu audio normalizēšanai';

  @override
  String get adminLibPreferNonstandardArtist =>
      'Dot priekšroku nestandarta izpildītāju tagam';

  @override
  String get adminLibAutoAddToCollection =>
      'Automātiski pievienot filmas kolekcijām';

  @override
  String get adminLibraryNameRequired => 'Jānorāda bibliotēkas nosaukums';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'Neizdevās izveidot bibliotēku: $error';
  }

  @override
  String get adminLibraryName => 'Bibliotēkas nosaukums';

  @override
  String get adminSelectedPaths => 'Atlasītie ceļi:';

  @override
  String get adminCreateLibrary => 'Izveidot bibliotēku';

  @override
  String get paths => 'Ceļi:';

  @override
  String get adminDisableUser => 'Atspējot lietotāju';

  @override
  String get adminEnableUser => 'Iespējot lietotāju';

  @override
  String adminDisableUserConfirm(String name) {
    return 'Vai atspējot $name? Viņi nevarēs pierakstīties.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return 'Vai iespējot $name? Viņi varēs pierakstīties vēlreiz.';
  }

  @override
  String adminUserDisabled(String name) {
    return 'Lietotājs \"$name\" ir atspējots';
  }

  @override
  String adminUserEnabled(String name) {
    return 'Lietotājs \"$name\" ir iespējots';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'Neizdevās atjaunināt lietotāja politiku: $error';
  }

  @override
  String get adminUsersLoadFailed => 'Neizdevās ielādēt lietotājus';

  @override
  String get adminSearchUsers => 'Meklēt lietotājus';

  @override
  String get adminEditUser => 'Rediģēt lietotāju';

  @override
  String get adminAddUser => 'Pievienot lietotāju';

  @override
  String adminUserCreateFailed(String error) {
    return 'Neizdevās izveidot lietotāju: $error';
  }

  @override
  String get adminCreateUser => 'Izveidot lietotāju';

  @override
  String get adminPasswordOptional => 'Parole (pēc izvēles)';

  @override
  String get adminUsernameRequired => 'Lietotājvārda lauks nedrīkst būt tukšs';

  @override
  String adminSaveFailed(String error) {
    return 'Neizdevās saglabāt: $error';
  }

  @override
  String get adminPasswordsMismatch => 'Paroles nesakrīt';

  @override
  String adminFailed(String error) {
    return 'Neizdevās: $error';
  }

  @override
  String get adminUserLoadFailed => 'Neizdevās ielādēt lietotāju';

  @override
  String get adminDeleteUser => 'Dzēst lietotāju';

  @override
  String get admin => 'Administrators';

  @override
  String get adminFullAccessWarning =>
      'Administratoriem ir pilnīga piekļuve serverim. Piešķiriet piesardzīgi.';

  @override
  String get administrator => 'Administrators';

  @override
  String get adminHiddenUser => 'Slēpts lietotājs';

  @override
  String get adminAllowMediaPlayback => 'Atļaut multivides atskaņošanu';

  @override
  String get adminAllowAudioTranscoding => 'Atļaut audio pārkodēšanu';

  @override
  String get adminAllowVideoTranscoding => 'Atļaut video pārkodēšanu';

  @override
  String get adminAllowRemuxing => 'Atļaut sajaukšanu';

  @override
  String get adminForceRemoteTranscoding =>
      'Piespiedu attālā avota pārkodēšana';

  @override
  String get adminAllowContentDownloading => 'Atļaut satura lejupielādi';

  @override
  String get adminAllowPublicSharing => 'Atļaut publisku kopīgošanu';

  @override
  String get adminAllowRemoteControl =>
      'Atļaut tālvadības pulti citiem lietotājiem';

  @override
  String get adminAllowSharedDeviceControl =>
      'Atļaut koplietotu ierīces vadību';

  @override
  String get adminAllowRemoteAccess => 'Atļaut attālo piekļuvi';

  @override
  String get adminLeaveEmptyNoLimit => 'Atstājiet tukšu bez ierobežojumiem';

  @override
  String get adminMaxActiveSessions => 'Maksimālais aktīvo sesiju skaits';

  @override
  String get adminAllowLiveTvAccess => 'Atļaut piekļuvi TV tiešraidei';

  @override
  String get adminAllowLiveTvManagement => 'Atļaut tiešraides pārvaldību';

  @override
  String get adminAllowCollectionManagement => 'Atļaut kolekcijas pārvaldību';

  @override
  String get adminAllowSubtitleManagement => 'Atļaut subtitru pārvaldību';

  @override
  String get adminAllowLyricManagement => 'Atļaut dziesmu tekstu pārvaldību';

  @override
  String get adminEnableAllLibraryAccess =>
      'Iespējot piekļuvi visām bibliotēkām';

  @override
  String get adminChangePassword => 'Mainīt paroli';

  @override
  String get adminNewPassword => 'Jauna parole';

  @override
  String get adminConfirmPassword => 'Apstipriniet paroli';

  @override
  String get adminSetPassword => 'Iestatīt paroli';

  @override
  String get adminResetPassword => 'Atiestatīt paroli';

  @override
  String get adminPasswordReset => 'Paroles atiestatīšana';

  @override
  String get adminPasswordUpdated => 'Parole atjaunināta';

  @override
  String get adminUserSettings => 'Lietotāja iestatījumi';

  @override
  String get adminLibraryAccess => 'Piekļuve bibliotēkai';

  @override
  String get adminEnableAllDevices => 'Iespējot piekļuvi visām ierīcēm';

  @override
  String get adminEnableAllChannels => 'Iespējot piekļuvi visiem kanāliem';

  @override
  String get adminParentalControl => 'Vecāku kontrole';

  @override
  String get adminMaxParentalRating =>
      'Maksimālais atļautais vecuma ierobežojums';

  @override
  String get adminMaxParentalRatingHint =>
      'Saturs ar augstāku ierobežojumu šim lietotājam tiks paslēpts.';

  @override
  String get adminParentalRatingNone => 'Nav';

  @override
  String get adminBlockUnratedItems =>
      'Bloķēt vienumus bez vecuma ierobežojuma informācijas vai ar neatpazītu informāciju';

  @override
  String get adminUnratedBook => 'Grāmatas';

  @override
  String get adminUnratedChannelContent => 'Kanāli';

  @override
  String get adminUnratedLiveTvChannel => 'Tiešraides TV';

  @override
  String get adminUnratedMovie => 'Filmas';

  @override
  String get adminUnratedMusic => 'Mūzika';

  @override
  String get adminUnratedTrailer => 'Treileri';

  @override
  String get adminUnratedSeries => 'Seriāli';

  @override
  String get adminAccessSchedules => 'Piekļuves grafiki';

  @override
  String get adminAccessSchedulesHint =>
      'Atļaut piekļuvi tikai turpmāk norādītajos grafika laikos. Ja grafiks nav iestatīts, piekļuve ir atļauta visu diennakti.';

  @override
  String get adminAddSchedule => 'Pievienot grafiku';

  @override
  String get adminScheduleDay => 'Diena';

  @override
  String get adminScheduleStart => 'Sākums';

  @override
  String get adminScheduleEnd => 'Beigas';

  @override
  String get adminDayEveryday => 'Katru dienu';

  @override
  String get adminDayWeekday => 'Darba diena';

  @override
  String get adminDayWeekend => 'Nedēļas nogale';

  @override
  String get adminDaySunday => 'Svētdiena';

  @override
  String get adminDayMonday => 'Pirmdiena';

  @override
  String get adminDayTuesday => 'Otrdiena';

  @override
  String get adminDayWednesday => 'Trešdiena';

  @override
  String get adminDayThursday => 'Ceturtdiena';

  @override
  String get adminDayFriday => 'Piektdiena';

  @override
  String get adminDaySaturday => 'Sestdiena';

  @override
  String get adminAllowedTags => 'Atļautie tagi';

  @override
  String get adminAllowedTagsHint =>
      'Tiek rādīts tikai saturs ar šiem tagiem. Atstājiet tukšu, lai atļautu visu.';

  @override
  String get adminBlockedTags => 'Bloķētie tagi';

  @override
  String get adminBlockedTagsHint =>
      'Saturs ar šiem tagiem šim lietotājam tiek paslēpts.';

  @override
  String get adminAddTag => 'Pievienot tagu';

  @override
  String get adminAuthProvider => 'Autentifikācijas nodrošinātājs';

  @override
  String get adminPasswordResetProvider =>
      'Paroles atiestatīšanas nodrošinātājs';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'Maksimālais neveiksmīgo pieteikšanās mēģinājumu skaits pirms bloķēšanas';

  @override
  String get adminLoginAttemptsHint =>
      'Iestatiet 0 noklusējuma vērtībai vai -1, lai atspējotu bloķēšanu.';

  @override
  String get adminSyncPlayAccess => 'SyncPlay piekļuve';

  @override
  String get adminSyncPlayCreateAndJoin =>
      'Atļaut veidot grupas un tām pievienoties';

  @override
  String get adminSyncPlayJoin => 'Atļaut pievienoties grupām';

  @override
  String get adminSyncPlayNone => 'Nav piekļuves';

  @override
  String get adminContentDeletionFolders => 'Atļaut satura dzēšanu no';

  @override
  String get adminResetPasswordWarning =>
      'Tas noņems paroli. Lietotājs varēs pieteikties bez paroles.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'Serveris atgrieza HTTP $status';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'Vai tiešām vēlaties dzēst $name?';
  }

  @override
  String adminUserDeleted(String name) {
    return 'Lietotājs \"$name\" ir izdzēsts';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'Neizdevās izdzēst lietotāju: $error';
  }

  @override
  String get adminCreateApiKey => 'Izveidojiet API atslēgu';

  @override
  String get adminAppName => 'Lietotnes nosaukums';

  @override
  String get adminApiKeyCreated => 'API atslēga ir izveidota';

  @override
  String get adminApiKeyCreatedNoToken =>
      'Atslēga ir veiksmīgi izveidota. Serveris neatdeva marķieri. Pārbaudiet servera API atslēgas.';

  @override
  String get adminKeyCopied => 'Atslēga ir kopēta starpliktuvē';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'Neizdevās izveidot atslēgu: $error';
  }

  @override
  String get adminKeyTokenMissing => 'Servera atbildē trūkst atslēgas marķiera';

  @override
  String get adminRevokeApiKey => 'Atsaukt API atslēgu';

  @override
  String adminRevokeKeyConfirm(String name) {
    return 'Vai atsaukt $name atslēgu?';
  }

  @override
  String get adminApiKeyRevoked => 'API atslēga atsaukta';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'Neizdevās atsaukt atslēgu: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'Neizdevās ielādēt API atslēgas';

  @override
  String get adminApiKeysTitle => 'API atslēgas';

  @override
  String get adminCreateKey => 'Izveidot atslēgu';

  @override
  String get adminNoApiKeys => 'Nav atrasta neviena API atslēga';

  @override
  String get adminUnknownApp => 'Nezināma lietotne';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'Tokens: $token\\nIzveidots: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'Izveidot dublējumu';

  @override
  String get adminBackupDatabase => 'Datubāze';

  @override
  String get adminBackupDatabaseAlways => 'Vienmēr iekļauts';

  @override
  String get adminBackupMetadata => 'Metadati';

  @override
  String get adminBackupSubtitles => 'Subtitri';

  @override
  String get adminBackupTrickplay => 'Trickplay attēli';

  @override
  String get adminCreatingBackup => 'Notiek dublējuma izveide...';

  @override
  String get adminBackupCreated => 'Dublējums ir veiksmīgi izveidots';

  @override
  String adminBackupCreateFailed(String error) {
    return 'Neizdevās izveidot dublējumu: $error';
  }

  @override
  String get adminBackupPathMissing => 'Servera atbildē trūkst rezerves ceļa';

  @override
  String adminBackupManifest(String name) {
    return 'Manifests: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'Neizdevās ielādēt manifestu: $error';
  }

  @override
  String get adminConfirmRestore => 'Apstipriniet Atjaunot';

  @override
  String get adminRestoringBackup => 'Notiek dublējuma atjaunošana...';

  @override
  String adminRestoreFailed(String error) {
    return 'Neizdevās atjaunot dublējumu: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'Neizdevās ielādēt dublējumus';

  @override
  String get adminCreateBackup => 'Izveidot dublējumu';

  @override
  String get adminNoBackups => 'Dublējumkopijas nav atrastas';

  @override
  String get adminViewDetails => 'Skatīt detaļas';

  @override
  String get restore => 'Atjaunot';

  @override
  String get adminLogsLoadFailed => 'Neizdevās ielādēt servera žurnālus';

  @override
  String get adminNoLogFiles => 'Nav atrasts neviens žurnālfails';

  @override
  String get adminLogCopied => 'Žurnāls ir kopēts starpliktuvē';

  @override
  String get adminSaveLogFile => 'Saglabājiet žurnāla failu';

  @override
  String adminSavedTo(String path) {
    return 'Saglabāts $path';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'Neizdevās saglabāt failu: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return 'Neizdevās ielādēt $fileName';
  }

  @override
  String get adminSearchInLog => 'Meklēt žurnālā';

  @override
  String get adminNoMatchingLines => 'Nav atbilstošu līniju';

  @override
  String adminTasksLoadFailed(String error) {
    return 'Neizdevās ielādēt uzdevumus: $error';
  }

  @override
  String get adminNoScheduledTasks => 'Nav atrasts neviens ieplānots uzdevums';

  @override
  String get adminNoTasksMatchFilter =>
      'Neviens uzdevums neatbilst pašreizējam filtram';

  @override
  String adminTaskStartFailed(String error) {
    return 'Neizdevās sākt uzdevumu: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'Neizdevās apturēt uzdevumu: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'Neizdevās ielādēt uzdevumu: $error';
  }

  @override
  String get adminRunNow => 'Skrien tūlīt';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'Neizdevās noņemt aktivizētāju: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'Neizdevās pievienot aktivizētāju: $error';
  }

  @override
  String get adminLastExecution => 'Pēdējā izpilde';

  @override
  String get adminTriggers => 'Trigeri';

  @override
  String get adminAddTrigger => 'Pievienot trigeri';

  @override
  String get adminNoTriggers => 'Nav konfigurēts neviens aktivizētājs';

  @override
  String get adminTriggerType => 'Trigera veids';

  @override
  String get adminNoLimit => 'Nav ierobežojumu';

  @override
  String adminHours(String hours) {
    return '$hours stunda(s)';
  }

  @override
  String get adminDayOfWeek => 'Nedēļas diena';

  @override
  String get adminSearchPlugins => 'Meklēt spraudņus...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'Neizdevās pārslēgt spraudni: $error';
  }

  @override
  String get adminUninstallPlugin => 'Atinstalējiet spraudni';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'Vai tiešām vēlaties atinstalēt \"$name\"?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'Neizdevās atinstalēt spraudni: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'Neizdevās instalēt pakotni: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'Neizdevās instalēt atjauninājumu: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'Neizdevās ielādēt spraudņus: $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'Neviens spraudnis neatbilst jūsu meklēšanas vaicājumam';

  @override
  String get adminNoPluginsInstalled => 'Nav instalēts neviens spraudnis';

  @override
  String adminInstallUpdate(String version) {
    return 'Instalējiet atjauninājumu (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'Neizdevās ielādēt katalogu: $error';
  }

  @override
  String get adminNoPackagesMatchSearch =>
      'Neviena pakotne neatbilst jūsu meklēšanas vaicājumam';

  @override
  String get adminNoPackagesAvailable => 'Paciņas nav pieejamas';

  @override
  String get adminExperimentalIntegration => 'Eksperimentālā integrācija';

  @override
  String get adminExperimentalWarning =>
      'Spraudņa iestatījumu integrācija joprojām ir eksperimentāla. Dažas iestatījumu lapas var netikt renderētas pareizi.';

  @override
  String get continueAction => 'Turpināt';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return '\"$name\" tiks noņemts pēc servera restartēšanas';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'Neizdevās atinstalēt: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return 'Notiek \"$name\" atjaunināšana uz v$version...';
  }

  @override
  String adminPluginLoadFailed(String error) {
    return 'Neizdevās ielādēt spraudni: $error';
  }

  @override
  String get adminPluginNotFound => 'Spraudnis nav atrasts';

  @override
  String adminPluginVersion(String version) {
    return 'Versija $version';
  }

  @override
  String get adminEnablePlugin => 'Iespējot spraudni';

  @override
  String get adminPluginSettingsPage => 'Spraudņa iestatījumu lapa';

  @override
  String get adminRevisionHistory => 'Pārskatīšanas vēsture';

  @override
  String get adminNoChangelog => 'Nav pieejams izmaiņu žurnāls.';

  @override
  String get adminRemoveRepository => 'Noņemt repozitoriju';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'Vai tiešām vēlaties noņemt \"$name\"?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'Neizdevās saglabāt krātuves: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'Neizdevās ielādēt krātuves: $error';
  }

  @override
  String get adminRepositoryNameHint => 'piem. Jellyfin Stable';

  @override
  String get adminRepositoryUrl => 'Repozitorija URL';

  @override
  String get adminAddEntry => 'Pievienot ierakstu';

  @override
  String get adminInvalidUrl => 'Nederīgs URL';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'Nevar ielādēt spraudņa iestatījumus: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return 'Nevarēja atvērt $uri';
  }

  @override
  String get adminOpenInBrowser => 'Atvērt pārlūkprogrammā';

  @override
  String get adminOpenExternally => 'Atvērt ārēji';

  @override
  String get adminGeneralSettings => 'Vispārīgi iestatījumi';

  @override
  String get adminServerName => 'Servera nosaukums';

  @override
  String get adminPreferredMetadataCountry => 'Vēlamā metadatu valsts';

  @override
  String get adminCachePath => 'Kešatmiņas ceļš';

  @override
  String get adminMetadataPath => 'Metadatu ceļš';

  @override
  String get adminLibraryScanConcurrency =>
      'Bibliotēkas skenēšanas vienlaicīgums';

  @override
  String get adminParallelImageEncodingLimit =>
      'Paralēlā attēla kodēšanas ierobežojums';

  @override
  String get adminSlowResponseThreshold => 'Lēnas reakcijas slieksnis (ms)';

  @override
  String get adminBrandingLoadFailed => 'Neizdevās ielādēt zīmola iestatījumus';

  @override
  String get adminLoginDisclaimer => 'Pieteikšanās atruna';

  @override
  String get adminLoginDisclaimerHint =>
      'HTML tiek parādīts zem pieteikšanās veidlapas';

  @override
  String get adminCustomCss => 'Pielāgots CSS';

  @override
  String get adminCustomCssHint =>
      'Pielāgots CSS, kas tiek lietots tīmekļa saskarnē';

  @override
  String get adminEnableSplashScreen => 'Iespējot uzplaiksnījumu ekrānu';

  @override
  String get adminStreamingLoadFailed =>
      'Neizdevās ielādēt straumēšanas iestatījumus';

  @override
  String get adminStreamingDescription =>
      'Iestatiet globālos straumēšanas bitu pārraides ātruma ierobežojumus attāliem savienojumiem.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'Attālā klienta bitu pārraides ātruma ierobežojums (Mb/s)';

  @override
  String get adminLeaveEmptyForUnlimited =>
      'Atstājiet tukšu vai 0, lai neierobežotu';

  @override
  String get adminPlaybackLoadFailed =>
      'Neizdevās ielādēt atskaņošanas iestatījumus';

  @override
  String get adminHardwareAcceleration => 'Aparatūras paātrinājums';

  @override
  String get adminVaapiDevice => 'VA-API ierīce';

  @override
  String get adminEnableHardwareEncoding => 'Iespējot aparatūras kodējumu';

  @override
  String get adminEnableHardwareDecoding => 'Iespējot aparatūras dekodēšanu:';

  @override
  String get adminEncodingThreads => 'Kodēšanas pavedieni';

  @override
  String get adminAutomatic => '0 = automātiski';

  @override
  String get adminTranscodingTempPath => 'Pārkodēšanas temp ceļš';

  @override
  String get adminEnableFallbackFont => 'Iespējot atkāpšanās fontu';

  @override
  String get adminFallbackFontPath => 'Atkāpšanās fonta ceļš';

  @override
  String get adminAllowSegmentDeletion => 'Atļaut segmenta dzēšanu';

  @override
  String get adminSegmentKeepSeconds => 'Segmenta saglabāšana (sekundēs)';

  @override
  String get adminThrottleBuffering => 'Droseles buferizācija';

  @override
  String get adminTrickplayLoadFailed =>
      'Neizdevās ielādēt Trickplay iestatījumus';

  @override
  String get adminEnableHardwareAcceleration =>
      'Iespējot aparatūras paātrinājumu';

  @override
  String get adminEnableKeyFrameExtraction =>
      'Iespējot tikai atslēgas rāmja izvilkšanu';

  @override
  String get adminKeyFrameSubtitle => 'Ātrāka, bet zemāka precizitāte';

  @override
  String get adminScanBehavior => 'Skenēšanas uzvedība';

  @override
  String get adminProcessPriority => 'Procesa prioritāte';

  @override
  String get adminImageSettings => 'Attēla iestatījumi';

  @override
  String get adminIntervalMs => 'Intervāls (ms)';

  @override
  String get adminCaptureFrameSubtitle => 'Cik bieži uzņemt kadrus';

  @override
  String get adminWidthResolutions => 'Platuma izšķirtspējas';

  @override
  String get adminTileWidth => 'Flīžu platums';

  @override
  String get adminTileHeight => 'Flīžu augstums';

  @override
  String get adminQualitySubtitle =>
      'Zemākas vērtības = labāka kvalitāte, lielāki faili';

  @override
  String get adminProcessThreads => 'Apstrādājiet pavedienus';

  @override
  String get adminResumeLoadFailed =>
      'Neizdevās ielādēt atsākšanas iestatījumus';

  @override
  String get adminResumeDescription =>
      'Konfigurējiet, kad saturs ir jāatzīmē kā daļēji vai pilnībā atskaņots.';

  @override
  String get adminMinResumePercentage => 'Minimālais atsākšanas procents';

  @override
  String get adminMinResumeSubtitle =>
      'Lai saglabātu progresu, saturs ir jāatskaņo, pārsniedzot šo procentuālo daļu';

  @override
  String get adminMaxResumePercentage => 'Maksimālais atsākšanas procents';

  @override
  String get adminMaxResumeSubtitle =>
      'Pēc šī procentuālā daudzuma saturs tiek uzskatīts par pilnībā atskaņotu';

  @override
  String get adminMinResumeDuration =>
      'Minimālais atsākšanas ilgums (sekundēs)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'Vienumus, kas ir īsāki par šo, nevar atsākt';

  @override
  String get adminMinAudiobookResume =>
      'Minimālais audiogrāmatas atsākšanas procents';

  @override
  String get adminMaxAudiobookResume =>
      'Maksimālais audiogrāmatas atsākšanas procents';

  @override
  String get adminNetworkingLoadFailed =>
      'Neizdevās ielādēt tīkla iestatījumus';

  @override
  String get adminNetworkingWarning =>
      'Lai veiktu izmaiņas tīkla iestatījumos, var būt nepieciešama servera restartēšana.';

  @override
  String get adminEnableRemoteAccess => 'Iespējot attālo piekļuvi';

  @override
  String get ports => 'Ostas';

  @override
  String get adminHttpPort => 'HTTP ports';

  @override
  String get adminHttpsPort => 'HTTPS ports';

  @override
  String get adminPublicHttpsPort => 'Publisks HTTPS ports';

  @override
  String get adminBaseUrl => 'Pamata URL';

  @override
  String get adminBaseUrlHint => 'piem. /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'Iespējot HTTPS';

  @override
  String get adminLocalNetwork => 'Vietējais tīkls';

  @override
  String get adminLocalNetworkAddresses => 'Vietējā tīkla adreses';

  @override
  String get adminKnownProxies => 'Zināmi starpniekserveri';

  @override
  String get adminRemoteIpFilter => 'Attālais IP filtrs';

  @override
  String get adminRemoteIpFilterEntries => 'Attālais IP filtrs';

  @override
  String get adminCertificatePath => 'Sertifikāta ceļš';

  @override
  String get whitelist => 'Baltais saraksts';

  @override
  String get blacklist => 'Melnais saraksts';

  @override
  String get notSet => 'Nav iestatīts';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'Neizdevās ielādēt metadatus: $error';
  }

  @override
  String get adminRefreshMetadata => 'Atsvaidziniet metadatus';

  @override
  String get recursive => 'Rekursīvs';

  @override
  String get adminReplaceAllMetadata => 'Aizstāt visus metadatus';

  @override
  String get adminMetadataRefreshRequested =>
      'Pieprasīta metadatu atsvaidzināšana';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'Neizdevās atsvaidzināt metadatus: $error';
  }

  @override
  String get adminNoRemoteMatches =>
      'Nav atrasta neviena attālināta atbilstība';

  @override
  String get adminRemoteResults => 'Attālinātie rezultāti';

  @override
  String get adminRemoteMetadataApplied => 'Lietoti attālie metadati';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'Attālā meklēšana neizdevās: $error';
  }

  @override
  String get adminUpdateContentType => 'Atjaunināt satura veidu';

  @override
  String get adminContentType => 'Satura veids';

  @override
  String get adminContentTypeUpdated => 'Satura veids atjaunināts';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'Neizdevās atjaunināt satura veidu: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'Neizdevās ielādēt metadatu redaktoru';

  @override
  String get adminNoPeopleEntries => 'Nav personu ierakstu';

  @override
  String get adminNoExternalIds => 'Ārējie ID nav pieejami';

  @override
  String adminImageUpdated(String imageType) {
    return '$imageType attēls ir atjaunināts';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'Neizdevās lejupielādēt attēlu: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'Neatbalstīts attēla formāts';

  @override
  String get adminImageReadFailed => 'Neizdevās nolasīt atlasīto attēlu';

  @override
  String adminImageUploaded(String imageType) {
    return '$imageType attēls ir augšupielādēts';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'Neizdevās augšupielādēt attēlu: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return 'Dzēst $imageType attēlu';
  }

  @override
  String adminImageDeleted(String imageType) {
    return '$imageType attēls ir izdzēsts';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'Neizdevās izdzēst attēlu: $error';
  }

  @override
  String get adminAllProviders => 'Visi pakalpojumu sniedzēji';

  @override
  String get adminNoRemoteImages => 'Nav atrasts neviens attālais attēls';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'Uztvērēja atklāšana neizdevās: $error';
  }

  @override
  String get adminTunerTypeM3u => 'M3U uztvērējs';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'Fails vai URL';

  @override
  String get adminTunerIpAddress => 'Uztvērēja IP adrese';

  @override
  String get adminTunerFriendlyName => 'Draudzīgais nosaukums';

  @override
  String get adminTunerUserAgent => 'Lietotāja aģents';

  @override
  String get adminTunerCount => 'Vienlaicīgo savienojumu ierobežojums';

  @override
  String get adminTunerCountHelp =>
      'Maksimālais straumju skaits, ko uztvērējs atļauj vienlaikus. Iestatiet 0, lai būtu neierobežots.';

  @override
  String get adminTunerFallbackBitrate =>
      'Rezerves maksimālais straumēšanas bitu ātrums';

  @override
  String get adminTunerImportFavoritesOnly => 'Importēt tikai izlases kanālus';

  @override
  String get adminTunerAllowHwTranscoding => 'Atļaut aparatūras pārkodēšanu';

  @override
  String get adminTunerAllowFmp4 => 'Atļaut fMP4 pārkodēšanas konteineru';

  @override
  String get adminTunerAllowStreamSharing => 'Atļaut straumes koplietošanu';

  @override
  String get adminTunerEnableStreamLooping => 'Iespējot straumes atkārtošanu';

  @override
  String get adminTunerIgnoreDts => 'Ignorēt DTS';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'Nolasīt ievadi ar dabisko kadru nomaiņas ātrumu';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'Fails vai URL';

  @override
  String get adminXmltvMoviePrefix => 'Filmu prefikss';

  @override
  String get adminXmltvMovieCategories => 'Filmu kategorijas';

  @override
  String get adminXmltvCategoriesHelp =>
      'Vairākas kategorijas atdaliet ar vertikālu svītru.';

  @override
  String get adminXmltvKidsCategories => 'Bērnu kategorijas';

  @override
  String get adminXmltvNewsCategories => 'Ziņu kategorijas';

  @override
  String get adminXmltvSportsCategories => 'Sporta kategorijas';

  @override
  String get adminSdUsername => 'Lietotājvārds';

  @override
  String get adminSdPassword => 'Parole';

  @override
  String get adminSdCountry => 'Valsts';

  @override
  String get adminSdCountrySelect => 'Izvēlieties valsti';

  @override
  String get adminSdPostalCode => 'Pasta indekss';

  @override
  String get adminEnableAllTuners => 'Iespējot visus uztvērējus';

  @override
  String adminTunerRemoveFailed(String error) {
    return 'Neizdevās noņemt uztvērēju: $error';
  }

  @override
  String adminProviderRemoveFailed(String error) {
    return 'Neizdevās noņemt pakalpojumu sniedzēju: $error';
  }

  @override
  String get adminSeriesRecordingPath => 'Sērijas ierakstīšanas ceļš';

  @override
  String get adminMovieRecordingPath => 'Filmu ierakstīšanas ceļš';

  @override
  String get adminGuideDaysAuto => 'Automātiski';

  @override
  String get adminRecordingPostProcessor =>
      'Pēcapstrādes lietojumprogrammas ceļš';

  @override
  String get adminRecordingPostProcessorArgs => 'Pēcapstrādes argumenti';

  @override
  String get adminSaveRecordingNfo => 'Saglabāt ierakstu NFO metadatus';

  @override
  String get adminSaveRecordingImages => 'Saglabāt ierakstu attēlus';

  @override
  String get adminLiveTvSectionPaths => 'Ierakstīšanas ceļi';

  @override
  String get adminLiveTvSectionPostProcessing => 'Pēcapstrāde';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'Neizdevās saglabāt iestatījumus: $error';
  }

  @override
  String get adminLiveTvLoadFailed =>
      'Neizdevās ielādēt TV tiešraides administrāciju';

  @override
  String get adminTunerDevices => 'Uztvērēja ierīces';

  @override
  String get adminNoTunerHosts =>
      'Nav konfigurēts neviens uztvērēja saimniekdators';

  @override
  String get adminGuideProviders => 'Ceļvežu sniedzēji';

  @override
  String get adminGuideRefreshStarted =>
      'Uzsākta programmas datu atsvaidzināšana';

  @override
  String get adminGuideRefreshUnavailable =>
      'Programmas atsvaidzināšanas uzdevums šajā serverī nav pieejams.';

  @override
  String get adminNoListingProviders =>
      'Nav konfigurēts neviens ierakstu nodrošinātājs';

  @override
  String get adminSettingsSaved => 'Iestatījumi saglabāti';

  @override
  String get adminBackupsNotAvailable =>
      'Dublējumkopijas šajā servera versijā nav pieejamas.';

  @override
  String get adminRestoreWarning1 =>
      'Atjaunojot, VISI pašreizējie servera dati tiks aizstāti ar rezerves datiem.';

  @override
  String get adminRestoreWarning2 =>
      'Pašreizējie servera iestatījumi, lietotāji un bibliotēkas dati tiks pārrakstīti.';

  @override
  String get adminRestoreWarning3 =>
      'Pēc atjaunošanas serveris tiks restartēts.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'Vai atjaunot dublējumu $name tūlīt?';
  }

  @override
  String get adminBackupsTitle => 'Dublējumkopijas';

  @override
  String get adminUnknownDate => 'Nezināms datums';

  @override
  String get adminUnnamedBackup => 'Dublējums bez nosaukuma';

  @override
  String get adminApply => 'Lietot';

  @override
  String get adminLogsTitle => 'Servera žurnāli';

  @override
  String get adminLogsNewestFirst => 'Jaunākie vispirms';

  @override
  String get adminLogsOldestFirst => 'Vecākais pirmais';

  @override
  String get adminLogsJustNow => 'Tikai tagad';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return 'Pirms $minutes@min';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return 'Pirms $hours@h';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return '${days}d pirms';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return 'Neizdevās ielādēt $fileName';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count atbilst';
  }

  @override
  String get adminLogViewerNoMatches => 'Nav atbilstošu līniju';

  @override
  String get adminMetadataEditorTitle => 'Metadatu redaktors';

  @override
  String get adminMetadataIdentify => 'Identificēt';

  @override
  String get adminMetadataType => 'Tips';

  @override
  String get adminMetadataDetails => 'Sīkāka informācija';

  @override
  String get adminMetadataExternalIds => 'Ārējie ID';

  @override
  String get adminMetadataImages => 'Attēli';

  @override
  String get adminMetadataFieldTitle => 'Nosaukums';

  @override
  String get adminMetadataFieldSortTitle => 'Kārtot virsrakstu';

  @override
  String get adminMetadataFieldOriginalTitle => 'Oriģinālais nosaukums';

  @override
  String get adminMetadataFieldPremiereDate =>
      'Pirmizrādes datums (GGGG-MM-DD)';

  @override
  String get adminMetadataFieldEndDate => 'Beigu datums (GGGG-MM-DD)';

  @override
  String get adminMetadataFieldProductionYear => 'Ražošanas gads';

  @override
  String get adminMetadataFieldOfficialRating => 'Oficiālais vērtējums';

  @override
  String get adminMetadataFieldCommunityRating => 'Kopienas vērtējums';

  @override
  String get adminMetadataFieldCriticRating => 'Kritiķu vērtējums';

  @override
  String get adminMetadataFieldCustomRating => 'Pielāgots vērtējums';

  @override
  String get adminMetadataFieldTagline => 'Sauklis';

  @override
  String get adminMetadataFieldOverview => 'Pārskats';

  @override
  String get adminMetadataFieldDisplayOrder => 'Attēlošanas secība';

  @override
  String get adminMetadataDisplayOrderAired => 'Pārraides secība';

  @override
  String get adminMetadataDisplayOrderOriginalAirDate =>
      'Sākotnējais pārraides datums';

  @override
  String get adminMetadataDisplayOrderAbsolute => 'Absolūts';

  @override
  String get adminMetadataDisplayOrderDvd => 'DVD';

  @override
  String get adminMetadataDisplayOrderDigital => 'Digitāli';

  @override
  String get adminMetadataDisplayOrderStoryArc => 'Sižeta līnija';

  @override
  String get adminMetadataDisplayOrderProduction => 'Ražošanas secība';

  @override
  String get adminMetadataDisplayOrderTv => 'TV';

  @override
  String get adminMetadataDisplayOrderAlternate => 'Alternatīvā secība';

  @override
  String get adminMetadataDisplayOrderRegional => 'Reģionālā secība';

  @override
  String get adminMetadataDisplayOrderAlternateDvd => 'Alternatīvā DVD secība';

  @override
  String get adminMetadataDisplayOrderDateModified => 'Modificēšanas datums';

  @override
  String get adminMetadataDisplayOrderSortName => 'Kārtošanas nosaukums';

  @override
  String get adminMetadataDisplayOrderReleaseDate => 'Izlaišanas datums';

  @override
  String get adminMetadataSettings => 'Metadatu iestatījumi';

  @override
  String get adminMetadataDownloadLanguage => 'Vēlamā lejupielādes valoda';

  @override
  String get adminMetadataCountryRegion => 'Valsts/reģions';

  @override
  String get adminMetadataInheritHelp =>
      'Atstājiet izvēli „Noklusējums“, lai mantotu iestatījumu no augstākā līmeņa vienuma vai servera noklusējuma.';

  @override
  String get adminMetadataField3DFormat => '3D formāts';

  @override
  String get adminMetadataPersonKindActor => 'Aktieris';

  @override
  String get adminMetadataPersonKindDirector => 'Režisors';

  @override
  String get adminMetadataPersonKindComposer => 'Komponists';

  @override
  String get adminMetadataPersonKindWriter => 'Scenārists';

  @override
  String get adminMetadataPersonKindGuestStar => 'Viesaktieris';

  @override
  String get adminMetadataPersonKindProducer => 'Producents';

  @override
  String get adminMetadataPersonKindConductor => 'Diriģents';

  @override
  String get adminMetadataPersonKindLyricist => 'Teksta autors';

  @override
  String get adminMetadataPersonKindArranger => 'Aranžētājs';

  @override
  String get adminMetadataPersonKindEngineer => 'Skaņu inženieris';

  @override
  String get adminMetadataPersonKindMixer => 'Miksētājs';

  @override
  String get adminMetadataPersonKindRemixer => 'Remiksētājs';

  @override
  String get adminMetadataPersonKindCreator => 'Veidotājs';

  @override
  String get adminMetadataPersonKindArtist => 'Izpildītājs';

  @override
  String get adminMetadataPersonKindAlbumArtist => 'Albuma izpildītājs';

  @override
  String get adminMetadataPersonKindAuthor => 'Autors';

  @override
  String get adminMetadataPersonKindIllustrator => 'Ilustrators';

  @override
  String get adminMetadataPersonKindPenciller => 'Zīmētājs';

  @override
  String get adminMetadataPersonKindInker => 'Tušētājs';

  @override
  String get adminMetadataPersonKindColorist => 'Kolorists';

  @override
  String get adminMetadataPersonKindLetterer => 'Teksta noformētājs';

  @override
  String get adminMetadataPersonKindCoverArtist => 'Vāka mākslinieks';

  @override
  String get adminMetadataPersonKindEditor => 'Redaktors';

  @override
  String get adminMetadataPersonKindTranslator => 'Tulkotājs';

  @override
  String get adminMetadataPersonKindNarrator => 'Teicējs';

  @override
  String get adminMetadataAirDays => 'Ētera dienas';

  @override
  String get adminMetadataLockItem =>
      'Bloķēt šo vienumu, lai novērstu turpmākas metadatu izmaiņas';

  @override
  String get adminMetadataEnabledFields => 'Iespējotie lauki';

  @override
  String get adminMetadataEnabledFieldsHelp =>
      'Noņemiet atzīmi laukam, lai to bloķētu un neļautu mainīt tā datus.';

  @override
  String get adminMetadataLockFieldName => 'Vārds';

  @override
  String get adminMetadataLockFieldOverview => 'Pārskats';

  @override
  String get adminMetadataLockFieldGenres => 'Žanri';

  @override
  String get adminMetadataLockFieldOfficialRating => 'Vecuma ierobežojums';

  @override
  String get adminMetadataLockFieldCast => 'Cilvēki';

  @override
  String get adminMetadataLockFieldProductionLocations => 'Ražošanas vietas';

  @override
  String get adminMetadataLockFieldBirthLocation => 'Dzimšanas vieta';

  @override
  String get adminMetadataLockFieldRuntime => 'Izpildes laiks';

  @override
  String get adminMetadataLockFieldStudios => 'Studijas';

  @override
  String get adminMetadataLockFieldTags => 'Tagi';

  @override
  String get adminMetadataGenres => 'Žanri';

  @override
  String get adminMetadataTags => 'Tagi';

  @override
  String get adminMetadataStudios => 'Studijas';

  @override
  String get adminMetadataPeople => 'Cilvēki';

  @override
  String get adminMetadataAddGenre => 'Pievienojiet žanru';

  @override
  String get adminMetadataAddTag => 'Pievienot tagu';

  @override
  String get adminMetadataAddStudio => 'Pievienojiet studiju';

  @override
  String get adminMetadataAddPerson => 'Pievienot personu';

  @override
  String get adminMetadataEditPerson => 'Rediģēt personu';

  @override
  String get adminMetadataRole => 'Loma';

  @override
  String get adminMetadataImagePrimary => 'Primārais';

  @override
  String get adminMetadataImageBackdrop => 'Fons';

  @override
  String get adminMetadataImageLogo => 'Logotips';

  @override
  String get adminMetadataImageBanner => 'Reklāmkarogs';

  @override
  String get adminMetadataImageThumb => 'Īkšķis';

  @override
  String get adminMetadataProvider => 'Pakalpojumu sniedzējs';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return '$imageType attēls ir atjaunināts';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return '$imageType attēls ir augšupielādēts';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return '$imageType attēls ir izdzēsts';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'Neizdevās lejupielādēt attēlu: $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'Neizdevās nolasīt atlasīto attēlu';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'Neizdevās augšupielādēt attēlu: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return 'Dzēst $imageType attēlu';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'Tādējādi no vienuma tiek noņemts pašreizējais attēls.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'Neizdevās izdzēst attēlu: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return 'Izvēlieties $imageType attēlu';
  }

  @override
  String get adminMetadataUpload => 'Augšupielādēt';

  @override
  String get adminMetadataUpdate => 'Atjaunināt';

  @override
  String get adminMetadataRemoteImage => 'Attālināts attēls';

  @override
  String get adminPluginsInstalled => 'Uzstādīts';

  @override
  String get adminPluginsCatalog => 'Katalogs';

  @override
  String get adminPluginsActive => 'Aktīvs';

  @override
  String get adminPluginsRestart => 'Restartēt';

  @override
  String get adminPluginsRestartRequired => 'Nepieciešams restarts';

  @override
  String get adminPluginsNoSearchResults =>
      'Neviens spraudnis neatbilst jūsu meklēšanas vaicājumam';

  @override
  String get adminPluginsNoneInstalled => 'Nav instalēts neviens spraudnis';

  @override
  String get adminPluginsNoneActive => 'Nav aktīvu spraudņu';

  @override
  String get adminPluginsNoneRequireRestart =>
      'Nevienam spraudnim nav nepieciešama servera restartēšana';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'Atjauninājums pieejams: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'Pieejams atjauninājums';

  @override
  String get adminPluginsPendingRemoval => 'Gaida noņemšanu pēc restartēšanas';

  @override
  String get adminPluginsChangesPending => 'Izmaiņas gaida restartēšanu';

  @override
  String get adminPluginsEnable => 'Iespējot';

  @override
  String get adminPluginsDisable => 'Atspējot';

  @override
  String get adminPluginsInstallUpdate => 'Instalējiet atjauninājumu';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'Instalējiet atjauninājumu (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'Neviena pakotne neatbilst jūsu meklēšanas vaicājumam';

  @override
  String get adminPluginsCatalogEmpty => 'Paciņas nav pieejamas';

  @override
  String adminPluginsInstalling(String name) {
    return '\"$name\" tiek instalēts...';
  }

  @override
  String get adminPluginDetailExperimental => 'Eksperimentālā integrācija';

  @override
  String get adminPluginDetailExperimentalContent =>
      'Spraudņa iestatījumu integrācija joprojām ir eksperimentāla. Daži lauki vai izkārtojumi vēl var netikt renderēti pareizi.';

  @override
  String get adminPluginDetailToggle404 =>
      'Neizdevās pārslēgt spraudni. Serveris nevarēja atrast šo spraudņa versiju. Mēģiniet atsvaidzināt spraudņus un pēc tam mēģiniet vēlreiz.';

  @override
  String get adminPluginDetailToggleDioError =>
      'Neizdevās pārslēgt spraudni. Lūdzu, pārbaudiet servera žurnālus, lai iegūtu sīkāku informāciju.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return '$name Iestatījumi';
  }

  @override
  String get adminPluginDetailDetails => 'Sīkāka informācija';

  @override
  String get adminPluginDetailDeveloper => 'Izstrādātājs';

  @override
  String get adminPluginDetailRepository => 'Repozitorijs';

  @override
  String get adminPluginDetailBundled => 'Komplektā';

  @override
  String get adminPluginDetailEnablePlugin => 'Iespējot spraudni';

  @override
  String get adminPluginDetailRestartRequired =>
      'Lai izmaiņas stātos spēkā, ir jārestartē serveris.';

  @override
  String get adminPluginDetailRemovalPending =>
      'Šis spraudnis tiks noņemts pēc servera restartēšanas.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'Šis spraudnis ir nepareizi darbojies un var nedarboties pareizi.';

  @override
  String get adminPluginDetailNotSupported =>
      'Pašreizējā servera versija šo spraudni neatbalsta.';

  @override
  String get adminPluginDetailSuperseded =>
      'Šis spraudnis ir aizstāts ar jaunāku versiju.';

  @override
  String adminReposLoadFailed(String error) {
    return 'Neizdevās ielādēt krātuves: $error';
  }

  @override
  String get adminReposRemoveTitle => 'Noņemt repozitoriju';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'Vai tiešām vēlaties noņemt \"$name\"?';
  }

  @override
  String get adminReposRemove => 'Noņemt';

  @override
  String adminReposSaveFailed(String error) {
    return 'Neizdevās saglabāt krātuves: $error';
  }

  @override
  String get adminReposEmpty => 'Nav konfigurētu repozitoriju';

  @override
  String get adminReposEmptySubtitle =>
      'Pievienojiet repozitoriju, lai pārlūkotu pieejamos spraudņus';

  @override
  String get adminReposUnnamed => '(bez nosaukuma)';

  @override
  String get adminReposEditTitle => 'Rediģēt repozitoriju';

  @override
  String get adminReposAddTitle => 'Pievienot repozitoriju';

  @override
  String get adminReposUrl => 'Repozitorija URL';

  @override
  String get adminReposNameHint => 'piem. Jellyfin Stable';

  @override
  String get adminPluginSettingsInvalidUrl => 'Nederīgs URL';

  @override
  String get adminGeneralSettingsTitle => 'Vispārīgi iestatījumi';

  @override
  String get adminGeneralMetadataLanguage => 'Vēlamā metadatu valoda';

  @override
  String get adminGeneralMetadataLanguageHint => 'piem. lv, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'Vēlamā metadatu valsts';

  @override
  String get adminGeneralMetadataCountryHint => 'piem. ASV, DE, FR';

  @override
  String get adminGeneralLibraryScanConcurrency =>
      'Bibliotēkas skenēšanas vienlaicīgums';

  @override
  String get adminGeneralImageEncodingLimit =>
      'Paralēlā attēla kodēšanas ierobežojums';

  @override
  String get adminUnknownError => 'Nezināma kļūda';

  @override
  String get adminBrowse => 'Pārlūkot';

  @override
  String get adminCloseBrowser => 'Aizveriet pārlūkprogrammu';

  @override
  String get adminNetworkingTitle => 'Tīklošana';

  @override
  String get adminNetworkingRestartWarning =>
      'Lai veiktu izmaiņas tīkla iestatījumos, var būt nepieciešama servera restartēšana.';

  @override
  String get adminNetworkingEnableHttps => 'Iespējot HTTPS';

  @override
  String get adminNetworkingAddressHint => 'piem. 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'Zināmi starpniekserveri';

  @override
  String get adminNetworkingProxyHint => 'piem. 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'Baltais saraksts';

  @override
  String get adminNetworkingBlacklist => 'Melnais saraksts';

  @override
  String get adminNetworkingAddEntry => 'Pievienot ierakstu';

  @override
  String get adminBrandingTitle => 'Brendings';

  @override
  String get adminBrandingLoginDisclaimer => 'Pieteikšanās atruna';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'HTML tiek parādīts zem pieteikšanās veidlapas';

  @override
  String get adminBrandingCustomCss => 'Pielāgots CSS';

  @override
  String get adminBrandingCustomCssHint =>
      'Pielāgots CSS, kas tiek lietots tīmekļa saskarnē';

  @override
  String get adminBrandingEnableSplash => 'Iespējot uzplaiksnījumu ekrānu';

  @override
  String get adminBrandingSplashUpload => 'Augšupielādēt attēlu';

  @override
  String get adminBrandingSplashUploaded => 'Sveiciena ekrāns atjaunināts';

  @override
  String get adminBrandingSplashUploadFailed =>
      'Neizdevās augšupielādēt sveiciena ekrānu';

  @override
  String get adminBrandingSplashDeleted => 'Sveiciena ekrāns noņemts';

  @override
  String get adminBrandingNoSplash => 'Nav pielāgota sveiciena ekrāna';

  @override
  String get adminPlaybackHwAccel => 'Aparatūras paātrinājums';

  @override
  String get adminPlaybackHwAccelLabel => 'Aparatūras paātrinājums';

  @override
  String get adminPlaybackEnableHwEncoding => 'Iespējot aparatūras kodējumu';

  @override
  String get adminPlaybackQsvDevice => 'QSV ierīce';

  @override
  String get adminPlaybackEnhancedNvdec => 'Iespējot uzlaboto NVDEC dekodētāju';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'Dot priekšroku sistēmas aparatūras dekodētājam';

  @override
  String get adminPlaybackColorDepth10Hevc => '10 bitu HEVC dekodēšana';

  @override
  String get adminPlaybackColorDepth10Vp9 => '10 bitu VP9 dekodēšana';

  @override
  String get adminPlaybackColorDepth10HevcRext =>
      'HEVC RExt 8/10 bitu dekodēšana';

  @override
  String get adminPlaybackColorDepth12HevcRext =>
      'HEVC RExt 12 bitu dekodēšana';

  @override
  String get adminPlaybackHwEncodingSection => 'Aparatūras kodēšana';

  @override
  String get adminPlaybackAllowHevcEncoding => 'Atļaut HEVC kodēšanu';

  @override
  String get adminPlaybackAllowAv1Encoding => 'Atļaut AV1 kodēšanu';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Iespējot Intel mazjaudas H.264 kodētāju';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Iespējot Intel mazjaudas HEVC kodētāju';

  @override
  String get adminPlaybackToneMapping => 'Toņu kartēšana';

  @override
  String get adminPlaybackEnableTonemapping => 'Iespējot toņu kartēšanu';

  @override
  String get adminPlaybackEnableVppTonemapping => 'Iespējot VPP toņu kartēšanu';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'Iespējot VideoToolbox toņu kartēšanu';

  @override
  String get adminPlaybackTonemappingAlgorithm => 'Toņu kartēšanas algoritms';

  @override
  String get adminPlaybackTonemappingMode => 'Toņu kartēšanas režīms';

  @override
  String get adminPlaybackTonemappingRange => 'Toņu kartēšanas diapazons';

  @override
  String get adminPlaybackTonemappingDesat =>
      'Toņu kartēšanas piesātinājuma samazināšana';

  @override
  String get adminPlaybackTonemappingPeak => 'Toņu kartēšanas maksimums';

  @override
  String get adminPlaybackTonemappingParam => 'Toņu kartēšanas parametrs';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'VPP toņu kartēšanas spilgtums';

  @override
  String get adminPlaybackVppTonemappingContrast =>
      'VPP toņu kartēšanas kontrasts';

  @override
  String get adminPlaybackEncoderPreset => 'Kodētāja sagatave';

  @override
  String get adminPlaybackH264Crf => 'H.264 kodēšanas CRF';

  @override
  String get adminPlaybackH265Crf => 'H.265 (HEVC) kodēšanas CRF';

  @override
  String get adminPlaybackDeinterlaceMethod => 'Rindpārlēces novēršanas metode';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'Dubultot kadru nomaiņas ātrumu, novēršot rindpārlēci';

  @override
  String get adminPlaybackAudioSection => 'Audio';

  @override
  String get adminPlaybackEnableAudioVbr => 'Iespējot audio VBR kodēšanu';

  @override
  String get adminPlaybackDownmixBoost => 'Audio samiksēšanas pastiprinājums';

  @override
  String get adminPlaybackDownmixAlgorithm => 'Stereo samiksēšanas algoritms';

  @override
  String get adminPlaybackMaxMuxingQueue =>
      'Maksimālais multipleksēšanas rindas izmērs';

  @override
  String get adminPlaybackAutoOption => 'Automātiski';

  @override
  String get adminPlaybackEncoding => 'Kodēšana';

  @override
  String get adminPlaybackEncodingThreads => 'Kodēšanas pavedieni';

  @override
  String get adminPlaybackFallbackFont => 'Iespējot atkāpšanās fontu';

  @override
  String get adminPlaybackFallbackFontPath => 'Atkāpšanās fonta ceļš';

  @override
  String get adminPlaybackStreaming => 'Straumēšana';

  @override
  String get adminResumeVideo => 'Video';

  @override
  String get adminResumeAudiobooks => 'Audiogrāmatas';

  @override
  String get adminStreamingBitrateLimit =>
      'Attālā klienta bitu pārraides ātruma ierobežojums (Mb/s)';

  @override
  String get adminStreamingBitrateLimitHint =>
      'Atstājiet tukšu vai 0, lai neierobežotu';

  @override
  String get adminTrickplayHwAccel => 'Iespējot aparatūras paātrinājumu';

  @override
  String get adminTrickplayHwEncoding => 'Iespējot aparatūras kodējumu';

  @override
  String get adminTrickplayKeyFrameOnly =>
      'Iespējot tikai atslēgas rāmja izvilkšanu';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle =>
      'Ātrāka, bet zemāka precizitāte';

  @override
  String get adminTrickplayNonBlocking => 'Nebloķējošs';

  @override
  String get adminTrickplayBlocking => 'Bloķēšana';

  @override
  String get adminTrickplayPriorityHigh => 'Augsts';

  @override
  String get adminTrickplayPriorityAboveNormal => 'Virs parastā';

  @override
  String get adminTrickplayPriorityNormal => 'Normāls';

  @override
  String get adminTrickplayPriorityBelowNormal => 'Zem normas';

  @override
  String get adminTrickplayPriorityIdle => 'Dīkstāvē';

  @override
  String get adminTrickplayImageSettings => 'Attēla iestatījumi';

  @override
  String get adminTrickplayInterval => 'Intervāls (ms)';

  @override
  String get adminTrickplayIntervalSubtitle => 'Cik bieži uzņemt kadrus';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'Ar komatu atdalīti pikseļu platumi (piem., 320)';

  @override
  String get adminTrickplayQuality => 'Kvalitāte';

  @override
  String get adminTrickplayQScale => 'Kvalitātes skala';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'Zemākas vērtības = labāka kvalitāte, lielāki faili';

  @override
  String get adminTrickplayJpegQuality => 'JPEG kvalitāte';

  @override
  String get adminTrickplayProcessing => 'Apstrāde';

  @override
  String get adminTasksEmpty => 'Nav atrasts neviens ieplānots uzdevums';

  @override
  String get adminTasksNoFilterMatch =>
      'Neviens uzdevums neatbilst pašreizējam filtram';

  @override
  String get adminTaskCancelling => 'Notiek atcelšana...';

  @override
  String get adminTaskRunning => 'Skriešana...';

  @override
  String get adminTaskNeverRun => 'Nekad neskrien';

  @override
  String get adminTaskStop => 'Apturēt';

  @override
  String get adminRunningTasks => 'Aktīvie uzdevumi';

  @override
  String get adminTaskRun => 'Skrien';

  @override
  String get adminTaskDetailLastExecution => 'Pēdējā izpilde';

  @override
  String get adminTaskDetailStarted => 'Sākts';

  @override
  String get adminTaskDetailEnded => 'Beigās';

  @override
  String get adminTaskDetailDuration => 'Ilgums';

  @override
  String get adminTaskDetailErrorLabel => 'Kļūda:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'Katru dienu $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'Ik pēc $day $time';
  }

  @override
  String get adminTaskTriggerStartup => 'Lietojumprogrammas palaišanas laikā';

  @override
  String get adminTaskTriggerTypeDaily => 'Ikdienas';

  @override
  String get adminTaskTriggerTypeWeekly => 'Iknedēļas';

  @override
  String get adminTaskTriggerTypeInterval => 'Uz intervālu';

  @override
  String get adminTaskTriggerIntervalLabel => 'Intervāls';

  @override
  String get adminTaskTriggerEveryHour => 'Katru stundu';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stundas',
      one: '$count stunda',
      zero: '$count stundu',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'Laiks';

  @override
  String get adminActivityJustNow => 'Tikai tagad';

  @override
  String get adminActivityLastHour => 'Pēdējā stunda';

  @override
  String get adminActivityToday => 'Šodien';

  @override
  String get adminActivityYesterday => 'vakar';

  @override
  String get adminActivityOlder => 'Vecāks';

  @override
  String adminActivityDaysAgo(int days) {
    return '${days}d pirms';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return 'Pirms $hours@h';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return 'Pirms $minutes@min';
  }

  @override
  String get adminActivityNow => 'tagad';

  @override
  String adminActivityMinutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String adminActivityHoursShort(int hours) {
    return '$hours h';
  }

  @override
  String adminActivityDaysShort(int days) {
    return '$days d.';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$month-$day';
  }

  @override
  String get adminTrickplayDescription =>
      'Konfigurējiet Trickplay attēlu ģenerēšanu pārtīšanas priekšskatījuma sīktēliem.';

  @override
  String get adminNetworkingPublicHttpsPort => 'Publisks HTTPS ports';

  @override
  String get adminNetworkingBaseUrl => 'Pamata URL';

  @override
  String get adminNetworkingBaseUrlHint => 'piem. /jellyfin';

  @override
  String get adminNetworkingPublicHttpPort => 'Publiskais HTTP ports';

  @override
  String get adminNetworkingRequireHttps => 'Pieprasīt HTTPS';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'Novirzīt visus attālinātos pieprasījumus uz HTTPS. Nedarbojas, ja serverim nav derīga sertifikāta.';

  @override
  String get adminNetworkingCertPassword => 'Sertifikāta parole';

  @override
  String get adminNetworkingEnableIpv4 => 'Iespējot IPv4';

  @override
  String get adminNetworkingEnableIpv6 => 'Iespējot IPv6';

  @override
  String get adminNetworkingLocalSubnets => 'LAN tīkli';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'Attālais IP filtrs';

  @override
  String get adminPlaybackVaapiDevice => 'VA-API ierīce';

  @override
  String get adminPlaybackAutomatic => '0 = automātiski';

  @override
  String get adminPlaybackTranscodeTempPath => 'Pārkodēšanas temp ceļš';

  @override
  String get adminPlaybackSegmentDeletion => 'Atļaut segmenta dzēšanu';

  @override
  String get adminPlaybackSegmentKeep => 'Segmenta saglabāšana (sekundēs)';

  @override
  String get adminPlaybackThrottleBuffering => 'Droseles buferizācija';

  @override
  String get adminPlaybackThrottleDelay => 'Ierobežošanas aizture (sekundēs)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'Atļaut subtitru iegūšanu reāllaikā';

  @override
  String get adminResumeMinPct => 'Minimālais atsākšanas procents';

  @override
  String get adminResumeMinPctSubtitle =>
      'Lai saglabātu progresu, saturs ir jāatskaņo, pārsniedzot šo procentuālo daļu';

  @override
  String get adminResumeMaxPct => 'Maksimālais atsākšanas procents';

  @override
  String get adminResumeMaxPctSubtitle =>
      'Pēc šī procentuālā daudzuma saturs tiek uzskatīts par pilnībā atskaņotu';

  @override
  String get adminResumeMinDuration =>
      'Minimālais atsākšanas ilgums (sekundēs)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'Vienumus, kas ir īsāki par šo, nevar atsākt';

  @override
  String get adminTrickplayScanBehavior => 'Skenēšanas uzvedība';

  @override
  String get adminTrickplayProcessPriority => 'Procesa prioritāte';

  @override
  String get adminTrickplayTileWidth => 'Flīžu platums';

  @override
  String get adminTrickplayTileHeight => 'Flīžu augstums';

  @override
  String get adminTrickplayProcessThreads => 'Apstrādājiet pavedienus';

  @override
  String get adminTrickplayWidthResolutions => 'Platuma izšķirtspējas';

  @override
  String get adminMetadataDefault => 'Noklusējums';

  @override
  String get adminMetadataContentTypeUpdated => 'Satura veids atjaunināts';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'Neizdevās atjaunināt satura veidu: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold =>
      'Lēnas reakcijas slieksnis (ms)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'Iespējot brīdinājumus par lēnu atbildi';

  @override
  String get adminGeneralQuickConnect => 'Iespējot Quick Connect';

  @override
  String get adminGeneralSectionServer => 'Serveris';

  @override
  String get adminGeneralSectionMetadata => 'Metadati';

  @override
  String get adminGeneralSectionPaths => 'Ceļi';

  @override
  String get adminGeneralSectionPerformance => 'Veiktspēja';

  @override
  String get adminGeneralCachePath => 'Kešatmiņas ceļš';

  @override
  String get adminGeneralMetadataPath => 'Metadatu ceļš';

  @override
  String get adminGeneralServerName => 'Servera nosaukums';

  @override
  String get adminGeneralDisplayLanguage => 'Vēlamā attēlošanas valoda';

  @override
  String get adminSettingsLoadFailed => 'Neizdevās ielādēt iestatījumus';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'Neizdevās atjaunināt kartējumus: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'Laika ierobežojums: $duration';
  }

  @override
  String get folders => 'Mapes';

  @override
  String get libraries => 'Bibliotēkas';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay ir atspējota';

  @override
  String get syncPlayDisabledMessage =>
      'Iestatījumos iespējojiet SyncPlay, lai izmantotu sinhronizētu atskaņošanu.';

  @override
  String get syncPlayServerUnsupportedTitle => 'Serveris netiek atbalstīts';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'SyncPlay ir nepieciešams Jellyfin serveris. Pašreizējais serveris to neatbalsta.';

  @override
  String get syncPlayGroupFallbackName => 'SyncPlay grupa';

  @override
  String get syncPlayGroupTooltip => 'SyncPlay grupa';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# dalībnieki',
      one: '# dalībnieks',
      zero: '# dalībnieku',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'Ignorēt gaidīšanu';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'Neturiet grupu augšā, kamēr šī ierīce veic buferizāciju';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'Turpiniet lokāli, negaidot lēnos dalībniekus';

  @override
  String get syncPlayRepeat => 'Atkārtojiet';

  @override
  String get syncPlayRepeatSubtitle => 'Atkārtot vienu vienumu vai visu rindu';

  @override
  String get syncPlayRepeatOne => 'Viens';

  @override
  String get syncPlayShuffleSubtitle =>
      'Atskaņot rindu secīgi vai jauktā secībā';

  @override
  String get syncPlayShuffleModeShuffled => 'Sajaukts';

  @override
  String get syncPlayShuffleModeSorted => 'Sakārtots';

  @override
  String get syncPlayParticipantYou => 'Jūs';

  @override
  String syncPlayGroupSubtitle(String participants, String detail) {
    return '$participants · $detail';
  }

  @override
  String get syncPlayNothingQueued => 'rindā vēl nekā nav';

  @override
  String get syncPlayOthersCanJoinHint =>
      'Kamēr šī grupa pastāv, citi var pievienoties savā SyncPlay ekrānā.';

  @override
  String get syncPlaySyncCurrentQueue =>
      'Sinhronizēt pašreizējo atskaņošanas rindu';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'Aizstāt grupas rindu ar to, kas tiek atskaņots lokāli';

  @override
  String get syncPlayLeaveGroup => 'Pamest grupu';

  @override
  String get syncPlayGroupQueue => 'Grupas rinda';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'Vienums $index';
  }

  @override
  String get syncPlayPlayNow => 'Spēlējiet tagad';

  @override
  String get syncPlayCreateNewGroup => 'Izveidojiet jaunu grupu';

  @override
  String get syncPlayCreateGroupSubtitle =>
      'Skatieties kopā ar ikvienu, kas pievienojas';

  @override
  String get syncPlayGroupName => 'Grupas nosaukums';

  @override
  String get syncPlayDefaultGroupName => 'Mana SyncPlay grupa';

  @override
  String get syncPlayCreateGroup => 'Izveidot grupu';

  @override
  String get syncPlayAvailableGroups => 'Pieejamās grupas';

  @override
  String syncPlayAvailableGroupsCount(int count) {
    return 'Pieejamās grupas · $count';
  }

  @override
  String get syncPlayNoGroupsAvailable => 'Nav pieejama neviena grupa';

  @override
  String get syncPlayNoGroupsAvailableHint =>
      'Grupas, ko šajā serverī izveido citi, parādīsies šeit.';

  @override
  String get syncPlayJoinGroupQuestion => 'Vai pievienoties SyncPlay grupai?';

  @override
  String get syncPlayJoinGroupWarning =>
      'Pievienošanās SyncPlay grupai var aizstāt pašreizējo atskaņošanas rindu. Vai turpināt?';

  @override
  String get syncPlayJoinReplacesQueueNote =>
      'Pievienošanās grupai var aizstāt pašreizējo atskaņošanas rindu.';

  @override
  String get syncPlayJoin => 'Pievienojieties';

  @override
  String get syncPlayStateIdle => 'Dīkstāvē';

  @override
  String get syncPlayStateWaiting => 'Gaida';

  @override
  String get syncPlayStatePaused => 'Pauzēts';

  @override
  String get syncPlayStatePlaying => 'Spēlē';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName pievienojās SyncPlay grupai';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName pameta SyncPlay grupu';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'SyncPlay piekļuve liegta';

  @override
  String get syncPlayAccessDeniedMessage =>
      'Jums nav piekļuves vienam vai vairākiem šīs SyncPlay grupas vienumiem. Lūdziet grupas īpašniekam pārbaudīt bibliotēkas atļaujas vai izvēlēties citu rindu.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'Notiek atskaņošanas sinhronizēšana ar $groupName';
  }

  @override
  String get voiceSearchUnavailable => 'Balss meklēšana nav pieejama.';

  @override
  String get dolbyVisionDirectPlayFailedTitle =>
      'Dolby Vision Direct Play neizdevās';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'Neizdevās sākt tiešo atskaņošanu šai Dolby Vision straumei. Vai mēģināt vēlreiz izmantot servera pārkodēšanu?';

  @override
  String get retryWithTranscode => 'Mēģiniet vēlreiz, izmantojot pārkodēšanu';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Vision netiek atbalstīts';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'Šī ierīce nevar tieši atšifrēt Dolby Vision saturu. Izmantojiet HDR10 atkāpšanos vai pieprasiet servera pārkodēšanu.';

  @override
  String get rememberMyChoice => 'Atcerieties manu izvēli';

  @override
  String get playHdr10Fallback => 'Atskaņojiet HDR10 atkāpšanos';

  @override
  String get requestTranscode => 'Pieprasīt pārkodēšanu';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'atrastas # rindas',
      one: 'atrasta # rinda',
      zero: 'atrasts # rindu',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Skatīt visu';

  @override
  String get noItems => 'Nav vienumu';

  @override
  String get switchUser => 'Pārslēgt lietotāju';

  @override
  String get remoteControl => 'Tālvadības pults';

  @override
  String get mediaBarLoading => 'Notiek multivides joslas ielāde...';

  @override
  String get mediaBarError => 'Multivides joslu neizdevās ielādēt';

  @override
  String get offlineServerUnavailable =>
      'Izveidots savienojums ar internetu, bet pašreizējais serveris nav pieejams.';

  @override
  String get offlineNoInternet =>
      'Jūs esat bezsaistē. Ir pieejams tikai lejupielādētais saturs.';

  @override
  String get offlineFileNotAvailable => 'Fails nav pieejams';

  @override
  String get offlineSwitchServer => 'Pārslēgt serveri';

  @override
  String get offlineSavedMedia => 'Saglabātie multivides līdzekļi';

  @override
  String get offlineBannerTitle => 'Jūs esat bezsaistē';

  @override
  String get offlineBannerSubtitle => 'Tiek rādītas jūsu lejupielādes';

  @override
  String get serverUnreachableBannerTitle => 'Nevar sasniegt serveri';

  @override
  String get serverUnreachableBannerSubtitle =>
      'Līdz servera atjaunošanai atskaņo no lejupielādēm';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'Attālā atskaņošana';

  @override
  String castControlFailed(String error) {
    return 'Apraides vadība neizdevās: $error';
  }

  @override
  String castKindControls(String kind) {
    return '$kind vadīklas';
  }

  @override
  String get castDeviceVolume => 'Ierīces skaļums';

  @override
  String get castVolumeUnavailable => 'Nav pieejams';

  @override
  String castStopKind(String kind) {
    return 'Apturēt $kind';
  }

  @override
  String get audioLabel => 'Audio';

  @override
  String get subtitlesLabel => 'Subtitri';

  @override
  String get pinConfirmTitle => 'Apstipriniet PIN';

  @override
  String get pinSetTitle => 'Iestatiet PIN';

  @override
  String get pinEnterTitle => 'Ievadiet PIN';

  @override
  String get pinReenterToConfirm =>
      'Atkārtoti ievadiet savu PIN, lai apstiprinātu';

  @override
  String pinEnterNDigit(int length) {
    return 'Ievadiet $length ciparu PIN';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'Ievadiet savu $length ciparu PIN';
  }

  @override
  String get kidsMode => 'Bērnu režīms';

  @override
  String get kidsModeSubtitle =>
      'Vienkāršot lietotni un bloķēt iziešanu ar PIN';

  @override
  String get kidsModeExit => 'Iziet no bērnu režīma';

  @override
  String get kidsModeExitSubtitle =>
      'Ievadiet savu PIN, lai atjaunotu pilno lietotni';

  @override
  String get kidsModeNoPin =>
      'Šajā ierīcē nav iestatīts bērnu režīma PIN, tāpēc bērnu režīms paliek ieslēgts. To var izslēgt, notīrot lietotnes datus.';

  @override
  String get kidsShowsTitle => 'Mani seriāli';

  @override
  String get kidsShowsSayIt => 'Pasaki';

  @override
  String get kidsShowsSpellIt => 'Burto';

  @override
  String get kidsShowsEmpty => 'Šeit vēl nav seriālu';

  @override
  String get kidsSpellPickLetter => 'Izvēlies burtu';

  @override
  String kidsSpellNoMatch(String letters) {
    return 'Nekā ar nosaukumu „$letters“';
  }

  @override
  String get kidsSpellTryAnother =>
      'Pamēģiniet citu burtu vai izvēlieties vienu no šiem';

  @override
  String get kidsMoviesTitle => 'Manas filmas';

  @override
  String get kidsMoviesEmpty => 'Šeit vēl nav filmu';

  @override
  String get kidsGamesTitle => 'Manas spēles';

  @override
  String get kidsGamesEmpty => 'Šeit vēl nav spēļu';

  @override
  String kidsHomeGreeting(String name) {
    return 'Čau, $name!';
  }

  @override
  String kidsModeAsk(String names) {
    return 'Pajautāt: $names';
  }

  @override
  String get kidsModeAskSubtitle => 'Nosūta ziņu, lai izslēgtu bērnu režīmu';

  @override
  String kidsModeAskOr(String first, String last) {
    return '$first vai $last';
  }

  @override
  String kidsModeAskWaiting(String names) {
    return 'Gaida, kad atbildēs $names';
  }

  @override
  String kidsModeAskYes(String title) {
    return '$title teica „jā“';
  }

  @override
  String kidsModeAskNo(String title) {
    return '$title teica „ne tagad“';
  }

  @override
  String get kidsModeAskEnded => 'Neviens neatbildēja. Varat pajautāt vēlāk.';

  @override
  String get kidsModeAskFailed => 'Ziņu neizdevās nosūtīt. Mēģiniet vēlreiz.';

  @override
  String kidsAskTitle(String name) {
    return '$name vēlas iziet no bērnu režīma';
  }

  @override
  String kidsAskBody(String name) {
    return 'Apstiprinot tiks izslēgts bērnu režīms ierīcē, kuru lieto $name.';
  }

  @override
  String kidsAskApproved(String name) {
    return 'Bērnu režīms tiek izslēgts lietotājam $name';
  }

  @override
  String kidsAskDenied(String name) {
    return 'Bērnu režīms paliek ieslēgts lietotājam $name';
  }

  @override
  String kidsAskAlreadyAnswered(String title) {
    return '$title jau atbildēja';
  }

  @override
  String get kidsAskGone => 'Šis pieprasījums ir beidzies';

  @override
  String get kidsAskInKidsMode =>
      'Šī ierīce ir bērnu režīmā, tāpēc pieaugušajam jāatbild savā ierīcē.';

  @override
  String kidsModePinToSwitchUser(String name) {
    return 'Ievadiet bērnu režīma PIN kodu, lai pārslēgtos uz profilu $name';
  }

  @override
  String get kidsPlayerWords => 'Teksts uz ekrāna';

  @override
  String get kidsPlayerAlmostDone => 'Gandrīz galā!';

  @override
  String get pinIncorrect => 'Nepareizs PIN';

  @override
  String pinTryAgainIn(String wait) {
    return 'Pārāk daudz mēģinājumu. Mēģiniet vēlreiz pēc $wait.';
  }

  @override
  String get pinMismatch => 'PIN kodi nesakrīt';

  @override
  String get pinForgot => 'Aizmirsāt PIN?';

  @override
  String get pinClear => 'Notīrīt';

  @override
  String get pinBackspace => 'Atpakaļatkāpe';

  @override
  String get quickConnectAuthorized =>
      'Quick Connect pieprasījums apstiprināts.';

  @override
  String get quickConnectInvalidOrExpired =>
      'Quick Connect kods nav derīgs vai tam beidzies termiņš.';

  @override
  String get quickConnectNotSupported =>
      'Šis serveris neatbalsta Quick Connect.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Neizdevās apstiprināt Quick Connect kodu.';

  @override
  String get quickConnectDisabled => 'Šajā serverī Quick Connect ir atspējots.';

  @override
  String get quickConnectForbidden =>
      'Jūsu konts nevar apstiprināt šo Quick Connect pieprasījumu.';

  @override
  String get quickConnectNotFound =>
      'Quick Connect kods netika atrasts. Mēģiniet jaunu kodu.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Quick Connect neizdevās: $message';
  }

  @override
  String get quickConnectEnterCode => 'Ievadiet kodu';

  @override
  String get quickConnectAuthorize => 'Autorizēt';

  @override
  String remoteCommandFailed(String error) {
    return 'Komanda neizdevās: $error';
  }

  @override
  String get remoteControlTitle => 'Tālvadības pults';

  @override
  String get remoteFailedToLoadSessions => 'Neizdevās ielādēt sesijas';

  @override
  String get remoteNoSessions => 'Nav kontrolējamu sesiju';

  @override
  String get remoteStartPlayback => 'Sāciet atskaņošanu citā ierīcē';

  @override
  String get unknownUser => 'Nezināms';

  @override
  String get unknownItem => 'Nezināms';

  @override
  String get remoteNothingPlaying => 'Šajā sesijā nekas netiek atskaņots';

  @override
  String get castingStarted => 'Apraide tika sākta atlasītajā ierīcē';

  @override
  String castingFailed(String error) {
    return 'Neizdevās sākt apraidi: $error';
  }

  @override
  String get noRemoteDevices => 'Nav pieejamas attālās atskaņošanas ierīces.';

  @override
  String get noRemoteDevicesIos =>
      'Nav pieejamas attālās atskaņošanas ierīces.\n\nOperētājsistēmā iOS simulatorā AirPlay mērķi var nebūt pieejami.';

  @override
  String get trackActionPlayNext => 'Spēlēt nākamo';

  @override
  String get trackActionViewDetails => 'Skatīt detaļas';

  @override
  String get trackActionAddToQueue => 'Pievienot rindai';

  @override
  String get trackActionAddToPlaylist => 'Pievienot atskaņošanas sarakstam';

  @override
  String get trackActionCancelDownload => 'Atcelt lejupielādi';

  @override
  String get trackActionDeleteFromPlaylist => 'Dzēst no atskaņošanas saraksta';

  @override
  String get trackActionMoveUp => 'Pārvietot uz augšu';

  @override
  String get trackActionMoveDown => 'Pārvietot uz leju';

  @override
  String get trackActionRemoveFromFavorites => 'Noņemt no izlases';

  @override
  String get trackActionAddToFavorites => 'Pievienot izlasei';

  @override
  String get trackActionGoToAlbum => 'Dodieties uz albumu';

  @override
  String get trackActionGoToArtist => 'Dodieties uz Mākslinieks';

  @override
  String trackActionDownloading(String name) {
    return 'Notiek lejupielāde $name...';
  }

  @override
  String get trackActionDeletedFile => 'Izdzēsts lejupielādētais fails';

  @override
  String get trackActionDeleteFileFailed =>
      'Nevarēja izdzēst lejupielādēto failu';

  @override
  String get shuffleBy => 'Jauktā secībā pēc';

  @override
  String get shuffleLibrary => 'Bibliotēka';

  @override
  String get shuffleGenre => 'Žanrs';

  @override
  String get posterDisplayTitle => 'Displejs';

  @override
  String get posterImageType => 'Attēla veids';

  @override
  String get imageTypePoster => 'Plakāts';

  @override
  String get imageTypeThumbnail => 'Sīktēls';

  @override
  String get imageTypeBanner => 'Reklāmkarogs';

  @override
  String get playlistAddFailed => 'Neizdevās pievienot atskaņošanas sarakstam';

  @override
  String get playlistCreateFailed => 'Neizdevās izveidot atskaņošanas sarakstu';

  @override
  String get playlistNew => 'Jauns atskaņošanas saraksts';

  @override
  String get playlistCreate => 'Izveidot';

  @override
  String get playlistCreateNew => 'Izveidojiet jaunu atskaņošanas sarakstu';

  @override
  String get playlistNoneFound => 'Nav atrasts neviens atskaņošanas saraksts';

  @override
  String get addToPlaylist => 'Pievienot atskaņošanas sarakstam';

  @override
  String get removeFromPlaylist => 'Noņemt no atskaņošanas saraksta';

  @override
  String removeFromPlaylistConfirm(String item, String playlist) {
    return 'Vai noņemt „$item“ no atskaņošanas saraksta „$playlist“?';
  }

  @override
  String get removeFromPlaylistFailed =>
      'Neizdevās noņemt no atskaņošanas saraksta';

  @override
  String get lyricsNotAvailable => 'Dziesmu vārdi nav pieejami';

  @override
  String get upNext => 'Uz augšu Nākamais';

  @override
  String get playNext => 'Spēlēt nākamo';

  @override
  String get stillWatchingContent =>
      'Atskaņošana ir apturēta. Vai jūs joprojām skatāties?';

  @override
  String get stillWatchingStop => 'Apturēt';

  @override
  String get stillWatchingContinue => 'Turpināt';

  @override
  String skipSegment(String segment) {
    return 'Izlaist $segment';
  }

  @override
  String get liveTv => 'TV tiešraide';

  @override
  String get continueWatchingAndNextUp => 'Turpināt skatīties un nākamais';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'Notiek lejupielāde $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return 'Notiek lejupielāde $fileName';
  }

  @override
  String get nextEpisode => 'Nākamā sērija';

  @override
  String get moreFromThisSeason => 'Vairāk no šīs sezonas';

  @override
  String get playerTooltipPlaybackSpeed => 'Atskaņošanas ātrums';

  @override
  String get playerTooltipCastControls => 'Cast vadīklas';

  @override
  String get playerTooltipPlaybackQuality => 'Bitu pārraides ātrums';

  @override
  String get playerTooltipEnterFullscreen => 'Ieiet pilnekrāna režīmā';

  @override
  String get playerTooltipExitFullscreen => 'Iziet pilnekrāna režīmā';

  @override
  String get playerTooltipFloatOnTop => 'Uzpeld virsū';

  @override
  String get playerTooltipExitFloatOnTop => 'Atspējot pludiņu augšpusē';

  @override
  String get playerTooltipPictureInPicture => 'Attēls attēlā';

  @override
  String get playerTooltipExitPictureInPicture =>
      'Iziet no režīma „Attēls attēlā“';

  @override
  String get playerPlayingInPictureInPicture =>
      'Atskaņo režīmā „Attēls attēlā“';

  @override
  String get playerTooltipLockLandscape => 'Bloķēt ainavu';

  @override
  String get playerTooltipUnlockOrientation => 'Atļaut rotāciju';

  @override
  String get playerTooltipPrevious => 'Iepriekšējais';

  @override
  String get playerTooltipSeekBack => 'Meklējiet atpakaļ';

  @override
  String get playerTooltipSeekForward => 'Meklējiet uz priekšu';

  @override
  String get playerTooltipMinimize => 'Minimizēt atskaņotāju';

  @override
  String get miniPlayerOpenPlayer => 'Atvērt atskaņotāju';

  @override
  String get contextMenuMarkWatched => 'Atzīmēt kā skatītu';

  @override
  String get contextMenuMarkUnwatched => 'Atzīmēt kā neskatītu';

  @override
  String get contextMenuAddToFavorites => 'Pievienot izlasei';

  @override
  String get contextMenuRemoveFromFavorites => 'Noņemt no izlases';

  @override
  String get contextMenuGoToSeason => 'Pāriet uz sezonu';

  @override
  String get contextMenuGoToSeries => 'Dodieties uz sēriju';

  @override
  String get contextMenuHideFromContinueWatching =>
      'Slēpt no “Turpināt skatīties”';

  @override
  String get contextMenuHideFromNextUp => 'Slēpt no “Nākamais”';

  @override
  String get contextMenuAddToCollection => 'Pievienot kolekcijai';

  @override
  String get contextMenuRemoveFromCollection => 'Noņemt no kolekcijas';

  @override
  String removeFromCollectionConfirm(String item, String collection) {
    return 'Noņemt „$item“ no kolekcijas „$collection“? Vienums paliks jūsu bibliotēkā.';
  }

  @override
  String get removeFromCollectionFailed => 'Neizdevās noņemt no kolekcijas';

  @override
  String get settingsAdministrationSubtitle =>
      'Piekļūstiet servera administrācijas panelim';

  @override
  String get settingsDynamicContent => 'Dinamisks saturs';

  @override
  String get settingsDynamicContentSubtitle =>
      'Multivides josla un vizuālie pārklājumi';

  @override
  String get settingsAboutSubtitle =>
      'Lietotnes versija, juridiskā informācija un kredīti';

  @override
  String get settingsSortServersBy => 'Kārtot serverus pēc';

  @override
  String get settingsLastUsed => 'Pēdējo reizi lietots';

  @override
  String get settingsAlphabetical => 'Alfabētiskā secībā';

  @override
  String get settingsAllowSelfSignedCerts =>
      'Atļaut pašparakstītus sertifikātus';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'Uzticēties serveriem, kas izmanto pašparakstītus vai privātas CA TLS sertifikātus. Iespējojiet tikai saviem serveriem. Tas atspējo sertifikātu pārbaudi visiem savienojumiem.';

  @override
  String get untrustedServerCertificate =>
      'Šī servera sertifikāts nav uzticams. Ja tas ir jūsu serveris un tajā izmantots pašparakstīts vai privāts sertifikāts, varat to šeit atļaut.';

  @override
  String get clientCertTitle => 'Klienta sertifikāts';

  @override
  String clientCertHost(String host) {
    return 'Sertifikāts serverim $host';
  }

  @override
  String get clientCertChooseFile => 'Izvēlēties failu';

  @override
  String get clientCertPassword => 'Sertifikāta parole';

  @override
  String get clientCertStartUpload => 'Nosūtīt no tālruņa';

  @override
  String get clientCertUploadHint =>
      'Skenējiet šo kodu ar tālruni vai atveriet adresi tā pārlūkprogrammā, pēc tam izvēlieties failu un ievadiet tā paroli.';

  @override
  String get clientCertStopUpload => 'Pārtraukt gaidīšanu';

  @override
  String get clientCertNoFileData =>
      'Neizdevās nolasīt failu. Mēģiniet vēlreiz.';

  @override
  String get clientCertPickFailed => 'Neizdevās atvērt failu izvēlni.';

  @override
  String get clientCertUploadFailed =>
      'Neizdevās palaist augšupielādes lapu. Mēģiniet vēlreiz.';

  @override
  String get clientCertNoSecureStorage =>
      'Šajā ierīcē nav drošas krātuves, tāpēc sertifikātu nevar saglabāt. Operētājsistēmā Linux instalējiet libsecret un mēģiniet vēlreiz.';

  @override
  String get clientCertDecodeFailed =>
      'Neizdevās nolasīt šo failu kā sertifikātu. Pārliecinieties, vai tas ir .p12 vai .pfx fails.';

  @override
  String get clientCertWrongPassword => 'Parole neatbloķē šo sertifikātu.';

  @override
  String get clientCertRequired =>
      'Šim serverim nepieciešams klienta sertifikāts (mTLS). Lai turpinātu, pievienojiet sertifikātu šim resursdatoram.';

  @override
  String clientCertExpired(String date) {
    return 'Šī servera sertifikāta derīguma termiņš beidzās $date. Lai turpinātu, aizstājiet to.';
  }

  @override
  String get clientCertAddButton => 'Pievienot klienta sertifikātu';

  @override
  String get settingsClientCertificates => 'Klienta sertifikāti';

  @override
  String get settingsClientCertificatesSubtitle =>
      'Sertifikāti, kurus šī lietotne uzrāda serveriem, kam tie nepieciešami (mTLS)';

  @override
  String get clientCertSubject => 'Subjekts';

  @override
  String clientCertExpires(String date) {
    return 'Derīgs līdz $date';
  }

  @override
  String get clientCertReplace => 'Aizstāt';

  @override
  String get clientCertAdd => 'Pievienot sertifikātu';

  @override
  String get clientCertAddHostPrompt =>
      'Kuram servera resursdatoram nepieciešams sertifikāts?';

  @override
  String get itemBlockedByParentalControls => 'Tas nav pieejams';

  @override
  String get blockedRatingsCeilingHint =>
      'Bloķējot vērtējumu, tiek bloķēti arī visi par to stingrākie vērtējumi.';

  @override
  String get blockedRatingsUnrankedSection => 'Bloķē tikai pašu vērtējumu';

  @override
  String get settingsHomePage => 'Mājas lapa';

  @override
  String get settingsTwentyFourHourClock => '24 stundu pulkstenis';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Izmantojiet 24 stundu laika formatējumu visur, kur tiek rādīts pulkstenis';

  @override
  String get settingsDateFormat => 'Datuma formāts';

  @override
  String get settingsDateFormatDescription =>
      'Izvēlieties kalendāra un izlaišanas datumu formātu: mēnesis/diena, diena/mēnesis vai lokalizācijas noklusējums';

  @override
  String get dateFormatSystem => 'Lokalizācijas noklusējums';

  @override
  String get dateFormatMonthDay => 'Mēnesis / diena (nov. 10)';

  @override
  String get dateFormatDayMonth => 'Diena / mēnesis (10. nov.)';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'Parādiet jaukšanas pogu navigācijas joslā';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'Rādīt žanru pogu navigācijas joslā';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'Parādiet izlases pogu navigācijas joslā';

  @override
  String get settingsShowLiveTvButtonInNavigation =>
      'Rādīt tiešraides TV pogu navigācijas joslā, kad serverī ir tiešraides TV bibliotēka';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'Parādiet bibliotēkas pogu navigācijas joslā';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'Rādīt Seerr pogu navigācijas joslā';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'Vienmēr rādīt teksta nosaukumus augšējā navigācijas joslā';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'Pārslēgt mājas lapas redzamību katrai bibliotēkai. Restartējiet Moonfin, lai izmaiņas stātos spēkā.';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'Multivides josla un vietējie priekšskatījumi';

  @override
  String get settingsVisualOverlays => 'Vizuālie pārklājumi';

  @override
  String get settingsSeasonalSurprise => 'Sezonas pārsteigums';

  @override
  String get useNativeEmulator => 'Vietējā emulācija';

  @override
  String get useNativeEmulatorSubtitle =>
      'Spēlēt spēles, izmantojot vietējos kodolus, nevis EmulatorJS tīmekļa atskaņotāju';

  @override
  String get emulatorCores => 'Emulatoru kodoli';

  @override
  String get emulatorCoresSubtitle =>
      'Lejupielādēt sistēmas, lai spēlētu spēles tieši ierīcē';

  @override
  String get emulatorCoresDescription =>
      'Izvēlieties, kuras sistēmas instalēt. Kodolus nodrošina projekts libretro, un tie ļauj spēles darbināt tieši ierīcē, nevis pārlūkprogrammas skatā.';

  @override
  String get emulatorCoreDownloading => 'Notiek lejupielāde';

  @override
  String get emulatorCoreUnavailable => 'Nav pieejams šai ierīcei';

  @override
  String get emulatorCoreDownloadFailed =>
      'Neizdevās lejupielādēt kodolu. Pārbaudiet savienojumu un mēģiniet vēlreiz.';

  @override
  String emulatorCoreResetSettings(String system) {
    return 'Atiestatīt $system iestatījumus uz noklusējumu';
  }

  @override
  String get emulatorCoreSettingsReset =>
      'Iestatījumi atiestatīti uz noklusējumu.';

  @override
  String get emulatorCoreResetSettingsFailed =>
      'Neizdevās atiestatīt iestatījumus. Pārbaudiet savienojumu un mēģiniet vēlreiz.';

  @override
  String get downloadedGames => 'Lejupielādētās spēles';

  @override
  String get downloadedGamesSubtitle => 'Atbrīvot vietu, ko aizņem spēļu faili';

  @override
  String get downloadedGamesDescription =>
      'Spēles pirms palaišanas tiek kopētas uz šo ierīci. Noņemiet pabeigtās, lai atbrīvotu vietu. Saglabājumi paliek serverī un netiek dzēsti.';

  @override
  String get downloadedGamesEmpty =>
      'Šajā ierīcē vēl nav lejupielādēta neviena spēle.';

  @override
  String downloadedGamesTotal(int count, String size) {
    return 'Spēles: $count, $size';
  }

  @override
  String get removeAllDownloadedGames => 'Noņemt visas';

  @override
  String removeDownloadedGameConfirm(String title) {
    return 'Vai noņemt „$title“ no šīs ierīces? Nākamajā spēlēšanas reizē spēle tiks lejupielādēta vēlreiz.';
  }

  @override
  String get removeAllDownloadedGamesConfirm =>
      'Vai noņemt visas lejupielādētās spēles no šīs ierīces? Nākamajā spēlēšanas reizē tās tiks lejupielādētas vēlreiz.';

  @override
  String get settingsHigh => 'Augsts';

  @override
  String get settingsLow => 'Zems';

  @override
  String get settingsCustomPath => 'Pielāgots ceļš';

  @override
  String get settingsEnterDownloadFolderPath =>
      'Ievadiet lejupielādes mapes ceļu';

  @override
  String get settingsConcurrentDownloads => 'Vienlaicīgas lejupielādes';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'Maksimālais vienlaikus lejupielādējamo vienumu skaits.';

  @override
  String get settingsAppInfo => 'LIETOTNES INFORMĀCIJA';

  @override
  String get settingsReportAnIssue => 'Ziņot par problēmu';

  @override
  String get settingsReportAnIssueSubtitle =>
      'Atveriet problēmu izsekotāju vietnē GitHub';

  @override
  String get settingsJoinDiscord => 'Pievienojieties Discord';

  @override
  String get settingsJoinDiscordSubtitle => 'Tērzējiet ar kopienu';

  @override
  String get settingsJoinTheDiscord => 'Pievienojieties Discord';

  @override
  String get settingsSupportMoonfin => 'Atbalstiet Moonfin';

  @override
  String get settingsSupportMoonfinSubtitle => 'Uzsauciet izstrādātājam kafiju';

  @override
  String get settingsLegal => 'JURIDISKĀS';

  @override
  String get settingsLicenses => 'Licences';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'Atvērtā koda licences paziņojumi';

  @override
  String get settingsPrivacyPolicy => 'Privātuma politika';

  @override
  String get settingsPrivacyPolicySubtitle => 'Kā Moonfin apstrādā jūsu datus';

  @override
  String get settingsCheckForUpdates => 'Pārbaudiet atjauninājumus';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'Pārbaudiet jaunāko Moonfin versiju';

  @override
  String get settingsBoth => 'Abi';

  @override
  String get settingsShuffleContentTypeFilter =>
      'Satura tipa filtrs jauktā secībā';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'Audio celiņi, apstrāde un caurlaides iespējas';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'Automatizēta atskaņošana un secība';

  @override
  String get settingsSyncplaySubtitle => 'Sinhronizācijas loģika grupu sesijām';

  @override
  String get settingsSkipIntrosAndOutros =>
      'Vai izlaist ievadus un noslēgumus?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return 'Segmenti: $segment';
  }

  @override
  String get settingsMediaSegmentCountdown =>
      'Multivides segmenta atpakaļskaitīšana';

  @override
  String get settingsProgressBar => 'Progresa josla';

  @override
  String get settingsTimer => 'Taimeris';

  @override
  String get settingsNone => 'Nav';

  @override
  String get settingsSkipButtonAutoHide =>
      'Automātiski paslēpt izlaišanas pogu';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Automātiski paslēpt ievada un beigu izlaišanas pogu pēc dažām sekundēm.';

  @override
  String get settingsPromptUser => 'Pamudināt lietotāju';

  @override
  String get settingsSkip => 'Izlaist';

  @override
  String get settingsDoNothing => 'Nedariet neko';

  @override
  String get settingsMaxBitrateDescription =>
      'Ierobežojiet straumēšanas bitu pārraides ātrumu. Saturs, kas pārsniedz šo slieksni, tiks pārkodēts, lai tas ietilptu.';

  @override
  String get settingsMaxResolutionDescription =>
      'Ierobežojiet maksimālo izšķirtspēju, ko atskaņotājs pieprasīs. Augstākas izšķirtspējas saturs tiks pārkodēts uz leju.';

  @override
  String get settingsPlayerZoomDescription =>
      'Kā video mērogot, lai tas atbilstu ekrānam.';

  @override
  String get settingsPlaybackEngineAndroidTv => 'Playback Engine (Android TV)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Izvēlieties noklusējuma atskaņošanas programmu Android TV ierīcēs. Izmaiņas attiecas uz nākamo atskaņošanas sesiju.';

  @override
  String get settingsPlaybackEngineMedia3Recommended => 'Media3 (ieteicams)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (mantots)';

  @override
  String get settingsRedetectDisplay => 'Atkārtoti noteikt displeju';

  @override
  String get settingsRedetectDisplayDescription =>
      'Vēlreiz pārbaudiet, kādus HDR formātus atbalsta televizors. Izmantojiet šo iespēju, ja Dolby Vision vai HDR10 saturs tiek pārkodēts pēc tam, kad televizors vai uztvērējs tika ieslēgts novēloti.';

  @override
  String get settingsDisplayIsSdr => 'Mans televizors neatbalsta HDR';

  @override
  String get settingsDisplayIsSdrDescription =>
      'Pārtrauciet HDR atbalsta ziņošanu šim displejam. Izmantojiet šo iespēju tikai tad, ja noteikšana joprojām uzrāda HDR, ko jūsu televizors patiesībā nespēj attēlot.';

  @override
  String settingsDisplayRedetected(String formats) {
    return 'Displejs noteikts atkārtoti: $formats';
  }

  @override
  String get settingsDisplayNoHdrDetected => 'HDR formāti netika noteikti';

  @override
  String get settingsDisplayMarkedSdr => 'Displejs saglabāts kā SDR';

  @override
  String get settingsDolbyVisionFallback => 'Dolby Vision atkāpšanās';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Dolby Vision nosaukumu darbība ierīcēs bez Dolby Vision dekodēšanas.';

  @override
  String get settingsAskEachTime => 'Jautājiet katru reizi';

  @override
  String get settingsPreferHdr10Fallback =>
      'Dodiet priekšroku HDR10 atkāpšanās režīmam';

  @override
  String get settingsPreferServerTranscode =>
      'Dod priekšroku servera pārkodēšanai';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision Profile 7 tiešā atskaņošana';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Kontrolē, vai Dolby Vision 7. profila uzlabošanas slāņa straumēm ir jāvirza atskaņošana.';

  @override
  String get settingsAutoAftkrtEnabled => 'Automātiski';

  @override
  String get settingsEnabledOnThisDevice => 'Iespējots';

  @override
  String get settingsDisabledPreferTranscode => 'Izslēgts';

  @override
  String get settingsResumeRewindDescription =>
      'Cik sekundes vajadzētu attīt, atsākot atskaņošanu (no Turpināt skatīšanos vai multivides vienuma lapas)?';

  @override
  String get settingsUnpauseRewindDescription =>
      'Cik sekundes vajadzētu attīt, atsākot atskaņošanu pēc pauzes pogas nospiešanas?';

  @override
  String get settingsSkipBackLengthDescription =>
      'Cik sekundes pāriet atpakaļ pēc attīšanas pogas nospiešanas.';

  @override
  String get settingsOneSecond => '1 sekunde';

  @override
  String get settingsThreeSeconds => '3 sekundes';

  @override
  String get settingsFortyFiveSeconds => '45 sekundes';

  @override
  String get settingsSixtySeconds => '60 sekundes';

  @override
  String get settingsSkipForwardLengthDescription =>
      'Cik sekundes, lai pārietu uz priekšu pēc pārtīšanas pogas nospiešanas.';

  @override
  String get settingsHideControlsAfter => 'Paslēpt vadīklas pēc';

  @override
  String get settingsHideControlsAfterDescription =>
      'Cik ilgi atskaņotāja vadīklas paliek ekrānā pēc pēdējā pogas spiediena, pieskāriena vai peles kustības.';

  @override
  String get settingsHdrControlsDimming => 'Aptumšot vadīklas HDR režīmā';

  @override
  String get settingsHdrControlsDimmingDescription =>
      'Blakus HDR video baltā krāsa izskatās daudz spilgtāka, tāpēc atskaņošanas laikā vadīklas tiek aptumšotas par šo vērtību.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'Bitu plūsma AC3 ārējam dekodētājam';

  @override
  String get settingsCinemaMode => 'Kino režīms';

  @override
  String get settingsCinemaModeSubtitle =>
      'Pirms galvenās funkcijas atskaņojiet reklāmkadrus/prerolls';

  @override
  String get settingsCinemaModeEpisodes => 'Kino režīms sērijām';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Atskaņot ievadklipus arī pirms seriālu sērijām';

  @override
  String get settingsNextUpDisplayDescription =>
      'Paplašinātajā versijā tiek rādīta pilna kartīte ar sērijas noformējumu un aprakstu. Minimāls parāda kompaktu atpakaļskaitīšanas pārklājumu. Atspējots, uzvedne tiek paslēpta pilnībā.';

  @override
  String get settingsShort => 'Īss';

  @override
  String get settingsLong => 'Garš';

  @override
  String get settingsVeryLong => 'Ļoti garš';

  @override
  String get settingsVideoStartDelay => 'Video sākuma aizkave';

  @override
  String settingsMillisecondsValue(int value) {
    return '$value ms';
  }

  @override
  String get settingsLiveTvDirect => 'TV tiešraide';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'Iespējot tiešo atskaņošanu TV tiešraidei';

  @override
  String get settingsOpenGroups => 'Atveriet Grupas';

  @override
  String get settingsOpenGroupsSubtitle =>
      'Izveidojiet SyncPlay grupas, pievienojieties tām vai pārvaldiet tās';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay iespējots';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'Iespējot grupas skatīšanās funkcijas';

  @override
  String get settingsSyncplayButton => 'SyncPlay poga';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'Parādiet pogu SyncPlay navigācijas joslā';

  @override
  String get settingsSyncplayAdvancedCorrection => 'Papildu korekcija';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'Iespējot precīzas sinhronizācijas loģiku';

  @override
  String get settingsSyncplaySyncCorrection => 'Sinhronizācijas korekcija';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'Automātiski pielāgojiet atskaņošanu, lai saglabātu sinhronizāciju';

  @override
  String get settingsSyncplaySpeedToSync => 'Sinhronizācijas ātrums';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'Lai sinhronizētu, izmantojiet atskaņošanas ātruma regulēšanu';

  @override
  String get settingsSyncplaySkipToSync => 'Pāriet uz sinhronizāciju';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'Izmantojiet meklēšanu, lai sinhronizētu';

  @override
  String get settingsSyncplayMinimumSpeedDelay => 'Minimālā ātruma aizkave';

  @override
  String get settingsSyncplayMaximumSpeedDelay => 'Maksimālā ātruma aizkave';

  @override
  String get settingsSyncplaySpeedDuration => 'Ātruma ilgums';

  @override
  String get settingsSyncplayMinimumSkipDelay => 'Minimālā izlaišanas aizkave';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay papildu nobīde';

  @override
  String get onNow => 'Ieslēgts Tagad';

  @override
  String get collections => 'Kolekcijas';

  @override
  String get lastPlayed => 'Pēdējo reizi spēlēts';

  @override
  String libraryNameWithServer(String libraryName, String serverName) {
    return '$libraryName ($serverName)';
  }

  @override
  String latestLibraryName(String libraryName) {
    return 'Jaunākais $libraryName';
  }

  @override
  String recentlyReleasedLibraryName(String libraryName) {
    return 'Nesen izdots: $libraryName';
  }

  @override
  String get autoplayNextEpisode => 'Automātiski atskaņot nākamo sēriju';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'Automātiski atskaņot nākamo sēriju, kad tā ir pieejama.';

  @override
  String get skipSilenceTitle => 'Izlaist klusumu';

  @override
  String get skipSilenceSubtitle =>
      'Automātiski izlaist klusos audio segmentus, ja to atbalsta straume.';

  @override
  String get allowExternalAudioEffectsTitle => 'Atļaut ārējos audio efektus';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'Atļaut ekvalaizera un efektu lietotnēm (piem., Wavelet) pievienoties Media3 atskaņošanas sesijām.';

  @override
  String get disableTunnelingTitle => 'Atspējot tunelēšanu';

  @override
  String get disableTunnelingSubtitle =>
      'Piespiedu atskaņošana bez tunelēšanas. Noderīga ierīcēm ar tunelēšanas audio/video pārtraukumiem.';

  @override
  String get enableTunnelingTitle => 'Iespējot tunelēšanu';

  @override
  String get enableTunnelingSubtitle =>
      'Paplašināts. Novirza audio un video caur saistītu aparatūras ceļu. Pēc noklusējuma izslēgts, jo dažās ierīcēs tas rada audio un video pārrāvumus.';

  @override
  String get mapDolbyVisionP7Title => 'Kartē Dolby Vision profilu 7 ar HEVC';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'Atskaņojiet Dolby Vision profila 7 straumes kā ar HDR10 saderīgu HEVC ierīcēs, kas nav DV.';

  @override
  String get stripDolbyVisionHdr10PlusTitle =>
      'Atskaņot Dolby Vision ar HDR10+ kā HDR10+';

  @override
  String get stripDolbyVisionHdr10PlusSubtitle =>
      'Izlaist Dolby Vision slāni video, kuriem ir arī HDR10+. Ieslēdziet šo iestatījumu, ja šādos video ir skaņa, bet ekrāns ir melns.';

  @override
  String get subtitlesUseEmbeddedStyles =>
      'Izmantojiet iegultos subtitru stilus';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'Lietojiet subtitru celiņā iegultās krāsas, fontus un novietojumu. Atspējojiet, lai tā vietā izmantotu subtitru stila preferences.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'Izmantojiet iegultos subtitru fontu izmērus';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'Lietojiet subtitru celiņā iegultos fonta lieluma ieteikumus. Atspējojiet, lai izmantotu subtitru izmēru no jūsu stila preferencēm.';

  @override
  String get showMediaDetailsOnLibraryPage => 'Rādīt multivides informāciju';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'Rādīt izvēlētā vienuma informāciju bibliotēkas lapu augšdaļā.';

  @override
  String get libraryCardTitles => 'Nosaukumi zem plakātiem';

  @override
  String get libraryCardTitlesDescription =>
      'Rādīt katra vienuma nosaukumu un informāciju zem tā attēla bibliotēkas režģos.';

  @override
  String get useDetailedSubHeadings =>
      'Izmantojiet detalizētus apakšvirsrakstus';

  @override
  String get useDetailedSubHeadingsDescription =>
      'Rādīt detalizētu vai minimālu apakšrindu bibliotēkas lapās.';

  @override
  String get savedThemesDeleteDialogTitle => 'Vai dzēst saglabāto motīvu?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'Vai noņemt \"$themeName\" no šīs ierīces kešatmiņas?';
  }

  @override
  String get themeStore => 'Tēmu veikals';

  @override
  String get themeStoreSubtitle => 'Pārlūkojiet un saglabājiet kopienas tēmas';

  @override
  String get themeStoreDescription =>
      'Saglabājiet tēmu, lai to izmantotu tāpat kā citas saglabātās tēmas.';

  @override
  String get themeStoreEmpty => 'Pašlaik nav pieejama neviena tēma.';

  @override
  String get themeStoreLoadFailed =>
      'Neizdevās ielādēt tēmu veikalu. Pārbaudiet savienojumu un mēģiniet vēlreiz.';

  @override
  String get themeStoreSave => 'Saglabāt';

  @override
  String get themeStoreSaveAndApply => 'Saglabāt un lietot';

  @override
  String get themeStoreSaved => 'Saglabāts';

  @override
  String get themeStoreInvalidMessage => 'Šo tēmu neizdevās ielādēt.';

  @override
  String get themeStoreNetworkErrorMessage =>
      'Neizdevās lejupielādēt šo motīvu. Pārbaudiet savienojumu un mēģiniet vēlreiz.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return 'Saglabāts “$themeName”.';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return 'Izdzēsts \"$themeName\" no šīs ierīces.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return 'Nevarēja izdzēst \"$themeName\".';
  }

  @override
  String get savedThemesTitle => 'Saglabātie motīvi';

  @override
  String get savedThemesEmpty =>
      'Šim serverim netika atrasts neviens saglabāts motīvs.';

  @override
  String get savedThemesListDescription =>
      'Motīvi no jūsu servera un tie, kurus saglabājāt no Motīvu veikala. Šeit var dzēst tikai Motīvu veikala motīvus.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • Pašlaik aktīvs';
  }

  @override
  String get savedThemesDeleteTooltip => 'Dzēst saglabāto motīvu';

  @override
  String get savedThemesManageSubtitle =>
      'Pārvaldiet šajā ierīcē lejupielādētos spraudņu motīvus';

  @override
  String get themePreview => 'Priekšskatījums';

  @override
  String get themePreviewKeep => 'Saglabāt';

  @override
  String get themePreviewRevert => 'Atgriezt';

  @override
  String themeLayoutPromptTitle(String themeName) {
    return 'Motīvam „$themeName“ ir savs izkārtojums';
  }

  @override
  String themeLayoutPromptMessage(String settings) {
    return 'Vai izmantot tā izkārtojumu arī šajā ierīcē? Tas mainīs: $settings.';
  }

  @override
  String get themeLayoutUse => 'Izmantot tā izkārtojumu';

  @override
  String get themeLayoutKeepMine => 'Paturēt savus';

  @override
  String get themeLayoutRestore => 'Atjaunot iepriekšējo izkārtojumu';

  @override
  String get themeLayoutScreens => 'Informācijas lapas izkārtojums';

  @override
  String get themeLayoutMediaBar => 'Multivides joslas izkārtojums';

  @override
  String get themeScreenLayouts => 'Izmantot motīva izkārtojumu';

  @override
  String themeMediaBarLayoutSubtitle(String themeName) {
    return 'Motīvs „$themeName“ izkārto multivides joslu savā veidā, aizstājot augstāk esošo režīmu';
  }

  @override
  String themeScreenLayoutsSubtitle(String themeName) {
    return 'Motīvs „$themeName“ izkārto šo lapu savā veidā, aizstājot augstāk esošo stilu';
  }

  @override
  String get themeEditor => 'Tēmas redaktors';

  @override
  String get themeEditorSubtitle =>
      'Pārlūkprogrammā atveriet Moonfin motīvu redaktoru';

  @override
  String get homeScreen => 'Sākuma ekrāns';

  @override
  String get bottomBar => 'Apakšējā josla';

  @override
  String get homeRowsStyleClassic => 'Klasika';

  @override
  String get homeRowsStyleModern => 'Mūsdienīgs';

  @override
  String get homeRowsStyleCarousel => 'Karuselis';

  @override
  String get homeRowsSection => 'Sākuma rindas';

  @override
  String get rowsType => 'Rindu veids';

  @override
  String get rowsTypeDescription =>
      'Classic saglabā katras rindas attēla veidu un informācijas pārklājumu. Modern izmanto rindas no portreta uz fonu.';

  @override
  String get modernCardsOnMyMediaRow =>
      'Modernas kartītes rindā „Mana multivide“';

  @override
  String get modernCardsOnMyMediaRowDescription =>
      'Rādīt pielāgojamus plakātus, kas izplešas fokusā. Atspējojiet, lai vienmēr rādītu horizontālu sīktēlu.';

  @override
  String get homeRowsAllRows => 'Visas rindas';

  @override
  String get homeRowsAllRowsTypeDescription =>
      'To izmanto rindas ar iestatījumu „Sekot visām rindām“';

  @override
  String get homeRowsAllRowsImageTypeDescription =>
      'Kartītes attēls rindām ar iestatījumu „Sekot visām rindām“';

  @override
  String get homeRowTypeCarouselDescription =>
      'Informācijas panelis zem rindas';

  @override
  String get homeRowTypeModernDescription =>
      'Īsa informācijas rinda zem kartītes';

  @override
  String get homeRowTypeClassicDescription =>
      'Izvēlieties attēla veidu, informācija Sākuma augšdaļā';

  @override
  String get homeRowTypeClassicPlainDescription =>
      'Kartītes saglabā savu formu, bez informācijas';

  @override
  String get homeRowFollowAllRows => 'Sekot visām rindām';

  @override
  String homeRowFollowAllRowsNow(String type) {
    return 'Pašlaik: $type';
  }

  @override
  String homeRowFollowAllRowsLine(String type) {
    return 'Sekot visām rindām ($type)';
  }

  @override
  String get homeRowDetailsOn => 'Informācija ieslēgta';

  @override
  String get homeRowDetailsOff => 'Informācija izslēgta';

  @override
  String get homeRowDetailsCarouselDescription =>
      'Rādīt iezīmētā vienuma informāciju panelī zem rindas';

  @override
  String get homeRowDetailsModernDescription =>
      'Rādīt iezīmētā vienuma vērtējumus un aprakstu zem tā kartītes';

  @override
  String get homeRowDetailsClassicDescription =>
      'Rādīt iezīmētā vienuma informāciju Sākuma augšdaļā';

  @override
  String get homeRowImageTypeDescription => 'Šīs rindas kartītes attēls';

  @override
  String get homeRowOptions => 'Opcijas';

  @override
  String get homeRowShowOnHome => 'Rādīt Sākumā';

  @override
  String get homeRowMusicNote =>
      'Mūzikas rindās saglabājas kvadrātveida vāki un nekad netiek rādīta informācija, tāpēc iestatījumi „Karuselis“, „Attēla veids“ un „Informācija“ šeit nav pieejami.';

  @override
  String get homeRowMyMediaNote =>
      'Sadaļā „Mana multivide“ saglabājas bibliotēku flīzes un nekad netiek rādīta informācija, tāpēc iestatījumi „Karuselis“, „Attēla veids“ un „Informācija“ šeit nav pieejami.';

  @override
  String get homeRowMergedNextUpNote =>
      'Apvienots ar rindu „Turpināt skatīties“, kas nosaka šīs rindas izskatu.';

  @override
  String get sortOrder => 'Kārtošanas secība';

  @override
  String get ascending => 'Augošā secībā';

  @override
  String get descending => 'Dilstošā secībā';

  @override
  String get displayFavoritesRows => 'Parādīt izlases rindas';

  @override
  String get displayFavoritesRowsSubtitle =>
      'Rādīt iecienītākās filmas, seriālus un citas iecienītākās rindas sākuma sadaļās.';

  @override
  String get favoritesRowSorting => 'Izlases rindu kārtošana';

  @override
  String get favoritesRowSortingDescription =>
      'Kārtot izlases rindas pēc pievienošanas datuma, izlaišanas datuma, alfabēta un daudz ko citu.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Kārtot izlases rindas augošā vai dilstošā secībā.';

  @override
  String get displayCollectionsRows => 'Parādīt kolekciju rindas';

  @override
  String get displayCollectionsRowsSubtitle =>
      'Rādīt kolekciju rindas sākuma sadaļās.';

  @override
  String get collectionsRowSorting => 'Kolekciju rindu šķirošana';

  @override
  String get collectionsRowSortingDescription =>
      'Kārtot kolekciju rindas pēc pievienošanas datuma, izlaišanas datuma, alfabēta un daudz ko citu.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Kārtot kolekciju rindas augošā vai dilstošā secībā.';

  @override
  String get collectionsRowShowEpisodes => 'Rādīt atsevišķas sērijas';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Izvērst seriālus, lai katra sērija tiktu rādīta atsevišķi.';

  @override
  String get displayGenresRows => 'Rādīt žanru rindas';

  @override
  String get displayGenresRowsSubtitle => 'Rādīt Žanru rindas sākuma sadaļās.';

  @override
  String get genresRowSorting => 'Žanri rindu šķirošana';

  @override
  String get genresRowSortingDescription =>
      'Kārtot Žanru rindas pēc pievienošanas datuma, izlaišanas datuma, alfabēta un daudz ko citu.';

  @override
  String get genresRowSortOrderDescription =>
      'Kārtot žanru rindas augošā vai dilstošā secībā.';

  @override
  String get genresRowItems => 'Žanri Rindas vienumi';

  @override
  String get genresRowItemsDescription =>
      'Rādīt filmas, seriālus vai abus rindās Žanri.';

  @override
  String get displayStudiosRows => 'Rādīt studiju rindu';

  @override
  String get displayStudiosRowsSubtitle =>
      'Rādīt studiju rindu sākuma sadaļās.';

  @override
  String get sinceYouWatched => 'Jo noskatījāties';

  @override
  String get sinceYouWatchedRowTitle => 'Tāpēc, ka noskatījāties';

  @override
  String sinceYouWatchedItemRowTitle(String title) {
    return 'Jo noskatījāties „$title“';
  }

  @override
  String sinceYouWatchedRowNumber(int number) {
    return 'Rinda „Jo noskatījāties“ $number';
  }

  @override
  String get displaySinceYouWatchedRows => 'Rādīt rindas „Jo noskatījāties“';

  @override
  String get displaySinceYouWatchedRowsSubtitle =>
      'Rādīt un pielāgot rindas „Jo noskatījāties“ sākuma sadaļās.';

  @override
  String get sinceYouWatchedSource => 'Ieteikumu avots';

  @override
  String get sinceYouWatchedSourceDescription =>
      'Izvēlieties ieteikumu avotu (pielāgoto lokālo algoritmu „Moonfin Recommends“, „Server Recommends“ no jūsu multivides servera vai TMDb līdzības metriku. Piezīme: tiešsaistes ieteikumiem nepieciešama Seerr integrācija).';

  @override
  String get sinceYouWatchedSourceLocal => 'Moonfin Recommends';

  @override
  String get sinceYouWatchedSourceServer => 'Servera ieteikumi';

  @override
  String get sinceYouWatchedSourceOnline => 'TMDb līdzība';

  @override
  String get sinceYouWatchedSourceType => 'Avota veids';

  @override
  String get sinceYouWatchedSourceTypeDescription =>
      'Izvēlieties ieteicamo vienumu veidu';

  @override
  String get sinceYouWatchedSourceItem => 'Avota vienums';

  @override
  String get sinceYouWatchedSourceItemDescription =>
      'Izvēlieties, uz kuru avota vienumu balstīt ieteikumus';

  @override
  String get sinceYouWatchedRecentlyWatched => 'Nesen skatītie';

  @override
  String get sinceYouWatchedNumRows => 'Pievienojamo rindu skaits';

  @override
  String get sinceYouWatchedNumRowsDescription =>
      'Izvēlieties, cik rindu „Jo noskatījāties“ rādīt (1-5)';

  @override
  String get sinceYouWatchedIncludeWatched => 'Iekļaut iepriekš skatītos';

  @override
  String get sinceYouWatchedIncludeWatchedSubtitle =>
      'Iekļaut skatītos vienumus ieteikumos';

  @override
  String get studiosRowSorting => 'Studiju rindu kārtošana';

  @override
  String get studiosRowSortingDescription =>
      'Studiju rinda pēc nosaukuma, nesen pievienotā satura un citiem kritērijiem.';

  @override
  String get studiosRowSortOrderDescription =>
      'Izvēlieties augošu vai dilstošu kārtošanas secību.';

  @override
  String get selectStudiosToInclude => 'Atlasīt iekļaujamās studijas';

  @override
  String get selectStudiosToIncludeDescription =>
      'Izvēlieties, kuras studijas iekļaut sākuma rindā.';

  @override
  String get selectAllStudios => 'Atlasiet visu';

  @override
  String get deselectAllStudios => 'Noņemt visas atzīmes';

  @override
  String get tvStudiosFilter => 'TV studijas';

  @override
  String get movieStudiosFilter => 'Filmu studijas';

  @override
  String get selectedStudiosFilter => 'Atlasītās studijas';

  @override
  String get unselectedStudiosFilter => 'Neatlasītās studijas';

  @override
  String get filtersHeader => 'Filtri';

  @override
  String get showHeader => 'Rādīt';

  @override
  String get displayPlaylistsRows => 'Rādīt atskaņošanas sarakstu rindas';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'Rādīt atskaņošanas sarakstu rindas sākuma ekrāna sadaļās.';

  @override
  String get playlistsRowSorting => 'Atskaņošanas sarakstu rindu kārtošana';

  @override
  String get playlistsRowSortingDescription =>
      'Kārtojiet atskaņošanas sarakstu rindas pēc pievienošanas datuma, izdošanas datuma, alfabēta un citiem kritērijiem.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Kārtot atskaņošanas sarakstu rindas augošā vai dilstošā secībā.';

  @override
  String get playlistsRowShowEpisodes => 'Rādīt atsevišķas sērijas';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Izvērst seriālus, lai katra sērija tiktu rādīta atsevišķi.';

  @override
  String get displayAudioRows => 'Rādīt audio rindas';

  @override
  String get displayAudioRowsSubtitle =>
      'Rādīt audio rindas sākuma ekrāna sadaļās.';

  @override
  String get audioRowsSorting => 'Audio rindu kārtošana';

  @override
  String get audioRowsSortingDescription =>
      'Kārtojiet audio rindas pēc pievienošanas datuma, izdošanas datuma, alfabēta un citiem kritērijiem.';

  @override
  String get audioRowsSortOrderDescription =>
      'Kārtot audio rindas augošā vai dilstošā secībā.';

  @override
  String get sorting => 'Kārtošana';

  @override
  String get imdbRowsSorting => 'IMDb rindu kārtošana';

  @override
  String get imdbRowsSortingDescription =>
      'Kārtot IMDb rindas pēc nosaukuma, izlaišanas datuma, vērtējuma un citiem kritērijiem.';

  @override
  String get imdbRowsSortOrderDescription =>
      'Kārtot IMDb rindas augošā vai dilstošā secībā.';

  @override
  String get tmdbRowsSorting => 'TMDB rindu kārtošana';

  @override
  String get tmdbRowsSortingDescription =>
      'Kārtot TMDB rindas pēc nosaukuma, iznākšanas datuma, vērtējuma un citiem kritērijiem.';

  @override
  String get tmdbRowsSortOrderDescription =>
      'Kārtot TMDB rindas augošā vai dilstošā secībā.';

  @override
  String get seerrRowsSorting => 'Seerr rindu kārtošana';

  @override
  String get seerrRowsSortingDescription =>
      'Kārtot Seerr rindas pēc nosaukuma, izlaišanas datuma, vērtējuma un citiem kritērijiem.';

  @override
  String get seerrRowsSortOrderDescription =>
      'Kārtot Seerr rindas augošā vai dilstošā secībā.';

  @override
  String get externalRowSortDefault => 'Noklusējums (saraksta secība)';

  @override
  String get externalRowSortName => 'Vārds';

  @override
  String get externalRowSortReleaseDate => 'Izdošanas datums';

  @override
  String get externalRowSortRating => 'Vērtējums';

  @override
  String get externalRowSortPopularity => 'Popularitāte';

  @override
  String get externalRowSortShuffle => 'Jaukt';

  @override
  String get audioPlaylists => 'Audio atskaņošanas saraksti';

  @override
  String get appearance => 'Izskats';

  @override
  String get layout => 'Izkārtojums';

  @override
  String get theme => 'Tēma';

  @override
  String get keyboard => 'Tastatūra';

  @override
  String get navButtons => 'Pogas';

  @override
  String get rendering => 'Renderēšana';

  @override
  String get mpvConfiguration => 'MPV konfigurācija';

  @override
  String get cardSize => 'Kartes izmērs';

  @override
  String get externalPlayerApp => 'Ārējā atskaņotāja lietotne';

  @override
  String get externalPlayerAppDescription =>
      'Iestatiet ārējo atskaņotāju, lai iespējotu atskaņošanu ar ilgu piespiešanu';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'Rādīt lietotņu atlasītāju, kad sākas atskaņošana.';

  @override
  String get loadingInstalledPlayers =>
      'Notiek instalēto atskaņotāju ielāde...';

  @override
  String get connection => 'Savienojums';

  @override
  String get locallyDecodedCodecs => 'Lokāli dekodētie kodeki';

  @override
  String get transcodeTargetCodecs => 'Pārkodēšanas mērķa kodeki';

  @override
  String get passthrough => 'Caurlaide';

  @override
  String get supportedOnThisDevice => 'Atbalstīts šajā ierīcē';

  @override
  String get notSupportedOnThisDevice => 'Netiek atbalstīts šajā ierīcē';

  @override
  String get mediaPlayerBehavior => 'Multivides atskaņotāja uzvedība';

  @override
  String get playbackEnhancements => 'Atskaņošanas uzlabojumi';

  @override
  String get alwaysOn => 'Vienmēr ieslēgts.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'Nomainiet Skip Outro ar nākamo displeju';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'Rādīt pārklājumu Next Up, nevis pogu Izlaist Outro.';

  @override
  String get playerRouting => 'Spēlētāja maršrutēšana';

  @override
  String get preferSoftwareDecoders =>
      'Dodiet priekšroku programmatūras dekodētājiem';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'Pirms aparatūras dekodētājiem izmantojiet FFmpeg (audio) un libgav1 (AV1). Atspējot, ja pārtrūkst HDMI audio caurlaide.';

  @override
  String get hevcSoftwareDirectPlay =>
      'HEVC tiešā atskaņošana (programmatūras dekodēšana)';

  @override
  String get hevcSoftwareDirectPlaySubtitle =>
      'Atskaņo HEVC līdz 1080p no sākotnējā faila, nepieprasot serverim to pārkodēt. Šis Apple TV to dekodē programmatūriski, tāpēc apjomīgi 10 bitu vai augsta bitu ātruma faili var raustīties.';

  @override
  String get av1SoftwareUhdDirectPlay =>
      '4K AV1 tiešā atskaņošana (programmatūras dekodēšana)';

  @override
  String get av1SoftwareUhdDirectPlaySubtitle =>
      'Atskaņo AV1 virs 1080p, tostarp HDR10, no sākotnējā faila, nepieprasot serverim to pārkodēt. Šī ierīce AV1 dekodē programmatūriski, tāpēc apjomīgi 4K vai augsta bitu ātruma faili var raustīties.';

  @override
  String get cadenceSlowdown => 'Plūdena 24 fps atskaņošana 60 Hz televizorā';

  @override
  String get cadenceSlowdownSubtitle =>
      'Kad kadru ātruma saskaņošana ir izslēgta, atskaņo 24 fps video par 0,1% lēnāk, lai tas atbilstu televizoram bez izlaistiem kadriem. Netiek izmantots, ja audio tiek nodots uztvērējam tiešā caurlaidē.';

  @override
  String get upscaleLowResolutionVideo => 'Mērogot video zem 1080p';

  @override
  String get upscaleLowResolutionVideoSubtitle =>
      'Uzlabo SD un 720p video asumu, pielāgojot to ekrānam. Nepieciešama iOS, tvOS vai macOS 26 versija, un tas patērē vairāk enerģijas. HDR un Dolby Vision tiek atskaņoti kā parasti.';

  @override
  String get upscaleFullHdVideo => 'Mērogot 1080p video';

  @override
  String get upscaleFullHdVideoSubtitle =>
      'Uzlabo 1080p video asumu ekrānos ar izšķirtspēju virs 1080p, piemēram, 4K televizorā. Nepieciešama iOS, tvOS vai macOS 26 versija, un tas patērē vairāk enerģijas. Apple TV ierīcē Dolby Atmos formātā Dolby Digital Plus tiek atskaņots kā parasta telpiskā skaņa.';

  @override
  String get upscaleAnimationLineArt => 'Mērogot anime (līniju grafikai)';

  @override
  String get upscaleAnimationLineArtSubtitle =>
      'Izmanto zīmētai animācijai paredzētu mērogotāju animācijas seriāliem un visam saturam žanrā „Anime“ līdz 1080p. Nepieciešama iOS, tvOS vai macOS 26 versija, un tas patērē vairāk enerģijas.';

  @override
  String get hdrToneMapping => 'HDR toņu kartēšana';

  @override
  String get hdrToneMappingDescription =>
      'Iestatiet ekrāna maksimālo spilgtumu, un spilgtāk veidotam HDR10 saturam toņu kartēšana tiks veikta lietotnē Moonfin, nevis ekrānā. Nepieciešama tvOS vai macOS 26 versija. Dolby Vision un HDR10+ tiek atskaņoti kā parasti. Apple TV ierīcē Dolby Atmos formātā Dolby Digital Plus tiek atskaņots kā parasta telpiskā skaņa.';

  @override
  String get binauralHeadphones => 'Binaurālais audio austiņām';

  @override
  String get binauralHeadphonesSubtitle =>
      'Atskaņo 5.1 un 7.1 audio kā 3D stereo, lai telpiskā skaņa skanētu jums apkārt. Tiek izmantots tikai tad, kad ir pievienotas austiņas.';

  @override
  String get atmosSpeakerLayout => 'Atmos skaļruņu izkārtojums';

  @override
  String get atmosSpeakerLayoutDescription =>
      'Saglabā Dolby Atmos video failiem, kurus Apple TV dekodē pats, piemēram, AV1. Izvēlieties sava uztvērēja vai skaņas paneļa skaļruņu izkārtojumu vai atstājiet izslēgtu, ja tas neatbalsta Atmos.';

  @override
  String get loudnessTarget => 'Mērķa skaļums';

  @override
  String get loudnessTargetDescription =>
      'Pastiprina klusi miksētas filmas un seriālus līdz vienmērīgam skaļumam. Nekas netiek padarīts klusāks. Kad šī funkcija ir ieslēgta, Atmos tiek atskaņots kā parasta telpiskā skaņa un tiešā caurlaide ir izslēgta.';

  @override
  String get loudnessTargetStandard => 'Standarta (-24 LUFS)';

  @override
  String get loudnessTargetLoud => 'Skaļš (-16 LUFS)';

  @override
  String get bufferAhead => 'Iepriekšējā buferizācija';

  @override
  String get bufferAheadDescription =>
      'Cik daudz video tiek ielādēts uz priekšu atskaņošanas laikā. Lielāks apjoms palīdz vājā savienojumā, bet izmanto vairāk krātuves. Tas neietekmē tiešraides TV un pārkodētos video.';

  @override
  String get bufferAheadWholeVideo => 'Viss video';

  @override
  String get cadenceTipTitle => 'Ieslēgt kadru ātruma saskaņošanu';

  @override
  String get cadenceTipMessage =>
      'Šo video nevar plūdeni atskaņot ar televizora pašreizējo atsvaidzes intensitāti. Savā Apple TV atveriet Iestatījumi > Video un audio > Saskaņot saturu un ieslēdziet kadru ātruma saskaņošanu.';

  @override
  String get cadenceTipSlowdownHint =>
      'Vai ieslēdziet „Plūdena 24 fps atskaņošana 60 Hz televizorā“ lietotnē Moonfin sadaļā Atskaņošana > Kvalitāte un dekodēšana.';

  @override
  String get useExternalPlayer => 'Izmantojiet ārējo atskaņotāju';

  @override
  String get useExternalPlayerSubtitle =>
      'Atveriet video atskaņošanu Android TV atlasītajā ārējā lietotnē.';

  @override
  String get externalPlayerLiveTvOnly => 'Tikai tiešraides TV';

  @override
  String get externalPlayerLiveTvOnlySubtitle =>
      'Izmantot ārējo atskaņotāju tiešraides TV saturam, bet visu pārējo atskaņot iebūvētajā atskaņotājā.';

  @override
  String get automaticQueuing => 'Automātiskā rindā';

  @override
  String get preferSdhSubtitles => 'Dodiet priekšroku SDH subtitriem';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Veicot automātisko atlasi, piešķiriet prioritāti SDH/CC subtitru celiņiem.';

  @override
  String get preferTextSubtitles => 'Dot priekšroku teksta subtitriem';

  @override
  String get preferTextSubtitlesSubtitle =>
      'Dot priekšroku teksta subtitriem (SRT, VTT), nevis attēlu formātiem (PGS, VobSub).';

  @override
  String get preferExternalSubtitles => 'Dot priekšroku ārējiem subtitriem';

  @override
  String get preferExternalSubtitlesSubtitle =>
      'Dot priekšroku ārējiem subtitru failiem, nevis iegultajiem celiņiem.';

  @override
  String get rewindSubtitles => 'Subtitri pēc īsas attīšanas';

  @override
  String get rewindSubtitlesDescription =>
      'Kad subtitri ir izslēgti, attinot atpakaļ par 30 sekundēm vai mazāk, tie tiek parādīti, līdz atskaņošana sasniedz iepriekšējo vietu.';

  @override
  String get quickSubtitleToggle => 'Ātra subtitru pārslēgšana';

  @override
  String get quickSubtitleToggleDescriptionTv =>
      'Kad vadīklas ir paslēptas, nospiediet pogu Uz augšu vai īsi nospiediet tālvadības pults pogu CC, lai ieslēgtu vai izslēgtu subtitrus. Turiet nospiestu CC, lai izvēlētos celiņu.';

  @override
  String get quickSubtitleToggleDescriptionMobile =>
      'Pieskarieties subtitru pogai, lai ieslēgtu vai izslēgtu subtitrus. Turiet to nospiestu, lai izvēlētos celiņu.';

  @override
  String get quickSubtitleToggleDescriptionDesktop =>
      'Nospiediet C vai noklikšķiniet uz subtitru pogas, lai ieslēgtu vai izslēgtu subtitrus. Turiet pogu nospiestu, lai izvēlētos celiņu.';

  @override
  String get quickSubtitleToggleToast => 'Paziņojums par subtitru pārslēgšanu';

  @override
  String get quickSubtitleToggleToastDescription =>
      'Rādīt īsu paziņojumu, ātri pārslēdzot subtitrus.';

  @override
  String get playerSubtitlesOff => 'Subtitri: izslēgti';

  @override
  String playerSubtitlesOn(String track) {
    return 'Subtitri: $track';
  }

  @override
  String get playerNoSubtitlesAvailable => 'Subtitri nav pieejami';

  @override
  String get webDiagnostics => 'Web diagnostika';

  @override
  String get webDiagnosticsTitle => 'Moonfin Tīmekļa diagnostika';

  @override
  String get webDiagnosticsIntro =>
      'Izmantojiet šo lapu, lai diagnosticētu pārlūkprogrammas savienojamības problēmas (CORS, jaukts saturs un atklāšanas iestatījumi).';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'Konstatēta jaukta satura kļūme';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'Konstatēta CORS/pirmslidojuma kļūme';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Moonfin atklāja HTTPS lapu, kas mēģina izsaukt HTTP servera URL. Pārlūkprogrammas bloķē šo pieprasījumu, pirms tas sasniedz jūsu serveri.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Moonfin atklāja pārlūkprogrammas līmeņa pieprasījuma kļūmi, ko parasti izraisa trūkstošas ​​CORS vai pirmspārbaudes galvenes multivides serverī.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'Mērķa URL: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'Detalizēta informācija: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext =>
      'Pašreizējais izpildlaika konteksts';

  @override
  String get webDiagnosticsOrigin => 'Izcelsme';

  @override
  String get webDiagnosticsScheme => 'Shēma';

  @override
  String get webDiagnosticsPluginMode => 'Spraudņa režīms';

  @override
  String get webDiagnosticsWebRtcScan => 'WebRTC skenēšana';

  @override
  String get webDiagnosticsForcedServerUrl => 'Piespiedu servera URL';

  @override
  String get webDiagnosticsDefaultServerUrl => 'Noklusējuma servera URL';

  @override
  String get webDiagnosticsDiscoveryProxyUrl =>
      'Atklāšanas starpniekservera URL';

  @override
  String get notConfigured => 'nav konfigurēts';

  @override
  String get webDiagnosticsMixedContent => 'Jaukts saturs';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'Šī lapa tiek ielādēta, izmantojot HTTPS, bet viens vai vairāki konfigurētie URL ir HTTP. Pārlūkprogrammas neļauj HTTPS lapām izsaukt HTTP API.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'Labojums: apkalpojiet multivides serveri vai starpniekservera galapunktu, izmantojot HTTPS, vai ielādējiet Moonfin, izmantojot HTTP, tikai uzticamos lokālos tīklos.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'Pašreizējos izpildlaika iestatījumos nav konstatēta acīmredzama jaukta satura konfigurācija.';

  @override
  String get webDiagnosticsCorsChecklist => 'CORS kontrolsaraksts';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Atļaut pārlūkprogrammas izcelsmi sadaļā Access-Control-Allow-Origin.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Sadaļā Access-Control-Allow-Headers iekļaujiet autorizāciju, X-Emby-Authorization un X-Emby-Token.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• Atklājiet satura diapazonu un akceptēt diapazonus straumēšanai un meklēšanai.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• Atgrieziet 204. pie OPTIONS pirmslidojuma pieprasījumiem.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'Galvenes fragmenta piemērs (nginx stilā)';

  @override
  String get note => 'Piezīme';

  @override
  String get webDiagnosticsNonWebNote =>
      'Šis diagnostikas maršruts ir paredzēts tīmekļa būvēšanai. Ja to redzat citā platformā, šīs pārbaudes var nebūt spēkā.';

  @override
  String get backToServerSelect => 'Atpakaļ uz serveri Izvēlieties';

  @override
  String get signOutAllUsers => 'Izrakstīties no visiem lietotājiem';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'Mikrofona atļauja ir neatgriezeniski liegta. Iespējojiet to sistēmas iestatījumos.';

  @override
  String get voiceSearchPermissionRequired =>
      'Balss meklēšanai ir nepieciešama mikrofona atļauja.';

  @override
  String get voiceSearchNoMatch => 'To nesapratu. Mēģiniet vēlreiz.';

  @override
  String get voiceSearchNoSpeechDetected => 'Runa nav konstatēta.';

  @override
  String get voiceSearchMicrophoneError => 'Mikrofona kļūda.';

  @override
  String get voiceSearchNeedsInternet =>
      'Balss meklēšanai nepieciešams internets.';

  @override
  String get voiceSearchServiceBusy =>
      'Balss pakalpojums ir aizņemts. Mēģiniet vēlreiz.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'Mikrofona atļauja ir neatgriezeniski liegta.';

  @override
  String get microphonePermissionDenied => 'Mikrofona atļauja ir liegta.';

  @override
  String get speechRecognitionUnavailable =>
      'Runas atpazīšana šajā ierīcē nav pieejama.';

  @override
  String get openIosRoutePicker => 'Atveriet iOS maršruta atlasītāju';

  @override
  String get airPlayRoutePickerUnavailable =>
      'AirPlay maršruta atlasītājs šajā ierīcē nav pieejams.';

  @override
  String get videos => 'Videoklipi';

  @override
  String get programs => 'Programmas';

  @override
  String get songs => 'Dziesmas';

  @override
  String get photoAlbums => 'Fotoalbumi';

  @override
  String get photos => 'Fotogrāfijas';

  @override
  String get people => 'Cilvēki';

  @override
  String get recentlyReleasedEpisodes => 'Nesen iznākušās sērijas';

  @override
  String get watchAgain => 'Skatīties vēlreiz';

  @override
  String get guestAppearances => 'Viesu uzstāšanās';

  @override
  String get appearancesSeerr => 'Parādīšanās (Seerr)';

  @override
  String get crewContributionsSeerr => 'Filmēšanas grupas darbi (Seerr)';

  @override
  String get personWebsite => 'Oficiālā vietne';

  @override
  String get watchWithGroup => 'Skatieties kopā ar grupu';

  @override
  String get watchPartyGroupSubtitles => 'Subtitri visiem';

  @override
  String get watchPartyOwnSubtitles => 'Katra dalībnieka izvēle';

  @override
  String get watchPartyLobby => 'Vestibilā';

  @override
  String get watchPartyUpNextLabel => 'Nākamais';

  @override
  String get watchPartyRoomSettings => 'Istabas iestatījumi';

  @override
  String get watchPartyCodeOrLink => 'Istabas kods vai ielūguma saite';

  @override
  String get watchPartyCopyInvite => 'Kopēt uzaicinājuma saiti';

  @override
  String get watchPartyInviteCopied => 'Uzaicinājuma saite nokopēta';

  @override
  String get watchPartyLetEveryoneVote => 'Atļaut visiem balsot par filmām';

  @override
  String get watchPartyVoteHelp =>
      'Pievienojiet filmas, par kurām visi var balsot, un pēc tam atskaņojiet vēlamo. Seriālu sērijas joprojām izvēlaties jūs.';

  @override
  String get watchPartyGuestVoteHelp =>
      'Balsojiet par to, ko vēlaties skatīties. Rīkotājs atskaņos vienu.';

  @override
  String get watchPartySearchMovies => 'Meklēt filmas';

  @override
  String get watchPartyNoSuggestions => 'Vēl nav filmu, par kurām balsot.';

  @override
  String get watchPartySuggested => 'Pievienots kopīgās skatīšanās balsojumam';

  @override
  String watchPartyVoteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count balsis',
      one: '$count balss',
      zero: '$count balsu',
    );
    return '$_temp0';
  }

  @override
  String get watchParty => 'Kopīgā skatīšanās';

  @override
  String get watchPartyUnavailable =>
      'Šis serveris nepiedāvā kopīgo skatīšanos.';

  @override
  String get watchPartyRoomCode => 'Istabas kods';

  @override
  String get watchPartyStart => 'Sākt kopīgu skatīšanos';

  @override
  String get watchPartyPickTitle =>
      'Atveriet filmu vai seriālu un izvēlieties „Skatīties kopā“, lai noteiktu, ko visi skatīsies.';

  @override
  String get watchPartyWaitingForHost =>
      'Gaida, līdz rīkotājs izvēlēsies, ko skatīties.';

  @override
  String get watchPartyShareCode =>
      'Citi var pievienoties ar šo kodu savā kopīgās skatīšanās ekrānā.';

  @override
  String get watchPartyReconnecting => 'Atjauno savienojumu...';

  @override
  String get watchPartyOffline => 'bezsaistē';

  @override
  String get watchPartyStartForEveryone => 'Sākt visiem';

  @override
  String watchPartyResumeAt(String time) {
    return 'Turpināt no $time';
  }

  @override
  String get watchPartyStartFromBeginning => 'Sākt no sākuma';

  @override
  String watchPartyResumeWhere(String name) {
    return 'Vieta, kur apstājās $name — agrākais sasniegtais brīdis starp visiem dalībniekiem.';
  }

  @override
  String get watchPartyResumeEarliest =>
      'Agrākais punkts, līdz kuram kāds šeit ir ticis.';

  @override
  String get watchPartyResumeYours =>
      'Vieta, kur pārtraucāt. Visi sāks no tās.';

  @override
  String watchPartyResumeNotStarted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cilvēki to vēl nav sākuši.',
      one: '$count cilvēks to vēl nav sācis.',
      zero: '$count cilvēku to vēl nav sākuši.',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyBackToLobby => 'Atpakaļ uz vestibilu';

  @override
  String get watchPartyGuestsCanPause => 'Viesi var atskaņot un apturēt';

  @override
  String get watchPartyEnd => 'Beigt visiem';

  @override
  String get watchPartyEnded => 'Kopīgā skatīšanās ir beigusies.';

  @override
  String get watchPartyStaged => 'Izvēlēts kopīgajai skatīšanai';

  @override
  String watchPartyUpNext(String title) {
    return 'Nākamais: $title';
  }

  @override
  String get watchParties => 'SyncPlay iespējots';

  @override
  String get watchPartyStartWith => 'Sākt kopīgo skatīšanos ar';

  @override
  String get watchPartyServiceMoonbaseHint =>
      'Tērzēšana, reakcijas un balsošana. Darbojas platformā Moonbase.';

  @override
  String get watchPartyServiceSyncPlayHint =>
      'Jellyfin iebūvētā funkcija. Draugi citās Jellyfin lietotnēs var pievienoties.';

  @override
  String get watchPartyServiceNote =>
      'Varat pievienoties abu veidu istabām. Šis iestatījums nosaka tikai to, ko sākat jūs.';

  @override
  String get watchPartyDuringParty => 'Kopīgas skatīšanās laikā';

  @override
  String get watchPartyChatOverlay => 'Rādīt tērzēšanu virs video';

  @override
  String get watchPartyChatOverlaySubtitle =>
      'Jaunie ziņojumi tiek rādīti dažas sekundes';

  @override
  String get watchPartyAlerts => 'Ballītes paziņojumi';

  @override
  String get watchPartyAlertsSubtitle =>
      'Paziņot, kad kāds šajā serverī to sāk';

  @override
  String get watchPartyJoinWithCode => 'Pievienoties ar kodu';

  @override
  String get watchPartyOnThisServer => 'Šajā serverī';

  @override
  String watchPartyCountOnServer(int count) {
    return '$count šajā serverī';
  }

  @override
  String get watchPartyRoomsHint =>
      'Lai pievienotos, jums nepieciešama piekļuve šim saturam. Istaba tiek aizvērta, kad iziet pēdējais dalībnieks.';

  @override
  String get watchPartyRoomsEmpty =>
      'Šeit parādās skatīšanās ballītes, kurām varat pievienoties. Saņēmāt kodu no kāda? Izvēlieties „Pievienoties ar kodu“.';

  @override
  String get watchPartyPasteHint =>
      'Šeit var ielīmēt arī uzaicinājuma saiti. Tālrunī saite atver lietotni Moonfin tieši kopīgās skatīšanās istabā.';

  @override
  String watchPartyWatchingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count skatās',
      one: '$count skatās',
      zero: '$count skatās',
    );
    return '$_temp0';
  }

  @override
  String watchPartyHostsParty(String name) {
    return 'Kopīgā skatīšanās ($name)';
  }

  @override
  String get watchPartyEveryoneControlsShort => 'Kopīga vadība';

  @override
  String get watchPartyVotingNow => 'Balsošana par skatāmo';

  @override
  String get watchPartyNeedsMoonbase =>
      'Kopskatīšanās funkcijai šajā serverī nepieciešams Moonbase';

  @override
  String get watchPartyNeedsMoonbaseHint =>
      'Lūdziet servera pārvaldniekam instalēt spraudni Moonbase. Jellyfin serveros SyncPlay darbojas arī bez tā.';

  @override
  String get watchPartyWrongPin => 'Šis PIN kods nederēja. Mēģiniet vēlreiz.';

  @override
  String get watchPartyTooManyTries =>
      'Pārāk daudz mēģinājumu. Uzgaidiet minūti.';

  @override
  String get watchPartyFull =>
      'Šajā kopīgās skatīšanās sesijā vairs nav vietas.';

  @override
  String get watchPartyNoSuchCode => 'Nav istabas ar šādu kodu.';

  @override
  String get watchPartyNoAccess =>
      'Jums nav piekļuves saturam, ko viņi skatās.';

  @override
  String get watchPartyRemoved => 'Rīkotājs jūs izņēma no kopīgās skatīšanās.';

  @override
  String get watchPartyYours => 'Jūsu kopskatīšanās';

  @override
  String get watchPartyInviteHint =>
      'Ielīmējiet to jebkurā tērzētavā. Tā atvērs lapu šajā serverī ar pogu „Atvērt lietotnē Moonfin“.';

  @override
  String get watchPartySendInvite => 'Nosūtiet ielūgumu';

  @override
  String get watchPartyScanInvite =>
      'Noskenējiet ar tālruni, lai saņemtu ielūguma saiti, un nosūtiet to no tā. Vai vienkārši kopīgojiet kodu.';

  @override
  String get watchPartyStartsTogether =>
      'Atskaņošana pagaida visu dalībnieku atskaņotājus ne ilgāk kā 10 sekundes, pēc tam sāk atskaiti: 3, 2, 1.';

  @override
  String get watchPartyStatusInSync => 'Sinhronizēts';

  @override
  String get watchPartyStatusCatchingUp => 'Panāk pārējos';

  @override
  String get watchPartyStatusBuffering => 'Buferē';

  @override
  String get watchPartyStatusNotWatching => 'Neskatās';

  @override
  String get watchPartyStatusReady => 'Gatavs';

  @override
  String get watchPartyStatusJoining => 'Pievienojas';

  @override
  String get watchPartyHost => 'Vadītājs';

  @override
  String watchPartyWaitingFor(String name) {
    return 'Gaida lietotāja $name atskaņotāju';
  }

  @override
  String watchPartyWaitingForCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Gaida $count atskaņotājus',
      one: 'Gaida $count atskaņotāju',
      zero: 'Gaida $count atskaņotājus',
    );
    return '$_temp0';
  }

  @override
  String watchPartyStartingAnyway(int seconds) {
    return 'Sāksim tik un tā pēc $seconds s';
  }

  @override
  String get watchPartyStartingTogether => 'Sākam kopā';

  @override
  String watchPartyToastPaused(String name) {
    return '$name ieslēdza pauzi';
  }

  @override
  String watchPartyToastResumed(String name) {
    return '$name atsāka atskaņošanu';
  }

  @override
  String watchPartyToastSkipped(String name, String time) {
    return '$name pārgāja uz $time';
  }

  @override
  String watchPartyToastJoined(String name) {
    return '$name pievienojās';
  }

  @override
  String watchPartyToastLeft(String name) {
    return '$name izgāja';
  }

  @override
  String watchPartyToastSwitched(String name, String title) {
    return '$name pārslēdzās uz $title';
  }

  @override
  String get watchPartyToastYouAreHost => 'Tagad jūs esat vadītājs';

  @override
  String watchPartyToastNewHost(String name) {
    return '$name tagad ir vadītājs';
  }

  @override
  String get watchPartyToastEveryoneControls =>
      'Tagad ikviens var vadīt atskaņošanu';

  @override
  String get watchPartyToastHostControls =>
      'Tagad atskaņošanu vada tikai organizators';

  @override
  String get watchPartyOnlyHostControls =>
      'Atskaņošanu var vadīt tikai organizators.';

  @override
  String get watchPartyToastReconnecting => 'Atjauno savienojumu ar istabu...';

  @override
  String get watchPartyToastReconnected => 'Atkal esat kopskatīšanā';

  @override
  String watchPartyToastEnded(String name) {
    return '$name noslēdza kopīgo skatīšanos';
  }

  @override
  String get watchPartyChat => 'Tērzēšana';

  @override
  String get watchPartySendToParty => 'Sūtīt dalībniekiem';

  @override
  String get watchPartyBackToClose => 'Atpakaļ, lai aizvērtu';

  @override
  String get watchPartyType => 'Tips';

  @override
  String get watchPartyReplyHaha => 'Haha';

  @override
  String get watchPartyReplyNoWay => 'Nevar būt';

  @override
  String get watchPartyReplyPausePlease => 'Lūdzu, pauzi';

  @override
  String get watchPartyReplyBrb => 'Tūlīt būšu';

  @override
  String get watchPartyReplyAgain => 'Vēlreiz!';

  @override
  String get watchPartyReactionLove => 'Mīlu';

  @override
  String get watchPartyReactionHaha => 'Haha';

  @override
  String get watchPartyReactionWow => 'Oho';

  @override
  String get watchPartyReactionSad => 'Skumjš';

  @override
  String get watchPartyReactionFire => 'Uguns';

  @override
  String get watchPartyReactionPopcorn => 'Popkorns';

  @override
  String get watchPartyMakeHost => 'Padarīt par vadītāju';

  @override
  String get watchPartyEveryoneControls => 'Ikviens var vadīt atskaņošanu';

  @override
  String get watchPartyEveryoneControlsHint =>
      'Ikviens var atskaņot, pauzēt un izlaist';

  @override
  String get watchPartyRoomPin => 'Istabas PIN';

  @override
  String get watchPartyRoomPinHint => 'Pieprasīt PIN pirms pievienošanās';

  @override
  String get watchPartyPinDigits => '4 līdz 8 cipari';

  @override
  String get watchPartyLeave => 'Iziet';

  @override
  String watchPartyLeaveHandsOver(String name) {
    return 'Iziet · rīko $name';
  }

  @override
  String watchPartyStartedBy(String name) {
    return '$name sāka kopskatīšanos';
  }

  @override
  String watchPartyInLobbyCount(String title, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$title · $count vestibilā',
      one: '$title · $count vestibilā',
      zero: '$title · $count vestibilā',
    );
    return '$_temp0';
  }

  @override
  String get watchPartyFirstOnHome =>
      'Tas ir pirmais rindā „Kopskatīšanās“ cilnē „Sākums“';

  @override
  String watchPartyAddServerQuestion(String address) {
    return 'Šis uzaicinājums ir serverim, kuru vēl neesat pievienojuši ($address). Pievienojiet to un pierakstieties, lai pievienotos.';
  }

  @override
  String get disk => 'Disks';

  @override
  String get openInBrowser => 'Atvērt pārlūkprogrammā';

  @override
  String get achievementBadges => 'Sasniegumu nozīmītes';

  @override
  String get achievementBadgesSubtitle =>
      'Nozīmītes, rangi un uzdevumi, ko nopelnāt par skatīto saturu';

  @override
  String get achievementsBadges => 'Nozīmītes';

  @override
  String achievementsBadgeCount(int unlocked, int total) {
    return '$unlocked no $total nozīmītēm';
  }

  @override
  String get achievementsUnlockToasts => 'Atbloķēšanas paziņojumi';

  @override
  String get achievementsUnlockToastsSubtitle =>
      'Rādīt paziņojumu, kad atbloķējat nozīmīti';

  @override
  String get achievementsUnlockedNotification => 'Sasniegums atbloķēts';

  @override
  String achievementsUnlockedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sasniegumi atbloķēti',
      one: '$count sasniegums atbloķēts',
      zero: '$count sasniegumu atbloķēti',
    );
    return '$_temp0';
  }

  @override
  String achievementsUnlockedMore(int count) {
    return '+$count vairāk';
  }

  @override
  String get achievementsQuests => 'Uzdevumi';

  @override
  String achievementsQuestCount(int count) {
    return 'Izpildīti: $count';
  }

  @override
  String get achievementsLeaderboard => 'Līderu saraksts';

  @override
  String get achievementsLeaderboardSubtitle =>
      'Jūsu rezultātu salīdzinājums ar citiem šī servera lietotājiem';

  @override
  String get achievementsRecap => 'Kopsavilkums';

  @override
  String get achievementsRecapSubtitle => 'Ko nesen skatījāties';

  @override
  String get achievementsLibraryCompletion => 'Bibliotēkas pabeigtība';

  @override
  String achievementsLibraryCount(int count) {
    return '$count bibliotēkas';
  }

  @override
  String achievementsScore(int score) {
    return '$score punkti';
  }

  @override
  String get achievementsScoreLabel => 'Punkti';

  @override
  String get achievementsTopRank => 'Sasniegts augstākais rangs';

  @override
  String achievementsPointsToNextRank(int points, String tier) {
    return '$points p. līdz $tier';
  }

  @override
  String achievementsCurrentStreak(int days) {
    return '$days dienu virkne';
  }

  @override
  String achievementsBestStreak(int days) {
    return 'Labākā: $days dienas';
  }

  @override
  String get achievementsShowcase => 'Vitrīna';

  @override
  String get achievementsUnlocked => 'Atbloķētas';

  @override
  String get achievementsLocked => 'Aizslēgtas';

  @override
  String get achievementsNothingHere => 'Šeit vēl nekā nav.';

  @override
  String get achievementsHiddenBadge => 'Slēpts sasniegums';

  @override
  String achievementsUnlockedOn(String date) {
    return 'Atbloķēta $date';
  }

  @override
  String achievementsPoints(int points) {
    return '$points punkti';
  }

  @override
  String get achievementsDailyQuests => 'Ikdienas';

  @override
  String get achievementsWeeklyQuests => 'Iknedēļas';

  @override
  String achievementsQuestReward(int points) {
    return '+$points';
  }

  @override
  String get achievementsRerollDaily => 'Nomainīt dienas uzdevumus';

  @override
  String get achievementsRerollWeekly => 'Nomainīt nedēļas uzdevumus';

  @override
  String get achievementsRerollOffer => 'Nomainīt šo komplektu pret citu';

  @override
  String get achievementsRerollSpentDaily =>
      'Izmantota šodien, atjaunojas pusnaktī (UTC)';

  @override
  String get achievementsRerollSpentWeekly =>
      'Izmantota šonedēļ, atjaunojas pirmdien (UTC)';

  @override
  String get achievementsRerollConfirm => 'Vai nomainīt šos uzdevumus?';

  @override
  String get achievementsRerollConfirmBody =>
      'Jums pienākas viena ikdienas un viena iknedēļas nomaiņa, un šī darbība to izmantos.';

  @override
  String get achievementsRerollFailed => 'Neizdevās nomainīt šos uzdevumus.';

  @override
  String get achievementsSuggested => 'Ieteikumi skatīšanai';

  @override
  String get achievementsNoSuggestions => 'Šai nozīmītei nav ieteikumu.';

  @override
  String get achievementsProgressLabel => 'Progress';

  @override
  String get achievementsLoadout => 'Aprīkojums';

  @override
  String get achievementsLoadoutSubtitle =>
      'Tērējamie punkti un jūsu pastiprinātāji';

  @override
  String get achievementsAppearance => 'Izskats';

  @override
  String get achievementsAppearanceSubtitle => 'Jūsu profila avatars un tituls';

  @override
  String get achievementsAvatars => 'Avatāri';

  @override
  String get achievementsTitles => 'Nosaukumi';

  @override
  String get achievementsEquipped => 'Lietošanā';

  @override
  String get achievementsOwned => 'Īpašumā';

  @override
  String achievementsEarnedAt(int score) {
    return 'Iegūstams, sasniedzot kopējo rezultātu $score';
  }

  @override
  String get achievementsAppearanceEmpty =>
      'Šajā serverī nav pieejamu avataru vai titulu.';

  @override
  String get achievementsAppearanceFailed =>
      'Neizdevās mainīt profila izskatu.';

  @override
  String get achievementsPowerUps => 'Pastiprinājumi';

  @override
  String get achievementsStats => 'Statistika';

  @override
  String get achievementsStatsSubtitle => 'Jūsu rekordi un servera sniegums';

  @override
  String get achievementsStatsWatched => 'Noskatīts';

  @override
  String get achievementsStatsBests => 'Rekordi';

  @override
  String get achievementsStatsHabits => 'Paradumi';

  @override
  String get achievementsStatsVariety => 'Daudzveidība';

  @override
  String get achievementsStatsServer => 'Šis serveris';

  @override
  String get achievementsStatsClock => 'Kad skatāties';

  @override
  String get achievementsStatItems => 'Skatītie vienumi';

  @override
  String get achievementsStatMovies => 'Skatītās filmas';

  @override
  String get achievementsStatSeries => 'Pabeigti seriāli';

  @override
  String get achievementsStatHours => 'Skatītās stundas';

  @override
  String get achievementsStatDays => 'Skatīšanās dienas';

  @override
  String get achievementsStatRewatches => 'Atkārtoti skatījumi';

  @override
  String get achievementsStatBestWatchStreak => 'Labākā skatīšanās virkne';

  @override
  String get achievementsStatBestLoginStreak => 'Labākā pieteikšanās virkne';

  @override
  String get achievementsStatMostEpisodes => 'Visvairāk sēriju dienā';

  @override
  String get achievementsStatMostMovies => 'Visvairāk filmu dienā';

  @override
  String get achievementsStatLongestItem => 'Garākais vienums';

  @override
  String get achievementsStatBestCombo => 'Labākā kombinācija';

  @override
  String get achievementsStatLateNight => 'Vēlās nakts sesijas';

  @override
  String get achievementsStatEarlyMorning => 'Agra rīta sesijas';

  @override
  String get achievementsStatWeekend => 'Nedēļas nogales sesijas';

  @override
  String get achievementsStatDaysSignedIn => 'Pierakstīšanās dienas';

  @override
  String get achievementsStatLibraries => 'Apmeklētās bibliotēkas';

  @override
  String get achievementsStatGenres => 'Skatītie žanri';

  @override
  String get achievementsStatDecades => 'Skatītās desmitgades';

  @override
  String get achievementsStatCountries => 'Skatītās valstis';

  @override
  String get achievementsStatLanguages => 'Skatītās valodas';

  @override
  String get achievementsStatUsers => 'Lietotāji';

  @override
  String get achievementsStatBadgesUnlocked => 'Atbloķētās nozīmītes';

  @override
  String get achievementsStatScoreEarned => 'Iegūtie punkti';

  @override
  String get achievementsStatCommonBadge => 'Visizplatītākā nozīmīte';

  @override
  String get achievementsActivity => 'Aktivitāte';

  @override
  String get achievementsActivitySubtitle => 'Ko serveris nesen atbloķējis';

  @override
  String achievementsActivityUnlocked(String user, String badge) {
    return '$user atbloķēja $badge';
  }

  @override
  String get achievementsShop => 'Veikals';

  @override
  String get achievementsShopSubtitle =>
      'Tērējiet punktus papildu pastiprinājumiem';

  @override
  String achievementsShopPack(String name, int count) {
    return '$name ×$count';
  }

  @override
  String get achievementsShopEmpty => 'Pašlaik nekas netiek pārdots.';

  @override
  String get achievementsBuyConfirm => 'Vai iegādāties šo?';

  @override
  String get achievementsBuyConfirmBody =>
      'Tas tiek atskaitīts tieši no jūsu punktu bilances.';

  @override
  String get achievementsBuyFailed => 'Neizdevās to iegādāties.';

  @override
  String get achievementsScoreBank => 'Punktu uzkrājums';

  @override
  String get achievementsBoost => 'XP pastiprinājums';

  @override
  String get achievementsBoostBody =>
      'Dubulto rezultātu uz stundu. Lietojot atkārtoti, stundas atskaite sākas no jauna.';

  @override
  String get achievementsDoubleCredit => 'Dubultā ieskaite';

  @override
  String get achievementsDoubleCreditBody =>
      'Nākamais, ko pabeigsiet, nozīmītēm tiks ieskaitīts dubulti.';

  @override
  String get achievementsStreakFreeze => 'Virknes iesaldēšana';

  @override
  String get achievementsStreakFreezeBody =>
      'Kompensē vienu izlaistu dienu. Uzkrāt var tikai vienu.';

  @override
  String achievementsPowerUpHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count krājumā',
      one: '$count krājumā',
      zero: '$count krājumā',
    );
    return '$_temp0';
  }

  @override
  String get achievementsPowerUpActive => 'Šobrīd aktīvs';

  @override
  String get achievementsUsePowerUp => 'Izmantot šo pastiprinājumu?';

  @override
  String get achievementsUsePowerUpBody =>
      'Tas tiks iztērēts uzreiz, tiklīdz to apstiprināsiet.';

  @override
  String get achievementsPowerUpFailed =>
      'Neizdevās izmantot šo pastiprinājumu.';

  @override
  String get achievementsHours => 'Stundas';

  @override
  String get achievementsStreak => 'Virkne';

  @override
  String get achievementsPeriodWeek => 'Nedēļa';

  @override
  String get achievementsPeriodMonth => 'Mēnesis';

  @override
  String get achievementsPeriodYear => 'Gads';

  @override
  String achievementsDaysWatched(int count) {
    return '$count skatīšanās dienas';
  }

  @override
  String achievementsBadgesEarned(int count) {
    return 'Iegūtas nozīmītes: $count';
  }

  @override
  String get achievementsTopDirectors => 'Visvairāk skatītie režisori';

  @override
  String get achievementsTopActors => 'Visvairāk skatītie aktieri';

  @override
  String get achievementsLoadFailed => 'Neizdevās ielādēt jūsu sasniegumus.';

  @override
  String get friends => 'Draugi';

  @override
  String get friendsSubtitle =>
      'Skatiet, kas ir tiešsaistē, un tērzējiet ar cilvēkiem šajā serverī';

  @override
  String get friendsShowButton => 'Rādīt pogu „Draugi“';

  @override
  String get friendsShowButtonSubtitle =>
      'Draugi un tērzēšana no spraudņa „Achievement Badges“';

  @override
  String get friendsMessages => 'Ziņojumi';

  @override
  String friendsUnreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nelasīti ziņojumi',
      one: '$count nelasīts ziņojums',
      zero: '$count nelasītu ziņojumu',
    );
    return '$_temp0';
  }

  @override
  String get friendsRequests => 'Draudzības pieprasījumi';

  @override
  String friendsRequestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gaida jūsu atbildi',
      one: '$count gaida jūsu atbildi',
      zero: '$count gaida jūsu atbildi',
    );
    return '$_temp0';
  }

  @override
  String get friendsAdd => 'Pievienot draugus';

  @override
  String get friendsAddSubtitle => 'Atrast cilvēkus šajā serverī';

  @override
  String get friendsPrivacy => 'Konfidencialitāte';

  @override
  String get friendsPrivacySubtitle => 'Ko var redzēt jūsu draugi';

  @override
  String get friendsOnline => 'Tiešsaistē';

  @override
  String get friendsOffline => 'Bezsaistē';

  @override
  String get friendsNone =>
      'Vēl nav draugu. Pievienojiet cilvēkus no šī servera, lai tos šeit redzētu.';

  @override
  String friendsWatching(String title) {
    return 'Skatās $title';
  }

  @override
  String friendsLastWatched(String title) {
    return 'Pēdējoreiz skatījās $title';
  }

  @override
  String friendsLastSeen(String time) {
    return 'Pēdējoreiz tiešsaistē $time';
  }

  @override
  String get friendsLoadFailed =>
      'Neizdevās ielādēt šo saturu. Pārbaudiet savienojumu un mēģiniet vēlreiz.';

  @override
  String get friendsActionFailed =>
      'Tas neizdevās. Mēģiniet vēlreiz pēc brīža.';

  @override
  String get friendsIncoming => 'Gaida jūs';

  @override
  String get friendsOutgoing => 'Jūsu nosūtītie';

  @override
  String get friendsNoRequests => 'Nav draudzības pieprasījumu.';

  @override
  String get friendsAccept => 'Pieņemt';

  @override
  String get friendsDecline => 'Noraidīt';

  @override
  String get friendsCancelRequest => 'Atcelt pieprasījumu';

  @override
  String friendsRequestFrom(String name) {
    return '$name vēlas pievienot jūs draugiem';
  }

  @override
  String friendsCancelRequestBody(String name) {
    return 'Atsaukt pieprasījumu, ko nosūtījāt lietotājam $name?';
  }

  @override
  String get friendsSearchHint => 'Meklēt cilvēkus';

  @override
  String get friendsNoMatches => 'Neviens neatbilst šim vārdam.';

  @override
  String friendsRequestSent(String name) {
    return 'Pieprasījums nosūtīts lietotājam $name';
  }

  @override
  String get friendsSendRequest => 'Pievienot draugiem';

  @override
  String get friendsSendMessage => 'Nosūtīt ziņojumu';

  @override
  String friendsOpenItem(String title) {
    return 'Atvērt $title';
  }

  @override
  String get friendsRemove => 'Noņemt draugu';

  @override
  String friendsRemoveBody(String name) {
    return 'Noņemt lietotāju $name no draugu saraksta? Vēlāk varēsiet pievienot atkārtoti.';
  }

  @override
  String get friendsBlock => 'Bloķēt';

  @override
  String get friendsUnblock => 'Atbloķēt';

  @override
  String friendsBlockBody(String name) {
    return 'Vai bloķēt lietotāju $name? Neviens no jums nevarēs sūtīt otram tiešās ziņas. Kopīgās grupu sarunas paliks atvērtas.';
  }

  @override
  String friendsUnblockBody(String name) {
    return 'Atbloķēt lietotāju $name?';
  }

  @override
  String get friendsBlocked => 'Bloķētie lietotāji';

  @override
  String friendsProfileHidden(String name) {
    return 'Lietotāja $name profils ir privāts.';
  }

  @override
  String get friendsAppearOffline => 'Rādīties bezsaistē';

  @override
  String get friendsAppearOfflineSubtitle =>
      'Draugi jūs vienmēr redz bezsaistē';

  @override
  String get friendsHideNowPlaying => 'Slēpt, ko skatos';

  @override
  String get friendsHideNowPlayingSubtitle =>
      'Draugi joprojām redz jūs tiešsaistē, bet neredz, kas tiek atskaņots';

  @override
  String get friendsHideLastWatched => 'Slēpt pēdējo skatīto';

  @override
  String get friendsHideLastWatchedSubtitle =>
      'Draugi neredzēs, ko pēdējo skatījāties, kamēr esat bezsaistē';

  @override
  String get friendsMessageNotifications => 'Ziņojumu paziņojumi';

  @override
  String get friendsMessageNotificationsSubtitle =>
      'Rādīt baneri, kad draugs jums atsūta ziņojumu';

  @override
  String get friendsMuteDuringPlayback => 'Apklusināt atskaņošanas laikā';

  @override
  String get friendsMuteDuringPlaybackSubtitle =>
      'Nav ziņojumu baneru, kamēr skatāties video vai spēlējat spēli';

  @override
  String get friendsSaveFailed => 'Neizdevās saglabāt jūsu iestatījumus.';

  @override
  String get chatNew => 'Jauns ziņojums';

  @override
  String get chatNewSubtitle => 'Sākt tērzēšanu ar draugu';

  @override
  String get chatNewGroup => 'Jauna grupa';

  @override
  String get chatNewGroupSubtitle =>
      'Tērzējiet ar vairākiem draugiem vienlaikus';

  @override
  String get chatNone => 'Vēl nav ziņojumu.';

  @override
  String get chatYou => 'Jūs';

  @override
  String chatYouSaid(String text) {
    return 'Jūs: $text';
  }

  @override
  String get chatPhoto => 'Fotoattēls';

  @override
  String get chatEmoji => 'Emocijzīmes';

  @override
  String get chatEmojiSearch => 'Meklēt emocijzīmes';

  @override
  String get chatNoRecentEmoji => 'Nav nesen izmantotu emocijzīmju';

  @override
  String get chatViewPhoto => 'Skatīt fotoattēlu';

  @override
  String get chatHint => 'Uzrakstiet ziņojumu';

  @override
  String get chatAttach => 'Nosūtīt fotoattēlu';

  @override
  String get chatEdited => 'rediģēts';

  @override
  String get chatSeen => 'Redzēts';

  @override
  String get chatSent => 'Nosūtīts';

  @override
  String get chatEditing => 'Ziņas rediģēšana';

  @override
  String get chatMessageOptions => 'Ziņojuma opcijas';

  @override
  String get chatDeleteBody => 'Dzēst šo ziņu visiem?';

  @override
  String get chatClear => 'Notīrīt sarunu';

  @override
  String get chatClearBody =>
      'Dzēst visas ziņas šajā sarakstē visiem dalībniekiem?';

  @override
  String get chatGroupInfo => 'Grupas informācija';

  @override
  String get chatGroupName => 'Grupas nosaukums';

  @override
  String chatMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dalībnieki',
      one: '$count dalībnieks',
      zero: '$count dalībnieku',
    );
    return '$_temp0';
  }

  @override
  String get chatOwner => 'Īpašnieks';

  @override
  String get chatAdmin => 'Administrators';

  @override
  String get chatMakeAdmin => 'Padarīt par administratoru';

  @override
  String get chatRemoveAdmin => 'Noņemt administratora tiesības';

  @override
  String get chatRemoveMember => 'Noņemt no grupas';

  @override
  String get chatAddMember => 'Pievienot cilvēkus';

  @override
  String get chatNobodyToAdd => 'Vairs nav neviena, ko pievienot.';

  @override
  String get chatLeave => 'Pamest grupu';

  @override
  String get chatLeaveBody =>
      'Vai iziet no šīs grupas? Lai atgrieztos, kādam jūs būs jāpievieno no jauna.';

  @override
  String get chatCreate => 'Izveidot grupu';

  @override
  String get chatPickMembers => 'Izvēlieties vismaz divus draugus';

  @override
  String chatNewMessageFrom(String name) {
    return 'Jauns ziņojums no $name';
  }

  @override
  String get chatImageTooLarge => 'Šis attēls ir lielāks par 8 MB.';

  @override
  String get chatImageUnsupported =>
      'Var nosūtīt tikai PNG, JPEG, GIF un WebP attēlus.';

  @override
  String get embeddedBrowserNotAvailable =>
      'Iegultā pārlūkprogramma šajā platformā nav pieejama.';

  @override
  String get adminRestartServerConfirmation =>
      'Vai tiešām vēlaties restartēt serveri?';

  @override
  String get adminShutdownServerConfirmation =>
      'Vai tiešām vēlaties izslēgt serveri? Jums tas būs jārestartē manuāli.';

  @override
  String get internal => 'Iekšējā';

  @override
  String get idle => 'Dīkstāvē';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'Nav atrasts neviens lietotājs';

  @override
  String get adminNoUsersMatchSearch =>
      'Neviens lietotājs neatbilst jūsu meklēšanas vaicājumam';

  @override
  String get adminNoDevicesFound => 'Netika atrasta neviena ierīce';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'Neviena ierīce neatbilst pašreizējiem filtriem';

  @override
  String get remoteAccess => 'Attālā piekļuve';

  @override
  String get localOnly => 'Tikai vietējais';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'Neizdevās ielādēt multivides analīzi';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'Apvienotā analīze visās multivides bibliotēkās.';

  @override
  String get analyticsTopArtists => 'Labākie mākslinieki';

  @override
  String get analyticsTopAuthors => 'Populārākie autori';

  @override
  String get analyticsTopContributors => 'Aktīvākie līdzstrādnieki';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bibliotēkas',
      one: '$count bibliotēka',
      zero: '$count bibliotēku',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'Šai atlasei vēl nav pieejama neviena indeksētā multivides kopsumma.';

  @override
  String get analyticsLibraryDetails => 'Bibliotēkas informācija';

  @override
  String get analyticsLibraryBreakdown => 'Bibliotēkas sadalījums';

  @override
  String get analyticsNoLibrariesAvailable => 'Bibliotēkas nav pieejamas.';

  @override
  String get analyticsLibraryShare => 'Vienumu īpatsvars pēc bibliotēkas';

  @override
  String get analyticsTopRating => 'Biežākais vērtējums';

  @override
  String get analyticsTypicalRuntime => 'Tipiskais ilgums';

  @override
  String analyticsShareOfItems(String percent) {
    return '$percent% vienumu';
  }

  @override
  String get adminServerAdministrationTitle => 'Servera administrēšana';

  @override
  String get adminServerPathData => 'Dati';

  @override
  String get adminServerPathImageCache => 'Attēlu kešatmiņa';

  @override
  String get adminServerPathCache => 'Kešatmiņa';

  @override
  String get adminServerPathLogs => 'Baļķi';

  @override
  String get adminServerPathMetadata => 'Metadati';

  @override
  String get adminServerPathTranscode => 'Pārkodēt';

  @override
  String get adminServerPathWeb => 'Web';

  @override
  String get adminNoServerPathsReturned =>
      'Šis serveris neatgrieza nevienu servera ceļu.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% izmantoti';
  }

  @override
  String get userActivity => 'Lietotāja darbība';

  @override
  String get systemEvents => 'Sistēmas notikumi';

  @override
  String get needsAttention => 'Nepieciešama uzmanība';

  @override
  String get homeVideos => 'Mājas video';

  @override
  String get mixedContent => 'Jaukts saturs';

  @override
  String get homeVideosAndPhotos => 'Mājas video un fotoattēli';

  @override
  String get mixedMoviesAndShows => 'Jauktas filmas un seriāli';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'Ieraksti nav atrasti';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return 'Arhīvā .$extension nav atrasta neviena attēla lappuse.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'Iegultajam renderētājam radās kļūda ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'EPUB renderētājam radās kļūda ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'Trūkst lokālā faila lasītājam: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return 'HTTP $status, atverot grāmatas datus no $uri';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'Nav pieejams neviens lasāms grāmatas galapunkts';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'Neatbalstīts komiksu arhīva formāts: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'CBR izpakošanas spraudnis šajā platformā nav pieejams.';

  @override
  String get failedToExtractCbrArchive => 'Neizdevās izpakot .cbr arhīvu.';

  @override
  String get cb7ExtractionUnavailable =>
      'CB7 izpakošana šajā platformā nav pieejama.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'CB7 izpakošanas spraudnis šajā platformā nav pieejams.';

  @override
  String get autoHdrSwitching => 'Automātiska HDR pārslēgšana';

  @override
  String get autoHdrSwitchingDescription =>
      'Automātiski ieslēgt HDR HDR video atskaņošanai un pēc iziešanas atjaunot ekrāna režīmu.';

  @override
  String get whenFullscreen => 'Pilnekrāna režīmā';

  @override
  String get changeArtwork => 'Mainīt vāka attēlu';

  @override
  String get missing => 'Trūkst';

  @override
  String get clearAllArtworkButton => 'Notīrīt visus vāka attēlus?';

  @override
  String get clearAllArtworkWarning =>
      'Vai tiešām vēlaties notīrīt visus lejupielādētos vāka attēlus?';

  @override
  String get confirmClear => 'Apstiprināt notīrīšanu';

  @override
  String confirmClearMessage(String itemType) {
    return 'Vai tiešām vēlaties notīrīt šo vienumu: $itemType?';
  }

  @override
  String get uploadButton => 'Augšupielādēt?';

  @override
  String get resolutionLabel => 'Izšķirtspēja: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'Rādīt tikai saskarnes valodas vāka attēlus';

  @override
  String get confirmClearAll => 'Apstiprināt visu notīrīšanu';

  @override
  String get imageUploadSuccess => 'Attēls veiksmīgi augšupielādēts!';

  @override
  String imageUploadFailed(String error) {
    return 'Neizdevās augšupielādēt attēlu: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'Neizdevās iestatīt attēlu: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'Neizdevās dzēst attēlu: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'Neizdevās notīrīt visus vāka attēlus: $error';
  }

  @override
  String get yes => 'Jā';

  @override
  String get posterCategory => 'Plakāts';

  @override
  String get backdropsCategory => 'Fona attēli';

  @override
  String get bannerCategory => 'Baneris';

  @override
  String get logoCategory => 'Logotips';

  @override
  String get thumbnailCategory => 'Sīktēls';

  @override
  String get artCategory => 'Grafika';

  @override
  String get discArtCategory => 'Diska grafika';

  @override
  String get screenshotCategory => 'Ekrānuzņēmums';

  @override
  String get boxCoverCategory => 'Kastītes vāks';

  @override
  String get boxRearCoverCategory => 'Kastītes aizmugurējais vāks';

  @override
  String get menuArtCategory => 'Izvēlnes grafika';

  @override
  String get confirmItemPoster => 'plakāts';

  @override
  String get confirmItemBackdrop => 'fona attēls';

  @override
  String get confirmItemBanner => 'baneris';

  @override
  String get confirmItemLogo => 'logotips';

  @override
  String get confirmItemThumbnail => 'sīktēls';

  @override
  String get confirmItemArt => 'grafika';

  @override
  String get confirmItemDiscArt => 'diska grafika';

  @override
  String get confirmItemScreenshot => 'ekrānuzņēmums';

  @override
  String get confirmItemBoxCover => 'kastītes vāks';

  @override
  String get confirmItemBoxRearCover => 'kastītes aizmugurējais vāks';

  @override
  String get confirmItemMenuArt => 'izvēlnes grafika';

  @override
  String get resolutionAll => 'Visas';

  @override
  String get resolutionHigh => 'Augsta (1080p+)';

  @override
  String get resolutionMedium => 'Vidēja (720p)';

  @override
  String get resolutionLow => 'Zema (<720p)';

  @override
  String get sources => 'Avoti';

  @override
  String get audiobookChapters => 'Nodaļas';

  @override
  String get audiobookBookmarks => 'Grāmatzīmes';

  @override
  String get audiobookNotes => 'Piezīmes';

  @override
  String get audiobookQueue => 'Rinda';

  @override
  String get audiobookTimeline => 'Laika josla';

  @override
  String get audiobookTimelineEmpty => 'Laika josla ir tukša';

  @override
  String get audiobookFocusedTimeline => 'Fokusētā laika josla';

  @override
  String get audiobookFullTimeline => 'Pilna laika skala';

  @override
  String get audiobookExportBookmarks => 'Eksportēt grāmatzīmes';

  @override
  String get audiobookExportNotes => 'Eksportēt piezīmes';

  @override
  String get audiobookExportAll => 'Eksportēt visu';

  @override
  String audiobookExportSuccess(String path) {
    return 'Eksportēts uz $path';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'Eksportēšana neizdevās: $error';
  }

  @override
  String get audiobookLyrics => 'Dziesmu teksti';

  @override
  String get audiobookAddBookmark => 'Pievienot grāmatzīmi';

  @override
  String get audiobookAddNote => 'Pievienot piezīmi';

  @override
  String get audiobookEditNote => 'Rediģēt piezīmi';

  @override
  String get audiobookNoteHint => 'Uzrakstiet piezīmi šim brīdim';

  @override
  String get audiobookSleepTimer => 'Miega taimeris';

  @override
  String get audiobookSleepOff => 'Izslēgts';

  @override
  String get audiobookSleepEndOfChapter => 'Nodaļas beigās';

  @override
  String get audiobookSleepCustom => 'Pielāgots';

  @override
  String audiobookSleepRemaining(String remaining) {
    return 'Atlicis $remaining';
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
  String get audiobookPlaybackSpeed => 'Atskaņošanas ātrums';

  @override
  String get audiobookRemainingTime => 'Atlicis';

  @override
  String get audiobookElapsedTime => 'Pagājis';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return 'Atpakaļ $seconds s';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return 'Uz priekšu $seconds s';
  }

  @override
  String get audiobookPreviousChapter => 'Iepriekšējā nodaļa';

  @override
  String get audiobookNextChapter => 'Nākamā nodaļa';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return '$current. nodaļa no $total';
  }

  @override
  String get audiobookNoChapters => 'Nav nodaļu';

  @override
  String get audiobookNoBookmarks => 'Vēl nav grāmatzīmju';

  @override
  String get audiobookNoNotes => 'Vēl nav piezīmju';

  @override
  String audiobookBookmarkAdded(String position) {
    return 'Grāmatzīme pievienota pie $position';
  }

  @override
  String get audiobookSpeedReset => 'Atiestatīt uz 1.0x';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'Saglabāt';

  @override
  String get audiobookCancel => 'Atcelt';

  @override
  String get audiobookDelete => 'Dzēst';

  @override
  String get subtitlePreferencesDescription =>
      'Mainiet subtitru režīmus, noklusējuma valodas, izskatu un renderēšanas opcijas.';

  @override
  String get subtitleRendering => 'Subtitru renderēšana';

  @override
  String get displayOptions => 'Attēlošanas opcijas';

  @override
  String get releaseDateAscending => 'Izdošanas datums (augoši)';

  @override
  String get releaseDateDescending => 'Izdošanas datums (dilstoši)';

  @override
  String get groupContributions => 'Grupēt darbus';

  @override
  String get groupMultipleRoles => 'Grupēt vairākas lomas';

  @override
  String get libraryWriteAccessWarningTitle =>
      'Brīdinājums par bibliotēkas rakstīšanas piekļuvi';

  @override
  String get libraryWriteAccessHowToFix => 'Kā to novērst:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. Piešķiriet Jellyfin pakalpojuma lietotājam (piem., jellyfin vai Docker PUID/PGID) rakstīšanas atļaujas serverī esošajām multivides bibliotēkas mapēm.\n\n2. Vai arī dodieties uz Jellyfin vadības paneli -> Bibliotēkas, rediģējiet šo bibliotēku un atspējojiet opciju “Saglabāt vāka attēlus multivides mapēs”, lai vāka attēli tiktu glabāti Jellyfin iekšējā datubāzē.';

  @override
  String get dismiss => 'Noraidīt';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'Jūsu bibliotēka “$libraryName” ir konfigurēta saglabāt vāka attēlus tieši multivides mapēs (opcija “Saglabāt vāka attēlus multivides mapēs” ir iespējota). Tomēr Jellyfin pārbaudīja rakstīšanas piekļuvi un tam nav atļaujas rakstīt failus šajā direktorijā:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Šķiet, ka Jellyfin neizdevās atjaunināt vāka attēlu. Jūsu bibliotēka ir konfigurēta saglabāt vāka attēlus tieši multivides mapēs (opcija “Saglabāt vāka attēlus multivides mapēs” ir iespējota). Šī kļūda parasti rodas, kad Jellyfin servera procesam nav atļaujas rakstīt failus jūsu multivides direktorijās.';

  @override
  String get replay => 'Atskaņot no jauna';

  @override
  String get fileInformation => 'Faila informācija';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'Izmērs: $size  •  Formāts: $format';
  }

  @override
  String dateCreatedFormat(Object date) {
    return 'Pievienošanas datums: $date';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'Rādīt visus audio celiņus ($count)';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'Rādīt visus subtitru celiņus ($count)';
  }

  @override
  String get checkingDirectPlay => 'Pārbauda tiešās atskaņošanas iespēju...';

  @override
  String get directPlayCapabilityLabel => 'Tiešās atskaņošanas iespēja: ';

  @override
  String get forced => 'Piespiedu';

  @override
  String get transcodeContainerNotSupported =>
      'Atskaņotājs neatbalsta konteinera formātu.';

  @override
  String get transcodeVideoCodecNotSupported =>
      'Video kodeks netiek atbalstīts.';

  @override
  String get transcodeAudioCodecNotSupported =>
      'Audio kodeks netiek atbalstīts.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'Subtitru formāts netiek atbalstīts (nepieciešama iededzināšana).';

  @override
  String get transcodeAudioProfileNotSupported =>
      'Audio profils netiek atbalstīts.';

  @override
  String get transcodeVideoProfileNotSupported =>
      'Video profils netiek atbalstīts.';

  @override
  String get transcodeVideoLevelNotSupported =>
      'Video līmenis netiek atbalstīts.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'Šī ierīce neatbalsta video izšķirtspēju.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'Video bitu dziļums netiek atbalstīts.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'Video kadru nomaiņas ātrums netiek atbalstīts.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'Faila bitu ātrums pārsniedz atskaņotāja straumēšanas ierobežojumu.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'Video bitu ātrums pārsniedz straumēšanas ierobežojumu.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'Audio bitu ātrums pārsniedz straumēšanas ierobežojumu.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'Audio kanālu skaits netiek atbalstīts.';

  @override
  String transcodeAudioCodecWithCodec(String codec) {
    return 'Audio kodeks ($codec) netiek tieši atbalstīts.';
  }

  @override
  String transcodeAudioCodecHintPassthrough(String codec) {
    return 'Padoms: ja jūsu audio uztvērējs vai skaņas panelis atbalsta $codec, audio iestatījumos ieslēdziet audio tiešo caurlaidi.';
  }

  @override
  String transcodeAudioChannelsExceeded(int channels) {
    return 'Audio kanālu skaits ($channels kan.) pārsniedz atskaņotāja ierobežojumu.';
  }

  @override
  String get transcodeAudioChannelsHint =>
      'Padoms: audio iestatījumos pielāgojiet „Maksimālais audio kanālu skaits“ vai daudzkanālu samiksēšanu.';

  @override
  String get transcodeSubtitleBurnInAssDisabled =>
      'ASS/SSA subtitriem nepieciešama pārkodēšana, jo tiešā atskaņošana ir izslēgta.';

  @override
  String get transcodeSubtitleBurnInAssHint =>
      'Padoms: atskaņošanas iestatījumos ieslēdziet „ASS/SSA tiešā atskaņošana“, lai atskaņotu tieši bez pārkodēšanas.';

  @override
  String get transcodeSubtitleBurnInPgsDisabled =>
      'PGS subtitriem ir nepieciešama pārkodēšana, jo tiešā atskaņošana ir izslēgta.';

  @override
  String get transcodeSubtitleBurnInPgsHint =>
      'Padoms: atskaņošanas iestatījumos ieslēdziet „PGS tiešā atskaņošana“, lai atskaņotu tieši bez pārkodēšanas.';

  @override
  String transcodeSubtitleNotSupportedWithCodec(String codec) {
    return 'Subtitru formāts ($codec) netiek tieši atbalstīts, tāpēc tie ir jāiekodē attēlā.';
  }

  @override
  String transcodeBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'Faila bitu ātrums ($fileBitrate) pārsniedz iestatīto straumēšanas ierobežojumu ($maxBitrate).';
  }

  @override
  String transcodeServerBitrateExceededWithValues(
    String fileBitrate,
    String maxBitrate,
  ) {
    return 'Faila bitu ātrums ($fileBitrate) pārsniedz serverī iestatīto straumēšanas ierobežojumu ($maxBitrate).';
  }

  @override
  String get transcodeBitrateHint =>
      'Padoms: atskaņošanas iestatījumos palieliniet „Maksimālais straumēšanas bitu ātrums“, lai atļautu tiešo straumēšanu.';

  @override
  String get transcodeResolutionHint =>
      'Padoms: atskaņošanas iestatījumos palieliniet „Maksimālā izšķirtspēja“, lai atļautu tiešo straumēšanu.';

  @override
  String get transcodeVideoRangeNotSupported =>
      'Šis displejs neatbalsta video dinamisko diapazonu (piem., Dolby Vision / HDR).';

  @override
  String get transcodeDolbyVisionProfile7ElDisabled =>
      'Dolby Vision 7. profila uzlabojumu slāņa tiešā atskaņošana ir atspējota.';

  @override
  String get transcodeDolbyVisionProfile7ElHint =>
      'Padoms: ja jūsu displejs to atbalsta, atskaņošanas iestatījumos ieslēdziet „Dolby Vision 7. profila tiešā atskaņošana“.';

  @override
  String get transcodeDolbyVisionFallbackPreferenceTranscode =>
      'Saskaņā ar lietotāja iestatījumiem Dolby Vision rezerves režīmā priekšroka tiek dota pārkodēšanai.';

  @override
  String get transcodeDolbyVisionFallbackHint =>
      'Padoms: lai izvairītos no pārkodēšanas, atskaņošanas iestatījumos iestatiet „Dolby Vision rezerves režīms“ uz „Atskaņot kā HDR10“.';

  @override
  String get transcodeDisplayReportsNoHdr =>
      'Pievienotais displejs neziņo par HDR vai Dolby Vision atbalstu.';

  @override
  String get transcodeDisplayLacksHdr10ForFallback =>
      'Pievienotajam displejam nav HDR10 atbalsta, kas nepieciešams Dolby Vision rezerves režīmam.';

  @override
  String get transcodeAudioSampleRateNotSupported =>
      'Audio diskretizācijas frekvence netiek atbalstīta.';

  @override
  String get transcodeAudioBitDepthNotSupported =>
      'Audio bitu dziļums netiek atbalstīts.';

  @override
  String get transcodeRefFramesNotSupported =>
      'Video atsauces kadru skaits pārsniedz atskaņotāja ierobežojumus.';

  @override
  String get transcodeAnamorphicVideoNotSupported =>
      'Anamorfais video netiek atbalstīts.';

  @override
  String get transcodeInterlacedVideoNotSupported =>
      'Pārrindots video netiek atbalstīts.';

  @override
  String get transcodeSecondaryAudioNotSupported =>
      'Sekundārajai audio straumei ir nepieciešama pārkodēšana.';

  @override
  String get transcodeDirectPlayError =>
      'Šim multivides formātam tiešā atskaņošana netiek atbalstīta.';

  @override
  String get sortServerOrder => 'Serveru secība';

  @override
  String get sortAlphabetical => 'Pēc alfabēta';

  @override
  String get sortReleaseAscending => 'Izdošanas secība (augoši)';

  @override
  String get sortReleaseDescending => 'Izdošanas secība (dilstoši)';

  @override
  String get sortCustomDragDrop => 'Pielāgota (velkot un nometot)';

  @override
  String sortCurrent(String option) {
    return 'Kārtošana: $option';
  }

  @override
  String get playlistSortOptions => 'Atskaņošanas saraksta kārtošanas opcijas';

  @override
  String playlistSortPill(String sort) {
    return 'Kārtošana: $sort';
  }

  @override
  String playlistFilterPill(String filter) {
    return 'Filtrs: $filter';
  }

  @override
  String get resetSort => 'Atiestatīt kārtošanu';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'Skatīties atkārtoti S$season:E$episode';
  }

  @override
  String get rewatchPlaylist => 'Skatīties atskaņošanas sarakstu atkārtoti';

  @override
  String get noSubtitlesFound => 'Subtitri nav atrasti.';

  @override
  String get adminControls => 'Administratora vadīklas';

  @override
  String get impellerRendering => 'Renderēšanas dzinējs (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller ir Flutter modernais GPU renderētājs, kas nodrošina plūstošākas animācijas un mazāku raustīšanos. Dažās TV pierīcēs un vecākos GPU tas var radīt traucējumus vai melnu attēlu; tādā gadījumā izslēdziet to. “Automātiski” izvēlas jūsu ierīcei piemērotāko noklusējumu. Lai lietotu izmaiņas, restartējiet Moonfin.';

  @override
  String get impellerAuto => 'Automātiski';

  @override
  String get impellerOn => 'Ieslēgts';

  @override
  String get impellerOff => 'Izslēgts';

  @override
  String get impellerRestartTitle => 'Nepieciešams restarts';

  @override
  String get impellerRestartMessage =>
      'Lai mainītu renderēšanas dzinēju, Moonfin ir jārestartē. Aizveriet lietotni tagad un atveriet to no jauna.';

  @override
  String get impellerCloseNow => 'Aizvērt lietotni tagad';

  @override
  String get adminRefreshLibrary => 'Atsvaidzināt bibliotēku';

  @override
  String get adminRefreshAllLibraries => 'Atsvaidzināt visas bibliotēkas';

  @override
  String get adminRepoSortDateOldest =>
      'Pievienošanas datums (vecākie vispirms)';

  @override
  String get adminRepoSortDateNewest =>
      'Pievienošanas datums (jaunākie vispirms)';

  @override
  String get adminRepoSortNameAsc => 'Pēc alfabēta (no A līdz Z)';

  @override
  String get adminRepoSortNameDesc => 'Pēc alfabēta (no Z līdz A)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'Ielādē servera analītiku... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'Kā avotam';

  @override
  String get imdbTop250Movies => 'IMDb 250 labākās filmas';

  @override
  String get imdbTop250TvShows => 'IMDb 250 labākie seriāli';

  @override
  String get imdbMostPopularMovies => 'IMDb populārākās filmas';

  @override
  String get imdbMostPopularTvShows => 'IMDb populārākie seriāli';

  @override
  String get imdbLowestRatedMovies => 'IMDb zemāk novērtētās filmas';

  @override
  String get imdbTopEnglishMovies =>
      'IMDb augstāk novērtētās filmas angļu valodā';

  @override
  String get addToWatchlist => 'Pievienot skatīšanās sarakstam';

  @override
  String get removeFromWatchlist => 'Noņemt no skatīšanās saraksta';

  @override
  String get watchlistUpdateFailed =>
      'Neizdevās atjaunināt skatīšanās sarakstu';

  @override
  String get adminSearchParameters => 'Meklēšanas parametri';

  @override
  String get adminCurrentMetadata => 'Pašreizējie metadati';

  @override
  String get adminLabelYear => 'Gads';

  @override
  String get adminReplaceImages => 'Aizstāt esošos attēlus';

  @override
  String get adminBackToSearch => 'Atpakaļ uz meklēšanas kritērijiem';

  @override
  String get grouping => 'Grupēšana';

  @override
  String get groupByType => 'Grupēt pēc veida';

  @override
  String get playlistTypes => 'Atskaņošanas sarakstu veidi';

  @override
  String get playlistTypeVideo => 'Video';

  @override
  String get playlistTypeMusicVideo => 'Mūzikas video';

  @override
  String get playlistTypeAudio => 'Audio (mūzika)';

  @override
  String get playlistTypeAudiobook => 'Audiogrāmata';

  @override
  String get playlistTypeBook => 'Grāmata';

  @override
  String get playlistTypePhoto => 'Fotoattēls';

  @override
  String get playlistTypeMixed => 'Jaukts';

  @override
  String get videoPlaylistsSection => 'Video atskaņošanas saraksti';

  @override
  String get musicVideoPlaylistsSection =>
      'Mūzikas video atskaņošanas saraksti';

  @override
  String get audioPlaylistsSection => 'Audio atskaņošanas saraksti';

  @override
  String get audiobookPlaylistsSection => 'Audiogrāmatu atskaņošanas saraksti';

  @override
  String get bookPlaylistsSection => 'Grāmatu atskaņošanas saraksti';

  @override
  String get photoPlaylistsSection => 'Fotoattēlu atskaņošanas saraksti';

  @override
  String get mixedPlaylistsSection => 'Jauktie atskaņošanas saraksti';

  @override
  String get currentTime => 'Pašreizējais laiks';

  @override
  String get playbackTimeDisplay => 'Progresa joslas laiks';

  @override
  String get settingsPlaybackTimeDisplayDescription =>
      'Izvēlieties, kuras laika norādes rādīt pie atskaņošanas norises joslas.';

  @override
  String get playbackTimeTotal => 'Kopējais ilgums';

  @override
  String get playbackTimeRemaining => 'Atlikušais laiks';

  @override
  String get playbackTimeEndsAt => 'Beidzas';

  @override
  String get playbackTimeElapsed => 'Pagājušais laiks';

  @override
  String get playbackTimeVideoSection => 'Video atskaņotājs';

  @override
  String get playbackTimeMusicSection => 'Mūzikas atskaņotājs';

  @override
  String get playbackTimeSlotDescription =>
      'Izvēlieties, kas šeit tiek rādīts, vai paslēpiet to.';

  @override
  String get playbackTimeAboveBarLeft => 'Virs joslas, pa kreisi';

  @override
  String get playbackTimeAboveBarCenter => 'Virs joslas, centrā';

  @override
  String get playbackTimeAboveBarRight => 'Virs joslas, pa labi';

  @override
  String get playbackTimeBelowBarLeft => 'Zem joslas, pa kreisi';

  @override
  String get playbackTimeBelowBarCenter => 'Zem joslas, centrā';

  @override
  String get playbackTimeBelowBarRight => 'Zem joslas, pa labi';

  @override
  String get settingsMusicPlaybackTimeDescription =>
      'Izvēlieties, kas tiek rādīts mūzikas norises joslas labajā pusē.';

  @override
  String get groupByTitle => 'Grupēt pēc';

  @override
  String get groupByDecade => 'Desmitgade (gads)';

  @override
  String get groupByParentalRating => 'Vecuma ierobežojums';

  @override
  String get groupByStudio => 'Studija';

  @override
  String get showAlphabeticalFilters => 'Rādīt alfabētu';

  @override
  String get libraryFolderView => 'Mapju skats';

  @override
  String get personalRatingStyle => 'Personīgā vērtējuma stils';

  @override
  String get personalRatingThumbs => 'Patīk / nepatīk';

  @override
  String get personalRatingStars => '5 zvaigznes';

  @override
  String get personalRatingNumeric => 'Skaitlisks vērtējums 10 ballu skalā';

  @override
  String get personalRatingIntervals => 'Vērtējuma intervāli';

  @override
  String get personalRatingIntervalWhole => 'Vesels (1)';

  @override
  String get personalRatingIntervalHalf => 'Puse (0,5)';

  @override
  String get personalRatingIntervalQuarter => 'Ceturtdaļa (0,25)';

  @override
  String get rate => 'Novērtēt';

  @override
  String get like => 'Patīk';

  @override
  String get dislike => 'Nepatīk';

  @override
  String get personalRatingClear => 'Notīrīt vērtējumu';

  @override
  String get personalRatingRated => 'Novērtēts';

  @override
  String get personalRatingMine => 'Mans vērtējums';

  @override
  String get personalRatingSaveFailed => 'Neizdevās saglabāt vērtējumu';

  @override
  String get increase => 'Palielināt';

  @override
  String get decrease => 'Samazināt';

  @override
  String personalRatingOutOfTen(String rating) {
    return '$rating / 10';
  }

  @override
  String personalRatingOutOfFive(String rating) {
    return '$rating / 5';
  }

  @override
  String get filterInProgress => 'Iesākts';

  @override
  String get filterUnreleased => 'Nav iznācis';

  @override
  String get filterTrailers => 'Treileri';

  @override
  String get filterExtras => 'Papildmateriāli';

  @override
  String get filterThemeSongs => 'Tituldziesmas';

  @override
  String get filterThemeVideos => 'Titulvideo';

  @override
  String get source => 'Avots';

  @override
  String get years => 'Gadi';

  @override
  String get audioLanguage => 'Audio valoda';

  @override
  String get subtitleLanguage => 'Subtitru valoda';

  @override
  String get clearFilters => 'Notīrīt filtrus';

  @override
  String get seerrShortcutsRow => 'Seerr pārlūkošana';

  @override
  String get seerrReleased => 'Izlaišanas laiks';

  @override
  String get seerrMinRating => 'Minimālais vērtējums';

  @override
  String get seerrMinVotes => 'Minimālais balsu skaits';

  @override
  String get seerrOriginalLanguage => 'Oriģinālvaloda';

  @override
  String get seerrRuntime => 'Izpildes laiks';

  @override
  String get seerrStatusReturning => 'Turpinās';

  @override
  String get seerrStatusPlanned => 'Ieplānots';

  @override
  String get seerrStatusInProduction => 'Ražošanā';

  @override
  String get seerrStatusCanceled => 'Atcelts';

  @override
  String get seerrStatusPilot => 'Pilotsērija';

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
  String get subtitleHdrSeparate => 'Atsevišķs HDR stils';

  @override
  String get subtitleHdrSeparateSubtitle =>
      'Baltā krāsa HDR režīmā ir daudz spilgtāka nekā SDR režīmā, tāpēc blāvāks stils šeit novērš apžilbināšanu';

  @override
  String get subtitleBold => 'Treknraksts';

  @override
  String get subtitleStrokeWidth => 'Teksta kontūras biezums';

  @override
  String get subtitleFont => 'Fonts';

  @override
  String get subtitleFontDescription =>
      'Fonti tiek lejupielādēti no Google Fonts pirmajā reizē, kad tos izvēlaties';

  @override
  String subtitleFontDownloadFailed(String font) {
    return 'Neizdevās lejupielādēt $font';
  }

  @override
  String get subtitleShadow => 'Teksta ēna';

  @override
  String get subtitleShadowIntensity => 'Ēnas intensitāte';

  @override
  String get subtitleShadowOffset => 'Ēnas nobīde';

  @override
  String get subtitleShadowBlur => 'Ēnas izplūdums';

  @override
  String get scrollSensitivity => 'Ritināšanas jutība';

  @override
  String get scrollSensitivitySubtitle =>
      'Cik tālu ritina viens peles ritenīša solis';

  @override
  String get mediaDetailsAndSpoilers => 'Multivides informācija un spoileri';

  @override
  String get openTrailersExternally => 'Atvērt treilerus ārējā lietotnē';

  @override
  String get openTrailersExternallySubtitle =>
      'Treileri atveras lietotnē YouTube vai pārlūkā, nevis iebūvētajā atskaņotājā';

  @override
  String get hideDetailsMediaDescription => 'Slēpt satura aprakstu';

  @override
  String get hideDetailsMediaDescriptionSubtitle =>
      'Slēpt filmas vai sērijas aprakstu.';

  @override
  String get toggleMediaDescriptionVisibility =>
      'Pārslēgt multivides aprakstu redzamību';

  @override
  String get toggleMediaDescriptionVisibilityDescription =>
      'Slēpt multivides aprakstus dažādās informācijas lapās.';

  @override
  String get mediaDescriptionVisibilityTitle => 'Multivides aprakstu redzamība';

  @override
  String get hideMediaDescriptionMovie => 'Filmu lapas';

  @override
  String get hideMediaDescriptionMovieSubtitle =>
      'Slēpt aprakstus filmu informācijas lapās';

  @override
  String get hideMediaDescriptionShow => 'Seriālu lapas';

  @override
  String get hideMediaDescriptionShowSubtitle =>
      'Slēpt aprakstus seriālu informācijas lapās';

  @override
  String get hideMediaDescriptionSeason => 'Sezonu lapas';

  @override
  String get hideMediaDescriptionSeasonSubtitle =>
      'Slēpt aprakstus sezonu informācijas lapās';

  @override
  String get hideMediaDescriptionEpisode => 'Sēriju lapas';

  @override
  String get hideMediaDescriptionEpisodeSubtitle =>
      'Slēpt aprakstus sēriju informācijas lapās, sezonu sēriju sarakstos un atskaņotāja panelī';

  @override
  String get hideMediaDescriptionBoxSet => 'Kolekciju lapas';

  @override
  String get hideMediaDescriptionBoxSetSubtitle =>
      'Slēpt aprakstus kolekciju un komplektu lapās';

  @override
  String get detailUseSeriesThumbnails => 'Izmantot seriāla sīktēlus';

  @override
  String get detailUseSeriesThumbnailsSubtitle =>
      'Aizstāt visus sīktēlus klasiskajā informācijas lapā ar seriāla sīktēlu';

  @override
  String get minimalistEpisodeDetails =>
      'Sēriju detaļas minimālistiskajā stilā';

  @override
  String get minimalistEpisodeDetailsSubtitle =>
      'Rādīt katras sērijas aprakstu, ilgumu un progresu stila „Minimālistisks“ kartītēs.';

  @override
  String get hideHomeMediaDescription => 'Slēpt satura aprakstu';

  @override
  String get hideHomeMediaDescriptionSubtitle =>
      'Slēpt filmas vai sērijas aprakstu.';

  @override
  String get hideHomeWatchProgress => 'Paslēpt skatīšanās progresu';

  @override
  String get hideHomeWatchProgressSubtitle =>
      'Paslēpj progresa joslu uz plakātiem, ko esat sākuši skatīties.';

  @override
  String get hideHomeUnwatchedCount => 'Slēpt neskatīto skaitu';

  @override
  String get hideHomeUnwatchedCountSubtitle =>
      'Paslēpj nozīmīti, kas rāda, cik sēriju vēl atlicis noskatīties.';

  @override
  String get continueWatchingAndNextUpHeader =>
      'Turpināt skatīties un Nākamais';

  @override
  String get setupSkip => 'Izlaist iestatīšanu';

  @override
  String get setupNavbarQuestion => 'Kur novietot navigāciju?';

  @override
  String get setupMediaBarQuestion =>
      'Kā vajadzētu izskatīties jūsu sākuma ekrāna augšdaļai?';

  @override
  String get setupHomeRowsQuestion => 'Kā vajadzētu izskatīties jūsu rindām?';

  @override
  String get setupDetailQuestion =>
      'Kā filmai vai seriālam vajadzētu izskatīties, kad to atverat?';

  @override
  String get setupTourQuestion => 'Viss ir gatavs. Lūk, kas vēl šeit pieejams.';

  @override
  String get setupPlaybackLanguages => 'Atskaņošanas valodas';

  @override
  String get setupOptional => 'Neobligāti';

  @override
  String get setupStyleClassic => 'Klasiskais';

  @override
  String get setupStyleModern => 'Modernais';

  @override
  String get setupRowsClassicHint =>
      'Kompakts. Vairāk rindu ekrānā vienlaikus.';

  @override
  String get setupRowsModernHint => 'Lielākas kartītes ar nosaukumiem zem tām.';

  @override
  String get setupRowsCarouselHint =>
      'Plakāti ar lielu informācijas paneli zem tiem.';

  @override
  String get setupDetailClassicHint => 'Viss centrēts vienā kolonnā.';

  @override
  String get setupDetailModernHint =>
      'Kinematogrāfisks, ar aktieru un papildmateriālu cilnēm.';

  @override
  String get setupStyleSpotlight => 'Izcēlums';

  @override
  String get setupDetailSpotlightHint =>
      'Galvenais attēls priekšplānā ar uznirstošām aktieru un papildmateriālu kartītēm.';

  @override
  String get setupStyleNouveau => 'Nouveau';

  @override
  String get setupDetailNouveauHint =>
      'Pilnekrāna skats ar sadaļām vienu zem otras, nevis cilnēs.';

  @override
  String get setupStyleMinimalist => 'Minimālistisks';

  @override
  String get setupDetailMinimalistHint =>
      'Attēls, viena atskaņošanas poga un sērijas.';

  @override
  String get setupStyleStage => 'Skatuve';

  @override
  String get setupDetailStageHint =>
      'Plakāts priekšplānā, zem tā ir atskaņošanas poga, bet blakus — informācija.';

  @override
  String get setupStylePremiere => 'Pirmizrāde';

  @override
  String get setupDetailPremiereHint =>
      'Nosaukums centrēts virs pilnekrāna fona attēla, bet viss pārējais atrodas lapā zemāk.';

  @override
  String get setupStyleQuickLook => 'Ātrais skats';

  @override
  String get setupDetailQuickLookHint =>
      'Panelis virs esošā ekrāna ar atskaņošanu un pamatinformāciju — pilnā lapa ir viena spiediena attālumā.';

  @override
  String get setupStyleFrost => 'Sarma';

  @override
  String get setupDetailFrostHint =>
      'Nosaukums stikla logā virs izplūduša attēla, bet cilnes — zem pogām.';

  @override
  String get setupStyleMarquee => 'Marquee';

  @override
  String get setupDetailMarqueeHint =>
      'Izgaismotas cilnes virs nosaukuma, biļete atskaņošanai un katra lapas daļa savā cilnē.';

  @override
  String get marqueeNowShowing => 'Tagad uz ekrāna';

  @override
  String get marqueeDirectorsWriters => 'Režisori un scenāristi';

  @override
  String get marqueePartOf => 'Daļa no';

  @override
  String marqueeEpisodeNumber(int episode) {
    return 'E$episode';
  }

  @override
  String marqueeEpisodeRange(int first, int last) {
    return 'E$first-$last';
  }

  @override
  String get marqueeDirectPlayYes => 'Tiešā atskaņošana šajā ierīcē';

  @override
  String get marqueeEpisodeDetails => 'Sērijas informācija';

  @override
  String get marqueeOpenSeason => 'Atvērt sezonu';

  @override
  String get marqueeNowReading => 'Pašlaik lasāms';

  @override
  String marqueeSeriesBook(String series, int number) {
    return '$series, $number. grāmata';
  }

  @override
  String marqueeChapterOf(int number, int count) {
    return '$number. nodaļa no $count';
  }

  @override
  String get marqueePerson => 'Persona';

  @override
  String marqueeInTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nosaukumos',
      one: '$count nosaukumā',
      zero: '$count nosaukumos',
    );
    return '$_temp0';
  }

  @override
  String get marqueeComingSoon => 'Drīzumā';

  @override
  String get marqueeNotInLibrary => 'Nav jūsu bibliotēkā';

  @override
  String marqueeRequestedOn(String date) {
    return 'Pieprasīts $date';
  }

  @override
  String get marqueeArtist => 'Izpildītājs';

  @override
  String marqueeItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vienumi',
      one: '$count vienums',
      zero: '$count vienumu',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filmas',
      one: '$count filma',
      zero: '$count filmu',
    );
    return '$_temp0';
  }

  @override
  String marqueeFilmOf(int position, int count) {
    return '$position no $count';
  }

  @override
  String marqueeInLibrary(int count) {
    return '$count jūsu bibliotēkā';
  }

  @override
  String get marqueeDirectPlayNo => 'Pārkodē šajā ierīcē';

  @override
  String get setupNavbarStyleQuestion => 'Kā jāizskatās apakšējai joslai?';

  @override
  String get setupTopNavbarStyleQuestion =>
      'Kā vajadzētu izskatīties augšējai joslai?';

  @override
  String get setupSidebarStyleQuestion => 'Kā vajadzētu izskatīties sānjoslai?';

  @override
  String get setupNavbarStyleDockHint =>
      'Peldoša kapsula ar nosaukumiem zem katras cilnes.';

  @override
  String get setupNavbarStyleSplitHint =>
      'Meklēšanai ir sava poga, un ritināšanas laikā josla saraujas.';

  @override
  String get setupNavbarStyleStripHint =>
      'Pilna platuma josla gar apakšējo malu.';

  @override
  String get setupPickALook => 'Izvēlieties izskatu';

  @override
  String get setupTourMoreHeader => 'Iestatījumos atradīsiet vēl vairāk';

  @override
  String get setupTourBulletRequests => 'Seerr pieprasījumi';

  @override
  String get setupTourBulletThemes => 'Pielāgoti motīvi';

  @override
  String get setupTourBulletDownloads => 'Bezsaistes lejupielādes';

  @override
  String get setupTourBulletMore => 'Un daudz kas cits';

  @override
  String setupStepOf(int current, int total) {
    return '$current. solis no $total';
  }

  @override
  String get setupCurrent => 'Pašreizējais';

  @override
  String get setupMoonbaseTitle => 'Pievienot Moonbase savam serverim';

  @override
  String get setupMoonbaseHint =>
      'Bezmaksas servera spraudnis, kas atver plašākas Moonfin iespējas';

  @override
  String get setupMoonbaseIntro =>
      'Moonbase ir bezmaksas un darbojas jūsu serverī. Ar to Moonfin iegūst:';

  @override
  String get setupMoonbaseAskAdmin =>
      'To var instalēt tikai servera administrators. Nosūtiet viņam šo saiti.';

  @override
  String get setupMoonbaseManualSteps =>
      'Lai instalētu, serverī jāveic dažas darbības. Visi norādījumi ir šajā saitē.';

  @override
  String get setupMoonbaseInstalling => 'Instalē Moonbase...';

  @override
  String get setupMoonbaseInstalled =>
      'Moonbase ir instalēts. Tas ieslēgsies pēc servera restartēšanas, pārtraucot pašreizējo atskaņošanu.';

  @override
  String get setupMoonbaseRestarting =>
      'Serveris tiek restartēts. Moonbase ieslēgsies, tiklīdz tas atkal būs pieejams.';

  @override
  String get moonbaseFeatureSync =>
      'Iestatījumi sinhronizēti visās jūsu ierīcēs';

  @override
  String get moonbaseFeatureRatings => 'Papildu vērtējumi un TMDB atsauksmes';

  @override
  String get moonbaseFeatureRows =>
      'Pielāgotās rindas no jūsu iecienītākajiem sarakstiem';

  @override
  String get moonbaseFeatureGames =>
      'Retro spēles ar sinhronizētiem saglabājumiem';

  @override
  String get moonbaseFeatureCalendar => 'Gaidāmo jaunumu kalendārs';

  @override
  String get moonbaseFeatureCollections => 'Jūsu pašu secība katrai kolekcijai';

  @override
  String get moonbaseFeatureMessages => 'Ziņojumi no servera administratora';

  @override
  String setupMoonbaseInstallFailed(String error) {
    return 'Neizdevās instalēt Moonbase. $error';
  }

  @override
  String get setupTvHint =>
      'Augšup un lejup priekšskatīšanai · OK izvēlei · Divreiz Atpakaļ izlaišanai';

  @override
  String get setupNavbarTopHint => 'Cilnes ekrāna augšdaļā.';

  @override
  String get setupNavbarLeftHint => 'Šaura ikonu josla kreisajā malā.';

  @override
  String get setupNavbarBottomHint =>
      'Cilnes gar apakšējo malu, ērti aizsniedzamas ar īkšķi.';

  @override
  String get setupMediaBarMoonfinHint =>
      'Liels fona attēls ar nosaukumu, detaļām un aprakstu virs tā.';

  @override
  String get setupMediaBarMakdHint =>
      'Liels fona attēls ar pamanāmu nosaukuma logotipu priekšplānā.';

  @override
  String get setupMediaBarBookshelfHint =>
      'Vienumi sakārtoti plauktā kā grāmatu muguriņas, bet izceltais pagriezts ar vāku uz priekšu.';

  @override
  String get setupMediaBarGalleryHint =>
      'Izceltais vienums ir izvērsts, un nākamie sarindoti tam blakus.';

  @override
  String get setupMediaBarBannerHint =>
      'Zemāks baneris virs jūsu rindām, lai ekrānā ietilptu vairāk rindu.';

  @override
  String get setupMediaBarAyaHint =>
      'Attēls priekšplānā ierāmētā panelī, un jūsu rindas uzreiz zem tā.';

  @override
  String get setupMediaBarOffHint =>
      'Bez izceltās sadaļas. Sākums atveras uzreiz ar jūsu rindām.';

  @override
  String get runSetupAgain => 'Palaist iestatīšanu vēlreiz';

  @override
  String get serverMessages => 'Ziņojumi';

  @override
  String get serverMessagesEmpty => 'No jūsu servera vēl nav ziņojumu';

  @override
  String get serverMessagesMarkAllRead => 'Atzīmēt visus kā izlasītus';

  @override
  String get serverMessagesShowButton => 'Rādīt pogu „Ziņojumi“';

  @override
  String get serverMessagesShowButtonSubtitle =>
      'Pievieno izvēlnei pogu ziņojumiem, ko nosūtījis jūsu servera administrators';

  @override
  String get showBookDiscoverTab => 'Rādīt atklāšanu grāmatu bibliotēkā';

  @override
  String get showBookDiscoverTabDescription =>
      'Pārlūkojiet Open Library un LibriVox darbus savās grāmatu un audiogrāmatu bibliotēkās';

  @override
  String get bookFoldersAsSeries => 'Uzskatīt grāmatu mapes par sērijām';

  @override
  String get bookFoldersAsSeriesDescription =>
      'Uzskatīt mapes ar grāmatām par sērijām, nevis paļauties uz atsevišķu grāmatu metadatiem';

  @override
  String get autoDownloadNewEpisodes =>
      'Automātiski lejupielādēt jaunās sērijas';

  @override
  String get autoDownloadStop => 'Apturēt automātisko lejupielādi';

  @override
  String autoDownloadKeepUnwatchedSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Lejupielādē jaunās sērijas, vienlaikus līdz $count neskatītām',
      one: 'Lejupielādē jaunās sērijas, vienlaikus līdz $count neskatītai',
      zero: 'Lejupielādē jaunās sērijas, vienlaikus līdz $count neskatītām',
    );
    return '$_temp0';
  }

  @override
  String autoDownloadStopSubtitle(String quality) {
    return 'Ieslēgta • $quality';
  }

  @override
  String get autoDownloadTranscodedForegroundNote =>
      'Pārkodētās kvalitātes tiek lejupielādētas tikai tad, kad Moonfin ir atvērts. Oriģinālā kvalitāte tiek lejupielādēta arī fonā.';

  @override
  String get autoDownloadTranscodedRunningNote =>
      'Pārkodētas lejupielādes pēc pārtraukuma nevar atsākt — tās sākas no sākuma. Oriģinālās kvalitātes lejupielādes var atsākt.';

  @override
  String get autoDownloadForegroundOnly =>
      'Lejupielādē tikai tad, kad Moonfin ir atvērts';

  @override
  String get autoDownloadQualityTitle => 'Automātiskās lejupielādes kvalitāte';

  @override
  String autoDownloadEnabledFor(String title) {
    return 'Automātiskā lejupielāde ieslēgta seriālam $title';
  }

  @override
  String autoDownloadStoppedFor(String title) {
    return 'Automātiskā lejupielāde apturēta seriālam $title';
  }

  @override
  String get smartDownloadsSection => 'Viedās lejupielādes';

  @override
  String get smartDownloadsEnable => 'Lejupielādēt nākamās sērijas';

  @override
  String get smartDownloadsEnableDescription =>
      'Kad noskatāties sēriju jebkurā ierīcē, Moonfin lejupielādē nākamās. Šādi lejupielādētās sērijas pēc noskatīšanās tiek dzēstas.';

  @override
  String get smartDownloadsKeepReady => 'Saglabājamo sēriju skaits';

  @override
  String smartDownloadsKeepReadySubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Saglabā lejupielādētas nākamās $count sērijas',
      one: 'Saglabā lejupielādētu nākamo $count sēriju',
      zero: 'Saglabā lejupielādētas nākamās $count sērijas',
    );
    return '$_temp0';
  }

  @override
  String get smartDownloadsKeepReadyLowered =>
      'Jau lejupielādētās sērijas paliek jūsu ierīcē. Jaunais skaits attiecas uz turpmākajām lejupielādēm.';

  @override
  String get autoDownloadSection => 'Automātiskās lejupielādes';

  @override
  String get autoDownloadEnable => 'Ieslēgt automātiskās lejupielādes';

  @override
  String get autoDownloadEnableSubtitle =>
      'Lejupielādē jaunās sērijas no seriāliem, kuriem sekojat. Esošās sērijas joprojām var lejupielādēt manuāli.';

  @override
  String get autoDownloadKeepUnwatched => 'Saglabāt neskatītās sērijas';

  @override
  String get autoDownloadKeepAll => 'Visi';

  @override
  String get autoDownloadDelete => 'Dzēst lejupielādētās sērijas';

  @override
  String get autoDownloadDeleteFollowedSubtitle =>
      'Kad pēc noskatīšanās dzēst lejupielādētās sērijas seriāliem, kuriem sekojat';

  @override
  String get removeWatchedDownloads => 'Noņemt skatītās lejupielādes';

  @override
  String get removeWatchedDownloadsSubtitle =>
      'Kad noņemt pašrocīgi lejupielādētās sērijas un filmas. Tiek noņemtas tikai tās, kuras noskatāties pēc šī iestatījuma ieslēgšanas';

  @override
  String get removeWatchedAsk => 'Jautāt man';

  @override
  String get deleteFinishedDownloadTitle => 'Dzēst šo lejupielādi?';

  @override
  String deleteFinishedDownloadMessage(String title) {
    return 'Jūs noskatījāties $title. Dzēsiet šo lejupielādi, lai atbrīvotu vietu, vai saglabājiet to, un šis jautājums vairs netiks rādīts.';
  }

  @override
  String get notNow => 'Ne tagad';

  @override
  String get keepDownloaded => 'Saglabāt lejupielādētu';

  @override
  String get keepDownloadedSubtitle =>
      'Nekad nenoņemt automātiski pēc noskatīšanās';

  @override
  String get autoDownloadDeleteNever => 'Nekad';

  @override
  String get autoDownloadDeleteImmediately => 'Uzreiz pēc noskatīšanās';

  @override
  String get autoDownloadDeleteAfterDay => '1 dienu pēc noskatīšanās';

  @override
  String get autoDownloadDeleteAfterWeek => '1 nedēļu pēc noskatīšanās';

  @override
  String get autoDownloadBackgroundRefresh => 'Pārbaudīt fonā';

  @override
  String get autoDownloadBackgroundRefreshSubtitle =>
      'Atļaut sistēmai periodiski pārbaudīt, vai nav jaunu sēriju, kamēr Moonfin ir aizvērts';

  @override
  String get autoDownloadBackgroundRefreshDenied =>
      'Lietotnei Moonfin ir izslēgta atsvaidzināšana fonā. Ieslēdziet to iOS iestatījumos.';

  @override
  String get autoDownloadBackgroundRestrictedAndroid =>
      'Lietotnes Moonfin darbība fonā Android iestatījumos ir ierobežota.';

  @override
  String get autoDownloadCheckNow => 'Pārbaudīt tagad';

  @override
  String get autoDownloadChecking => 'Pārbauda...';

  @override
  String get autoDownloadNeverChecked => 'Vēl nav pārbaudīts';

  @override
  String autoDownloadLastCheck(String when, int queued) {
    String _temp0 = intl.Intl.pluralLogic(
      queued,
      locale: localeName,
      other: '$queued sērijas rindā',
      one: '$queued sērija rindā',
      zero: '$queued sēriju rindā',
    );
    return 'Pēdējā pārbaude $when: $_temp0';
  }

  @override
  String autoDownloadLastCheckFailed(String when, String error) {
    return 'Pēdējā pārbaude ($when) neizdevās: $error';
  }

  @override
  String get autoDownloadFollowedSeries => 'Seriāli, kuriem sekojat';

  @override
  String get autoDownloadNoSubscriptions =>
      'Atveriet seriālu un tā lejupielādes izvēlnē izvēlieties „Automātiski lejupielādēt jaunās sērijas“';

  @override
  String get autoDownloadRemove => 'Pārtraukt sekošanu';

  @override
  String get autoDownloadStorageFull => 'Nepietiek vietas krātuvē';

  @override
  String get autoDownloadWaitingForWifi => 'Gaida Wi-Fi';

  @override
  String get downloadNotificationRunning => 'Notiek lejupielāde';

  @override
  String downloadNotificationRunningBatch(int done, int total) {
    return 'Lejupielādē ($done/$total)';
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
      other: 'Lejupielādes pabeigtas',
      one: 'Lejupielādes pabeigtas',
      zero: 'Lejupielādes pabeigtas',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSaved(String name) {
    return '$name saglabāts bezsaistei';
  }

  @override
  String downloadNotificationSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vienumi saglabāti bezsaistē',
      one: '$count vienums saglabāts bezsaistē',
      zero: '$count vienumu saglabāti bezsaistē',
    );
    return '$_temp0';
  }

  @override
  String downloadNotificationSeriesEpisodes(String series, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sērijas',
      one: '$count sērija',
      zero: '$count sēriju',
    );
    return '$series: $_temp0';
  }

  @override
  String get downloadNotificationFailedTitle => 'Lejupielāde neizdevās';

  @override
  String downloadNotificationFailedBody(String name, String error) {
    return '$name: $error';
  }

  @override
  String get serverMessagesNotificationTitle => 'Attālināts ziņojums';

  @override
  String get serverMessagesNotificationReceived => 'Saņemta ziņa';

  @override
  String get downloadStorageLimitReached =>
      'Sasniegts krātuves limits. Atbrīvojiet vietu vai palieliniet limitu.';

  @override
  String downloadNotEnoughStorage(String needed, String free) {
    return 'Nepietiek vietas krātuvē: nepieciešami $needed, pieejami $free';
  }

  @override
  String get autoDownloadStorageFullTitle =>
      'Nepietiek vietas jaunajām sērijām';

  @override
  String autoDownloadStorageFullBody(int count, String name, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sērijas gaida brīvu vietu.',
      one: '$count sērija gaida brīvu vietu.',
      zero: '$count sēriju gaida brīvu vietu.',
    );
    return '$_temp0 Atbrīvojiet vietu vai palieliniet lejupielāžu limitu.';
  }

  @override
  String get pageTransitions => 'Lapu pārejas';

  @override
  String get pageTransitionsSubtitle =>
      'Pielāgo pakāpeniskās pārejas ilgumu, pārvietojoties starp lapām';

  @override
  String get navigationSpeed => 'Navigācijas ātrums';

  @override
  String get navigationSpeedSubtitle =>
      'Pielāgo, cik ātri fokusa indikators pārvietojas starp vienumiem un rindām';

  @override
  String get modernCardsTransitionSpeed => 'Moderno kartīšu pārejas ātrums';

  @override
  String get modernCardsTransitionSpeedSubtitle =>
      'Pielāgo animācijas ātrumu, izvēršot fokusētās modernās kartītes';

  @override
  String get animationSpeedExtraSlow => 'Īpaši lēns';

  @override
  String get animationSpeedSlow => 'Lēns';

  @override
  String get animationSpeedMedium => 'Vidēja';

  @override
  String get animationSpeedFast => 'Ātrs';

  @override
  String get animationSpeedOff => 'Izslēgts';

  @override
  String get pageTransitionFadeNone => 'Bez pārejas';

  @override
  String get pageTransitionFadeShort => 'Īsa pāreja';

  @override
  String get pageTransitionFadeMedium => 'Vidēja pāreja';

  @override
  String get pageTransitionFadeLong => 'Ilga pāreja';

  @override
  String get siriRemoteSwipeSensitivity => 'Skārienpaliktņa vilkšanas jutība';

  @override
  String get siriRemoteSwipeSensitivityDescription =>
      'Cik tālu pārvietojas fokuss ar katru vilkšanu pa Siri Remote skārienpaliktni';

  @override
  String get appleTvHomeScreen => 'Apple TV sākuma ekrāns';

  @override
  String get topShelf => 'Top Shelf';

  @override
  String get topShelfDescription =>
      'Kas tiek rādīts Apple TV sākuma ekrānā virs Moonfin ikonas, kad tā ir atlasīta. Šis iestatījums saglabājas šajā ierīcē.';

  @override
  String get topShelfLatestMedia => 'Jaunākais saturs';

  @override
  String get topShelfAppBanner => 'Moonfin baneris';

  @override
  String get keepVideoClearOfDynamicIsland =>
      'Nepārklāt video ar Dynamic Island';

  @override
  String get keepVideoClearOfDynamicIslandDescription =>
      'Ainavas režīmā kameras izgriezums aizsedz vienu ekrāna malu. Šis iestatījums neļauj attēlam ar to pārklāties, un tas ietekmē tikai pietiekami platus video.';

  @override
  String get bottomNavbarStyle => 'Apakšējās joslas stils';

  @override
  String get bottomNavbarStyleDock => 'Doks';

  @override
  String get bottomNavbarStyleSplit => 'Dalītā';

  @override
  String get bottomNavbarStyleStrip => 'Sloksne';

  @override
  String get bottomNavbarTabs => 'Apakšējās joslas cilnes';

  @override
  String get bottomNavbarTabsDescription =>
      'Piespraudiet līdz 3 cilnēm starp „Sākums“ un „Jūs“. Viss pārējais ir atrodams apakšējās joslas centrā.';

  @override
  String get bottomNavbarTabsAutomatic => 'Automātiskais';

  @override
  String get bottomNavbarTabsPinned => 'Piespraustās';

  @override
  String get bottomNavbarTabsAvailable => 'Pieejams';

  @override
  String get bottomNavbarTabsReset => 'Atiestatīt uz automātisko';

  @override
  String get bottomNavbarTabsLimit =>
      'Varat piespraust līdz 3 cilnēm. Noņemiet vienu, lai piespraustu citu.';

  @override
  String get bottomNavbarTabTurnedOff => 'Izslēgta sadaļā „Pogas“';

  @override
  String get bottomNavbarSplitSearchNote =>
      'Stilā „Dalītā“ meklēšanai vienmēr ir sava poga.';

  @override
  String get bottomNavbarButtonsNote =>
      'Šie iestatījumi nosaka, kas tiek rādīts apakšējās joslas centrā un kuras cilnes varat piespraust apakšējai joslai. Cilnes, kas jau ir joslā, šeit netiek rādītas.';

  @override
  String get navYou => 'Jūs';

  @override
  String get cinemaSkipPrerolls => 'Kino režīma izlaišanas poga';

  @override
  String get cinemaSkipPrerollsDescription =>
      'Rādīt pogu „Izlaist“ kino režīma treileru, reklāmu un citu ievada klipu laikā.';

  @override
  String get detailsPage => 'Informācijas lapa';

  @override
  String get storageAndDownloads => 'Krātuve un lejupielādes';

  @override
  String get integrations => 'Integrācijas';

  @override
  String get settingsSync => 'Iestatījumu sinhronizācija';

  @override
  String get settingsSyncSubtitle =>
      'Moonbase spraudņa sinhronizācija un pielāgošanas profili';

  @override
  String get navigationBar => 'Navigācijas josla';

  @override
  String get homeRows => 'Rindas';

  @override
  String get arrangeRows => 'Sakārtot rindas';

  @override
  String get arrangeRowsSubtitle =>
      'Ieslēdziet vai izslēdziet rindas un pārvietojiet tās ar „Pa kreisi“ un „Pa labi“';

  @override
  String get homeRowsSubtitle =>
      'Ieslēdziet vai izslēdziet rindas un mainiet to secību';

  @override
  String get rowOptions => 'Rindu opcijas';

  @override
  String get rowOptionsSubtitle => 'Katras rindas kārtošana un saturs';

  @override
  String get imageTypePerRow => 'Attēla veids katrai rindai';

  @override
  String get externalSources => 'Ārējie avoti';

  @override
  String get qualityAndDecoding => 'Kvalitāte un dekodēšana';

  @override
  String get qualityAndDecodingSubtitle =>
      'Bitu ātrums, izšķirtspēja, dekodēšana, HDR un Dolby Vision';

  @override
  String get skippingAndAutoplay => 'Izlaide un automātiskā atskaņošana';

  @override
  String get advancedPlayback => 'Papildu atskaņošanas iestatījumi';

  @override
  String get advancedPlaybackSubtitle =>
      'Atskaņotāja maršrutēšana, ārējie atskaņotāji un mpv';

  @override
  String get advancedPlaybackOpenInExternalPlayer => 'Atvērt ārējā atskaņotājā';

  @override
  String get advancedPlaybackTranscodeHigh =>
      'Pārkodēt straumi: augsta kvalitāte (1080p)';

  @override
  String get advancedPlaybackTranscodeMedium =>
      'Pārkodēt straumi: vidēja kvalitāte (720p)';

  @override
  String get advancedPlaybackTranscodeLow =>
      'Pārkodēt straumi: zema kvalitāte (480p)';

  @override
  String get settingsAccountSubtitle =>
      'Pieteikšanās, PIN kods, bērnu režīms, vecāku kontrole un iestatījumu sinhronizācija';

  @override
  String get settingsGeneralSubtitle =>
      'Valoda, pulkstenis, ievade un veiktspēja';

  @override
  String get settingsAppearanceSubtitle =>
      'Navigācija, sākuma ekrāns, bibliotēkas, informācijas lapa un motīvi';

  @override
  String get settingsHomeScreenSubtitle =>
      'Rindas, multivides josla, izskats un ārējie avoti';

  @override
  String get settingsLibrariesEntrySubtitle =>
      'Bibliotēku redzamība, secība un lapas';

  @override
  String get settingsDetailsPageSubtitle =>
      'Izkārtojums, pogas, sadaļas, vērtējumi un motīva mūzika';

  @override
  String get settingsPlaybackSubtitle =>
      'Atskaņotājs, kvalitāte, audio, subtitri, izlaišana un kopskatīšanās';

  @override
  String get settingsStorageSubtitle =>
      'Lejupielādes, krātuves atrašanās vieta un attēlu kešatmiņa';

  @override
  String get settingsServicesSubtitle => 'Seerr un sasniegumu nozīmītes';

  @override
  String get settingsSignInSection => 'Pieteikšanās';

  @override
  String get settingsFamilySection => 'Ģimene';

  @override
  String get settingsServersSection => 'Serveri';

  @override
  String get settingsLanguageSection => 'Valoda';

  @override
  String get settingsInputSection => 'Ievade';

  @override
  String get settingsMotionSection => 'Kustība';

  @override
  String get settingsContentsSection => 'Saturs';

  @override
  String get settingsLooksSection => 'Izskats';

  @override
  String get settingsAudioAndSubtitlesSection => 'Audio un subtitri';

  @override
  String get settingsSkippingAndQueueSection => 'Izlaide un rinda';

  @override
  String get settingsWatchTogetherSection => 'SyncPlay iespējots';

  @override
  String get settingsAdvancedSection => 'Paplašināti';

  @override
  String get settingsDecodingAndRenderingSection => 'Dekodēšana un attēlošana';

  @override
  String get settingsAudioStreamSection => 'Audio straume';

  @override
  String get settingsAudioOutputSection => 'Audio izvade';

  @override
  String get settingsPassthroughSettingsSection =>
      'Tiešās caurlaides iestatījumi';

  @override
  String get settingsSeerrHomePageRowsSection => 'Seerr sākuma ekrāna rindas';

  @override
  String get settingsSavedCustomHomeRowsSection =>
      'Saglabātās pielāgotās sākuma rindas';

  @override
  String get settingsRewatchSection => 'Skatīties vēlreiz';

  @override
  String get favoritesSwitchViewSection => 'Pārslēgt skatu';

  @override
  String get playerSettingsSubtitle =>
      'Vadīklas, pārtīšana, atskaņotāja pogas un kadru priekšskatījums';

  @override
  String get siloPasswordChangeTitle => 'Izvēlieties jaunu paroli';

  @override
  String get siloPasswordChangeMessage =>
      'Šim kontam ir pagaidu parole. Izvēlieties jaunu, lai pabeigtu pieteikšanos.';

  @override
  String get siloPasswordChangeNew => 'Jaunā parole';

  @override
  String get siloPasswordChangeConfirm => 'Apstipriniet jauno paroli';

  @override
  String get siloPasswordChangeSubmit => 'Mainīt paroli';

  @override
  String siloPasswordChangeTooShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Izmantojiet vismaz $count rakstzīmes',
      one: 'Izmantojiet vismaz $count rakstzīmi',
      zero: 'Izmantojiet vismaz $count rakstzīmes',
    );
    return '$_temp0';
  }

  @override
  String get siloPasswordChangeTooLong => 'Šī parole ir pārāk gara';

  @override
  String get siloPasswordChangeMismatch => 'Paroles nesakrīt';

  @override
  String get siloPasswordChangeSameAsTemporary =>
      'Izvēlieties paroli, kas atšķiras no pagaidu paroles';

  @override
  String get siloPasswordChangeFailed =>
      'Neizdevās nomainīt paroli. Mēģiniet vēlreiz.';

  @override
  String get siloPasswordChangeUnavailable =>
      'Šim kontam ir pagaidu parole, un šis serveris neļauj to mainīt šeit. Nomainiet to Silo tīmekļa lietotnē un pēc tam pierakstieties vēlreiz.';

  @override
  String get siloPasswordChangedSignInAgain =>
      'Jūsu parole ir nomainīta. Pierakstieties ar jauno paroli.';

  @override
  String get siloServerRowSubtitle => 'No jūsu servera';

  @override
  String get playlistSortReleaseDate => 'Izdošanas datums';

  @override
  String get playlistSortCriticRating => 'Kritiķu vērtējums';

  @override
  String get playlistSortRuntime => 'Izpildes laiks';

  @override
  String get playlistSortLastPlayed => 'Pēdējo reizi spēlēts';

  @override
  String get playlistSortPlayCount => 'Atskaņojumu skaits';

  @override
  String get playlistSortRandom => 'Nejauša izvēle';

  @override
  String playlistFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aktīvi',
      one: '$count aktīvs',
      zero: '$count aktīvu',
    );
    return '$_temp0';
  }

  @override
  String get playlistNoMatchingTracks =>
      'Neviens celiņš neatbilst aktīvajiem filtriem';

  @override
  String get librarySortPlaylistOrder => 'Atskaņošanas saraksta secība';

  @override
  String get librarySortDateAdded => 'Pievienošanas datums';

  @override
  String get librarySortDateEpisodeAdded => 'Sērijas pievienošanas datums';

  @override
  String get librarySortParentalRating => 'Vecuma ierobežojums';

  @override
  String get librarySortMyRating => 'Mans vērtējums';

  @override
  String get librarySortAlbumArtist => 'Albuma izpildītājs';

  @override
  String get librarySortAlbum => 'Albums';

  @override
  String get librarySortArtist => 'Izpildītājs';

  @override
  String get librarySortTrackNumber => 'Celiņa numurs';

  @override
  String get librarySortGenre => 'Žanrs';

  @override
  String get librarySortFoldersFirst => 'Vispirms mapes';

  @override
  String get librarySortLength => 'Ilgums';

  @override
  String get homeScreenBackdrop => 'Sākuma ekrāna fona attēls';

  @override
  String get homeScreenBackdropFullScreen => 'Pilnekrāns';

  @override
  String get homeScreenBackdropCorner => 'Stūris';

  @override
  String get homeScreenBackdropTop => 'Augšdaļa';

  @override
  String get detailsScreenBackdrop => 'Informācijas ekrāna fona attēls';

  @override
  String get shuffleBackdrops => 'Sajaukt fona attēlus';

  @override
  String get shuffleBackdropsDescription =>
      'Rādīt fona attēlus servera vai nejaušā secībā';

  @override
  String get backdropDuration => 'Fona attēla rādīšanas ilgums';

  @override
  String get detailsBackdropSize => 'Fona attēla izmērs';

  @override
  String get detailsBackdropFullScreen => 'Pilnekrāns';

  @override
  String get detailsBackdropFit => 'Fit';

  @override
  String get libraryBackdrops => 'Bibliotēkas fona attēli';

  @override
  String get playbackInfoChannel => 'Kanāls';

  @override
  String get playbackInfoProgram => 'Raidījums';

  @override
  String get playbackInfoWhy => 'Kāpēc';

  @override
  String get playbackInfoServerCompatibilityCheck =>
      'Servera saderības pārbaude';

  @override
  String get playbackInfoBitrateUnavailable => 'Bitu ātrums nav pieejams';

  @override
  String get playbackInfoQualityLimit => 'Kvalitātes ierobežojums';

  @override
  String get playbackInfoFrameRate => 'Kadru ātrums';

  @override
  String get playbackInfoDelivery => 'Padeve';

  @override
  String get playbackInfoFile => 'Fails';

  @override
  String get playbackInfoTechnical => 'Tehniskā informācija';

  @override
  String get playbackInfoDevice => 'Ierīce';

  @override
  String get playbackInfoAudioRoute => 'Audio izvade';

  @override
  String get playbackInfoSurround51 => '5.1 telpiskā skaņa';

  @override
  String get playbackInfoSurround71 => '7.1 telpiskā skaņa';

  @override
  String playbackInfoChannelCount(int count) {
    return '$count kanāli';
  }

  @override
  String get playbackInfoBurnedIn => 'Serveris iekodē attēlā';

  @override
  String playbackInfoOriginal(String value, String original) {
    return '$value (oriģināls: $original)';
  }

  @override
  String playbackInfoConvertedFrom(String value, String source) {
    return '$value (pārveidots no $source)';
  }

  @override
  String playbackInfoResolutionConverted(
    String name,
    String size,
    String source,
  ) {
    return '$name ($size, pārveidots no $source)';
  }

  @override
  String get playbackInfoNoteDirectPlay =>
      'Oriģinālais fails tiek atskaņots bez izmaiņām.';

  @override
  String get playbackInfoNoteDirectStream =>
      'Serveris pārpako failu, to nepārveidojot.';

  @override
  String get playbackInfoNoteLiveRelay =>
      'Serveris pārsūta kanālu bez pārveidošanas.';

  @override
  String playbackInfoFrameRateFrom(String rate, String source) {
    return '$rate fps ($source)';
  }

  @override
  String get playbackInfoRateSourceHeader => 'straumes galvene';

  @override
  String get playbackInfoRateSourceMeasured => 'izmērīts';

  @override
  String get playbackInfoRateSourceServer => 'serveris';

  @override
  String get playbackInfoServerFrameRate => 'Servera kadru ātrums';

  @override
  String get playbackInfoScan => 'Skenēšana';

  @override
  String get playbackInfoProgressive => 'Progresīvā';

  @override
  String get playbackInfoInterlaced => 'Rindpārlēces';

  @override
  String get playbackInfoRepeatedFields => 'Telecine (atkārtoti lauki)';

  @override
  String get playbackInfoHdmiOutput => 'HDMI izvade';

  @override
  String playbackInfoDisplayMode(String width, String height, String rate) {
    return '$width×$height @ $rate Hz';
  }

  @override
  String get playbackInfoRateCorrections => 'Ātruma korekcijas';

  @override
  String get playbackInfoAudioOutput => 'Izvade';

  @override
  String playbackInfoPassthroughOf(String codec) {
    return 'Tiešā caurlaide ($codec)';
  }

  @override
  String playbackInfoDecodedTo(String channels) {
    return 'Dekodēts ($channels)';
  }

  @override
  String get playbackInfoNoteTranscodeVideo =>
      'Serveris pārveido video, lai šī ierīce to varētu atskaņot.';

  @override
  String get playbackInfoNoteTranscodeAudio =>
      'Serveris pārveido audio, lai šī ierīce to varētu atskaņot.';

  @override
  String get playbackInfoNoteTranscodeBoth =>
      'Serveris pārveido video un audio, lai šī ierīce tos varētu atskaņot.';

  @override
  String get playbackInfoNoteTranscodeUnknown =>
      'Serveris pārveido šo failu, lai šī ierīce to varētu atskaņot.';

  @override
  String get playbackInfoNoteTranscodeVideoBitrate =>
      'Serveris pārveido video, lai nepārsniegtu straumēšanas ierobežojumu.';

  @override
  String get playbackInfoNoteTranscodeAudioBitrate =>
      'Serveris pārveido audio, lai nepārsniegtu straumēšanas ierobežojumu.';

  @override
  String get playbackInfoNoteTranscodeBothBitrate =>
      'Serveris pārveido video un audio, lai nepārsniegtu straumēšanas ierobežojumu.';

  @override
  String get playbackInfoNoteTranscodeUnknownBitrate =>
      'Serveris pārveido šo failu, lai nepārsniegtu straumēšanas ierobežojumu.';

  @override
  String get playbackInfoNoteOffline => 'Atskaņo lejupielādētu kopiju.';

  @override
  String get playbackInfoWhyForced =>
      'Iestatījumos ir ieslēgta piespiedu pārkodēšana';

  @override
  String get playbackInfoWhyBitrate =>
      'Bitu ātrums pārsniedz straumēšanas ierobežojumu';

  @override
  String get playbackInfoWhyContainer =>
      'Šī ierīce nevar atskaņot šo faila tipu';

  @override
  String get playbackInfoWhyVideo =>
      'Šī ierīce nevar atskaņot šo video formātu';

  @override
  String get playbackInfoWhyHdr => 'Šī ierīce nevar attēlot šo HDR formātu';

  @override
  String get playbackInfoWhyAudio =>
      'Šī ierīce nevar atskaņot šo audio formātu';

  @override
  String get playbackInfoWhySubtitles => 'Subtitri tiek iestrādāti video';

  @override
  String get playbackInfoWhyOther => 'Failu neizdevās atskaņot tieši';

  @override
  String playbackInfoWhyBitrateLimit(String bitrate, String limit) {
    return '$bitrate pārsniedz straumēšanas ierobežojumu ($limit)';
  }

  @override
  String playbackInfoWhyContainerName(String container) {
    return 'Šī ierīce nevar atvērt $container failus';
  }

  @override
  String playbackInfoWhyVideoCodec(String codec) {
    return 'Šī ierīce nevar atskaņot $codec video';
  }

  @override
  String playbackInfoWhyVideoProfileUnknown(String codec) {
    return 'Serveris nevarēja pārbaudīt šīs straumes $codec profilu.';
  }

  @override
  String playbackInfoWhyVideoProfile(String codec, String profile) {
    return 'Šī ierīce nevar atskaņot $codec $profile video';
  }

  @override
  String playbackInfoWhyVideoLevel(String codec, String level) {
    return 'Šī ierīce nevar atskaņot $codec video (līmenis $level)';
  }

  @override
  String playbackInfoWhyVideoBitDepth(int bits) {
    return 'Šī ierīce nevar atskaņot $bits bitu video';
  }

  @override
  String playbackInfoWhyVideoResolution(String resolution) {
    return 'Šī ierīce nevar atskaņot $resolution video';
  }

  @override
  String playbackInfoWhyVideoFrameRate(String fps) {
    return 'Šī ierīce nevar atskaņot $fps fps video';
  }

  @override
  String get playbackInfoWhyInterlaced =>
      'Šī ierīce nevar atskaņot rindpārlēces video';

  @override
  String get playbackInfoWhyAnamorphic =>
      'Šī ierīce nevar atskaņot anamorfu video';

  @override
  String playbackInfoWhyHdrName(String range) {
    return 'Šī ierīce nevar attēlot $range';
  }

  @override
  String playbackInfoWhyAudioCodec(String format) {
    return 'Šī ierīce nevar atskaņot $format audio';
  }

  @override
  String playbackInfoWhyAudioProfile(String fullFormat) {
    return 'Šī ierīce nevar atskaņot $fullFormat';
  }

  @override
  String playbackInfoWhyAudioChannels(String channels) {
    return 'Šī ierīce nevar atskaņot $channels audio';
  }

  @override
  String playbackInfoWhyAudioSampleRate(String rate) {
    return 'Šī ierīce nevar atskaņot $rate kHz audio';
  }

  @override
  String playbackInfoWhyAudioBitDepth(int bits) {
    return 'Šī ierīce nevar atskaņot $bits bitu audio';
  }

  @override
  String get playbackInfoWhyAudioExternal => 'Audio celiņš ir atsevišķā failā';

  @override
  String get playbackInfoWhySecondaryAudio =>
      'Šī ierīce var atskaņot tikai pirmo audio celiņu';

  @override
  String playbackInfoWhySubtitleFormat(String format) {
    return '$format subtitri tiek iekodēti video attēlā';
  }

  @override
  String get playbackInfoDroppedFrames => 'Izlaistie kadri';

  @override
  String get playFromServer => 'Atskaņot no servera';

  @override
  String get settingsApplePlayerUi => 'Video atskaņotājs';

  @override
  String get settingsApplePlayerUiStandard => 'Standarta';

  @override
  String get settingsApplePlayerUiNative => 'Standarta Apple stils';

  @override
  String get playerTransportPosition => 'Atskaņošanas pogas';

  @override
  String get playerTransportPositionDescription =>
      'Rādīt atskaņošanas, izlaišanas un pārtīšanas pogas video vidū vai apakšējā joslā';

  @override
  String get playerTransportOnScreen => 'Uz ekrāna';

  @override
  String get playerTransportDocked => 'Piesaistīta';

  @override
  String get incompleteRecording => 'Nepilnīgs';

  @override
  String incompleteRecordingMinutes(int recorded, int expected) {
    return '$recorded no $expected min';
  }

  @override
  String completeShowingScheduled(String dateTime) {
    return 'Pilna pārraide ieplānota $dateTime';
  }

  @override
  String completeCopyRecorded(String dateTime) {
    return 'Pilna kopija ierakstīta $dateTime';
  }

  @override
  String get noCompleteShowingFound => 'Nav atrasta pilnīga pārraide';

  @override
  String get keepAsComplete => 'Saglabāt kā pilnīgu';

  @override
  String get keptAsComplete => 'Atzīmēts kā pabeigts';

  @override
  String get unableToKeepAsComplete => 'Neizdevās atzīmēt kā pabeigtu';

  @override
  String recordPromptTitle(String name) {
    return 'Ierakstīt „$name“';
  }

  @override
  String recordPromptStarted(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other:
          'Šī pārraide sākās pirms $minutes minūtēm, tāpēc ierakstā trūks sākuma.',
      one:
          'Šī pārraide sākās pirms $minutes minūtes, tāpēc ierakstā trūks sākuma.',
      zero:
          'Šī pārraide sākās pirms $minutes minūtēm, tāpēc ierakstā trūks sākuma.',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptAlsoRecordLater =>
      'Vai ierakstīt arī nākamo pārraidi, lai iegūtu pilnu ierakstu?';

  @override
  String get recordPromptSearchLater =>
      'Vai automātiski ierakstīt arī nākamo pārraidi, tiklīdz tā tiks atrasta, lai iegūtu pilnu ierakstu?';

  @override
  String get recordPromptNow => 'Tagad';

  @override
  String get recordPromptLater => 'Turpmākā pārraide';

  @override
  String recordPromptAired(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min jau pārraidītas',
      one: '$minutes min jau pārraidīta',
      zero: '$minutes min jau pārraidītas',
    );
    return '$_temp0';
  }

  @override
  String get recordPromptUncertainMatch =>
      'Sakritība atrasta tikai pēc nosaukuma un apraksta. Pārbaudiet, vai tas ir tas pats raidījums.';

  @override
  String get recordPromptDescriptionsDiffer =>
      'Apraksti atšķiras, tāpēc šis var būt cits raidījums.';

  @override
  String recordPromptSameEpisode(int season, int episode) {
    return 'Tā pati sērija (S$season:E$episode)';
  }

  @override
  String get recordPromptAlreadyScheduled => 'Ieraksts jau ieplānots';

  @override
  String get recordPromptTomorrow => 'Rīt';

  @override
  String get recordNowOnly => 'Ierakstīt tikai tagad';

  @override
  String recordNowAnd(String when) {
    return 'Ierakstīt tagad un $when';
  }

  @override
  String get recordNowAndLater => 'Ierakstīt tagad un nākamo pārraidi';

  @override
  String recordOnlyLater(String when) {
    return 'Ierakstīt tikai $when';
  }

  @override
  String get recordLaterShowingOnly => 'Ierakstīt tikai nākamo pārraidi';

  @override
  String get laterShowingOnlyRequested => 'Nākamā pārraide tiks ierakstīta.';

  @override
  String get unableToRequestLaterShowingOnly =>
      'Neizdevās pieprasīt turpmāko pārraidi, tāpēc nekas netiks ierakstīts.';

  @override
  String get laterShowingRequested =>
      'Ieraksts sākts. Tiks ierakstīta arī nākamā pārraide.';

  @override
  String get unableToRequestLaterShowing =>
      'Ieraksts sākts, taču neizdevās pieprasīt nākamo pārraidi.';

  @override
  String get siloCodeSignIn => 'Pierakstīties ar kodu';

  @override
  String siloCodeSignInInstruction(String address) {
    return 'Noskenējiet QR kodu ar tālruni vai atveriet $address jebkurā ierīcē, kurā esat pierakstījušies, un ievadiet šo kodu:';
  }

  @override
  String get siloCodeSignInInstructionNoLink =>
      'Ievadiet šo kodu lietotnē Silo ierīcē, kurā esat pierakstījušies:';

  @override
  String get siloCodeSignInOpened =>
      'Kods atrasts. Apstipriniet pieteikšanos savā otrā ierīcē.';

  @override
  String get siloCodeSignInDenied => 'Šī pieteikšanās tika noraidīta.';

  @override
  String get siloCodeSignInNewCode => 'Saņemt jaunu kodu';

  @override
  String get siloCodeSignInOff =>
      'Šajā serverī pieteikšanās ar kodu ir izslēgta.';

  @override
  String get siloCodeSignInPasswordChangeRequired =>
      'Šim kontam ir pagaidu parole. Lai to nomainītu, vispirms vienreiz pierakstieties ar paroli.';

  @override
  String get siloApproveSignIn => 'Apstiprināt pieteikšanos';

  @override
  String get siloApproveSignInHint => 'Kods, kas redzams otrā ierīcē';

  @override
  String get siloApproveSignInApprove => 'Apstiprināt';

  @override
  String get siloApproveSignInDone => 'Apstiprināts. Otra ierīce pierakstās.';

  @override
  String get siloApproveSignInNoRequest =>
      'Ar šo kodu negaida neviena pieteikšanās. Pārbaudiet to vai otrā ierīcē saņemiet jaunu kodu.';

  @override
  String get siloNativeOfferTitle => 'Izveidot tiešu savienojumu ar Silo?';

  @override
  String siloNativeOfferMessage(String serverName, String address) {
    return 'Šī adrese ir servera $serverName ar Jellyfin saderīgais pakalpojums. Moonfin var izveidot tiešu savienojumu ar Silo adresē $address, izmantojot paša Silo funkcijas.';
  }

  @override
  String get siloNativeOfferUse => 'Izmantot Silo';

  @override
  String get siloNativeOfferKeep => 'Paturēt Jellyfin';

  @override
  String get siloAppUpdateRequired =>
      'Šim Silo serverim nepieciešama jaunāka Moonfin versija. Atjauniniet Moonfin, lai to izmantotu.';

  @override
  String get siloServerUpdateRequired =>
      'Šis Silo serveris ir pārāk vecs šai Moonfin versijai. Atjauniniet Silo, lai to izmantotu.';

  @override
  String get siloTooManyAttempts =>
      'Pārāk daudz mēģinājumu. Mēģiniet vēlreiz vēlāk.';

  @override
  String siloTooManyAttemptsWait(String wait) {
    return 'Pārāk daudz mēģinājumu. Mēģiniet vēlreiz pēc $wait.';
  }

  @override
  String get siloServerBusy =>
      'Serveris ir noslogots vai vēl startējas. Mēģiniet vēlreiz vēlāk.';

  @override
  String siloServerBusyWait(String wait) {
    return 'Serveris ir noslogots vai vēl startējas. Uzgaidiet $wait un mēģiniet vēlreiz.';
  }

  @override
  String siloWaitSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sekundes',
      one: '$count sekunde',
      zero: '$count sekunžu',
    );
    return '$_temp0';
  }

  @override
  String siloWaitMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minūtes',
      one: '$count minūte',
      zero: '$count minūšu',
    );
    return '$_temp0';
  }

  @override
  String get siloPlaybackUnavailable =>
      'Atskaņošana šajā Silo serverī nav pieejama.';

  @override
  String get siloPlaybackUpdateRequired =>
      'Lai atskaņotu saturu, šim Silo serverim nepieciešama jaunāka Moonfin versija.';

  @override
  String get siloPlaybackEndedOnServer =>
      'Atskaņošana Silo serverī tika pārtraukta.';

  @override
  String get siloPlaybackStoppedOnServer =>
      'Atskaņošana tika apturēta Silo serverī.';

  @override
  String siloPinTitle(String name) {
    return 'PIN profilam $name';
  }

  @override
  String get siloPinHint => 'PIN';

  @override
  String get siloPinUnlock => 'Atbloķēt';

  @override
  String get siloPinRemember => 'Atcerēties PIN šajā ierīcē';

  @override
  String get siloPinWrong => 'PIN nav pareizs.';

  @override
  String get siloPinLocked =>
      'Pārāk daudz nepareizu PIN mēģinājumu. Mēģiniet vēlreiz vēlāk.';

  @override
  String siloPinLockedWait(String wait) {
    return 'Pārāk daudz nepareizu PIN mēģinājumu. Mēģiniet vēlreiz pēc $wait.';
  }

  @override
  String get siloPinFailed => 'Neizdevās pārbaudīt PIN. Mēģiniet vēlreiz.';

  @override
  String trailerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count treileri',
      one: '$count treileris',
      zero: '$count treileru',
    );
    return '$_temp0';
  }

  @override
  String trailerNumber(int number) {
    return 'Treileris $number';
  }

  @override
  String get subtitled => 'Ar subtitriem';

  @override
  String get rommAccount => 'RomM konts';

  @override
  String get rommAccountIntro =>
      'Saistiet savu RomM kontu, lai spēlētu spēles no savas RomM bibliotēkas un glabātu progresu pakalpojumā RomM.';

  @override
  String get rommLinkAccount => 'Saistīt RomM kontu';

  @override
  String get rommLinkInstructions =>
      'Pierakstieties pakalpojumā RomM un ievadiet šo kodu, lai saistītu savu kontu.';

  @override
  String rommLinkScanOrVisit(String url) {
    return 'Noskenējiet QR kodu ar tālruni vai atveriet $url';
  }

  @override
  String get rommOpen => 'Atvērt RomM';

  @override
  String get rommWaitingForApproval =>
      'Gaida koda apstiprinājumu pakalpojumā RomM...';

  @override
  String rommLinkedAs(String username) {
    return 'Sasaistīts kā $username';
  }

  @override
  String get rommLinked => 'Jūsu RomM konts ir saistīts.';

  @override
  String get rommUnlinkNote =>
      'Atvienojot kontu, Moonfin vairs neizmantos jūsu RomM atslēgu. Atslēga paliek pakalpojumā RomM, līdz noņemsiet to tā API pilnvaru sarakstā.';

  @override
  String get rommUnlink => 'Atvienot';

  @override
  String get rommLinkExpired =>
      'Koda derīguma termiņš beidzās pirms apstiprināšanas. Saistiet kontu vēlreiz, lai saņemtu jaunu.';

  @override
  String get rommLinkDenied => 'Sasaiste tika noraidīta lietotnē RomM.';

  @override
  String get rommUnreachable =>
      'Moonfin nevarēja sasniegt RomM. Mēģiniet vēlreiz pēc brīža.';

  @override
  String get rommNotAvailable => 'Šajā serverī nav RomM bibliotēkas.';

  @override
  String get rommAccountLoadFailed => 'Neizdevās ielādēt jūsu RomM kontu.';

  @override
  String get reviews => 'Atsauksmes';

  @override
  String get detailSectionReviews => 'Atsauksmes';

  @override
  String spotlightReviewsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count atsauksmes',
      one: '$count atsauksme',
      zero: '$count atsauksmju',
    );
    return '$_temp0';
  }

  @override
  String get readOnTmdb => 'Lasīt vietnē TMDB';

  @override
  String get addServerButtonSubtitle =>
      'Pēc adreses, ar Plex vai Emby Connect kontu';

  @override
  String get addServerChooseHow => 'Izvēlieties, kā vēlaties pieslēgties.';

  @override
  String get addServerAddressChoice =>
      'Jellyfin, Emby vai Silo jūsu tīklā vai tiešsaistē';

  @override
  String get addServerPlexChoice =>
      'Izmantojiet savu Plex kontu, lai atrastu tā serverus';

  @override
  String get addServerAddressHelp =>
      'Tā pati adrese, ko atvērtu pārlūkprogrammā, ieskaitot portu.';

  @override
  String get addServerDetectNote =>
      'Darbojas ar Jellyfin, Emby un Silo. Plex adrese atver Plex pierakstīšanos.';

  @override
  String addServerChecking(String address) {
    return 'Pārbauda $address';
  }

  @override
  String get addServerUnreachableDetail =>
      'Pārbaudiet adresi un portu, kā arī to, vai serveris darbojas.';

  @override
  String get addServerFound => 'Serveris atrasts';

  @override
  String get addServerFoundNote => 'Turpiniet, lai izvēlētos, kurš pierakstās.';

  @override
  String get addServerUseDifferentAddress => 'Izmantot citu adresi';

  @override
  String musicArtistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count izpildītāji',
      one: '$count izpildītājs',
      zero: '$count izpildītāju',
    );
    return '$_temp0';
  }

  @override
  String musicSongCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dziesmas',
      one: '$count dziesma',
      zero: '$count dziesmu',
    );
    return '$_temp0';
  }

  @override
  String musicPlaylistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count atskaņošanas saraksti',
      one: '$count atskaņošanas saraksts',
      zero: '$count atskaņošanas sarakstu',
    );
    return '$_temp0';
  }

  @override
  String musicPlayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count atskaņojumi',
      one: '$count atskaņojums',
      zero: '$count atskaņojumu',
    );
    return '$_temp0';
  }

  @override
  String get allArtists => 'Visi izpildītāji';

  @override
  String get libraryZToA => 'No Z līdz A';

  @override
  String get musicSortYear => 'Gads';

  @override
  String get musicFilter => 'Filtrēt';

  @override
  String get musicGenreFilterTitle => 'Filtrēt pēc žanra';

  @override
  String get openAlbum => 'Atvērt albumu';

  @override
  String get openPlaylist => 'Atvērt atskaņošanas sarakstu';

  @override
  String get allSongsAToZ => 'Visas dziesmas A–Z';

  @override
  String get musicMix => 'Mikss';

  @override
  String get musicMixEverything => 'Viss';

  @override
  String get musicMixEverythingSubtitle => '300 nejauši izvēlētu dziesmu';

  @override
  String get mostPlayed => 'Visbiežāk atskaņotās';

  @override
  String get musicMixMostPlayedSubtitle => 'Jūsu top 100';

  @override
  String get musicMixFreshArrivals => 'Tikko pievienots';

  @override
  String get musicMixFreshArrivalsSubtitle => '100 jaunākās dziesmas';

  @override
  String get musicMixRediscover => 'Atklāt no jauna';

  @override
  String get musicMixRediscoverSubtitle => 'Izlase, kas sen nav atskaņota';

  @override
  String get musicSortMostAlbums => 'Visvairāk albumu';

  @override
  String bookSeriesPosition(int index, int total) {
    return '$index. grāmata no $total';
  }

  @override
  String bookFavoriteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count izlases vienumi',
      one: '$count izlases vienums',
      zero: '$count izlases vienumu',
    );
    return '$_temp0';
  }

  @override
  String get bookSortZToA => 'No Z līdz A';

  @override
  String get bookSortMostTitles => 'Visvairāk darbu';

  @override
  String get bookSurpriseMe => 'Pārsteidziet mani';

  @override
  String get bookShuffleAudiobooks => 'Sajaukt audiogrāmatas';

  @override
  String get bookStartReading => 'Sākt lasīt';

  @override
  String get bookOtherBooks => 'Citas grāmatas';

  @override
  String get bookDiscoverSearchBooks => 'Meklēt Open Library';

  @override
  String get bookDiscoverSearchAudiobooks => 'Meklēt LibriVox';

  @override
  String get bookDiscoverFeatured => 'Izceltais';

  @override
  String get bookReaderControlsAutoHide => 'Vadīklas paslēpjas automātiski';

  @override
  String get bookReaderControlsStayVisible => 'Vadīklas paliek redzamas';

  @override
  String get settingsLivePreview => 'Tiešais priekšskatījums';

  @override
  String get settingsHide => 'Hide settings';

  @override
  String get settingsShow => 'Show settings';

  @override
  String settingsPreviewShowsOn(String screen) {
    return 'Redzams ekrāna „$screen“ priekšskatījumā';
  }

  @override
  String get settingsPreviewNotShown => 'Nav redzams priekšskatījumā';

  @override
  String settingsPreviewAudioRowsOffInHomeRows(String group, String disabled) {
    return 'Albumi, izpildītāji un audio atskaņošanas saraksti ir izslēgti. Lai kādu no tiem rādītu, pārejiet uz „Rindas“, sadaļā „$disabled“ atveriet „$group“ un ieslēdziet to.';
  }

  @override
  String settingsPreviewAudioRowsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'Lai Sākumā redzētu albumus, izpildītājus vai audio atskaņošanas sarakstus, vispirms ieslēdziet „$setting“. Pēc tam pārejiet uz „Rindas“, sadaļā „$disabled“ atveriet „$group“ un ieslēdziet kādu no tiem.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRows(
    String group,
    String disabled,
  ) {
    return 'Kolekciju rinda ir izslēgta. Lai to rādītu, dodieties uz sadaļu „Rindas“, zem $disabled atveriet $group un ieslēdziet to.';
  }

  @override
  String settingsPreviewCollectionsOffInHomeRowsSwitchOff(
    String setting,
    String group,
    String disabled,
  ) {
    return 'Lai sadaļā „Sākums“ redzētu kolekciju rindu, vispirms ieslēdziet $setting. Pēc tam dodieties uz sadaļu „Rindas“, zem $disabled atveriet $group un ieslēdziet to.';
  }

  @override
  String get settingsPreviewRowsOffInKidsMode =>
      'Bērnu režīmā šīs rindas cilnē „Sākums“ netiek rādītas, tāpēc šie iestatījumi to nemaina.';

  @override
  String settingsPreviewNeedsRowInRows(String disabled) {
    return 'Ieslēdziet kādu rindu sadaļā „Rindas“ zem „$disabled“';
  }

  @override
  String settingsPreviewNeedsSwitchAndRow(String setting) {
    return 'Ieslēdziet „$setting“, pēc tam ieslēdziet kādu rindu sadaļā „Rindas“';
  }

  @override
  String get settingsPreviewKeptOffByKidsMode =>
      'Bērnu režīmā šis netiek rādīts cilnē „Sākums“';

  @override
  String get settingsPreviewAudioRowsEmpty =>
      'Nav mūzikas, ko rādīt, tāpēc sadaļā „Sākums“ šīs rindas tiek izlaistas.';

  @override
  String get settingsPreviewRowsEmpty =>
      'Šajās rindās nav nekā, ko rādīt, tāpēc Sākumā tās netiek rādītas.';

  @override
  String get settingsPreviewCollectionsEmpty =>
      'Nav kolekciju, ko rādīt, tāpēc sadaļā „Sākums“ šī rinda tiek izlaista.';

  @override
  String get settingsPreviewShowEpisodesNote =>
      'Tas maina tikai rindas atsevišķai kolekcijai, kas pievienota sadaļā „Rindas“. Kolekciju rinda izskatās tāpat.';

  @override
  String get settingsPreviewSaved => 'Saglabāts';

  @override
  String get smartSearch => 'Viedā meklēšana';

  @override
  String smartSearchOnSeerr(String seerr) {
    return 'Viedā meklēšana pakalpojumā $seerr';
  }

  @override
  String get calendar => 'Kalendārs';

  @override
  String get showCalendarButton => 'Rādīt kalendāra pogu';

  @override
  String get showCalendarButtonSubtitle =>
      'Rādīt gaidāmo sēriju un filmu kalendāru navigācijas joslā';

  @override
  String get calendarFullCalendar => 'Pilns kalendārs';

  @override
  String get calendarUpcoming => 'Gaidāmie';

  @override
  String get calendarRecentlyAired => 'Nesen pārraidīts';

  @override
  String get calendarRemindMe => 'Atgādināt';

  @override
  String get calendarReminderSet => 'Atgādinājums iestatīts';

  @override
  String get calendarReminderFailed => 'Neizdevās saglabāt atgādinājumu';

  @override
  String get calendarReadyToWatch => 'Gatavs skatīšanai';

  @override
  String get calendarComingUpThisWeek => 'Gaidāms šonedēļ';

  @override
  String get calendarNothingUpcoming => 'Nekas nav gaidāms';

  @override
  String get calendarNothingRecent => 'Nesen nekas nav pārraidīts';

  @override
  String get calendarEmptyDay => 'Šajā dienā nekā nav';

  @override
  String get calendarStartsIn => 'Sākas pēc';

  @override
  String get calendarUnitDays => 'dienas';

  @override
  String get calendarUnitHours => 'h';

  @override
  String get calendarUnitMinutes => 'min';

  @override
  String calendarDayAtTime(String day, String time) {
    return '$day plkst. $time';
  }

  @override
  String get calendarAllDay => 'Visu dienu';

  @override
  String get calendarBadgeSeriesPremiere => 'Seriāla pirmizrāde';

  @override
  String get calendarBadgeSeasonPremiere => 'Jauna sezona';

  @override
  String get calendarBadgeSeasonFinale => 'Fināls';

  @override
  String get calendarBadgeMidseasonFinale => 'Sezonas vidus fināls';

  @override
  String get calendarBadgeSeriesFinale => 'Seriāla fināls';

  @override
  String get calendarBadgeNew => 'JAUNS';

  @override
  String get calendarStatusInLibrary => 'Bibliotēkā';

  @override
  String get calendarNotMonitored => 'Neuzraudzīts';

  @override
  String get calendarMovieDetails => 'Filmas informācija';

  @override
  String get calendarProblemAdminsOnly =>
      'Šajā serverī kalendārs ir pieejams tikai administratoriem.';

  @override
  String get calendarProblemNeedsSeerr =>
      'Lai ielādētu kalendāru, administratoram vispirms lietotnē Moonfin jāpierakstās pakalpojumā Seerr.';

  @override
  String get calendarProblemNotConfigured =>
      'Vēl nav piesaistīts neviens Sonarr vai Radarr serveris.';

  @override
  String get calendarProblemFailed => 'Neizdevās ielādēt kalendāru.';

  @override
  String get calendarSettingsSubtitle => 'Kalendāra stils, filtri un darbības';

  @override
  String get calendarSettingsView => 'Skatīt';

  @override
  String get calendarSettingsStyle => 'Kalendāra stils';

  @override
  String get calendarSettingsStyleDescription =>
      'Skats, ko atver poga „Kalendārs“. Pilns mēnesis abos režīmos ir vienas pogas attālumā.';

  @override
  String get calendarSettingsStyleAgenda => 'Grafiks';

  @override
  String get calendarSettingsStyleCountdown => 'Atpakaļskaitīšana';

  @override
  String get calendarSettingsWeekStart => 'Nedēļa sākas';

  @override
  String get calendarSettingsWhatShows => 'Redzamais saturs';

  @override
  String get calendarSettingsScope => 'Rādīt';

  @override
  String get calendarSettingsScopeDescription =>
      '„Mani seriāli“ rāda tikai seriālus, kurus esat pievienojuši izlasei vai sākuši skatīties';

  @override
  String get calendarSettingsScopeEverything => 'Viss';

  @override
  String get calendarSettingsScopeMyShows => 'Mani seriāli';

  @override
  String get calendarSettingsUnmonitored => 'Iekļaut nepārraudzītos';

  @override
  String get calendarSettingsUnmonitoredSubtitle =>
      'Rādīt arī sērijas un filmas, kurām nav iestatīta lejupielāde ar Sonarr un Radarr';

  @override
  String get calendarSettingsSpecials => 'Īpašie piedāvājumi';

  @override
  String get calendarSettingsSpecialsSubtitle =>
      '0. sezonas sērijas, piemēram, papildmateriāli un svētku speciālizlaidumi';

  @override
  String get calendarSettingsBadges => 'Premjeras un fināla birkas';

  @override
  String get calendarSettingsBadgesSubtitle =>
      'Atzīmēt pirmizrādes, finālus un jaunas sezonas';

  @override
  String get calendarSettingsColorBy => 'Krāsot pēc';

  @override
  String get calendarSettingsColorByDescription =>
      'Tips atšķir sērijas no filmām. Statuss rāda, kas ir jūsu bibliotēkā, kas gaidāms vai kas trūkst.';

  @override
  String get calendarSettingsColorByType => 'Tips';

  @override
  String get calendarSettingsImageType => 'Kartītes attēls';

  @override
  String get calendarSettingsImageTypeDescription =>
      'Atpakaļskaitīšanas rindu attēli';

  @override
  String get calendarSettingsSpoilerSafe => 'Bez spoileriem';

  @override
  String get calendarSettingsSpoilerSafeSubtitle =>
      'Slēpt sēriju nosaukumus un kadrus seriāliem, kuriem neesat tikuši līdzi';

  @override
  String get calendarSettingsActions => 'Darbības';

  @override
  String get calendarSettingsSelectAction => 'Vienuma izvēle';

  @override
  String get calendarSettingsSelectActionDescription =>
      'Darbība, nospiežot OK vai pieskaroties vienumam, kas jau ir jūsu bibliotēkā';

  @override
  String get calendarSettingsSelectDetails => 'Atvērt informāciju';

  @override
  String get calendarSettingsSelectPlay => 'Atskaņot, ja ir bibliotēkā';

  @override
  String get calendarSettingsRequestButton => 'Pieprasījuma poga';

  @override
  String get calendarSettingsRequestButtonSubtitle =>
      'Rādīt Seerr pieprasīšanas pogu trūkstošajām filmām un sezonām';

  @override
  String get calendarSettingsReminders => 'Atgādinājumi';

  @override
  String get calendarSettingsRemindersSubtitle =>
      'Rādīt „Atgādināt“, kas nosūta paziņojumu, kad saturs nonāk jūsu bibliotēkā';

  @override
  String get calendarRowSeeAll => 'Kartīte „Skatīt visu“';

  @override
  String get calendarRowSeeAllSubtitle =>
      'Pabeigt gaidāmā satura rindas ar kartīti, kas atver kalendāru';

  @override
  String get showNextAirDate => 'Nākamās sērijas ētera datums beigās';

  @override
  String get showNextAirDateSubtitle =>
      'Ja nākamā sērija vēl nav jūsu bibliotēkā, sērijas beigu kartītē tiek norādīts, kad tā iznāk';

  @override
  String get afterHoursTitle => 'After Hours';

  @override
  String get afterHoursUnlocked => 'After Hours atbloķēts';

  @override
  String afterHoursPressesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vēl $count nospiedieni',
      one: 'Vēl $count nospiediens',
      zero: 'Vēl $count nospiedienu',
    );
    return '$_temp0';
  }

  @override
  String afterHoursTapsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vēl $count pieskārieni',
      one: 'Vēl $count pieskāriens',
      zero: 'Vēl $count pieskārienu',
    );
    return '$_temp0';
  }

  @override
  String get afterHoursPlay => 'Atskaņot';

  @override
  String get afterHoursLeaderboards => 'Līderu tabulas';

  @override
  String get afterHoursTop3 => 'Top 3';

  @override
  String afterHoursScoresFrom(String server) {
    return 'Rezultāti no servera $server';
  }

  @override
  String get afterHoursScoresOnDevice => 'Rezultāti šajā ierīcē';

  @override
  String get afterHoursGameOver => 'Spēle beigusies';

  @override
  String afterHoursNewRank(int rank) {
    return 'Jauna $rank. vieta tabulā';
  }

  @override
  String get afterHoursPlayAgain => 'Spēlēt vēlreiz';

  @override
  String get afterHoursBackToArcade => 'Atpakaļ uz spēļu zāli';

  @override
  String get afterHoursArcade => 'Arkāde';

  @override
  String get afterHoursLandscapeNote => 'Spēlējot pagriežas horizontāli';

  @override
  String get afterHoursTouch => 'Skārienvadība';

  @override
  String get afterHoursNewTag => 'JAUNS';

  @override
  String get afterHoursNoScores => 'Vēl nav rezultātu';

  @override
  String get afterHoursPerfect => 'IDEĀLI';

  @override
  String get afterHoursBoxSet => 'KOMPLEKTS';

  @override
  String get afterHoursBufferRun => 'Bufera skrējiens';

  @override
  String get afterHoursBufferRunGenre =>
      'Bezgalīgs skrējiens ar gravitācijas maiņu';

  @override
  String get afterHoursBufferRunPitch =>
      'Skrējējs no ielādes ekrāna beidzot ir ticis, kur skriet. Dubultlēciens un gravitācija viņu pārmet uz griestiem.';

  @override
  String get afterHoursBufferRunRemote =>
      'OK lec, gaisā vēlreiz apgriežas. Uz leju slīd. Pie griestiem augša un leja mainās.';

  @override
  String get afterHoursBufferRunTouch =>
      'Pieskarieties, lai lēktu; gaisā — lai apgrieztos. Velciet uz savu pusi, lai slīdētu.';

  @override
  String get afterHoursFastForward => 'Ātrā pārtīšana';

  @override
  String get afterHoursFastForwardGenre => 'Trīs joslu skrējiens';

  @override
  String get afterHoursFastForwardPitch =>
      'Sprints pa trim kino vestibila ejām. Pārleciet zemajiem šķēršļiem un atcerieties — popkorna ratiņi nevienam negriež ceļu.';

  @override
  String get afterHoursFastForwardRemote =>
      'Uz augšu un uz leju maina joslu. OK — lēciens.';

  @override
  String get afterHoursFastForwardTouch =>
      'Velciet augšup vai lejup, lai mainītu joslu. Pieskarieties, lai lēktu.';

  @override
  String get afterHoursCableCrawl => 'Kabeļa līkloči';

  @override
  String get afterHoursCableCrawlGenre => 'Režģa čūska';

  @override
  String get afterHoursCableCrawlPitch =>
      'Vadiet HDMI kabeli aiz TV skapīša un pieslēdziet to signālam. Katra signāla iedaļa padara to garāku.';

  @override
  String get afterHoursCableCrawlRemote =>
      'Bulttaustiņi pagriež. Kabelis nekad neapstājas.';

  @override
  String get afterHoursCableCrawlTouch => 'Velciet, lai pagrieztos.';

  @override
  String get afterHoursCaseStack => 'Vāciņu tornis';

  @override
  String get afterHoursCaseStackGenre => 'Kraušana ar vienu pogu';

  @override
  String get afterHoursCaseStackPitch =>
      'Uzbūvējiet torni no Blu-ray vāciņiem līdz pat plaukta augstumam — katrs no tiem ir no jūsu bibliotēkas. Viss, kas izvirzās pāri malai, tiek nogriezts, tāpēc nolaidiet tos precīzi vienu uz otra.';

  @override
  String get afterHoursCaseStackRemote => 'OK nolaiž vāciņu.';

  @override
  String get afterHoursCaseStackTouch => 'Pieskarieties jebkur, lai nomestu.';

  @override
  String get afterHoursPixelPurge => 'Pikseļu tīrīšana';

  @override
  String get afterHoursPixelPurgeGenre => 'Kluču graušana ar platformu';

  @override
  String get afterHoursPixelPurgePitch =>
      'Slikts kodējums attēlā atstājis kvadrātainus artefaktus, un tie ik sekundi slīd arvien zemāk. Atsitiet atskaņošanas pogu pret pārtīšanas joslu, lai tos notīrītu, pirms tie to sasniedz.';

  @override
  String get afterHoursPixelPurgeRemote =>
      'Kreisā un labā bultiņa bīda pārtīšanas joslu. Bumbiņa palaižas pati.';

  @override
  String get afterHoursPixelPurgeTouch =>
      'Velciet, lai pārbīdītu pārtīšanas joslu.';

  @override
  String get afterHoursHowToPlay => 'Kā spēlēt';

  @override
  String get afterHoursStart => 'Sākums';

  @override
  String get afterHoursBackToGame => 'Atpakaļ uz spēli';

  @override
  String get afterHoursEnemies => 'Pretinieki';

  @override
  String get afterHoursObstacles => 'Šķēršļi';

  @override
  String get afterHoursPowerups => 'Pastiprinājumi';

  @override
  String get afterHoursCastShieldLine => 'Vairogs, kas iztur vienu triecienu.';

  @override
  String get afterHoursCastPointsLine => '25 punkti par katru.';

  @override
  String get afterHoursCastLagBat => 'Aiztures sikspārnis';

  @override
  String get afterHoursCastLagBatLine =>
      'Pikē galvas augstumā. Paslīdiet tam apakšā.';

  @override
  String get afterHoursCastGremlin => 'Traucējumu gremlins';

  @override
  String get afterHoursCastGremlinLine =>
      'Lēkā pretī pa grīdu vai griestiem. Pārleciet to.';

  @override
  String get afterHoursCastCable => 'Satīts kabelis';

  @override
  String get afterHoursCastCableLine =>
      'Zemu pie grīdas vai griestiem. Pārleciet to.';

  @override
  String get afterHoursCastBanner => 'Buferizācijas baneris';

  @override
  String get afterHoursCastBannerLine =>
      'Paslīdiet zem zīmes. Otrā pusē stabs ir siena.';

  @override
  String get afterHoursCastSkipIntro => 'Izlaist ievadu';

  @override
  String get afterHoursCastSkipIntroLine =>
      'Trīs sekunžu izrāviens, kas sagrauj visu ceļā.';

  @override
  String get afterHoursCastPopcorn => 'Popkorns';

  @override
  String get afterHoursCastRollingReel => 'Vaļīga spole';

  @override
  String get afterHoursCastRollingReelLine =>
      'Ripo pa joslu ātrāk, nekā skrienat. Pārlēciet tai.';

  @override
  String get afterHoursCastUsher => 'Zāles uzraugs';

  @override
  String get afterHoursCastUsherLine => 'Nāk pretī un vienreiz maina joslu.';

  @override
  String get afterHoursCastVelvetRope => 'Samta virve';

  @override
  String get afterHoursCastVelvetRopeLine =>
      'Zema. Pārlēciet tai vai mainiet joslu.';

  @override
  String get afterHoursCastPopcornCart => 'Popkorna ratiņi';

  @override
  String get afterHoursCastPopcornCartLine =>
      'Pārāk augsti, lai pārlēktu. Mainiet joslu.';

  @override
  String get afterHoursCastFrontRowPass => 'Pirmās rindas caurlaide';

  @override
  String get afterHoursCastMagnet => 'Magnēts';

  @override
  String get afterHoursCastMagnetLine =>
      'Astoņas sekundes pievelk biļetes no visām joslām.';

  @override
  String get afterHoursCastTicket => 'Biļete';

  @override
  String get afterHoursCastBug => 'Traucējumu kukainis';

  @override
  String get afterHoursCastBugLine => 'Klejo nejaušā virzienā.';

  @override
  String get afterHoursCastTangle => 'Mudžeklis';

  @override
  String get afterHoursCastTangleLine => 'Lēni dzenas pakaļ spraudnim.';

  @override
  String get afterHoursCastStatic => 'Statisks';

  @override
  String get afterHoursCastStaticLine =>
      'Nedzīva šūna. Parādās pie katra trešā signāla.';

  @override
  String get afterHoursCastBrick => 'Barošanas bloks';

  @override
  String get afterHoursCastBrickLine => '2 × 2 bloks pie katra piektā signāla.';

  @override
  String get afterHoursCastGhost => 'Spoks';

  @override
  String get afterHoursCastGhostLine =>
      'Piecas sekundes ļauj iet cauri visam, izņemot malu.';

  @override
  String get afterHoursCastSnip => 'Grieziens';

  @override
  String get afterHoursCastSnipLine =>
      'Pārgriež kabeli uz pusēm, dodot papildu punktus.';

  @override
  String get afterHoursCastSignal => 'Signāls';

  @override
  String get afterHoursCastSignalLine => 'Punkti un vēl divi posmi.';

  @override
  String get afterHoursCastShelfCat => 'Plaukta kaķis';

  @override
  String get afterHoursCastShelfCatLine =>
      'Pasit ienākošo vāciņu, tāpēc tas slīd ātrāk.';

  @override
  String get afterHoursCastBluCase => 'Blu-ray vāciņš';

  @override
  String get afterHoursCastBluCaseLine =>
      'Nosaukums no bibliotēkas. Pārkare tiek nogriezta.';

  @override
  String get afterHoursCastSteelbook => 'Metāla vāciņš';

  @override
  String get afterHoursCastSteelbookLine =>
      'Katrs desmitais vāciņš. Slīd daudz ātrāk.';

  @override
  String get afterHoursCastPerfect => 'Ideāls kritiens';

  @override
  String get afterHoursCastPerfectLine =>
      'Nolaidiet precīzi, un kaudze kļūs nedaudz platāka.';

  @override
  String get afterHoursCastBoxSet => 'Disku komplekts';

  @override
  String get afterHoursCastBoxSetLine =>
      'Trīs ideāli kritieni pēc kārtas to stipri paplašina.';

  @override
  String get afterHoursCastDeadPixel => 'Nedzīvs pikselis';

  @override
  String get afterHoursCastDeadPixelLine =>
      'Krīt no notīrītiem blokiem. Noķerot slīdnis sarūk.';

  @override
  String get afterHoursCastMacroblock => 'Makrobloks';

  @override
  String get afterHoursCastMacroblockLine => 'Notīra ar vienu trāpījumu.';

  @override
  String get afterHoursCastKeyframe => 'Atslēgkadrs';

  @override
  String get afterHoursCastKeyframeLine =>
      'Iztur trīs trāpījumus un izmet pastiprinājumu.';

  @override
  String get afterHoursCastHdrLine =>
      'Astoņas sekundes divreiz platāks slīdnis.';

  @override
  String get afterHoursCastBufferNet => 'Buferis';

  @override
  String get afterHoursCastBufferNetLine =>
      'Tīkls zem slīdņa, kas izglābj no vienas kļūdas.';

  @override
  String get afterHoursBufferRunCardTouch =>
      'Pieskarieties, lai lēktu vai gaisā apgrieztos. Velciet uz savu pusi, lai slīdētu.';

  @override
  String get afterHoursPixelPurgeCardRemote =>
      'Pa kreisi un Pa labi pārvieto slīdni.';

  @override
  String get remoteMediaNotificationTitle => 'Attālās atskaņošanas paziņojums';

  @override
  String get remoteMediaNotificationSubtitle =>
      'Rādīt sistēmas multivides vadīklas, skatoties citā ierīcē';

  @override
  String get remoteActivityWatching => 'Skatās lietotnē Moonfin';

  @override
  String get remoteActivityListening => 'Klausās lietotnē Moonfin';

  @override
  String get clickpadSeeking => 'Atļaut pārtīšanu ar klikšķu paliktni';

  @override
  String get clickpadSeekingDescription =>
      'Kad kreisā un labā poga, kā arī vilkšana pa skārienpaliktni ļauj pārtīt. Citādi pirmā darbība parāda vadīklas.';

  @override
  String get clickpadSeekingControlsVisible => 'Kad redzamas vadīklas';

  @override
  String get clickpadSeekingPausedOnly => 'Tikai pauzes laikā';

  @override
  String get topNavbarStyle => 'Augšējās joslas stils';

  @override
  String get topNavbarStyleClassic => 'Klasiskais';

  @override
  String get topNavbarStyleTabline => 'Cilņu līnija';

  @override
  String get topNavbarStyleAtlas => 'Atlants';

  @override
  String get topNavbarStyleClassicHint => 'Standarta josla';

  @override
  String get topNavbarStyleTablineHint =>
      'Teksta cilnes ar pasvītrojumu, bez fona';

  @override
  String get topNavbarStyleAtlasHint =>
      'Cilnes atver paneli ar īsinājumceļiem un attēliem';

  @override
  String get sidebarStyle => 'Sānu joslas stils';

  @override
  String get sidebarStyleClassic => 'Klasiskais';

  @override
  String get sidebarStyleReel => 'Spole';

  @override
  String get sidebarStyleMosaic => 'Mozaīka';

  @override
  String get sidebarStyleClassicHint => 'Standarta sānu josla';

  @override
  String get sidebarStyleReelHint => 'Grozāms sadaļu ritenis';

  @override
  String get sidebarStyleMosaicHint => 'Flīžu panelis ar bibliotēku attēliem';

  @override
  String navContinueIn(String section) {
    return 'Turpināt sadaļā „$section“';
  }

  @override
  String navFeatured(String title) {
    return 'Izcelts: $title';
  }

  @override
  String get navOpenMenu => 'Atvērt izvēlni';

  @override
  String get navReelSwipeHint =>
      'Velciet, lai pagrieztu; pieskarieties vidū, lai atvērtu';

  @override
  String siloSectionBecauseYouEnjoy(String genres) {
    return 'Tā kā jums patīk: $genres';
  }

  @override
  String get siloSectionBecauseYouWatched => 'Tā kā noskatījāties';

  @override
  String siloSectionBecauseYouWatchedTitle(String title) {
    return 'Tā kā noskatījāties „$title“';
  }

  @override
  String get siloSectionForYou => 'Jums';

  @override
  String get siloSectionHiddenGems => 'Apslēptās pērles';

  @override
  String get siloSectionHighlyRatedInLibrary =>
      'Augstu novērtētie jūsu bibliotēkā';

  @override
  String get siloSectionNextInYourSeries => 'Nākamais jūsu seriālos';

  @override
  String get siloSectionPickedFromYourHistory => 'Izvēlēts pēc jūsu vēstures';

  @override
  String get siloSectionPopularOnServer => 'Populāri šajā serverī';

  @override
  String get siloSectionProfilesLikeYouEnjoyed => 'Patika līdzīgiem profiliem';

  @override
  String get siloSectionRandomPicks => 'Nejaušā izlase';

  @override
  String get siloSectionRecentlyAddedAudiobooks =>
      'Nesen pievienotās audiogrāmatas';

  @override
  String get siloSectionRecentlyAddedEbooks => 'Nesen pievienotās e-grāmatas';

  @override
  String siloSectionRecentlyAddedIn(String library) {
    return 'Nesen pievienots bibliotēkā $library';
  }

  @override
  String get siloSectionRecentlyAddedManga => 'Nesen pievienotā manga';

  @override
  String get siloSectionRecentlyAddedMovies => 'Nesen pievienotās filmas';

  @override
  String get siloSectionRecentlyAddedTv => 'Nesen pievienotie seriāli';

  @override
  String get siloSectionRecentlyReleasedAudiobooks =>
      'Nesen izdotās audiogrāmatas';

  @override
  String get siloSectionRecentlyReleasedEbooks => 'Nesen izdotās e-grāmatas';

  @override
  String siloSectionRecentlyReleasedEpisodesIn(String library) {
    return 'Nesen iznākušās sērijas bibliotēkā $library';
  }

  @override
  String siloSectionRecentlyReleasedIn(String library) {
    return 'Nesen iznācis bibliotēkā $library';
  }

  @override
  String get siloSectionRecentlyReleasedManga => 'Nesen izdotā manga';

  @override
  String get siloSectionRecentlyReleasedMovies => 'Nesen iznākušās filmas';

  @override
  String get siloSectionRecommendedForYou => 'Ieteikts jums';

  @override
  String get siloSectionReturningShows => 'Seriāli, kas atgriežas';

  @override
  String get siloSectionSeasonalChristmasClassics => 'Ziemassvētku klasika';

  @override
  String get siloSectionSeasonalChristmasComedies => 'Ziemassvētku komēdijas';

  @override
  String get siloSectionSeasonalChristmasFamily => 'Ģimenes Ziemassvētki';

  @override
  String get siloSectionSeasonalChristmasFavorites => 'Ziemassvētku izlase';

  @override
  String get siloSectionSeasonalChristmasHallmark => 'Hallmark Ziemassvētki';

  @override
  String get siloSectionSeasonalChristmasRomcoms =>
      'Ziemassvētku romantiskās komēdijas';

  @override
  String get siloSectionSeasonalEasterFaith => 'Lieldienu stāsti';

  @override
  String get siloSectionSeasonalEasterFamily => 'Lieldienu filmas';

  @override
  String get siloSectionSeasonalFamilyMovieNightFavorites => 'Ģimenes izlase';

  @override
  String get siloSectionSeasonalFamilyMovieNight => 'Ģimenes filmu vakars';

  @override
  String get siloSectionSeasonalHalloweenAnimated => 'Animētais Helovīns';

  @override
  String get siloSectionSeasonalHalloweenFamily => 'Ģimenes Helovīns';

  @override
  String get siloSectionSeasonalHalloweenFavorites => 'Helovīna izlase';

  @override
  String get siloSectionSeasonalHalloweenHorror => 'Helovīna šausmas';

  @override
  String get siloSectionSeasonalHalloweenTv => 'Helovīna seriāli';

  @override
  String get siloSectionSeasonalNewYearFavorites => 'Jaungada filmas';

  @override
  String get siloSectionSeasonalSaturdayMorningCartoons =>
      'Sestdienas rīta multfilmas';

  @override
  String get siloSectionSeasonalSaturdayMorningModern =>
      'Sestdienas rīta izlase';

  @override
  String get siloSectionSeasonalSaturdayMorningNineties =>
      '90. gadu sestdienu rīti';

  @override
  String get siloSectionSeasonalStPatricksIrishFilm => 'Īru kino';

  @override
  String get siloSectionSeasonalStPatricksIrishTv => 'Īru TV';

  @override
  String get siloSectionSeasonalSummerBlockbusters => 'Vasaras grāvēji';

  @override
  String get siloSectionSeasonalSummerClassicSummer =>
      'Klasiskās vasaras filmas';

  @override
  String get siloSectionSeasonalSummerNostalgia => 'Vasaras nostalģija';

  @override
  String get siloSectionSeasonalThanksgivingFavorites =>
      'Pateicības dienas filmas';

  @override
  String get siloSectionSeasonalThanksgivingFeelGood =>
      'Laba garastāvokļa izlase';

  @override
  String get siloSectionSeasonalValentinesFavorites => 'Valentīndienas izlase';

  @override
  String get siloSectionSeasonalValentinesLoveStories =>
      'Klasiskie mīlas stāsti';

  @override
  String get siloSectionSeasonalValentinesRomanticDramas =>
      'Romantiskās drāmas';

  @override
  String get siloSectionSeasonalValentinesRomcoms =>
      'Valentīndienas romantiskās komēdijas';

  @override
  String get siloSectionSeasonalPicks => 'Sezonas izlase';

  @override
  String siloSectionTopGenre(String genre) {
    return 'Labākie žanrā $genre';
  }

  @override
  String get siloSectionTopPicksToday => 'Šodienas labākā izvēle';

  @override
  String get siloSectionTopRated => 'Augstāk novērtētie';

  @override
  String get siloSectionTopRatedMovies => 'Visaugstāk vērtētās filmas';

  @override
  String get siloSectionTopRatedTv => 'Visaugstāk vērtētie seriāli';

  @override
  String get siloSectionTrendingOnServer => 'Populāri serverī';

  @override
  String get siloSectionTrendingThisWeek => 'Šīs nedēļas populārākie';

  @override
  String get recordingsScopeMine => 'Mani';

  @override
  String get recordingsScopeEveryone => 'Visi';

  @override
  String get myRecordings => 'Mani ieraksti';

  @override
  String get myRecordingsEmpty => 'Šeit parādīsies jūsu ieplānotie ieraksti.';

  @override
  String get addToMyRecordings => 'Pievienot maniem ierakstiem';

  @override
  String get addedToMyRecordings => 'Pievienots maniem ierakstiem';

  @override
  String get addSeriesToMyRecordings => 'Pievienot seriālu maniem ierakstiem';

  @override
  String ownerRecordingOne(String name) {
    return '$name šo ieraksta';
  }

  @override
  String ownerRecordingTwo(String first, String second) {
    return '$first un $second šo ieraksta';
  }

  @override
  String ownerRecordingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'To ieraksta $count citi lietotāji',
      one: 'To ieraksta $count cits lietotājs',
      zero: 'To ieraksta $count citu lietotāju',
    );
    return '$_temp0';
  }

  @override
  String ownerWaitingOne(String name) {
    return 'Arī $name gaida šo ierakstu';
  }

  @override
  String ownerWaitingTwo(String first, String second) {
    return 'Arī $first un $second gaida šo ierakstu';
  }

  @override
  String ownerWaitingMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'To gaida arī $count citi lietotāji',
      one: 'To gaida arī $count cits lietotājs',
      zero: 'To gaida arī $count citu lietotāju',
    );
    return '$_temp0';
  }

  @override
  String sharedCancelOne(String name) {
    return 'Šis ieraksts ir arī lietotāja $name sadaļā „Mani ieraksti“. Atceļot tas tiks apturēts visiem.';
  }

  @override
  String sharedCancelTwo(String first, String second) {
    return 'Šis ieraksts ir arī lietotāju $first un $second sadaļā „Mani ieraksti“. Atceļot tas tiks apturēts visiem.';
  }

  @override
  String sharedCancelMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Arī $count citiem lietotājiem tas ir sadaļā „Mani ieraksti“. Atcelšana to apturēs visiem.',
      one:
          'Arī $count citam lietotājam tas ir sadaļā „Mani ieraksti“. Atcelšana to apturēs visiem.',
      zero:
          'Arī $count citiem lietotājiem tas ir sadaļā „Mani ieraksti“. Atcelšana to apturēs visiem.',
    );
    return '$_temp0';
  }

  @override
  String sharedDeleteOne(String name) {
    return 'Arī lietotājam $name tas ir sadaļā „Mani ieraksti“. Dzēšana to noņems visiem.';
  }

  @override
  String sharedDeleteTwo(String first, String second) {
    return 'Arī lietotājiem $first un $second tas ir sadaļā „Mani ieraksti“. Dzēšana to noņems visiem.';
  }

  @override
  String sharedDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Arī $count citiem lietotājiem tas ir sadaļā „Mani ieraksti“. Dzēšana to noņems visiem.',
      one:
          'Arī $count citam lietotājam tas ir sadaļā „Mani ieraksti“. Dzēšana to noņems visiem.',
      zero:
          'Arī $count citiem lietotājiem tas ir sadaļā „Mani ieraksti“. Dzēšana to noņems visiem.',
    );
    return '$_temp0';
  }

  @override
  String get sharedKeep => 'Saglabāt';

  @override
  String get sharedCancelForEveryone => 'Atcelt visiem';

  @override
  String get sharedDeleteForEveryone => 'Dzēst visiem';

  @override
  String get sharedSeriesChange =>
      'Arī citi lietotāji ieraksta šo seriālu. Izmaiņas attiecas uz visiem.';

  @override
  String get sharedKeepAsIs => 'Atstāt bez izmaiņām';

  @override
  String get sharedChangeForEveryone => 'Mainīt visiem';

  @override
  String get showOriginalTitle => 'Rādīt oriģinālnosaukumu';

  @override
  String get showOriginalTitleDetailsDescription =>
      'Rādīt oriģinālnosaukumu informācijas lapās, ja tas atšķiras no lokalizētā nosaukuma';

  @override
  String get showOriginalTitleLibraryDescription =>
      'Rādīt oriģinālnosaukumu bibliotēkas vienumos, ja tas atšķiras no lokalizētā nosaukuma';

  @override
  String get originalTitleModeOff => 'Izslēgts';

  @override
  String get originalTitleModeReplace => 'Rādīt oriģinālnosaukumu';

  @override
  String get originalTitleModeSubtitle => 'Rādīt kā apakšvirsrakstu';

  @override
  String get originalTitleModeParentheses => 'Rādīt iekavās';

  @override
  String get readerLayoutSingle => 'Viena lapa';

  @override
  String get readerLayoutTwoPage => 'Divas lapas';

  @override
  String get readerLayoutVertical => 'Vertikāls';

  @override
  String get readerRightToLeft => 'No labās uz kreiso (manga)';

  @override
  String get readerLeftToRight => 'No kreisās uz labo';

  @override
  String get readerThumbnails => 'Sīktēli';

  @override
  String get readerHighlight => 'Izcelt';

  @override
  String get readerHighlightSaved => 'Izcēlums saglabāts';

  @override
  String get readerTextSelected => 'Teksts atlasīts';

  @override
  String get readerSearchInDocument => 'Meklēt dokumentā';

  @override
  String get readerContents => 'Saturs';

  @override
  String get readerHighlights => 'Izcēlumi';

  @override
  String get readerNoHighlights => 'Vēl nav izcēlumu';

  @override
  String get readerSettings => 'Lasīšanas iestatījumi';

  @override
  String get readerThemeOriginal => 'Oriģināls';

  @override
  String get readerThemePaper => 'Papīrs';

  @override
  String get readerThemeQuiet => 'Pieklusināts';

  @override
  String get readerThemeCalm => 'Mierīgs';

  @override
  String get readerThemeNight => 'Nakts';

  @override
  String get readerFontSystem => 'Sistēma';

  @override
  String get readerFontSerif => 'Serifu';

  @override
  String get readerFontSans => 'Bezserifu';

  @override
  String get readerFontMono => 'Mono';

  @override
  String get readerJustify => 'Abpusēja izlīdzināšana';

  @override
  String get readerBold => 'Treknraksts';

  @override
  String get readerScroll => 'Ritināt';

  @override
  String get readerInvertColors => 'Invertēt krāsas';

  @override
  String get readerMarkRead => 'Atzīmēt kā izlasītu';

  @override
  String get readerReload => 'Pārlādēt';

  @override
  String get readerFontBook => 'Grāmata';

  @override
  String get readerLinkFailed => 'Neizdevās atvērt šo saiti';

  @override
  String get readerFitPage => 'Ietilpināt lapu';

  @override
  String get readerFitWidth => 'Ietilpināt platumā';

  @override
  String get readerFitHeight => 'Ietilpināt augstumā';

  @override
  String get readerZoom => 'Pietuvināt';

  @override
  String get readerReadNextIssue => 'Lasīt nākamo numuru';

  @override
  String get readerPdfWrongPassword => 'Šī parole neatver šo PDF failu';

  @override
  String get shufflePickBadge => 'PALĪDZĪBA IZVĒLEI';

  @override
  String shufflePickProgress(int current, int total) {
    return 'Jautājums $current no $total';
  }

  @override
  String shufflePickProgressShort(int current, int total) {
    return '$current no $total';
  }

  @override
  String get shufflePickYourAnswers => 'JŪSU ATBILDES';

  @override
  String get shufflePickChange => 'Mainīt';

  @override
  String shufflePickQuestionCaption(int number) {
    return 'JAUTĀJUMS $number';
  }

  @override
  String get shufflePickTypeTitle => 'Filma vai seriāls?';

  @override
  String get shufflePickTypeSub =>
      'Izvēlieties vienu vai atstājiet abus variantus.';

  @override
  String get shufflePickMovie => 'Filma';

  @override
  String get shufflePickShow => 'Seriāls';

  @override
  String get shufflePickEither => 'Der abi';

  @override
  String get shufflePickAnythingGoes => 'Der viss';

  @override
  String get shufflePickMovieOrShow => 'Filma vai seriāls';

  @override
  String shufflePickMovieCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString filmas',
      one: '$countString filma',
      zero: '$countString filmu',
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
      other: '$countString seriāli',
      one: '$countString seriāls',
      zero: '$countString seriālu',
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
      other: '$countString nosaukumi',
      one: '$countString nosaukums',
      zero: '$countString nosaukumu',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickLibraryTitle => 'Kura bibliotēka?';

  @override
  String get shufflePickLibrarySubMovies =>
      'Tiek rādītas tikai bibliotēkas ar filmām.';

  @override
  String get shufflePickLibrarySubShows =>
      'Tiek rādītas tikai bibliotēkas ar seriāliem.';

  @override
  String get shufflePickLibrarySubBoth =>
      'Tiek rādītas tikai bibliotēkas ar filmām vai seriāliem.';

  @override
  String get shufflePickAllLibraries => 'Visas bibliotēkas';

  @override
  String get shufflePickGenreTitle => 'Vai padomā ir kāds žanrs?';

  @override
  String get shufflePickGenreSub => 'Izvēlieties vienu vai atstājiet atvērtu.';

  @override
  String get shufflePickAnyGenre => 'Jebkurš žanrs';

  @override
  String get shufflePickTimeTitle => 'Cik jums ir laika?';

  @override
  String get shufflePickTimeSub => 'Atlasīsim tikai atbilstošas filmas.';

  @override
  String get shufflePickTimeShort => 'Līdz 90 minūtēm';

  @override
  String get shufflePickTimeShortHint => 'Kaut kas ātrs';

  @override
  String get shufflePickTimeNormal => 'Ap 2 stundām';

  @override
  String get shufflePickTimeNormalHint => 'Parasts filmu vakars';

  @override
  String get shufflePickTimeLong => 'Īsts eposs';

  @override
  String get shufflePickTimeLongHint => 'Droši arī garākas';

  @override
  String get shufflePickDoesntMatter => 'Nav nozīmes';

  @override
  String get shufflePickAnyLength => 'Jebkāds garums';

  @override
  String get shufflePickSeenTitle => 'Vai jau esat to redzējuši?';

  @override
  String get shufflePickSeenSub =>
      'Pieturieties pie jaunā vai atgriezieties pie kā sen iecienīta.';

  @override
  String get shufflePickSomethingNew => 'Kaut kas jauns';

  @override
  String get shufflePickSomethingNewHint => 'Vēl nav skatīts';

  @override
  String get shufflePickRewatch => 'Atkārtota skatīšanās';

  @override
  String get shufflePickRewatchHint => 'Sen iecienīts';

  @override
  String get shufflePickSeenOrNot => 'Skatīts vai nē';

  @override
  String get shufflePickProgressTitle =>
      'Kaut ko jaunu vai turpināt skatīties?';

  @override
  String get shufflePickProgressSub =>
      'Sāciet jaunu seriālu vai turpiniet kādu jau iesāktu.';

  @override
  String get shufflePickStartNew => 'Sākt ko jaunu';

  @override
  String get shufflePickStartNewHint => 'Seriāli, ko vēl neesat sākuši';

  @override
  String get shufflePickKeepWatching => 'Turpināt skatīties';

  @override
  String get shufflePickKeepWatchingHint => 'Turpiniet, kur palikāt';

  @override
  String get shufflePickNewOrStarted => 'Jauns vai iesākts';

  @override
  String get shufflePickSurprise => 'Pārsteigums';

  @override
  String get shufflePickPicked => 'IZVĒLĒTS JUMS';

  @override
  String get shufflePickClosest => 'TUVĀKĀ ATBILSTĪBA';

  @override
  String shufflePickRelaxed(int count, String answers) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Nekas nesakrita ar visām atbildēm, tāpēc šī izvēle ignorē jūsu atbildes ($answers).',
      one:
          'Nekas nesakrita ar visām atbildēm, tāpēc šī izvēle ignorē jūsu atbildes ($answers).',
      zero:
          'Nekas nesakrita ar visām atbildēm, tāpēc šī izvēle ignorē jūsu atbildes ($answers).',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickRelaxSeen => 'vai jau redzēts';

  @override
  String get shufflePickRelaxProgress => 'jauns vai iesākts';

  @override
  String get shufflePickRelaxTime => 'laiks';

  @override
  String get shufflePickRelaxGenre => 'žanrs';

  @override
  String get shufflePickRelaxLibrary => 'bibliotēka';

  @override
  String shufflePickAnd(String first, String second) {
    return '$first un $second';
  }

  @override
  String get shufflePickMoreInfo => 'Vairāk informācijas';

  @override
  String get shufflePickNotThisOne => 'Ne šo';

  @override
  String get shufflePickShuffleAgain => 'Sajaukt vēlreiz';

  @override
  String get shufflePickStartOver => 'Sākt no jauna';

  @override
  String shufflePickCount(int current, int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'Izvēle $current no $totalString atbilstībām',
      one: 'Izvēle $current no $totalString atbilstības',
      zero: 'Izvēle $current no $totalString atbilstībām',
    );
    return '$_temp0';
  }

  @override
  String get shufflePickAlsoFits => 'ARĪ ATBILST';

  @override
  String get shufflePickInProgress => 'Iesākts';

  @override
  String get shufflePickNothing => 'Nav, no kā izvēlēties';

  @override
  String get shufflePickLoadFailed => 'Neizdevās ielādēt no servera.';

  @override
  String get subtitleSyncTitle => 'Sinhronizēt ar audio';

  @override
  String get subtitleSyncAction => 'Sinhronizēt';

  @override
  String get subtitleSyncReset => 'Atiestatīt sinhronizāciju';

  @override
  String get subtitleSyncOriginalTiming => 'Sākotnējā sinhronizācija';

  @override
  String get subtitleSyncHint =>
      'Serveris klausās audio un nobīda subtitrus, lai tie sakristu. Garam video tas var aizņemt dažas minūtes.';

  @override
  String get subtitleSyncQueued => 'Gaida serveri';

  @override
  String get subtitleSyncAnalyzing => 'Klausās audio';

  @override
  String get subtitleSyncMatching => 'Saskaņo subtitrus';

  @override
  String get subtitleSyncAlreadySynced => 'Subtitri jau sakrīt ar audio.';

  @override
  String get subtitleSyncNoMatch =>
      'Šie subtitri nesakrīt ar audio. Iespējams, tie ir paredzēti citam izlaidumam.';

  @override
  String get subtitleSyncNoAudio => 'Serveris nevar nolasīt šī video audio.';

  @override
  String get subtitleSyncUnavailable =>
      'Serveris šobrīd nevar sinhronizēt subtitrus. Mēģiniet vēlreiz vēlāk.';

  @override
  String get subtitleSyncChanged =>
      'Sinhronizācijas laikā subtitri mainījās. Mēģiniet vēlreiz.';

  @override
  String get subtitleSyncFailed => 'Subtitrus neizdevās sinhronizēt.';

  @override
  String get subtitleSyncResetDone => 'Sākotnējā sinhronizācija atjaunota.';

  @override
  String get subtitleSyncError =>
      'Neizdevās sazināties ar servera subtitru sinhronizāciju.';

  @override
  String get subtitleSyncForbidden => 'Šis konts nevar sinhronizēt subtitrus.';

  @override
  String subtitleSyncSynced(String offset) {
    return 'Sinhronizēti ($offset)';
  }

  @override
  String get subtitleSyncStillRunning =>
      'Serveris joprojām sinhronizē. Jaunā laika saskaņošana būs redzama, nākamreiz ielādējot subtitrus.';

  @override
  String get favoriteMoviesRow => 'Iecienītākās filmas';

  @override
  String get favoriteSeriesRow => 'Iecienītākie seriāli';

  @override
  String get favoriteEpisodesRow => 'Iecienītākās sērijas';

  @override
  String get favoritePeopleRow => 'Iecienītākie cilvēki';

  @override
  String get favoriteArtistsRow => 'Iecienītākie izpildītāji';

  @override
  String get favoriteMusicVideosRow => 'Iecienītākie mūzikas video';

  @override
  String get favoriteAlbumsRow => 'Iecienītākie albumi';

  @override
  String get favoriteSongsRow => 'Iecienītākās dziesmas';

  @override
  String get imdbListsTitle => 'IMDb saraksti';

  @override
  String get imdbListsSubtitle => 'Kārtojiet IMDb topu rindas.';

  @override
  String get tmdbListsTitle => 'TMDB saraksti';

  @override
  String get tmdbListsSubtitle => 'Kārtojiet TMDB topu rindas.';

  @override
  String get tmdbListsNeedsKey =>
      'Lai izmantotu šo funkciju, Moonbase iestatījumos ir jākonfigurē TMDB API atslēga.';

  @override
  String get seerrRowsTitle => 'Seerr rindas';

  @override
  String get seerrRowsSubtitle => 'Konfigurējiet Seerr atklāšanas rindas.';

  @override
  String get customRowsTitle => 'Pielāgotās rindas';

  @override
  String get customRowsSubtitle =>
      'PIEREDZĒJUŠIEM: Konfigurējiet pielāgotas sākumekrāna rindas no dažādiem avotiem.';

  @override
  String get mediaTypeBadgesTitle => 'Satura veida nozīmītes';

  @override
  String get mediaTypeBadgesSubtitle =>
      'Rādīt FILMA / SERIĀLS etiķetes uz ārējām sākuma rindas kartītēm';

  @override
  String get refreshCustomRowsTitle => 'Atsvaidzināt pielāgotās rindas';

  @override
  String get refreshCustomRowsSubtitle =>
      'Piespiedu kārtā pilnībā atjaunināt pielāgoto rindu kešatmiņas.';

  @override
  String get refreshCustomRowsProgressTitle =>
      'Pielāgoto rindu atsvaidzināšana';

  @override
  String get refreshCustomRowsProgressBody =>
      'Atsvaidzina jūsu pielāgotās rindas un atjaunina to kešatmiņas...';

  @override
  String get refreshCustomRowsDone =>
      'Jūsu pielāgotās rindas ir atsvaidzinātas.';

  @override
  String refreshCustomRowsFailed(String detail) {
    return 'Neizdevās atsvaidzināt pielāgotās rindas: $detail';
  }

  @override
  String get rewatchRowTitle => 'Skatīties vēlreiz';

  @override
  String get displayRewatchRow => 'Rādīt atkārtotas skatīšanās rindu';

  @override
  String get displayRewatchRowSubtitle =>
      'Rādīt rindu „Skatīties vēlreiz“ sākuma sadaļās.';

  @override
  String get rewatchSortDescription =>
      'Izvēlieties pabeigto vienumu kārtošanas veidu';

  @override
  String get rewatchSortRecentlyWatched => 'Nesen skatītie';

  @override
  String get rewatchSortRandom => 'Nejauša izvēle';

  @override
  String get rewatchIncludeMovies => 'Iekļaut filmas';

  @override
  String get rewatchIncludeMoviesSubtitle =>
      'Rādīt skatītās filmas rindā „Skatīties vēlreiz“';

  @override
  String get rewatchIncludeShows => 'Iekļaut seriālus';

  @override
  String get rewatchIncludeShowsSubtitle =>
      'Rādīt skatītos seriālus rindā „Skatīties vēlreiz“';

  @override
  String get rewatchIncludeCollections => 'Iekļaut kolekcijas';

  @override
  String get rewatchIncludeCollectionsSubtitle =>
      'Rādīt skatītās kolekcijas rindā „Skatīties vēlreiz“';

  @override
  String get homeRowKindCollections => 'Kolekciju rinda';

  @override
  String homeRowKindCollectionsFrom(String server) {
    return 'Kolekciju rinda no servera $server';
  }

  @override
  String get homeRowKindGenres => 'Žanru rinda';

  @override
  String get homeRowKindPlaylists => 'Atskaņošanas sarakstu rinda';

  @override
  String get homeRowKindAudio => 'Audio rinda';

  @override
  String get stillWatchingPromptDescription =>
      'Rādīt uzvedni „Turpināt skatīties“ pēc X secīgām sērijām.';

  @override
  String get audioRedetectTitle =>
      'Atkārtoti noteikt un piemērot ieteicamos iestatījumus';

  @override
  String get audioRedetectSubtitle =>
      'Atkārtoti veikt audio noteikšanu un atiestatīt uz ieteicamajiem iestatījumiem.';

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
